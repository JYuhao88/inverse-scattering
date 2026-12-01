# A finite moment test beyond the radial support of any inner obstacle

Let \(D_i\Subset D_o\) be bounded smooth sound-soft solids with connected exteriors, at \(k>0\) and traveling axial incidence \(p=e^{ikz}\). Write \(R_i\) for the largest cylindrical radius of \(D_i\). Fix \(t>R_i\). For the complete measured amplitude of \(D_i\), let \(A_m(\xi)\) be its azimuthal Fourier coefficients on the complex wave sphere, with the normalization and outgoing square root \(\beta=\sqrt{k^2-\xi^2}\) in the [cylindrical expansion](cylindrical-tangent-confinement.md). On the real axial frequency line put
\[
 d\mu_t(\xi)=\frac12\sum_{m\in\mathbb Z}
                |A_m(\xi) H_m^{(1)}(t\beta)|\,d\xi .
\]
There is a finite integer \(n\), determined by this one measured row and \(t\), such that on **every** straight axial line at radius \(R\ge t\), the first \(2n+1\) axial jets \(u_i,\partial_z u_i,\ldots,\partial_z^{2n}u_i\) cannot all vanish at any height. The width, height, and scattering amplitude of the reference have no upper bound in this statement. In particular, a strictly enclosing wall with a meridian graph \(\rho=b(z)\) at a point \((R,\phi,z_0)\) and \(b^{(j)}(z_0)=0\) for \(1\le j\le2n\) cannot match at that point to all orders required by its Dirichlet trace. The graph only needs to represent the section at this fixed azimuth; any cylindrical farthest point has such a chart. The conclusion also holds with any normalized polynomial filter \(P(k)=1\) of degree \(d\) satisfying \(\int|P|\,d\mu_t<1\), with \(d\) in place of \(2n\).

## Computing the degree from the data

The measure is atomless, finite, and has a positive exponential moment. For clarity the last claim uses the *radial separation* \(t>R_i\). If \(a=R_i\), the physical boundary source has finite total variation. On the propagating interval the summed absolute Fourier kernels are bounded by \(C(1+|\log\beta|)\), by shifting the periodic angle in Graf's formula into a fixed complex strip made available by \(t-a>0\). At evanescent frequency \(\gamma=\sqrt{\xi^2-k^2}\), the summed envelope is \(C\sum_m I_{|m|}(\gamma a)K_{|m|}(\gamma t)=C K_0((t-a)\gamma)\). Its tails allow any exponential weight \(e^{s|\xi|}\) with \(0<s<t-a\). The grazing logarithms are integrable. These estimates also hold for a nonsymmetric physical inner source. [Propagating strip and evanescent addition estimates](cylinder-side-perturbations.md)

