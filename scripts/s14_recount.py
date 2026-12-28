#!/usr/bin/env python3
"""Exact recount of S14 elements 8-14 vs both stated conditions.
List: DavidFox998/hodge-abelian-boundaries@918ef710 lean/Defs.lean S_14.
Conditions: ||p*alpha0|| < 1/p and < 1/(2 ln p), alpha0=299+pi/10,
so ||p*alpha0|| = ||p*pi/10|| exactly. mpmath 80 digits."""
from mpmath import mp, mpf, pi, log, fabs
from sympy import isprime, factorint
mp.dps = 80
S14 = [2,3,19,191,3993746143633,3224057731518397,631474305334326148720631,
154837899060399532100017991,5041018329913599611229009621,
18862166390550560818837358289,459626009549584478734178019503,
15293206459157399036476434739,116526970762921198119897013559,
3494164289073996361661384853541]
for i,p in enumerate(S14,1):
    x = mpf(p)*pi/10
    d = fabs(x - mp.nint(x))
    t1 = mpf(1)/p
    t2 = 1/(2*log(mpf(p)))
    print(i, p, 'prime' if isprime(p) else f'composite {factorint(p)}',
          f'dist={mp.nstr(d,12)}', f'1/p={mp.nstr(t1,6)}',
          f'dist/(1/p)={mp.nstr(d/t1,6)}',
          f'1/(2lnp)={mp.nstr(t2,8)}', f'dist/t2={mp.nstr(d/t2,6)}',
          'PASS1' if d<t1 else 'FAIL1', 'PASS2' if d<t2 else 'FAIL2')
