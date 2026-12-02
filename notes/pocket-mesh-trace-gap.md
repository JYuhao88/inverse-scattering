# A capacity condition on a shrinking mesh gives a measured gap

A layer of disconnected surface contacts can anchor a Dirichlet field even when the entire nominal wall lies in free space. The estimate needed to compare two real phases at a splitting eigenvalue is linear in the mesh spacing. We derive that estimate from the equation at the two faces of the layer.

Use the geometric conventions and unit of length of [the inward-deformation theorem](generic-pocket-splitting-all-bands.md). Let \(P\Subset E\) be smooth and connected with connected exterior. Take either the reference unit ball with its center outside \(\overline P\), or a smooth reference solid with connected exterior and a non-real-analytic boundary point. Choose a single inward normal velocity \(H\) which splits every multiple Dirichlet eigenvalue of \(P\) to first order. The cited proof constructs a dense residual set of such velocities. For each finite \(K>0\) and \(c_0>0\) there are \(\epsilon,t_0,\eta,\sigma>0\) with the following property. Let \(0<t<t_0\), let the smooth reference obstacle \(D\) lie between the inner and outer \(\epsilon\)-parallels of \(E\), and let the smooth comparison obstacle \(C\) satisfy \(\overline C\subset N_\epsilon(\overline P)\). Both physical solids and their exteriors are connected. Write \(S=\partial P_t\) for the normal graph of \(tH\) over \(\partial P\). Take a mesh scale \(\rho>0\) smaller than a fixed tubular chart radius. Assume that on a maximal intrinsically \(\rho\)-separated net \(\{y_i\}\) in \(S\),
\[
              \operatorname{cap}(\overline C\cap\overline B_\rho(y_i))
                            \ \ge\ c_0\rho \qquad\text{for each }i.            \tag{1}
\]
Here cap is Newtonian energy capacity in \(\mathbb R^3\), normalized in any one fixed convention. Define the inner core \(U_-\) by moving \(S\) inward normally by \(4\rho\), and \(J=\overline{U_-\cap\overline C}\). Let \(\gamma\) be the infimum of \(\int(|\nabla\chi|^2+\chi^2)\) over smooth cutoffs in the fixed large ball of the cited theorem, supported away from its boundary, with \(0\le\chi\le1\) and \(\chi=1\) near \(J\). Set \(\gamma=0\) if \(J\) is empty. If
\[
                                  \rho+\gamma\le\eta t,                         \tag{2}
\]
then for every \(0<k\le K\) and unit incidence \(d\),
\[
                       \|A_D(\cdot;k,d)-A_C(\cdot;k,d)\|_{L^2(S^2)}
                          \ \ge\ \sigma .
\]
The field is the physical sound-soft total for \(e^{ikd\cdot x}\) and the data are its full complex outgoing far field. No subset of \(S\) has to coincide with the actual material. The choice of \(H\) works for every finite band, with tolerances depending on the band.

## A linear trace estimate for physical solutions

Use the signed distance to \(S\), positive outward, to define the open strip \(A=\{|\operatorname{sdist}_S|<4\rho\}\) and its faces \(S_\pm\). Take a real Helmholtz field \(v\) on a fixed enclosing ball outside the smooth physical obstacle, zero on its boundary, extended by zero through it. Suppose its extended \(H^1\) norm on that ball is at most \(M\) and \(0<k\le K\). Write \(G=\int_A|\nabla v|^2\). All estimates below have constants uniform in the physical wall, the net, small \(t,\rho\), and the field with this bound. First,
\[
 \|v\|_{L^2(A)}^2\le C\rho^2G,\qquad
 \|v|_{S_-}\|_2^2+\|v|_{S_+}\|_2^2+\|v|_S\|_2^2\le C\rho G.                 \tag{3}
\]

For each site, take a surface coordinate disk of radius comparable to \(6\rho\), times the entire normal interval \((-4\rho,4\rho)\). The disks can be chosen in uniformly regular geodesic charts, so that these boxes cover the strip with bounded overlap, contain \(B_{2\rho}(y_i)\), and obey the scaled mean Poincaré inequality. Compactness and uniform tubular geometry give all these properties for small \(\rho\). Let \(m\) be the volume mean of \(v\) on one box. If \(m\ne0\), multiply \(2|m-v|/|m|\) by a cutoff equal to one on an open neighborhood of \(\overline B_\rho(y_i)\) and supported in \(B_{2\rho}(y_i)\) with derivative bounded by \(C/\rho\). The product, extended by zero, exceeds one near the compact material set because the physical zero extension is continuous there. Its energy is at most \(C|m|^{-2}\int_{\rm box}|\nabla v|^2\) by the box Poincaré inequality. It is a valid capacity test by smoothing with the strict margin. Equation (1) thus bounds \(\rho|m|^2\) by that gradient energy. The volume of the box is \(O(\rho^3)\), giving the first estimate of (3) after summation, including when \(m=0\). The one-dimensional trace inequality on each normal interval controls the face traces and the central trace by \(C(\rho^{-1}\int_A v^2+\rho G)\). All gradient integrals used here stay inside \(A\).

