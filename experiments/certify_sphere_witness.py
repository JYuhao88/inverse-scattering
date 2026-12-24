"""Per-entry lower and upper bounds for the spherical seed.
Imports both axial inverse checks and the tangent solve. DevCloud only.
"""
from certify_sphere_slope import A,N,V,m
assert all(abs(V[i,j])<6 for i in range(2) for j in range(2))
for j,(lo,hi) in enumerate([(781,783),(761,763)]):
    k=max(range(2,N),key=lambda i:abs(V[i,j]).lower())
    assert abs(V[k,j])>lo*10**12+1
    assert all(abs(V[i,j])<hi*10**12-1 for i in range(2,N))
    print("extremal witness",j,"degree",k-2,"value",V[k,j].str(14))
    for i in range(2):
        target=(('5.2544475108','0.2491332722'),('-3.6662160348','-5.0940026212'))
        assert abs(m[i,j]-A(target[i][j]))<A('1e-9')
assert A('-25.853')<m.det()<A('-25.852')
