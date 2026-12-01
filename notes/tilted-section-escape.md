# Tilted sectional escape for triaxial and quartic convex walls

A single plane wave separates the fixed pairs below at every positive wavenumber, with no bound on the multiplicity of the shell spectrum. The proof follows a complex curve on the actual outer wall, with real part transverse to its imaginary direction. A supporting inequality on one real inner section keeps the physical layer on its principal branch. The inner body can be asymmetric and need not be analytic.

## A sectional criterion for a complex curve

Let the inner comparison \(D\) have smooth boundary and connected exterior, and be strictly enclosed in a smooth outer solid \(O\) with connected exterior. Write
\[
                       X(\tau)=p(\tau)+i\tau v,\qquad \tau\ge0,
\]
with \(v\) a real unit vector and \(p(\tau)\) real and perpendicular to \(v\). Assume this curve lies on the complexified outer wall, is locally holomorphic across every finite real parameter, and for small purely imaginary \(\tau\) traces a real outer-wall arc. Let \(K_v=\overline D\cap v^\perp\). If
\[
       \operatorname{dist}(p(\tau),K_v)>\tau,\qquad
       |p(\tau)|\ge (1+\epsilon)\tau
                  \quad\text{for all sufficiently large }\tau ,
       \tag{1}
\]
with the distance inequality required for all \(\tau\ge0\), then both far fields differ for every \(k>0\) and every real unit incidence \(d\). For an empty slice the distance condition is automatic.

To prove this, a match makes the inner physical total field vanish on the real outer wall. For a real inner source \(y\), its complex squared distance along the curve is
\[
 Q_y=(X-y)^2=|p-y|^2-\tau^2-2i\tau v\cdot y .
\]
At \(\tau=0\) it is strictly positive by enclosure. For positive \(\tau\), a source with \(v\cdot y\ne0\) gives a nonreal value, and every remaining source gives a positive value by (1). Hence the principal root and outgoing layer continue on a neighborhood of each compact piece of the curve. The layer agrees with the physical one on the initial real arc, and the zero identity follows along the whole path by holomorphy. The conjugate curve is also available. At infinity, \(\operatorname{Re} Q_y\gtrsim |p|^2\), while \(|\operatorname{Im}Q_y|\lesssim\tau\), uniformly in all sources. Thus \(|\sqrt{Q_y}|\gtrsim |p|\) and \(|\operatorname{Im}\sqrt{Q_y}|=O(1)\). The single layer decays along either branch for each fixed \(k\). Choose the sign of the imaginary direction for which the incident modulus is \(e^{k\tau|d\cdot v|}\ge1\). Even when \(d\perp v\) the decaying layer cannot cancel this wave. The proof retains the true fixed physical Neumann density on the real inner boundary. [Layer continuation](complex-escape.md) · [Related fixed equatorial section test](equatorial-section-escape.md)

## Triaxial ellipsoids and a sharp condition for paths in a principal section

Take the outer solid centered at the origin with equation
\[
                      x_1^2/a^2+x_2^2/b^2+z^2/c^2<1 .
\]
Let \(E\) be the closed ellipse of semiaxes \(a,b\) in \(z=0\) and \(K=\overline D\cap\{z=0\}\). For a transverse unit vector \(u\) use \(h_E(u)=\sqrt{a^2u_1^2+b^2u_2^2}\), and let \(h_K(u)\) denote the support of the nonempty section. A sufficient condition for separation is that some \(u\) satisfy
\[
 h_E(u)>c,\qquad h_K(u)<\sqrt{h_E(u)^2-c^2}.                      \tag{2}
\]
Indeed let \(p_E\in\partial E\) be the unique point supporting \(u\), and use \(p(\tau)=\sqrt{1+\tau^2/c^2}\,p_E,\ v=e_z\). For every \(y\in K\), \(\operatorname{dist}(p(\tau),K)\ge u\cdot p(\tau)-h_K(u)\). The minimum of \(A\sqrt{1+\tau^2/c^2}-\tau\) over \(\tau\ge0\), when \(A=h_E(u)>c\), equals \(\sqrt{A^2-c^2}\) and occurs at \(\tau=c^2/\sqrt{A^2-c^2}\). This proves (1). At small purely imaginary \(\tau\) the curve is on the real outer wall. Thus (2) excludes a match for every real incidence, including horizontal illumination.

