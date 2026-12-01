# Exact detuning rate of an atomic matching channel

Fix two smooth strictly nested sound-soft obstacles with connected exteriors, a common rotation axis and a common equatorial mirror. Suppose their full complex far fields under an axial plane wave agree at \(k_0>0\), and that the real axisymmetric shell eigenspace at \(\lambda_0=k_0^2\) has dimension exactly two in each mirror parity. Work in either parity and use the real standing incidence \(f\) representing \(\cos(k_0z)\) or \(\sin(k_0z)\), centered on the mirror. Let \(u[f]=p+iq\) be the resulting inner total field restricted to the shell \(\Omega\), with \(p,q\) real.

With the normalizations of the [relative phase crossing theorem](relative-phase-crossing-rates.md), let \(\mu_2(\lambda)\) be the smaller magnitude of its two negative eigenvalues for \(\lambda<\lambda_0\) close to \(\lambda_0\). For \(0<\varepsilon<e^{-e}\), set
\[
 \mathcal L(\varepsilon)=\frac{\log(1/\varepsilon)}
                                  {2\log\log(1/\varepsilon)}.
\]
There is an exact leading limit
\[
 \boxed{\quad
 \lim_{\varepsilon\downarrow0}
  \frac{\mu_2(\lambda_0-\varepsilon)\mathcal L(\varepsilon)^2}{\varepsilon}
   =2\left(\|p\|_{L^2(\Omega)}^2-
              \frac{\langle p,q\rangle_{L^2(\Omega)}^2}
                   {\|q\|_{L^2(\Omega)}^2}\right)>0 .
 \quad}                                                     \tag{1}
\]
The corresponding absolute relative eigenphase has the same limit multiplied by \(k_0/(2\pi)\). The coefficient measures the standing real shell field after its projection off the imaginary standing mode. This is a fixed-pair necessary condition for actual equal data. The curves use the full relative operators on a one-sided frequency interval.

