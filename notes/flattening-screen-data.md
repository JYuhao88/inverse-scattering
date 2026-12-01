# Odd far-field data vanish uniformly for flattening sound-soft obstacles

Let \(S(x',z)=(x',-z)\), let \(K\) be a fixed closed disk in \(z=0\), and fix a compact positive frequency band \(J\subset(0,\infty)\). For some \(\delta_0,C>0\), every bounded smooth sound-soft obstacle \(D\) with connected exterior and \(\overline D\subset K_\delta=\{x:\operatorname{dist}(x,K)\le\delta\}\), \(0<\delta<\delta_0\), has
\[
     \left|A_D(\omega;k,d)-A_D(S\omega;k,d)\right|
                        \le C\sqrt\delta\, |\omega_z|
                 \quad(k\in J,\ d,\omega\in S^2).
                                                                    \tag{1}
\]
The normalization is \(u_D^s(x)=e^{ik|x|}A_D(\widehat x;k,d)/|x|+O(|x|^{-2})\). There is no shape, topology or curvature bound on the varying walls other than the stated smoothness and connected exterior. In particular the comparison need not be convex or symmetric, or contain any part of \(K\).

For any fixed mirror-symmetric smooth nonempty solid and axial incidence, the odd observation part of its physical data is nonzero at every \(k>0\). Consequently no sequence of arbitrary smooth comparison solids in shrinking neighborhoods of the oblate focal disk has far fields converging to the oblate reference data, even coefficient by coefficient in spherical harmonics. This assertion holds at arbitrary fixed positive frequency and also along convergent sequences of frequencies in \(J\). It does not invoke a prescribed boundary condition on a limiting screen.

## A shape-independent local energy bound near the disk

Choose a ball \(B_R\) containing the disk and its small closed neighborhoods with positive clearance. Write \(I=e^{ikd\cdot x}\) and let \(U_D\) be the total field on the exterior extended by zero into \(D\). It belongs to \(H^1(B_R)\) by the zero Dirichlet trace and smoothness of each individual obstacle. For any test \(v\in H^1(B_R)\) vanishing almost everywhere in \(D\), the weak equation is
\[
 \int_{B_R}(\nabla U_D\cdot\nabla\bar v-k^2 U_D\bar v)
     -\langle T_k\gamma U_D,\gamma v\rangle
 =\langle\partial_r I-T_k\gamma I,\gamma v\rangle .                \tag{2}
\]
Here \(\gamma\) is the trace on \(\partial B_R\), and \(T_k\) is the exact outgoing spherical Dirichlet-to-Neumann map for the scattered field. The right side is bounded uniformly on \(J\times S^2\).

