# A current integral for uniqueness and a linearization test for nested candidates

Fix a positive wavenumber \(k\), a unit vector \(d\), and a bounded smooth sound-soft reference \(D\) with connected exterior \(X\). Write \(U=e^{ikd\cdot x}+s\) for its physical total field and \(J=\operatorname{Im}(\overline U\nabla U)\). Both tests below use the same prescribed incident wave.

## A computable upper bound on the volume of a zero-boundary chamber

Choose \(0<\tau<1\) and any real \(\psi\in C_c^\infty(X)\). Put \(\phi=d\cdot x+\psi\) and define
\[
 B_{\tau,\psi}(D)=\frac1{1-\tau}
    \int_X \left(1-\tau-\frac{J\cdot\nabla\phi}{k}\right)_+\,dx .
\]
This integral is finite. Outside the support of \(\psi\), the outgoing expansion of \(s\) and its gradient gives \(J=kd+O(|x|^{-1})\) uniformly in direction. Thus the positive part vanishes beyond a finite radius. Smoothness up to the reference wall bounds the integrand in the remaining bounded region.

Let \(\Omega\subset X\) be any bounded nonempty open chamber with \(U|_\Omega\in H^1_0(\Omega)\). The weak Helmholtz equation tested with \(\phi U\) gives \(\int_\Omega J\cdot\nabla\phi=0\) by taking the imaginary part. The multiplier is real and bounded with bounded gradient on this chamber. Consequently
\[
 |\Omega| \le B_{\tau,\psi}(D).
\]
The same argument bounds the sum of the volumes of any disjoint collection of such chambers by this one integral. In each connected chamber the real and imaginary parts of \(U\) are independent, by unique continuation and the traveling incident phase at infinity. The two-sign Dirichlet argument gives \(|\Omega|\ge 2v_k\), where \(v_k=4\pi^4/(3k^3)\). A competing obstacle protruding outside \(\overline D\) with identical far field would supply such a chamber by the common-exterior reduction. Hence one certified choice with \(B_{\tau,\psi}(D)<2v_k\) forces every matching competitor to be contained in \(\overline D\). If the reference wall has no real-analytic open patch, a proper smaller match is excluded as well: its total field continues across an exposed patch of the reference wall and vanishes there, forcing an analytic subpatch. [Chamber construction and volume lower bound](traveling-chamber-scattered-mass.md) · [Exposure of a patch](generic-shape-extensions.md#exposure-to-the-common-exterior) · [Earlier directional sign test](backflow-support.md)

The choice of \(\psi\) can improve the bound using only the reference field. Set \(H=J\cdot d/k\). Suppose a patch of the level \(H=1-\tau\) in \(X\) is regular and \(J\cdot\nabla H\ne0\) at a point there. Choose a real bump \(\eta\) near this point. Differentiation at zero gives
\[
 \left.\frac{d}{dt} B_{\tau,t\eta}(D)\right|_{t=0}
 =-\frac{1}{k(1-\tau)}\int_{\{H<1-\tau\}} J\cdot\nabla\eta .
\]
On this patch the level has zero volume, which justifies differentiation by domination. Since \(\operatorname{div}J=0\), integration by parts gives the level-surface integral of \(\eta\,J\cdot\nabla H/|\nabla H|\) with the same prefactor. A bump of suitable sign strictly decreases the bound. A finite-dimensional search over test functions is convex. A certificate needs an upper enclosure for one trial function, including a radius beyond which the integrand vanishes.

The [two-torus Helmholtz example](../experiments/danus/single-wave-uniqueness/benchmark-results/ac5ccbd19e5718e5.md) tests the role of the incident wave. Its bounded entire weight-one field vanishes on the whole axis, so \(J=0\) there. Interior estimates for bounded Helmholtz solutions bound the first two derivatives uniformly, hence \(J\) is uniformly Lipschitz. Outside any compact set a fixed-width tube around the axis has \(|J|/k<(1-\tau)/2\), giving an infinite integral for every compactly supported correction. This example obeys chamber current conservation but fails the traveling-wave condition which makes the integral finite. Whether this test excludes a new specified exceptional wall requires a field enclosure below the stated threshold.

**A physical check at small scale.** For any fixed smooth reference \(D_0\) in the class above, put \(D=aD_0\) and keep \(k,\tau\) fixed. Then \(B_{\tau,0}(aD_0)=O_{D_0,k,\tau}(a^{3/2})\) as \(a\downarrow0\), uniformly in \(d\). To check this, scale to \(y=x/a\) at wavenumber \(ka\). The low-frequency single-layer bound for the fixed wall gives a uniformly bounded local \(H^1_y\) norm of the total field. On \(r=|x|\le Ra\), with \(R\) fixed large enough to enclose the scaled wall in its \(y\)-ball, Cauchy–Schwarz bounds the integral of \(|J|/k\) by \(O_k(a^2)\). On \(r\ge Ra\), the kernel and its first spatial derivative give
\[
 |s|\le C a/r,\qquad |\nabla s|\le C(ka/r+a/r^2).
\]
These follow by pairing the fixed-wall \(H^{-1/2}\) density with the scaled kernel and its derivative, whose source-variable \(H^{1/2}\) norms have the same respective decay bounds (the scaled wavenumber stays bounded). Thus \(|1-J\cdot d/k|\le C_k(a/r+a/r^2)\). For \(r>L\sqrt a\) the integrand vanishes with \(L\) fixed sufficiently large and \(a\) sufficiently small. Integrating the last bound from \(Ra\) to \(L\sqrt a\) gives \(O_k(a^{3/2})\). This verifies that the new integral passes its threshold on actual obstacles in an already accessible regime. The two tests have different integrands, and a strict extension of the previously covered shapes requires a separate example. [Fixed-wall low-frequency estimates](traveling-chamber-scattered-mass.md#a-realized-small-scale-regime)

## Why an unrestricted same-Sobolev-space Newton inverse fails

Let \(\Gamma_i,\Gamma_o\) be smooth strictly separated nested walls. For real normal displacements \(h,\ell\), use the residual \(F(h,\ell)\) equal to the physical total field of the displaced inner obstacle evaluated on the displaced outer wall and pulled back to \(\Gamma_o\). Its vanishing is equivalent to matching at that wave by exterior Dirichlet uniqueness. Set \(g=\partial_{\nu_o}U_i|_{\Gamma_o}\) at the initial pair, which need not match. The linearized residual on smooth velocities is
\[
 L(h,\ell)=K h +g\ell .
\]
Here \(K h\) is the trace on \(\Gamma_o\) of the outgoing field with inner Dirichlet value \(-h\,\partial_{\nu_i}U_i\). This follows by the domain derivative at fixed incidence and the evaluation chain rule. Positive wall separation and interior elliptic estimates give \(K:H^s(\Gamma_i;\mathbb R)\to H^{s+m}(\Gamma_o;\mathbb C)\) bounded for each fixed integer \(s\ge4\) and \(m\ge0\): exterior Dirichlet continuity first bounds the field in a collar of \(\Gamma_o\), and interior estimates on a smaller collar give every higher trace norm. Constants may depend on the gap and the base pair. [Kirsch's domain derivative, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf) · [Project shape-derivative convention](shape-matching.md)

Apply \(P_g z=\operatorname{Im}(\bar g z)\). Since \(\ell\) is real, \(P_gL=P_gK\) is smoothing. On any patch where \(|g|>c>0\), choose a real, compactly supported \(w\in H^s\) outside \(H^{s+1}\) and set \(z=igw\). Then \(P_g z=|g|^2w\notin H^{s+1}\). This proves that the extended derivative misses \(z\) in \(H^s(\Gamma_o;\mathbb C)\). If \(g\) is identically zero, the whole derivative is smoothing and the same non-surjectivity follows directly. Thus an unrestricted bounded right inverse onto the full complex \(H^s\) residual space is impossible.

There is also a test for a proposed correction of a specific residual. Give \(H^s\) its spectral norm on \(\Gamma_o\); let \(\Pi_{>\Lambda}\) project onto eigenvalues above \(\Lambda\) of the nonnegative surface Laplacian. Assume an admissible chart ball of radius \(\rho\) preserves wall separation and admits a remainder enclosure
\(\|P_g(F(h,\ell)-F(0,0)-L(h,\ell))\|_{H^s}\le M\rho^2\).
If the ball contains a zero, then for every \(m\ge0\) and \(\Lambda\ge0\),
\[
 \|\Pi_{>\Lambda}P_g F(0,0)\|_{H^s}
 \le C_{s,m}(1+\Lambda)^{-m/2}\rho+M\rho^2,\qquad
 C_{s,m}=\|P_gK\|_{H^s\to H^{s+m}} .
\]
Indeed substitute the root and apply the spectral projection to the linearization. A strict violation with validated bounds rules out that ball. Passing this necessary test leaves existence open. A positive Newton certificate would need a range estimate for the actual residual and all nonlinear correction errors in a specified function space, along with control of the two distinct walls. Numerical rank on finitely many modes does not supply that estimate.
