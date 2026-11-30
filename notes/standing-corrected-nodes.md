# Nested nodal walls for an odd corrected standing wave

For any \(k>0\) and finite \(m\ge2\), there is a real entire Helmholtz field
\[
 I_\epsilon(x)=\sin(kz)+H_{h_\epsilon}(x),\qquad
 H_h(x)=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,dS_\omega,
 \qquad h_\epsilon(\omega)=\frac{\omega_3}{4\pi i\epsilon},
\]
with \(m\) strictly nested closed analytic nodal walls. For sufficiently small nonzero real \(\epsilon\), the walls enclose smooth strictly convex bodies of revolution invariant under reflection in \(z=0\). All these sound-soft bodies have zero scattered field for the same \(I_\epsilon\). This supplies the mirror-odd counterpart to the [even corrected standing example](time-reversal.md#when-a-plane-wave-has-an-infinite-cyclic-space).

## Construction through the equator

Set \(t=k|x|\) and \(\mu=z/|x|\) for \(x\ne0\). The spherical average of \(e^{ik\omega\cdot x}\) is \(j_0(t)=\sin(t)/t\). Differentiating in \(z\), and using \(j_0'(t)=-j_1(t)\), gives
\[
 H_{\omega_3/(4\pi i)}(x)=\mu j_1(t),\qquad j_1(t)=\frac{\sin t-t\cos t}{t^2}.
\]
The integral also defines the extension through the origin. Thus \(\epsilon I_\epsilon(x)=\mu f_\epsilon(t,\mu)\), where the function
\[
 f_\epsilon(t,\mu)=j_1(t)+\epsilon\int_0^t\cos(s\mu)\,ds
\]
is real analytic for \(t>0\) and every real \(\mu\), and is even in \(\mu\). In particular its value at the equator is \(j_1(t)+\epsilon t\). This quotient removes the zero forced by oddness on the equatorial plane.

For \(j=1,\ldots,m\), let \(\tau_j\in(j\pi,j\pi+\pi/2)\) solve \(\tan \tau_j=\tau_j\). There is a unique root on this interval since \(\tan t-t\) increases strictly from a negative value to infinity. The derivative of \(\sin t-t\cos t\) is \(t\sin t\), nonzero at \(\tau_j\), so \(j_1'(\tau_j)\ne0\). Choose positive \(\delta_j\) with the intervals \([\tau_j-\delta_j,\tau_j+\delta_j]\subset(0,\infty)\) disjoint and ordered. Also require \(c_j=\min|j_1'|>0\) on the \(j\)-th interval. For \(\mu\in[-1,1]\), bound
\[
 \left|\int_0^t\cos(s\mu)\,ds\right|\le t,\qquad
 |\partial_t f_\epsilon(t,\mu)-j_1'(t)|\le|\epsilon|.
\]
Take \(0<|\epsilon|<\min_j\{c_j/2,c_j\delta_j/[2(\tau_j+\delta_j)]\}\). Then \(f_\epsilon\) retains the opposite endpoint signs of \(j_1\) on each interval and has nonzero radial derivative of constant sign there. Consequently each interval has exactly one root \(T_j(\epsilon,\mu)\) for every \(\mu\in[-1,1]\). The analytic implicit function theorem at those roots gives an even real-analytic function of \(\mu\) on a neighborhood of \([-1,1]\), including at the poles. It also gives analytic dependence on \(\epsilon\) locally at zero, with \(T_j(0,\mu)=\tau_j\).

The \(j\)-th wall is the positive radial graph \(x=T_j(\epsilon,\omega_3)\omega/k\) for \(\omega\in S^2\). Its interior is a bounded domain with connected exterior. The walls and their strict ordering follow from the disjoint radial intervals. For sufficiently small \(|\epsilon|\) the graphs converge in \(C^2\) to round spheres, so they have positive principal curvatures. For nonzero \(\epsilon\) a graph cannot have constant \(t\), since \(\sin(t\mu)/\mu\) has a nonzero quadratic term in \(\mu\) whenever \(t>0\). Any sphere with both required symmetries has center at the origin, so all these walls are genuinely nonspherical.

The physical field vanishes on each wall by the factorization. Near an equatorial intersection, \(f_\epsilon=0\) defines the wall with \(\partial_t f_\epsilon\ne0\), while \(\mu=0\) defines the equatorial plane. They intersect transversely, and \(I_\epsilon=\mu f_\epsilon/\epsilon\) has a second-order zero at every point on their intersection. In particular the vanishing gradient there does not compromise smoothness of the wall itself. The radiation condition holds for the zero scattered field. Exterior direct uniqueness therefore gives exactly zero far field on each obstacle for this common corrected incidence.

## Scope of the example

This proves that the mere existence of an odd incident atomic datum with a smooth Herglotz correction, non-scattering on both walls, is compatible even with strict convexity. The correction forced by rank-one saturation of a **pure** standing match has the additional form \((1+\beta^2)\operatorname{Im}S_ot_o(q)\), where \(q\) is the imaginary part of the matched standing total field. The explicit density above is prescribed independently of that physical field. [Physical constraint at rank-one saturation](interface-spectral-budget.md#which-part-of-the-budget-is-used-by-a-physical-match)

In fact for sufficiently small \(|\epsilon|\), any two of the constructed bodies have different far fields for the pure sine incidence. First take the limiting spheres at \(\epsilon=0\). A match would make the inner total field zero on both spheres by exterior Rellich uniqueness. Its projection in any odd zonal angular degree \(\ell\) would then give a radial Dirichlet solution on \((\tau_i/k,\tau_j/k)\), where \(i<j\). Write \(v(r)\) for that projection times \(r\). Its equation and energy identity are
\[
 -v''+\frac{\ell(\ell+1)}{r^2}v=k^2v,\qquad
 \int_{\tau_i/k}^{\tau_j/k}
 \left(|v'|^2+\left(\frac{\ell(\ell+1)}{r^2}-k^2\right)|v|^2\right)\,dr=0 .
\]
Choose an odd \(\ell\) with \(\ell(\ell+1)>\tau_m^2\). Then \(v=0\) on the interval and radial ODE uniqueness gives zero throughout the inner exterior. But the incident sine has a nonzero regular spherical coefficient in every odd zonal degree. This follows from the plane-wave expansion at the two poles, where the degree-\(\ell\) Legendre values are \(1\) and \((-1)^\ell\). Its nonzero incoming Hankel coefficient cannot be canceled by an outgoing scattered field. This contradiction gives a nonzero far-field difference for every pair at \(\epsilon=0\). The boundary parametrizations and the pulled-back sine Dirichlet data are continuous in \(C^{1,\alpha}\) at zero. Continuity of the far-field map gives the same strict inequality for sufficiently small \(|\epsilon|\), uniformly over the finite list of wall pairs. [DLMF, plane-wave expansion and Hankel decomposition](https://dlmf.nist.gov/10.60.E7) · [Dalla Riva–Luzzini–Musolino, Theorem 4.5](https://arxiv.org/pdf/2110.05393#page=12)

The [Lean radial calculation](../InverseScattering/OddNodalShell.lean) gives a single positive perturbation threshold for two disjoint radial root intervals of the actual \(j_1\) profile, simultaneously for all latitudes including the equator. It also verifies the derivative-based uniqueness test. Analytic gluing of the latitude branches into the walls and the pure-standing-wave far-field separation above are written arguments.
