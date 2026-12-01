# Two finite cusps exclude all small-capacity comparisons

Set \(\eta=1/1024\). Take the outer reference solid \(O\) with filled horizontal sections
\[
 -2<z<2,\qquad
 \rho<r(z)=\sqrt{4-z^2}\left[1+\big((z-1)^2+\eta^2\big)^{2/3}
                              +\big((z+1)^2+\eta^2\big)^{2/3}\right].
 \tag{1}
\]
All fractional powers on the real meridian are positive real powers. The squared radius is real analytic, positive on \((-2,2)\), and has simple zeros at both poles. The level equation based on the squared radius then shows that the wall is smooth and analytic, including at the axis. The exterior is connected because every exterior point can reach infinity radially in its horizontal plane.

**Theorem.** Let \(D\) be any nonempty bounded connected smooth sound-soft solid with connected exterior and Newtonian capacity less than \(3/16\), in the convention \(\operatorname{cap}(\overline B_R)=R\). Then \(D\) and \(O\) have different full far fields at every positive wavenumber for axial plane incidence. If \(D\) is invariant under rotations about the reference axis, the conclusion holds for every single plane-wave incidence direction. The two obstacles may be nested, disjoint, or crossing.

The argument uses the capacity of the closed solid. No star-shapedness, reflection symmetry of \(D\), trapping condition, or gap between the full walls is needed. The threshold certifies at least one accessible complex probe. It gives no uniform difference between the measured amplitudes as \(k\) varies.

## Capacity gives one clear escaping ray

For a compact nonempty \(K\subset\mathbb R^3\) use
\[
 \operatorname{cap}(K)=
 \left[\inf_{\mu(K)=1}\iint |x-y|^{-1}\,d\mu(x)d\mu(y)\right]^{-1},
\]
where the infimum is over probabilities supported on \(K\), with reciprocal infinity interpreted as zero. For any orthogonal projection of \(K\) to a plane, lift a probability on its image by choosing the maximum of the omitted coordinate in each compact fiber. This selector is Borel because the maximum is upper semicontinuous, as follows by compactness along any converging sequence of image points. Pair distances can only increase under this lift. If the image contains a disk of radius \(b>0\), its uniform probability has energy at most \(4/b\): for each \(x\) in the disk the unnormalized integral is at most \(\int_{|h|\le 2b}|h|^{-1}dh=4\pi b\), and the area normalization is \(\pi b^2\). Thus
\[
             \operatorname{cap}(K)\ge b/4.
 \tag{2}
\]

First suppose \(K=\overline D\) is invariant under axial rotations. Its attained cylindrical radii form an interval \([m,M]\) by connectedness and continuity. Its horizontal projection contains the annulus with those radii, hence a disk of radius \((M-m)/2\) if \(M>m\). Its heights form an interval \([z_-,z_+]\) for the same reason. Every populated height has a full circle of radius at least \(m\). Projection to a fixed vertical plane consequently contains \([-m,m]\times[z_-,z_+]\), including a disk of radius \(\min(m,(z_+-z_-)/2)\) when this radius is positive.

Use the two closed outward rays
\[
 L_\pm=\{(\rho,0,\pm1):\rho\ge r(\pm1)\},\qquad p_\pm=(r(\pm1),0,\pm1).
\]
If both rays are within distance \(1/4\) of \(K\), compactness supplies two points of \(K\) at those distances. The bracket in (1) is at least two at either mark, since the opposite radicand is at least four. Thus \(r(\pm1)\ge2\sqrt3>5/2\), giving \(M\ge9/4\), and the two hits have \(z_+-z_-\ge3/2\). For \(m<3/4\) the horizontal annulus contains a disk of radius at least \(3/4\). For \(m\ge3/4\) the vertical rectangle contains a disk of radius at least \(3/4\). In either case (2) gives \(\operatorname{cap}(K)\ge3/16\). Thus one of the rays has distance strictly greater than \(1/4\) from the whole comparison solid.

