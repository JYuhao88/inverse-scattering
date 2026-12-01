# Comparison symmetries raise the required multiplicity of an off-center pocket

Fix a reference ball \(B_b(c)\) and a spherical pocket \(P=B_s(p)\) with \(c\notin\overline P\). Let \(g_1,\ldots,g_q\) be fixed Euclidean isometries preserving \(P\), written \(g_i x=Q_i x+a_i\). Assume that the centers \(c_i=g_i c\) are pairwise distinct. Let \(I\subset(0,\infty)\) be a compact frequency band. Write \(m_P(k)\) for the real multiplicity of \(k^2\) as a Dirichlet eigenvalue of \(P\), with value zero off the spectrum.

If \(m_P(k)<2q\) throughout \(I\), there exist \(\epsilon,\sigma>0\) for which
\[
  \|A_D(\cdot;k,d)-A_C(\cdot;k,d)\|_{L^2(S^2)}\ge \sigma
    \qquad(k\in I,\ d\in S^2)
\]
whenever
\[
 B_{b-\epsilon}(c)\subset D\subset B_{b+\epsilon}(c),\qquad
 \overline C\subset\{x:\operatorname{dist}(x,\partial P)<\epsilon\},
 \qquad g_i C=C\quad(1\le i\le q).
\]
Here \(D,C\) are bounded smooth connected sound-soft obstacles with connected physical exteriors, with the same one traveling incident plane wave \(e^{ikd\cdot x}\). The far-field patterns are full complex coefficients of \(e^{ik|x|}/|x|\). Only \(C\) is required to have the stated symmetries. The constants depend on the fixed geometry and \(I\); no lower wall thickness or uniform wall-chart bound is assumed.

## Rotated comparisons from one datum

Assume for contradiction a sequence with \(\epsilon_j\downarrow0\) and measured discrepancies tending to zero, at \(k_j\to k_*\in I\) and \(d_j\to d_*\). Write \(d_{ij}=Q_i d_j\). Covariance with unit incident amplitude gives
\[
 A_{g_iE}(\omega;k_j,d_{ij})
      =e^{ik_j(d_{ij}-\omega)\cdot a_i} A_E(Q_i^{-1}\omega;k_j,d_j)
\]
for either obstacle \(E\). This follows by replacing \(x\) by \(g_i^{-1}x\) and multiplying the total by \(e^{ik_j d_{ij}\cdot a_i}\), which restores the designated plane wave. The right side is an \(L^2\) isometry in \(\omega\). Because \(g_iC_j=C_j\), the far field of the same obstacle at \(d_{ij}\) converges in \(L^2\) to the ball data of \(B_b(c_i)\) at \((k_*,Q_i d_*)\): the transformed reference \(g_iD_j\) has the corresponding two-sided squeeze about \(c_i\). This is a comparison of implied data from the original experiment by covariance. It does not require that the extra incident waves were measured. [Direct convergence under a two-sided squeeze](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze)

