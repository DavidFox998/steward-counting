"""A UCUM code checker built only from the house's pinned UCUM essence (v2.3, SHA-256 950c302a…0784). It reads the
24 prefixes, 7 base units and 313 units from the XML; it parses a case-sensitive UCUM code by the grammar of the UCUM
specification §§1–7 (terms joined by '.' and '/', a leading '/', parentheses, integer factors, exponents, curly-brace
annotations, a prefix allowed only on a metric atom); and it gives the dimension of a parsed code as a vector over the
seven base dimensions L, T, M, A, C, Q, F, following each unit's definition down to the base units. For a special unit
(Cel, [degF], [pH], …) the dimension is that of the unit inside its function element; arbitrary units ([iU], …) are
reported as dimensionless and flagged arbitrary. COMPUTED code; nothing here is a theorem."""
import xml.etree.ElementTree as ET, hashlib, re

ESSENCE_SHA256 = '950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784'
N = '{http://unitsofmeasure.org/ucum-essence}'
DIMS = 'LTMACQF'


class UcumError(Exception):
    pass


class Essence:
    def __init__(self, path):
        raw = open(path, 'rb').read()
        if hashlib.sha256(raw).hexdigest() != ESSENCE_SHA256:
            raise SystemExit('STOP: the UCUM essence does not match the house pin')
        r = ET.fromstring(raw)
        self.prefixes = {p.get('Code') for p in r.findall(N + 'prefix')}
        self.base = {b.get('Code'): b.get('dim') for b in r.findall(N + 'base-unit')}
        self.units = {}
        for u in r.findall(N + 'unit'):
            v = u.find(N + 'value'); f = v.find(N + 'function')
            self.units[u.get('Code')] = dict(metric=u.get('isMetric') == 'yes', special=u.get('isSpecial') == 'yes',
                                             arbitrary=u.get('isArbitrary') == 'yes',
                                             unit=(f.get('Unit') if f is not None else v.get('Unit')))
        self.atoms = set(self.base) | set(self.units)
        self._dim = {}
        if len(self.prefixes) != 24 or len(self.base) != 7 or len(self.units) != 313:
            raise SystemExit('STOP: the essence layout is not 24 / 7 / 313')

    def atom_dim(self, code, depth=0):
        if code in self._dim: return self._dim[code]
        if depth > 50: raise UcumError('definition loop at ' + code)
        if code in self.base:
            d = tuple(1 if DIMS[i] == self.base[code] else 0 for i in range(7))
        else:
            d = self.dim(self.units[code]['unit'], depth + 1)[0]
        self._dim[code] = d
        return d

    def dim(self, code, depth=0):
        """(dimension vector, atoms used, flags) for a code; raises UcumError if it does not parse."""
        return Parser(self, code, depth).run()

    def check(self, code):
        """('VALID', dimension string, flags) or ('INVALID', reason, set())."""
        try:
            d, atoms, flags = self.dim(code)
            return 'VALID', dimstr(d), flags
        except UcumError as e:
            return 'INVALID', str(e), set()


class Parser:
    def __init__(self, ess, code, depth):
        self.e = ess; self.code = code; self.depth = depth
        self.prefixes, self.atoms, self.units = ess.prefixes, ess.atoms, ess.units

    def atom_dim(self, a, depth):
        return self.e.atom_dim(a, depth)

    def run(self):
        code, depth = self.code, self.depth
        if code is None or code == '': raise UcumError('empty code')
        if any(ord(c) < 33 or ord(c) > 126 for c in code): raise UcumError('character outside UCUM\'s ASCII range')
        self._s, self._i, self._depth, self._atoms, self._flags = code, 0, depth, [], set()
        if code.startswith('/'):
            self._i = 1
            d = tuple(-x for x in self._term())
        else:
            d = self._term()
        if self._i != len(code): raise UcumError(f'unexpected "{code[self._i]}" at {self._i}')
        return d, self._atoms, self._flags

    def _peek(self):
        return self._s[self._i] if self._i < len(self._s) else ''

    def _term(self):
        d = self._component()
        while self._peek() in ('.', '/'):
            op = self._peek(); self._i += 1
            e = self._component()
            d = tuple(a + (b if op == '.' else -b) for a, b in zip(d, e))
        return d

    def _component(self):
        c = self._peek()
        if c == '(':
            self._i += 1
            s, i, at, fl = self._s, self._i, self._atoms, self._flags
            # parse the inner term in place
            d = self._term()
            if self._peek() != ')': raise UcumError('missing ")"')
            self._i += 1
            d = self._maybe_exp_after_paren(d)
            return self._annotation_tail(d)
        if c == '{':
            self._annotation()
            return (0,) * 7
        j = self._i
        while j < len(self._s) and self._s[j] not in './(){}': j += 1
        sym = self._s[self._i:j]
        if sym == '': raise UcumError(f'empty unit at {self._i}')
        self._i = j
        d = self._simple(sym)
        return self._annotation_tail(d)

    def _maybe_exp_after_paren(self, d):
        return d

    def _annotation_tail(self, d):
        if self._peek() == '{': self._annotation()
        return d

    def _annotation(self):
        k = self._s.find('}', self._i)
        if k < 0: raise UcumError('unclosed "{"')
        if '{' in self._s[self._i + 1:k]: raise UcumError('nested "{"')
        self._i = k + 1
        self._flags.add('annotation')

    def _simple(self, sym):
        if re.fullmatch(r'\d+', sym):
            return (0,) * 7  # an integer factor
        # a symbol with an optional signed integer exponent at the end; the whole symbol is tried as a unit first
        tries = [(sym, 1)]
        m = re.fullmatch(r'(.*?)([+-]?\d+)', sym)
        if m and m.group(1): tries.append((m.group(1), int(m.group(2))))
        for base, exp in tries:
            r = self._unit(base)
            if r is not None:
                return tuple(exp * x for x in r)
        raise UcumError(f'unknown unit "{sym}"')

    def _unit(self, s):
        if s in self.atoms:
            self._atoms.append(s); self._flag_atom(s)
            return self.atom_dim(s, self._depth)
        for p in sorted(self.prefixes, key=len, reverse=True):
            if s.startswith(p) and s[len(p):] in self.atoms:
                a = s[len(p):]
                if a in self.units and not self.units[a]['metric']:
                    continue
                self._atoms.append(a); self._flag_atom(a)
                return self.atom_dim(a, self._depth)
        return None

    def _flag_atom(self, a):
        if a in self.units:
            if self.units[a]['special']: self._flags.add('special')
            if self.units[a]['arbitrary']: self._flags.add('arbitrary')


def dimstr(d):
    s = '.'.join(f'{DIMS[i]}{d[i] if d[i] != 1 else ""}' for i in range(7) if d[i])
    return s or '1'
