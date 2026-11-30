# A nested algebraic pair with disjoint positive critical abscissas

Let \(D\) have disk sections with real wall radius
\[
 r(z)=\sqrt{1-z^2}\,J(-z^2),\qquad |z|<1,
\]
where
\[
 D_1(t)=1+(10000t-100)^2,\quad
 D_2(t)=1+(10000t-2500)^2,\qquad
 J(t)=1+\frac1{10D_1(t)}-\frac4{5D_2(t)} .
\]
The pair is \(D_i=D\), \(D_o=2D\), with dilation about the origin. **Their full complex far fields differ at every positive wavenumber for one axial incidence.** The proof uses the [shared positive critical-abscissa obstruction](critical-ordinate-obstruction.md). A short [exact checker](../experiments/disjoint_critical_example.py) verifies the rational inequalities and integer polynomial elimination used below.

## Geometry and seed obstruction

For every real \(t\), \(J(t)\ge1/5\), and the rational function has no real poles. The real squared radius is analytic with simple zeros at \(\pm1\). The wall is smooth at the poles by these simple zeros, and smooth elsewhere by the nonzero radial derivative of the defining level. Its disk sections give a connected exterior and equatorial reflection.

For \(-1\le t\le0\), the positive bump in \(J\) has nonnegative derivative. For the negative term, \(|10000t-2500|\ge2500\) gives
\[
 J'(t)\ge -\frac{16000}{2500^3}.
\]
For \(0<z<1\) this implies
\[
 r'(z)=-\frac{z}{\sqrt{1-z^2}}
       \left[J(-z^2)+2(1-z^2)J'(-z^2)\right]<0 ,
\]
since \(1/5-32000/2500^3>0\). Contracting a point of the closed solid by any factor in \((0,1)\) decreases its transverse and axial radii, and the available wall radius increases as the absolute axial height decreases. At the original poles the contracted point lies strictly inside as well. Thus \(D\) is strictly star-shaped and \(\overline D\subset 2D\).

The positive analytic algebraic continuation is \(F(h)=\sqrt{1+h^2}\,J(h^2)\). Write \(x(h)=F(h)-h\), \(y(h)=F(h)+h\) and \(m=\min_{h\ge0}y(h)\), attained because \(y(h)\ge h\). The bound \(J\ge1/5\) ensures \(m>0\). On \(0\le h\le3/20\), one has \(10000h^2\le225\), so
\[
 x(h)\ge 1-\frac{4}{5(1+2275^2)}-\frac3{20}>\frac45 .
\]
At \(h=1/2\), the identity \(J(1/4)=1/5+1/[10(1+2400^2)]\) gives \(y(1/2)<3/4\), by the rational inequality \(20J(1/4)^2<1\). Hence \(m<3/4\).

At \(t=99/10000\), let \(B=J(t)+2(1+t)J'(t)\). The checker verifies \(B>0\) and \(tB^2>1+t\). Since \(F'(\sqrt t)=\sqrt{t/(1+t)}B\), this gives \(F'(\sqrt t)>1\) at a height below \(3/20\). At the equator \(x'=-1\), so \(x'\) vanishes before this point and turns positive somewhere in that early interval. For the outer wall \(x_o(h)=2x(h/2)\), \(y_o(h)=2y(h/2)\) and \(m_o=2m\). The joint required ordinate is \(m_*=\min(m,m_o)=m<E_i\). The first regular decreasing leg of either wall ends above \(4/5\), or above \(8/5\) for the dilation. Neither supplies the [initial-leg donor condition](shared-ordinate-seed.md#bootstrapping-from-one-initial-decreasing-leg). Both continued profiles stay positive and complete through arbitrarily large \(h\). In fact \(x(h)=1/(2h)+O(h^{-3})\) at infinity, with an eventually negative derivative by the convergent expansion in \(h^{-1}\).

## Exact algebraic separation

Put \(D(h)=10D_1(h^2)D_2(h^2)\) and \(N(h)=D(h)+D_2(h^2)-8D_1(h^2)\). Define the integer polynomial
\[
 P(h,v)=(v+h)^2 D(h)^2-(1+h^2)N(h)^2 .
\]
If \(v=x(h)\) is a real critical value of the positive branch, then \(P(h,v)=0\). At such a zero with \(v+h=F(h)>0\), differentiating \(P=D^2[(v+h)^2-F(h)^2]\) at fixed \(v\) gives \(P_h=2D^2F(1-F')=0\). Thus every physical critical value is a root of
\[
             R(v)=\operatorname{primitive}_v\operatorname{Res}_h(P,P_h).
\]
This implication allows extraneous resultant roots. The outer values are dilates by two of the inner values, so every common nonzero critical value would be a common root of \(R(v)\) and \(2^{49}R(v/2)\).

Exact elimination in \(\mathbb Z[v]\) gives \(\deg_h P=17\), \(\deg_v R=49\) and
\[
       \operatorname{primitive}_v\gcd\bigl(R(v),2^{49} R(v/2)\bigr)=v .
\]
In particular there is no shared positive critical abscissa, including among first-passage critical values. The physical obstruction therefore excludes a far-field match for this strictly nested pair, independently of shell eigenspace multiplicity.

Run the certificate from the repository root with SymPy installed.

```sh
python3 experiments/disjoint_critical_example.py
```

The checker uses rational and integer arithmetic throughout. It tests the degrees, the unit content of \(P\) in the elimination variable, and the final primitive gcd. No approximation to a fold location is required.
