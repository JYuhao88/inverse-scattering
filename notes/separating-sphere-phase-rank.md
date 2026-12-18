# A separating sphere detects real-phase continuation failure

Let \(E\) be a fixed bounded smooth connected sound-soft reference with connected exterior, and take \(T=B_R(p)\Subset E\). Use one traveling incident wave \(\exp(ikd\cdot x)\) and the outgoing coefficient convention \(\exp(ik|x|)A(\widehat x)/|x|\). On a compact positive band \(I\), assume \(k^2\) is outside the empty Dirichlet spectrum of \(T\). Let \(m(k)\) count its levels strictly below \(k^2\), with multiplicity.

Let \(L(k,d)\) be the real-linear space of coefficients \(\zeta\in\mathbb C\) for which \(\operatorname{Re}(\zeta u_E)\) extends as a real Helmholtz solution to \(\mathbb R^3\setminus\overline T\), agreeing with the actual phase in the far exterior. Set \(h(k,d)=2-\dim_{\mathbb R}L(k,d)\).

**Band criterion.** Suppose \(h(k,d)\ge h_0\) on \(I\times S^2\). Compare smooth solids \(C\) with connected exteriors and \(\overline C\subset T\), for which some open free region \(\Omega\subset T\setminus\overline C\) has a real \(n(k)\)-dimensional nonpositive subspace for the Dirichlet Helmholtz form. Suppose \(n(k)+h_0>m(k)\) throughout the band. Then there are \(\epsilon,\sigma>0\) such that the full complex \(L^2(S^2)\) far-field distance from the comparison to every smooth reference \(D\) squeezed between the inner and outer \(\epsilon\)-parallel neighborhoods of \(E\), with connected exterior, is at least \(\sigma\) at the same \(k,d\). The trials and free region may vary. The conclusion holds also on any closed parameter subset where the hypotheses hold.

Here are two reference classes with \(h_0=2\).

1. \(E\) has a non-real-analytic smooth wall germ.
2. \(E\) is a prolate spheroid and a relative-interior point of its focal segment lies outside \(\overline T\).

The prolate assertion holds also for incidence perpendicular to the symmetry axis. Neither assertion assumes comparison symmetry, and \(D\) itself may be real analytic. For the exact fixed reference \(E\), even \(h>0\) excludes identical data whenever \(\overline C\subset T\), by Rellich and continuation of the physical comparison total. The spectral budget above gives a uniform gap for squeezed references and for comparison families that may degenerate.

## The data-only flux witness

