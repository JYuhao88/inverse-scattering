# A measured gap for the unit ball against obstacles confined to the hidden region

Fix a unit vector \(e\) and let
\[
 H=\{x:\ |x|\le 1,\quad x\cdot e\ge 2|x|^2/(1+|x|^2)\},
 \qquad K_2=\pi\left(\frac{4}{3(\log 2-2/3)}\right)^{1/3}.
\]
Let \(\Gamma\subset\mathbb R^3\) be any fixed compact set of zero Sobolev \(H^1\) capacity, and let \(I\subset(0,K_2)\) be a nonempty compact positive frequency band. There are \(\epsilon_0,\eta>0\) such that, for every bounded smooth sound-soft solid \(C\) with connected exterior and \(\overline C\subset\{x:\operatorname{dist}(x,H\cup\Gamma)<\epsilon_0\}\),
\[
 \|A_C(\cdot;k,d)-A_{B_1}(\cdot;k,d)\|_{L^2(S^2)}
 \ge \eta
 \qquad(k\in I,\ d\in S^2).
\]
Both patterns are for the same traveling incident wave \(e^{ikd\cdot x}\) and are the coefficients of \(e^{ik|x|}/|x|\) in the outgoing fields. The constants depend on the carrier and band. No quantitative bound on comparison-wall regularity or trapping is assumed.

## Exterior connectivity and identification from the data

The exterior of \(H\) is path connected. For an off-axis point, increase cylindrical radius at fixed \(x\cdot e\) until outside the unit ball, using monotonicity of \(2r^2/(1+r^2)\) in \(r\). An axial point in the open exterior can first move off the axis in a small ball. Removing \(\Gamma\) preserves connectedness. Indeed, choose cutoffs \(0\le\eta_j\le1\) equal to one near \(\Gamma\) and tending to zero in \(H^1(\mathbb R^3)\), as given by zero capacity. If the complement of \(\Gamma\) in the open exterior of \(H\) were disconnected, the indicator of a single component, multiplied by \(1-\eta_j\), is locally \(H^1\) on that exterior. Its gradient equals the negative cutoff gradient on that component and is zero elsewhere, since the product vanishes in a neighborhood of \(\Gamma\). The products converge locally in \(L^2\) to the indicator, with gradients tending to zero. The indicator would be constant almost everywhere on the connected exterior of \(H\), which two distinct nonempty open components contradict. Write \(E=\mathbb R^3\setminus(H\cup\Gamma)\) for the resulting connected open set. The set \(\Gamma\) has volume zero.

If the gap failed, we could choose \(C_j\) in the \(1/j\)-neighborhood of \(H\cup\Gamma\) with \(k_j\to k_*\in I\), \(d_j\to d_*\), and far-field differences tending to zero. Continuity of the ball data in \(k,d\) gives \(A_j=A_{C_j}(\cdot;k_j,d_j)\to A_{B_1}(\cdot;k_*,d_*)\) in \(L^2\). Fix an enclosing sphere \(S_R\) with a free annulus on its interior side. Any weak \(H^1(B_R)\) limit of zero-extended real phase fields \(\operatorname{Re}(a_j u_j)\), where \(a_j\to a\) and \(u_j\) is the physical comparison total field, equals \(\operatorname{Re}(a U_B)\) on that annulus. Here \(U_B\) is the punctured continuation of the actual limiting ball total field. In a real orthonormal spherical harmonic basis, the scattered radial coefficient of order \((\ell,m)\) is exactly
\[
 k_j i^{\ell+1} A_{j,\ell m}\,h_\ell^{(1)}(k_jr).
\]
Every fixed coefficient converges uniformly on compact radial intervals of the free annulus, along with the projected incident term. Weak convergence and angular completeness therefore identify the limit. Compact tests supported in \(E\cap B_R\) eventually miss \(C_j\), so the local Helmholtz equation passes to the limit. Unique continuation identifies it with the same ball quadrature on \(E\cap B_R\) away from the origin. Paths in \(E\) can be kept inside \(B_R\) by retracting outside pieces to a sphere that still encloses the fixed carrier. A single point deletion does not disconnect an open connected subset of \(\mathbb R^3\). [Outgoing spherical expansion](spherical-two-channel.md) · [Ball continuation](ball-nodal-rigidity.md)

## Controlling the two real phases without a near-field bound

