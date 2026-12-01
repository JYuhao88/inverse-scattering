# A one-wave data criterion for the confocal family

Fix a Cartesian frame in the laboratory, its origin, two gaps \(\beta_1>\beta_2>0\), one real unit incident direction, and \(k>0\). Use the confocal coordinates and real joint orthonormal angular basis \(Y_{\ell h}\) of the [complex mode estimates](triaxial-complex-modes.md). Work in this centered frame, removing the known translation phase from the measured far field if the laboratory origin is different. Let \(A\) be an exact complex far field known to arise from some nonempty bounded smooth sound-soft solid with connected exterior. We give an iff criterion for that solid to belong to this prescribed confocal family. The criterion is an infinite collection of bounds on exact coefficients.

For explicit definitions put \(A_0=\operatorname{diag}(-\beta_1,-\beta_2,0)\), let \(S\) be its orthogonal compression to the tangent plane of the round sphere, and put \(B_0=(\operatorname{tr}S)I-S\). The operators are
\[
 T=-\Delta_{S^2}/4+k^2 \operatorname{tr}S/4,\qquad
 H=-\operatorname{div}_{S^2}(B_0\nabla_{S^2})/4+k^2\det S/4 .
\]
Take a real joint orthonormal eigenbasis with eigenvalues \(t_{\ell h},h_{\ell h}\). In nondecreasing order of the \(T\)-eigenvalue, allocate \(2\ell+1\) successive labels \(h\) to each \(\ell=0,1,\ldots\). The confocal level is \(\lambda=r^2\) and its physical semiaxes are \((\sqrt{r^2+\beta_1},\sqrt{r^2+\beta_2},r)\). With \(D(r)=(r^2+\beta_1)(r^2+\beta_2)\), separation gives
\[
 D p''+\tfrac12 D'p'+(k^2r^4-4r^2t_{\ell h}+4h_{\ell h})p=0 .
\]
The min–max and quadratic-form estimates give \(|t_{\ell h}|+|h_{\ell h}|\le C(1+\ell)^2\). These formulas fix the angular labeling and the radial normalization used below.

Write \(A_{\ell h}=\langle A,Y_{\ell h}\rangle\), using ordinary spherical area measure and an inner product linear in its first argument. Let \(p_{\ell h}(r)\) be the radial outgoing solution of equation (4) of the mode note, normalized by \(p_{\ell h}(r)\sim e^{ikr}/r\) at real positive infinity. Fix any testing radius \(r_*>0\). The criterion is the existence of finite \(B,C>0\) for which
\[
 |A_{\ell h}|\left(|p_{\ell h}(r_*)|+
                  \frac{|p'_{\ell h}(r_*)|}{1+\ell}\right)
       \le C\frac{B^\ell}{\ell!}\qquad(\ell\ge0,\ 1\le h\le2\ell+1).
 \tag{1}
\]
All quantities on the left are determined by the measured far field and the chosen coordinate system. In particular \(r_*\) can be chosen before knowing the location of the wall. The norm and constants are allowed to depend on the chart and the experiment.

## Radial normalization and propagation

For existence of \(p_{\ell h}\), solve the outgoing exterior Dirichlet problem on a confocal ellipsoid with boundary value \(Y_{\ell h}\). All other separated modes vanish by exterior uniqueness as in the mode note. Its outgoing far field is a scalar times \(Y_{\ell h}\) by the radial asymptotics of the projection and the uniform relation \(|X|=r+O(r^{-1})\), \(\widehat X=\omega+O(r^{-2})\). This scalar is nonzero by Rellich since the prescribed boundary value is nonzero. Divide by that scalar and continue the radial solution to \(r>0\) by its regular ODE. There is only one such outgoing normalization: the difference times \(Y_{\ell h}\) has zero far field and vanishes off a large ball by Rellich. For the same reason, the projected scattered coefficient of *any* realizing body on all sufficiently large confocal slices equals \(A_{\ell h}p_{\ell h}(r)\). Projection and modewise outgoing reconstruction are justified on a sufficiently large physical tail by the same separation and differentiated expansion, with no assumption on the shape inside the tail.

Along any compact positive radial interval the scaled first-order system for \((p,p'/(1+\ell))\) costs \(e^{C'(1+\ell)}\). Thus (1) is equivalent for all choices of positive testing radius. For a confocal ellipsoid it holds on its actual wall by the factorial estimate for the physical scattered Cauchy data, hence on the chosen test slice. This proves necessity.

## Sufficiency for arbitrary realizing bodies

Assume (1). The radial continuation and reciprocal-coordinate maximum principle in the [mode proof](triaxial-complex-modes.md#physical-boundary-data-and-radial-continuation) start directly from these Cauchy coefficients. For each fixed mode, regularity of its normalized outgoing branch at reciprocal infinity comes from the auxiliary ellipsoid construction above. The contour propagation and angular estimates thus give a continued scattered field on the whole confocal chart and the exponential bound on every complex moving meridian. It agrees with the actual scattered field near infinity by the projection identity. Add the single prescribed incident plane wave.

The [moving-meridian zero-set argument](triaxial-moving-meridian.md#positive-envelopes-over-the-phase-plane) uses only this growth and the incident term to prove that every smooth two-dimensional nodal patch off the disk lies locally on a confocal level and makes the whole real level nodal. More explicitly, the common polar sample at \(t=1\) has a discrete real radial zero set. Every regular meridian slice of the wall gives a zero in that set. The slice points are dense on the patch, so its radius lies in the same discrete set everywhere and is constant on each connected patch. Angular analyticity gives the entire nodal level.

There is at most one such level. Between any two distinct positive nodal levels the [radial energy inequality](confocal-scattering-commutation.md#direct-shell-proof) eliminates all sufficiently high angular modes of the total field, contradicting the incoming plane wave at infinity. There is at least one for realizable data. Take the unbounded component \(E\) of the complement of the realizing closed solid and the focal disk \(K\). Its boundary must meet the complement of \(K\): otherwise the connected complement of \(K\), which contains the far tail, would lie entirely in \(E\), leaving no room for a nonempty open solid. Each such boundary point gives a local smooth nodal patch by exterior equality and the sound-soft condition. Hence there is a unique confocal nodal level. Now the [exterior-component argument](triaxial-moving-meridian.md#the-arbitrary-comparison-topology) identifies the realizing solid with the interior of that ellipsoid.

The factorial rate in (1) therefore has a geometric consequence even when no reference body with the measured data is given. In this fixed confocal coordinate system, imposing that bound on smooth realizable data already forces an ellipsoid. Extending the proof to genuinely nonquadric reference walls requires another estimate or another choice of coordinates.
