# A cylindrical far-field test using both tangential derivatives

Fix \(k>0\) and use the positive \(z\)-axis as the direction of the incident plane wave \(p=e^{ikz}\). The axis line may be placed through any chosen center. For translation to that center, translate the measured far-field amplitude and remove the constant incident phase as in the [containing-ball formula](measured-containing-balls.md). Write \((\rho,\phi,z)\) for the resulting coordinates and \(A\) for the measured coefficient in \(u^s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\). Realizations below are nonempty bounded smooth regular-open sound-soft solids with connected exteriors. The height, topology and rotational symmetry of the candidate are unrestricted.

For \(\xi\in\mathbb R\setminus\{-k,k\}\), put \(\beta=\sqrt{k^2-\xi^2}\) on the branch with nonnegative real and imaginary parts. Let
\[
 A_m(\xi)=\frac1{2\pi}\int_0^{2\pi}
 A\!\left(\frac{\beta\cos\theta}{k},\frac{\beta\sin\theta}{k},\frac{\xi}{k}\right)
 e^{-im\theta}\,d\theta .
\]
For \(|\xi|>k\) the far field is continued on the complex quadric \(\omega\cdot\omega=1\). The physical source transform gives a holomorphic continuation, and the identity theorem in local angular coordinates determines its values from the exact real data. Given \(t>0\) and real \(a,b,c\) with \(a+bk=1\), define
\[
 {\cal B}_{a,b,c}(t)=\frac12\sum_{m\in\mathbb Z}\int_{\mathbb R}
 |a+b\xi+cm|\, |A_m(\xi)|\,\big|H_m^{(1)}(t\beta)\big|\,d\xi .        \tag{1}
\]
The two omitted real endpoints have measure zero. In the evanescent range the last modulus equals \(2K_{|m|}(t\sqrt{\xi^2-k^2})/\pi\).

**Confinement and uniqueness.** If (1) is at most one for one such triple, every realization lies in the closed infinite cylinder \(\rho\le t\). If also \(kt\le j_{0,1}=2.404825\ldots\), the first positive zero of \(J_0\), at most one realization has those complete data. In particular simultaneous arbitrarily high multiplicity in a putative nested shell cannot yield matching. Unlike a spherical bound, this criterion imposes no cap on the height of the cylinder.

## Why the cylinder bounds a real obstacle