When \(K\) is convex and contains a transverse disk about the origin of positive radius, (2) is also necessary for a continuous real-transverse path on this principal section to avoid the principal cut and reach infinite imaginary height. Indeed \(p(\tau)\) lies on the boundary of \(\sqrt{1+\tau^2/c^2}E\), and hence outside \(K\). Avoiding the cut forces \(\operatorname{dist}(p(\tau),K)>\tau\): the nearest point on \(K\) lies on its boundary and consequently is an actual inner source point in the plane. The unique closest point supplies a continuous unit outward direction \(u(\tau)\). By the projection inequality it is a supporting direction of \(K\), so
\[
 \sqrt{1+\tau^2/c^2}\,h_E(u(\tau))-h_K(u(\tau))>\tau.
\]
If height is not monotone, the same argument applies along the continuous path parameter with height denoted by \(\tau\). The continuous quantity \(\tau\sqrt{\max(h_E(u)^2-c^2,0)}-c^2\) is negative at zero and positive for all sufficiently large \(\tau\) on the path. For the latter claim use \(h_K\ge r_0>0\) and square \(h_E\sqrt{1+\tau^2/c^2}>\tau+r_0\) to get \(h_E^2-c^2\gtrsim 1/\tau\). At a crossing of zero one has \(h_E>c\) and \(\tau=c^2/\sqrt{h_E^2-c^2}\). The strict support inequality at that minimizing height is exactly (2). This necessity concerns the specified real-transverse path on the principal square-root sheet. It imposes no obstruction on other complex paths or other continuation methods.

For example outer semiaxes \((5,4,3)\) and inner semiaxes \((4.9,2.4,2.9)\) give strictly nested nonconfocal triaxial ellipsoids. Along the second transverse axis \(2.4<\sqrt{16-9}=\sqrt7\). The inner circumradius \(4.9\) exceeds even the largest directional threshold \(4\), so the anisotropic section is essential to this criterion. In the oblate rotational case \(a=b>c\) and a coaxial convex inner, (2) reduces to the usual focal-radius inequality for its equatorial slice. Prior spheroidal uniqueness results remove this inequality in the rotational quadric case. [Confocal triaxial separation](confocal-scattering-commutation.md) · [Spheroidal reference for arbitrary incidence](spheroidal-oblique-projection.md)

## A nonellipsoidal convex axial example with no equatorial vertical branch to infinity

Let the outer wall of revolution be
\[
              \rho^2=P(z)=C-z^2-\ell(z^2-a_0^2)^2,
       \qquad C=20,\quad \ell=\tfrac18,\quad a_0=1 ,
\]
in its positive component about the equator. More generally \(C>\ell a_0^4\) and \(\ell a_0^2<1/2\) make \(P''(z)=-2+4\ell a_0^2-12\ell z^2<0\). There are two simple real tips, where the implicit equation gives analytic graphs \(z=z(\rho^2)\). The meridian radius \(\sqrt P\) is strictly concave where positive. Together with the positive circular curvature, and the simple-tip expansion, this makes the compact analytic wall everywhere positively curved. The standard real-transverse equatorial route \(z=i\tau\) cannot reach infinity on this wall, because \(P(i\tau)\) is eventually negative.

Choose \(v=(v_T,e_z\cdot v)\) with \(v_z=1/\sqrt2\). Set \(e=(e_z-v_z v)/\sqrt{1-v_z^2}\), and take either horizontal unit \(f\perp e,v\). For \(\tau\ge0\) define
\[
 Z=\sqrt{a_0^2+\tau^2/2},\qquad
 p=\sqrt2 Z\,e+\sqrt{C-2a_0^2+2\ell a_0^2\tau^2+\ell\tau^4}\, f .
\]
Then \(p\cdot v=0\), \(p_z=Z\), and \(X_z=Z+i\tau/\sqrt2\) satisfies \(X_z^2-a_0^2=\sqrt2 i Z\tau\). Also
\[
           X^2=|p|^2-\tau^2=C+2\ell Z^2\tau^2
                              =P(X_z)+X_z^2 .
\]
Thus \(X=p+i\tau v\) is on the complex wall. Near \(\tau=0\) all quantities are holomorphic and are real on the outer wall for small purely imaginary \(\tau\). This starts at real height \(a_0\), away from the equator. The real part grows like \(\sqrt\ell\,\tau^2\).

For the given constants, the \(f\)-coordinate of \(p\) exceeds \(\tau+2\) for all \(\tau\ge0\). After squaring, the difference to prove positive is
\[
 \tfrac18\tau^4-\tfrac34\tau^2-4\tau+14
       \ \ge\ \tfrac18\tau^4-\tfrac74\tau^2+10
       \ \ge\ \tfrac{31}{8}>0 ,
\]
using \(4\tau\le \tau^2+4\) and completing the square in \(\tau^2\). Thus (1) holds whenever the inner slice \(K_v\) has \(h_{K_v}(f)\le2\). In particular every strictly enclosed inner in the cylinder \(\rho\le2\) satisfies it, with no symmetry requirement. The same fixed curve and its conjugate give all-frequency separation for every single real plane-wave incidence in that cylinder class. The tilted-section form also allows inners bulging outside the cylinder as long as the selected slice satisfies the support bound.

The example gives prescribed convex axial geometries to which the clearance argument applies at arbitrary multiplicity. Establishing simultaneous double resonances in this particular quartic family is a separate spectral question.