The classical interior–exterior duality tracks phases tending to the identity at a Dirichlet frequency for a single scatterer. Here the two phases are for the relative operator, and the rate in (1) uses the point masses in the matching incidence. [Eckmann–Pillet, spectral duality for planar billiards](https://arxiv.org/abs/chao-dyn/9405001)

## Boundary factorization and the two matching traces

Use the symmetry-invariant Riesz identification of the boundary trace and its dual as in the relative phase crossing theorem. Denote that Hilbert space by \(X\). For \(\lambda=k^2\), let \(G_\lambda:X\to L^2(S^2)\) be the outer exterior Dirichlet-to-far-field operator in this identification, \(A_\lambda:X\to X\) the outgoing interface trace operator, and put \(H_\lambda=\operatorname{Re}A_\lambda+\beta\operatorname{Im}A_\lambda\) for a fixed sufficiently large \(\beta>0\). The selfadjoint angular observable is \(C_\lambda=4\pi G_\lambda H_\lambda G_\lambda^*\). In the parity under consideration \(Z=\ker H_0\) is the two-dimensional shell trace space, where the subscript \(0\) denotes evaluation at \(\lambda_0\). The operator \(H_0\) is coercive on \(Z^\perp\), and \(H'_0\) compressed to \(Z\) is the positive shell mass form. The families are differentiable in operator norm. [Interface factorization and shell mass](relative-factorization.md#the-full-crossing-form-at-a-multiply-resonant-value) · [Coercivity and the two negative eigenvalues](relative-phase-crossing-rates.md#boundary-coercivity-after-a-positive-imaginary-tilt)

In the relative angular coordinates, let \(h_a=S_o f\), with two atomic coefficients \(a_\pm\) at the opposite poles and a smooth remainder. Let \(h_r=S_o h_f\), where \(h_f\) is the nonzero smooth common incidence provided by corrected time reversal. Put \(p_a=G_0^*h_a\) and \(p_r=G_0^*h_r\), using smooth-kernel duality for the finite measure \(h_a\). These vectors are independent and span \(Z\), by the exact-double channel theorem. Define
\[
 c_a^2=\frac{|a_+|^2+|a_-|^2}{4\pi},\qquad
 M=\min_{a\in\mathbb C}\big\langle
          H'_0(p_a+a p_r),p_a+a p_r\big\rangle>0 .
 \tag{2}
\]
Write \(a_*\) for the minimizer, \(p_*=p_a+a_*p_r\), and \(m_r=\langle H'_0p_r,p_r\rangle>0\). Then \(p_*,p_r\) are orthogonal for this compressed mass form. Our first normalization of the answer is \(4\pi M/c_a^2\). [Exact-double matching incidence space](time-reversal.md#the-regular-matching-line-at-exact-multiplicity-two)

The degree-\(L\) angular projection \(\Pi_L\) satisfies
\[
 \|\Pi_L h_a\|_2=c_a L+O(1),\qquad
 \|G_0^*\Pi_L h_a-p_a\|_X\le C(L+2)D^L/L! .
 \tag{3}
\]
The second estimate follows from the acoustic Green representation on a fixed enclosing sphere and Taylor truncation of its plane-wave kernel, uniformly for unit boundary data. For the first use the spherical addition kernel \(K_L\). Its diagonal value is \((L+1)^2/(4\pi)\) and its antipodal value is \((-1)^L(L+1)/(4\pi)\). Hence the cross term of the two atoms is \(O(L)\) in the squared norm, and the smooth remainder changes the norm by \(O(1)\). This also proves the first estimate for \(e^{ik_0 x_0\cdot\omega}(h_a+a_*h_r)\) about any fixed \(x_0\), because neither atomic modulus changes. [Uniform factorial trace approximation](relative-phase-crossing-rates.md#a-lower-rate-for-the-sublinear-branch-of-a-plane-wave-match) · [Spherical-harmonic addition formula](https://dlmf.nist.gov/14.30.E9)

## Dual finite multipoles

Fix any interior point \(x_0\) of the outer solid. For every spherical polynomial \(Y\) of degree at most \(L\) and \(L^2\) norm one, there is a \(Q_Y\in X\) such that
\[
 G_0Q_Y=e^{-ik_0\omega\cdot x_0}Y(\omega),\qquad
 \|Q_Y\|_X\le C^{L+1}(L+1)^{L+C_1}.                         \tag{4}
\]
To construct it, expand \(Y=\sum_{\ell\le L,m}c_{\ell m}Y_{\ell m}\) and take the outer Dirichlet trace of the finite outgoing multipole
\[
 \sum_{\ell\le L,m} k_0 i^{\ell+1} c_{\ell m}
       h_\ell^{(1)}(k_0|x-x_0|)
                Y_{\ell m}\left(\frac{x-x_0}{|x-x_0|}\right).
\]
Take its Riesz representative in \(X\). Exterior Dirichlet uniqueness makes its known far field equal to \(G_0Q_Y\). The distance from \(x_0\) to the outer wall is positive. In the finite Hankel expansion, for \(0\le j\le\ell\),
\[
 \frac{(\ell+j)!}{j!(\ell-j)!}
       =\binom{\ell+j}{2j}\frac{(2j)!}{j!}
       \le 4^\ell(2\ell)^j
\]
when \(\ell\ge1\). The radial variable on the wall belongs to a fixed compact interval bounded away from zero, so this estimates each radial factor by \(C^{\ell+1}(\ell+1)^{\ell+C_2}\), also after one derivative. Angular \(C^1\) norms grow at most polynomially by the spherical elliptic estimates. Summing the finitely many terms with \(\sum|c_{\ell m}|^2=1\) bounds the Dirichlet \(H^1\) norm, and hence the required \(H^{1/2}\) norm, by (4). The point \(x_0\) need not lie on the axis. Pairings with vectors in the symmetry sector can use the full boundary space, or equivalently average the test. [Exact spherical Hankel formula](https://dlmf.nist.gov/10.49.E6)

In particular a unit \(Y_L\) can be chosen to give
\[
 |\langle Q_{Y_L},p_*\rangle|=c_aL+O(1),\qquad
 \|G_0Q_{Y_L}\|_2=1.
 \tag{5}
\]
Indeed the largest absolute pairing over \(Y\) is the norm of the angular projection of \(e^{ik_0\omega\cdot x_0}(h_a+a_*h_r)\). This is the translated version of (3).

The same estimates already give an approximation result for one outer obstacle, without a match. For a finite density \(h_a\) consisting of at least one atom at the two poles and a smooth remainder,
\[
 \inf\bigl\{\|h\|_2:\ \|G_0^*h-G_0^*h_a\|_X\le t\bigr\}
 \ \sim\ c_a\,\frac{\log(1/t)}{\log\log(1/t)}
 \qquad (t\downarrow0).
\]
For any fixed \(0<\delta<1\) take \(L\) equal to \(1+\delta\) times the displayed logarithmic scale for the upper bound, using \(\Pi_Lh_a\) and (3). For the lower bound take \(1-\delta\) times the scale and test the residual with (4)–(5), with \(a_*=0\). The test error is \(o(1)\) since the cost in (4) is \(t^{-(1-\delta)+o(1)}\). Let \(\delta\downarrow0\).

## Upper bound at the exact-double match

Write \(H_\varepsilon=H_{\lambda_0-\varepsilon}\) and \(G_\varepsilon=G_{\lambda_0-\varepsilon}\). In the span of the two negative angular eigenvectors of \(C_{\lambda_0-\varepsilon}\), select a unit vector \(h\) satisfying the one complex linear constraint
\[
 p_\varepsilon=G_\varepsilon^*h=b\,p_*+e,\qquad e\in Z^\perp .
\]
The form on this span is at most \(-\mu_2\) on unit vectors. Coercivity of \(H_0\) on \(Z^\perp\), \(H_0|_Z=0\), and \(\|H_\varepsilon-H_0\|=O(\varepsilon)\) give \(\|e\|\le C\sqrt{\varepsilon}|b|\), and \(b\ne0\) by strict negativity. In the expansion \(H_\varepsilon=H_0-\varepsilon H'_0+o(\varepsilon)\), discard the nonnegative term \(\langle H_0e,e\rangle\). It follows that
\[
 \mu_2\le 4\pi\varepsilon\bigl(M+o(1)\bigr)|b|^2 .
 \tag{6}
\]
Test \(p_\varepsilon=b p_*+e\) against the vector in (5) and use \(G_\varepsilon-G_0=O(\varepsilon)\). It gives
\[
 |b|\bigl(c_aL+O(1)-C\sqrt{\varepsilon}\|Q_{Y_L}\|_X\bigr)
              \le 1+C\varepsilon\|Q_{Y_L}\|_X .
\]
For \(L=\lfloor(1-\delta)\mathcal L(\varepsilon)\rfloor\) with \(0<\delta<1\), (4) makes the test cost at most
\(\varepsilon^{-(1-\delta)/2+o(1)}\). In particular both error terms tend to zero. This gives \(|b|\le(1+o(1))/(c_aL)\). Combining with (6) and then sending \(\delta\downarrow0\) proves
\[
 \limsup_{\varepsilon\downarrow0}
 \frac{\mu_2\mathcal L(\varepsilon)^2}{\varepsilon}
 \le 4\pi M/c_a^2 .
\]

## Matching lower bound and physical coefficient

Take \(L=\lceil(1+\delta)\mathcal L(\varepsilon)\rceil\). Use the angular two-dimensional trial span with generators \(h_r\) and \(\Pi_Lh_a+a_*h_r\), which are independent for small \(\varepsilon\) by the trace convergence in (3). For coefficients \(a,b\), its vector \(y=a h_r+b(\Pi_Lh_a+a_*h_r)\) has
\[
 G_\varepsilon^*y=a p_r+b p_*+e_\varepsilon(a,b),\qquad
 \|e_\varepsilon(a,b)\|=o(\sqrt\varepsilon)(|a|+|b|).
\]
In fact, (3) has error at most \(\varepsilon^{(1+\delta)/2+o(1)}\) by the factorial bound, and the frequency change costs \(O(\varepsilon L)\). As \(H_0\) annihilates the two limiting traces, the \(H_0\) term is quadratic in the error. The positive first-order form on the span therefore gives
\[
 \langle-C_{\lambda_0-\varepsilon}y,y\rangle
 \ge 4\pi\varepsilon(1-o(1))(m_r |a|^2+M|b|^2)
\]
uniformly in \(a,b\). Cauchy–Schwarz and (3) give
\[
 \|y\|_2^2
 \le(m_r|a|^2+M|b|^2)
     \left(\frac{\|h_r\|_2^2}{m_r}+
                \frac{\|\Pi_Lh_a+a_*h_r\|_2^2}{M}\right)
 =(m_r|a|^2+M|b|^2)\frac{c_a^2 L^2}{M}(1+o(1)).
\]
The min–max principle for \(-C_{\lambda_0-\varepsilon}\) and then \(\delta\downarrow0\) give the reverse limit.

For the normalized cosine and sine atoms, \(|a_\pm|=1/2\) and \(c_a^2=1/(8\pi)\). The physical traces of \(u[f]\) and \(u[h_f]\) are \(4\pi p_a,4\pi p_r\). The shell mass identity and \(u[h_f]=\overline{u[f]}-u[f]=-2iq\) therefore give \(M=(16\pi^2)^{-1}\min_{a}\|p+i q-2ia q\|^2_{L^2(\Omega)}\). This minimum gives (1), and is strictly positive by real independence of the standing quadratures. Conversion to the absolute eigenphase uses \(\sin\theta+\beta(1-\cos\theta)=\theta+O(\theta^2)\) and the relative-unitary normalization. [Time reversal of real standing data](time-reversal.md#the-corrected-incidence-is-an-involution) · [Relative eigenphase conversion](relative-phase-crossing-rates.md#exact-detuning-rates-without-an-isolated-angular-eigenvalue)

The two detuning rates also determine the determinant of the real shell mass Gram matrix of \(p,q\). Write \(d_1=\lim_{\varepsilon\downarrow0}\mu_1/\varepsilon\), \(d_2=\lim_{\varepsilon\downarrow0}\mu_2\mathcal L(\varepsilon)^2/\varepsilon\), \(A=F_o f\), and \(\kappa_0=k_0/(2\pi)\). The regular first-order rate is \(d_1=4\pi m_r/\|h_r\|^2\). Here \(m_r=\|q\|^2/(4\pi^2)\) and \(\|h_r\|=\|h_f\|=\kappa_0\|A\|\). Therefore
\[
  \|p\|^2\|q\|^2-\langle p,q\rangle^2
     =\frac{\pi\kappa_0^2}{2}\|A\|_{L^2(S^2)}^2 d_1 d_2 .
\]
[Regular crossing rate](relative-phase-crossing-rates.md#exact-detuning-rates-without-an-isolated-angular-eigenvalue)

The upper bound uses exact far fields of interior-centered finite trial multipoles, which produce inexpensive angular dual tests at the optimal leading degree \(L\). The limit does not imply that an arbitrary given pair satisfies the matching hypothesis, or that its two required shell traces can exist at the prescribed exact frequency.
