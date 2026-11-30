# Uniform trace and spectral bounds from concentric spherical shells

## At least half the physical trace norm survives every resonance

Use the spherical outer wall of radius \(b\), inner radius \(a\in(0,b)\), \(x=kb>0\), the axial plane wave, dimensionless outer traces \(b\partial_\nu u\), and probability measure on the outer sphere. Let \(G\) be the joint real \(L^2\) norm of the four physical standing quadratures; let \(\delta\) be the square root of the sum of their four squared distances to the real shell eigentrace spaces in their own parities. Uniformly in \(a,b,k\),
\[
      \boxed{\quad\delta\ge G/2,\qquad
      \frac{\delta^2}{G^2}\ \ge\
       1-\frac{16\sqrt{4x^2+1}}{x^2}\quad(x\ge2).\quad}             \tag{1}
\]
In particular the relative distance tends to one at high \(kb\), uniformly in the inner radius, including along exact double crossings.

Let \(S\) be the resonant angular degrees. For each \(\ell\in S\) its entire real axisymmetric normal trace space in that degree is spanned by \(P_\ell(\cos\theta)\); the radial normal derivative is nonzero by ODE uniqueness. Rotation-averaging also shows that permitting modes with nonzero azimuthal order does not improve the approximation of the axial physical traces. The [physical Wronskian coefficient](physical-quadratic-trace-moments.md#explicit-3d-spherical-certificate) is nonzero in every degree. By orthogonality, using \(F_\ell=x^2|h_\ell^{(1)}(x)|^2\),
\[
 w_\ell=\frac{2\ell+1}{F_\ell(x)},\qquad
 G^2=\sum_{\ell\ge0}w_\ell,\qquad \delta^2=\sum_{\ell\notin S} w_\ell .
\]
Any two members \(\ell<m\) of \(S\) differ by at least three. Indeed, \(h_{j+1}^{(1)}/h_j^{(1)}\) lies in the open lower half-plane by the adjacent Wronskian: the imaginary part of the numerator times the conjugate of the denominator is \(-1/x^2\). Its argument tends to zero at \(0^+\) and to \(-\pi/2\) at infinity by the spherical asymptotics. Summing adjacent argument differences therefore gives total variation \((m-\ell)\pi/2\) for the increasing phase difference. For finite \(0<s<t\), strict positivity of the derivative on the whole positive axis gives
\[
0<\int_s^t(F_\ell^{-1}-F_m^{-1})\,dx<(m-\ell)\pi/2.
\]
If both orders resonate, the integral is an integer multiple of \(\pi\), so \(m-\ell>2\). [Recurrences and Wronskians](https://dlmf.nist.gov/10.51) · [Modulus and phase derivative](spherical-shell-angular-multiplicity.md)

Charge each resonant \(\ell\ge1\) to the missing degree \(\ell-1\). Since \(F_\ell\ge F_{\ell-1}\), its weight is at most \((2\ell+1)/(2\ell-1)\le3\) times the charged weight. If zero is resonant, charge it to 1. In that event \(k(b-a)\) is a positive multiple of \(\pi\), so \(x>\pi\) and \(w_1=3/(1+x^{-2})>w_0=1\). All charges go to distinct missing modes, including the zero charge because 2 cannot be resonant with 0. Thus the removed energy is at most three times the retained energy, giving the first bound. [Lean charging map and energy estimate](../InverseScattering/ShellAngularPacking.lean)

For the second bound use [at most two angular orders](spherical-shell-angular-multiplicity.md), together with \(\ell(\ell+1)<x^2\) for any resonant \(\ell\) by the radial Rayleigh quotient. Each removed weight is at most \(\sqrt{4x^2+1}\). For \(\ell\le\lfloor x/2\rfloor\), \(x\ge2\), one has \(\ell(\ell+1)/x^2\le1/2\). Writing \(A_p\) for the coefficient of \(x^{-2p}\), the factorial formula gives \(A_{p+1}/A_p=(2p+1)[\ell(\ell+1)-p(p+1)]/[2(p+1)]\). Consecutive terms consequently have ratio at most \(\ell(\ell+1)/x^2\), so \(F_\ell(x)\le2\). Hence \(G^2\ge(\lfloor x/2\rfloor+1)^2/2\ge x^2/8\), which gives (1). The high-frequency conclusion uses the uniform two-order bound rather than the full spherical-harmonic multiplicity of an eigenvalue.

## Simultaneously perturb both walls, with no derivative bounds

Given \(K>0\), there is \(\epsilon(K)>0\) with the following property, uniform over **every nominal core radius** \(0\le a\le1\). Work in outer-radius units and use concentric reference balls. Suppose the actual bounded smooth obstacles are strictly nested, coaxial and symmetric in their common equatorial plane, have connected exteriors, and satisfy
\[
 B_{a-\epsilon}\subset D_i\subset B_{a+\epsilon},
 \qquad B_{1-\epsilon}\subset D_o\subset B_{1+\epsilon}.
\]
Here a ball of nonpositive radius imposes no lower inclusion. At \(0<k\le K\) the total real dimension of the axisymmetric shell eigenspace at \(k^2\) is at most two. This rules out matching of a single axial wave, which requires four independent real shell modes. The wall graphs may have arbitrarily large derivatives, and radial parametrizations are unnecessary. A common change of length scale replaces \(k\) by the wavenumber times the reference outer radius. [Four-mode necessity](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

For a proof by contradiction take shrinking tolerances, nominal radii \(a_j\to a_*\in[0,1]\) and frequencies \(k_j\to k_*\in[0,K]\). The shell sits between the smaller and larger concentric annuli with the endpoint radii given by these inclusions. By extension of Dirichlet functions by zero their ordered axisymmetric eigenvalues bracket the respective eigenvalues of the moving shell. If \(A_j^-\subset\Omega_j\subset A_j^+\), the inequalities for each ordered eigenvalue are \(\lambda_n(A_j^+)\le\lambda_n(\Omega_j)\le\lambda_n(A_j^-)\), because zero extension is an isometry for the energy and mass forms on trial spaces. It preserves the symmetries. For \(a_*<1\) each ordered comparison eigenvalue tends to the corresponding eigenvalue of the limiting spherical shell, or the ball at zero core radius. For positive limiting core radius this follows by pulling the variational forms back by a smooth radial affine map. At zero radius the same convergence follows from the zero \(H^1\) capacity of a point in three dimensions: cut smooth test functions off inside radius \(2h\) using a radial cutoff of gradient \(O(1/h)\) and changed volume \(O(h^3)\), then apply the variational principle on finite-dimensional smooth trial spaces. A change of outer radius is absorbed by scaling. The indices in a bounded band are uniformly bounded from above by comparison with a fixed containing ball. Three equal moving eigenvalues would force three equal limiting ones, contrary to the no-triple theorem or ball simplicity within the axisymmetric sector. At \(a_*=1\), the containing annulus has thickness tending to zero, and its first eigenvalue is \(\pi^2/(\text{thickness})^2\). Indeed, positivity and simplicity of the first Dirichlet eigenfunction make it radial by rotation invariance, and \(v(r)=r u(r)\) obeys \(-v''=\lambda v\) with both endpoints zero on the interval of that thickness. It eventually has no eigenvalue in the band. This proves the assertion including the two endpoint degenerations.

For any **fixed algebraic nominal ratio** \(a\in(0,1)\), the same argument gives a tolerance depending on \(K,a\) for which each axisymmetric eigenspace has dimension at most one. In that case the two moving obstacles only need common rotational symmetry. Even without a mirror the traveling plane wave has independent real and imaginary total fields on the shell at a match. Any real linear dependence propagates into the inner exterior by unique continuation, where the outgoing correction tends to zero along the positive incident ray. For a real relation \(A\operatorname{Re}u+B\operatorname{Im}u=0\), evaluation at distances \(2\pi n/k\) and \((2\pi n+\pi/2)/k\), followed by \(n\to\infty\), gives \(A=B=0\). The preceding inclusions then exclude the match. No uniform simplicity over all radii is claimed.

## An explicit interval for nonspherical pairs

In fixed length units it suffices that \(\overline D_i\subset B_{1.15}\) and
\[
                  B_{6.65}\subset D_o\subset B_{7.35}.
\]
For every \(0.94\le k\le1.04\) there is **at most one axisymmetric shell mode per parity in this entire closed band**, counting multiplicities (equivalently, count eigenvalues in \([0.94^2,1.04^2]\)). Axial incidence therefore cannot give a match in this band. The inner obstacle can have any allowed shape inside the indicated ball, including a toroidal hole. These inclusions also contain the exact spherical crossing with \(N=2\) in the [explicit formula](spherical-shell-angular-multiplicity.md#the-bound-two-is-attained).

The shell is contained in \(B_{7.35}\) and contains \(1.15<r<6.65\). Up to \(1.04^2\) the containing ball has three even and two odd axisymmetric modes. Strictly below \(0.94^2\) the contained annulus has two even and one odd. The min–max inequalities in each parity give the claimed differences. To verify the counts, integrate the unwrapped phase derivative \(1/F_\ell(x)\) from \(ka\) to \(kb\), starting at zero argument for the ball. The radial Sturm oscillation theorem, or the sine of the increasing phase difference for the solution vanishing at the inner endpoint, gives the floor of this phase increment divided by \(\pi\) away from endpoint eigenvalues. For the ball the regular \(j_\ell\) starts at zero phase relative to the limiting Hankel argument. Each integrand is nondecreasing, so left and right Riemann sums give rigorous enclosures. The checker uses 512 cells, directed Arb arithmetic and the centrifugal lower bound to discard \(\ell\ge8\). It verifies the two full degree counts \((2,1,1,1,0,0,0,0)\) and \((1,1,1,0,0,0,0,0)\), including strict endpoint gaps. [Executable interval certificate](../experiments/certify_spherical_shell_window.py)
