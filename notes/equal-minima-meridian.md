# A strictly nested test with two equal characteristic minima

A bounded algebraic body and any larger centered dilate give an explicit test of the [reduced itinerary comparison](repeated-critical-abscissas.md). The imaginary meridian has two distinct, nondegenerate minima of exactly the same value, zero. Scaling preserves that value. For every fixed positive wavenumber, a single axial plane wave nevertheless gives different complex far fields for any two scales. Visibility of an individual minimum need not be decided to apply the comparison.

Put
\[
 t=h^2,\quad C(t)=(t-1)(t-4),\qquad P(t)=t+\frac{C(t)^2}{1024}.
\]
The physical body is the central bounded component with disk sections \(\rho^2<P(-z^2)\), containing the origin. Indeed \(P(0)=1/64\), \(P(-1/16)<0\), and
\[
 512P'(t)=2t^3-15t^2+33t+492>0\qquad(-1/16\le t\le0).
\]
Thus the first positive physical pole is simple as a root in \(z\) of the squared section radius. The two poles are regular points of the implicit surface, and the central component has connected exterior. Its section radius decreases strictly with \(|z|\) up to the poles, which gives strict enclosure by any centered dilate of factor greater than one. On the imaginary meridian the radius is \(F(h)=\sqrt{P(h^2)}\), positive for all \(h\ge0\). Also \(P'(t)>0\) for \(t\ge0\), since the quadratic \(2t^2-15t+33\) in \(512P'=492+t(2t^2-15t+33)\) has negative discriminant. In particular \((F+h)'>0\).

For \(h>0\), \(F'(h)=hP'(t)/\sqrt{P(t)}>0\), and
\[
 (F'-1)(F'+1)P(t)=tP'(t)^2-P(t)=\frac{C(t)g(t)}{1024\cdot256},
\]
where
\[
 g(t)=4t^5-40t^4+141t^3+1587t^2-3740t-1024.
\]
On \([0,1]\) the three positive powers are at most \(1732t\). On \([1,2]\) use \(g/256=7t^2-15t-4+tC(t)(2t-5)^2/256\); both terms are nonpositive and the first is strictly negative there. For \(t\ge2\),
\[
 g'(t)=20t^2(t-4)^2+103t^2+3174t-3740>0 .
\]
Since \(g(2)=-1540\) and \(g(3)=3578\), there is a unique positive root \(t_0\in(2,3)\), and it is simple. Lean verifies the derivative factorization, monotonicity and the complete list of nonnegative roots of the critical-point equation. It also connects those roots to the derivative of the actual square-root wall and computes the two equal minima values. [Exact polynomial proof](../InverseScattering/RepeatedFoldPolynomial.lean)

These identities give exactly three simple turns of \(x=F-h\), at \(h=1,\sqrt{t_0},2\). The first and last are minima with \(x=0\); the middle one is a positive maximum. The final leg tends to \(+\infty\). The [terminal energy estimate](last-return-energy.md) applies because the complete meridian is positive and algebraic. For a dilate of factor \(L>0\), \(F_L(h)=LF(h/L)\), so the minima still have abscissa zero while the equatorial radius is \(L/8\). Equality of the far fields would force equality of those radii by the reduced comparison. In particular the scales one and two form an explicit pair for which a shell normal-trace match is excluded for every \(k>0\), with no multiplicity restriction.
