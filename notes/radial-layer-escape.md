# A centered radius test for a polynomial radial outer wall

Let the reference wall be the smooth radial graph \(X=R(\omega)\omega\), \(\omega\in S^2\), with \(R>0\) the restriction of a nonconstant real polynomial on \(\mathbb R^3\). This includes finite spherical-harmonic profiles. Fix any incident direction \(d\). The construction below gives an explicit positive radius \(L\), depending on the profile and direction, such that no smooth sound-soft obstacle with connected exterior whose closure lies in the centered open ball \(B_L(0)\) shares the full complex far field of the reference wall at any \(k>0\). The comparison shape is arbitrary. Taking \(L\) at most \(\min_\omega R(\omega)\) also guarantees strict enclosure from the radius condition. The threshold can be made independent of the incident direction.

## The characteristic source radius

Take orthonormal real vectors \(e,f\) and set, for \(t\in\mathbb C^\times\),
\[
 \omega(t)=\frac{t+t^{-1}}{2}e+\frac{t-t^{-1}}{2i}f,\qquad
 \mathcal R(t)=R(\omega(t)),\qquad X(t)=\mathcal R(t)\omega(t).
\]
The complex evaluation of \(R\) is along the polynomial formula. On the unit circle these are the real directions and positions on the reference meridian. For \(s=|t|\ge1\) and \(Q_y(t)=(X(t)-y)\cdot(X(t)-y)\), using the bilinear dot product, the exact distance of the closest real characteristic source \(Q_y(t)=0\) from the origin is
\[
 \min_{\substack{y\in\mathbb R^3\\Q_y(t)=0}} |y|
       =\frac{|\mathcal R(t)|}{s}.
 \tag{1}
\]

To prove this, write \(X=u+iv\) with \(u,v\) real. For \(v\ne0\) the characteristic source set is the circle in \(u+v^\perp\) with center \(u\) and radius \(|v|\). Decompose \(u=u_\parallel+u_\perp\) parallel and perpendicular to \(v\). The minimum squared norm on the circle is
\[
 |u_\parallel|^2+(|u_\perp|-|v|)^2
 =|u|^2+|v|^2-2|u\times v|.
\]
For \(v=0\) the only source is \(u\) and the same formula holds. When \(t=s e^{i\theta}\), the real and imaginary parts of \(\omega(t)\) are perpendicular and have lengths \((s+s^{-1})/2\) and \((s-s^{-1})/2\). Multiplication by \(\mathcal R(t)\) acts on this pair by a real rotation and scaling. The sum of the squared norms and the magnitude of the cross product both acquire the factor \(|\mathcal R(t)|^2\). The difference of the two unscaled lengths is \(s^{-1}\), giving (1). The lower bound and an attaining source in these coordinates are also [verified in Lean](../InverseScattering/RadialLayerEscape.lean).

## Choosing a ray and computing \(L\)

Choose a great-circle plane on which the real profile varies and onto which \(d\) has nonzero projection. Two nonantipodal directions with distinct profile values span such a plane after a small perturbation if necessary. Choose \(e,f\) spanning it. The function \(\mathcal R\) is a Laurent polynomial, real on \(|t|=1\), with coefficients at opposite powers conjugate. Let \(n\ge1\) be its top positive degree and \(c_n\ne0\) its top coefficient. If \(\lambda_1,\ldots,\lambda_{2n}\) are the roots with multiplicity of \(t^n \mathcal R(t)\), then
\[
 \frac{|\mathcal R(s e^{i\theta})|}{s}
  = |c_n|s^{n-1}\prod_{j=1}^{2n}\left|1-\frac{\lambda_j e^{-i\theta}}{s}\right|.
 \tag{2}
\]
All the roots are nonzero because the polynomial's constant term is the conjugate of \(c_n\).

The coefficient of \(t^{n+1}\) in \(d\cdot X(t)\) is \(c_n(d\cdot e-i d\cdot f)/2\), which is nonzero. Choose \(\theta\) so this coefficient times \(e^{i(n+1)\theta}\) has negative imaginary part. The allowed angles form a nonempty open set. Avoid the finitely many root arguments there, and put
\[
 L=|c_n|\prod_{j=1}^{2n}\delta_j,\qquad
 \delta_j=\operatorname{dist}(1,[0,\lambda_j e^{-i\theta}]).
 \tag{3}
\]
Each \(\delta_j\) is positive and at most one. It can be computed by projecting \(1\) orthogonally onto the line of the segment and clipping the projection to its endpoints. Since \(s^{n-1}\ge1\), (2) bounds the characteristic source radius from below by \(L\) along the entire ray \(t=s e^{i\theta}\), \(s\ge1\). One can also use the exact infimum in (2) or any certified positive lower bound along the ray.

A uniform choice of threshold over all incident directions requires only finitely many rays. Choose two great-circle planes with distinct normal lines and nonconstant profile restrictions. The second can be a small perturbation of the first. In each plane use three ray angles \(\theta_j=\theta_0+2\pi j/(3(n+1))\), \(j=0,1,2\), with a common \(\theta_0\) chosen to avoid the root arguments on all three rays. Compute \(L\) by (3) for each ray. Every incident direction has nonzero projection into at least one of the planes. In that plane the three nonzero leading coefficients on the rays differ by cube roots of unity. Their imaginary parts sum to zero and cannot all be zero, so at least one is strictly negative. The minimum of the six positive bounds is a radius threshold for every direction.