For \(v_n(x)=(1,x,\dots,x^n)^\top\), form the real matrix \(H_n=\int v_n v_n^\top\,d\mu_t\). If the measure is nonzero, it has a support of positive Lebesgue measure and \(H_n\) is positive definite. Under the constraint \(q(k)=1\), the minimum of \(\int q^2\,d\mu_t\) over real degree-\(n\) or lower polynomials is
\[
  \lambda_n=\frac{1}{v_n(k)^\top H_n^{-1}v_n(k)},\qquad
  q_n(x)=\frac{v_n(x)^\top H_n^{-1}v_n(k)}
                    {v_n(k)^\top H_n^{-1}v_n(k)}.
\]
Indeed the normalizing linear functional in coefficient space has squared dual norm \(v_n(k)^\top H_n^{-1}v_n(k)\) in the \(H_n\) inner product. This is the Christoffel variational principle. If \(\mu_t=0\), take \(P=1\) directly. [Simon, The Christoffel–Darboux Kernel, Theorem 9.2](https://arxiv.org/abs/0806.1528)

In this application \(\lambda_n\downarrow0\). Add a unit mass at \(k\) to form \(\nu=\mu_t+\delta_k\). Real polynomials are dense in \(L^2(\nu;\mathbb R)\). In fact, if \(h\) is orthogonal to all of them, the finite signed measure \(h\,d\nu\) has an exponential moment by Cauchy–Schwarz. Its Fourier transform is holomorphic in a strip, every derivative vanishes at zero by moment orthogonality, and Fourier uniqueness for finite measures gives \(h=0\). Approximate \(\mathbf 1_{\{k\}}\) in this space. Its error at the atom tends to zero, while atomlessness of \(\mu_t\) makes the polynomial norms in \(L^2(\mu_t)\) tend to zero. Divide by the values at \(k\) to impose exact normalization. Thus some finite \(n\) gives \(\lambda_n<1\), and \(P=q_n^2\) has \(\int|P|\,d\mu_t=\lambda_n\). Any trial polynomial with rigorously bounded moments or absolute integral may be used without inverting a numerical matrix.

The [exponential-moment theorem](../InverseScattering/ExponentialChristoffel.lean) verifies in Lean the existence of a normalized filter of arbitrarily small mass for this measure class. The [measure uniqueness](../InverseScattering/ExponentialMomentUniqueness.lean) and [normalization at the added atom](../InverseScattering/CylindricalChristoffel.lean) modules supply its analytic and Hilbert-space steps. The explicit finite matrix formula above gives one concrete choice for computation.

## A wall probe from the polynomial

Write \(L=P(-i\partial_z)\). Its value on the incident wave is \(p\). The physical outgoing expansion and the monotone radial Hankel moduli give, uniformly at real \(R\ge t,\phi,z\),
\[
     |L u_i^s|\le\int|P|\,d\mu_t,\qquad
     \Re(\bar p L u_i)\ge 1-\int|P|\,d\mu_t>0 .
\]
All axial derivatives in this finite polynomial may be taken termwise using the exponential moment. If \(b^{(j)}(z_0)=0\) through order \(d=\deg P\), composition with the wall graph has the same axial jets through degree \(d\) as the straight axial line, by Taylor's formula. The smooth trace would vanish to every order at a match. This contradicts the displayed inequality. A necessary test on a matching wall with first nonzero radial derivative of order \(\ell\) is therefore \(\ell\le d\) at such a site. An infinite-order touch always fails.

This also yields a positive distance for the **physical outer Neumann trace** \(g\) from the **full** shell trace space \(T\). Use a local chart \((\phi,z)\mapsto(b(\phi,z),\phi,z)\). Let \(L_\Gamma=P(-i\partial_z)\) act in chart coordinates on the trace. At the tested point the real part of \(\bar p L_\Gamma(u_i|_\Gamma)\) has the same positive margin. On a sufficiently small patch it exceeds any fixed \(\sigma\) strictly below that margin. For a smooth nonnegative cutoff \(\eta\) of unit surface integral there, move the chart derivatives to \(\eta\bar p\) by integration by parts with the surface Jacobian. This gives a smooth compactly supported density \(h\) with \(\Re\int_\Gamma h u_i>\sigma\). The Green kernel \(W(y)=\int_\Gamma h(x)G_i^+(x,y)dS_x\) then gives \(\operatorname{dist}(g,T)\ge\sigma/\|W\|_2>0\) as in the [first-order trace proof](cylindrical-tangent-confinement.md#separation-of-the-actual-neumann-trace-at-shell-resonance). For a specified wall whose derivatives are small but nonzero, the same proof works if the actual chain-rule difference \(|L_\Gamma(u_i|_\Gamma)-Lu_i|\) at the point is smaller than the displayed margin. No inverse inside the resonant shell is used.

The bound is uniform in height, azimuth and \(R\ge t\) for fixed data and \(t\). The polynomial degree can depend on the measured amplitude and the radial separation. At an ordinary quadratic contact only the first axial derivative and the value are forced to vanish; the degree budget above need not exclude it. [Physical contacts of arbitrarily high order and a holomorphic strip estimate](cylindrical-contact-order.md) · [Lean finite-moment obstruction](../InverseScattering/CylindricalPolynomialFilter.lean)

## Ordinary quadratic maxima in a physical scattering example

Use \(k=1\), \(D_i=B_{43/20}(0)\), and the [certified quartic and derivative envelopes](cylinder-polynomial-mie.md). Set \(V=e^{-iz}u_i\) and \(P(1+x)=\sum_{j=0}^4 c_j x^j\). The dephased operator is \(\sum_j C_j\partial_z^j\), \(C_j=(-i)^j c_j\). At a radial maximum of the wall chart write \(b_j=\partial_z^j b\), so \(b_1=0\); the candidate can have any azimuthal dependence. The difference between applying this filter along the wall and at fixed cylindrical radius is exactly
\[
 \begin{split}
 E={}&b_2(C_2 V_\rho+3 C_3 V_{\rho z}+6 C_4 V_{\rho zz})\\
     &+b_3(C_3 V_\rho+4 C_4 V_{\rho z})
       +b_4 C_4 V_\rho+3 b_2^2 C_4 V_{\rho\rho}.
 \end{split}
\]
This follows by substituting \(b(z_0+s)=R+b_2s^2/2+b_3s^3/6+b_4s^4/24+o(s^4)\) in the bivariate Taylor expansion; in particular the quadratic curvature term comes from \(\tfrac12 V_{\rho\rho}(b-R)^2\). The radial derivatives of \(V\) equal those of its dephased scattered part since the dephased incident component is constant.

For \(R\ge12/5\) the four certified uniform upper bounds for
\((|V_\rho|,|V_{\rho z}|,|V_{\rho zz}|,|V_{\rho\rho}|)\) are \((1.169,1.003,1.415,1.288)\). The fixed-radius filter has real part greater than \(1-0.931921=0.068079\); the certified coefficients imply
\[
 |E|\le 1.435716 |b_2|+0.382202 |b_3|+0.056466|b_4|+0.186639 b_2^2 .
\]
Whenever the right side is less than \(0.068079\), the actual trace on the wall has a nonzero filtered value. In particular if \(\max(|b_2|,|b_3|,|b_4|)\le1/32\), it has real part greater than \(0.0093\). Choose \(\sigma=0.0093\) in the patch construction above, now moving derivatives from the dephased wall trace \(e^{-iz}u_i\) to the test density. This gives a genuine positive Neumann gap at **ordinary nonzero** curvature for every multiplicity. At an enclosing shell resonance the necessary radius \(R>j_{0,1}>12/5\) is automatic. The outer obstacle can be smooth and nonanalytic. All jet tolerances refer to the displayed coordinates at unit wavenumber.

For instance the prolate wall \(b(z)=2.41\sqrt{1-z^2/L^2}\), \(L\ge10\), has at its farthest equator \(|b_2|\le0.0241,\ b_3=0,\ |b_4|\le0.000723\). The resulting positive numerator exceeds \(0.0333\). The entire affine absolute-majorant family fails at this very radius for the actual inner data. At this specific equatorial ring the [direct complex Mie value](cylinder-polynomial-mie.md) has modulus greater than \(0.232016\), so a point probe also detects the mismatch without using curvature. There are such walls at genuine high-index even or odd shell resonances. [Existence of the resonant comparisons and scope of the parity statement](cylindrical-curved-resonances.md)

For arbitrary meridian curvature, retaining the complex phases gives a [complete fixed-wall Taylor test](cylindrical-curved-phase-test.md), with an explicit evanescent tail for each derivative and an exact dual description of failure of all absolute tests.
