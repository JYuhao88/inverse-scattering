# Axial continuation tests for bodies of revolution

For axial incidence, the total field on a single exterior interval of the symmetry axis determines the whole exterior field. This reduces the matching problem to one complex-variable germ and gives two tests. A common germ must admit continuation outside the smaller body's meridional projection. Independently, a polynomial radial outer wall cannot match an arbitrary enclosed body whose axial support lies below the threshold in (7). The latter restriction places no separate bound on the transverse size.

## The axis germ and its domain of continuation

Write \(u(\rho,z)\) for a rotation-invariant Helmholtz solution and \(f(z)=u(0,z)\). Near an exterior axial point, analytically continue \(f\) in its one complex variable. Then
\[
 u(\rho,z)=\frac1\pi\int_0^\pi
       f(z+i\rho\cos\theta)\cos(k\rho\sin\theta)\,d\theta.
 \tag{1}
\]
Indeed \(f(z+ix)e^{iky}\) solves \((\Delta+k^2)u=0\) whenever the argument of \(f\) stays in its analytic disk. Average over the rotations of \((x,y)\) and pair \(\theta\) with \(2\pi-\theta\) to get the right side. This gives an analytic rotation-invariant solution with axis value \(f\). Any such solution has a power series \(\sum_{j\ge0}a_j(z)\rho^{2j}\), with \(4(j+1)^2a_{j+1}=-(\partial_z^2+k^2)a_j\); it is therefore unique locally. Analytic continuation in the connected exterior gives the global determination from an interval. In particular two coaxial obstacles at axial incidence have the same full far field exactly when their axis values coincide on one interval in the common exterior tail. [Henrici's axis-data representation as used by Bazer–Hochstadt](https://www.numdam.org/article/CM_1964__16__205_0.pdf) · [Millar on singularities for the axisymmetric boundary](https://doi.org/10.1137/0510063)

For an obstacle \(D\), let \(g=\partial_\nu u_D\) be the physical Neumann trace and set \(Z\in\mathbb C\) on the complexified axis. The normalized scattered axis germ from large positive real \(Z\) is
\[
 H_D(Z)=e^{-ikZ}u_D^s(0,Z)
   =-\frac1{4\pi}\int_{\partial D}
       \frac{e^{ik(R_y(Z)-Z)}}{R_y(Z)}g(y)\,dS_y,\qquad
 R_y(Z)^2=(Z-y_z)^2+\rho_y^2.
 \tag{2}
\]
For each \(y\), the branch \(R_y(Z)=(Z-y_z)\sqrt{1+\rho_y^2/(Z-y_z)^2}\), with the square root principal, continues this germ off the closed segment \([y_z-i\rho_y,y_z+i\rho_y]\). For a compact axisymmetric obstacle the union of these segments over the wall equals the orthographic projection
\[
 K_D=\{y_z+i y_1:y\in\overline D\}.
\]
At every populated real height, a largest transverse radius is attained on the wall and its rotation orbit projects onto the whole vertical interval of that slice. This also accounts for annular slices. On compact subsets of \(\mathbb C\setminus K_D\), the denominator is separated from zero uniformly over the source. Thus (2) is a single-valued holomorphic continuation to \(\mathbb C\setminus K_D\). The real branch it represents on the negative axis is obtained by continuation from positive infinity in the complex plane. The physical branch from negative real \(Z\) uses positive distance instead.

At complex infinity \(R_y(Z)=Z-y_z+O(Z^{-1})\) uniformly, so \(H_D(Z)=O(Z^{-1})\) in all directions. Its branch from infinity cannot extend to an entire function. Liouville would give \(H_D=0\), then (1) and unique continuation would give a zero scattered field, which leaves a nonvanishing incident plane wave on the wall. If a strictly nested pair matches, the outer germ from infinity admits (2) throughout the complement of the smaller projection. A singularity witnessed by continuation in that complement would exclude the match. The source segments alone do not locate singularities of the integrated field. [Colton–Kress, physical Green formula, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

For any smooth rotational body under axial plane, sine or cosine incidence, the normalized germ has no global single-valued meromorphic extension. A stronger statement for walls with suitable algebraic meridians forces every compact carrier of a single-valued germ to contain a nontrivial connected compact set. Polynomial lemniscate walls impose a separate condition on the location of the projected inner body. [Meromorphic exclusion](complex-source-obstruction.md) · [Connected subsets of the carrier](axial-singularity-carrier.md) · [Focal location](lemniscate-focal-test.md)

## A single real axial carrier cannot be a finite pole

For a nonempty smooth axisymmetric sound-soft obstacle at axial incidence, \(H_D\) cannot be rational with only one finite pole at a real point \(a\). This strengthens the exclusion of an entire germ.

Suppose \(H_D(Z)\) is such a rational function, with pole order \(M\). Its decay at infinity makes it a linear combination of \((Z-a)^{-m}\), \(1\le m\le M\). These Laurent terms are spanned by the axis restrictions of the first \(M\) axial outgoing spherical multipoles about \(a e_z\), after multiplying each by \(e^{-ikZ}\). In fact \(P_\ell(1)=1\), and \(e^{-ikZ}h_\ell^{(1)}(k(Z-a))\) is a polynomial in \((Z-a)^{-1}\) with lowest power one and highest power \(\ell+1\) of nonzero coefficient. By (1), the corresponding finite sum gives \(u_D^s\) throughout the connected exterior off the center. In coordinates \(r=|x-ae_z|>0\), \(\mu=(z-a)/r\), it has the form
\[
 u_D^s=e^{ikr}r^{-M}P(r,\mu),\qquad \deg_rP\le M-1,
 \tag{3}
\]
where \(P\) is a complex polynomial. The same formula defines an analytic field on all real space off the center. [Spherical Hankel polynomial](https://dlmf.nist.gov/10.49)

On a real meridian wall arc off the axis, the Dirichlet condition gives
\[
 P(r,\mu)P^\#(r,\mu)-r^{2M}=0,\qquad
 e^{ik r(1-\mu)}=-e^{ika}r^M/P(r,\mu),
 \tag{4}
\]
where \(P^\#\) is the polynomial with conjugate coefficients. The first polynomial is nonzero by its radial degree. Choose a nontrivial subarc in the smooth locus of one irreducible complex plane-curve component of its zero set. This is possible because after factoring there are finitely many component intersections and singular points, and the coordinates \((r,\mu)\) are regular on the meridian off axis. On the compact normalization of the complex projective curve, the coordinate functions \(r,\mu\) and the right side of (4) are meromorphic. The denominator does not vanish identically, since it is nonzero on the real wall subarc. The identity theorem continues the second identity throughout the normalization away from finitely many poles. If \(r(1-\mu)\) were nonconstant there, it would have a pole, at which its exponential has an essential singularity. This contradicts the meromorphic right side.

Thus \(r-(z-a)=C>0\) on that subarc, since its points are off axis. The arc lies on the paraboloid \(\rho^2=2C(z-a)+C^2\). Rotation invariance makes an open patch of this paraboloid nodal for the field (3) plus the incident plane wave. The full paraboloid is a connected real-analytic surface avoiding \(a e_z\), so the extended total field would vanish on the entire paraboloid. It is unbounded, while the scattered field in (3) decays at real infinity and the incident wave has modulus one. This contradiction excludes the finite pole.

## A characteristic-coordinate clearance test

The complex meridian coordinates \(w=z+i\rho\), \(v=z-i\rho\) give the following exact criterion for continuing the actual physical layer from a real meridian arc. For a real source let \(\alpha=y_z+i y_1\) and \(\beta=y_2\). Then
\[
 Q_y=(w-\alpha)(v-\bar\alpha)+\beta^2.
 \tag{5}
\]
In particular \(Q_y\) lies on the principal cut \((-\infty,0]\) exactly when
\[
 \alpha\in[w,\bar v],\qquad
 \beta^2\le |w-\alpha|\,|\bar v-\alpha|.
 \tag{6}
\]
Indeed the product in (5) equals \((w-\alpha)\overline{(\bar v-\alpha)}\). It is real and nonpositive exactly when the two vectors from \(\alpha\) are oppositely directed or one vanishes. This is the closed segment condition, and on it the product equals the negative of the product of their lengths. Thus keeping the whole projected segment outside \(K_D\) suffices for principal-branch continuation. A simpler sufficient condition is that \(w\) and \(\bar v\) lie in the same open half-plane disjoint from \(K_D\). For example, \(\Re w,\Re v>\max_{\overline D} y_z\) works without a transverse bound. This criterion concerns the actual source kernels and can also be used for nonconvex projections.

Consider a radial outer wall of revolution with \(r=R(\mu)\), \(\mu=z/r\), where \(R\) is a positive real polynomial on \([-1,1]\) of degree \(n\ge1\) with positive leading coefficient. Write \(\mathcal R(t)=R((t+t^{-1})/2)\) and assume
\[
 H=\inf_{s\ge1}\frac{\mathcal R(s)}s>\max_{\overline D}y_z.
 \tag{7}
\]
Here the upper pole is the choice \(\mu=1\). For using (7) as a standalone test assume also \(\mathcal R(s)>0\) for every real \(s\ge1\), as in the examples below. On the radial meridian \(w=t\mathcal R(t)\), \(v=t^{-1}\mathcal R(t)\), both real endpoints at \(t=s\ge1\) then have axial coordinate at least \(H\). For a fixed sufficiently small \(\theta<0\), both \(\Re w,\Re v\) remain above \(\max y_z\) on the entire ray \(t=s e^{i\theta}\). On any compact part this follows from the strict margin and continuity. On the tail \(w\sim c_ne^{i(n+1)\theta}s^{n+1}\), \(v\sim c_ne^{i(n-1)\theta}s^{n-1}\), where \(c_n>0\) is the leading Laurent coefficient. These estimates are uniform for small \(\theta\). When \(n=1\) use \(v\to c_1\ge H\) instead.

Let \(D\) be strictly inside the reference wall and suppose its far field matches for incidence \(+e_z\). The physical total field of \(D\) vanishes on the outer wall, including the real arc at the starting parameter \(t=e^{i\theta}\). All source kernels avoid the principal cut on the complex ray by (6). Compact source support gives local holomorphy of their integral in a neighborhood of every finite point of the ray. The identity theorem on overlapping neighborhoods propagates the zero from the real arc. On the tail, \(Q_y\asymp s^{2n}\) in modulus uniformly in \(y\). For \(n\ge2\) the term \(wv=\mathcal R(t)^2\) dominates the source terms. For \(n=1\) use \(Q_y/w\to c_1-\bar\alpha\), whose real part is separated from zero by (7). Therefore the layer is \(O(s^{-n}\exp(Ck s^n))\). The incident modulus \(|e^{ik(w+v)/2}|\) is at least \(\exp(c k s^{n+1})\), by taking \(\theta<0\) sufficiently small so \(\sin((n+1)\theta)<0\). Cancellation is impossible at any positive frequency. For incidence \(-e_z\), reverse the sign of \(\theta\); reflection of the spatial profile gives the lower-slab version of (7). [Outgoing layer and complex parameter holomorphy](../InverseScattering/HolomorphicLayer.lean)

Two explicit thresholds illustrate (7).

- For \(R(\mu)=A+B\mu\) with \(A>B>0\), one has \(H=B/2\).
- For \(R(\mu)=A+B\mu^2\) with \(A,B>0\),
  \[
  \frac{\mathcal R(s)}s=\frac{A+B/2}{s}+\frac B4s+\frac{B}{4s^3}
                \ge \sqrt{B(A+B/2)}.
  \]
  In particular \(R=2+\mu^2\) excludes any strictly enclosed inner obstacle with \(\max y_z<\sqrt{5/2}\).

There are nonconstant examples arbitrarily close to the sphere in the smooth topology for which this upper-support threshold tends to the upper pole. For \(R_m(\mu)=1+e^{-\sqrt m}\mu^{2m}\), the defining functions converge in every fixed \(C^j([-1,1])\) norm by polynomial derivative bounds. On writing \(s=e^q\), \(q\ge0\), the expression in (7) is \(e^{-q}(1+e^{-\sqrt m}\cosh^{2m}q)\). For any fixed \(\eta>0\) it is at least \(e^{-\eta}\) on \([0,\eta]\), and its second term tends uniformly to infinity on \([\eta,\infty)\), since there \(2m\tanh q>1\) for large \(m\). Thus \(\liminf H_m\ge1\), and evaluation at \(q=0\) gives \(H_m\to1\). Every prescribed positive upper-pole clearance is therefore enough for this sequence from some index onward. For each fixed profile, the derivative of \(\mathcal R(s)/s\) at \(s=1\) is \(-R(1)\), so the test leaves some strictly nested placements arbitrarily near its upper pole open. [Related circumradius and characteristic-radius criterion](radial-layer-escape.md)

## A Poisson bound for nodal wall patches in the exterior complex domain

A different complex coordinate \(W=r-z\), with \(r^2=\rho^2+z^2\), gives a quantitative test for a general axisymmetric reference field. Assume \(\overline D\subset\{|y|\le a\}\), \(a>0\), fix \(k>0\), and let
\[
 G_0=\frac{\sqrt2}{4\pi}\|g\|_{L^1(\partial D)},\qquad
 L(W)=10\sqrt{a|W+a|},\qquad
 b(t)=\left[\log\!\left(\frac{G_0}{L(it)}\right)+5ka-\frac{k|t|}{2}\right]_+ .
\]
Here \(g\) is the physical Neumann trace from (2), and \(G_0>0\) since a vanishing trace would leave the incident plane wave on the wall in the single-layer formula. Every off-axis point on a smooth rotationally invariant nodal wall of the exterior total field satisfies, with \(r>0\) and \(W=r-z>0\),
\[
 r\le L(W)
 \exp\!\left(\frac1\pi\int_{\mathbb R}\frac{W\,b(t)}{W^2+t^2}\,dt\right).
 \tag{8}
\]
The same bound applies to a strictly enclosing coaxial comparison in a putative match. The test allows walls inside the stated bound and gives no unrestricted exclusion of close enclosures.

For the proof, use complex \(z=r-W\), \(\rho^2=2rW-W^2\) and \(X=(\rho,0,z)\). Both signs of \(\rho\) give the same integrated field by rotational invariance of the wall and the density. The individual squared distances satisfy
\[
 |Q_y-r^2|\le4a(|r|+|W|)+a^2,\qquad
 Q_y=r^2-2z y_z-2\rho y_1+|y|^2 .
\]
Indeed \(|z|,|\rho|\le |r|+|W|\). On \(\Re W\ge0,\ |r|>L(W)\), the bound is less than \(|r|^2/2\). For this, \(L(W)\ge10a\), \(|r|^2>100a|W|\), and the three terms \(8a|r|,\ 8a|W|,\ 2a^2\) together are less than \(0.9|r|^2\). The physical outgoing kernel uses the root \(s_y=r\sqrt{Q_y/r^2}\) with the inner square root principal. There \(|s_y|\ge|r|/\sqrt2\), and by rationalizing the square root,
\[
 |s_y-r|\le 4a(1+|W|/|r|)+a^2/|r|.
\]
This kernel integral is holomorphic on the open domain determined by the strict squared-distance bound. Away from \(\rho=0\) one can choose a local holomorphic root; at \(\rho=0\) the source integral is locally an even holomorphic function of the auxiliary \(\rho\), so its Taylor series descends to \(\rho^2\). Denote the resulting total field by \(U(r,W)\). On positive real \(r\) and real physical points in the domain it agrees with the exterior total field.

A real nodal wall is contained in the real common zero set of \(U\) and \(U^\#(r,W)=\overline{U(\bar r,\bar W)}\). At a common zero above the floor, the signed kernel bound and its conjugate give
\[
 \log(|r|/G_0)+k|\Im W|
 \le 5ka+\frac{4ka|W|}{|r|}.
 \tag{9}
\]
In fact the incident modulus is \(\exp(-k\Im(r-W))\), while the outgoing kernel is bounded by \(\sqrt2\,|r|^{-1}\exp(-k\Im r+k|s_y-r|)\). Conjugation reverses \(\Im W\). Inequality (9) gives \(|r|\le B+|W|\) for a constant \(B\), since \(|r|\ge|W|\) makes its right side at most \(9ka\). At \(W=it\) it gives \(\log(|r|/L(it))\le b(t)\), since \(4a/|r|\le1/2\). Thus \(b\) is continuous and compactly supported and gives an explicit upper bound for the actual imaginary-axis fibers.

Let \(Z_{\mathrm{curv}}\) be the set of nonisolated common zeros within \(\Re W>0,\ |r|>L(W)\), and define the fiber envelope
\[
 v(W)=\sup\bigl(\{0\}\cup
       \{\log(|r|/L(W)):(r,W)\in Z_{\mathrm{curv}}\}\bigr).
\]
The set of nonisolated common zeros is relatively closed. No local curve branch can be vertical over \(W\): such a branch would give both identities on an open piece of the \(r\)-fiber, so both would vanish identically on that fiber's connected region \(|r|>L(W)\). This contradicts the fixed-\(W\) upper bound for \(|r|\) from (9). The same argument rules out a common zero set of local complex dimension two. Thus each nonisolated point has a local complex curve branch with nonconstant \(W\).

The envelope is upper semicontinuous. A positive limsup along a sequence of fibers is realized in the limit by a convergent subsequence of nearly maximizing radii, since (9) supplies a local upper bound and positivity keeps the sequence strictly above the floor in the limit. Relative closedness applies there. At a positive envelope value a maximizer exists by the same argument. At such a point choose a normalized local curve parameter \(t\) with \(W=W_0+t^m\), \(m\ge1\). Along the parameter disk \(\log|r|\) is harmonic because \(r\ne0\), and \(\log L(W)\) is harmonic because \(W+a\) has no zero on the right half-plane. The mean value formula in \(t\) gives the submean inequality in \(W\) for their difference at the maximizer, since each point on the normalized branch belongs to \(Z_{\mathrm{curv}}\). At every point where \(v=0\), including a projection where all curve branches meet the cutoff in the limit, the submean inequality follows directly from \(v\ge0\). This proves subharmonicity and needs no global irreducible component across the moving cutoff.

On the boundary \(\Re W=0\), any positive limsup of \(v\) comes from a convergent source-radius subsequence that stays strictly above the floor. The limit is a common zero of the continued field there, so (9) bounds that limsup by \(b\). The Poisson integral of \(b\) is harmonic, nonnegative and has boundary values \(b\). Subtract it from \(v\) and subtract also \(\varepsilon\Re\sqrt W\). On right semicircles with growing radii the last term dominates the at-most-logarithmic growth of \(v\) uniformly, while the boundary limsup on the imaginary axis is nonpositive. The half-disk maximum principle and then \(\varepsilon\downarrow0\) bound \(v\) by the Poisson integral. On the positive real axis this is the exponent displayed in (8).

An off-axis smooth meridian arc is nonconstant in the real \((r,W)\) coordinates, which form a regular change of coordinates there. If a wall point lies above the floor, a short real wall arc lies in the open complex domain and supplies accumulating real common zeros. Thus the point belongs to \(Z_{\mathrm{curv}}\) and (8) follows from the envelope. Points below the floor meet (8) directly. A sharper nonnegative continuous compactly supported majorant of the imaginary-axis common zero fibers can replace \(b\) in the same proof. In particular, showing that no common zero lies above the floor on the relevant bounded imaginary-axis interval excludes real nodal wall patches above the floor.
