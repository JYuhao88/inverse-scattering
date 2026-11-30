# A radial pressure test for fixed nested walls

Let \(D_i,D_o\subset\mathbb R^3\) be smooth bounded sound-soft obstacles with connected exteriors and \(\overline D_i\subset D_o\). Fix \(k>0\) and a unit incident direction \(d\). Let \(g_i,g_o\) be the physical outward obstacle normal derivatives for that single traveling plane wave. If the full far fields match, Rellich and boundary trace matching give a common total field \(v\) in \(\Omega=D_o\setminus\overline D_i\), zero on both walls. The shell normal is minus the obstacle normal on the inner wall. We use \(v(c)=0\) outside \(\Omega\) when it occurs in a point-evaluation term. [Physical shell reduction](shell-matching.md)

For \(c\in\mathbb R^3\), put \(r_c(x)=|x-c|\) and \(e_c(x)=(x-c)/r_c(x)\) for \(x\ne c\). The value of \(e_c\) at \(c\) does not affect the surface integrals. Define the signed pressure gap
\[
\mathcal M(c)=\int_{\partial D_o} e_c\cdot\nu_o\,|g_o|^2\,dS
      -\int_{\partial D_i}e_c\cdot\nu_i\,|g_i|^2\,dS .
\]
At a match, every \(c\) satisfies
\[
 \mathcal M(c)=
 2\int_\Omega \frac{\big|\nabla v-e_c(e_c\cdot\nabla v)\big|^2}{r_c}\,dx
       +4\pi |v(c)|^2 >0.\tag{1}
\]
Thus a certified \(\mathcal M(c)\le0\) at just one center excludes a match without computing shell modes. If \(c\in\Omega\), violation of \(\mathcal M(c)\ge4\pi|u_i(c)|^2\) also excludes it. These use actual pressure traces from the two forward problems, and the second comparison uses one interior evaluation of the inner total field \(u_i\). The tests apply at every shell multiplicity and require no symmetry, analyticity of the walls, or star-shapedness.

## The identity

