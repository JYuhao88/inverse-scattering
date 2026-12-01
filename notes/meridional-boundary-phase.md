# An oriented wall-phase test for additional meridional vortices

Fix positive frequency and axial plane-wave incidence. Suppose two smooth, strictly nested, coaxial, equatorially symmetric sound-soft obstacles have identical data. Their odd standing total field \(O\), obtained from the two reflected traveling fields, vanishes on both walls and on the equator. Work on the connected upper off-axis meridian \(M\) of an invariant matching shell component meeting the equator. Assume \(M\) has a piecewise smooth Jordan boundary. Write \(J=\operatorname{Im}(\overline O\nabla O)\) and normalize the weighted stream function by
\[
 \Psi_\rho=\rho J_z,\qquad \Psi_z=-\rho J_\rho,\qquad \Psi|_{\partial M}=0 .
\]
The constant boundary value follows from the zero Dirichlet trace on the walls and equator and the weight \(\rho\) on the axis. Use the actual inner total field throughout. Its wall traces are determined from exact far-field data by exterior continuation for a prescribed comparison. [Common-shell reduction](shell-matching.md) · [Meridional stream construction](current-obstruction.md)

## The oriented boundary sign

On a smooth off-axis arc of either physical wall, let \(s\) be arclength with \(M\) on the left. Inward distance \(t\) gives a local normal chart \(x(s,t)=x(s,0)+t n(s)\). Put \(g(s)=\partial_n O(x(s,0))\) and
\[
 W(s)=\operatorname{Im}(\overline{g(s)}\,g'(s)).
\]
Changing the convention for \(n\) multiplies \(g\) and \(g'\) by the same minus sign and leaves \(W\) unchanged. Changing the orientation of \(s\) reverses \(W\). By the Dirichlet boundary condition and one-sided Taylor expansion,
\[
 O(x(s,t))=t g(s)+O(t^2),\qquad
 \partial_s O(x(s,t))=t g'(s)+O(t^2).
\]
With \(\tau=x_s(s,0)\) unit and \(n\) its positive quarter-turn, \(J\cdot\tau=(1+O(t))\operatorname{Im}(\overline O\,\partial_s O)\) and \(\Psi_t=-\rho J\cdot\tau\). Integration on the normal segment gives
\[
  \Psi(x(s,t))=-\frac{\rho(x(s,0))}{3}W(s)t^3+O(t^4).
\]
The Lean module proves the normalized tangential-current limit from the four right derivatives and the cubic coefficient from the quadratic derivative coefficient using Cauchy's mean-value theorem. It derives both corresponding strict signs of the stream increment. [Lean boundary phase](../InverseScattering/MeridionalBoundaryPhase.lean)

Suppose \(W\) is positive at one regular off-axis boundary point and negative at another, allowing points on different physical walls. The two signs imply a positive interior maximum and a negative interior minimum of the stream function. At any point where \(O\ne0\), \(\Psi\) solves the local uniformly elliptic equation \(\operatorname{div}((\rho |O|^2)^{-1}\nabla\Psi)=0\). An interior extremum there would make \(\Psi\) constant nearby and the field locally of constant phase. The physical independence of the two odd quadratures excludes this by unique continuation. Both global extremal points are thus zeros of \(O\), and they are distinct. When those zeros are isolated, their phase degrees are strictly negative and strictly positive, respectively. [Stream extremum and degree sign](current-obstruction.md#cross-sections-and-isolated-phase-vortices)

## Degree and the strengthened spectral threshold

Assume additionally that \(O\) is nonzero in an interior collar of the full boundary of \(M\), and that \(O/|O|\) has degree \(D\ne0\) on a positively oriented simple contour in the collar enclosing all its zeros. If the phase extends continuously through the closed collar, one may compute the same degree along \(\partial M\). The collar hypothesis includes its junctions, such as a wall–equator corner. On regular Dirichlet arcs with nonzero \(g\), the boundary phase equals \(g/|g|\) for the inward convention.

If every interior zero is simple, the zeros form a closed discrete subset of the compact interior region outside the collar, hence the number is finite. Additivity of degree, by removing disjoint small disks around the zeros, gives \(D=N_+-N_-\), where \(N_\pm\) count signs of the vortices. The two boundary signs force \(N_\pm\ge1\). This follows directly at a simple zero \(p\). If \(A\) is the real Jacobian of \((\operatorname{Re}O,\operatorname{Im}O)\) there and \(R_{\pi/2}\) is the positive quarter-turn, then
\[
 J(p+h)=\det(A)R_{\pi/2}h+O(|h|^2),\qquad
 \Psi(p+h)=\Psi(p)+\tfrac12\rho(p)\det(A)|h|^2+O(|h|^3).
\]
The maximum has negative degree and the minimum positive degree. Consequently
\[
 \#\{O=0 \text{ in }M\}=N_++N_-\ge |D|+2\ge3 .
\]

Use \(r_-\) for the number of odd axisymmetric eigenvalues strictly below \(k^2\), with multiplicity. Independence already implies \(r_-\ge1\). At \(r_-=1\), the existing interior order test forces all common zeros to be simple and the disk-meridian theorem permits at most two. The boundary test therefore gives \(r_-\ge2\) without an extra simplicity assumption on the physical field. A match subject to this test requires at least four odd and six even axisymmetric modes at or below \(k^2\). In a ball of radius \(R\) centered at the axis–mirror intersection and containing the outer body, this implies \(kR>3\pi\). Thus the criterion rejects proposed matches with \(kR\le 3\pi\) under the two sign and collar-degree hypotheses, at any parity multiplicity. [Three-vortex theorem and strict ball threshold](axial-phase-vortices.md)

A second certificate uses the same two wall signs and a finite check in place of the full collar degree. Suppose the convex hull of finitely many values of \(g\) on one compact connected off-axis wall arc contains zero in its interior. Every real projection then takes both strict signs inside an arbitrarily thin connected inward collar of that arc. At \(r_-=1\) this excludes the compact nodal-circle alternative for each real projection. The two opposite stream extrema already supply two distinct common zeros, and the two-point version of the disk-meridian theorem gives the same contradiction. This second certificate needs no full-boundary collar or global winding. [Finite derivative test for the two-point version](axial-phase-vortices.md#three-simple-vortices-at-the-lowest-possible-strict-count)

The two oriented signs and the nonzero boundary degree are separate inputs. When the degree is zero, the forced opposite-sign pair may account for all simple zeros. On a noncharacteristic analytic wall arc off the axis, the analytic Cauchy theorem permits arbitrary analytic complex Neumann data for a local Helmholtz germ with zero Dirichlet data. For example \(g(s)=e^{i\vartheta(s)}\) gives \(W(s)=\vartheta'(s)\). A sign restriction on this observable requires information beyond the local two-quadrature Dirichlet condition.
