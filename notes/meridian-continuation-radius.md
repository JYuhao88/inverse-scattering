# Directional clearance and a barrier for fixed real sources

The characteristic circles in the [polynomial radial wall test](radial-layer-escape.md) give a directional clearance condition that can be strictly stronger than a centered radius bound. For the frozen fitted pair, the circles also give a barrier for the undeformed real source integral on the complexified radial wall.

## Directional clearance

Let the reference obstacle have positive polynomial radial graph \(X=R(\omega)\omega\). In a real plane with orthonormal basis \(e,f\), put
\[
 \omega(t)=\frac{t+t^{-1}}2e+\frac{t-t^{-1}}{2i}f,\qquad
 \mathcal R(t)=R(\omega(t)).
\]
Write \(X(t)=\mathcal R(t)\omega(t)=ze+xf\). The real characteristic source set
\[
 \mathcal C_t=\{y\in\mathbb R^3:(X(t)-y)\cdot(X(t)-y)=0\}
\]
uses the bilinear dot product. For \(|t|>1\) and \(\mathcal R(t)\ne0\), it is a circle centered at \(\Re X\), with radius \(|\Im X|\) and plane orthogonal to \(\Im X\). Its two endpoints in \(\operatorname{span}_{\mathbb R}(e,f)\) follow from
\[
 (z-y_e)^2+(x-y_f)^2
 =\big(\mathcal R(t)t-(y_e+i y_f)\big)
  \big(\mathcal R(t)/t-(y_e-i y_f)\big).
\]
Call these endpoints \(y_+,y_-\). For \(w_+=\mathcal R(t)t\) and \(w_-=\mathcal R(t)/t\), respectively, they have \(e\)-coordinates \(\Re w_\pm\), \(f\)-coordinates \(\pm\Im w_\pm\), and norms \(|w_\pm|\). The minimum of \(e\cdot y\) on the circle is \(\min(\Re w_+,\Re w_-)\) because the component of \(e\) projected onto the circle plane is in \(\operatorname{span}_{\mathbb R}(e,f)\). This formula also applies when that component vanishes and when \(t\) is on the unit circle, in which case the characteristic set is the single real point \(X(t)\).

