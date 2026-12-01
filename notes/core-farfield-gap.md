# A positive measured gap for obstacles restricted to a fixed core

Let \(B_0\Subset B\) be bounded smooth cores in three dimensions, with \(B\) connected and its exterior connected. Fix a single traveling incident wave \(p=e^{ikd\cdot x}\) and suppose \(\lambda_1(B)<k^2<\lambda_2(B)\). Let \(A_*\) be the far field of a reference total field \(u_*\) that has a Helmholtz continuation from infinity throughout the exterior of \(B\) and across its entire wall. Suppose its physical two-quadrature [empty-core flux defect](confocal-core-index-test.md) is strictly negative definite on \(\partial B\). Then
\[
      \inf_{\overline C\subseteq\overline B_0}
        \|A_C-A_*\|_{L^2(S^2)}>0.                                      \tag{1}
\]
The infimum is over smooth bounded sound-soft domains with connected exterior. It permits arbitrarily fine wall geometry and resonant cavities. The conclusion supplies a gap in the measured complex pattern with an unspecified size.

## Selecting one bounded real field

Suppose \(A_j\to A_*\) in \(L^2(S^2)\) for a sequence of such shapes. Extend each physical total field by zero through its own obstacle inside a fixed enclosing ball \(B_R\). Let \(P_B\) send Dirichlet data on \(\partial B\) to the empty-core Helmholtz filling, a bounded map \(H^{1/2}\to H^1\) by the spectral gap. For every \(j\) choose a unit complex number \(a_j\) so that the real field \(v_j=\operatorname{Re}(a_j u_j)\) satisfies
\[
       (v_j-P_B(\gamma v_j),\varphi_1)_{L^2(B)}=0,                   \tag{2}
\]
where \(\varphi_1\) is the real ground state of \(B\). This cancels one real linear functional on two quadratures. Take a subsequence with \(a_j\to a\), \(|a|=1\).

