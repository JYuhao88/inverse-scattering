"""Interval test, analytic box membership of all 7 stored decimal centers."""
import json
from pathlib import Path
from flint import arb as A, ctx
ctx.prec=192
p,=(Path(__file__).parent/"devcloud/cover-1444").glob("*.txt")
centers=[json.loads(x[7:],parse_float=A,parse_int=A)
         for x in p.read_text().splitlines() if x.startswith("center ")]
assert len(centers)==7
for j,z in enumerate(centers):
    assert len(z)==25 and z[0]==100
    assert all(a==0 for i,a in enumerate(z) if i not in (0,1,2,3,4,11,12,17,18))
    def val(i):
        return (z[i]**2+z[i+1]**2).sqrt()
    b=z[1].exp()
    a=z[2]
    h,d,c=val(3),val(11),val(17)/b**6
    print(j,*(x.str(10) for x in (b,a,h,d,c)))
    assert A("2.04")<b<A("2.06") and A("2.99")<a<A("3.06")
    assert h<A(".0026") and d<A(".005") and A(".0044")<c<A(".0072")
print("all in box")