For a candidate let \(R=\max_{\overline D}\rho>0\). In \(\rho>R\), the physical angular and axial frequency components of the scattered field have inverse transform
\[
  \frac{i}{2}\sum_{m\in\mathbb Z}\int_{\mathbb R}
  e^{i\xi z+im\phi}\,i^m A_m(\xi)\,H_m^{(1)}(\beta\rho)\,d\xi .        \tag{2}
\]
To see the constants, take the compact single-layer source \(f=-\partial_\nu u\,dS\). The Fourier transform in \(z\) of the outgoing 3D Green function is the outgoing 2D fundamental solution \(iH_0^{(1)}(\beta|x'-y'|)/4\). This follows by reducing its normalized distributional Helmholtz equation to two dimensions, with the decaying limiting-absorption branch before returning to real \(k\). Graf's addition formula projects this expression at each frequency to \(H_m^{(1)}(\beta\rho)J_m(\beta\rho_y)e^{im(\phi-\phi_y)}\). The plane-wave expansion in the compact source formula for \(4\pi A\) identifies the integral of \(J_m(\beta\rho_y)e^{-im\phi_y-i\xi y_z}\) with \(4\pi i^m A_m(\xi)\). Fourier inversion has factor \(1/(2\pi)\), giving (2). These identities can first be taken for the individual angular projections as distributions in the axial frequency. The logarithm in order zero is integrable at grazing. For nonzero \(m\) the factor \(A_m=O(\beta^{|m|})\) cancels the leading negative power. The limiting free kernel has no additional delta measure at the two endpoints. [Graf's addition formula](https://dlmf.nist.gov/10.23.E7) · [Bessel and Hankel series at zero](https://dlmf.nist.gov/10.8) · [Modified Bessel connection](https://dlmf.nist.gov/10.27.E8)

At any point of maximal cylindrical radius the outer unit normal is \(e_\rho\). Both \(\partial_z\) and \(\partial_\phi\) are tangential there. The trace of the total field and the two tangential derivatives vanish, so the physical boundary forces
\[
             (a-ib\partial_z-ic\partial_\phi)u^s=-p .                 \tag{3}
\]
The same operator multiplies the integrand of (2) by \(a+b\xi+cm\). If \(R>t\), the weighted series for this differentiated field converges absolutely and uniformly for \(\rho\ge R\) under (1). Indeed \(|H_m^{(1)}(\beta\rho)|\) strictly decreases in \(\rho\) for every non-grazing \(\xi\). For real positive argument this follows from Nicholson's positive integral for \(J_m^2+Y_m^2\) with strictly decreasing \(K_0\); for imaginary argument it follows from the positive integral for \(K_{|m|}\). Consequently the integral bound at \(R\) is strictly smaller than one even if (1) equals one. If the weighted spectral measure is zero the bound is zero everywhere. One need only reconstruct the filtered field: its distributional Fourier coefficients outside the candidate agree with the uniformly convergent filtered series, hence continuous representatives agree pointwise. Approach the support point from \(\rho>R\). This contradicts the unit modulus in (3). [Nicholson's integral](https://dlmf.nist.gov/10.9.E30) · [Integral for \(K_\nu\)](https://dlmf.nist.gov/10.32.E9)

For two distinct realizations the filled union, including bounded complementary chambers, lies in the same cylinder. Every point with \(\rho>t\) escapes horizontally beyond both solids. The fill also lies between two finite planes \(|z|<L\) by boundedness. On a slightly enlarged finite cylinder the Dirichlet gap is at least \(j_{0,1}^2/(t+\epsilon)^2+\pi^2/(4L^2)\), by separate transverse disk and vertical interval estimates. Thus the gap strictly exceeds \(k^2\) even at the stated endpoint if \(\epsilon\) is sufficiently small. The [common-exterior discrepancy theorem](measured-containing-balls.md#spectral-tests-after-intersecting-the-balls) excludes distinct realizations by the nonzero Dirichlet field on a bounded difference chamber. The [polynomial energy certificate](cylinder-dirichlet-gap.md) gives the fully rational inner threshold \(kt\le12/5\).

For previously known containment in an infinite cylinder, Ikehata's Corollary 1.2 gives the transverse first-eigenvalue criterion for arbitrary bounded cross-sections in his obstacle class. A disk gives precisely \(kt\le j_{0,1}\). Here (1) obtains the containment from the measured row and (3) supplies the physical contact constraint. [Ikehata, arXiv:1912.05139, Corollary 1.2](https://arxiv.org/abs/1912.05139)

## Selecting the measured multiplier

For axially symmetric data only order zero is present. Put \(d\mu(\xi)=\tfrac12|H_0^{(1)}(t\beta) A_0(\xi)|\,d\xi\). If the zeroth and absolute first moments are finite, minimizing (1) becomes a weighted median problem. With \(a=1-bk\),
\[
 \int|1+b(\xi-k)|\,d\mu
 =\int\left|b-\frac1{k-\xi}\right|\,|\xi-k|\,d\mu
\]
away from \(\xi=k\), which has zero measure. Any median of \(1/(k-\xi)\) for the positive measure \(|\xi-k|\,d\mu\) minimizes the right side; this follows from the left and right derivatives of the absolute loss. No complex coefficients improve this absolute bound because taking real parts of a normalized triple can only decrease each weight. For general data the constant and the two tangent frequencies allow a real two-parameter convex minimization. For example \(a=1,b=0,c=-1/m_0\) removes the entire nonzero azimuthal order \(m_0\) from (1). This is a way to certify confinement. Equality of the measured full amplitudes enters the subsequent discrepancy proof.

At \(k=1\) the physical ball of radius \(17/10\) satisfies \({\cal B}_{3/8,5/8,0}(12/5)<0.759268\). The unweighted majorant exceeds \(1.093272\) at every \(0<t\le j_{0,1}\). Strict margins also hold for a neighborhood of smooth nonspherical realizations. [Interval computation and analytic tails](cylinder-side-mie.md) · [Stability under deformation](cylinder-side-perturbations.md)

There is a separate [finite support-contact test](cylindrical-farthest-contacts.md) for axially invariant data when an absolute majorant is too large. Both tests require control of the evanescent spectrum. Finite noisy real-angle samples alone do not provide it.

## Separation of the actual Neumann trace at shell resonance

Fix a smooth strictly nested pair \(D_i\Subset D_o\). Apply (1) to the physical data of \(D_i\), without assuming equal far fields. Let \(\Gamma=\partial D_o\), and let \(T\subset L^2(\Gamma;\mathbb C)\) consist of the outer Neumann traces of all Dirichlet shell modes at \(k^2\), for the normal \(\nu\) pointing out of \(D_o\). The target is \(g=\partial_\nu u_o\) for the actual outer total field. Write \(R_o=\max_{\overline{D_o}}\rho\), \(R_i=\max_{\overline{D_i}}\rho\), so \(R_i<R_o\). If the shell has a nonzero mode, the finite-cylinder energy argument above gives \(kR_o>j_{0,1}\). When (1) is at most one at \(kt\le j_{0,1}\), the number
\[
             d=1-{\cal B}_{a,b,c}(R_o)
\]
is strictly positive. More generally the following estimate needs only \({\cal B}_{a,b,c}(R_o)<1\).

At a farthest point \(x_0\) of the outer wall the inner field can be evaluated by (2) in a whole neighborhood, since \(R_o>R_i\). Let \(Z_T\) and \(X_T\) be the tangent projections on \(\Gamma\) of \(e_z\) and \(X=(-x_2,x_1,0)\), and set \(V=bZ_T+cX_T\). At \(x_0\) both projections equal the original vectors. For \(L_\Gamma=a-iV\cdot\nabla_\Gamma\) we obtain
\[
             \Re\!\left[\bar p(x_0)L_\Gamma(u_i|_\Gamma)(x_0)\right]\ge d .
\]
For any \(0<\sigma<d\), continuity gives a surface patch where this real part exceeds \(\sigma\). Choose a smooth nonnegative unit-integral density \(\eta\) supported there. Surface integration by parts, bilinear over the complex numbers, gives
\[
 h=a\eta\bar p+i\,\operatorname{div}_\Gamma(\eta\bar p V),\qquad
 \Re\int_\Gamma h\,u_i\,dS>\sigma .
\]
With the outgoing Dirichlet Green function of the inner exterior, set
\[
 W(y)=\int_\Gamma h(x)G_i^+(x,y)\,dS_x .
\]
It belongs to \(L^2(\Gamma)\) by the weak surface singularity. The glued Green identity for any shell mode \(v\) gives
\(\int_\Gamma h u_i=\int_\Gamma W(g-\partial_\nu v)\). Using the identity also for \(v=0\) shows that the functional \(\int W(\cdot)\) annihilates \(T\), and \(W\) is nonzero. Thus
\[
        \boxed{\operatorname{dist}_{L^2(\Gamma)}(g,T)
                    \ \ge\ \sigma/\|W\|_2>0 .}
\]
This witness uses a tangential derivative of the actual inner field even when the value alone gives zero at \(x_0\). It excludes the entire trace space, including any even and odd subspaces of dimension at least two. For the certified sphere at \(k=1\), every strictly enclosing resonant shell admits \(\sigma=0.24\); the denominator depends on the outer wall and patch. There is no uniform lower bound claimed for every smooth shell at the same \(k\). [Green transmission and patch estimate](local-neumann-trace-distance.md#the-signed-source-and-the-local-testing-kernel) · [Interval certificate](cylinder-side-mie.md)