Here one needs a uniform estimate on this selected **real** field. Write \(H_g(x)=\int_{S^2}e^{ik\theta\cdot x}g(\theta)d\theta\), and set
\[
   c_k=2\pi/(ik),\qquad
   g_j(\theta)=-\overline{a_j A_j(-\theta)}/(2c_k),\qquad
   h_j=\operatorname{Re}(a_jp)+H_{g_j}.
\]
The Herglotz expansion has leading term \(c_k(e^{ikr}g_j(\omega)-e^{-ikr}g_j(-\omega))/r\). This follows from the plane-wave expansion or integration at the two stationary points and applies for each individually smooth far-field density. Thus \(v_j-h_j\) is outgoing outside \(B_0\) (alternatively match the incoming coefficient of each spherical harmonic). Its far field is \((a_jA_j(\omega)+\overline{a_jA_j(-\omega)})/2\). Both this far field and the densities converge in \(L^2\). For any fixed compact ball, \(h_j\) converges in every \(C^m\) norm by Cauchy–Schwarz applied to the differentiated Herglotz integrals. No uniform angular-derivative estimates for the data are required. [Plane-wave expansion](https://dlmf.nist.gov/10.60.E7)

On the outer sphere write \(T\) for the outgoing spherical DtN map. The source term \(b_j=\partial_n h_j-T\gamma h_j\) is uniformly bounded in \(H^{-1/2}\), and \(\partial_n v_j=T\gamma v_j+b_j\). Green's identity for \(v_j\), whose trace on its obstacle vanishes, and \(\operatorname{Re}\langle Tt,t\rangle\le0\), imply
\[
       \|\nabla v_j\|^2_{B_R}\le k^2\|v_j\|^2_{B_R}+C\|v_j\|_{H^1(B_R)}.   \tag{3}
\]
The integral norms apply to the zero extensions. For the sphere, Theorem 3.4(ii)–(iii) of Gräßle and Sauter gives boundedness in the trace spaces and the nonpositive real part for dimension three at \(s=-ik\); the radial derivative points out of the ball. [Gräßle and Sauter, Theorem 3.4](https://arxiv.org/html/2503.18837v1#S3) · [Spherical multiplier calculation](flattening-screen-data.md)

If \(N_j=\|v_j\|_{H^1(B_R)}\to\infty\), normalize \(V_j=v_j/N_j\) and extract a weak \(H^1\), strong \(L^2\) limit \(V\). The outgoing extensions of \(V_j-h_j/N_j\) from the fixed outer sphere have traces converging weakly in \(H^{1/2}\) and far fields tending to zero. The fixed-sphere exterior Dirichlet solution and its far-field map are bounded linear maps. The extension of the limiting trace is therefore zero by Rellich. It agrees across the outer sphere with the interior limit by passage to the weak Green identity on a fixed free collar (the inhomogeneity \(b_j/N_j\) tends to zero). Unique continuation gives \(V=0\) throughout the exterior of \(B\) in \(B_R\) and on a full collar of \(\partial B\), since \(\overline B_0\Subset B\). Interior elliptic estimates upgrade strong local \(L^2\) convergence on this free collar to strong convergence of the Dirichlet and Neumann traces there.

It follows that \(V|_B\in H^1_0(B)\) and \(P_B(\gamma V_j)\to0\). Equation (2) passes to the limit and \(V\perp\varphi_1\) on \(B\). By weak lower semicontinuity and (3),
\[
         \lambda_2(B)\|V\|^2\le\|\nabla V\|^2\le k^2\|V\|^2 .
\]
Thus \(V=0\). Equation (3) for \(V_j\) and strong \(L^2\) convergence then contradict \(\|V_j\|_{H^1}=1\). The selected fields are uniformly bounded, including on sequences with thin walls or an unbounded response in the other quadrature.

## Passing the core test to the data limit

Apply the same compactness to the bounded selected fields. At the outer sphere their outgoing far fields now converge to the outgoing part of \(\operatorname{Re}(a u_*)-h_*\), with the limiting incident correction just computed. Exterior uniqueness from the far field and continuation give \(v=\operatorname{Re}(a u_*)\) throughout the exterior of \(B\) and on a collar across its wall. The Dirichlet and Neumann traces of \(v_j\) on \(\partial B\) converge strongly by interior elliptic estimates on nested collars.

For each \(j\), the [core energy identity](confocal-core-index-test.md) and (2) give
\[
     \langle\partial_n v_j-\Lambda_B\gamma v_j,\gamma v_j\rangle
      = q_B(v_j-P_B\gamma v_j,v_j-P_B\gamma v_j)\ge0 .
\]
Indeed Green's identity in the perforated core gives \(q_B(v_j,v_j)=\langle\partial_n v_j,\gamma v_j\rangle\) since its value on the inner boundary is zero. Green's identity in the empty core gives \(q_B(P_B\gamma v_j,P_B\gamma v_j)=\langle\Lambda_B\gamma v_j,\gamma v_j\rangle\). The difference \(v_j-P_B\gamma v_j\) has zero trace on the core, so its cross term with the free filling vanishes by the weak free equation. Subtraction gives the displayed identity. Its limit is the value of the reference defect on the nonzero quadrature \(\operatorname{Re}(a u_*)\), strictly negative. This contradiction proves (1).

For the [triaxial benchmark](affine-radial-benchmark-certificate.md), take \(B\) at \(r=9/25\) and \(B_0\) at \(r=357/1000\). The [confinement threshold](affine-radial-confocal-depth.md) is strictly smaller than both. The certificate therefore gives a positive measured separation from **all** smooth obstacles in this specific smaller core. Continuity of the direct far-field map at the reference gives at least half this separation for its sufficiently small smooth perturbations against the same core class. No bound is asserted for arbitrary competitors elsewhere; constructions that approach an outer wall with a shrinking aperture need not fit inside this core.

The [whole-sphere bound at five](triaxial-core-all-directions.md) also gives a uniform positive measured gap over all incident directions for these fixed cores. Otherwise extract a violating sequence of directions converging on the compact sphere. In the same proof, the incident plane waves converge on compact balls with all derivatives, and the reference traces and far field converge to those of the limiting direction. The strictly negative limiting matrix yields the same contradiction.
