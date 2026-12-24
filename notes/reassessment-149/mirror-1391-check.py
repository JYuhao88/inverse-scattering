from flint import fq_default_ctx,fq_default_poly_ctx
def field(l,p,d):
 f=fq_default_ctx(p,d,'u')
 a=f.gen()
 for i in range(1,5*p):
  lam=(a+i//p*a*a+i%p)**((p**d-1)//l)
  if lam**l==f.one() and not any(lam**j==f.one() for j in range(1,l)):
   return f,lam
 raise ValueError('no root')
def verify(l,p,d):
 f,lam=field(l,p,d)
 R=fq_default_poly_ctx(f)
 X=R.gen()
 q=R.zero()
 g=pow(-4,-1,p)
 h=(l-3)//2
 alpha=[lam**i for i in range(l+1)]
 table=[[(alpha[j]-alpha[s-j]) for j in range(s+1)] for s in range(l+1)]
 def expr(n):
  a,H,E,W=({(0,0):q} for _ in range(4))
  a[0,0]=R.one()
  for s in range(1,l+1):
   C=q
   for j in range(s):
    i=s-j
    H[i,j]=2*H.get((i-1,j),q)-H.get((i-2,j),q)+a.get((i-1,j),q)
    if not j:continue
    E[i,j]=2*E.get((i,j-1),q)-E.get((i,j-2),q)+H[i,j-1]
    W[i,j]=2*W.get((i-1,j-1),q)-W.get((i-2,j-2),q)+a.get((i-1,j-1),q)
    a[i,j]=(W[i,j]*g-X*E[i,j])*pow((n+i)*j,-1,p)
    C=C+a[i,j]*table[s][j]
   if s<l:a[s,0]=(-C)*(table[s][0]**(-1))
  v=pow(n*(2*n+l if l%2==0 else 1),-1,p)
  for i in range(1,l):v=(v*(n+i))%p
  assert C[0]==f.zero() and C.degree()<=h+1
  return R([C[j+1]*v for j in range(h+1)])
 pts=[]
 coeff=[]
 for n in range(1,h+3):
  t=(2*n+l)**2%p
  poly=expr(n)
  a=q
  s=1
  for u,c in zip(pts,coeff):
   a=a+c*s
   s=(s*(t-u))%p
  if n==h+2:
   assert a==poly
   break
  coeff.append((poly-a)*pow(s,-1,p));pts.append(t)
 polys=[]
 for t in sorted(set(i*i%p for i in range(p))):
  a,b=q,q
  for c,u in zip(coeff[::-1],pts[::-1]):
   b=b*(t-u)+a
   a=a*(t-u)+c
  if a.degree()!=h or a.gcd(b).degree()!=0:return False
  for v in polys:
   if a.gcd(v).degree()!=0:return False
  polys.append(a)
 return True
certificate = """
7 17 6
8 19 2
9 23 6
10 37 4
11 31 5
12 29 2
13 29 3
14 37 3
15 37 4
16 37 4
17 43 8
18 43 3
19 43 9
20 43 4
21 47 6
22 47 5
23 59 11
24 53 2
25 61 5
26 61 3
27 73 3
28 59 6
29 83 7
30 67 4
31 67 3
32 71 4
33 71 10
34 83 8
35 83 4
36 97 3
37 83 9
38 83 3
39 83 4
40 83 4
41 109 8
42 109 3
43 97 7
44 97 5
45 107 4
46 101 11
47 97 23
48 101 4
49 113 7
50 131 5
51 149 4
52 113 3
53 113 26
54 127 3
55 181 5
56 137 3
57 163 3
58 139 7
59 127 29
60 127 4
61 131 5
62 149 3
63 151 3
64 137 8
"""
orders=[]
for line in certificate.strip().splitlines():
 l,p,d=map(int,line.split())
 assert all(p%i for i in range(2,p)) and p>2*l
 assert next(i for i in range(1,l) if pow(p,i,l)==1)==d
 if not verify(l,p,d):
  raise ArithmeticError((l,p,d))
 orders.append(l)
 print('Verified',l,p,d)
assert orders==list(range(7,65))
print('All 58 certificates passed')
