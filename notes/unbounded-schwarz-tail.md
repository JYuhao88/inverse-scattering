# Axial uniqueness with an unbounded Schwarz meridian tail

Use the common axis and equatorial mirror, smooth connected exterior, and outermost regular equatorial wall germ as in the [finite-endpoint Schwarz criterion](monotone-schwarz-meridians.md). In addition to the finite-endpoint class there, allow a wall with equatorial radius \(R>0\) whose complexification has the branch
\[
 s=-iu,\qquad t=-im(u),\qquad -R-\eta<u<\infty,
\]
where \(m\) is real analytic and satisfies
\[
 m(-R)=R,\qquad m>0,\qquad m'>0,\qquad m(u)>u,qquad
 \limsup_{u\to\infty}\frac{u}{m(u)}<\frac14 .
\]
The graph near \(u=-R\) must be the continuation of the physical wall germ. No uniform complex width of the branch is needed at infinity.

For a pair in the resulting union of classes, equal full complex far fields for one axial plane wave at one positive frequency force equal equatorial wall germs, including for crossing comparisons. For connected walls that are real analytic everywhere this determines the solid. The new argument deals with an unbounded endpoint even if the two ordered complex tails approach one another arbitrarily closely.

## The physical Goursat solution

Order two distinct equatorial radii as \(R_i<R_o\). If the far fields match, the narrower body's total field vanishes on the wider equatorial patch as well as its own, by the same common exterior collar argument as for finite endpoints. Let the narrower branch be unbounded and write it as \(y=m(u)\). On the corresponding slice the physical meridian variables are \(z=-i(u+y)/2\) and \(\rho=(y-u)/2>0\). With \(\lambda=k/2\), let \(v\) be the real part of the continued total field multiplied by \(\sqrt\rho\). This real part on the two real variables \((u,y)\) satisfies
\[
 v_{uy}=V(u,y)v,\qquad V(u,y)=\lambda^2+\frac1{4(y-u)^2}.
\]
Use axial incidence \(e^{ikz}\). Equatorial reflection gives the opposite sign of incidence.