Denote the limiting ball totals by \(U_i\). Every nonzero real phase \(\operatorname{Re}(\xi_i U_i)\), \(\xi_i\ne0\), has a nonremovable singularity at \(c_i\). Indeed an analytic extension there would give an entire real Helmholtz solution vanishing on \(\partial B_b(c_i)\). Its restriction to the ball is zero or a Dirichlet eigenfunction. Such an eigenfunction is a finite sum of regular spherical Bessel modes because only finitely many angular orders can occur at fixed \(k_*\). The regular extension decays at infinity, whereas the real incident phase is nondecaying along a ray with \(Q_i d_*\cdot\omega\ne0\). Thus no such extension exists. Away from \(c_i\), \(U_i\) is analytic by the punctured Mie continuation. [Off-center pocket singularity](near-ball-off-center-pocket-resonance.md#the-two-phases-cannot-reach-the-center-from-the-common-exterior)

The \(2q\) real quadratures of the \(U_i\) are linearly independent on every exterior annulus enclosing all the centers. If \(\operatorname{Re}\sum_i\xi_i U_i\) vanished there, the identity would continue in \(\mathbb R^3\setminus\{c_1,\ldots,c_q\}\). Near \(c_i\) only the \(i\)-th phase can be singular, so it would have to extend regularly there and hence \(\xi_i=0\). This argument also handles repeated rotated directions. If \(d_{ij}=d_{\ell j}\) along an infinite subsequence for distinct \(i,\ell\), the two unit-normalized physical comparison fields on that subsequence are identical by direct uniqueness. The limiting ball fields must then agree on an exterior annulus by the far-field limits and outgoing uniqueness, contradicting the independence just proved. For fixed \(q\), repeated directions can therefore occur only at finitely many indices of a violating sequence. Even if limiting directions coincide, distinct centers still give the independence.

## A \(2q\)-dimensional limiting pocket eigenspace

Write \(u_{ij}\) for the physical total of \(C_j\) at \(k_j,d_{ij}\), extended by zero through \(C_j\). Choose a fixed ball \(B_L(p)\) containing \(\overline P\) and all the closed shifted reference balls with a free outer annulus. The real phase map
\[
       \xi\in\mathbb C^q\longmapsto
             \operatorname{Re}\sum_i\xi_i u_{ij}\in L^2(B_L(p);\mathbb R)
\]
has a uniform positive lower bound in norm on the coefficient unit sphere along the sequence. Otherwise take unit \(\xi_j\) tending to a unit \(\xi\) for a subsequence with phase norm tending to zero. On the fixed free annulus each angular coefficient of a comparison scattered field is determined by the corresponding far-field coefficient times the known outgoing radial Hankel function. For harmonics about \(p\), recenter the data by the unit phase \(e^{ik_j\omega\cdot p}\) on the outgoing coefficient and include the known incident factor \(e^{ik_j d_{ij}\cdot p}\). Thus each real angular coefficient of the combination tends to that of \(\operatorname{Re}\sum_i\xi_i U_i\), which would have to be zero on the free annulus. This contradicts independence. [Normalized phases and outgoing coefficients](near-ball-missing-cap-gap.md#real-phases-of-the-physical-fields)

Consequently choose \(2q\) real \(L^2(B_L(p))\)-orthonormal phase combinations for each sufficiently large \(j\); all corresponding coefficient vectors \(\xi_j\) are bounded. The whole complex combined field \(\sum_i\xi_{ij}u_{ij}\) is the physical total for the sum of the incident waves, since the obstacle is the same and the boundary condition is linear. Its combined far field \(A_j^{\rm comb}\) is bounded in full \(L^2\). For its real part, subtract the real part of the combined incident wave and the Herglotz field with angular density
\[
             -\frac{\overline{A_j^{\rm comb}(-\theta)}}{2c_{k_j}},
       \qquad c_k=\frac{2\pi}{ik}.
\]
This cancels the incoming conjugate scattered coefficient, so the corrected real phase is outgoing outside the containing ball. The correction has bounded derivatives on that ball. The nonpositive real part of the exact spherical outgoing Dirichlet-to-Neumann form and Green's identity give
\[
                 \|\nabla v_j\|^2
                      \le k_j^2\|v_j\|^2+C\|v_j\|_{H^1}
\]
there for each normalized phase combination, using the zero Dirichlet trace on the obstacle. Thus the phase combinations are bounded in \(H^1\), independently of possible blowup of the unnormalized fields. [Real-phase energy estimate](near-ball-missing-cap-gap.md#real-phases-of-the-physical-fields)

Extract simultaneous weak \(H^1\), strong \(L^2\) limits of the \(2q\) vectors and convergence of their coefficient vectors. They remain orthonormal in the containing ball. Each limit solves Helmholtz in the open \(P\) and outside \(\overline P\), since compact tests in either open set eventually miss the closed comparison solids. Its far-annulus field is the corresponding real combination of limiting ball totals. Continuation identifies it with that combination throughout the outer region minus the finitely many \(c_i\). Indeed the exterior of a spherical pocket within the containing ball is connected, and removing those points does not disconnect it. All \(c_i\) lie there, away from \(\overline P\); each limit is a regular Helmholtz field at those points. Nonremovability at each distinct center forces all its phase coefficients to vanish. Thus all \(2q\) limits are zero in the exterior.

The limits are globally \(H^1\) on the containing ball. Their interior traces on \(\partial P\) agree with their zero exterior traces. Therefore their restrictions belong to \(H^1_0(P)\) and solve the Dirichlet eigenvalue equation at \(k_*^2\). They remain orthonormal in \(L^2(P)\), since \(\partial P\) has zero volume and they vanish outside it. This forces \(m_P(k_*)\ge2q\), the required contradiction.

## Half-turn and full rotation examples

A half-turn about a line through \(p\) which does not contain \(c\) gives \(q=2\) with the identity. It excludes the first spherical dipole level, of multiplicity three, and all lower positive frequencies in a compact band. When the direction lies on the rotation axis, the repeated-direction test alone suffices on any compact positive band. When \(Q_i d=-d\), both traveling waves still contribute the required four independent limiting quadratures because their centers differ.

If the comparisons are invariant under all rotations about such a line, choose arbitrarily many distinct images of \(c\). The number of Dirichlet levels of \(P\) in each compact positive band is finite, so some finite \(q\) exceeds half the maximum of their multiplicities. This excludes all frequencies of that band uniformly over such symmetric comparisons. This is a statement for each fixed compact band, allowing its tolerance to depend on the band.

For a crossing geometry take \(s=b/2\), \(|p-c|=3b/4\), and an axis through \(p\) transverse to \(p-c\). The spheres \(\partial P,\partial B_b(c)\) cross, and the two centers selected by the half-turn are distinct and outside the pocket. Symmetric connected smooth comparison solids near \(\partial P\) with connected exteriors can be made as thin spherical collars with two polar openings invariant under rotations about that line. The openings connect the inside to the outside. Rounding the rims within the permitted neighborhood preserves the connectivity and the symmetry. No data equality is assumed in this example.

The native Danus cold review checked the unit-amplitude covariance, distinct-center phase independence, repeated incidences, the normalized pocket limits, and the half-turn and full-rotation consequences. [Signed fact](../experiments/danus/signed-runs/off-center-pocket-orbit-gap/286a81e2cb6123fb.md) · [Verification receipt](../experiments/danus/signed-runs/off-center-pocket-orbit-gap/receipt.json)