Take incident direction \(d=e\). Assume \(\mathcal R(t)=\sum_{j=-n}^n c_jt^j\), where \(n\ge2\), \(c_j\ge0\) are real, and \(c_n>0\). Set
\[
 L_0=\inf_{s\ge1}\frac{\mathcal R(s)}s>0.
\]
The strict inequality follows from positivity on the ray, growth at infinity, and compactness. If a smooth obstacle \(D\) with connected exterior is strictly enclosed and has \(\max_{\overline D} d\cdot y<L_0\), the pair has distinct full far fields for every \(k>0\) in direction \(d\). Indeed, pick a sufficiently small positive \(\theta\) with \((n+1)\theta<\pi/2\). On \(t=se^{-i\theta}\), \(s\ge1\), each of \(\Re(\mathcal R(t)t^{\pm1})\) is at least
\[
 \cos((n+1)\theta)\frac{\mathcal R(s)}s > \max_{\overline D}d\cdot y.
\]
Thus no source on \(\partial D\) is characteristic on that path. The leading term in \(d\cdot X(t)\) is \(c_n t^{n+1}/2\), with strictly negative imaginary coefficient on the ray. The [continued layer estimate](radial-layer-escape.md#continuing-the-physical-layer-and-excluding-a-match) now applies. For \(n\ge2\) its tail estimate needs only boundedness of the real source wall. Uniformly in the wall source, the quadratic distance has leading term \(\mathcal R(t)^2\) of order \(s^{2n}\), whereas the interaction term has order at most \(s^{n+1}\). The continued scattered field has magnitude \(O(s^{-n}\exp(Cks^n))\) while incidence grows at least as \(\exp(cks^{n+1})\). Equal far fields would force cancellation on the regular real starting arc by Rellich and continuation, then on the entire complex ray by the identity theorem.

For example, take \(R(\omega)=2+(\omega\cdot d)^2\), so \(\mathcal R(t)=5/2+(t^2+t^{-2})/4\). At \(\theta=\pi/12\) the exact three terms give
\[
 \Re(\mathcal R(t)/t)
 \ge \cos(\pi/12)\left(\frac{s}{4}+\frac{5}{2s}\right)
 \ge \sqrt{5/2}\cos(\pi/12) > 3/2.
\]
Also \(\Re(\mathcal R(t)t)\ge (5/2)\cos(\pi/12)>3/2\). The exclusion therefore holds for every strictly enclosed \(D\) with \(\max_{\overline D}d\cdot y\le 3/2\), including the ellipsoid centered at the origin with equatorial semiaxes \(19/10\) and polar semiaxis \(1\). Its entire closure is inside the reference wall because its circumradius \(19/10\) is less than \(2\). Any centered clearance criterion based only on the distance of the characteristic set from the origin along a meridian path to infinity gives at most \(43/27\). Indeed, every such parameter path meets \(|t|=3\), where even for an arbitrary real meridian plane
\[
 \frac{|R(\omega(t))|}{3}
 \le\frac{2+((3+1/3)/2)^2}{3}=\frac{43}{27}.
\]
The bound \(|d\cdot\omega|\le|\Re\omega|=(3+1/3)/2\) follows from orthogonality and \(|\Im\omega|\le|\Re\omega|\) in \(|d\cdot\omega|^2=(d\cdot\Re\omega)^2+(d\cdot\Im\omega)^2\).

## A barrier at one complex radius for the frozen pair

Use the exact decimal coefficients in [the frozen fitted pair](../experiments/baseline/refined_pair.json). Write \(P_i,P_o\) for the inner and outer Legendre profiles as functions of axial coordinate. In the complex radial graph \(X=P_o(d\cdot\omega)\omega\) with \(\omega\cdot\omega=1\), define
\[
 s=|\Re\omega|+|\Im\omega|\ge1.
\]
For nonreal \(\omega\), its real and imaginary parts are orthogonal, with lengths \((s+s^{-1})/2,(s-s^{-1})/2\), respectively. In the real plane spanned by these parts choose \(e\) along the projection of \(d\) (any \(e\) if the projection is zero) and \(f\) perpendicular to \(e\) in the plane. Choose the sign of \(f\) so that \(\omega=\omega(t)\) with \(|t|=s\). This follows by comparing the two orthogonal parts with those of \(\omega(se^{i\theta})\). Thus
\[
 \beta=|\operatorname{proj}_{\operatorname{span}(e,f)}d|\in[0,1],
 \quad \mathcal R(t)=P_o(\beta(t+t^{-1})/2),\quad
 d\cdot y_\pm=\beta\Re w_\pm .
\]
At the fixed radius \(s=57/40\), the test below certifies, for every \(\beta\in[0,1]\) and every phase, that
\[
 P_i\!\left(\beta\frac{\Re w_-}{|w_-|}\right)-|w_-|>2/5,\qquad
 |w_+|-P_i\!\left(\beta\frac{\Re w_+}{|w_+|}\right)>2/5.
\]
Thus \(y_-\) is strictly inside the inner obstacle and \(y_+\) is strictly outside. The characteristic circle meets the actual inner wall by continuity. Evenness of the profiles and conjugation let the phase range over \([0,\pi/2]\). The rational parametrization \(t=s(1+ib)^2/(1+b^2)\) then uses \(b\in[0,1]\).

Every continuous path in the complex radial graph, parametrized by complex unit directions, from a real point to \(|X|\to\infty\) hits this barrier. It starts at \(s=1\), and \(|X|\) is bounded where \(s\) is bounded. This excludes finding a path through that graph on which all fixed real layer sources admit nonzero separate quadratic distances. On a fixed real meridian plane, the near endpoint itself must cross the inner wall. It starts at the real outer wall and is inside at the certified complex radius. In the axial meridian this is also an endpoint of the source azimuthal quadratic-distance integral. The same barrier holds for any smaller real equivalent source surface given by a radial graph at uniform inward radial distance at most \(2/5\) from the inner wall. Both endpoint inequalities survive such a displacement. Continuation of the integrated field by moving the meridional source contour or by constructing a smaller equivalent source would require separate control of the boundary density and of the resulting branches.

The [executable verifier](../experiments/certify_meridian_barrier.py) uses real and complex Arb arithmetic at 100 bits. Run `python experiments/certify_meridian_barrier.py` with Python-FLINT installed. Each positive decision uses an interval comparison. The dyadic rectangles cover the closed parameter square including its edges. The frozen-pair run certified 1,437,737 rectangles at a maximum total dyadic depth of 28.