To improve the trace estimate, choose a fixed smooth cutoff \(\zeta=1\) on a neighborhood of the strip, vanishing near an enclosing sphere in the controlled ball, and set \(V=\zeta v\). On the physical exterior, in the weak Dirichlet formulation,
\[
 (-\Delta+1)V=F,\qquad
 F=(k^2+1)\zeta v-2\nabla\zeta\cdot\nabla v-(\Delta\zeta)v,\quad \|F\|_2\le C M.
\]
Extend \(F\) by zero in the physical obstacle. Let \(U_+\) be the region between \(S_+\) and the enclosing sphere. In each of \(U_\pm\), minimize \(a(w,w)=\int(|\nabla w|^2+w^2)\) among real \(H^1\) functions whose artificial boundary data equal those of \(V\), constrained to be zero almost everywhere in the actual solid. The class is closed, affine, and contains \(V\) on that side. Denote its unique minimizer by \(w_\pm\) and the prescribed face data by \(f_\pm=v|_{S_\pm}\) (the outer sphere data are zero). Minimality gives \(a(V,w_\pm)=a(w_\pm,w_\pm)\) on each side.

Here is the uniform lift bound
\[
                         \|w_\pm\|_{L^2(U_\pm)}\le C\|f_\pm\|_{L^2(S_\pm)}.    \tag{4}
\]
On the smooth *geometric* side solve the unconstrained coercive Dirichlet problem for the nonnegative lift \(b\) of the absolute boundary data. The positive parts \((w_\pm-b)_+,(-w_\pm-b)_+\) have homogeneous traces and vanish on the material. Testing the two variational equations gives \(|w_\pm|\le b\). For \(g\in L^2\) in the geometric side, solve \((-\Delta+1)z=g\) with homogeneous Dirichlet boundary conditions there. Uniform \(H^2\) regularity and the trace theorem give \(\|\partial_\nu z\|_{L^2(\partial U_\pm)}\le C\|g\|_2\); the sides are uniformly smooth pullbacks of fixed domains. Green's formula with \(b\) and duality give (4). The actual material may intersect either face, since all regularity estimates use the unconstrained geometric side.

Glue \(w_\pm\) on the two sides to \(v\) on the strip. The matching artificial traces give a global \(H^1_0\) test, zero in the smooth actual obstacle, hence admissible for the physical equation. The side contributions to the left are \(a(w_\pm,w_\pm)\ge0\). Since \(F=(k^2+1)v\) on the strip, (3) and (4) give
\[
 G\ \le\ k^2\|v\|_{L^2(A)}^2+CM(\|f_-\|_2+\|f_+\|_2)
       \ \le\ C K^2\rho^2G+C M\sqrt{\rho G}.
\]
Absorbing the first term and dividing by \(\sqrt G\) when \(G>0\) gives \(G\le C M^2\rho\). Inserting this in (3) gives all three trace norms at most \(C M\rho\).

## Applying the two phases on the inner face

If the separation failed, use simultaneous tolerances tending to zero to obtain a sequence with \(\rho+\gamma=o(t)\) and data discrepancy tending to zero. At \(k\to0\) the compact nesting gives the strict static capacity gap from the inward-deformation proof. At a positive limit, the same enclosing-sphere construction produces two real phases orthonormalized on a fixed ball, with uniformly bounded \(H^1\) norms. Their limits vanish outside \(\overline P\) by the punctured-ball continuation or the nonanalytic reference wall. On a compact subset of \(P\) tests eventually lie inside \(U_-\); the cutoffs of \(J\) remove the material at vanishing cost. Thus the limits are orthonormal Dirichlet eigenfunctions in the same full cluster of \(P\) at \(k_*^2\). This uses the separate outer confinement on \(C\).

