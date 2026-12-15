# Second route, exact integer check (no NASB text beyond marker words).
g_thou=[14,18,22]; g_us=[6,31,35,39,42,45,49,53,58]
n_thou=[14,16,19]; n_us=[6,31,34,39,40,43,47,53,58]
g=sorted(g_thou+g_us); n=sorted(n_thou+n_us)
assert g==[6,14,18,22,31,35,39,42,45,49,53,58]
assert n==[6,14,16,19,31,34,39,40,43,47,53,58]
assert sorted(set(g_thou)&set(n_thou))==[14]
go=[p for p in g if p not in n]; no=[p for p in n if p not in g]
assert [a-b for a,b in zip(go,no)]==[2,3,1,2,2,2]
o=sorted(set(g)&set(n)); assert [b-a for a,b in zip(o,o[1:])]==[8,17,8,14,5]
print("H2 second route exact: PASS")
