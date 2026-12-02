# Inward material and nonsymmetric perturbations in the aperture splitting test

Consider the [two-phase aperture theorem](pocket-aperture-spectral-splitting.md) with \(b=4s\), \(|p-c|=2s\), \(P=B_s(p)\). There are two independent extensions. The comparison can enter all the way to the pocket center, and the deformation of the nominal pocket can break every reflection symmetry. Both conclusions use the same one-plane-wave \(L^2(S^2)\) far-field discrepancy.

## A linear capacity error for arbitrary inward intrusion

For a compact \(K\subset B_{3s/2}(p)\) define the dimensionless cutoff cost
\[
 \gamma_s(K)=s^{-1}\inf_{\chi}\int_{B_{2s}(p)}
        (|\nabla\chi|^2+s^{-2}\chi^2)\,dx ,
\]
where \(\chi\) is smooth, compactly supported in that ball, between zero and one, and one near \(K\). Its value on the empty set is zero. For \(P_t\) from the two-phase theorem replace both the free-pocket and thin-wall inclusions on \(C\) by
\[
 \overline C\subset B_{s+\epsilon}(p),\qquad
 K=\overline{\,P_t\cap\overline C\,},\qquad \gamma=\gamma_s(K).
\]
The reference is still squeezed between balls of radii \(b-\epsilon,b+\epsilon\) about \(c\). Set \(W=\partial P_t\setminus\overline C\), \(a=|W|/s^2\). Then there are \(\epsilon,t_0,\eta,\sigma>0\) such that each \(0<t<t_0\) and every common \(0<ks\le23/4\), \(d\in S^2\), give \(\|A_D-A_C\|_2\ge\sigma\) if either \(a+\gamma\le\eta t\), or \(W\subset \overline B_{hs}(y_t)\) for \(0<h\le1\) and \(a h+\gamma\le\eta t\). A region of the smooth solid inside \(P_t\) need not be confined close to its surface.