For a normalized mode \(\phi_i\) of the corresponding cluster of \(U_-\), put \(M_i(\xi)=\int_{U_-}v_\xi\phi_i\) for a real linear combination \(v_\xi\) of the two phases. Test with \((1-\chi^2)\phi_i\) extended by zero through the artificial wall. The physical subharmonic bound and Caccioppoli estimate used in the [intrusion proof](pocket-aperture-inward-material.md#a-linear-capacity-error-for-arbitrary-inward-intrusion) bound the discarded volume terms by \(C\gamma|\xi|\). The remaining boundary term is the integral of \(v_\xi\partial_\nu\phi_i\) over \(S_-\). The uniform smoothness of the cluster modes bounds its normal derivative in \(L^2\); the trace estimate just proved yields
\[
                  |(k^2-\lambda_i(U_-))M_i(\xi)|\le C(\rho+\gamma)|\xi|.      \tag{5}
\]
Relative to \(P_t\) the parallel displacement is \(O(\rho)\) in each fixed smooth chart norm. Pulling back the Dirichlet and mass forms, min–max changes each eigenvalue in a fixed cluster by \(O(\rho)\). Since \(\rho=o(t)\), the levels retain their first-order separations \(\ge ct\). Compactness and orthonormality give a uniform lower bound on the least singular value of the phase-to-cluster mass matrix. For a unit phase killing the mass row nearest to \(k^2\), some other mass row is bounded below. Equation (5) thus puts at least two levels within \(o(t)\) of \(k^2\), a contradiction. The argument applies at arbitrary finite multiplicity.

The specific inputs from Danus fact `d25916aaab82a66b` are its construction of the residual splitting speeds, the capacity comparison at zero frequency, and the confinement and continuation of the physical phase limits. The enclosing-sphere normalization and uniform local energy estimate are given in the proof of fact `816c26e730b01514`. Confinement in the shrinking neighborhood of \(\overline P\) makes compact subsets outside \(\overline P\) free, and the cutoff cost tending to zero permits every compactly supported interior test. These steps only use those two assumptions. The proof below supplies its own strip trace bound in place of the small-opening estimate.

For the defect in (5), apply the cutoff calculation in signed fact `66174e70015ac2e2` to \(U_-\). The nonnegative four-dimensional lift \(e^{kz}|v(x)|\) is subharmonic locally after Dirichlet zero extension, giving a uniform \(L^\infty\) bound on the fixed cutoff ball from the normalized \(L^2\) bound on a larger ball. In the physical weak equation, test with \(\chi^2v\) to obtain \(\int\chi^2|\nabla v|^2\le2k^2\int\chi^2v^2+4\int v^2|\nabla\chi|^2\). In the defect \(\int_{U_-}(\nabla v\cdot\nabla(\chi^2\phi_i)-k^2v\chi^2\phi_i)\), pair \(\chi\nabla v\) with \(2\phi_i\nabla\chi\) and \(\chi\nabla\phi_i\) in turn. Cauchy–Schwarz and the uniform \(C^1\) bound on the modes give \(C\int(|\nabla\chi|^2+\chi^2)\) for a unit phase. Infimizing gives the claimed linear cost.

## A connected obstacle leaving the entire nominal wall free

For each sufficiently small \(t\), take \(\rho=t^2\) and a maximal \(\rho/4\)-separated net on \(S\). Move the net points a distance \(\rho/8\) along the outward normals and place disjoint balls of radius \(\rho/64\) there. Every ball \(B_\rho(y)\) centered anywhere on \(S\) contains one of these balls, by the net covering property. Its capacity is a fixed positive multiple of \(\rho\). Join the balls along a finite embedded tree in the open outer collar, retaining smaller concentric closed balls upon smoothing. To construct a tree, join each new ball by a simple arc to the existing tree, in the connected three-dimensional collar avoiding the other balls and previous arcs except at its endpoint. The balls sit a positive distance from the collar boundaries, and finitely many interior balls and one-dimensional arcs leave its complement path connected. Take disjoint thin edge tubes and smooth their attachments. The resulting regular neighborhood of the tree is a smooth topological ball with connected exterior. The surface \(S\) is connected for the bounded smooth pocket with connected exterior by separation of closed boundary components; alternatively take a ball as the explicit pocket. The entire obstacle stays a positive distance outside \(S\), with empty \(J\). Its outer confinement follows because the collar width is \(O(\rho)\). Then (1) and (2) hold for a fixed \(c_0>0\) and small \(t\). In this example the free portion of \(S\) has its full surface area, so the earlier small-opening assumptions do not apply.

At mesh scales comparable to the level splitting, (5) can accommodate two modes. A capacity deficit on some patches, equal first-order slopes, an analytic reference without a suitable continuation obstruction, and general crossing geometries also require other arguments.

[Native Danus review and archived proposal](../experiments/danus/signed-runs/pocket-mesh-trace-gap/receipt.json) · [Initial review requesting explicit fact references](../experiments/danus/signed-runs/pocket-mesh-trace-gap/original/verification.json) · [Lean energy and trace estimates](../InverseScattering/CapacityMeshBootstrap.lean)
