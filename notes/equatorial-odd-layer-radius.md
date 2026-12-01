# An equatorial radius ceiling from the physical odd trace

Fix a bounded smooth sound-soft inner body \(D\) with connected exterior, invariant under rotations about the \(z\)-axis and reflection through \(z=0\). Illuminate it by \(e^{ikz}\), \(k>0\). Reflection gives the physical even and odd standing total fields \(E,O\), with incident parts \(\cos(kz),\sin(kz)\), at this same frequency. Set
\[
 F(r)=E(r,0,0),\qquad H(r)=\partial_z O(r,0,0),\qquad
 g=\partial_\nu O|_{\partial D},
\]
where \(\nu\) points from \(D\) into the exterior. Let \(\rho_y,z_y\) denote the radius and height of an inner wall point \(y\). The quotient \(g(y)/z_y\) has a smooth extension to the wall at its equatorial circles. Indeed reflection makes \(g\) odd, and the smooth wall has a horizontal normal at every equatorial point. The local wall chart retains \(z_y\) as one of its coordinates. The equatorial wall cannot meet the axis because a rotation-invariant unit normal there would be axial and would change sign under reflection. Smooth division by the local coordinate \(z_y\) now gives the asserted extension.

If a smooth strictly enclosing body with connected exterior and the same reflection gives the same full far field, every one of its equatorial radii \(r\) has \(F(r)=H(r)=0\). The odd derivative vanishes because the outer unit normal is horizontal on the plane, so the axial direction is tangent to the zero Dirichlet trace. Both inner fields are axially invariant, so the tested values depend only on the radius. These necessary conditions are independent of eigenvalue multiplicities. [Standing equatorial conditions](equatorial-tests.md)

## Exact ring estimate

