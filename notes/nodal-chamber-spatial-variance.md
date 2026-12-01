# Spatial variance of physical nodal chambers

Consider a fixed strictly nested sound-soft pair with smooth walls and connected exteriors, and assume the full far fields agree for one incident plane wave. Write \(\Omega=D_o\setminus\overline D_i\). Choose a nonzero real combination \(f\) of the two physical traveling-wave quadratures, or of the four real standing quadratures in the common-axis mirror setting. All such fields vanish on both walls. Let \(C\) be a connected component of one strict sign of \(f\) in \(\Omega\), and choose the sign so \(v=\pm f>0\) there. [Physical shell reduction](shell-matching.md) · [Standing quadrature independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

The zero extension \(V=v\mathbf1_C\) has a positive compactly supported distributional source \(\mu=(\Delta+k^2)V\), with full support \(\partial C\) and total mass \(k^2\int_C v\). These facts hold for irregular nodal boundaries. Let \(\mathbb P_\mu=\mu/\mu(\partial C)\) and \(\mathbb P_v=v\,dx/\int_C v\), with corresponding random position \(X\). Their means agree. The following necessary inequalities hold for every unit real vector \(d\) and every center \(c\):
\[
\begin{aligned}
 \operatorname{Var}_{\mathbb P_\mu}(d\cdot X)&>\frac{\pi^2}{4k^2},
 & \mathbb E_{\mathbb P_\mu}|X-c|^2&>\frac{\pi^2}{k^2},\\
 \operatorname{Var}_{\mathbb P_v}(d\cdot X)&>\frac{\pi^2/4-2}{k^2},
 & \mathbb E_{\mathbb P_v}|X-c|^2&>\frac{\pi^2-6}{k^2}.
\end{aligned}                                                            \tag{1}
\]
Here the strict radial inequalities use the physical standing or traveling fields. The non-strict radial constants are sharp for a general positive Dirichlet chamber, with equality for a ball ground state at its center. [Positive full-support chamber source](nodal-chamber-balance.md#positive-measure-on-one-chamber)

## Nonradiating positive source and supporting parabolas

For every complex vector \(\zeta\in\mathbb C^3\) with \(\zeta\cdot\zeta=k^2\) in the bilinear dot product, the distributional definition gives
\[
                   \int e^{i\zeta\cdot x}\,d\mu(x)=0.                 \tag{2}
\]
Use a compact cutoff equal to one on a neighborhood of \(\overline C\); it introduces no terms on the support of \(V\). In particular, \(\mathbb E_{\mathbb P_\mu}\cos(k d\cdot (X-c))=0\). Averaging over \(d\in S^2\), one also has \(\mathbb E_{\mathbb P_\mu}\operatorname{sinc}(k|X-c|)=0\), where \(\operatorname{sinc}t=\sin t/t\) is extended by \(1\) at zero.

The following two global inequalities apply:
\[
 \cos t\ \ge\ \frac{\pi}{4}-\frac{t^2}{\pi},
 \qquad
 \operatorname{sinc}t\ \ge\ \frac12-\frac{t^2}{2\pi^2}.                \tag{3}
\]
For the first, the derivative of the difference is \(2t/\pi-\sin t\) for \(t\ge0\). It is strictly negative on \((0,\pi/2)\) by strict concavity of sine there, and strictly positive on \((\pi/2,\infty)\). The unique nonnegative equality point is \(\pi/2\). For the second inequality multiply by \(t>0\) and consider \(F(t)=\sin t-t/2+t^3/(2\pi^2)\). On \((0,\pi)\) its second derivative is \(t(3/\pi^2-\sin t/t)\). The function \(\sin t/t\) is strictly decreasing there because \(\sin t-t\cos t\) has derivative \(t\sin t>0\). Thus \(F''\) changes sign exactly once, from negative to positive. With \(F'(0)=1/2\), \(F'(\pi)=0\) and \(F(0)=F(\pi)=0\), this implies \(F>0\) on \((0,\pi)\). For \(t>\pi\), \(F'(t)\ge-3/2+3t^2/(2\pi^2)>0\). The only nonnegative equality point for sinc is therefore \(\pi\). [Lean cosine minorant and probability second moment](../InverseScattering/NodalSpatialVariance.lean)

Apply (3) to the two zero expectations. For the directional result choose \(d\cdot c=\mathbb E_{\mathbb P_\mu}(d\cdot X)\). Equality would put \(\partial C\) in two parallel planes perpendicular to \(d\), by positivity and full support. An interior point whose height is in neither plane can be followed along a line perpendicular to \(d\) to its first exit from the bounded chamber. Its boundary exit point has the same height, a contradiction.

## Equality in the radial bound

Equality in the radial estimate puts \(\partial C\) on the sphere of radius \(\pi/k\) about \(c\). The connected ball and connected exterior of the sphere each have no internal chamber boundary. Since \(C\) is bounded and nonempty, it must be the ball. The positive Dirichlet mode on that ball is its simple ground state and is proportional to \(\operatorname{sinc}(k|x-c|)\). For irregular chambers the zero-trace property of the positive mode follows by truncation of its values, as in the chamber source construction. Unique continuation now makes the physical quadrature combination equal to this entire radial field throughout the inner exterior.

This is impossible for any quadrature combination with a nonzero real incident part. For the axial mirror setting that real incident part is \(A\cos(kz)+B\sin(kz)\); in the traveling setting it is also a real combination of those functions. Along a far horizontal line at a nonnodal height it has a nonzero limit, while the scattered parts and the radial sinc tend to zero.

In the only other case the real field is the imaginary part of the outgoing scattering response \(s\) to a nonzero real standing input \(A\cos(kz)+B\sin(kz)\). In the absence of mirror symmetry this case does not arise for a nonzero real linear combination of the two traveling quadratures. In the mirror setting, radiality of \(\operatorname{Im}s\) forces \(s\) to be radial on a far exterior. Indeed, compare it there with its rotation about \(c\); the difference is real and outgoing, hence zero by incoming/outgoing Rellich uniqueness. The outgoing radial field is \(s(x)=C_0e^{ik|x-c|}/|x-c|\) there with \(C_0\ne0\). Continuation gives that expression throughout the connected inner exterior punctured at \(c\), which remains connected. The center cannot lie in the exterior or on its smooth wall, since the resulting pole contradicts regularity there. On the inner wall \(s=-(A\cos(kz)+B\sin(kz))\) is real. The radii where that complex monopole is real form a discrete set. Each connected smooth wall component therefore lies at a constant radius and, being a compact embedded surface of the same dimension, is the entire sphere at that radius. The real standing input cannot be constant on its interval of heights. This contradiction makes the radial inequality strict. [Outgoing uniqueness and continuation](shell-matching.md)

Finally, pairing \(\mu\) with the coordinate linear and quadratic polynomials yields
\[
 \mathbb E_{\mathbb P_\mu}X=\mathbb E_{\mathbb P_v}X,\qquad
 \operatorname{Cov}_{\mathbb P_\mu}(X)
       =\operatorname{Cov}_{\mathbb P_v}(X)+\frac{2}{k^2}I_3 .
\]
Indeed, the source pairs a polynomial \(p\) with \(\int_C v(\Delta+k^2)p\), applying a compact cutoff to \(p\) if needed. The Laplacian of a linear polynomial is zero and \(\Delta[(d\cdot(x-c))^2]=2|d|^2\). The trace of the covariance correction is \(6/k^2\). These identities give the two volume tests in (1) using only positive field values on the actual chamber.

## Exponential localization and geometric consequences

For every \(\eta\in\mathbb R^3\) write \(\mathbb P_{\mu,\eta}\) for the probability measure proportional to \(e^{\eta\cdot x}\,d\mu\). If \(d\perp\eta\) is a unit vector, take \(\zeta=\sqrt{k^2+|\eta|^2}\,d-i\eta\) in (2). It follows that
\[
 \operatorname{Var}_{\mathbb P_{\mu,\eta}}(d\cdot X)
       >\frac{\pi^2}{4(k^2+|\eta|^2)}.                                \tag{4}
\]
Strictness follows from the same two-plane support argument, since tilting preserves full support. Equivalently, the Hessian of the log Laplace transform of the positive source, restricted to \(\eta^\perp\), obeys this lower bound as a quadratic form. In particular a suggested concentration near a supporting face can be tested after any finite exponential tilt without replacing the physical source by an arbitrary density.

For example, a chamber contained in a ball of radius at most \(\pi/k\) is excluded by the radial test. More generally, if \(C\) is contained in an ellipsoid centered at \(c\) with principal semiaxes \(R_1,R_2,R_3\), then
\[
             \frac{\pi^2}{4k^2}\sum_{j=1}^{3}R_j^{-2}<1.              \tag{5}
\]
In fact the source is supported in the closed ellipsoid, and each centered directional second moment is at least its directional variance. Summing the ellipsoid inequalities in principal coordinates gives (5). Under a proposed match these necessary tests apply to each sign chamber of every real projection, regardless of eigenspace multiplicity and without using a continuation of the outer wall into complex space. They do not force a violation for every fixed nested pair.
