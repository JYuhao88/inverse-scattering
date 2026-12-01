# Radiation-flux gaps at an exact simultaneous double resonance

Consider the three-dimensional [strictly nested tuned tori](exact-double-ring-tuning.md) with mirror and symmetry axis in common. For each sufficiently large major radius \(R\), use their **actual tuned wavenumber** \(k_R\), where each axisymmetric shell parity has Dirichlet multiplicity exactly two. The walls and wavenumbers converge in meridian coordinates to planar disks of radii \(t_*,1\) and wavenumber \(k_*>0\). Use the length units of this construction and one unit axial traveling wave. The following distances use the physical surface measure of the three-dimensional outer obstacle. For all sufficiently large \(R\), every real \(a,b\), and the cosine and sine physical outer Neumann traces \(g_e,g_o\),
\[
 \begin{split}
 \operatorname{dist}(a\Re g_e+b\Im g_e,T_{\rm full,\mathbb R})
      &\ge 12.636\sqrt R\,\sqrt{a^2+b^2},\\
 \operatorname{dist}(a\Re g_o+b\Im g_o,T_{\rm full,\mathbb R})
      &\ge 12.030\sqrt R\,\sqrt{a^2+b^2}.
 \end{split}                                                         \tag{1}
\]
Here the target contains all real outer Neumann traces of shell eigenfunctions; the other azimuthal sectors are orthogonal to these axial traces. The two parities can also be combined by Pythagoras. This improves the earlier [poloidal-probe coefficient](double-ring-physical-traces.md) of \(2.5\sqrt{2\pi}\) per \(\sqrt R\) in both sectors. The analytic convergence of the tuned family is qualitative in \(R\); no numerical value of the minimum admissible major radius is established.

## Computing the physical limit

Write \(v_{j,n}=J_n(k_* a_j)/H_n^{(1)}(k_*a_j)\), with \(a_i=t_*, a_o=1\), and \(z_n=v_{i,n}-v_{o,n}\). In a fixed parity sum over nonnegative integers \(n\) of that parity with weights \(w_n=2-\mathbf1_{n=0}\). Put
\[
 D_s=\sum w_n z_n,\qquad E_s=\sum w_n|z_n|^2,\qquad
 L_s=\sum w_n\left|J_n(k_*)-v_{i,n}H_n^{(1)}(k_*)\right|^2 .
\]
The sign convention for amplitudes is inner minus outer. For each real standing incidence in the three-dimensional problem put \(Q_s=k_R\|a_{s,R}\|_{S^2}^2\) for its far-field discrepancy and \(b_s=\int r_{s,R}Sr_{s,R}\) as in the [phase-uniform flux test](standing-quadrature-flux-gap.md). The limits for the tuned three-dimensional obstacles are
\[
     Q_s/R\longrightarrow8\pi E_s,\qquad
     b_s/R\longrightarrow8\pi i D_s,\qquad
     \|S r_{s,R}\|_{\Gamma_o}/\sqrt R\longrightarrow2\pi\sqrt{L_s}.       \tag{2}
\]