For completeness, \(T_k\) is diagonal in spherical harmonics, with eigenvalues
\[
 t_\ell(k)=k\,\frac{(h_\ell^{(1)})'(kR)}{h_\ell^{(1)}(kR)} .
\]
For real \(k>0\), its real parts are between \(-(\ell+1)/R\) and \(-1/R\) by logarithmic differentiation of the positive-coefficient formula for \(|h_\ell^{(1)}|^2\). The Wronskian gives \(\operatorname{Im}t_\ell(k)>0\) for each \(\ell\), and this quantity is at most \(k\) by the same modulus formula. Thus \(T_k:H^{1/2}\to H^{-1/2}\) is uniformly bounded on the band, has nonpositive real quadratic-form part, and its adjoint applied to each fixed trace varies continuously by finite spherical harmonic truncation. [Squared modulus, NIST DLMF 10.49.18](https://dlmf.nist.gov/10.49.E18) · [Spherical Wronskian, NIST DLMF §10.50](https://dlmf.nist.gov/10.50)

Suppose the claimed uniform \(H^1\) bound as \(\delta\downarrow0\) fails. Choose \(\delta_j\to0\) and a sequence of fields with norms \(N_j\to\infty\), and take \(k_j\to k_*\in J\). Normalize by \(N_j\) to get \(w_j=U_{D_j}/N_j\). Extract a weak \(H^1\), strong \(L^2\) limit \(w\) on the fixed ball. Test (2) with \(w_j\) after normalization. Taking imaginary parts shows
\[
                    \operatorname{Im}\langle T_{k_j}\gamma w_j,\gamma w_j\rangle\to0 .
\]
The contribution of every fixed harmonic is nonnegative, and its diagonal multiplier tends to a strictly positive imaginary part at \(k_*>0\). Weak trace convergence therefore gives every spherical harmonic coefficient of \(\gamma w\) equal to zero.

Every smooth test compactly supported away from \(K\), including arbitrary tests in the fixed outer collar of \(\partial B_R\), is admissible for all large \(j\). Pass (2) to the limit there using the strong adjoint continuity on fixed test traces. The limit solves Helmholtz on \(B_R\setminus K\), and the weak outer normal derivative is \(T_{k_*}\gamma w=0\). Extend \(w\) by zero across the outer sphere in a collar. The zero trace and zero weak normal derivative give a weak homogeneous Helmholtz solution there. Unique continuation from the zero exterior collar, and connectedness of a ball minus an interior planar disk, give \(w=0\) throughout \(B_R\setminus K\). Since the disk has volume zero, \(w=0\) almost everywhere. The real part of (2) now bounds \(\|\nabla w_j\|_2^2\) by \(k_j^2\|w_j\|_2^2+O(N_j^{-1})\), which tends to zero. This contradicts unit \(H^1\) norm. The argument proves the existence of a uniform bound on a sufficiently small neighborhood, without using information about the behavior of the traces on the collapsing walls.

## The thin-support estimate

Write \(\widetilde u_D^s=U_D-I\) in \(B_R\), and extend it by the original outgoing scattered field outside. Its source \(f_D=(-\Delta-k^2)\widetilde u_D^s\) is supported on \(\partial D\), since \(U_D-I=-I\) inside \(D\) and the equation holds away from the wall on each side. Its \(H^{-1}(B_R)\) norm, dual to \(H^1_0(B_R)\), is uniformly bounded by the local \(H^1\) bound just proved and the bounded incident fields. The outgoing Green representation with this compact distributional source gives
\[
          4\pi A_D(\omega;k,d)=\langle f_D,e^{-ik\omega\cdot x}\rangle .
\]
The pairing here is bilinear and may use any test cutoff equal to one near the source. For instance, convolve the compact source with the outgoing fundamental solution, subtract this expression from \(\widetilde u_D^s\), and apply uniqueness for an entire outgoing solution. In the far zone the kernel expansion, with one derivative in the source coordinate on a fixed neighborhood of the support, gives the displayed coefficient in the \(H^{-1},H^1\) pairing.

For the observation difference take
\[
    \varphi_\omega(x)=e^{-ik\omega\cdot x}-e^{-ikS\omega\cdot x}
          =-2i e^{-ik\omega'\cdot x'}\sin(k\omega_z z).
\]
Let \(\zeta_\delta(x)=\chi(z/\delta)\eta(x')\) with \(\chi=1\) near \([-1,1]\), supported in \((-2,2)\), and \(\eta=1\) on a fixed horizontal neighborhood of \(K_{\delta_0}\). Choose the larger ball and the cutoffs so this product has compact support in \(B_R\). The source pairing of \(\varphi_\omega\) equals that of \(\zeta_\delta\varphi_\omega\). On the support, \(|\varphi_\omega|\le C\delta|\omega_z|\) and \(|\nabla\varphi_\omega|\le C|\omega_z|\), uniformly on the frequency band. The \(O(\delta^{-1})\) term in \(\nabla\zeta_\delta\) is multiplied by \(\varphi_\omega=O(\delta|\omega_z|)\). Because the support has volume \(O(\delta)\), the \(H^1\) norm of the cut-off difference is \(O(\sqrt\delta|\omega_z|)\). This proves (1). Equivalently, any weak \(H^1\) screen limit has zero odd source: the odd part is Helmholtz in the upper half-space and has zero common trace in the plane, so the odd reflection solves Helmholtz across it. An entire outgoing odd scattered field is zero. The quantitative argument establishes the observation bound directly.

## Applying the bound to oblate reference data

For a mirror-invariant reference solid and \(d=e_z\), uniqueness of the forward problem gives \(A_O(S\omega;k,e_z)=A_O(\omega;k,-e_z)\). By linearity the difference of these two patterns is \(2i\) times the far field for the real incidence \(\sin(kz)\). That pattern is nonzero: if it vanished, Rellich would make the scattered field zero, and \(\sin(kz)\) would then vanish on the entire wall. A bounded nonempty open solid has a nonempty horizontal interior slice at some nonnodal height, and the boundary of that bounded planar slice contains a wall point at that height. This is a contradiction. The same argument works for oblique incidence with \(d_z\ne0\): the odd standing input is then \(e^{ik d'\cdot x'}\sin(kd_z z)\), with the same discrete nodal-height property. In particular no spheroidal expansion is needed and the result applies for every positive eccentricity of an oblate reference, taking \(K\) to be its focal disk.

At a fixed frequency one odd spherical harmonic coefficient of the reference is nonzero. All odd coefficients of a flattening comparison go to zero by (1). If the frequencies converge to a positive \(k_*\), the same coefficient remains bounded away from zero for the reference by continuous dependence. On a compact positive band, a finite set of odd harmonic coefficients suffices by continuity and a finite frequency subcover. In particular this obstruction also applies to convergence in any weighted harmonic data metric that implies convergence of each fixed coefficient. The estimate establishes a bandwise positive measured gap for all sufficiently thin comparisons, with no assumption on their solid or shell eigenvalue multiplicities.

## Local energy at a limiting screen and a horizontal-incidence cutoff

The local energy identity gives a constraint even when the reference has zero odd far field. Suppose \(\delta_j\to0\), \(k_j\to k>0\), \(d_j\to d\), and the far fields of the smooth \(D_j\subset K_{\delta_j}\) converge coefficient by coefficient to those of a fixed reference. Write \(U_j\) for the zero-extended totals. By the uniform \(H^1\) estimate and compactness, a subsequence has a weak \(H^1\), strong \(L^2\) limit \(U_*\) on a common ball. On a separated enclosing annulus, elliptic estimates give convergence of the fields and their first derivatives on compact subannuli. The outgoing representation on a fixed sphere gives an outgoing limit beyond the ball, whose far field is the prescribed coefficientwise limit. Thus Rellich and continuation identify \(U_*\) with the continued reference wherever that continuation is available off \(K\) on a connected region reached from infinity. For an oblate reference take \(K\) to be the focal disk and use its [global continuation off the disk](spheroidal-oblique-projection.md#complex-meridian-growth-of-the-reference-field).

Use a real test cutoff \(\phi\in C_c^\infty(B_R)\). The function \(\phi U_j\) is an admissible zero-Dirichlet test, and
\[
 \int\phi\bigl(|\nabla U_j|^2-k_j^2|U_j|^2\bigr)
             +\int\overline{U_j}\nabla U_j\cdot\nabla\phi=0 .
\]
The last integral passes to the limit by strong \(L^2\) and weak \(H^1\) convergence. Taking the imaginary part preserves equality. Taking the real part for \(\phi\ge0\) and using weak lower semicontinuity of \(\|\sqrt\phi\,\nabla U_j\|_2^2\) gives
\[
 \operatorname{Im}\mathcal B(U_*,\phi U_*)=0,\qquad
 \operatorname{Re}\mathcal B(U_*,\phi U_*)\le0\quad(\phi\ge0),\qquad
 \mathcal B(u,v)=\int(\nabla u\cdot\nabla\bar v-k^2u\bar v).
                                                                    \tag{3}
\]
The real inequality also holds with \(U_*\) replaced by any real quadrature \(f=\Re(e^{-i\theta}U_*)\): apply the same test to that real quadrature of each \(U_j\). These are inequalities for the actual limit, with no assumed small-scale boundary model or assertion of strong energy convergence.

On a relatively open patch of the disk where the two half-space restrictions of \(U_*\) are smooth up to the plane, let \(U_{\rm tr}\) be the common \(H^1\) trace and \(J_*=\partial_z U_*^+-\partial_z U_*^-\) the normal derivative jump. Local integration by parts on the two sides gives \(\mathcal B(U_*,\phi U_*)=-\int\phi\,\overline{U_{\rm tr}}J_*\). Hence (3) implies pointwise
\[
       \operatorname{Im}(\overline{U_{\rm tr}}J_*)=0,\qquad
       \operatorname{Re}(\overline{U_{\rm tr}}J_*)\ge0.               \tag{4}
\]
Where \(U_{\rm tr}\ne0\), this says \(J_*=\beta U_{\rm tr}\) for real \(\beta\ge0\). At a zero of \(U_{\rm tr}\) the product formulation remains valid and does not prescribe \(J_*\). The argument is local away from the rim and makes no claim about a pointwise density at the rim. At fixed reference parameters a violation at any smooth patch point excludes coefficientwise convergence by the limiting argument above.

For a horizontally illuminated oblate reference \(E\), reflection makes its continuation even in \(z\). On the open disk in oblate coordinates \((\xi,\eta,\varphi)\), use the upper representative \(\xi=0,\eta>0\). In this notation \(U_{\rm tr}=U(0,\eta,\varphi)\) and \(J_*=\frac{2}{c\eta}U_\xi(0,\eta,\varphi)\), where \(c\) is the focal radius. Thus the two tests (4) are explicit angular tests on the endpoint value and the regular radial derivative, using the normally convergent spheroidal expansion. [Oblate endpoint regularity](convex-comparisons-near-spheroids.md#oblate-limits-of-empty-interior)

In addition, a flattening limit of horizontally illuminated oblate data must satisfy the strict threshold
\[
                        k^2>\lambda_{2,+}^{D}(E),                 \tag{5}
\]
where \(\lambda_{2,+}^{D}\) is the second Dirichlet eigenvalue, counting multiplicity, of the solid in the subspace even in \(z\). No conclusion about odd data is required for this test.

To verify (5), first note that \(U_*\) agrees with the continued reference off the disk and is \(H^1\) by hypothesis of a realized limit. Each real quadrature \(f\) on \(E\) is even and lies in \(H^1_0(E)\), by the classical zero reference trace in a collar of the smooth wall. For \(0\le\phi\le1\) compactly supported in \(E\) and equal to one near the whole disk, testing the homogeneous equation with \((1-\phi)f\), supported away from the disk, shows
\[
           \int_E(|\nabla f|^2-k^2 f^2)=\mathcal B(f,\phi f)\le0 .
\]
This uses (3) for the real quadrature and avoids an edge integration by parts at the disk rim.

In fact this inequality is strict for every nonzero real phase combination of the two quadratures. To see this, neither the upper trace of any such combination nor the derivative \(U_\xi(0,\cdot)\) can vanish identically on an open angular patch. An identity on a patch extends over the angular sphere by analyticity. In the first case it gives radial Dirichlet conditions at both \(\xi=0\) and the wall \(\xi=b\); in the second it gives Neumann at zero and Dirichlet at \(b\). In either case the positive high-mode radial potential on \([0,b]\) gives zero high modes by integration of the radial equation. Their vanishing propagates to all exterior radii. This contradicts the incident oscillations on large spheroidal slices: the scattered field there is \(o(1)\), while any nonzero real traveling quadrature has nonvanishing limiting \(L^2(S^2)\) norm and tends weakly to zero by Riemann–Lebesgue. The same holds for the complex traveling field in the second case. A fixed finite angular span is therefore impossible. [Radial energy gap and oscillatory angular profiles](spheroidal-oblique-projection.md#smooth-wall-patches-and-the-comparison)

It follows that \(U_{\rm tr}\) and \(J_*\) are simultaneously nonzero on a nonempty open subdisk. If (4) holds, \(\beta>0\) there. Every nonzero real quadrature is nonzero somewhere in that subdisk by the preceding trace argument, so choose a nonnegative smooth local cutoff \(\phi_1\le\phi\) supported by such a smooth patch with \(\mathcal B(f,\phi_1 f)=-\int\phi_1\beta f^2<0\). For the remainder \(\phi-\phi_1\) use (3), obtaining strict negativity for the full solid form. The two real quadratures are linearly independent in \(E\) by continuation and the nonzero incident sine and cosine phases at infinity. Their two-dimensional span is in the even Dirichlet space and the form is negative definite there. The min–max principle then gives (5), including exclusion at equality. The argument does not claim a violation of (4) above this threshold for every horizontal frequency.