## Continuing the physical layer and excluding a match

Let \(D\) be a comparison obstacle with \(\rho=\max_{\overline D}|y|<L\), and suppose the far fields match. A real neighborhood of the starting meridian point \(X(e^{i\theta})\) on the reference wall is outside \(\overline D\), since its radius is larger than \(\rho\). Its exterior side is accessible from infinity by outward real radial rays, which stay outside both bodies. Rellich and continuation therefore give zero trace of the comparison total field on a real meridian arc there. This only needs the common exterior component containing infinity, so the resulting test also works when the comparison is not known to be nested.

By (1), \(Q_y(t)\ne0\) along the ray for every \(y\in\partial D\). The set of parameters \(t\in\mathbb C^\times\) at which all these inequalities hold is open, by continuity in \((t,y)\) and compactness of the source wall. After rotating the parameter plane, a variable-width open strip about \([1,\infty)\) lies in this set and is simply connected. For example, extend slightly to the left of \(1\) and at each real coordinate use a positive continuous width smaller than the distance to the complement of the allowed set. In the original coordinates write \(V\) for this strip and \(t_0=e^{i\theta}\) for its starting parameter. For each source use the square root
\[
 w_y(t)=|X(t_0)-y|\exp\!\left(\frac12\int_{t_0}^t
                         \frac{Q'_y(\xi)}{Q_y(\xi)}\,d\xi\right),\qquad t\in V .
 \tag{4}
\]
The integral is path independent in \(V\), and differentiation gives \(w_y^2=Q_y\) with the initial positive sign. The square roots and their parameter derivatives are jointly continuous with the source. Locally this follows by joining a fixed path to the neighborhood with a final short segment, and bounding the denominators away from zero on the compact path times the compact source wall. On the real starting arc the square root agrees with the physical real distance. A square-root cut can be crossed on the ray because (4) uses the continued source roots. The condition is the absence of actual zeros of \(Q_y\) for every source.

Write \(g=\partial_\nu u_D\) for the physical Neumann trace. With density and measure on the fixed real source wall, the continued scattered field is
\[
 U^s(t)=-\frac1{4\pi}\int_{\partial D}
                       \frac{e^{ik w_y(t)}}{w_y(t)}g(y)\,dS_y .
\]
It is holomorphic on \(V\), by the local uniform bounds of the integrand and its complex derivative on compact parameter neighborhoods times \(\partial D\). It recovers the real outgoing solution on the starting arc by the physical single-layer formula. The one-variable identity theorem now gives \(e^{ik d\cdot X(t)}+U^s(t)=0\) throughout \(V\). [Colton–Kress, physical Green formula, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12) · [Joint-continuity integration principle in Lean](../InverseScattering/HolomorphicLayer.lean)

To obtain the contradiction, expand
\[
 Q_y(t)=\mathcal R(t)^2-2\mathcal R(t)\,\omega(t)\cdot y+|y|^2,\qquad
 |\omega(t)\cdot y|\le \tfrac12(s+s^{-1})|y| .
\]
The latter inequality follows by writing the coefficient of each of \(t,t^{-1}\) as a complex combination of the two real planar components of \(y\). For \(n\ge2\), the first term in \(Q_y\) dominates uniformly because its order is \(2n>n+1\). For \(n=1\), put \(C=|c_1|\). By (3), \(\rho<L\le C\), and \(|\mathcal R(t)|/s\to C\). The triangle inequality thus gives
\[
 \liminf_{s\to\infty}\ \inf_{y\in\partial D}\frac{|Q_y(s e^{i\theta})|}{s^2}
 \ \ge\ C(C-\rho)>0 .
\]
The same formula works with the exact infimum along the ray, which is at most \(C\) when \(n=1\). In all cases there are positive constants \(C_1,C_2\) such that \(C_1 s^n\le |w_y|\le C_2 s^n\) on the tail, uniformly over the wall. Therefore \(|U^s|\le C_3s^{-n}\exp(k C_2s^n)\). The incident modulus is at least \(\exp(k C_4s^{n+1})\) there for \(C_4>0\), by the choice of angle. This contradicts cancellation and proves the exclusion for every positive \(k\).

## An explicit example

For the axisymmetric reference \(R(\omega)=2+(\omega\cdot d)^2\) take \(e=d\), \(f\perp d\) and \(\theta=-\pi/6\). The leading incidence coefficient is \(1/8\), so this angle gives the required growth. On the selected ray,
\[
 \frac{\Re\,\mathcal R(s e^{-i\pi/6})}{s}
 =\frac{5}{2s}+\frac{s}{8}+\frac{1}{8s^3}
 \ \ge\ \frac{\sqrt5}{2}.
\]
Thus (1) directly guarantees avoidance of every characteristic source in the centered open ball of radius \(\sqrt5/2\). Every smooth sound-soft comparison contained strictly in that ball has different far fields for the given axial direction at every \(k>0\).
