# Transverse flux separates both standing channels at exact double ring resonance

Consider the [exactly tuned ring family](exact-double-ring-tuning.md), with major radius \(R\to\infty\), mirror-symmetric coaxial walls, and limiting planar concentric annulus at \(k_*>0\) with angular orders \(1,12\). At the tuned \(k_R\to k_*\), each axisymmetric reflection parity has two real Dirichlet shell modes. For **each** physical standing incidence, cosine and sine, the distance of its complex outer Neumann trace to the complexified shell eigentrace space is bounded below by \(c\sqrt R\) for all sufficiently large \(R\). A separate test using just the geometry of the two walls and direct outgoing Dirichlet solves also rejects both parity planes at these frequencies.

## Transverse differentiation and a first-order wall form

Let \(D_+=\partial_x+i\partial_y\) in Cartesian coordinates transverse to the axis. Applied to an axisymmetric real Helmholtz field, \(D_+^m\) gives \(e^{im\varphi}\) times a real meridian coefficient. Indeed applying \(D_+\) to \(e^{ij\varphi}a(\rho,z)\) gives \(e^{i(j+1)\varphi}(\partial_\rho-j/\rho)a\). Take two real shell Dirichlet modes \(v,w\), and let \(f_m(v),h_m(v)\) be the radial coefficients of the value and outward normal derivative of \(D_+^m v\) on a wall. Define the real alternating form
\[
 K_m(v,w)=\int_\Gamma
              [f_m(v)h_m(w)-f_m(w)h_m(v)]\,dS .
\]
A sesquilinear Green identity for the differentiated fields makes this form equal on the two walls when each normal points out of its own obstacle. The shell's inner normal has the opposite orientation. For a physical standing total field \(u=v+iw\), \(D_+^m u\) is outgoing for \(m\ge1\), since the incident term depends only on height. Its far field is \((ik(\omega_x+i\omega_y))^m A(\omega)\). Therefore its outgoing flux on the outer wall is
\[
                 K_m(v,w)=k^{2m+1}\int_{S^2}(1-\mu^2)^m|A|^2\,dS,
                 \qquad \mu=\omega_z .                            \tag{1}
\]
Here \(v,w\) are the real and imaginary quadratures of the physical total field. At a putative match they restrict to shell modes. The flux sign uses \(\operatorname{Im}\int\overline{D_+^mu}\,\partial_\nu D_+^m u\).

For \(m=1\) the form can be evaluated from ordinary Neumann traces alone. On a meridian let \(s\) be oriented arclength, \(T\) the unit tangent, \(\nu\) the outward unit normal, and \(\nu_\rho,T_\rho\) their transverse components. For \(p=\partial_\nu v\) the differentiated value is \(f_1(v)=\nu_\rho p\). The mixed Hessian at the wall is \(\nabla^2v(T,\nu)=\partial_s p\) because \(v|_\Gamma=0\), and the normal Hessian is \(-(\operatorname{div}\nu)p\) by the Helmholtz equation. The vector \(e_\rho\) is constant when differentiated along the meridional normal. Thus
\[
 h_1(v)=T_\rho\,\partial_s p-\nu_\rho(\operatorname{div}\nu)p .
\]
The curvature term cancels in the alternating form. Suppressing the mode names and writing the form directly on traces gives
\[
 K_1(p,q)=\int_\Gamma \nu_\rho T_\rho(p\,\partial_s q-q\,\partial_s p)\,dS.
                                                               \tag{2}
\]
Changing the tangent orientation changes both \(T_\rho\) and \(\partial_s\) and leaves (2) unchanged.

## Quantitative rejection in each physical parity

