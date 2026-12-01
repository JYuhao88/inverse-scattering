# Separate Neumann trace gaps for the two fitted nonspherical walls

Use the actual ten-parameter [fitted radial graphs and frequency box](refined-farfield-certificate.md) with one axial traveling wave. All ten decimal coefficients in the frozen fit are treated as rationals, and each is allowed an independent change up to \(10^{-5}\). The wave number can vary through \([1-10^{-5},1+10^{-5}]\). The two obstacles both keep the same axial and equatorial symmetries. The search was initialized from Guo’s shape and previously targeted eigenvalues near one. The [complex-wall argument](refined-goursat-certificate.md) already separates traveling-wave far fields at all positive frequencies for this family. A certificate below uses no numerical eigenvalues, multiplicity guesses or shell frames.

The interval calculation certifies the following physical surface \(L^2\) distances **uniformly throughout the parameter box**.

| Trace whose distance is tested | Strict lower bound |
|---|---:|
| Outer cosine incidence versus all even shell Neumann traces | 0.1516 |
| Outer sine incidence versus all odd shell Neumann traces | 0.1540 |
| Traveling-wave trace versus the full complex shell trace space | 0.2240 |

Every real unit combination of all four physical quadratures also misses the full real shell trace space by more than 0.004022, by an independent [flux test and interval calculation](standing-quadrature-flux-gap.md#four-real-columns-in-the-fitted-nonspherical-box).

The full-trace line uses the directly certified forward modulus \(>50.4767\) in the mirror-symmetric square estimate; the sum of the two separately lowered parity bounds need not attain that line. The common upper bound on the Green operator norm is \(12637.455\). Each parity bound allows arbitrary dimension in its target space. The location or existence of an exact simultaneous double resonance in this particular coefficient box has not been certified.

On the larger [frequency interval](refined-frequency-band.md), both complex standing traces are also individually separated for every \(0<k\le1.08\).

## Resolving each parity from the original experiment

Let \(r=(I-P_T)g_o\) be the orthogonal residual of the outer physical complex Neumann trace against the full shell trace space at the tested \(k^2\). Write \(r_+\) and \(r_-\) for its two orthogonal mirror projections. Since \(P_T\) commutes with the mirror, their norms are the respective distances to the whole parity-specific trace spaces. By reflection of the same axial plane wave these are also the distances for cosine and sine incidence, with the harmless unit phase in the odd sector. Let \(S\) be the single layer of the inner Dirichlet outgoing Green function traced on the outer wall and put \(B(v,w)=\int_{\Gamma_o} v\, S w\). The mirror preserves the kernel and surface area, so \(B(r_+,r_-)=B(r_-,r_+)=0\).

Denote the physical far-field differences (inner minus outer) in the forward and back directions by \(F\) and \(B_0\), respectively. The [bilinear identity](forward-schur-log-gap.md#a-squared-distance-at-the-prescribed-wave) gives
\[
 4\pi B_0=B(r_+,r_+)+B(r_-,r_-),\qquad
 4\pi F=B(r_+,r_+)-B(r_-,r_-).
\]
Thus a single axial far-field row gives two independent lower estimates,
\[
 \|r_+\|_2^2\ge\frac{2\pi |B_0+F|}{\|S\|},\qquad
 \|r_-\|_2^2\ge\frac{2\pi |B_0-F|}{\|S\|}.                         \tag{1}
\]
The sum of these lower bounds also controls \(\|r\|_2^2\). Measurements of additional incident directions are unnecessary.

## Bounding the entire outgoing Green operator on a nonspherical wall

The trial checker bounds each radial graph by \(m_j\le r_j\le M_j\), its angular slope by \(T_j\) and the physical surface Jacobian relative to the unit sphere by \(J_j\). Let \(d_*>0\) be the certified separation of the walls, \(P=m_i m_o\), and \(k_+\) the upper tested frequency. For a fixed outer point and inner direction \(\eta\), the squared distance \(\ell^2\) is at least \(\max(d_*^2,P|\eta-\omega|^2)\), where \(\omega\) is the direction of the outer point. Here \(d_*^2<4P\). Angular integration gives uniform bounds
\[
 I_2=\frac{\pi}{P}[1+\log(4P/d_*^2)],\qquad
 I_4=\frac{\pi}{P}[2/d_*^2-1/(4P)]
\]
on \(\int\ell^{-2}d\eta\) and \(\int\ell^{-4}d\eta\), by splitting at \(|\eta-\omega|^2=d_*^2/P\).

On the inner wall let \(w(y)=y\cdot\nu_i(y)>0\), \(W=M_i+T_i^2/m_i\). Then \(dS_i/w\le W d\eta\). For outer points \(x,z\), split \(G_i^+(x,z)=\Phi_z(x)+H(x,z)\). The outgoing correction due to point source \(z\) has boundary value \(-\Phi_z\) on the inner wall. Bilinear Green reciprocity for the point receiver at \(x\) and the weighted [point-source multiplier estimate](reciprocal-point-error.md#weighted-reciprocity-and-a-scalar-point-source-bound) give
\[
 |H(x,z)|\le 2\|\Phi_z/\sqrt w\|_2\,
       \|[(y\cdot\nabla+1-ik|y|)\Phi_x]/\sqrt w\|_2
 \le 2\,\frac{\sqrt{W I_2}}{4\pi}
        \frac{\sqrt{W(M_o^2 I_4+4k_+^2M_i^2 I_2)}}{4\pi}=:H_* .
\]
The second inequality uses \(|1-y\cdot(y-x)/\ell^2|\le |x|/\ell\) and \(\big||y|-y\cdot(y-x)/\ell\big|\le2|y|\). This estimates the smooth correction even on the outer diagonal. The free surface kernel has \(L^2\) operator norm at most \(J_o/m_o\) by the row and column Schur bounds, since \(|x(\omega)-x(\eta)|\ge m_o|\omega-\eta|\) and \(\int_{S^2}|\omega-\eta|^{-1}d\eta=4\pi\). The smooth part has norm at most \(4\pi J_o H_*\), so \(\|S\|\le J_o/m_o+4\pi J_oH_*\).

For the certified multipole trials the forward and back coefficients of \(P_\ell\) are \(1\) and \((-1)^\ell\). The half-sum and half-difference therefore use the even and odd coefficient sums separately. The physical error disk for either half-combination has radius at most the sum of the two certified wall error radii by the triangle inequality. Divide the trial lower moduli by the upper \(k\) to convert from the stored \(kA\) normalization before subtracting the two physical radii. Apply (1) and use orthogonality to combine the bounds. [Executable interval certificate](../experiments/certify_refined_farfield.py)