For a comparison phase \(v=\operatorname{Re}(\zeta u_C)\) with trace \(f\) on \(\partial T\), let \(Hf\) denote the unique free Helmholtz filling in \(T\). With \(\widetilde v\) the zero extension through \(C\), its physical flux defect relative to \(Hf\) equals the Dirichlet Helmholtz quadratic form of \(w=\widetilde v-Hf\) in \(H_0^1(T)\). The image of every negative phase subspace is injective and energy-orthogonal to the given free subspace, since both fields solve Helmholtz in \(\Omega\). Their sum is nonpositive. Spectral projection onto the modes below \(k^2\) is injective there by the nonresonance of \(T\). The measured physical defect thus has negative index at most \(m(k)-n(k)\). [Free-core index, signed fact 53d1b8c25cdfc1c6](off-center-pocket-core-index-gap.md#restriction-on-the-physical-flux-defect)

In a real spherical-harmonic basis about \(p\), write each phase's radial component as \(a_{\ell j}j_\ell(kr)+b_{\ell j}y_\ell(kr)\). These coefficients come directly from the incident plane wave and the measured complex pattern. In high degrees, with \(M_\ell=-y_\ell(kR)/j_\ell(kR)>0\), the defect term is exactly
\[
 k^{-1}\left(\frac{a_{\ell j}^2}{4M_\ell}
       -\left(\sqrt{M_\ell}b_{\ell j}-a_{\ell j}/(2\sqrt{M_\ell})\right)^2\right).
\]
The sum over \(j\) of its first term is bounded by \(p_\ell|\zeta|^2\) for a summable common sequence \(p_\ell\) on compact positive bands with bounded data norm, by the factorial growth of \(M_\ell\) and the plane-wave addition formula. Taking exact terms through \(J\) and adding the upper bound for the tail gives a decreasing upper envelope \(T_J\), each of which is continuous in \(k,d,A\in L^2(S^2)\). This envelope dominates the physical comparison defect. [Modal formula and finite upper envelope](off-center-pocket-core-index-gap.md#taking-an-l2-data-limit)

If \(\sum_{\ell,j} M_\ell b_{\ell j}^2<\infty\) for the reference, the phase extends outside \(T\). The bound
\[
 \frac{|y_\ell(kr)|^2}{M_\ell}
     \le \frac{\mathrm{const}}{\ell+1}(R/r)^{2\ell+2}
\]
holds locally uniformly at \(r>R\) in high degrees, so this summability gives local \(L^2\) convergence of the irregular series. The regular series converges by factorial decay of \(j_\ell\). Passing to the distributional equation and comparing far outside identifies a Helmholtz extension. This argument is the spherical expansion step of signed fact 53d1b8c25cdfc1c6 and depends only on the measured pattern norm. Thus for every nonzero coefficient in a complement to \(L(k,d)\) the weighted sum diverges. The shift \(a_{\ell j}/(2\sqrt{M_\ell})\) is square summable, so \(T_J\) tends to minus infinity on each such phase. By compactness and monotonicity there is a single finite \(J\) at which \(T_J\) is strictly negative on the unit sphere of that complement.

If the uniform gap failed, take shrinking squeeze tolerances and vanishing data differences and pass to \(k_*,d_*\) in the compact parameter set. Direct-field convergence under the two-sided squeeze yields \(A_C\to A_E(k_*,d_*)\) in \(L^2\). Fix a complement and a finite witness at that limit. Negativity on the complement persists along the sequence by continuity. The physical comparison defects would have negative index at least \(h_0\), which contradicts their free-core index bound. The direct convergence step for smooth \(E\) uses a fixed outer sphere, zero extension, outgoing uniqueness and the inner squeeze to establish the limiting zero trace on \(\partial E\). It does not use convergence of inward continuations on \(\partial T\). [Smooth-reference squeeze, signed fact d25916aaab82a66b](generic-pocket-splitting-all-bands.md#outer-walls-with-a-nonanalytic-point)

For class 1, an extended phase would vanish on \(\partial E\) by exterior equality and continuity. It is analytic near the specified wall point because \(T\Subset E\). Malgrange's smooth-submanifold theorem for analytic zero sets rules out a nonanalytic smooth hypersurface germ in the zero set of a nontrivial real analytic function. The phase therefore vanishes on the connected exterior of \(T\). A nonzero real phase of a traveling incident wave is nondecaying along a ray whose projection onto \(d\) is nonzero, whereas the outgoing correction decays. This proves \(L=\{0\}\). [Baouendi–Rothschild, p. 82](https://mathweb.ucsd.edu/~lrothsch/Reprints/Images%20of%20real%20hypersurfaces%20%201992.pdf#page=8)

## Every real phase has a prolate focal singularity

Center the spheroid at the origin, with focus half-length \(c>0\), axis \(e_3\) and wall \(\xi=b>1\) in prolate coordinates
\[
 \rho=c\sqrt{(\xi^2-1)(1-\eta^2)},\qquad z=c\xi\eta .
\]
A change of origin rephases the experiment by a fixed unit scalar and preserves the phase codimension. By rotational covariance and linearity, the azimuthal average \(U_0\) of the actual total is the physical outgoing total for
\[
 P(\xi,\eta)=J_0(kc|d_\perp|\sqrt{(\xi^2-1)(1-\eta^2)})e^{ikc d_3\xi\eta}.
\]
Use real orthonormal zonal angular eigenfunctions \(S_n\), with eigenvalues \(|\lambda_n-n(n+1)|\le (kc)^2\). The total radial coefficients satisfy
\[
 ((\xi^2-1)R_n')'+((kc)^2\xi^2-\lambda_n)R_n=0,\qquad R_n(b)=0 .
\]
The zonal angular and radial bounds of the axial prolate expansion transfer to this incidence as follows. Multiplication by \(\eta^2\) couples only Legendre degrees of distance at most two. Projection onto degrees \(\le j\le n/2\) bounds the corresponding norm of \(S_n\) by \(C(n+1)^{-2}\) times its norm projected through degree \(j+2\). Iteration from \(j=\lfloor n/4\rfloor\) gives decay \(\exp(-\delta n\log(n+2))\) for some \(\delta>0\). On a fixed complex \(\xi\)-disk about \(b\), the incident Bessel and exponential series grouped by angular degree bound \(m+2q\) give terms bounded by \(C^{m+2q}/[m!(2q)!]\) on \(-1\le\eta\le1\), using \((2q)!/(q!)^2\le4^q\). Thus truncation and Cauchy estimates give factorial-order polynomial approximation of both incident trace and normal-coordinate derivative. The outgoing weighted DtN is diagonal in the separated angular basis, by outgoing uniqueness, and has polynomially bounded multipliers by its fixed-wall Sobolev estimate. It follows that the actual total wall derivatives \(g_n=R_n'(b)\) decay as \(O(\exp(-\delta' n\log(n+2)))\) for some \(\delta'>0\). A radial propagation bound \(\exp(O(n))\) on compact intervals of \(\xi>1\) then continues the sum to the zonal field off the focal segment. [Prolate Helmholtz separation](https://dlmf.nist.gov/30.13) · [Exterior DtN bound, Baskin–Spence–Wunsch, Thm. 1.4](https://arxiv.org/abs/1504.01037) · [Expanded angular and DtN bounds](spheroidal-focal-obstruction.md)

For high \(n\), the regular radial branch \(F_n(1)=1\) satisfies \(1\le F_n\le\exp(O(n))\) on \([1,b]\). In \(q=\operatorname{arcosh}\xi\), integration twice gives the positive Volterra kernel with factor \(\sinh s/\sinh q\le1\) for \(s\le q\). Reduction of order expresses the radial total as
\[
 R_n(\xi)=-(b^2-1)F_n(b)g_n F_n(\xi)
             \int_\xi^b\frac{ds}{(s^2-1)F_n(s)^2}.
\]
Dividing by \(\log(\xi-1)\) gives the limit \((b^2-1)F_n(b)g_n/2\), with the quotients uniformly bounded by \(|g_n|\exp(O(n))\) near the focus. The finitely many low modes have at most logarithmic growth by the repeated zero indicial root. The angular equations on each compact subinterval of \((-1,1)\) propagate with \(\exp(O(n))\) bounds on a small fixed complex neighborhood. Thus the logarithmic coefficient of each real phase is analytic on \((-1,1)\). The real series converges also in \(L^2(-1,1)\) by the factorial bounds and angular normalization. If a phase logarithmic coefficient vanished on an open focal subinterval, it would vanish identically, and angular orthogonality and the radial formula would give \(\operatorname{Re}(\zeta R_n)=0\) for every high \(n\). [Focal reduction of order](spheroidal-focal-obstruction.md#prolate-focal-segment)

Suppose first that \(d_3\ne0\), or that \(d_3=0\) and \(\operatorname{Re}\zeta\ne0\). Along the axis the real incident phase is nondecaying. But if the total phase had only finitely many angular modes, it would tend to zero there. Each fixed scattered modal coefficient tends to zero by the outgoing decay, and each fixed incident modal coefficient tends to zero either by dominated convergence when \(|d_\perp|>0\), using \(J_0(x)\to0\) at positive real infinity and \(|J_0|\le1\), or by the Riemann–Lebesgue lemma in \(\eta\) when \(|d_\perp|=0\). The finitely many angular factors are bounded through the axis endpoints. [Large-argument Bessel behavior](https://dlmf.nist.gov/10.17)

For \(d_3=0\) and nonzero purely imaginary \(\zeta\), the incident average is real. Vanishing of all high imaginary total modes would make each high outgoing scattered radial coefficient real. The radial radiation condition gives \(R_n^s=O(\xi^{-1})\), \((\partial_\xi-ikc)R_n^s=O(\xi^{-2})\), by projection of the physical far expansion. A real such coefficient is \(O(\xi^{-2})\). In physical polar variables, \(r=c\xi+O(\xi^{-1})\), \(\partial_r\xi=1/c+O(r^{-2})\), and \(\partial_r\eta=O(r^{-3})\) at fixed observation direction. Hence its reconstructed separated mode is outgoing with zero far field and vanishes by Rellich. The corresponding regular incident radial coefficient then vanishes at \(b\), since their sum has zero trace there. It is regular through \(1\) by the incident power series. The equation tested against itself between \(1\) and \(b\) integrates to a sum of its nonnegative derivative energy and strictly positive potential energy in high degrees. The flux at \(1\) is zero by the factor \(\xi^2-1\). Thus all high incident coefficients would be identically zero. The resulting finite angular incident sum would decay by the preceding argument, contradicting its value one on the axis. This establishes nontrivial logarithmic behavior for every nonzero real phase on every open focal interval.

Finally a putative extension of the unaveraged phase outside \(T\) can be averaged over the full circles outside \(T\), characterized exactly by
\[
 (\rho-|p_\perp|)^2+(z-p_3)^2>R^2 .
\]
An uncovered relative-interior axial focus point \((0,z_0)\) satisfies a strict inequality. From sufficiently small fixed positive \(\rho\) near that point, a vertical path starting at \(z_0\) and moving away from \(p_3\) preserves this strict inequality and reaches the far exterior. It avoids the focal segment at positive radius. An open neighborhood of the path therefore connects the two azimuthal fields by unique continuation, giving equality near the chosen focal point off-axis. The average of the putative extension is regular and locally bounded there, since a small ball about the axial point is rotation invariant and stays outside \(T\). It forces the logarithmic coefficient to vanish on an open focal interval, a contradiction. This proves \(h=2\) in class 2 without an assumed continuation for the full oblique field.

## A strictly internal non-round example

Take the prolate reference of semiaxes \((3,3,5)\), whose focal half-length is \(4\), and the concentric separating ball \(T=B_{9/8}(0)\). It is strictly internal and leaves open focal intervals uncovered. Use the fixed free ellipsoid of semiaxes \(11/10,11/10,100/121\) inside \(T\). For \(\kappa\) the first positive \(j_1\) root, take \(I=[49\kappa/50,101\kappa/100]\). Throughout this band the empty ball \(T\) has four levels below \(k^2\) and none at \(k^2\), and the free ellipsoid has three strictly negative trials. These estimates and the smooth example of material penetrating the original unit ball while missing that free ellipsoid are verified in signed fact 2ab7b2632238f930. Thus the criterion gives an all-incidence positive far-field gap for every sufficiently squeezed outer reference and every smooth comparison inside \(T\) missing this free ellipsoid, including comparisons without a free unit-radius ball. [Oblate free core and three trials](oblate-free-core-dipole-gap.md) · [Lean band arithmetic](../InverseScattering/OblateDipoleBounds.lean)

## No free-region hypothesis below the probe's first dipole

Fix a ball \(B_{R_0}(p)\Subset E\) and \(K R_0<\kappa\), with \(\kappa\) the first unit-ball dipole wavenumber. Suppose \(E\) has a nonanalytic wall germ, or \(E\) is prolate and the relative interior of its focal segment has a point outside \(\overline B_{R_0}(p)\). There is a uniform positive full far-field gap on \(0<k\le K\) for squeezed references, against **every** smooth comparison with connected exterior contained in \(\overline B_{R_0}(p)\).

Indeed, near any putative positive limiting frequency \(k_*\le K\), take a slightly enlarged fixed radius \(R>R_0\) still strictly internal, with an uncovered focal interval in the prolate case, and with \(k_*R<\kappa\). Choose \(R\) to avoid the discrete empty-ball resonance radii for \(k_*\). On a sufficiently small compact positive band about \(k_*\), this probe is nonresonant and \(m\le1\), so the criterion applies with \(h_0=2\) and \(n=0\). A sequence whose limiting frequency is zero is impossible by the uniform fixed-box static expansion. The comparison capacity is at most \(R_0\), while every sufficiently squeezed reference contains a ball of radius strictly larger than \(R_0\) about \(p\). [Uniform static expansion](near-ball-missing-cap-gap.md#static-limit-and-scope)

The continuation rank is a sufficient input for the flux test. For example, if the reference is a ball and its center lies inside the probe ball, both real phases do extend to the exterior of the probe, so the rank argument by itself gives no negative direction. This follows from the punctured Mie continuation and does not affect separate exact ball uniqueness tests. [Punctured sphere continuation](ball-nodal-rigidity.md#two-holomorphic-fields-from-one-measurement)

## A paired physical Neumann distance

The gap also separates the actual two-wall traces from every paired shell eigentrace, in a norm with no wall-area dependence. For sufficiently small squeeze tolerance the two walls are strictly nested. Write \(g_D,g_C\) for the physical total Neumann traces with normals out of the solids. For a shell Dirichlet eigenfunction at \(k^2\), denote its paired traces by \(t_D,t_C\) in the same normal convention. Its Fourier wall pairing against \(\exp(-ik\omega\cdot y)\) is zero by Green's identity, with the inner-wall term subtracted. The same signed pairing of \(g_D,g_C\), divided by \(-4\pi\), is the physical difference \(A_D-A_C\) by the exterior outgoing layer representation. Subtraction and the unit modulus of the plane-wave factor yield
\[
 \|g_D-t_D\|_{L^1(\partial D)}+\|g_C-t_C\|_{L^1(\partial C)}
 \ \ge\ 2\sqrt{\pi}\,\|A_D-A_C\|_{L^2(S^2)}
 \ \ge\ 2\sqrt{\pi}\,\sigma.
\]
The norms on the walls use physical surface measure and the observation sphere has area \(4\pi\). The estimate applies to the entire shell trace subspace, regardless of its multiplicity.

Native Danus checked the band criterion, both sources of two nonextendible phases, and the strictly internal prolate example. The two consequences after the example are direct deductions from that criterion. [Signed fact](../experiments/danus/signed-runs/separating-sphere-phase-rank/fc7f72fddae9c9ae.md) · [Verification receipt](../experiments/danus/signed-runs/separating-sphere-phase-rank/receipt.json)
