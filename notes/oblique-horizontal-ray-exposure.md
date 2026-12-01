# Arbitrary oblique incidence on horizontally exposed circles

Use the hypotheses and mode conventions of the [circular-wall note](oblique-circular-wall-contacts.md). In particular the smooth inner obstacle has a connected exterior and is invariant under rotations about the specified axis. The enclosing comparison need not have any symmetry.

A second use of (5) treats every oblique incidence if the test circle \((\rho_*,z_*)\) is strictly beyond the radial extent of \(\overline D_i\) at height \(z_*\). Equivalently, the closed horizontal ray \(\{(\rho,0,z_*):\rho\ge\rho_*\}\) misses \(\overline D_i\). This condition includes circles lying beyond a smaller section of a body that widens at other heights, even when (1) fails. It requires no bound on \(k|d_3|\) and no symmetry of the outer comparison.

Use the artificial cylinder and any compact positive frequency band from the [circular-wall note](oblique-circular-wall-contacts.md#transverse-incidence-needs-no-clearance-condition-on-the-circle). Write \(R_i\) for the maximum inner transverse radius, \(L>R_i\) for the shift radius, \(B>L\) for the artificial cylinder radius, and \(s=|d_\perp|>0\). The cylinder contains the entire inner obstacle and the test point, and its cap heights are each at distance greater than \(L/2\) from all inner heights. Equation (5) there bounds the actual outgoing mode \(v_m\) on the artificial boundary and holds for all oblique directions, since its proof did not use the axial phase restriction (4). For large \(m\), the positive gauge \(B_m(\rho)=J_m(k\rho)\) solves the reduced Helmholtz equation with no height dependence. Divide the scattered meridian coefficient by it, writing \(Z_m=v_m(\rho,0,z)/B_m(\rho)\) for \(\rho>0\). The resulting equation has no zeroth-order term,
\[
 \mathcal M_m Z_m=0,\qquad
 \mathcal M_m=\partial_\rho^2+b_m(\rho)\partial_\rho+\partial_z^2,
 \qquad
 b_m(\rho)=\frac{1}{\rho}+2\frac{B_m'(\rho)}{B_m(\rho)}.
\]
By the series bound in (2), \(kJ_{m+1}(k\rho)/J_m(k\rho)=O(\rho/m)\) uniformly on \(0<\rho\le B\) for \(k\in I\). The Bessel derivative recurrence therefore gives \(\rho b_m(\rho)\ge 2m+1-O(1/m)\). In particular \(b_m\ge m/B\) on this interval for large \(m\). [Bessel derivative recurrence](https://dlmf.nist.gov/10.6.E2)

The quotient is bounded in modulus by \(Cs^m\) on the inner wall off the axis. Indeed \(v_m=-p_m\) there, and \(J_m(ks\rho)/J_m(k\rho)\) is at most a constant times \(s^m\) by the same relative series bounds. On the artificial boundary (5) improves the bound to \(Cs^m(R_i/L)^m\). These are also uniform interior bounds of size \(Cs^m\) throughout the truncated exterior. To justify the maximum principle at the axis, fix \(m,k,d\) for the moment and note \(Z_m=O(\rho^{-m})\) there by boundedness of the original scattered field and the order of vanishing of \(B_m\). For \(\alpha=3m/2\),
\[
 \mathcal M_m\rho^{-\alpha}
 =\alpha\rho^{-\alpha-2}(\alpha+1-\rho b_m)\le0 .
\]
For each constant phase, apply the maximum principle to the real part of the phased \(Z_m\), comparing with \(Cs^m+\varepsilon\rho^{-\alpha}\) after cutting off a sufficiently small neighborhood of the axis. On the cut the second term dominates since \(\alpha>m\). Let the cut recede to the axis, then send \(\varepsilon\downarrow0\). Taking all phases gives the claimed modulus bound with the same boundary constant.

By compactness and horizontal exposure there are \(0<\rho_-<\rho_*\) and \(\eta>0\) such that the closed tube \(\rho_-\le\rho\le B\), \(|z-z_*|\le\eta\) misses the inner solid. Shrink \(\eta\) so the tube stays strictly between the caps. In this tube compare \(Z_m/s^m\) phasewise with a constant times
\[
 E_m(\rho,z)=
 e^{-\frac{m}{2B}(\rho-\rho_-)}
 +e^{B-\rho}\frac{\cosh(\lambda_m(z-z_*))}{\cosh(\lambda_m\eta)}
 +(R_i/L)^m,
 \qquad \lambda_m^2=\frac{m}{2B}.
\]
The first term has nonpositive \(\mathcal M_m\) by \(b_m\ge m/B\). For the second the multiplier is \(1+\lambda_m^2-b_m\le0\) for large \(m\). The first and second terms dominate the uniform bound on the inward and horizontal faces, respectively. The constant term dominates the improved scattered bound on the outer radial face. It follows that \(|Z_m(\rho_*,z_*)|/s^m\le C E_m(\rho_*,z_*)\to0\) uniformly in \(k\in I\) and \(s\in(0,1]\). Meanwhile \(|p_m(\rho_*,0,z_*)|/(s^m B_m(\rho_*))\to1\) uniformly, again by the Bessel series. Thus the physical inner total on this circle has a nonzero Fourier coefficient for all large \(m\), with the coefficient lower bound in [equation (3)](oblique-circular-wall-contacts.md#a-nonzero-fourier-coefficient-on-the-circle) after reducing its constant. Its infinitely many outer-wall zeros would contradict real analyticity on the circle. The same uniform coefficient also yields the [arc stability argument](oblique-circular-wall-contacts.md#stability-of-a-prescribed-arc-under-symmetry-breaking) when a base outer arc lies on a horizontally exposed circle.
