# A spheroid and a coaxial polynomial radial wall differ for every incident direction

Let one sound-soft body be a nonspherical prolate or oblate spheroid, and the other have a positive nonconstant real polynomial zonal radius \(R(\mu)\), measured from the spheroid's center and axis. Then the full complex far fields for the same single plane wave differ at every \(k>0\) and every incidence direction \(d\in S^2\). The bodies may be strictly nested in either order, touch, or cross. The proof does not use a shell eigenvalue multiplicity bound. [Prolate axial proof](prolate-polynomial-wall.md) · [Oblate axial proof](oblate-polynomial-wall.md)

The [compact algebraic meridian argument](algebraic-meridian-monodromy.md) removes the common-center assumption and gives a solid-eigenvalue test for arbitrary analytic algebraic meridians. The explicit continuation paths below additionally locate the focal winding for a specified polynomial wall.

## Azimuthal averaging and the actual prolate or oblate coefficients

Put the common center at the origin, the axis along \(e_z\), and average each physical field over rotations about this axis. The two domains are rotation invariant. The averages still satisfy Helmholtz, the sound-soft trace and the outgoing condition on the scattered part. Their new common incidence is
\[
 I_d(\rho,z)=e^{ikd_z z}J_0(k|d_\perp|\rho),
 \qquad d_z=d\cdot e_z,\quad d_\perp=d-d_z e_z.
\]
By linearity the averages have equal far fields if the original full far fields are equal. This implication uses just the axisymmetric projection of the measured amplitudes. [Bessel's integral](https://dlmf.nist.gov/10.9.E1)

Write \(\sigma=1\) in the prolate case and \(\sigma=-1\) in the oblate case, let \(\alpha=1\) or \(i\) respectively, and put \(\gamma=kc\) with \(c>0\) the focal parameter. At radial coordinate \(\xi\) one has \(\rho^2=c^2(\xi^2-\sigma)(1-\eta^2)\) and \(z=c\xi\eta\). Let \(S_n\) be the real orthonormal zonal angular eigenfunctions on \([-1,1]\) for the potential \(\sigma\gamma^2\eta^2\) added to the Legendre operator. They have definite parity, and \(\lambda_n=n(n+1)+O(1)\). The actual averaged total field has radial coefficients \(u_n\) satisfying
\[
 (p u_n')'=(\lambda_n-\gamma^2\xi^2)u_n,
 \qquad p(\xi)=\xi^2-\sigma,
 \qquad u_n(b)=0,
 \qquad g_n=u_n'(b),
\]
where \(b>1\) in the prolate case and \(b>0\) in the oblate case is the spheroidal wall coordinate. [Prolate separation](https://dlmf.nist.gov/30.13.iv) · [Oblate separation](https://dlmf.nist.gov/30.14.iv)

**The Cauchy coefficients decay superexponentially.** On a fixed small complex disk in \(\xi\) about \(b\), the averaged incident expression and its \(\xi\)-derivative at \(b\) are entire in \(\eta\) and bounded by \(C e^{A|\eta|}\). Indeed, the even \(J_0\) series depends on the square of its argument, proportional to \((\xi^2-\sigma)(1-\eta^2)\). The integral formula gives \(|J_0(w)|\le e^{|w|}\), and a square root of \(1-\eta^2\) has modulus at most \(1+|\eta|\). The bound for the derivative follows from the same uniform bound and Cauchy's estimate in \(\xi\). An entire function with this bound has Taylor truncation error \(O(\exp(-dL\log(L+2)))\) on \([-1,1]\) at degree \(L\), by Cauchy's estimate on a circle of radius proportional to \(L+1\). The [Legendre leakage estimate](spheroidal-focal-obstruction.md#why-the-physical-cauchy-coefficients-decay-rapidly-enough) applies unchanged: multiplication by \(\eta^2\) is banded and the projection of \(S_n\) onto degrees at most \(\lfloor n/4\rfloor\) is superexponentially small. Pair the Taylor truncation with that projection. This bounds the incident trace coefficients and their radial derivative coefficients superexponentially. The same outgoing Dirichlet-to-Neumann multiplier, polynomially bounded in \(n\), maps the scattered boundary datum to its radial derivative coefficient. Hence
\[
 |g_n|\le C\exp(-d_0 n\log(n+2))
 \tag{1}
\]
for some \(d_0>0\) at the fixed geometry and frequency.

**Infinitely many Cauchy coefficients are nonzero.** Write
\(a_\xi=(\sqrt{\xi^2-\sigma}\,d_\perp,\,\xi d_z)\) in transverse-axial coordinates and \(\widehat a_\xi=a_\xi/|a_\xi|\). The incident radial projection is
\[
 u_n^{\rm inc}(\xi)=\frac1{2\pi}\int_{S^2}
 e^{i\gamma a_\xi\cdot\omega}S_n(\omega_z)\,dS(\omega).
\]
Integrate first over circles about \(\widehat a_\xi\). The circular average of the smooth spherical function \(S_n(\omega_z)\) is smooth up to the two endpoints of the latitude variable, with uniform derivative bounds for the axes near \(d\), at each fixed \(n\). This follows by local Taylor expansion at the two poles: azimuthal averaging pairs off odd transverse powers and leaves smooth powers of the squared radius. The values at the two poles are \(S_n(\pm\widehat a_{\xi,z})\). Two integrations by parts in the latitude variable, and \(|a_\xi|=\xi+O(\xi^{-1})\), \(\widehat a_{\xi,z}=d_z+O(\xi^{-2})\), give
\[
 u_n^{\rm inc}(\xi)=
 \frac{S_n(d_z)e^{i\gamma\xi}-S_n(-d_z)e^{-i\gamma\xi}}{i\gamma\xi}
 +O_n(\xi^{-2}).
\]
The scattered radial coefficient has only an outgoing \(e^{i\gamma\xi}/\xi\) term at this order, by the uniform far-field expansion and \(|X(\xi,\omega)|=c\xi+O(\xi^{-1})\). Thus \(u_n\) is nonzero whenever \(S_n(-d_z)\ne0\), and then \(g_n\ne0\) by radial ODE uniqueness with the zero wall value. The incoming and outgoing leading terms cannot cancel identically, as seen along two sequences with opposite values of \(e^{2i\gamma\xi}\).

For every \(\eta_0\in[-1,1]\), infinitely many \(S_n(\eta_0)\) are nonzero. Indeed the smooth zonal spectral expansion can be evaluated at \(\eta_0\): iterating the angular operator on a smooth test function gives arbitrarily fast polynomial coefficient decay, and the eigenfunctions' supremum norms grow at most polynomially by elliptic estimates on the sphere. If only finitely many evaluations were nonzero, point evaluation would be an \(L^2(-1,1;d\eta)\)-bounded functional on smooth tests, expressed using those finitely many coefficients. Smooth tests supported on shrinking neighborhoods of \(\eta_0\), with value one there, contradict such a bound, also at the endpoints. In particular the nonzero physical \(g_n\) include arbitrarily high indices.

## Real continuation reaches a polynomial wall patch without nesting

On compact real intervals of valid \(\xi\), propagation of the system for \((u_n,u_n'/(n+1))\) costs at most \(e^{C(n+1)}\). By (1), the separated sum converges locally uniformly on the full chart, to a Helmholtz solution that coincides with the physical spheroidal field outside its wall by angular completeness. This gives the usual continuation outside the focal segment (prolate) or focal disk (oblate). [Real continuation on the full spheroidal chart](spheroidal-focal-obstruction.md#continuation-from-a-spheroid)

At a hypothetical equal far field, Rellich identifies the two averaged total fields outside a large ball. Fix any real radial ray from the common center with latitude off the axis and the equator. From infinity down to its unique polynomial wall point the ray lies in the polynomial exterior and off the spheroidal focal set. The continued spheroidal field and the physical polynomial-exterior field are both analytic along its open exterior interval. They therefore agree down to the wall, where continuity makes the spheroidal continuation vanish. Varying the latitude gives an open real meridian patch of zeros. The ray argument applies even where the order of the walls changes, and does not impose an inner focal containment condition.

## A complex logarithmic loop forces a nonzero entire nodal field

On the complex meridian use \(\mu\) itself as parameter, with
\[
 z=\mu R(\mu),\qquad \rho^2=R(\mu)^2(1-\mu^2),\qquad
 q_\pm=R^2\mp2\alpha c\mu R+\sigma c^2,
 \qquad r_\pm^2=q_\pm.
\]
The coordinates are \(\xi=(r_++r_-)/(2c)\) and \(\eta=(r_--r_+)/(2\alpha c)\). The physical branches on the real patch are \(r_\pm=c(\xi\mp\alpha\eta)\). Only \(\rho^2,z\) are used, so a separate square-root sheet for the signed transverse radius is unnecessary.

Let \(N=\deg R\ge1\). If \(N\ge2\) and \(q_\pm=B^2\), taking \(A=R\mp\alpha c\mu\) gives
\[
 (B-A)(B+A)=\sigma c^2(1-\mu^2).
\]
One factor has degree at least \(N\), which is impossible for \(N>2\). For \(N=2\) the other factor is constant, so \(A\) must be even. Thus the linear coefficient of \(R\) must be \(\pm\alpha c\), with the sign corresponding to the chosen radicand. In the oblate case this is impossible for a real polynomial. In the prolate case at most one radicand can be a square. If \(N=1\), write \(R=A_0+B_0\mu\), with \(A_0>|B_0|>0\). The quadratic discriminants of the radicands are \(4\sigma c^2(A_0^2-B_0^2\pm 2\alpha c B_0)\). For oblate both discriminants have nonzero imaginary part, and the quadratic coefficients \(B_0^2\mp2icB_0\) are nonzero. For prolate the two discriminants cannot both vanish. A vanishing quadratic coefficient in the prolate case requires \(B_0=\pm2c\) and leaves a genuinely linear radicand. Hence both oblate radicands and at least one prolate radicand are nonsquares in all degrees.

For the mirror-symmetric polynomial profiles in the shell problem, the linear coefficient vanishes and the degree is at least two. The assertion that each focal radicand is a nonsquare in this case is checked in [Lean](../InverseScattering/FocalDistancePolynomial.lean). The same module also proves that, for any linear coefficient and degree at least two, at least one of the two distinct focal shifts gives a nonsquare. The degree-one discriminant calculation above remains a paper argument.

A common root must have \(\mu R=0\), and \(R=0\) cannot give one. In the prolate case \(\mu=0\) is also impossible, since \(q_\pm(0)=R(0)^2+c^2>0\). In the oblate case the only possible common root is \(\mu=0\) when \(R(0)=c\), where each derivative \(q_\pm'(0)=2c(R'(0)\mp ic)\) is nonzero by reality. Both oblate radicands have even degree \(2N\), including in degree one. In the shared-root case each therefore has an additional odd-multiplicity root unique to it. In particular for every nonsquare radicand there is an odd-multiplicity root unique to it; a small loop about that point changes just its sign. All loops and joining paths avoid the finite zero set of \(q_+q_-\rho^2\). A root at \(\mu=1\) or \(-1\) causes no obstruction, since the paths can go around it in the \(\mu\)-plane.

Choose a complex root \(\mu_0\) of \(R\), of order \(s\ge1\), off the real interval. Both \(q_\pm(\mu_0)=\sigma c^2\) are nonzero. Choose the arrival signs to make the roots agree, say both \(r_\pm\to\beta c\) for \(\beta\in\{\alpha,-\alpha\}\). If both are nonsquares this is possible by independent sign changes. If one is a square, its sign on approach is fixed by its polynomial determination from the real patch, and the other root can be made to agree with it. Thus \(\xi\to\beta\), \(\eta\to0\). The identity \(\rho^2=c^2(\xi^2-\sigma)(1-\eta^2)\) shows that \(\xi-\beta\) has order exactly \(2s\). A small positive loop about \(\mu_0\) winds \(2s\) times about \(\beta\) in the radial variable and returns both focal-root signs unchanged. Along the loop and the joining paths \(\rho^2\ne0\), so the radial argument avoids both singular values \(\pm\alpha\).

Define the regular radial solution \(F_n(\xi)=S_n(\xi/\alpha)/S_n(1)\). It is entire and \(F_n(\alpha)=1\). The angular equation is regular except at \(\pm1\), and the regular angular mode is holomorphic through those points. The substitution \(\xi/\alpha\) verifies the radial equation. The endpoint Volterra expansion gives \(O(e^{C(n+1)})\) bounds for the normalized angular function near \(1\), since its absolute iteration is bounded by \(\sum_j(C(n+1)^2r)^j/(j!)^2\) on a fixed small disk. Away from the singularities the rescaled first-order system gives the same type of bound on any fixed path, and applying the maximum modulus principle on large circles gives bounds of this type on every complex compact set for \(F_n\) and \(S_n\). The physical radial continuations on fixed paths avoiding the singularities have the same bounds times \(|g_n|\). Consequently (1) gives normal convergence of the physical series on a chain of neighborhoods of the lifted paths and loop. [Prolate compact continuation and regular companion](prolate-polynomial-wall.md#the-physical-prolate-continuation-and-its-logarithmic-companion)

The constant Wronskian \(W_n=p(F_nu_n'-F_n'u_n)\) equals \(p(b)F_n(b)g_n\). Whenever \(\lambda_n>\gamma^2 b^2\), the factor \(F_n(b)\ne0\). For prolate modes this is positivity of the normalized regular solution from \(\xi=1\) by its positive Volterra kernel. For oblate modes, multiply by a constant phase and sign to start at \(\xi=0\) with either positive value and zero derivative or zero value and positive derivative, according to its parity. With \(p>0\) and \(\lambda_n-\gamma^2\xi^2>0\), integrating the radial equation keeps the solution positive for \(0<\xi\le b\). Thus arbitrarily high indices have \(W_n\ne0\). Near \(\beta\), the quotient derivative \((u_n/F_n)'=W_n/(pF_n^2)\) has residue \(W_n/(2\beta)\), since \(F_n(\beta)^2=1\) by parity. This is invariant under the prior continuation because the Wronskian with the entire \(F_n\) is constant. The winding adds \(2\pi i(2s)W_n F_n/(2\beta)\) to each radial mode.

The companion sum \(L=\sum_n W_nF_n(\xi)S_n(\eta)\) is a nonzero entire Cartesian Helmholtz field. To justify entire descent for both types at once, put \(\zeta=\xi/\alpha\), \(S_n(v)=v^{\epsilon_n}T_n(v^2)\) with \(\epsilon_n\in\{0,1\}\) and entire \(T_n\). The product \(F_n(\xi)S_n(\eta)\) is then
\[
 \frac{(z/(c\alpha))^{\epsilon_n}}{S_n(1)}T_n(\zeta^2)T_n(\eta^2).
\]
The two squared arguments have sum \(1+(\rho^2+z^2)/(c^2\sigma)\) and product \(z^2/(c^2\sigma)\). The symmetric product descends holomorphically across repeated roots by expanding at the roots \(a\pm h\), where the product is even in \(h\). On Cartesian compacts the arguments \(\xi,\eta\) are bounded, so the direct bounds for \(F_n,S_n\) apply without estimating \(1/S_n(1)\) separately. This and (1) prove normal convergence of the entire products. The equation follows on the regular real chart and thence globally. The sum is nonzero by angular orthogonality at \(\xi=b\), because some \(W_nF_n(b)\ne0\).

Both the initial and continued meridian trace germs are zero. Subtracting after the loop gives a nonzero scalar multiple of \(L\) restricted to the complex polynomial wall, by the normal convergence and Wronskian calculation. The restriction of \(L\) is entire in \((\rho^2,z)\): it is entire in the signed transverse variable and even there. Its composition with the polynomial functions of \(\mu\) therefore vanishes identically by the identity theorem. It vanishes on the whole real wall by rotational invariance. This contradicts the [entire-field obstruction for nonconstant positive polynomial radii](polynomial-radius-entire-fields.md). The argument is a paper proof for these fixed pairs and works independently at each positive \(k\).
