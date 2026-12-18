# A spectral bound for opening a spheroidal pocket below its transverse dipole

Fix \(s>0\), \(b=4s\), and \(|p-c|=2s\). Put \(P=B_s(p)\), and for small \(t>0\) take the nominal free pocket
\[
 P_t=p+\operatorname{diag}(1-t,1-t,1-2t)B_s(0).
\]
Write \(\lambda_T(t)=\lambda_2^D(P_t)=\lambda_3^D(P_t)\) for its transverse dipole eigenvalue and \(\lambda_Z(t)=\lambda_4^D(P_t)\) for the axial dipole. They split with \(s^2(\lambda_Z-\lambda_T)\ge c t>0\) for some \(c>0\). Transverse equality is exact by rotations, and the positive separation follows, for example, by approaching this diagonal triple by pairwise distinct triples in the uniform divided-difference result of signed fact bd23fa85c8ae783a. Fix a separating sphere of radius \(R>s\) sufficiently close to \(s\), with \(R<|p-c|\).

Let \(C\) be a bounded smooth sound-soft solid with connected exterior and \(\overline C\subset B_R(p)\). Denote its aperture on the nominal pocket wall by \(W=\partial P_t\setminus\overline C\) and set \(a=|W|/s^2\). Let \(\Lambda_3\) be the third Dirichlet-wall, Neumann-outer eigenvalue of \(B_R(p)\setminus\overline C\). There are uniform \(M,a_0,t_0>0\) such that for \(a<a_0\), \(0<t<t_0\),
\[
  s^2\Lambda_3 \ \ge\ s^2\lambda_T-M a^{3/2}.                  \tag{1}
\]
If \(W\subset\overline B_{hs}(y)\), \(y\in\partial P_t\), \(0<h\le1\), one also has
\[
  s^2\Lambda_3 \ \ge\
       \min\{s^2\lambda_T-M h^2 a^{3/2},
                           s^2\lambda_Z-M a^{3/2}\}.          \tag{2}
\]
These estimates permit arbitrary asymmetric aperture and material geometry. The nominal pocket need not be free for the eigenvalue bounds alone.

## Proof of the spectral estimates

Scale and translate to \(s=1,p=0\); scaling restores the stated factors. Write \(S=\partial P_t\) and \(P^+=B_R\setminus\overline P_t\). The Dirichlet spectrum on \(P_t\) above its four lowest modes has a uniform gap above \(\lambda_T(t)\). The first eigenvalue of the form on \(P^+\) with zero inner trace and free outer trace also exceeds \(\lambda_T(t)\) by a fixed margin. Indeed at \(t=0\), along each radius Cauchy–Schwarz bounds \(|v(r)|^2\) by \((r-1)\int_1^R r^2|\partial_r v|^2dr\) for zero inner trace. Integrating gives the lower Rayleigh bound \(2/[R^2(R-1)^2]\). Choose \(R\) close enough and then use uniformly smooth pullbacks and min–max for small \(t\).

Enlarge the actual variational space of zero-extended \(H^1\) tests on \(B_R\) by dropping the material constraint except for requiring their common trace \(f\) on \(S\) to vanish off \(W\). Every actual test has this trace property. One proof uses \(H^1\) approximation by tests vanishing near \(\overline C\) and passes their traces on \(S\) in \(L^2\); the approximation follows from the zero trace on the smooth actual wall, and leaves the free outer boundary untouched. This includes tangencies between \(S\) and the actual wall.

For a test in the enlarged space, split its inner and outer restrictions as \(v_-=w_-+L_-f\) and \(v_+=w_++L_+f\), where \(w_\pm\) have zero trace on \(S\). The two lifts solve \((-\Delta+1)L_\pm f=0\) with trace \(f\), with homogeneous Neumann condition on the outer sphere for \(L_+\). Thus the splitting is orthogonal for the coercive form \(a_1(u,v)=\int(\nabla u\cdot\nabla v+uv)\). Put \(F=\|f\|_{H^{1/2}(S)}\). By the trace bound the sum of the two lift energies is at least \(c_1F^2\), uniformly. Also
\[
       \|L_\pm f\|_2\le C\|f\|_{L^2(S)}\le C a^{1/4}F .
\]
For the first inequality, solve the coercive adjoint problem for any \(L^2\) source, with zero Dirichlet data on \(S\) and, for the outer problem, homogeneous Neumann data on the separated outer boundary. Uniform \(H^2\) regularity bounds the normal derivative on \(S\) in \(L^2\); Green's formula gives the estimate by duality. The second inequality is Hölder on \(W\) and the uniform two-dimensional embedding \(H^{1/2}(S)\subset L^4(S)\). For a normalized low Dirichlet eigenfunction \(\phi_i\) of \(P_t\), orthogonality of the lift and the zero-trace function gives the sharper pairing
\[
  (\lambda_i+1)\langle L_-f,\phi_i\rangle
       =-\int_W f\,\partial_\nu\phi_i,\qquad
  |\langle L_-f,\phi_i\rangle|\le C a^{3/4}F .
\]
The bound uses \(\|f\|_{L^1(W)}\le a^{3/4}\|f\|_4\) and uniform smoothness of the modes in the fixed low cluster, from the smooth affine pullback and elliptic estimates.