For \(v_j=\operatorname{Re}(a_j u_j)\), use the corrected incidence
\[
 c_k=\frac{2\pi}{ik},\qquad
 g_j(\omega)=-\frac{\overline{a_j A_j(-\omega)}}{2c_{k_j}},\qquad
 h_j=\operatorname{Re}(a_j e^{ik_jd_j\cdot x})+
       \int_{S^2}e^{ik_j\omega\cdot x}g_j(\omega)\,d\omega .
\]
Then \(v_j-h_j\) is outgoing. The incoming coefficient of the Herglotz term cancels the incoming coefficient of the conjugate scattered wave in \(v_j\). The correction \(h_j\) is bounded in every fixed \(C^m\) norm on \(B_R\) by a constant times \(|a_j|\), by Cauchy–Schwarz and the measured \(L^2\) bound. On \(S_R\), the outgoing spherical DtN operator \(T_{k_j}\) has nonpositive real part and is uniformly bounded \(H^{1/2}\to H^{-1/2}\) on \(I\). For the latter, its multipliers are \(k_j(h_\ell^{(1)})'(k_jR)/h_\ell^{(1)}(k_jR)\). The Hankel recurrence and \(|h_{\ell-1}^{(1)}(s)|\le|h_\ell^{(1)}(s)|\) for real \(s>0\) bound them by a constant times \(1+\ell\), uniformly over \(I\). Green's identity on the comparison exterior inside \(S_R\), using the zero Dirichlet trace on \(C_j\), yields for the zero extensions
\[
 \|\nabla v_j\|_2^2\le
 k_j^2\|v_j\|_2^2+C|a_j|\|v_j\|_{H^1(B_R)}.
\]
The boundary forcing here is \(\partial_\nu h_j-T_{k_j}\gamma h_j\). This is the real-phase energy estimate used in the [fixed-core far-field gap](core-farfield-gap.md). [Spherical multiplier bounds](flattening-screen-data.md)

The smallest \(L^2(B_R)\) norm over \(|a_j|=1\) must tend to infinity. Otherwise a bounded subsequence of phases has bounded \(H^1(B_R)\) by the energy estimate, and its limit is a unit real quadrature of the continued ball field on \(E\). Every such quadrature fails to be locally \(L^2\) in a wedge outside \(H\). In coordinates with axis \(d_*\) put \(\lambda=d_*\cdot x/r^2\). The leading term is \(-e^{k_*/(2r)}e^{ik_*\lambda/2}/(\sqrt2\,r)\), with relative error \(O(r)\) uniformly on bounded \(\lambda\)-intervals. Choose the sign of \(\lambda\) giving \(x\cdot e<0\) if \(d_*=\pm e\). Otherwise take an equatorial azimuth arc with strictly negative \(e\)-projection, which stays negative for bounded \(\lambda\) and small \(r\). On a smaller interval in \(\lambda\), the real part of \(a e^{ik_*\lambda/2}\) is bounded away from zero, since \(k_*>0\) and \(|a|=1\). The square integral diverges by \(\int_0^\delta r e^{k_*/r}dr=\infty\). Removing \(\Gamma\) does not change that integral. This contradicts the bounded \(H^1\) limit. [Uniform ball asymptotic](../experiments/danus/single-wave-uniqueness/analytic-spike-at-six-review/predecessors/356c7e8f11d113f5.md)

## Spectral contradiction on the carrier

Take an \(L^2(B_R)\)-orthonormal basis of the real span of the two physical phase fields at each \(j\). The divergence of the minimum over the coefficient unit circle implies that the phase coefficients of both normalized fields tend to zero. The energy estimate bounds their gradients, with the boundary forcing term tending to zero. Pass to simultaneous strong \(L^2\), weak \(H^1\) limits. They remain orthonormal, and the free-annulus coefficient argument with \(a_j\to0\), followed by continuation in \(E\), makes both limits zero almost everywhere outside \(H\). They extend as global \(H^1\) functions by zero outside \(B_R\), since \(H\) is strictly inside \(B_R\). On their real two-dimensional span, weak lower semicontinuity and the same phase energy estimate give Rayleigh quotient at most \(k_*^2\).

For each \(\delta>0\) this span lies in \(H^1_0(\{x:\operatorname{dist}(x,H)<\delta\})\), by mollification of the globally supported limits. By min–max and Krahn–Szegő, the second eigenvalue on this neighborhood is at most \(k_*^2\) and at least the first eigenvalue of a ball of half its volume. The volumes decrease to \(|H|=2\pi(\log 2-2/3)\) as \(\delta\downarrow0\). Thus \(k_*\ge K_2\), a contradiction. The spectral calculation is the same as for [the two limiting trials of the exponential spike](exponential-spike-uniqueness.md#two-limiting-trials-on-the-same-small-region). [Krahn–Szegő inequality, Brasco–Pratelli, Corollary 3.2](https://cvgmt.sns.it/paper/1034/)
