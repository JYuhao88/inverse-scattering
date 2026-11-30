# A uniform high-frequency bound for expanding rings

Let \(C_i,C_o\) be bounded smooth planar domains in coordinates \((x,z)\), with \(\overline C_i\subset C_o\). Revolve their translates by major radius \(R\) about the \(z\)-axis, using \(\rho=R+x\), to form \(D_R,O_R\). Assume the exterior of each obstacle is connected and the outward normal to the inner meridian satisfies \(z n_z\ge0\). This includes the usual circular meridian and smooth equatorially symmetric strictly convex meridians. Fix axial incidence \(e^{ikz}\). The estimates below are uniform over a compact smooth family of such strictly nested pairs. Compactness can be taken in the topology of \(C^\infty\) boundary embeddings of fixed parameter curves, with common bounded coordinate ranges.

For each \(\delta>0\), there is \(R_\delta\) such that \(D_R,O_R\) have different far fields whenever \(R\ge R_\delta\) and \(k\ge R^\delta\). The proof uses a polynomial bound on the physical scattered field and a localized exact trace test.

## A common parabolic-trapping bound after rescaling

Put \(X=R\widehat X\), \(\kappa=kR\). The scaled inner obstacle lies in \(B_2\) for all sufficiently large \(R\). In the notation of Chandler-Wilde, Spence, Gibbs and Smyshlyaev, fix the multiplier radii \(R_0=2\), \(R_1=4\). Take a single radial cutoff \(\chi\) from Definition 1.4 and Lemma 1.7. On the boundary of every scaled inner obstacle the multiplier is \(Z(\widehat X)=\widehat z e_z\). The boundary term has the required sign because \(\widehat z n_z=(z/R)n_z\ge0\). In particular the family meets Definition 1.4 even as the scaled meridian shrinks. No quantitative boundary charts or inradius of the scaled obstacles enter the estimate used here. [Parabolic-trapping resolvent theorem, Definition 1.4 and §3](https://discovery.ucl.ac.uk/id/eprint/10088265/1/Smyshlyaev_18m1234916.pdf)

Use the observation ball \(B_{10}\) in scaled variables. To check uniformity directly, Lemma 3.5 uses \(c_\chi=\sup r\chi'(r)<4\), \(q=(4-c_\chi)/8\), and \(\alpha=(\operatorname{div}Z-q\chi)/2\), all fixed. Its intermediate radius \(R_*\in(R_0,R_1)\) can be fixed with \(\sup_{B_{R_*}}\Delta\alpha\le q/(128R_0^2)\) by continuity and \(\Delta\alpha=0\) on \(B_{R_0}\). Equation (3.20) then allows the same threshold
\[
 \kappa_*^2=\max\!\left\{
 \frac{4\sup_{B_{10}}\Delta\alpha}{q\chi(R_*)},
 \frac{9}{4R_0^2\chi(2R_0)}
 \right\}.
\]
The choices \(10>R_1\) and \(10>\sqrt{13}R_0\) ensure the geometric conditions of §3.2. In (3.22) every coefficient now depends only on these fixed choices. In particular, if \(f\) is supported in a fixed annulus \(5<|\widehat X|<7\), the outgoing homogeneous-Dirichlet solution of \((\Delta+\kappa^2)v=-f\) satisfies
\[
 \|v\|_{H^1_\kappa(B_{10}\cap \widehat D_R^{\,c})}
 \le C\kappa\|f\|_{L^2}
 \qquad(\kappa\ge\kappa_*) .
\]
Here \(H^1_\kappa\) uses \(\|\nabla v\|_2^2+\kappa^2\|v\|_2^2\). The factor \(\kappa\), rather than the general \(\kappa^2\), uses the annular support where \(\chi=1\). This argument only uses the explicitly uniform large-\(\kappa\) part of the proof of Theorem 1.10. [Lemmas 3.1–3.5, (3.20), (3.22), (3.30)](https://discovery.ucl.ac.uk/id/eprint/10088265/1/Smyshlyaev_18m1234916.pdf)

Let \(u_R^s\) be the physical scattered field of \(D_R\) and \(\widehat u^s(\widehat X)=u_R^s(R\widehat X)\). Choose \(\psi\) equal to one on \(B_5\) and zero off \(B_7\), and set \(v=\widehat u^s+\psi e^{i\kappa\widehat z}\). It has zero Dirichlet trace and its forcing is the commutator with \(\psi\), of \(L^2\) norm \(O(1+\kappa)\). Subtracting the incident cutoff then gives \(\|\widehat u^s\|_{H^1_\kappa(B_{10}\cap\widehat D_R^{\,c})}\le C(1+\kappa)^2\). Thus
\[
  \|\nabla u_R^s\|_{L^2(B_{10R}\setminus\overline D_R)}
  +k\|u_R^s\|_{L^2(B_{10R}\setminus\overline D_R)}
  \le C R^{1/2}(1+kR)^2 .
  \tag{1}
\]

## A compact tube source and a transverse trace test

Write \(b_i=\max_{\overline C_i}x\), \(b_o=\max_{\overline C_o}x\). By strict nesting \(b_o-b_i>0\), with a positive lower bound on a compact family. For each pair choose a smooth meridional cutoff equal to zero in a neighborhood of \(\overline C_i\) and one off a compact slightly larger neighborhood, contained in \(x\le b_i+(b_o-b_i)/4\). Revolving gives a cutoff \(\eta_R\) on \(\mathbb R^3\). All derivatives up through order two are bounded uniformly because the support of their variation lies at \(\rho=R+O(1)\). The compact family admits cutoffs with common bounds by using a finite cover and one suitable cutoff per parameter neighborhood. The function \(w_R=\eta_R u_R^s\) extended by zero is outgoing with whole-space forcing
\[
 f_R=(-\Delta-k^2)w_R=-2\nabla\eta_R\cdot\nabla u_R^s-(\Delta\eta_R)u_R^s .
\]
Its support lies at \(\rho\le R+b_i+(b_o-b_i)/4\) and bounded \(|z|\), in a tube of volume \(O(R)\). By (1) and Cauchy–Schwarz, for \(k\ge1\) and \(kR\ge\kappa_*\),
\[
                    \|f_R\|_{L^1}\le C R^3(1+k)^2 . \tag{2}
\]
The outgoing whole-space representation gives \(w_R=\Phi_k*f_R\), where \(\Phi_k(X)=e^{ik|X|}/(4\pi|X|)\).

Choose a meridian point maximizing \(x\) on the outer boundary. Its tangent is vertical, so around it the boundary at azimuth zero has a graph \(X_R(z)=(R+p(z),0,z)\) with \(p'=0\) at that point. Restrict to a small interval preserving a positive horizontal gap \(d_0\) from all source radii. For every \(Y\in\operatorname{supp} f_R\),
\[
 |(X_R-Y)_T|\ \ge\ \big||X_{R,T}|-|Y_T|\big|\ \ge\ d_0 .
\]
The difference \(|z-Y_z|\) is bounded by a common \(M\). Hence the axial term in the derivative of \(|X_R-Y|\) has absolute value at most \(M/\sqrt{M^2+d_0^2}<1\). Shrink the interval so \(|p'|\le (1-M/\sqrt{M^2+d_0^2})/2\). Then
\[
   \partial_z(|X_R(z)-Y|-z)
     \le -\tfrac12\big(1-M/\sqrt{M^2+d_0^2}\big) <0.
\]
All higher derivatives of this phase and of \(1/|X_R-Y|\) are uniformly bounded, using \(|X_R-Y|\ge d_0\) and bounded meridian derivatives. The phase estimate uses the axial projection of the distance gradient and stays uniform even for sources far around the ring. For a compact family, patches with uniform constants at any fixed finite derivative order follow by a finite cover of the boundary embeddings. A patch chosen at one member's maximal-radius point retains the strict gap and slope inequality on a parameter neighborhood.

Take a nonnegative smooth test \(a\) supported strictly within this interval, normalized by \(\int a\,dz=1\). There \(w_R=u_R^s\). Integrating by parts \(N\) times before the source integration, then using (2), gives
\[
 \left|\int a(z)e^{-ikz}u_R^s(X_R(z))\,dz\right|
 \le C_N k^{-N}\|f_R\|_{L^1}
 \le C_N' R^3 k^{2-N}. \tag{3}
\]
At a far-field match, Rellich and connectedness identify the total fields outside the larger obstacle. By continuity of the inner field through that outer wall, the inner total trace on the chosen patch is zero. The left side of (3) would then be exactly one. Choose an integer \(N>2+3/\delta\). The right side tends to zero uniformly for \(k\ge R^\delta\). This proves the claimed exclusion for the strictly nested pairs. The estimate leaves a frequency range between fixed bands and \(R^\delta\), since the constants depend on \(N\). [Fixed-band large-ring traces](large-ring-trace-gap.md)

## Logarithmic threshold for analytic support patches

For a fixed outer section with a real-analytic graph at the selected support point, or a family with uniform bounds for holomorphic extension of the local graphs on a common neighborhood, the same argument excludes all \(k\ge C_\star\log R\) for large \(R\). Center the local variable at the support height and use the unnormalized Gaussian \(e^{-kz^2}\) on \([-r,r]\), with \(r>0\) fixed. Translating the axial origin in the incident phase adds only a constant unit phase. At a match the absolute value of the tested trace integral is at least \(c_0 k^{-1/2}\) for \(k\ge r^{-2}\).

For completeness, the contour bounds remain uniform in the circumference. On the real interval let \(s=|X_R(z)-Y|\ge d_0\). For \(z-i\tau\) let \(\Delta=X_R(z-i\tau)-X_R(z)\), with \(\|\Delta\|\le C\tau\) uniformly. The complex squared distance differs from \(s^2\) by at most \(2s\|\Delta\|+\|\Delta\|^2\). Taking \(\tau\) sufficiently small keeps its real part at least \(s^2/2\), uniformly for all source points and \(R\). The principal root \(r_Y\) has \(|r_Y|\ge s/\sqrt2\); also \(|r_Y-s|\le C'\tau\), by dividing the squared-distance difference by \(r_Y+s\). The complex derivative \(r_Y'=(X_R-Y)\cdot X_R'/r_Y\) therefore varies by \(O(\tau)\) uniformly, since the real numerator is \(O(s)\) and \(s\ge d_0\). In particular the real part of the derivative of \(r_Y(z-i\tau)-(z-i\tau)\) is at most \(-\gamma/2\) for some \(\gamma>0\), by the strict real derivative bound. The deformed phase has imaginary part at least \(\gamma\tau/2\).

Shift the interval down by \(\epsilon\), with \(0<\epsilon<\min(r/2,\gamma/4)\) in this strip. On the shifted interval the phase and Gaussian product is bounded by \(\exp[-k(\gamma\epsilon/2-\epsilon^2)]\), and on both closing vertical edges by \(\exp[-k(r^2-\epsilon^2)]\). Including the uniformly bounded inverse distance, Cauchy's theorem gives an upper bound \(C e^{-c k}\) for the Gaussian test of each demodulated outgoing kernel, for some \(c>0\). Consequently at a match,
\[
      c_0 k^{-1/2}\le C e^{-c k}\|f_R\|_{L^1}
             \le C' R^3 k^2 e^{-c k}\qquad(k\ge1).
\]
Take \(C_\star>3/c\). The right side times \(k^{1/2}\) tends uniformly to zero for \(k\ge C_\star\log R\). The uniform holomorphic patch hypothesis is used only for this improved threshold. [Gaussian contour on a fixed obstacle patch](transverse-support-exponential.md#a-gaussian-test-and-its-shifted-contour)

The [all-frequency theorem](all-frequency-large-rings.md) combines these estimates with a complementary frequency range on the same physical ring pair.
