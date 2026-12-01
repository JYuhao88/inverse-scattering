# Axial transfer pressure from one measured scattering row

Let \(D\) be a bounded smooth sound-soft obstacle with connected exterior. Fix \(k>0\), an incident unit vector \(d\), and the outgoing convention \(u^{\rm sc}(r\omega)=r^{-1}e^{ikr}A(\omega)+O(r^{-2})\). Write \(g=\partial_\nu u\) for the total-field normal trace, with the normal pointing out of the obstacle. If \(D\) also has reflection symmetry in the equatorial plane normal to \(d\), place that plane at height zero and write \(E,O\) for the physical total fields for cosine and sine incidence. Put \(A=A_E+iA_O\) and \(g=g_E+i g_O\). The separate standing patterns are obtained by the even and odd projections of the one measured row, with the odd projection divided by \(i\).

## The translation identities

Let \(\kappa=k/(2\pi)\) and \(S=I+i\kappa F\) on ordinary surface measure. Write \(\langle\cdot,\cdot\rangle\) linear in its first argument. For an infinitesimal shape velocity \(V\), the mixed Green reciprocity and time-reversal identity give
\[
 \langle F'f,\mathcal C h\rangle
   =-\frac1{4\pi}\int_\Gamma V(Qf)(Qh),\qquad
 \langle F'f,Sh\rangle
   =-\frac1{4\pi}\int_\Gamma V(Qf)\overline{Qh}.
 \tag{1}
\]
Here \(Q\) maps incidence to the physical total Neumann trace and \(\mathcal C h(\omega)=\overline{h(-\omega)}\). The second identity uses \(Q=4\pi G^\dagger S\), where \(G\) is the outgoing exterior Dirichlet-to-far-field operator. Neither identity requires \(V\ge0\). They follow by applying reciprocal far-field evaluation to the outgoing shape derivative with Dirichlet datum \(-VQf\). For angular atoms, the paired derivative is smooth and the identities follow by smooth approximation of the incident measures. [Kirsch, domain derivative, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf#page=4) · [Bilinear swept identity](swept-neumann-traces.md#stationary-tests-and-running-time-reversal) · [Mixed reciprocity normalization](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel)

Translate \(D\) by \(sd\), so \(V=\nu_z=\nu\cdot d\). Write \(\mu=d\cdot\omega\). Translation multiplies the rows for incidence \(\pm d\) by \(e^{ik(\pm1-\mu)s}\). At \(s=0\) this gives
\[
 A'_E=-k A_O-ik\mu A_E,\qquad A'_O=k A_E-ik\mu A_O .
\]
Take \(f_E=(\delta_d+\delta_{-d})/2\) and \(f_O=(\delta_d-\delta_{-d})/(2i)\). Since \(\mathcal C f_O=f_O\) and \(A'_E\) is odd, \(\langle A'_E,f_O\rangle=iA'_E(d)\). Consequently the bilinear and Hermitian mixed pressures are
\[
 \begin{aligned}
 Q_{EO}&=\int_\Gamma\nu_z g_E g_O=-4\pi k\,A(-d),\\
 H_{EO}&=\int_\Gamma\nu_z g_E\overline{g_O}
   =Q_{EO}+2k^2\langle\mu A_E,A_O\rangle-2ik^2\|A_O\|^2 .
 \end{aligned}                                                     \tag{2}
\]
In the second line use \(Sf_O=f_O+i\kappa A_O\) in (1). In particular all four real mixed entries \(\int_\Gamma\nu_z\,\operatorname{Re/Im}(g_E)\operatorname{Re/Im}(g_O)\) are measured. With rows \((\operatorname{Re}g_E,\operatorname{Im}g_E)\) and columns \((\operatorname{Re}g_O,\operatorname{Im}g_O)\) their matrix is
\[
 \frac12\begin{pmatrix}
    \operatorname{Re}(H_{EO}+Q_{EO}) & \operatorname{Im}(Q_{EO}-H_{EO})\\
    \operatorname{Im}(Q_{EO}+H_{EO}) & \operatorname{Re}(H_{EO}-Q_{EO})
 \end{pmatrix}.
\]

The traveling pressure itself has an especially simple expression, valid even without reflection symmetry. With \(V=\nu\cdot v\) for any constant translation vector \(v\), use \(A'=ik(d-\omega)\cdot v\, A\) and \(S\delta_d=\delta_d+i\kappa A\) in (1). The atomic term vanishes at \(d\). Bilinear reciprocity at the backward direction yields the second identity:
\[
 \begin{aligned}
 \int_\Gamma (\nu\cdot v)|g|^2
   &=-2k^2\int_{S^2} ((d-\omega)\cdot v)|A(\omega)|^2\,d\omega,\\
 \int_\Gamma (\nu\cdot v)g^2
   &=-8\pi i k(d\cdot v) A(-d).
 \end{aligned}                                                     \tag{3}
\]
In the mirror case the first expression at \(v=d\) equals \(2\operatorname{Im}H_{EO}\). It is strictly negative because a nonzero plane wave has nonzero scattered amplitude and the weight \(1-\mu\) is positive except at one observation point. The signs use the outward **obstacle** normal. Rotation about the incident axis also leaves the incident atom fixed. If \(\mathcal R\) generates angular rotation in observation, rigid covariance gives \(A'=-\mathcal R A\), and the analogous real torque is \(-2k\operatorname{Re}\langle i\mathcal R A,A\rangle\). Axisymmetry makes that torque zero. Rotations changing the incident direction generally require an incident-direction derivative beyond this single row.

## An endpoint trace-distance test

Let \(D_i\Subset D_o\) be strict smooth nested coaxial mirror-symmetric walls, and write \(T=T_+\oplus T_-\) for the outer normal trace space of the Dirichlet shell eigenspace at \(k^2\), restricted to axisymmetric functions and separated into reflection parities. The physical axial trace lies in the axisymmetric subspace; projecting onto the unrestricted eigentrace space gives the same distance, as its orthogonal projection commutes with rotations. All norms in this section use outer surface area.

For any two shell eigenfunctions, apply the bilinear or sesquilinear Green identity to \(\partial_z v\) and the other eigenfunction. Both functions on which the derivative does not act have zero trace, and the differentiated value is \(\partial_z v=\nu_z\partial_\nu v\) on either wall. The resulting total shell boundary pressure is zero. Thus the outer mixed moment equals its inner counterpart with the *physical* inner normal, since the shell normal on the inner wall points in the opposite direction. At a match these two pressure matrices are the measured matrices (2) for their respective physical fields. Equality of the matrices then follows from equality of the far fields. To obtain an independent test, bound the pressure allowed by the shell normal trace space.

The multiplier \(M_{\nu_z}\) is real and odd. Define
\[
 \beta=\|P_{T_+}M_{\nu_z}P_{T_-}\|,\qquad
 \mathcal P=\max\left\{2k^2\int_{S^2}(1-\mu)|A|^2,\ 8\pi k\,|A(-d)|\right\},
\]
where \(A,g\) are the outer physical traveling data. The compression of \(M_{\nu_z}\) to \(T\) has zero diagonal parity blocks and norm \(\beta\). This follows by the off-diagonal adjoint block structure, or by bounding the two mixed pairings by \(\beta\|t_+\|\|t_-\|\). Consequently \(t\in T\) has both \(|\int\nu_z|t|^2|\le\beta\|t\|^2\) and \(|\int\nu_z t^2|\le\beta\|t\|^2\), since \(T\) is invariant under conjugation. Comparing \(g\) to \(t=P_Tg\) in each quadratic form, and using \(\|t\|\le\|g\|\), gives the fixed-frequency lower bound
\[
 \boxed{\qquad
 \operatorname{dist}(g,T)\ge
 \frac{[\,\mathcal P-\beta\|g\|^2\,]_+}{2\|\nu_z\|_\infty\|g\|}.
 \qquad}                                                         \tag{4}
\]
The observable \(\mathcal P\) is obtained from the actual single far-field row. The remaining inputs can be taken as certified upper bounds on the trace norm and the mixed shell compression. A positive numerator excludes a match by the shell Cauchy criterion. The same estimate applies using either of the two measured pressure values separately. [Shell equivalence](shell-matching.md) · [Lean off-diagonal and Hilbert residual estimates](../InverseScattering/AxialTransferPressure.lean)

## Vanishing compressed pressure in separable limits

For concentric spherical shells, \(\nu_z=\mu\) on the outer wall, and multiplication by \(\mu\) couples only adjacent angular degrees. Adjacent degrees cannot both satisfy the two-radius radial Dirichlet equation at the same \(k\). Indeed, for the spherical Hankel phases \(\theta_l\), the difference \(\theta_l-\theta_{l+1}\) has a continuous representative in \((0,\pi)\) by the adjacent Bessel Wronskian. Its derivative is strictly positive, since \(\theta_l'=1/(x^2|h_l^{(1)}(x)|^2)\) and the exact squared-Hankel coefficient formula increases strictly with \(l\). Thus its phase advance between two positive radii is strictly between zero and \(\pi\), whereas two Dirichlet conditions for each degree would make that advance an integer multiple of \(\pi\). It follows that \(\beta=0\) at every frequency, including shell resonances. For this class the strictly negative traveling pressure alone makes (4) positive. [NIST spherical adjacent Wronskian](https://dlmf.nist.gov/10.50.E3) · [Squared-Hankel coefficient comparison](scattering-path-spheres.md#exact-operator-actions)

The pressure test also separates the tuned large circular rings at actual exact double resonance in both parities. Use the [tuned coaxial family](exact-double-ring-tuning.md) with planar annulus seed on angular orders \(1,12\), and let the major radius \(R\to\infty\). More generally take a sequence of coaxial meridian sections converging smoothly to one concentric planar annulus, with \(k_R\to k_*>0\). The axisymmetric Dirichlet shell equation, gauged by \(\sqrt{2\pi(R+x)}\), is the planar equation with potential \(-1/[4(R+x)^2]\). On the walls, the same gauge transforms the normal trace by just that factor because Dirichlet values vanish. It identifies the weighted outer boundary norms and keeps the multiplier \(\nu_z\) unchanged.

We claim \(\beta_R\to0\). Outer traces normalized to boundary norm one have uniformly bounded gauged volume norm. Otherwise divide the associated modes by their volume norms. The resulting unit volume modes have outer normal trace tending to zero. Pull back to the fixed annulus. Uniform elliptic \(H^2\) bounds give strongly convergent subsequences in \(L^2\) and in outer normal trace \(L^2\), by compactness of \(H^{1/2}\) on the boundary. The limit is a unit Dirichlet annulus mode at \(k_*^2\) with zero outer normal trace, contradicting boundary Cauchy uniqueness. Thus all unit boundary traces are precompact and each limit is a corresponding planar eigentrace. The planar circular outer normal \(\nu_z=\sin\theta\) couples only adjacent meridian Fourier orders (including the zero order). At a planar annulus frequency adjacent angular orders cannot coexist, by the same phase argument using the cylindrical Wronskian and Nicholson's order monotonicity. Hence every limiting mixed pressure is zero. Choosing near-maximizing unit trace pairs proves the claim, with the zero-sector cases immediate. [NIST cylindrical Wronskian](https://dlmf.nist.gov/10.5.E2) · [Nicholson's integral](https://dlmf.nist.gov/10.9.E30) · [Planar angular gap and uniform trace compactness](uniform-ring-parity-trace-gap.md)

The physical outer trace has norm \(O(\sqrt R)\) by the planar boundary-field convergence and the surface area factor \(2\pi(R+x)\). The measured transport term satisfies \(\int(1-\mu)|A_R|^2\gtrsim R\). To see this use any compact polar interval in \((0,\pi)\) with nonzero limiting planar disk amplitude. The two stationary contributions to the large-ring field have squared norms whose weighted integral, divided by \(2\pi R\), tends to the integral of \((1-\cos\theta)\) times the sum of the two planar squared amplitudes. The cross term tends to zero by the oscillatory estimate on that interval, also if it contains \(\pi/2\). The limit is strictly positive by angular analyticity and nonzero scattering of the planar disk. [Planar physical Neumann trace convergence](double-ring-physical-traces.md#transferring-the-probes-and-the-lower-bound) · [Directional large-ring asymptotic](large-ring-directional-data.md)

Consequently \(\beta_R\|g_R\|^2=o(R)\), while the measured positive term in (4) is at least a positive constant times \(R\). This gives \(\operatorname{dist}(g_R,T_R)\gtrsim\sqrt R\), in particular along the exact double-tuning family. It is a combined traveling-trace test. It does not quantify the distance for every real quadrature separately. For general smooth nested pairs the mixed shell compression need not be small, so (4) remains a test on the given physical and spectral data.