To verify compactness, suppose there is a sequence violating a uniform gap with all tolerances tending to zero. Then \(\gamma_j\to0\). On a fixed enclosing ball use the orthonormalized physical phases of the [enclosing-sphere argument](near-ball-missing-cap-gap.md#real-phases-of-the-physical-fields); their \(H^1\) bounds require only that the solids stay inside a fixed sphere with a free enclosing annulus, and that the measured patterns converge to the ball pattern at a positive limiting \(k\). Outside \(\overline P\) every compact subset is eventually free. For a compactly supported smooth interior test \(\varphi\) in \(P\), its support is eventually inside \(P_t\). Take cutoffs \(\chi_j\) of cost tending to zero. The admissible tests \((1-\chi_j)\varphi\) tend strongly to \(\varphi\) in \(H^1\). Thus the weak limit solves the free Helmholtz equation also in \(P\). As in the [pocket theorem](near-ball-off-center-pocket-resonance.md), the exterior of \(P\) contains the reference center and the limiting field there must vanish: otherwise a nonzero ball quadrature would extend through its point singularity. Its interior restriction has zero trace and is a Dirichlet eigenmode. Strong \(L^2\) on the full enclosing ball again gives two orthonormal limit modes. The uniform static estimate at zero holds directly by \(\operatorname{cap}(\overline C)\le s+\epsilon\) and \(\operatorname{cap}(\overline D)\ge4s-\epsilon\) in the normalization \(\operatorname{cap}(\overline B_r)=r\). Accordingly only the limiting first dipole has to be considered on the stated band.

Let \(v\) be any unit linear combination of the two normalized physical phases, zero extended through \(C\). Its local \(L^\infty\) bound on \(B_{2s}(p)\) follows from the same subharmonic mean-value argument, taking the fixed enclosing ball sufficiently large. For any admissible \(\chi\), testing the physical equation by \(\chi^2v\) across the actual exterior and applying Young's inequality yields
\[
 \int\chi^2|\nabla v|^2
 \le 2k^2\int \chi^2v^2+4\int v^2|\nabla\chi|^2 .
\]
Both sides can be read using the zero extension. Set \(Q(v,w)=\int_{P_t}(\nabla v\cdot\nabla w-k^2 v w)\). For each normalized cavity eigenfunction \(\phi_i\) in the first dipole cluster with its uniform \(C^1\) bound, the preceding estimate and Cauchy–Schwarz give
\[
 |Q(v,\chi^2\phi_i)|
 \le C_s\int (|\nabla\chi|^2+s^{-2}\chi^2).
\]
Indeed pair \(\chi\nabla v\) separately with \(2\phi_i\nabla\chi\) and with \(\chi\nabla\phi_i\). The mass term is bounded by \(C\int\chi^2\). The physical weak equation gives \(Q(v,(1-\chi^2)\phi_i)=0\): extend the test by zero through \(\partial P_t\), where \(\phi_i\) vanishes; in the rest of \(P_t\) the cutoff removes a neighborhood of every material point. Integration by parts in the smooth pocket for the eigenfunction, valid for \(v\in H^1(P_t)\), now gives
\[
 (k^2-\lambda_i)\!\int_{P_t}v\phi_i
       =\int_W v\,\partial_\nu\phi_i\,dS-Q(v,\chi^2\phi_i).
\]
The error on the right apart from the wall integral is bounded by \(C_s\gamma\) after taking the infimum because \(Q(v,\phi_i)\) is independent of the cutoff. The sign of the written identity uses \(Q(v,\phi_i)=(\lambda_i-k^2)\int v\phi_i+\int_{\partial P_t}v\partial_\nu\phi_i\). The same bounds are homogeneous for every linear combination of the two phases. The uniform full-rank mass projection and the row arguments of the two-phase theorem give two cavity energies at distance at most \(C_s(a+\gamma)\), or \(C_s(a h+\gamma)\), from the single measured \(k^2\). Their linear splitting contradicts a sequence with the corresponding cost \(o(t)\).

For an explicit scale choice, perforate the thin layer near the specified \(y_t\) in a cap of angular radius \(h=t^{2/5}\). Add a thin smooth finger from a different part of the shell along a radius, passing through \(p\) and ending inside the cavity. Round its attachment within a fixed multiple of the finger radius \(\delta=s\exp(-1/t^2)\). The protruding part is contained in a \(\text{const}\cdot\delta\)-tube about a fixed line segment strictly within \(B_{3s/2}(p)\). Its cutoff cost is \(O(t^2)\). In fact a function of the distance to the segment, one up to radius \(2\,\text{const}\cdot\delta\), logarithmically decreasing to zero at a fixed outer radius, has Dirichlet energy \(O(1/|\log(\delta/s)|)\) and mass term \(O(1/|\log(\delta/s)|^2)\) in scaled units. The tube's cylindrical part and hemispherical ends both obey these bounds, and smoothing with a spare inner plateau gives admissible cutoffs. A smooth cap at the free end and just one attachment to the shell give a connected solid and connected exterior; the opening away from the finger connects the pocket to the exterior. The construction can use aperture area comparable to \(s^2 t^{4/5}\), which exceeds \(s^2t\) for small \(t\). Nevertheless \(a h+\gamma=O(t^{6/5}+t^2)=o(t)\). It excludes a measured near match even for optimized frequency and material going through the nominal center. Here feasible geometries lie inside \(B_{s+\epsilon}\) by choosing the outer layer sufficiently thin.

## The first variation for a general pocket deformation

Both the free-pocket and the inward-intrusion versions apply with \(P_t\) the images of \(P\) under a smooth family of ambient diffeomorphisms starting at the identity, with uniform smoothness up to the boundary. Let its outward normal velocity be \(s H(\omega)\) at \(p+s\omega\). Require that the real symmetric matrix
\[
              S=-6\lambda_* \int_{S^2}H(\omega)\,\omega\omega^{\mathsf T}
                       \frac{d\omega}{4\pi}
\]
have three distinct eigenvalues. For the concentrated-window clause take \(y_t\) to be the transported point \(p+s n_*\), where \(n_*\) has a nonzero projection on each eigenvector of \(S\). The constants may depend on the fixed deformation family.

Here is the spectral input in this case. Pulling back the Dirichlet and mass forms to \(P\) gives \(C^1\) coefficient families. The first-order splitting matrix on the isolated normalized eigenspace is \(a'_0-\lambda_*m'_0\). One way to see this without selecting smooth eigenvectors is to take normalized eigenvectors along a sequence \(t\downarrow0\); their eigenvalues vary by \(O(t)\) by min-max, and their \(H^1\) compactness and energy give strongly converging subsequences. Testing each pulled-back eigen-equation against the unperturbed eigenspace and subtracting the unperturbed weak equation identifies each limiting slope and vector as an eigenpair of that matrix. Three orthonormal limits exhaust the space. In coordinates with deformation velocity \(V\), the derivatives of the determinant and inverse Jacobian give the polarization of
\[
 \int_P\left[(\operatorname{div}V)(|\nabla u|^2-\lambda_*u^2)
                   -2\,\nabla u\cdot(DV)\nabla u\right]
   =-\int_{\partial P}(V\cdot\nu)|\partial_\nu u|^2 .
\]
This equality is the divergence theorem applied to the Dirichlet eigenfunction's stress tensor. The normal trace of a normalized ball dipole along axis \(e_i\) is a common constant times \(\omega_i\); the dilation identity \(s\int_{\partial P}|\partial_\nu u_i|^2=2\lambda_*\) fixes its squared constant to \(6\lambda_*/(4\pi s^3)\). This gives exactly \(S\). Distinct slopes yield linear separation of the three eigenvalues and convergence, up to signs, to the three dipoles along the principal axes of \(S\). Uniform Dirichlet boundary regularity of the smooth pullbacks gives \(C^2\) convergence, sufficient for the aperture estimates. The calculation is a specialization of the multiple-eigenvalue Hadamard formula. [Suzuki and Tsuchiya](https://arxiv.org/abs/2309.00273)

For example a smooth outward normal displacement with the same degree-zero and degree-two spherical harmonics as \(-\sum_{i=1}^3 i\omega_i^2\) gives the same splitting. Higher harmonics of \(H\) can break every reflection symmetry without changing \(S\), since each \(\omega_i\omega_j\) has spherical degree at most two. Repeated slopes, apertures spanning noncollinear normal-trace vectors of the cluster, and large-capacity interior material can still escape the respective parts of these tests.

[Native Danus review and archived proposal](../experiments/danus/signed-runs/pocket-aperture-inward-material/receipt.json)