For the first limit the [integrated flux convergence, equation (5)](large-ring-directional-data.md#total-energy-and-the-polar-caps) divides the three-dimensional squared far-field norm by \(2\pi R\), giving the entire two-dimensional squared norm. In two dimensions the coefficient of each traveling angular exponential in the disk difference is \(-\sqrt{2/(\pi k_*)}\,e^{-i\pi/4}z_{|n|}\), with angular origin in the beam direction. Standing incidence keeps one parity with a common unit phase. Parseval on the circle gives squared norm \(4E_s/k_*\), proving the first limit. The [polar receiver formula, equations (2)–(3)](double-ring-polar-receivers.md) gives \(2iD_s\) for the appropriately signed half-sum or half-difference of the two traveling receivers divided by \(R\). Multiplication by \(4\pi\) gives the second limit for either real standing incidence.

For the third, \(Sr_{s,R}\) is the total field of the inner obstacle evaluated on the outer wall. The smooth separated meridian convergence of the [physical fields](large-ring-kernel.md), along with convergence of the outer meridian and frequency, gives its planar trace on the unit circle. The coefficients there, up to unit phases, are exactly \(J_n(k_*)-v_{i,n}H_n^{(1)}(k_*)\). Its squared norm on the circle is \(2\pi L_s\). Rotating the meridian multiplies arclength by \(2\pi(R+x)\) at transverse meridian coordinate \(x\); division by \(R\) gives the third limit. Positivity of \(E_s\) implies \(L_s>0\) since each term of the latter is \(|H_n^{(1)}(k_*)z_n|^2\).

All these comparisons apply to the **varying tuned sections**. The separated layer estimates and combined-field inverse bounds are uniform in a smooth neighborhood of the limiting disks at frequencies in a compact interval about \(k_*\). Equivalently, for the norm comparison integrate the physical flux on a fixed enclosing meridian contour, on which fields and first normal derivatives converge. This avoids an exchange of limits at the observation poles. [Meridian convergence for the tuned geometry](double-ring-polar-receivers.md#converting-a-planar-disk-amplitude-to-a-three-dimensional-pole)

## Checking the constants on the entire crossing box

The [interval calculation](../experiments/certify_double_ring_quadrature_flux.py) uses the same certified joint enclosure of \((k_*,t_*)\) as the [disk pole sums](double-ring-pole-certificate.md). For \(0\le n<36\), the Wronskian gives
\[
 \left|(J_n/H_n^{(1)})'(x)\right|=2/(\pi x |H_n^{(1)}(x)|^2).
\]
The finite weighted sum of the variations of the inner and outer ratios bounds both the error of the finite sum \(D_s\) and the error of the finite weighted \(\ell^2\) norm giving \(\sqrt{E_s}\). The previously certified infinite weighted \(\ell^1\) tail bounds the remaining part of \(D_s\); the omitted part of \(E_s\) is nonnegative. For \(L_s\) use interval Bessel values in the whole crossing box up to degree 35. Beyond it Nicholson's positive integral gives \(|H_n^{(1)}(k_*)/H_n^{(1)}(k_*t_*)|\le1\). The tail amplitude per index is bounded by the sum of absolute power-series majorants for \(J_n\) at the two arguments. With both arguments below 17 those majorants decrease by a ratio below \(1/3\) for \(n\ge36\), so their squared tails are bounded by a geometric series. [Nicholson integral](https://dlmf.nist.gov/10.9.E30)

| Parity | Certified lower bound for \(E_s-\lvert D_s\rvert\) | Certified upper bound for \(L_s\) | Lower bound for \(2(E_s-\lvert D_s\rvert)/\sqrt{L_s}\) |
|---|---:|---:|---:|
| Even | 4.1491670 | 0.434211 | 12.593 |
| Odd | 3.9485401 | 0.434156 | 11.985 |

The [phase-uniform estimate](standing-quadrature-flux-gap.md#flux-with-a-real-quadrature-as-test) and (2) show that the last column bounds the limit inferior of the minimum real-quadrature distance divided by \(\sqrt R\). The energy-only argument already gives eventual coefficients 12.59 and 11.98 on actual three-dimensional walls. This family supplies examples of separation at the assumed high multiplicities; the limit calculation uses its disk meridians and leaves the arbitrary prescribed pair open.

## The complex pairing improves both coefficients

For each parity form the sum
\[
 C_s=\sum w_n z_n(1-2\overline{v_{o,n}}).
\]
The [exterior pairing with the conjugate outer wave](standing-quadrature-complex-pairing.md) gives
\(c_{s,R}=\int\overline r Sr=b_s-2ik_R\int a_{s,R}\overline{A_{o,s,R}}\).
The mixed far-field integral divided by \(2\pi R\) tends to its two-dimensional counterpart by polarization of the contour flux convergence. Indeed both outgoing fields and their first derivatives converge on the fixed enclosing meridian, so the same argument applies to their sums with coefficients \(1,-1,i,-i\). Circle Parseval now gives \(c_{s,R}/(8\pi i R)\to C_s\). One can also check the flux sign directly since \(\Re v_{j,n}=|v_{j,n}|^2\), giving \(\Re C_s=E_s\).

For a real phase the stronger measured numerator is \(\big||c_{s,R}|-|b_s|\big|\). The same checker encloses \(|C_e|\) near 7.3273373974 and \(|C_o|\) near 7.3296644291, resulting in
\[
 \frac{2(|C_e|-|D_e|)}{\sqrt{L_e}}>12.6365,\qquad
 \frac{2(|C_o|-|D_o|)}{\sqrt{L_o}}>12.0302 .
\]
In each coefficient \(|1-2\overline{v_{o,n}}|=1\), so the infinite tail bound for the response uses the same absolute ratio tail as \(D_s\). The finite terms are interval-enclosed on the full crossing box and tightened by the weighted ratio-derivative bounds. The derivative variation of the product is bounded by the variation of \(z_n\) plus twice the outer ratio variation, since \(|z_n|\le1\) for two points on the circle \(|v-1/2|=1/2\). Applying the phase-uniform complex bound, then (2), proves (1). The comparison gives no contradiction for a general fixed pair whose complex response moduli coincide.

## Keeping the laboratory frequency fixed

Choose any one prescribed \(k_0>0\), independently of \(R\). Dilate both obstacles for index \(R\) by the **same** factor \(s_R=k_R/k_0\) about the mirror center. At exactly \(k_0\) the physical total for either scaled obstacle satisfies \(u_{s_RD,k_0}(s_R x)=u_{D,k_R}(x)\). This follows by scaling Helmholtz, the plane wave, Dirichlet trace and the outgoing condition. The shell Laplacian eigenvalues divide by \(s_R^2\) and its two axisymmetric parity multiplicities at \(k_0^2\) are therefore exactly two.

The outer normal derivative divides by \(s_R\), and the surface area grows by \(s_R^2\). Thus surface \(L^2\) distance to the entire shell normal trace space is **unchanged** in three dimensions. More explicitly the map \(p(x)\mapsto s_R^{-1}p(x/s_R)\) is an isometry between the two wall trace Hilbert spaces and carries the full real shell trace subspace onto the scaled one, as is seen by scaling each shell eigenfunction in both directions. It also carries each of the four actual physical quadratures to its scaled counterpart. If \(R'=s_R R\) is the new physical major radius, the limit inferior per \(\sqrt{R'}\) is bounded below by the certified unscaled limit inferior times \(\sqrt{k_0/k_*}\), since \(s_R\to k_*/k_0\). In particular the coefficients \(12.636\sqrt{k_0/k_*}\) and \(12.030\sqrt{k_0/k_*}\) work for every sufficiently large scaled family member in (1) with \(R'\) in place of \(R\). All members in this formulation are measured with the single fixed plane wave \(e^{ik_0z}\). [Surface norm and distance under dilation in Lean](../InverseScattering/DilatedNeumannDistance.lean) · [Scaling of the physical scattering problem and the Dirichlet spectrum](convex-shell-prescribed-multiplicities.md)
