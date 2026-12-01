# Single-wave uniqueness when \(k\,\operatorname{cap}(\overline D)\le 1/6\)

Fix \(k>0\), \(d\in S^2\), and the incident field \(p(x)=e^{ikd\cdot x}\). Let \(D,C\) be bounded nonempty connected smooth sound-soft domains in three dimensions with connected exteriors. Capacity is Newtonian with \(\operatorname{cap}(\overline B_a)=a\). If
\[
 k\,\operatorname{cap}(\overline D)\le 1/6
 \quad\text{and}\quad
 u_D^\infty(\hat x;d,k)=u_C^\infty(\hat x;d,k)
 \quad\text{for every }\hat x\in S^2 ,
\]
then \(C=D\). The capacity condition is imposed on \(D\) alone. Both diameters can be arbitrarily large in wavelengths. The constant is sufficient.

## A cutoff adapted to the charge

Write \(c=\operatorname{cap}(\overline D)>0\), \(b=kc\). The equilibrium potential \(V\) equals one on \(\overline D\), vanishes at infinity, and satisfies \(-\Delta V=4\pi\mu\) for a positive measure of mass \(c\) on the wall. Set \(\eta=(2V-1)_+\) and \(E=\{V\ge1/2\}\). The equilibrium potential of \(E\) is \(\min(2V,1)\), by the exterior Dirichlet characterization, and its leading coefficient at infinity is \(2c\). Isocapacitance and testing the equation for \(V\) against \(\eta\) give
\[
 |E|\le (32\pi/3)c^3,\qquad 0\le\eta\le1,\qquad
 \|\nabla\eta\|_2^2=8\pi c.
 \tag{1}
\]
This cutoff equals one on the original wall. Smoothness there ensures its Sobolev trace agrees with the pointwise value. [Equilibrium cutoff and normalization](diameter-free-layer-energy.md#the-equilibrium-cutoff) · [De Philippis, Marini and Mukoseeva, §1](https://arxiv.org/abs/1901.11309)

Write \(\Phi_k=e^{ik|x|}/(4\pi |x|)\) and \(S_k q=\Phi_k*q\). With \(\nu_D\) pointing out of the solid, the actual smooth complex wall density \(q=(\partial_{\nu_D}u_D)dS\) satisfies \(u_D=p-S_kq\) in the exterior and \(S_kq=p\) on the wall. Indeed the zero extension of \(u_D\) satisfies \((-\Delta-k^2)\widetilde u_D=-q\), and \(\widetilde u_D-p\) is outgoing. Set \(h=S_0q\), \(N=\|\nabla h\|_2\). The continuous static single layer satisfies \(-\Delta h=q\), so \(\int h\,d\bar q=N^2\) by the Dirichlet energy identity. [Physical representation](capacity-obstruction.md#the-necessary-capacity-inequality)

For each compactly supported smooth test \(\phi\), \(q\) pairs equally with \(\phi\) and \(\eta\phi\). Integration against the gradient of \(h\) gives the distributional identity
\[
 q=f-\operatorname{div}F,\qquad F=\eta\nabla h,\quad f=\nabla\eta\cdot\nabla h.
\]
Both functions are supported on \(E\), and
\[
 \|F\|_2\le N,\quad \|F\|_1\le (32\pi c^3/3)^{1/2}N,\quad
 \|f\|_1\le (8\pi c)^{1/2}N.                                  \tag{2}
\]

## Coercivity for the actual charge

Let \(H=\Phi_k-\Phi_0\). Its radial representation is \(H(r)=(ik/4\pi)\int_0^1e^{ikrt}\,dt\), hence \(|H|\le k/(4\pi)\), \(|H'|\le k^2/(8\pi)\). Differentiating \(H'\) and integrating by parts in \(t\) gives
\[
 r H''(r)=-\frac{k^2}{4\pi}\left(e^{ikr}-2\int_0^1 t e^{ikrt}\,dt\right).
\]
Thus \(\|\nabla^2 H(x)\|_{\rm op}\le2k^2/(4\pi |x|)\): the radial and tangential eigenvalues are \(H''\) and \(H'/r\) in a real orthonormal basis. The same weak Hessian is valid through the origin since the gradient is bounded.

For any measurable set of volume \(4\pi a^3/3\), layer cake gives \(\sup_y\int_A |x-y|^{-1}dx\le 2\pi a^2\) and \(\sup_y\int_A |x-y|^{-2}dx\le 4\pi a\). Schur's test therefore bounds the \(1/|x-y|\) operator from \(L^2(E)\) to itself by \(8\pi c^2\). Expand \(q=f-\operatorname{div}F\) in both variables of the pairing with \(H\). In order, the \(ff\), two mixed, and \(FF\) terms are bounded by \((k/4\pi)\|f\|_1^2\), \((k^2/4\pi)\|f\|_1\|F\|_1\), and \((2k^2/4\pi)8\pi c^2\|F\|_2^2\). Consequently
\[
 \left|\int (H*q)\,d\bar q\right|\le \theta N^2,\qquad
 \theta=2b+(4+4/\sqrt3)b^2 .                                    \tag{3}
\]
To justify integration by parts, convolve \(H\) with a smooth radial nonnegative approximate identity. Its value and gradient obey the same uniform bounds. The averaged \(1/r\) majorant of its Hessian is at most \(1/r\) by the spherical mean formula for the Newtonian kernel. Schur bounds the double integral of \(|F(x)||F(y)|/|x-y|\), so dominated convergence applies off the measure-zero diagonal for the \(FF\) term. Bounded convergence handles the other volume terms and local uniform convergence handles the original finite wall measures. Compact source supports allow a test cutoff equal to one in their neighborhood.

Since \(|\nabla(\eta p)|^2=|\nabla\eta|^2+k^2\eta^2\), the trace equality and (3) imply
\[
 (1-\theta)N^2
 \le \left|\int (S_kq)\,d\bar q\right|
 =\left|\int \eta p\,d\bar q\right|
 \le N\sqrt{8\pi c(1+4b^2/3)}.                                  \tag{4}
\]
Everything here applies directly to the physical density, at its given frequency.

## An upper bound on any observation set

Let \(A\) be a bounded measurable set of positive volume \(|A|=4\pi a^3/3\). For the \(f\) term, the \(L^2(A)\) norm of each kernel translate is at most \(\sqrt{a/(4\pi)}\). For the \(F\) term use \(|\nabla\Phi_k|\le (k/r+1/r^2)/(4\pi)\). Its \(k/r\) part has the same translate estimate times \(k\). Its \(1/r^2\) part as an integral operator from \(L^2(E)\) to \(L^2(A)\) has Schur norm at most \(\sqrt{2ca}\), since the two integrals of \(1/(4\pi r^2)\) are bounded by \(a\) and \(2c\). Equations (2) give
\[
 \|S_kq\|_{L^2(A)}
 \le (2\sqrt2+\sqrt{8/3}\,b)\,N\sqrt{ca}.                       \tag{5}
\]
All kernels used for (5) are locally integrable and the indicated absolute-value bounds give finite norms. Thus convolution of the compactly supported distribution \(q=f-\operatorname{div}F\) yields the stated functions almost everywhere.

Divide (5) by \(\sqrt{|A|}\) and use (4). For \(\theta<1\) this gives
\[
 \frac{\|S_kq\|_{L^2(A)}}{\sqrt{|A|}}
 \le \frac{c}{a}\,
 \frac{\sqrt6\,\sqrt{1+4b^2/3}\,(2\sqrt2+\sqrt{8/3}\,b)}{1-\theta}.
 \tag{6}
\]

## Why the two solids must agree

If \(C\not\subseteq D\), Rellich uniqueness gives equality of the total fields on the unbounded common exterior \(G\). Let \(K=\mathbb R^3\setminus G\). A component of \(\operatorname{int} K\setminus\overline D\) meeting \(C\setminus\overline D\) gives a bounded nonempty open \(\Omega\) on whose boundary \(u_D=0\). The portion outside \(\overline D\) of its boundary lies on the exposed comparison wall, reached from \(G\). Truncation of \(u_D\) in its modulus gives \(u_D|_\Omega\in H_0^1(\Omega)\) even when the walls touch. Its real and imaginary parts are independent by unique continuation and the incident phases at infinity. A sign-changing real eigenfunction in their span gives, by Faber–Krahn on its positive and negative sets, \(ka\ge 2^{1/3}\pi\) for the equal-volume radius \(a\) of \(\Omega\). The Dirichlet commutator with \(d\cdot x\) gives \(u_D\perp\partial_du_D\) there. Bessel's inequality with the incident plane wave then gives \(\|u_D-p\|_{L^2(\Omega)}^2>|\Omega|/2\). [Chamber, sign domains and the half-mass proof](traveling-chamber-scattered-mass.md)

For \(b\le1/6\), \(4/\sqrt3<7/3\) gives \(\theta\le55/108\). The three bounds \(\sqrt6<49/20\), \(\sqrt{28/27}<51/50\), and \(2\sqrt2+\sqrt{8/3}/6<17/6+11/40=373/120\) imply that the coefficient of \(c/a\) in (6) is less than \(16\). Indeed \((49/20)(51/50)(373/120)(108/53)<16\). Since \(2^{1/3}>5/4\) and \(\pi>31/10\), \(ka>31/8\). Hence
\[
 \|u_D-p\|_{L^2(\Omega)}/\sqrt{|\Omega|}
 < 16(1/6)(8/31)=64/93<1/\sqrt2 .
\]
This contradicts the chamber estimate. We conclude \(C\subseteq D\). By monotonicity \(k\operatorname{cap}(\overline C)\le1/6\) too. Interchanging the two domains proves \(D\subseteq C\), including the case of nested touching walls.

## Scope at fixed frequency

The earlier [locating-ball estimate](small-capacity-single-wave-uniqueness.md) had the parameter \(c(1+kR)^2/R\le10^{-4}\), which implies \(4kc\le10^{-4}\). The present proof imposes only \(kc\le1/6\). For example, a tube of radius \(w\) around a smooth closed embedded space curve of length \(L\) has capacity at most \(L/(2\log(h/w))\) for \(w<h\) below its tubular reach, by the logarithmic cutoff in each normal disk. Thus \(w\le h e^{-3kL}\) suffices irrespective of the knot type or the diameter. When \(kc>1/6\), (6) remains a conditional estimate if \(\theta<1\), but the comparison just proved does not settle general single-wave uniqueness. The physical and potential-theoretic steps above are paper arguments. [Lean checks of the scalar estimates](../InverseScattering/RadiusFreeCapacityChecks.lean)