For a general \(D\) with axial incidence, argue under the hypothesis of equal data. The reference far field is invariant under rotations about the axis, and the comparison must inherit that symmetry. More explicitly, in the far zone Rellich and covariance imply that the angular derivative of its total field is zero. This generator commutes with Helmholtz, so unique continuation gives the vanishing throughout the connected comparison exterior. On the wall its tangential trace is \((\partial_\nu u_D)(Jx\cdot\nu)\), with \(Jx\) the infinitesimal rotation. The normal derivative is nonzero on a dense subset by boundary Cauchy uniqueness. Hence \(Jx\) is tangent everywhere, its rotation flow preserves the boundary, and the solid is invariant. For oblique incidence we only use the argument on a comparison already known to be invariant. [Rotational symmetry inheritance](data-symmetry.md#when-the-datas-continuous-rotational-symmetry-is-inherited)

## A small principal holomorphic neighborhood contains a cusp

Write \(s=1\) or \(-1\) for the selected height and \(p=p_s\). If \(X\) lies in the complex ball of radius \(1/16\) about \(p\), then for any source \(y\in\partial D\) the squared bilinear distance has positive real part. In fact
\[
 \left|(X-y)\cdot(X-y)-|p-y|^2\right|
 \le 2\|X-p\||p-y|+\|X-p\|^2
 < \tfrac{9}{16}|p-y|^2 ,
 \tag{3}
\]
where \(|p-y|>1/4\). The compact outgoing single layer continued with the principal square root therefore gives a holomorphic germ on this ball, agreeing with the physical total field on its real points. The continued incident plane wave is entire. Normal convergence on smaller balls follows directly from the positive radicand bound and boundedness of the source. [Physical Green representation](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12) · [Holomorphic layer in Lean](../InverseScattering/HolomorphicLayer.lean)

Use the path \(z=s+ih\), \(0\le h\le\eta\), with \(\rho=r(z)\). All square roots and the opposite fractional term use the continuation from \(z=s\). For the vanishing fractional term the radicand on this path is \(\eta^2-h^2\). The continued first factor \(\sqrt{4-z^2}\) differs from \(\sqrt3\) by less than \(2\eta\), by rationalizing and using \(|z^2-1|\le3\eta\) and the positive real part of the root. The vanishing fractional term differs from its value at the real base by at most \(\eta^{4/3}\le\eta\). The radicand \(A=(z+s)^2+\eta^2\) of the opposite term lies in \(\operatorname{Re}A\ge4\), \(|A|\le5\), and differs from \(A(s)\) by at most \(5\eta\). On the connecting segment the derivative of \(A^{2/3}\) has modulus at most \((2/3)4^{-1/3}<1\). The whole bracket in (1) has modulus less than \(5\) since \(5^{2/3}<3\) and \(\eta<1\). Hence
\[
             |r(s+ih)-r(s)|<2\eta\cdot5+\sqrt3\cdot6\eta<22\eta .
\]
In the complex meridian plane the displacement from \(p\) is less than \(23\eta<1/16\). This includes the endpoint. The same ball covers the paths for azimuths in some complex neighborhood of zero, by shrinking that neighborhood and compactness of the original path.

At \(z_c=s+i\eta\), set \(z=z_c-it^3\). The vanishing radicand is \(t^3(2\eta-t^3)\) and the meridian has a holomorphic parametrization with
\[
 r(z_c-it^3)=r(z_c)+\sqrt{4-z_c^2}\,(2\eta)^{2/3}t^2+O(t^3).
 \tag{4}
\]
The quadratic coefficient is nonzero. The endpoint radius is nonzero by the bound on its displacement from the positive real base radius. In characteristic coordinates \(x=\rho+iz,\ y=\rho-iz\), the centered coordinates \(X,Y\) both start in order two with the same coefficient. Yet \(Y-X\) has order exactly three. In particular the branch cannot be a holomorphic graph \(Y=F(X)\) at the endpoint: \(Y-X=F(X)-X\) would have even order or be identically zero.

## The accessible wall and the transverse jet

The radial ray based at \(p\) is in the reference exterior beyond its endpoint, and it stays outside the comparison. Its points lie in the unbounded common exterior, since the ray runs to infinity. A small exterior cap about \(p\) is connected and meets that ray, and the cap can be taken disjoint from \(D\) by the clearance. At equal far fields the physical total fields agree in the cap. Their boundary continuity then makes the continued comparison field zero along an open real reference wall patch about \(p\). This argument uses only that one exposed patch and does not require global connectedness of the common exterior.

In local cylindrical complex coordinates, with \(\phi\) the azimuth, the field \(U=\sqrt{\rho}\,u_D\) is holomorphic along the paths above and near their endpoints. It satisfies
\[
   4U_{xy}=-\left(k^2+\frac{1}{4\rho^2}\right)U
                    -\frac{1}{\rho^2}U_{\phi\phi}.
 \tag{5}
\]
The real patch gives zero after following the meridian for every nearby real azimuth. Indeed the identity theorem along the complex height path applies at each such azimuth, and the analytic parametrization (4) then continues the zero to the endpoint. The same conclusion holds for nearby complex azimuths by the identity theorem in \(\phi\).

The argument also handles nonaxial incidence. At the endpoint choose the smallest total \((X,Y)\) degree \(N\) whose Taylor coefficient functions in \(\phi\) do not all vanish identically. Such an \(N\) exists, since otherwise the total field would vanish identically by analytic continuation to the physical exterior, contrary to the incident field and outgoing decay. The endpoint zero for all azimuths gives \(N\ge1\). The right side of (5) has transverse order at least \(N\), since \(\phi\)-derivatives do not lower this order. Consequently the first nonzero transverse polynomial is \(a(\phi)X^N+b(\phi)Y^N\). Fix an azimuth where this polynomial is nonzero. Following the cusp gives \(a+b=0\), so both coefficients are nonzero. Then \(X^{-N}U(X,X\xi,\phi)\) extends holomorphically over \(X=0\) and its root at \(\xi=1\) is simple, with derivative \(Nb\). The implicit function theorem makes every nearby zero with this direction follow one holomorphic graph \(Y=X\xi(X)\). This contradicts the odd order in (4). [Noncharacteristic zero branches](finite-meridian-cusps.md#why-the-noncharacteristic-branch-must-be-smooth) · [General local cusp obstruction](algebraic-cusp-resonance.md)

For a comparison with at most \(m\) connected components, the same geometry works with \(m+1\) distinct-height probes. Each component of a rotationally invariant solid is separately invariant, since a connected rotation orbit cannot traverse distinct components. A sufficiently small fixed capacity prevents one component from meeting two ray tubes. A finite reference wall with \(m+1\) such probes can use one positive fractional term \(((z-s_j)^2+\eta^2)^{2/3}\) per height \(s_j\) strictly between the poles. Choose disjoint height tubes, positive-radius margins and then \(\eta>0\) sufficiently small. With finitely many heights the path estimates above apply with a common constant depending only on the reference heights. The two-probe construction fixes all the constants explicitly for connected comparisons.

## Strictly convex references

The same threshold applies with the bracket in (1) replaced by \(2+\lambda(B+C)\), where \(B=((z-1)^2+\eta^2)^{2/3}\), \(C=((z+1)^2+\eta^2)^{2/3}\), and \(0<\lambda\le1/2\). The real mark radii are at least \(2\sqrt3\). On either probe path the bracket still has modulus less than five, its variation is at most \(6\eta\), and the cusp coefficient in (4) is multiplied by \(\lambda\). All clearance estimates therefore persist.

For sufficiently small \(\lambda>0\) these references are strictly convex. With \(w=2+\lambda(B+C)\), differentiation on \((-2,2)\) gives
\[
 (4-z^2)^{3/2}r''(z)
   =-4w(z)-2z(4-z^2)w'(z)+(4-z^2)^2w''(z).
\]
The right-hand side is uniformly negative for small \(\lambda\), since it tends uniformly to \(-8\) on \([-2,2]\) at the fixed \(\eta\). Strict concavity of \(r\), together with the filled circular sections, gives strict convexity. The nonzero cusp term in the analytic continuation rules out a spheroid, whose squared-radius graph is quadratic. The walls tend smoothly to the ellipsoid with meridian \(r(z)=2\sqrt{4-z^2}\).

The [Lean module](../InverseScattering/TwoCuspCapacity.lean) checks the explicit cusp radicand factorization, nonzero base factor, real mark margin, complex chart displacement estimate, source clearance and projection-radius split. The probability lift and the analytic PDE argument are proved above.