For any exterior equatorial point \(x=(r,0,0)\), \(r>0\), let
\[
 d_y=\sqrt{(r-\rho_y)^2+z_y^2},\qquad s_y=\sqrt{(r+\rho_y)^2+z_y^2}.
\]
The first number is the distance from \(x\) to the source orbit of \(y\), so it is positive by rotation invariance and exteriority. The physical scattered odd field is the outgoing single layer with density \(-g\) and kernel \(e^{ik|x-y|}/(4\pi|x-y|)\). Normal derivatives in the standing decomposition are physical ones, since reflection commutes with the direct Dirichlet problem. Differentiation at \(x\) is justified by the positive separation from the compact surface. With \(R=|x-y|\), \(\partial_{x_z}R=-z_y/R\), and therefore
\[
 \left|\frac{H(r)}{k}-1\right|
 \le \frac1{4\pi}\int_{\partial D}
        \frac{|z_y g(y)|}{R^2}\sqrt{1+\frac1{k^2R^2}}\,dS_y.
 \tag{1}
\]
Here the two terms in the kernel derivative have a relative phase of \(\pi/2\), which gives the square root. No far-zone approximation is involved. [Colton–Kress, outgoing sound-soft layer, formula (2.20)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

Average the integrand in azimuth using invariance of \(g\) and surface measure. On the orbit of \(y\),
\[
 R(\varphi)^2=d_y^2+4r\rho_y\sin^2(\varphi/2),\qquad
 \frac1{2\pi}\int_0^{2\pi}\frac{d\varphi}{R(\varphi)^2}=\frac1{d_y s_y}.
\]
For the last identity use symmetry to integrate \(u=\varphi/2\) on \([0,\pi/2]\), then \(t=\tan u\). The resulting normalized integral is \((2/\pi)\int_0^\infty (d_y^2+s_y^2t^2)^{-1}\,dt\), which evaluates by \(\arctan\). Since \(R(\varphi)\ge d_y\), (1) gives two separate bounds
\[
 \begin{split}
 B_{\rm sep}(r)&=\frac1{4\pi}\int_{\partial D}
     \frac{|z_y g(y)|}{d_y s_y}\sqrt{1+\frac1{k^2 d_y^2}}\,dS_y,\\
 B_{\rm unif}(r)&=\frac1{4\pi}\int_{\partial D}
       \frac{|g(y)|+|g(y)/z_y|/k}{s_y}\,dS_y.
 \end{split} \tag{2}
\]
The second follows from \(\sqrt{1+t^2}\le1+t\), \(|z_y|\le d_y\) and \(|z_y g|=z_y^2|g/z_y|\). It has no divergent inverse-distance term as the equatorial observer approaches the inner wall. At a matching equatorial circle, the separated bound must be at least one and the uniform bound must be strictly greater than one. Indeed \(\sqrt{1+t^2}<1+t\) for \(t>0\), and there is an open wall patch with \(z_y g(y)\ne0\). Only the inner solution needs axial symmetry for this averaging.

The uniform bound in (2) is strictly decreasing on \(r>0\) and tends to zero, since \(s_y\ge r\), and \(g\) is nonzero on a surface patch by boundary Cauchy uniqueness. If \(a\) denotes the largest radius in the inner equatorial cut, then \(a>0\) and \(H(a)=0\). This uses connectedness of the mirror-symmetric inner solid to ensure a nonempty cut. Continuity from \(r>a\) gives \(B_{\rm unif}(a)\ge1\). Hence there is exactly one \(r_*\ge a\) with \(B_{\rm unif}(r_*)=1\). Every matching outer equatorial circle has radius strictly below \(r_*\). In particular the **largest** outer equatorial radius must belong to \((a,r_*)\), even if the outer is toroidal or the equatorial cut consists of multiple annuli. The strict lower bound follows because the inner point at radius \(a\) is in the interior of the enclosing solid, and the radial exterior ray eventually exits this bounded solid. The simpler explicit ceiling is \(r_*\le (4\pi)^{-1}\int_{\partial D}(|g|+|g/z_y|/k)\,dS_y\).

Let \(b=\max_{\partial D}\rho_y\) and \(M_z=(4\pi)^{-1}\int_{\partial D}|z_y g(y)|\,dS_y\). The separated bound decreases for \(r>b\). Since \(d_y\ge r-b\) and \(s_y\ge r\), any matching radius \(r>b\) obeys
\[
 r(r-b)\le M_z\sqrt{1+\frac1{k^2(r-b)^2}}.
 \tag{3}
\]
For example when \(r-b\ge 1/k\), the check \(r(r-b)>\sqrt{2}M_z\) excludes that radius. At fixed data (2) gives quadratic decay of the odd derivative correction on the far equatorial ray. This differs from the inverse-distance decay of the even value used in the [earlier equatorial test](equatorial-tests.md#a-primitive-test-from-the-half-shell).

## An inner-field-only sufficient condition

Let \(a\) be as above and suppose \(F'(a+)\ne0\). If \(F\) has two continuous one-sided derivatives along \([a,c]\), \(c>a\), set \(L=\sup_{[a,c]}|F''|\). Smooth boundary regularity and the horizontal radial normal at \(a\) justify those derivatives. Taylor's integral remainder, with \(F(a)=0\), gives
\[
 |F(r)|\ge(r-a)\left(|F'(a+)|-\frac{L}{2}(r-a)\right),\qquad a<r\le c.
\]
Thus if \((c-a)L<2|F'(a+)|\), the even field supplies the strictly nonzero part of the equatorial test on \((a,c]\). If \(c\ge r_*\), the odd bound supplies it at all greater radii. One may also use \(c>b\) and \(B_{\rm sep}(c)\le1\), since that bound is strictly decreasing on \((b,\infty)\). Under either condition no smooth strictly enclosing mirror-symmetric body can give the same far field. If the first nonzero one-sided derivative is of order \(m\), the corresponding Taylor condition is \((c-a)\sup_{[a,c]}|F^{(m+1)}|<(m+1)|F^{(m)}(a+)|\). The finiteness of the order follows from the [boundary nonflatness argument](equatorial-tests.md#one-candidate-meridian-per-equatorial-radius). One can also bound both fields on a remaining compact interval after certifying the near-wall part. This procedure makes no reference to the size, shell spectrum or traces of the proposed outer comparison. It is a fixed-frequency test valid at every positive \(k\); the inequalities have to be checked for the physical inner field at the frequency in question. The angular-layer estimate alone does not establish absence of common zeros between the inner wall and the cutoff radius.

The [Lean kernel module](../InverseScattering/EquatorialOddLayer.lean) checks the vertical Green derivative, its exact complex modulus, the integral estimate given the reciprocal-square azimuthal mean, and the pointwise bound using the divided density. The azimuthal mean and its use on the physical wall are derived above.
