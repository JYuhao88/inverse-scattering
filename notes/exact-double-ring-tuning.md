# Smooth nested tori with exact double resonance in both axial parities

For every sufficiently large major radius \(R\), there exist a circular inner meridian, a noncircular real-analytic outer meridian, and a positive wavenumber \(k_R\) such that the following hold. Their revolutions are strictly nested smooth solid tori, both invariant under reflection in \(z=0\). In the **axisymmetric** subspace, the Dirichlet shell eigenvalue \(k_R^2\) has real multiplicity exactly two in each mirror parity. The physical tori have different complex far fields for the single incident plane wave \(e^{ik_R z}\). Other azimuthal sectors of the three-dimensional shell are unrestricted.

## The transverse planar crossing

Write \((x,z)=(r\cos\theta,r\sin\theta)\), and let \(\lambda_{m,n}(t)\) be the \(n\)-th Dirichlet radial eigenvalue of meridian degree \(m\) on \(t<r<1\). This degree is separate from the azimuthal degree around the major axis. The starting crossing is
\[
 t_*\in(1/2,3/4),\qquad
 \lambda_{1,2}(t_*)=\lambda_{12,1}(t_*)=\lambda_*.
 \tag{1}
\]
The radial operator after multiplying by \(\sqrt r\) is \(-\partial_r^2+(m^2-\tfrac14)r^{-2}\). At \(t=1/2\), interval min–max gives \(\lambda_{1,2}\le16\pi^2+3<4\pi^2+\tfrac{575}{4}\le\lambda_{12,1}\). At \(t=3/4\) it gives \(\lambda_{1,2}\ge64\pi^2+\tfrac34>16\pi^2+\tfrac{2300}{9}\ge\lambda_{12,1}\). These strict inequalities follow from \(9<\pi^2<10\).

For transversality set \(s=t/(1-t)\) and \(\eta=(r-t)/(1-t)\in(0,1)\). Then \(\nu_{m,n}=(1-t)^2\lambda_{m,n}\) comes from \(-\partial_\eta^2+(m^2-\tfrac14)(s+\eta)^{-2}\). Differentiating the simple normalized radial eigenmodes gives
\[
 (\nu_{1,2}-\nu_{12,1})'(s)\ \ge\
 2\left(\frac{575/4}{(s+1)^3}-\frac{3/4}{s^3}\right)>0
 \qquad (1\le s\le3).
\]
Thus (1) is unique in that interval, with \(\partial_t(\lambda_{1,2}-\lambda_{12,1})(t_*)>0\).

For each radial index the eigenvalues strictly increase in \(m\). To exclude radial indices \(n\ge3\) at the crossing, take the third radial Dirichlet eigenfunction \(u\) of degree zero. Its derivative has exactly one zero in each of the three nodal intervals, by Rolle's theorem and \((ru')'=-\lambda_{0,3}ru\). Between the first and third derivative zeros, \(u'\) is a degree-one second Dirichlet eigenfunction. Strict one-dimensional domain monotonicity gives \(\lambda_{0,3}(t)>\lambda_{1,2}(t)\). Strictness follows from zero extension and unique continuation in the equality case of min–max. For each \(m>0\) there is a cosine mode and a sine mode, respectively even and odd in \(z\). It follows that (1) is isolated, with a two-dimensional cluster in each parity. [Planar crossing detailed proof](annulus-double-crossing.md)

## The physical gauge and exact spectral blocks

Put \(\epsilon=1/R\). For \(t\) near \(t_*\) and \(p=(p_2,p_{24},p_{11},p_{13})\) small, take the planar shell
\[
 \Omega(t,p)=\{(r,\theta):t<r<1+h_p(\theta)\},\qquad
 h_p=p_2\cos2\theta+p_{24}\cos24\theta+p_{11}\cos11\theta+p_{13}\cos13\theta .
\]
Cylindrical radius \(R+x\) is positive on both disks for large \(R\). The shell Dirichlet operator on azimuthally invariant three-dimensional fields is unitarily equivalent, up to the norm factor \(2\pi\), to
\[
 L(t,p,\epsilon)=-\Delta_{x,z}-\frac{\epsilon^2}{4(1+\epsilon x)^2}
 \quad\text{on }L^2(\Omega(t,p)).
 \tag{2}
\]
Indeed the volume density is \(2\pi(R+x)\,dx\,dz\), and multiplication by \(\sqrt{R+x}\) conjugates \(-\Delta_{x,z}-(R+x)^{-1}\partial_x\) to (2) and preserves the Dirichlet condition. The potential and all perturbations preserve \(z\)-reflection.