Impose two homogeneous linear conditions on the test: \(w_-\) is orthogonal to the ground mode and to one transverse dipole. Write its remaining low part as \(w_L=u_T\phi_T+u_Z\phi_Z\), with the surviving transverse mode \(\phi_T\) and axial mode \(\phi_Z\), and call the higher part \(w_H\). Let \(E\) be in a fixed small positive interval about the ball dipole, or use any smaller nonnegative \(E\). In the shifted energy \(\int(|\nabla v|^2-E|v|^2)\), the shifted forms of \(w_H,w_+\) dominate a uniform multiple of their \(H^1\) squared norms by their spectral gaps. The cross terms with their lifts come only from the mass pairings, with factor \(-2(E+1)\), by coercive orthogonality. Young's inequality absorbs them at a cost \(O(a^{1/2}F^2)\), as is also the negative mass term of the two lifts. For small uniform \(a_0\), a fixed positive multiple of \(F^2\) remains. The two low cross terms cost at most \(C a^{3/4}F(|u_T|+|u_Z|)\). Completing squares against separate fixed portions of the remaining \(F^2\) yields the lower bound
\[
 (\lambda_T-E-Ca^{3/2})|u_T|^2+
    (\lambda_Z-E-Ca^{3/2})|u_Z|^2
\]
on the codimension-at-most-two subspace. Choose \(E=\lambda_T-Ca^{3/2}\). Its entire shifted energy is nonnegative, so min–max proves (1); the argument may reduce \(a_0,t_0\) to keep \(E>0\).

For (2), use one transverse direction as the discarded row so the surviving normalized transverse \(\phi_T\) has \(\partial_\nu\phi_T(y)=0\). This is possible because evaluation of the normal trace at one point on a real two-dimensional eigenspace is a scalar linear functional, including when identically zero. Uniform \(C^2\) regularity gives \(\sup_W|\partial_\nu\phi_T|\le C h\). Thus only the transverse low pairing improves by \(h\); its completed-square loss is \(C h^2 a^{3/2}\). The same proof with \(E\) the minimum in (2) gives the second estimate for any center \(y\).

## Measured separation in the below-doublet region

Assume now \(P_t\subset\mathbb R^3\setminus\overline C\), \(\overline C\subset B_{s+\epsilon}(p)\), and the smooth reference \(D\) is squeezed between \(B_{b-\epsilon}(c)\) and \(B_{b+\epsilon}(c)\). There are positive tolerances on \(\epsilon,t,a\) and a uniform positive lower bound on the full \(L^2(S^2)\) distance between their outgoing amplitudes for the same unit incident plane wave, throughout \(0<ks\le23/4\) and all incidence directions, under either below-doublet condition
\[
  s^2k^2\le s^2\lambda_T-M a^{3/2},
\quad\text{or, for a localized aperture,}\quad
  s^2k^2\le\min(s^2\lambda_T-M h^2a^{3/2},s^2\lambda_Z-Ma^{3/2}).
\]
If this failed, take simultaneous tolerances tending to zero and limiting frequency in the closed band. At zero, the shape-uniform static expansion in signed fact 816c26e730b01514 contradicts the capacity gap from the enclosing and inner balls. For a positive limit, the free pocket and outer confinement make \(\overline C\) approach a shrinking neighborhood of \(\partial P\). The two-phase pocket argument in signed fact 591ef14fdc9db36f forces multiplicity at least two in the limiting Dirichlet spectrum of \(P\); by the root bounds in signed fact 516fa3b54dee846f, the only such cluster in this band is its first dipole. At that limit signed fact db7db16ea224c2c7 requires \(\Lambda_3<k^2\) eventually on this fixed separating sphere, with its Robin coefficient set to zero. This contradicts (1) or (2). In particular, for a single cap of radius \(hs\), its area satisfies \(a\le C h^2\). The first sufficient detuning is of cubic order in \(h\). When \(h^3\) is at most a sufficiently small fixed multiple of \(t\), the axial term in (2) is above \(\lambda_T\), and transverse detuning of order \(h^5\) suffices. No symmetry of \(C\) is needed for the exact transverse trace cancellation.