Choose \(x_0>R_i\) close enough to \(R_i\), let \(u_0=-x_0\), and write \(\phi(y)=v(u_0,y)\). The physical single layer on the exterior characteristic quadrant and local analytic Dirichlet extension at the inner equator give the entire seed leg \(y\ge m(u_0)\), as in the finite-endpoint proof. The gauge has the positive root there. The scattered seed and its first derivative have size \(O_k(e^{C_k\sqrt y})\), while the gauged incident term is \(\sqrt{(y-u_0)/2}\exp(\lambda(y+u_0))\). In particular
\[
 \phi'(y)\sim \frac{\lambda e^{\lambda u_0}}{\sqrt 2}\sqrt y\,e^{\lambda y}.
\]
[Physical seed estimates](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

The actual complexified field continues to a neighborhood of each compact piece of \(u\ge u_0,\ y\ge m(u)\). To construct it, fix \(u_0\le u\le U\) with \(m(U)\le Y\). Partition the first interval into short steps \([u_j,u_{j+1}]\) with \(u_{j+1}<m(u_j)\). This is possible because \(m(u)-u\) has a positive minimum there. For each step use a thin complex neighborhood of the rectangle with \(m(u_j)\le y\le Y\), enlarged slightly at its ends. The analytic coefficient avoids \(y=u\) and the whole short wall segment is a graph in the rectangle. The two data are the zero Dirichlet value on this wall and the characteristic value at \(u=u_j\) supplied by the previous step. The curved-wall Volterra construction gives a unique holomorphic solution there. Neighboring solutions coincide locally near the seed where they implement both data, and then agree on the connected overlap. The rectangles can be extended slightly to make these overlaps open without reaching \(y=u\). The first one uses the physical germ and seed leg. Arbitrary finite \(U,Y\) give compatible pieces. [Curved-wall Goursat construction](thick-lemniscate-goursat.md#a-goursat-continuation-with-data-on-a-curved-wall)

## A positive vertical derivative throughout the upper tail

Choose \(\beta<1/4\) strictly above the limsup, and \(B>\lambda^2\) with \(2\sqrt{B\beta}<\lambda\). Then \(u-u_0\le\beta y+C_0\) uniformly for \(y\ge m(u)\). In particular \(y-u\) grows uniformly with \(y\). Choose \(Y_0\) large so that \(V\le B\) for \(y\ge\max(Y_0,m(u))\) and \(\phi\) is increasing on \([Y_0,\infty)\). Write \(b(u)=\max(Y_0,m(u))\). We have \(v(u,b(u))\ge-C\): the terms with \(b(u)=m(u)\) are zero, and the others lie on a compact part of \(y=Y_0\). Integrating the PDE gives the identity
\[
 v(u,y)=v(u,b(u))+\phi(y)-\phi(b(u))
   +\int_{u_0}^u\int_{b(u)}^y V(s,t)v(s,t)\,dt\,ds
 \qquad (y\ge b(u)).
\]
It follows by first integrating \(v_{uy}\) at fixed height to get \(v_y(u,y)\), then integrating in \(y\) from \(b(u)\) to \(y\). This uses no derivative of \(b\). Since \(b\) is increasing, every integration rectangle lies in the active domain.

The inhomogeneous term is bounded below by \(-C\). The integral operator \(K\) is positive, and its \(j\)-th iterate on the constant function \(1\) is bounded by \(\bigl(B(u-u_0)(y-Y_0)\bigr)^j/(j!)^2\). Indeed the ordered horizontal intervals and ordered vertical intervals give the two factorials after discarding the lower wall constraint. Iterating the integral equation on compact pieces and letting the remainder tend to zero therefore gives
\[
 v(u,y)\ge -C\exp\bigl(2\sqrt{B(u-u_0)(y-Y_0)}\bigr),
\]
using \(\sum_{j\ge0} a^j/(j!)^2\le e^{2\sqrt a}\) for \(a\ge0\).

For the derivative, use the identity without any lower-limit boundary term:
\[
 v_y(u,y)=\phi'(y)+\int_{u_0}^u V(s,y)v(s,y)\,ds.
\]
The negative contribution is bounded by \(C B(u-u_0)\exp(2\sqrt{B(u-u_0)(y-Y_0)})\). Since \(2\sqrt{B\beta}<\lambda\), this is \(o(\sqrt y\,e^{\lambda y})\), uniformly on the active sections. Thus for all large \(y\),
\[
 v_y(u,y)\ge c\sqrt y\,e^{\lambda y}\qquad (y\ge b(u))
\]
for a fixed \(c>0\). Once \(m(u)\) itself is large, the zero there excludes any further zero at the same \(u\) and larger height. Also, on a compact \(u\) interval choose one fixed \(Y_*\) above the corresponding heights \(b(u)\). The field is bounded below at \(Y_*\) by continuity, and integrating the displayed lower bound gives \(v(u,y)\to+\infty\) uniformly on this compact interval.

## Comparing the two wall traces

If the wider complex branch reaches the characteristic line \(u=u_0\), its height is above the narrower branch there. The physical layer continues its zero trace from the wider equator to that line. The overlap at the seed leg then brings the wider trace into the same Goursat solution. Any first finite intersection of the two branches is impossible. Their characteristic slopes are positive, so if unequal their ratio violates the root-of-unity condition. If equal, their distinct holomorphic wall germs have a common noncharacteristic tangent, which is impossible by the double-factor harmonic-jet argument. The narrower and wider wall germs are distinct because their heights differ at entry. [Complex crossing and tangency](complex-wall-intersections.md#the-local-obstruction)

If both endpoints are unbounded, the wider branch therefore stays strictly above the narrower one. Its purported zero value contradicts the positive-derivative conclusion on the vertical segment between their respective heights. If the wider branch has a finite endpoint after entering the strip, then its \(u\) remains in a compact interval while its \(y\) diverges. The uniform divergence \(v(u,y)\to+\infty\) rules out its zero trace. A finite wider endpoint before the seed can be treated wholly by the exterior layer: if that endpoint is strictly greater than \(R_i\) in the original \(x\) coordinate, the terminal branch has both characteristic coordinates in the exterior quadrant and the incident exponential dominates. Otherwise one can choose the seed close enough to \(R_i\) for the wider branch to enter.

When the narrower wall has a finite endpoint and the wider wall has an unbounded endpoint, a first intersection is forced since the narrower height diverges at a finite \(x\) where the wider height is finite. The finite-endpoint Goursat construction reaches that first intersection, and the same tangent obstruction applies. The two finite endpoints and equal equatorial radii use the earlier arguments. [Finite endpoint and equal-radius cases](monotone-schwarz-meridians.md#exhausting-the-possible-relative-positions)

## A rational family with thick, asymptotically close levels

Take \(A>0\), \(D>1\), \(\eta>0\), \(9/25<b_0<1\) and \(b_0+\eta/D^2<1\). On \(|z|<A\) use the real body of revolution with squared radius
\[
 \rho_{\mathrm{wall}}^2=A^2(1-z^2/A^2)\left(b_0+\frac{\eta}{D^2-z^2/A^2}\right).
\]
It has regular analytic poles, since the factor at \(z^2/A^2=1\) multiplying \(1-z^2/A^2\) is positive and finite. The radius decreases strictly with \(|z|\), so the domain and its exterior are connected and the maximum radius is equatorial. The pole and equator radii differ since \(b_0+\eta/D^2<1\), and central symmetry puts any possible sphere center at the origin.

Along \(z=-i\tau\), put \(r(t)=\rho_{\mathrm{wall}}(-iAt)/A\) for \(t=\tau/A\ge0\), with the positive radius. Then
\[
 r(t)^2=(1+t^2)\left(b_0+\frac{\eta}{D^2+t^2}\right),\qquad
 r'(t)=\frac{t}{r(t)}\left(b_0+\frac{\eta(D^2-1)}{(D^2+t^2)^2}\right).
\]
The bracket is at most \(b_0+\eta/(D^2+t^2)<1\), giving \(0\le r'<1\). Thus \(x=A(r-t)\) decreases strictly from \(R\) to \(-\infty\) and \(y=A(r+t)\) increases strictly along the same regular Schwarz branch. Positivity of \(r\) gives \(m(u)>u\). Since \(r(t)/t\to\sqrt{b_0}\),
\[
 \frac{u}{m(u)}\longrightarrow \frac{1-\sqrt{b_0}}{1+\sqrt{b_0}}<\frac14.
\]
Varying \(A\) alone gives strictly nested homothetic walls with arbitrary scale ratio. For fixed \(b_0,D,\eta\), expansion at infinity gives
\[
 m_A(u)=\frac{1+\sqrt{b_0}}{1-\sqrt{b_0}}u
         +\frac{(b_0+\eta)A^2}{\sqrt{b_0}\,u}+O(u^{-3}).
\]
Thus distinct thick homothetic walls in this example have the same characteristic asymptote and the tail gap tends to zero. The positive-derivative test separates them at every positive frequency. A separate comparison permits any limsup slope greater than one and treats this example for the wider range \(b_0>0\) with the other geometric conditions kept. [Incoming wave comparison](incoming-wave-cone.md)