Pull (2) back to the fixed annulus \(t_*<r<1\) by the map affine in radius from \(t\) to \(1+h_p(\theta)\) at fixed angle. Include the positive square root of its area Jacobian. The result is a real-analytic operator family on the common domain \(H^2\cap H^1_0\), selfadjoint for real parameters, with fixed parity spaces. In each parity a contour resolvent integral around (1) defines a real-analytic rank-two Riesz projection. The contour stays in the resolvent set by a uniform Neumann-series estimate for the operator difference from \(H^2\) to \(L^2\). Project the two unperturbed planar modes at the same nearby \(t\) onto this cluster and orthonormalize with the positive Gram inverse square root. The unperturbed radial modes depend analytically on \(t\) by simple one-dimensional projections, with signs fixed near \(t_*\). Their resulting real orthonormal frames are analytic, and the compressed operators \(M^+\), \(M^-\) are real symmetric \(2\times2\) matrices. At \(p=\epsilon=0\) each is \(\mathrm{diag}(\lambda_{1,2}(t),\lambda_{12,1}(t))\). At all nearby parameters the eigenvalues of each block are exactly the shell eigenvalues in its parity inside the contour. [Kato, analytic spectral projections, Chapter VII §1](https://www.maths.ed.ac.uk/~v1ranick/papers/kato1.pdf)

## Five equations with independent controls

Set the following five quantities equal to zero:
\[
 F=(M^+_{11}-M^-_{11},\,M^+_{22}-M^-_{22},\,
                    M^+_{12},\,M^-_{12},\,M^+_{11}-M^+_{22}).
 \tag{3}
\]
For the common-domain estimate, use the fixed graph norm on \(V=H^2\cap H^1_0\) of the reference annulus. The radial pullback is a smooth diffeomorphism whose Jacobian stays bounded away from zero. Its coefficients and the unitary square-root Jacobian factors, including their needed spatial derivatives, are analytic in the finite parameters. Thus the conjugated differential expressions differ by a norm-small analytic map \(B:V\to L^2\); Dirichlet boundary conditions give exactly \(V\) as the operator domain by elliptic regularity. On a fixed compact contour in the reference resolvent set, the selfadjoint spectral bound in \(L^2\) and the Dirichlet estimate \(\|v\|_{H^2}\le C(\|H_0v\|_2+\|v\|_2)\) give a uniform \(L^2\to V\) bound on \(Q_0(\zeta)=(H_0-\zeta)^{-1}\). Consequently \(Q_0(\zeta)(I+B Q_0(\zeta))^{-1}\) is analytic by a uniformly convergent Neumann series on the same contour. Its integral gives norm-continuous projections; projections less than one apart in operator norm have the same rank. This also proves convergence of the transported modes in the graph norm.

Vanishing of the five entries in (3) makes both blocks the same scalar matrix. At the base point the block derivative in an outer wall direction \(h\) is
\[
 \dot M_{ab}=-\int_0^{2\pi} h(\theta)
             (\partial_r\phi_a)(1,\theta)(\partial_r\phi_b)(1,\theta)\,d\theta .
 \tag{4}
\]
To obtain (4), differentiate the energy of the orthonormal frame in the moving domain. The boundary value of each Eulerian derivative is \(-h\partial_\nu\phi_a\) on the outer wall and zero on the fixed inner wall. Integrating the two differentiated gradient terms by parts produces twice the signed boundary product, and the domain variation contributes the opposite product once. All modes have the same unperturbed eigenvalue, so the bulk terms are \(\lambda_*\) times the derivative of the mass pairing, which is zero. [Multiple-eigenvalue Hadamard variation, Suzuki–Tsuchiya](https://arxiv.org/abs/2309.00273)

Normalize the radial factors \(U_1,U_{12}\) by \(\int_{t_*}^1 rU_m^2\,dr=1\) and put \(d_m=U_m'(1)\ne0\). The angular factors are normalized by \(1/\sqrt\pi\). In (4), the differences of the cosine and sine squares are \(\cos(2m\theta)\). The cosine product at orders \(1,12\) is \((\cos11\theta+\cos13\theta)/2\), and the sine product is \((\cos11\theta-\cos13\theta)/2\). Thus the derivative of the first four equations on \(p\) is block diagonal. Its first two scalar blocks are \(-d_1^2,-d_{12}^2\). Its remaining block on \((p_{11},p_{13})\) is
\[
 -\tfrac12 d_1d_{12}\begin{pmatrix}1&1\\1&-1\end{pmatrix}.
\]
All are invertible. The first four equations vanish for every nearby \(t\) when \(p=\epsilon=0\), so their \(t\) derivatives vanish there. The last equation has strictly positive \(t\) derivative by the crossing calculation. The full Jacobian in \((p,t)\) is invertible.

The analytic implicit function theorem gives unique local analytic controls \(p(\epsilon),t(\epsilon)\), with \(p(0)=0,\ t(0)=t_*\), and the common analytic eigenvalue \(\lambda(\epsilon)\). Both cluster projections have rank two, so at this eigenvalue both axisymmetric parity multiplicities are **exactly** two. For \(\epsilon=1/R>0\) small, \(\lambda(\epsilon)>0\), and \(k_R=\sqrt{\lambda(1/R)}\). Both meridians bound smooth strictly nested disks. Their revolutions are the required strictly nested tori.

## Size and noncircularity of the adjustment

At fixed zero controls the potential in (2) expands as
\[
 -\epsilon^2/4+\epsilon^3 x/2-3\epsilon^4 x^2/4+O(\epsilon^5).
\]
The constant term shifts both blocks equally and leaves their eigenspaces fixed. After removing it, the first variations of the blocks are the compressions of multiplication by \(x\) and \(x^2\) at orders three and four. Indeed, around the scalar cluster the first frame-derivative terms cancel by orthonormality. The bounded perturbation begins at order three, so quadratic effects first enter at order six. Multiplication by \(x=r\cos\theta\) has zero compression, since no two frequencies in \(\{\pm1,\pm12\}\) differ by one. The zero-control residual in (3) is therefore \(O(\epsilon^4)\). Invertibility of the control Jacobian implies \(p(\epsilon)=O(\epsilon^4)\) and \(t(\epsilon)-t_*=O(\epsilon^4)\), giving
\[
               \lambda(\epsilon)=\lambda_*-\epsilon^2/4+O(\epsilon^4).
\]

More explicitly, to evaluate the forcing of the control equations hold \(t=t_*\) and \(p=0\). The planar pullback is then constant; the \(\sqrt{R+x}\) gauge has already been included exactly in (2). After subtracting the scalar \(-\epsilon^2/4\), the bounded remainder \(V'\) is \(O(\epsilon^3)\). The contour formula gives the change \(D=U_\epsilon-U_0=O(\epsilon^3)\) from the original orthonormal frame in the graph norm. Hence \(U_\epsilon^*(H_0-\lambda_*)U_\epsilon=D^*(H_0-\lambda_*)D=O(\epsilon^6)\), and replacing \(U_\epsilon^*V'U_\epsilon\) by \(U_0^*V'U_0\) costs \(O(\epsilon^6)\). This bounds coupling to the complementary spectrum and justifies the order-four compression before solving for the actual domain adjustments.

Put \(C_1=\int_{t_*}^1 r^3U_1(r)^2\,dr>0\). In degree one the cosine and sine diagonal entries of \(x^2\) have difference \(C_1/2\), from the angular mean of \(\cos^2\theta(\cos^2\theta-\sin^2\theta)/\pi\) integrated over the full period. Hence the order-four term in the first equation with zero controls is \(-3C_1/8\). Its Hadamard derivative and \(\partial_t F_1=0\) give
\[
                p_2(\epsilon)
                    =-\frac{3C_1}{8d_1^2}\,\epsilon^4+O(\epsilon^5).
 \tag{5}
\]
A circle containing the polar origin, with center \(b\) and radius \(a\), has radial graph \(b\cdot\omega+\sqrt{a^2-|b|^2+(b\cdot\omega)^2}\). Its first harmonic determines \(b\) because the square root is \(\pi\)-periodic. The absence of first harmonics for \(1+h_p\) would force a circle centered at the origin, contrary to (5). Thus the tuned outer meridian is genuinely noncircular. The [interval certificate](annulus-crossing-certificate.md) encloses its leading coefficient in (5) between \(-0.0001642\) and \(-0.0001638\).

## Physical separation at the tuned wavenumber

The meridians converge smoothly to the concentric planar disks of radii \(t_*\) and \(1\), and \(k_R\to\sqrt{\lambda_*}\). These disks have distinct planar far fields at every positive wavenumber. Equality would yield a common axial total field zero on both circles. For \(|m|>k\), its \(m\)-th circular Fourier mode would vanish by the annular centrifugal energy identity and radial continuation. On large circles the incident profile plus a uniformly decaying scattered field would then belong to a fixed finite-dimensional angular space. The incident profile has constant positive norm and converges weakly to zero, a contradiction.

The moving meridians stay in a compact smooth parameter neighborhood with positive separation, so the large-ring kernel estimates hold uniformly there on a compact positive frequency band. The [physical ring trace-gap estimate](large-ring-trace-gap.md) separates the tuned physical fields and bounds their shell normal-trace distance below by a positive constant times \(\sqrt{2\pi R}\). The [directional large-ring asymptotics](large-ring-directional-data.md) also give separation on each fixed nonempty open observation aperture. The construction holds for all sufficiently large \(R\), with no numerical threshold evaluated here.

The [five-control Jacobian in Lean](../InverseScattering/AnnulusTuningJacobian.lean) verifies the finite-dimensional invertibility used above. [Physical probe matrices](double-ring-physical-traces.md) give a uniform lower bound in every real quadrature direction, separately in each resonant parity.

The [two polar receivers](double-ring-polar-receivers.md) give single-beam intensity separation in each axial direction at this tuned resonance, together with a uniform two-receiver power gap for arbitrary coherent axial inputs.
