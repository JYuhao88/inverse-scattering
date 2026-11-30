# What an elliptic or circular outer-wall section forces on the inner wall

Let a smooth bounded sound-soft inner obstacle be strictly inside a smooth bounded outer one in three dimensions, both with connected exteriors. Fix one unit incident direction \(d\) and \(k>0\). Suppose their complex far fields agree. For a real ellipse on the outer wall write
\[
 X(t)=c+A\cos(t)e+B\sin(t)f,\qquad g=e\times f ,
\]
where \(e,f\) are orthonormal and \(A\ge B>0\). For \(y\) on the inner wall let \(p=(y-c)\cdot e,\ h=(y-c)\cdot f,\ l=(y-c)\cdot g\). If \(A>B\), the inner wall must meet **both** planar sets
\[
 h=0,\qquad \pm p\ \ge\ \sqrt{A^2-B^2}\sqrt{1+l^2/B^2}.
\]
An open arc of the ellipse anywhere on the outer wall suffices. Indeed a matched smooth outer wall is real analytic. The parameters where its local defining equation vanishes on an interval of the real ellipse are open and closed on the parameter circle. Closedness follows by compactness of the wall and the one-variable identity theorem in a wall chart at a limit point. Thus the entire ellipse lies in the wall. [Analyticity of a matched outer wall](analytic-boundary.md#the-outer-boundary-must-be-real-analytic)

## The continuation test for an ellipse

The inner total field vanishes on that ellipse. On the real exterior this field equals the incident plane wave minus the outgoing single-layer potential over the inner wall with density its physical normal derivative. Continue the kernel along \(t=\pm i s\) for \(s\ge0\). Its squared distance uses the complex bilinear dot product. Writing \(u=\cosh s,\ \Delta=A^2-B^2\) gives
\[
 Q_y=(X-y)\cdot(X-y)
   =\Delta u^2-2Apu+B^2+p^2+h^2+l^2\mp 2iBh\sinh s .
\]
At \(s=0\) the real distance to every source is positive. For \(s>0\) the only sources that can reach the principal square-root cut have \(h=0\). The real quadratic then has a nonpositive value at some \(u\ge1\) exactly when
\[
 p>0,\qquad B^2p^2\ge\Delta(B^2+l^2).
\]
For example, multiplying the quadratic by \(\Delta\) completes the square to \((\Delta u-Ap)^2+\Delta(B^2+l^2)-B^2p^2\). The last inequality and \(p>0\) put the vertex at \(Ap/\Delta\ge1\). This yields the stated forward region, including its edge. [Lean proof of the cut criterion](../InverseScattering/EllipticSection.lean) · [Physical layer representation, Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

Suppose the inner wall misses the region. At each finite path point the whole compact source then avoids the cut locally, and the integral with the principal square root is holomorphic as a function of \(t\). The incident wave and the layer agree on the real arc, hence along either imaginary ray by continuation. For large \(u\), uniformly in the source, \(\Re Q_y\ge\Delta u^2/2\) and \(|\Im Q_y|=O(u)\). The principal square root has real part at least \(\sqrt{\Delta/2}\,u\), and bounded imaginary part by \(2\Re\sqrt Q\Im\sqrt Q=\Im Q\). Thus the kernel and its integral are \(O(1/u)\) at fixed \(k\). Choose the sign of \(s\) so \(|\exp(ik d\cdot X)|\ge1\). This contradicts equality. The same calculation based at the opposite vertex replaces \(e\) by \(-e\). The argument needs the location of the actual source section \(h=0\), even when the obstacle has a large support function in the \(e\)-direction. [Holomorphy of the integrated kernel](../InverseScattering/HolomorphicLayer.lean) · [Quantitative square-root and kernel estimates](../InverseScattering/ComplexEscape.lean)

## The circle and the incident direction

For \(A=B=a\) the quadratic term cancels. If \(d\cdot f\ne0\), matching forces the inner wall to hit \(h=0,\ p\ge0\). Suppose it misses that closed half-plane. At each finite \(s>0\) the cut is avoided, since for \(h=0\) only \(p>0\) can reach it. Compactness also gives a positive minimum of \(\sqrt{p^2+h^2}\) over the wall. Uniformly in \(y\),
\[
  Q_y/u=(a^2+|y-c|^2)/u-2a(p\pm i h\tanh s).
\]
Consequently \(c_1u\le|Q_y|\le c_2u\) on the tail for some positive constants. The layer grows at most as \(C\exp(C\sqrt u)/\sqrt u\). With the growing choice of sign the incident modulus is \(\exp(ka|d\cdot f|\sinh s)\), which grows faster. This proves the half-plane condition. Rotating the basis \(e,f\) *within a fixed circle plane*, it holds at every vertex provided \(d\) has nonzero projection into that plane. Indeed the orientations with \(d\cdot f\ne0\) are dense and a subsequence of their inner-wall witnesses converges on the compact wall. This argument uses the closed half-plane, including the center line.

## Equatorial sections of ring tori

For a ring torus of revolution with outer meridian
\[
 ((\rho-R)/A)^2+((z-z_0)/B)^2=1,\qquad R>A>B>0 ,
\]
apply the ellipse test to each generating ellipse. For each horizontal unit vector \(e\), take \(c=Re+z_0e_z,\ f=e_z\) and \(g=e\times e_z\). The inner wall contains a point \(y\) with
\[
 y_z=z_0,\qquad y\cdot e\ge R+\sqrt{A^2-B^2}\sqrt{1+(y\cdot g)^2/B^2}.
\]
It follows from the support-function characterization of a closed convex hull that the convex hull of the inner wall's equatorial section contains the equatorial disk of radius \(R+\sqrt{A^2-B^2}\). In particular an outer torus with \(R=3,A=1,B=0.6\) and an inner circular torus with the same center line and tube radius \(0.5\) have different far fields at every \(k>0\), for every incident direction. The latter is strictly enclosed and reaches only radius \(3.5\) in the equatorial plane, below the required \(3.8\).

For a vertically elongated elliptic meridian, write the vertical semiaxis as \(A\) and the radial one as \(B<A\). For each horizontal unit vector \(e\) interchange the major and minor directions in the ellipse formula. On the vertical plane \(y\cdot e=R\) the inner wall must reach both heights \(z_0\pm\sqrt{A^2-B^2}\) or further, with the bound multiplied by \(\sqrt{1+(y\cdot(e\times e_z))^2/B^2}\) at each witness. A strictly enclosed inner wall lying in the open slab between those heights therefore fails to match at every frequency.

For a circular ring torus with \(A=B=a<R\), the required disk has radius \(R\). For axial illumination every meridian already satisfies \(d\cdot f\ne0\). For arbitrary \(d\), the meridian planes with nonzero projected \(d\) are dense in azimuth. For clarity, take a horizontal incident direction and an arbitrary desired horizontal vertex direction \(e\), even if \(d\cdot e=0\). Choose horizontal units \(e_n\to e\) with \(d\cdot e_n\ne0\), and angles \(0<\beta_n\to0\). In the meridian through \(e_n\), rotate the basis to
\[
 E_n=\cos\beta_n\,e_n-\sin\beta_n\,e_z,\qquad
 F_n=\sin\beta_n\,e_n+\cos\beta_n\,e_z,\qquad c_n=R e_n+z_0 e_z .
\]
Now \(d\cdot F_n\ne0\). The circle test gives an actual inner-wall point \(y_n\) with \((y_n-c_n)\cdot F_n=0\) and \((y_n-c_n)\cdot E_n\ge0\). Compactness gives a convergent subsequence \(y_n\to y\) in the inner wall. Because \(F_n\to e_z,\ E_n\to e,\ c_n\to R e+z_0 e_z\), the **limiting** witness has \(y_z=z_0\) and \(y\cdot e\ge R\). For any incidence with nonzero vertical component use \(f=e_z\) directly. This proves the claimed disk condition for every incidence. Lean checks that simultaneous equality and weak-inequality witnesses on a compact source persist at a limit of parameters for jointly continuous constraints. [Compact witness lemma](../InverseScattering/EllipticSection.lean)

As an example take \(R=3,\ a=1\). A coaxial inner torus in the same equatorial plane with major radius \(2.5\) and tube radius \(0.25\) lies strictly inside since \(0.5+0.25<1\), yet its equatorial radius reaches only \(2.75\). Its far field differs for every frequency and incidence, regardless of shell multiplicity. For other inner walls satisfying the disk test, the test leaves the possibility of matching open.

## How a nearby inner wall can obstruct the kernel path

A smooth, sufficiently close inner normal approximation can obstruct even pointwise avoidance of \(Q_y=0\) along a complex escape from a compact regular real-analytic outer wall \(\Gamma\). Here is a local argument uniform along \(\Gamma\). Fix a small \(\eta>0\). Suppose \(X=x+i v\) lies on the local complexification near \(\Gamma\), with \(|v|=\eta\). In a finite family of regular analytic defining charts, Taylor expansion of the real and imaginary parts of the defining equation gives \(\operatorname{dist}(x,\Gamma)=O(\eta^2)\) and \(\nabla F(x)\cdot v=O(\eta^3)\). The unit normal at the nearest wall point has scalar product \(O(\eta^2)\) with \(v/\eta\). Project that normal onto \(v^\perp\) and normalize, obtaining a unit vector \(w\). The signed distances (positive outside) of \(x\pm\eta w\) are \(\pm\eta+O(\eta^2)\) by the tubular-neighborhood Taylor formula.

Assume the inner domain contains all points of the outer domain at distance at least \(\eta/2\) from its wall and is strictly enclosed. Then the two endpoints are on opposite sides of the inner wall. They belong to the same real characteristic circle \(\{y: |x-y|=\eta,\ (x-y)\cdot v=0\}\). A connecting arc on that circle meets the inner wall, giving \(Q_y(X)=0\) for an actual source point. For small \(|v|\), the same Taylor bound prevents reaching the edge of a fixed collar around \(\Gamma\) from its real sheet before \(|v|\) reaches \(\eta\). Thus for close enclosures a proof based on keeping *every individual kernel* holomorphic all along such an escape can fail. The integrated field could continue by a different representation or by cancellations. [Related obstruction for the distance tube](polynomial-meridians.md)