For real smooth \(F\) on the shell closure take \(X=\nabla F\cdot\nabla+(\Delta F)/2\). The Helmholtz equation and Green's second identity give
\[
 -\int_{\partial\Omega}\partial_{\nu_\Omega}F\,|\partial_{\nu_\Omega}v|^2\,dS
 =\int_\Omega\bar v[\Delta,X]v\,dx.
\]
The commutator is \(2F_{jl}\partial_{jl}+2\nabla\Delta F\cdot\nabla+(\Delta^2 F)/2\). Integration by parts in its first term cancels the middle term and contributes \(-2\int \nabla\bar v^{\mathsf T}(D^2F)\nabla v\). The boundary term of this integration vanishes because \(v=0\) there. As a result the pressure integral with weight \(\partial_{\nu_\Omega}F\) equals
\[
 2\int_\Omega\nabla\bar v^{\mathsf T}(D^2F)\nabla v
    -\tfrac12\int_\Omega\Delta^2 F\,|v|^2.\tag{2}
\]
This is the gradient-multiplier case of the Helmholtz Morawetz identity. [Spence–Kamotski–Smyshlyaev, Lemma 2.2](https://people.bath.ac.uk/eas25/SpKaSm13.pdf)

Take \(F_\epsilon=\sqrt{r_c^2+\epsilon^2}\). Its Hessian converges pointwise off \(c\) to \((I-e_c\otimes e_c)/r_c\). Its norm is bounded by \(1/r_c\), locally integrable in dimension three, so dominated convergence applies to the Hessian term. The surface weights are bounded by one and converge at every boundary point other than \(c\). To check the singular term, \(\Delta F_\epsilon=2(r_c^2+\epsilon^2)^{-1/2}+\epsilon^2(r_c^2+\epsilon^2)^{-3/2}\). Applying \(\partial_r^2+2r^{-1}\partial_r\) gives
\[
 -\Delta^2F_\epsilon=\frac{15\epsilon^4}{(r_c^2+\epsilon^2)^{7/2}}.
\]
The kernel has mass \(60\pi\int_0^\infty t^2(1+t^2)^{-7/2}dt=8\pi\), by rescaling \(r_c=\epsilon t\) and substituting \(t=\tan\theta\). The rescaled tails tend to zero off every neighborhood of \(c\). Pair with the continuous compactly supported extension of \(|v|^2\) by zero to obtain the second term of (1), also when \(c\) is on a wall.

## Strictness for plane-wave incidence

If the angular energy in (1) vanished, the three rotational derivatives \(((x-c)_j\partial_l-(x-c)_l\partial_j)v\) would vanish on the open shell away from \(c\), by continuity of the first derivatives. Each derivative satisfies Helmholtz on the entire inner exterior, since the rotation generators commute with the Laplacian. Interior unique continuation makes all three zero on the unbounded exterior. On every sufficiently large sphere centered at \(c\) these vectors span its tangent space, so the inner total field would be constant on the sphere.

Choose one direction perpendicular to \(d\) and the other equal to \(d\). Along radii \(r_j=(2j+1)\pi/k\to\infty\), the incident values at those two points are \(e^{ikd\cdot c}\) and \(-e^{ikd\cdot c}\), respectively. The outgoing scattered corrections are uniformly \(O(1/r_j)\) on such translated spheres. Thus the total values cannot agree, a contradiction. This gives strict positivity of the first term of (1), independently of the point value.

The same proof gives a positive-definite real \(2\times2\) pressure gap matrix for the two quadratures of the traveling field. To form the matrix, replace \(|g_D|^2\) by \(g_D^{\mathrm{vec}}(g_D^{\mathrm{vec}})^{\mathsf T}\) with \(g_D^{\mathrm{vec}}=(\operatorname{Re}g_D,\operatorname{Im}g_D)\). Every nonzero real combination of these quadratures has incident part \(a\cos(kd\cdot x)+b\sin(kd\cdot x)\), with \((a,b)\ne(0,0)\). On the perpendicular ray this part is constant. On the ray in direction \(d\), a phase differing from that constant recurs at arbitrarily large radii. Thus all such combinations have positive angular energy. For \(c\in\Omega\), after subtracting \(4\pi v^{\mathrm{vec}}(c)v^{\mathrm{vec}}(c)^{\mathsf T}\) the matrix is still positive definite.

## A uniform margin from one inner collar

The constant in the strict inequality can be chosen using the inner field alone, uniformly over all matching outer obstacles and all centers. Write \(u_i\) for the physical traveling total field and \(U_i=(\operatorname{Re}u_i,\operatorname{Im}u_i)\). Take an inner wall point \(p\) with nonzero \(g_i(p)\). Such a point exists by boundary Cauchy uniqueness on a smooth patch, since the exterior field has nonzero plane-wave incidence. After multiplying \(u_i\) by a constant unit phase, shrink a connected exterior collar of a wall patch around \(p\) so that the real normal derivative is positive throughout. The zero wall value and integration along normals imply \(u_i\ne0\) everywhere in this open collar.

The collar contains points arbitrarily close to \(p\). For any matching strictly enclosing \(D_o\), it therefore meets \(D_o\). It cannot meet the outer boundary since that is a zero of \(u_i\). By connectedness the whole collar is inside \(D_o\). More generally, every connected open subset of \(\{u_i\ne0\}\cap X_i\) that meets the collar is contained in the shell for every matching outer obstacle. Fix any nonempty ball \(B\) with closure compactly contained in that open region. Its choice and the restrictions of \(U_i\) and \(\nabla U_i\) on it depend only on the inner solution. [Boundary trace matching](shell-matching.md)

For a unit row \(\alpha\in\mathbb R^2\) put \(w_\alpha=\alpha\cdot U_i\) and set
\[
 A(c,\alpha)=2(1+|c|)\int_B
       \frac{|(I-e_c(x)\otimes e_c(x))\nabla w_\alpha(x)|^2}{|x-c|}\,dx .
\]
The value is strictly positive at every finite \(c\) and for every unit \(\alpha\). If it vanished, the same rotation and unique continuation argument as above, started just on \(B\setminus\{c\}\), would imply radiality at infinity. This is inconsistent with the nonconstant sinusoidal incident part of \(w_\alpha\). The function \(A\) is jointly continuous at finite \(c\). For the only potential singularity, the contribution from \(|x-c|<\delta\) is uniformly \(O(\delta^2)\) on compact center sets, using bounded gradients on \(\overline B\). Away from these balls the integrand varies continuously.

As \(|c|\to\infty\) with \(c/|c|\to e\in S^2\), the integrand converges uniformly on \(\overline B\) and in unit \(\alpha\) to the integrand of
\[
 A_\infty(e,\alpha)=2\int_B |(I-e\otimes e)\nabla w_\alpha(x)|^2\,dx.
\]
In particular the comparison with \(A_\infty(c/|c|,\alpha)\) has error \(O(|c|^{-1})\), uniformly in both directions. To see strict positivity of \(A_\infty\), suppose it vanishes. Every constant directional derivative of \(w_\alpha\) perpendicular to \(e\) then vanishes on \(B\), hence everywhere in the connected inner exterior by unique continuation. For any \(s\in\mathbb R\), the plane \(e\cdot x=s\) outside a fixed ball containing the inner obstacle is connected, so the restriction of \(w_\alpha\) is constant there. If \(e\) is not parallel to \(d\), choose a line in this plane whose direction has nonzero dot product with \(d\). The incident part has two distinct recurring values on its positive tail, while the scattered error tends to zero. This contradicts constancy. If \(e\) is parallel to \(d\), the incident part is already constant on the plane. Letting the transverse radius tend to infinity identifies the plane's constant with that incident value. This holds for every \(s\), so \(w_\alpha\) equals its incident part outside the fixed ball and hence on the entire connected inner exterior by unique continuation. The nonzero sinusoid cannot vanish on the whole wall of a nonempty bounded obstacle. Indeed an interior point can be chosen at an axial height where the sinusoid is nonzero, and a ray perpendicular to \(d\) from that point exits through the wall at the same height. This is again a contradiction.

Compactness of both spheres gives a positive minimum of \(A_\infty\). Uniform convergence gives a positive lower bound on \(A(c,\alpha)\) for all sufficiently large \(|c|\), and continuity and strict positivity give a positive minimum for the remaining centers and unit \(\alpha\). Thus there is a single \(\eta>0\), determined by the inner field on this fixed ball, such that every matching outer obstacle satisfies
\[
 \boxed{\displaystyle
  \mathcal M_{\mathrm{quad}}(c)
   -4\pi \mathbf1_\Omega(c)U_i(c)U_i(c)^{\mathsf T}
       \ \succeq\ \frac{\eta}{1+|c|}I_2
       \qquad(c\in\mathbb R^3).}
 \tag{3}
\]
Here the point term is defined to be zero outside \(\Omega\), and \(\mathcal M_{\mathrm{quad}}\) denotes the quadrature pressure gap matrix. The inequality follows by restricting the nonnegative bulk integral to \(B\). This is a uniform necessary test, irrespective of the unknown shell multiplicity. A universal violation for smooth comparison pairs remains unproved.

The \(1/|c|\) scale is the first possible far-center term. For a fixed matching pair, the constant translation-pressure identity cancels the zeroth order, and expanding \(e_{Re}(x)=-e+(I-e\otimes e)x/R+O(R^{-2})\) uniformly on the walls gives
\[
 R\mathcal M_{\mathrm{quad}}(Re)
   \longrightarrow 2\int_\Omega
     \bigl(\nabla U_i(I-e\otimes e)\bigr)
     \bigl(\nabla U_i(I-e\otimes e)\bigr)^{\mathsf T}\,dx ,
\]
where the last expression is the matrix of spatial pairings of the projected gradients. This is the transverse contraction of the [affine pressure tensor](fixed-projector-test.md#an-anisotropic-pressure-test-without-a-spectral-calculation). An outer radius bound can be obtained separately from the nonzero far-zone test using a bound on the inner scattered field. [Far-zone exclusion](../InverseScattering/FarZone.lean)

[RadialPressurePhase.lean](../InverseScattering/RadialPressurePhase.lean) verifies arbitrarily large opposite-phase radii and a strict separation bound along the two rays when their scattered errors tend to zero. [RadialPressureKernel.lean](../InverseScattering/RadialPressureKernel.lean) verifies the radial divergence-form Laplacian and bi-Laplacian, nonnegativity of the kernel, and its weighted radial integral of mass \(8\pi\). The multiplier and unique continuation steps are given above.
