# A sectional obstruction for a complex meridian with real return

Let a smooth bounded sound-soft comparison body \(D_i\) with connected exterior be strictly contained in another such body \(D_o\). Choose coordinates so all points of \(\overline D_i\) have \(x_3<a\). Assume the outer wall contains the real arc \(X=(\sqrt{P(z)},0,z)\) just below \(z=a\), where \(P\) is a real polynomial, and assume there is \(b>a\) such that

- \(a,b\) are simple roots of \(P\).
- \(P<0\) on \((a,b)\), and \(P>0\) for \(z>b\).

These hypotheses include an outer body of revolution with radius squared \(P(z)\) on \((-a,a)\) and simple poles at \(\pm a\). Write \(\tau(z)=\sqrt{-P(z)}\) for \(z\in[a,b]\), and let \(S_i=\partial D_i\cap\{x_1=0\}\). If
\[
 (z-y_3)^2+y_2^2>\tau(z)^2
 \qquad\text{for every }z\in[a,b]\text{ and }y\in S_i ,
 \tag{1}
\]
then the complete complex far fields differ for every positive wavenumber and every incident plane-wave direction. In particular \(S_i=\varnothing\) suffices. No rotational invariance of \(D_i\) is assumed. The outer geometry away from the specified starting arc is also unrestricted. This replaces clearance from the entire wall by clearance on its actual intersection with one transverse vertical plane. It complements the [distance-tube test](polynomial-meridians.md#leaving-the-real-wall-and-returning-on-an-unbounded-branch) and the [azimuthal contour test for rotational comparisons](azimuthal-contour-clearance.md).

## The continued trace

If the far fields agreed, the inner total field would vanish on the given real outer arc by Rellich, continuation on the connected outer exterior, and continuity. In the inner exterior it is
\[
 u_i(x)=e^{ikd\cdot x}-\int_{\partial D_i}
          \frac{e^{ik|x-y|}}{4\pi|x-y|}\,\partial_{\nu_i}u_i(y)\,dS_y .
\]
Use the bilinear square of the distance along \(X(z)=(i\tau(z),0,z)\):
\[
 Q_y(X(z))=(z-y_3)^2+y_1^2+y_2^2-\tau(z)^2-2i\tau(z)y_1 .
\]
For \(a<z<b\), any source with \(y_1\ne0\) gives a nonreal \(Q_y\), so it misses the principal square-root cut. For \(y_1=0\), (1) gives \(Q_y>0\). At either endpoint \(\tau=0\) and positive clearance follows from \(\max_{\overline D_i} x_3<a\). Compactness separates the squared distances from the cut on the path, uniformly over the source. The layer integral with the principal root is therefore holomorphic in neighborhoods of the path, and its values at real exterior points near the endpoints are on the physical sheet. Individual squared distances with negative real part and nonzero imaginary part are allowed by this argument. [Physical Green representation](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

At \(z=a\), the simple root makes \(\rho^2=P(z)\) a regular complex chart with coordinate \(\rho\). The identity theorem carries the zero from the real outer arc to the imaginary-radius arc there. It propagates down the parameter interval by the overlapping holomorphic charts of the path. The same regular chart at \(z=b\) reaches the nearby real branch \(\rho=\sqrt{P(z)}\), \(z>b\), and the layer agrees there with the physical field. This real branch is unbounded and entirely in the inner exterior because \(z>b\). Real-analytic continuation makes the field vanish on the whole branch. That contradicts unit incident modulus and \(O(|x|^{-1})\) real scattered decay. The proof uses no shell eigenvalue bound, and the multiplicities can be arbitrary.

## The section that a matching inner wall must hit

For a rotational outer profile \(P\) as above, rotate the meridian about the axis. Define the bounded set
\[
 K_P=\bigcup_{z\in[a,b]}\overline B\bigl((0,0,z),\tau(z)\bigr).
\]
Every vertical plane through the axis must meet \(\partial D_i\cap K_P\) if there is a match. In fact this plane can be used as \(\{x_1=0\}\) for an orthogonal choice of the real starting meridian, and missing \(\partial D_i\cap K_P\) there would give (1). The section condition can be vacuous for an axis-disjoint asymmetric placement even when the full distance tube is blocked.

For example take the quartic outer profile \(P(z)=(1-z^2)(4-z^2)\). Let \(D_i\) be the triaxial ellipsoid centered at \((1/5,0,1/2)\) with axis-aligned semiaxes \(1/10,1/8,1/12\). Its closure lies in \(x_1>0\), and in \(5/12\le x_3\le7/12\) its transverse radius is at most \(1/5+1/8\). The outer radial profile is positive there and exceeds that radius. For instance \(P(z)>(1- (3/5)^2)(4- (3/5)^2)> (1/5+1/8)^2\) over the indicated heights. Thus the ellipsoid is strictly enclosed and its far field differs at every positive frequency for any incident direction. At \(z=3/2\) the imaginary radius is \(\sqrt{35}/4>1\), whereas the distance of \((0,0,3/2)\) to the inner wall is less than \(1\), using the point \((1/5,0,7/12)\). The full distance-tube test does not cover this example, and the comparison is neither rotational nor a spheroid.

## What the local jets alone allow

In analytic normal coordinates on a wall, the constant-coefficient Helmholtz equation and a zero trace give \(\partial_\nu^2u=-(\operatorname{div}\nu)\partial_\nu u\) on the wall. This identity does not constrain the first normal derivative by itself. An analytic hypersurface is noncharacteristic for the Helmholtz operator, so Cauchy–Kowalevski allows an arbitrary complex analytic first normal derivative together with zero trace on a patch. In a two-wall problem the two resulting local germs must come from the same field, with the specified incidence and radiation at infinity. Neither that compatibility nor its failure follows just from the local second-jet identity. The [resonant annular example](current-obstruction.md#limits-of-a-current-sign-argument) exhibits two compact analytic nodal walls and independent real components in the bounded shell. The obstruction proved here instead supplies a concrete route from one real wall through the analytic continuation of the physical Cauchy field to a forbidden nodal branch at infinity.