Normalize surface area on invariant traces by \(dS/(2\pi R)=(1+x/R)\,ds\), where \(x=\rho-R\). Use tildes for norms and the form in this normalization. In each parity the shell traces have a smoothly convergent basis on the limiting outer planar circle, from the two tuned modes after shell pullback. Their normalized Gram matrices have nonsingular limits. Uniform Dirichlet regularity after pullback gives bounded \(H^1\) norms of normalized traces and convergence in \(H^1\), starting from the convergent spectral frames and gains of higher elliptic regularity. [Tuned spectral frames](exact-double-ring-tuning.md) · [Trace convergence on the tuned modes](double-ring-physical-traces.md#transferring-the-probes-and-the-lower-bound)

On the limiting circle, horizontal reflection \(x\mapsto-x\) makes the orders \(1\) and \(12\) have opposite reflection signs in each standing parity. The form \(K_1\) is invariant under that reflection, because it applies \(\partial_x\) twice, once in each factor. The limiting mixed entry is zero, and the diagonal entries are zero by alternation. Equivalently, \(\nu_\rho T_\rho=-\cos\theta\sin\theta\) on the circle, so (2) can couple distinct meridian orders only at difference two, or sum two. Neither condition holds here. The same calculation works at any planar concentric annulus resonance, since distinct resonant angular orders are at least three apart. It follows that the normalized form tends to zero on the tuned parity spaces, uniformly on pairs of vectors of bounded normalized \(L^2\) norm. [Planar angular-order gaps](uniform-ring-parity-trace-gap.md#a-uniform-high-frequency-planar-margin-and-angular-order-gaps)

For the physical standing fields, \(\widetilde K_1(p_R,q_R)\) instead tends to a strictly positive number in each parity. This can be shown without estimating polar caps or their angular integrals. Choose a fixed smooth meridian enclosing the limiting outer disk, separated from all outer walls. The physical ring standing fields on a neighborhood of this curve converge in \(C^2\) to their corresponding planar disk fields. The combined-field kernel estimate gives convergence in \(C^0\) there, and the gauged elliptic equation upgrades it to \(C^2\) on a smaller separated neighborhood. Estimate constants are uniform along the smoothly converging walls and their compact positive frequency range. The flux of \(D_+ u_R\) can be evaluated on the enclosing torus. Its coefficient and meridian normal derivative converge to those of \(\partial_x u_2\). Dividing its flux by \(2\pi R\) thus gives the planar flux of \(\partial_x u_2\), namely
\[
                k_*^3\int_{S^1}|\xi_x|^2 |A_2(\xi)|^2\,d\xi>0.     \tag{3}
\]
The planar standing pattern is nonzero, since a zero pattern would make the incident sine or cosine vanish on the disk's whole wall. It is analytic in angle and \(\xi_x\) vanishes only at two points. By (1), (3) gives the asserted lower bound of order \(R\) for the **3D weighted lateral power**, for each standing channel. The same argument gives an order \(R\) upper bound. No logarithmic loss is needed. [Separated ring layer and physical convergence](large-ring-kernel.md#operator-and-physical-trace-convergence) · [Flux on an enclosing torus](large-ring-directional-data.md#total-energy-and-the-polar-caps)

The normalized \(H^1\) norms of \(p_R,q_R\) on the actual outer meridian are bounded. For this upgrade of the physical Neumann trace convergence, use the fixed close enclosing meridian as outer data, the uniform Dirichlet spectral gap of the thin exterior collars, and the normalized uniformly elliptic equations. Higher regularity of the separated data and the smooth chart gives \(H^3\) of the field on the collar and therefore \(H^1\) of its normal derivative on the actual wall. The same bound holds for the \(L^2\) projections \(t_R,s_R\) of \(p_R,q_R\) on the parity eigentrace space by the bounded normalized Gram inverse and its uniform \(H^1\) basis. In (2), integration by parts on the closed meridian moves the derivative off the difference in either slot. With the derivative of the smooth coefficient \( (1+x/R)\nu_\rho T_\rho\) uniformly bounded, this gives
\[
 |\widetilde K_1(p_R,q_R)-\widetilde K_1(t_R,s_R)|
     \le C(\|p_R-t_R\|_{\rm norm}+\|q_R-s_R\|_{\rm norm}).
\]
The left side stays strictly positive by (3) and the zero limiting shell form. The trace-space projection commutes with conjugation, so the sum on the right is at most \(\sqrt2\) times the normalized complex distance. Restoring the factor \(\sqrt{2\pi R}\) proves the claimed order \(\sqrt R\) for the physical trace residual in either standing parity. [Thin exterior collar estimates](double-ring-physical-traces.md#transferring-the-probes-and-the-lower-bound)

## An incidence-independent determinant test

At fixed \(R,k\) and in one real shell parity plane, let \(G_1 a\) be the outgoing amplitude with prescribed outer value \(e^{i\varphi}a\), and define a positive real form on that plane by
\[
 B(v,w)=k\operatorname{Re}\langle G_1 f_1(v),G_1 f_1(w)\rangle_{S^2}.
\]
In this definition the inner product may be taken linear in its first argument. The far-field pairing itself is real for real meridian data \(a,b\) in the fixed azimuthal channel. To check this, write \(\Lambda_1\) for the outgoing Dirichlet-to-Neumann map on coefficient functions. Bilinear Green reciprocity applied to \(+1\) and \(-1\) azimuthal fields gives \(\int a\Lambda_1 b=\int b\Lambda_1 a\), since azimuthal reflection identifies the two coefficient maps. The sesquilinear flux identity then shows that \(k\langle G_1a,G_1b\rangle\) for real \(a,b\) is the imaginary part of this symmetric scalar boundary pairing and is real. Without this azimuthal reciprocity, dropping the imaginary off-diagonal of the outgoing Gram matrix would not be justified. [Bilinear and outgoing Green reciprocity](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel)

If a physical standing pair matches, its real quadratures \(v,w\) must be independent, since otherwise \(K_1(v,w)=0\), contrary to (1). Hence they are a basis of the exact double plane. Their outgoing differentiated field has boundary value \(f_1(v)+i f_1(w)\) in coefficient notation, so the reality just proved gives \(K_1(v,w)=B(v,v)+B(w,w)\). The arithmetic–geometric mean and positivity imply
\[
                 |K_1(v,w)|\ \ge\ 2\sqrt{\det(B_{v,w})}.             \tag{4}
\]
The quotient \(|K_1(v,w)|/\sqrt{\det B_{v,w}}\) is independent of the chosen real basis when the determinant is positive, since the numerator scales by the magnitude of its change-of-basis determinant and so does the denominator. Thus any geometric choice of basis may be used to reject (4).

For the tuned rings, \(B_R/(2\pi R)\) converges in a fixed normalized shell basis to the positive definite planar outgoing Gram matrix with Dirichlet inputs \(\nu_x t_j\), where \(t_j\) are the seed traces. The required large-ring convergence in azimuthal order one follows directly from the meridian kernel proof. The azimuthal integration for coefficient one inserts \(\cos\varphi=1-2(t/L)^2\) in the kernel integral. With \(u=t/L\), its weight \((1-2u^2)(1-u^2)^{-1/2}\) differs from one by \(O(u^2)\) near zero, with derivative \(O(u)\). At \(u=1\) it and its derivative have the same bounds as the original weight. The three kernel estimates for the integral, its separation derivative, and its \(L\)-derivative therefore still hold: the initial interval uses the same \(O(t^2/L^2)\) correction, and the final interval uses the same \((L-t)^{-1/2}\) integrable singularity. In the \(L\)-derivative first change variables to the fixed unit interval, where the new weight is independent of \(L\). Combined-field inversion gives convergence of the outgoing solutions on a separated enclosing meridian. The order-one gauged equation has the added potential \(-3/[4(R+x)^2]\) in the Helmholtz operator, so interior regularity gives normal trace convergence there. Evaluate each outgoing flux on this enclosing torus and use real polarization for the mixed Gram entries. [Uniform azimuthal kernel estimates](large-ring-kernel.md#three-estimates-uniform-down-to-small-meridian-separation)

On the seed circle \(\nu_x=\cos\theta\), so multiplication by \(\nu_x\) is injective on the continuous two-dimensional trace span. The planar far-field operator for the outgoing Dirichlet problem is injective by Rellich and continuation. This makes the limiting real Gram matrix positive definite. Consequently \(\sqrt{\det B_R}\asymp R\) in the chosen basis, whereas \(K_{1,R}=o(R)\). Inequality (4) fails in both exact double planes for all sufficiently large \(R\). This test uses the endpoint shell geometry and outgoing transfer of only two wall inputs per parity. The preceding physical trace bound uses the single measured standing pattern instead.
