"""Shared rule R3 (callers): a cross-reference or alternative caller is apparatus, not printed text. It is removed;
where it stood between a word and following punctuation, or between an opening bracket/quote and a word, the space it
occupied is closed, so the printed word comes back whole ('tremer [3],' -> 'tremer,'; '([1] Selah' -> '(Selah')."""
import re
PUNCT=r"[,.;:!?)\]’”»]"
OPEN=r"[(\[“‘«]"
def drop(s,pat):
    n=len(re.findall(pat,s))
    s=re.sub(r'\s+(?:'+pat+r')(?='+PUNCT+')','',s)
    s=re.sub(r'(?<='+OPEN+r')(?:'+pat+r')\s+','',s)
    s=re.sub(pat,'',s)
    return s,n
