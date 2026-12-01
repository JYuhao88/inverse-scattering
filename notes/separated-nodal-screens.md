# Mirror uniqueness near finitely many nodal screens and a thin axial bridge

Fix a wavenumber \(k>0\) and incident direction \(d=(d_T,d_z)\), \(d_z\ne0\). Set \(L=\pi/(k|d_z|)\). Let \(K\) be a mirror-invariant finite union of compact subsets of the planes \(z=nL\), \(n\in\mathbb Z\). The set \(K\) can contain disks in several distinct planes, with arbitrarily large total vertical span. There is a \(\delta_*>0\) such that any nonempty bounded smooth mirror-symmetric regular open sound-soft solid \(D\) with connected exterior and \(\overline D\subset K_\delta\), \(0<\delta<\delta_*\), is determined by its full traveling-wave far field among all bounded smooth mirror-symmetric regular open sound-soft solids with connected exterior. The comparison can cross, contain, or be contained in \(D\). The same conclusion holds if a finite segment of the vertical axis is adjoined to \(K\), with the enlarged set still mirror invariant. The bridge permits smooth connected references meeting several of the screen neighborhoods. The separated-screen case follows by omitting it.

Here \(K_\delta=\{x:\operatorname{dist}(x,K)\le\delta\}\). The argument extends the [single-screen compactness proof](thin-mirror-slab-uniqueness.md#uniform-inverse-for-a-shrinking-disk-neighborhood). A [quantitative one-layer theorem](explicit-thin-mirror-uniqueness.md) gives a numerical tolerance in the single-plane case. It supplies a tolerance depending on the screen collection and the fixed incidence and frequency.

## Uniform outgoing estimate near the screens

Take a ball \(B_R\) containing a neighborhood of \(K\) and use the exact outgoing spherical Dirichlet-to-Neumann form at \(k\) there. On the spaces
\[
 V_D=\{v\in H^1(B_R):v=0\text{ a.e. in }D\},
\]
the outgoing variational inverse is bounded uniformly over \(D\) in sufficiently small neighborhoods of \(K\). The proof for a single disk only uses two properties of the limiting support: zero three-dimensional volume and connected complement in \(B_R\). Here \(K\) has measure zero. Its complement is connected, including when the segment is present. From any point outside \(K\) one can first move inside a small ball disjoint from \(K\) to a height different from every screen plane and a point off the vertical axis. The horizontally radially outward ray at the new height reaches a spherical collar of \(B_R\) without meeting any screen or the segment, and the collar connects all such paths. With these properties, exactly the same compactness argument applies: test a normalized approximate null sequence against itself, use the strictly positive imaginary outgoing multipliers to get zero limit trace, and use unique continuation off \(K\) to get zero limit. The real part of the form then forces the gradients to tend to zero.

Reflection of the measured data gives the normalized odd input
\[
 I(x)=e^{ikd_T\cdot x_T}\frac{\sin(kd_z z)}{kd_z}.
\]
First suppose there is no joining segment. For each occupied height \(z_j=n_jL\), cover its planar portion of \(K\) by a fixed compactly supported horizontal cutoff equal to one on a neighborhood of that portion. Multiply by a vertical cutoff equal to one for \(|z-z_j|\le\delta\) and supported in \(|z-z_j|<2\delta\). Choose \(\delta<L/8\), so these vertical supports are disjoint. For the sum \(\eta_\delta\) of the product cutoffs, the lift \(\eta_\delta I\) equals \(I\) near the obstacle, taking the plateau slightly larger if necessary. On this support \(|I|\le2\delta\) and the gradient of \(I\) stays bounded, so \(\|\eta_\delta I\|_{H^1(B_R)}\le C\sqrt\delta\). The extended odd scattered field \(\widetilde s\), defined by \(-I\) inside \(D\), plus this lift belongs to \(V_D\). Testing the exterior problem gives the lift as the sole variational forcing. Hence \(\|\widetilde s\|_{H^1(B_R)}\le C\sqrt\delta\). The compact source \(f=(-\Delta-k^2)\widetilde s\), supported on \(\partial D\), has \(H^{-1}(B_R)\) norm at most \(C\sqrt\delta\).

## Recovering the comparison geometry from the odd field

Put \(t=1/k\) and \(\mathcal S=\bigcup_{n\in\mathbb Z}\{|z-nL|<t\}\). Here \(L\ge\pi/k>2t\). A smooth fixed test cutoff equal to one near \(K\) and supported in the \(t/2\)-neighborhood of \(K\) can be fitted inside \(B_R\) by enlarging the ball before the compactness argument. For all \(x\notin\mathcal S\) the cutoff support has vertical separation at least \(t/2\) from \(x\). The Green function \(e^{ik|x-y|}/(4\pi|x-y|)\) times this cutoff, as a function of \(y\), therefore has uniformly bounded \(H_0^1(B_R)\) norm. The compact-source representation yields \(|s(x)|\le C\sqrt\delta\) on every such plane. This estimate does not need odd cancellation in the source about any of the shifted planes.

On \(\mathcal S^c\) the incident modulus is at least \(2t/\pi\). For small \(\delta\), the normalized odd total field is therefore nonzero everywhere on \(\mathcal S^c\). If a comparison with equal traveling far field had a point on one of those planes, maximize a horizontal coordinate in its closed slice. From that wall point a horizontal ray reaches infinity outside both obstacles. The common odd field on the ray forces the reference odd field to vanish at its endpoint, a contradiction. Both solids and their filled union thus lie in \(\mathcal S\). If the solids differ, the [filled difference-chamber argument](thin-mirror-slab-uniqueness.md#confining-every-comparison-and-excluding-difference-chambers) produces a nonzero Dirichlet Helmholtz field on their difference, extended by zero into \(\mathcal S\). Vertical Poincaré on each strip gives energy at least \((\pi/(2t))^2>k^2\) times its squared norm, whereas the equation gives exactly \(k^2\). This excludes matching.

## Allowing a connected solid through the axial bridge

If \(K\) also contains a fixed bounded vertical segment, use the preceding lift on the disks and add a lift on a shrinking neighborhood of that segment. Let \(\rho=|x_T|\). Fix \(r_0>0\) and take a radial cutoff equal to one on \(\rho\le2\delta\), equal to \(\log(r_0/\rho)/\log(r_0/(2\delta))\) for \(2\delta<\rho<r_0\), and zero beyond \(r_0\). Multiply it by a fixed smooth axial cutoff equal to one near the segment. Call the product \(\chi_w\). The radial squared cutoff integrates against \(\rho\,d\rho\) to \(O(\delta^2+\log^{-2}(r_0/(2\delta)))\), because \(\int_0^{r_0}\log^2(r_0/\rho)\,\rho\,d\rho<\infty\). This controls both the \(L^2\) norm and the axial derivative after multiplication by the fixed axial cutoff. The radial Dirichlet energy per unit axial length is exactly \(2\pi/\log(r_0/(2\delta))\). Thus \(\|\chi_w\|_{H^1}=O(\log^{-1/2}(r_0/(2\delta)))\).

If \(\chi_s\) is the disk cutoff used above, take the combined lift
\[
                 I\chi_w+(1-\chi_w)I\chi_s .
\]
It equals \(I\) near \(\overline D\). Its \(H^1\) norm tends to zero by the disk estimate, the wire estimate and the product rule. In the only extra differentiated product, \(I\chi_s\nabla\chi_w\), the factor \(I\chi_s\) is uniformly bounded on the compact support. Consequently the same inverse estimate shows \(\|f\|_{H^{-1}(B_R)}=o(1)\) as \(\delta\downarrow0\), uniformly over admissible references.

Set \(t=\pi/(5k)\), \(a=1/(4k)\), and \(\mathcal S=\bigcup_n\{|z-nL|<t\}\). Consider barred observations where \(z\) is outside these strips and \(\rho\ge a\). Their distance from \(K\) is at least \(\min(t,a)>0\). Choose a fixed source-test cutoff supported within half this distance of \(K\). As before, the Green function times this cutoff has uniformly bounded \(H^1_0(B_R)\) norm at all barred observations. The odd scattered field is uniformly \(o(1)\) there, while the incident modulus is at least \(2t/\pi\). The normalized odd total field is therefore nonzero throughout the barred region for small \(\delta\).

A comparison cannot have radius greater than \(a\) at a barred height. If it did, maximize the horizontal linear coordinate in its compact slice in the direction of the violating point. Its maximum is then greater than \(a\). The horizontal ray in that direction escapes outside the comparison and outside the thin reference, forcing a zero of the reference odd total field at its endpoint by Rellich and Dirichlet data. Both solids and their filled union are therefore contained in
\[
         \Omega=\mathcal S\ \cup\ \{\rho\le a\}.
\]
For the filled union, a point outside this set reaches infinity by its horizontal radially outward ray at its fixed height.

The relevant Dirichlet gap survives the added tube. Write \(M_{\rm out}\) and \(M_{\rm in}\) for the squared \(L^2\) masses of a zero-extended difference test \(u\in H^1(\mathbb R^3)\) outside and inside \(\rho\le a\). At almost every fixed horizontal point outside the tube, vertical slices are supported in the strips, so
\[
     M_{\rm out}\le (2t/\pi)^2\|\partial_z u\|_2^2.
\]
For each inside horizontal point translate by \(2a e_1\); the translated disk lies outside \(\rho\le a\) up to a null set. Absolute continuity along almost every \(x_1\)-line and Cauchy–Schwarz give
\[
 |u(x)|^2\le 2|u(x+2ae_1)|^2+4a\int_0^{2a}|\partial_{x_1}u(x+se_1)|^2\,ds .
\]
Integration over the tube, followed by translation in the inner integral, yields
\[
 M_{\rm in}\le2M_{\rm out}+8a^2\|\partial_{x_1}u\|_2^2 .
\]
Thus \(\|u\|_2^2\le 3(2t/\pi)^2\|\partial_z u\|_2^2+8a^2\|\partial_{x_1}u\|_2^2\le(2k^2)^{-1}\|\nabla u\|_2^2\). The last estimate uses \(3(2t/\pi)^2=12/(25k^2)\) and \(8a^2=1/(2k^2)\). This again contradicts the physical energy equality at \(k^2\) for the nonzero difference test. The argument includes comparisons that meet the reference, using the same zero extension of the filled difference chamber.

For example take axial incidence at \(k=1\) and horizontal disks of a fixed radius centered on the axis at heights \(-N\pi,0,N\pi\). One can use three separated smooth thin solids, one near each disk. With the joining segment one can instead use an axisymmetric connected smooth radial profile: keep its radius below \(\delta/2\) between the disk neighborhoods, enlarge it smoothly within the radii of the disks for \(|z-n\pi|<\delta/2\) at the occupied heights, and taper it with smooth rounded caps at the two ends. More explicitly, make the squared profile positive between the endpoints, even, and have simple zeros at the endpoints, which gives smooth caps and a connected exterior. The entire wall may be chosen inside the \(\delta\)-neighborhood of \(K\) and have vertical span comparable to \(2N\pi\). No upper size bound on the comparison is used.

The [Lean bridge energy estimate](../InverseScattering/NodalBridgeEnergy.lean) integrates the horizontal shift by Fubini and applies it to an open projected disk. Its final bound takes the vertical estimate outside the cylinder as input.
