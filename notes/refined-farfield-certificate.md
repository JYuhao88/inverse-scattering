# A physical normal-trace gap for the two fitted walls

Consider the ten decimal entries in the [frozen spectral fit](../experiments/baseline/refined_pair.json) as exact rationals. The first five are the coefficients of the inner radius \(R_i\) in \(P_0,P_2,P_4,P_6,P_8\). The last five give the radial gap \(R_o-R_i\) in the same basis. Each of the ten entries can change independently by at most \(10^{-5}\), and \(1-10^{-5}\le k\le1+10^{-5}\). The incident wave is \(e^{ikz}\) of unit amplitude. Use \(u^s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\) and ordinary surface area on the unit observation sphere.

Using only the first five coefficients, a [separate accessible-sphere certificate](refined-inner-maximality.md) now treats every strictly enclosing comparison and distinguishes the reference from every connected comparison containing a specified core ball near \(k=1\).

For every pair and frequency in this box, the [interval checker](../experiments/certify_refined_farfield.py) gives the following strict lower bounds.

| Quantity | Lower bound |
|---|---:|
| Physical forward amplitude difference \(\lvert A_i(d)-A_o(d)\rvert\) | \(50\) |
| Physical amplitude difference throughout the forward cap of polar angle \(0.02\) radians | \(39\) |
| \(\|A_i-A_o\|_{L^2(S^2)}\) | \(1.39\) |
| \(\|g_o-\partial_{\nu_o}v\|_{L^2(\Gamma_o)}\) for every complex shell Dirichlet mode at \(k^2\), including \(v=0\) | \(0.2240\) |

Here \(g_o\) is the outer obstacle's physical total-field Neumann trace. The [squared Green-pairing estimate](fitted-pair-parity-trace-gap.md) gives the fourth inequality and separate cosine and sine bounds of 0.1516 and 0.1540. All three estimates apply to all linear combinations and all multiplicities. The certificate uses no spectral data. The earlier computation fitted one eigenvalue per parity close to \(1\); it did not establish double resonance in either sector.

## Converting a trial residual into a physical observation

Use a finite outgoing trial \(T=\sum_{\ell=0}^{70}c_\ell h_\ell^{(1)}(kr)P_\ell(\cos\theta)\). For a smooth positive radial graph \(R\), put \(f=(e^{ikz}+T)|_\Gamma\). For every real observation \(\omega\) the reciprocal total field for incidence \(-\omega\) has Neumann trace \(q\) and
\[
 |A_T(\omega)-A_D(\omega)|\le (4\pi)^{-1}\|f\|_{L^2(\Gamma)}\|q\|_{L^2(\Gamma)}.
\]
Indeed, the outgoing difference has boundary value \(f\). Pair it with the reciprocal total field by bilinear Green's identity. Its pairing with the outgoing part on a large sphere vanishes, and the plane-wave part gives \(4\pi\) times the outgoing amplitude. The reciprocal field is zero on the obstacle wall. [Green representation and reciprocity](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

Write \(h\le\inf_\Gamma x\cdot\nu\), \(h>0\), and \(|x|\le R_{\max}\). The three-dimensional star-combined boundary operator satisfies \(\operatorname{Re}\langle q,\mathcal A_k q\rangle\ge(h/2)\|q\|^2\) and \(\mathcal A_k q=(x\cdot\nabla+1-ik|x|)e^{-ik\omega\cdot x}\). Its right-hand side has modulus at most \(\sqrt{1+4k^2R_{\max}^2}\). Thus
\[
 \|q\|\le (2/h)\sqrt{|\Gamma|}\sqrt{1+4k^2 R_{\max}^2}.
\]
This holds for every positive \(k\), including interior Dirichlet eigenfrequencies. [Spence, Chandler-Wilde, Graham and Smyshlyaev, Theorem 1.1 and the star-combined equation](https://people.bath.ac.uk/eas25/papers/scom.pdf)

For \(|\partial_\theta R|\le T_1\), take \(L=(R_{\max}^2+T_1^2)^{1/2}\), \(J=R_{\max}L\) and \(h=R_{\min}^2/L\). Indeed \(x\cdot\nu=R^2/\sqrt{R^2+R_\theta^2}\) and the surface element is \(R\sqrt{R^2+R_\theta^2}\sin\theta\,d\theta\,d\phi\). With \(m\) the root mean square of \(f\) in the full periodic angle, evenness in \(\theta\) gives \(\|f\|^2\le2\pi^2 Jm^2\), and the area is at most \(4\pi J\). The resulting error radius is
\[
 E=\sqrt{2\pi}\,\frac{J}{h}\sqrt{1+4 k^2 R_{\max}^2}\ m .
\]
The [Lean module](../InverseScattering/TrialFarField.lean) derives this coefficient from coercivity, reciprocity and the two geometric norm bounds. The physical integral identities and the interval computation are separate inputs.

## Checking the entire boundary and parameter box

The initial least-squares fit chooses trial coefficients in binary64. Their real and imaginary components are then read as exact dyadic rationals. Nothing about the fit's accuracy or numerical conditioning enters the proof. Define
\[
 F(s,x)=e^{isx}+\sum_\ell c_\ell h_\ell^{(1)}(s)P_\ell(x),\qquad
 w_j(\theta)=\partial_s^j F(R_0(\cos\theta),\cos\theta),\quad j=0,1,2,
\]
where \(R_0\) is the central radius and the central wavenumber is one. On the strip \(|\operatorname{Im}\theta|\le\tau=1/8\), one has \(|P_\ell(\cos\theta)|\le e^{\ell\tau}\). Indeed, factoring the Legendre generating function as \((1-te^{i\theta})^{-1/2}(1-te^{-i\theta})^{-1/2}\) gives nonnegative angular Fourier coefficients with sum \(P_\ell(1)=1\), supported on orders \(-\ell,\ldots,\ell\). In particular \(|\partial_\theta P_\ell(\cos\theta)|\le\ell\) on the real axis. These facts give \(T_1\) and the strip bounds \(b=a_0-\sum_{j>0}|a_j|e^{2j\tau}>0\), \(B=|a_0|+\sum_{j>0}|a_j|e^{2j\tau}\) for the modulus of \(R_0\).

The checker bounds \(h_0,h_1\) on the strip using \(e^B/b\) and \((e^B/b)(1+1/b)\), then uses the three-term Hankel recurrence with absolute values. Derivatives use \(h_\ell'=\ell h_\ell/s-h_{\ell+1}\) and \(h_\ell''=(\ell(\ell+1)/s^2-1)h_\ell-2h_\ell'/s\). This gives computable strip bounds \(M_j\) on \(|w_j|\). For the periodic holomorphic function \(w_j(z)\overline{w_j(\bar z)}\), shifting the Fourier contours gives coefficients bounded by \(M_j^2 e^{-|m|\tau}\). The \(N=2048\) point trapezoid aliases only multiples of \(N\). Therefore its mean of \(|w_j|^2\), increased by \(2M_j^2/(e^{N\tau}-1)\), bounds the continuous squared RMS. The checker evaluates the finite sums with 256-bit Arb enclosures. [Hankel recurrences](https://dlmf.nist.gov/10.51) · [Trefethen and Weideman, Theorem 3.2](https://people.maths.ox.ac.uk/trefethen/sirev56-3_385.pdf)

Let \(\delta\) be the uncertainty in each radius coefficient, \(10^{-5}\) for the inner wall and \(2\cdot10^{-5}\) for the outer. Put \(\epsilon=10^{-5}\), \(s_*=(1-\epsilon)R_{\min}\), \(\Delta=5\delta+\epsilon R_{\max}\). On each real meridian \(|kR-R_0|\le\Delta\). For all intermediate arguments \(s\ge s_*\), \(|h_\ell(s)|\le |h_\ell(s_*)|\) by the positive polynomial in \(s^{-2}\) for \(s^2|h_\ell(s)|^2\). Differentiate the radial ODE once, with \(L_\ell=\ell(\ell+1)\), to obtain
\[
 h_\ell'''=-2h_\ell''/s+((L_\ell+2)/s^2-1)h_\ell'-2L_\ell h_\ell/s^3 .
\]
The preceding bounds give a uniform majorant \(B_3\) for \(|\partial_s^3 F|\). Taylor's formula on each real interval and the \(L^2\) triangle inequality give \(m\le\operatorname{rms}(w_0)+\Delta\operatorname{rms}(w_1)+\frac12\Delta^2\operatorname{rms}(w_2)+\Delta^3B_3/6\). [Positive Hankel square polynomial](https://dlmf.nist.gov/10.49.iv)

The computed error radii are less than \(1.030\) and \(2.545\). The two forward trial amplitudes differ by more than \(54.049\) throughout the box, using \(A_T(d)=k^{-1}\sum_\ell(-i)^{\ell+1}c_\ell\). At polar angle \(\alpha\), the trial includes \(P_\ell(\cos\alpha)\). The same Fourier weights and \(1-\cos(m\alpha)\le m^2\alpha^2/2\) bound the change in the trial difference by \(\alpha^2\sum_\ell\ell^2|c_{i,\ell}-c_{o,\ell}|/(2(1-\epsilon))\). The physical error radii are uniform in the observation direction. Multiplying the uniform cap gap by \(\sqrt{2\pi(1-\cos(0.02))}\) yields the spherical \(L^2\) bound.

## Turning the observed gap into a shell trace distance

Put \(b(\omega)=u_i(\,\cdot\,;-\omega)|_{\Gamma_o}\). For every complex Dirichlet shell mode \(v\), the bilinear Green identity in the shell gives \(\int_{\Gamma_o} b(\omega)\partial_{\nu_o}v=0\), since the reciprocal total field vanishes on the inner wall. Glue \(v\) in the shell to the outer total field outside and subtract the physical inner total field for the original incidence. This piecewise field is continuous across the outer wall, outgoing at infinity, zero on the inner wall, and has a derivative jump \(g_o-\partial_{\nu_o}v\). Green's identity in the two domains with the reciprocal inner field gives
\[
 4\pi |A_o(\omega)-A_i(\omega)|
 =\left|\int_{\Gamma_o} b(\omega)\big(g_o-\partial_{\nu_o}v\big)\,dS\right|.
\]
It holds for all modes simultaneously. In Hilbert-space notation the conjugation of the test accounts for the bilinear Green pairing.

For clarity, the checker also encloses the probe norm. Let \(G>0\) be the radial gap lower bound obtained by subtracting the absolute values of the four nonconstant gap coefficients and their uncertainties from the constant term. The Euclidean wall distance satisfies
\[
 d_*=\frac{G}{\sqrt{1+(\pi T_{1,i}/(2R_{\min,i}))^2}}\le\operatorname{dist}(\Gamma_i,\Gamma_o).
\]
Indeed \(G\le |R_o(u)-R_i(w)|+T_{1,i}\angle(u,w)\). The angle is at most \(\pi\|u-w\|/2\), and the squared point separation is \((R_o(u)-R_i(w))^2+R_o(u)R_i(w)\|u-w\|^2\). Strict radial nesting gives both radii at least \(R_{\min,i}\), so Cauchy–Schwarz yields the bound.

Write \(P=R_{\min,i}R_{\min,o}>0\). For \(x\in\Gamma_o,y\in\Gamma_i\) at angle \(\alpha\), the squared separation is at least \(\max(d_*^2,2P(1-\cos\alpha))\). The checker verifies \(d_*^2<4P\). Bounding the real free-space kernel \(\Phi_k\) in \(L^2\) over the inner wall gives
\[
 \int_{\Gamma_i}|\Phi_k(x,y)|^2\,dS_y
 \le\frac{2\pi J_i}{16\pi^2}\int_0^2\frac{dt}{\max(d_*^2,2Pt)}
 =\frac{J_i}{16\pi P}\left(1+\log\frac{4P}{d_*^2}\right).
\]
Here \(t=1-\cos\alpha\) and the area bound \(J_i\) applies to the surface measure expressed over any solid-angle coordinates. The single-layer representation and the Neumann estimate above imply
\[
 \|b(\omega)\|_{L^2(\Gamma_o)}
 \le\sqrt{4\pi J_o}\left(1+
 \frac{J_i}{h_i}\sqrt{1+4(1+\epsilon)^2 R_{\max,i}^2}
 \sqrt{\frac{1+\log(4P/d_*^2)}P}\right).
\]
Combining with the forward gap gives the original linear bound of 0.0226; the stronger table entry follows from the quadratic pairing. It quantifies exclusion of the prescribed normal derivative even if the shell spectrum in the box has high multiplicity.

## An all-frequency test after shrinking the inner wall

Take any outer wall with five coefficients independently within \(2\cdot10^{-5}\) of the fitted outer coefficients. Write its nonconstant degree-eight meridian as \(r(t)=R_o((t+t^{-1})/2)\). On the ray \(t=(39+80i)s/89\), \(s\ge1\), the [exact rational checker](../experiments/certify_refined_escape.py) proves \(|r(t)|/s>15.83\). This is the minimum distance to a real source where the continued Green kernel would have zero squared distance. Every smooth inner obstacle contained in the closed centered ball of radius \(15.83\) consequently avoids all such sources on the path. The real starting arc lies outside the ball. At large \(s\), \(|r|/s\) grows uniformly in the ray angle like a positive constant times \(s^7\). One may turn to any ray angle there, continuing the roots along the joining arc. Choose a meridian plane with nonzero projection of the incidence direction, possible by axial symmetry. Choose the final ray so the incident modulus grows as \(\exp(c k s^9)\); the scattered layer is at most \(O(s^{-8})\exp(C k s^8)\). This proves unequal far fields at every positive wavenumber and every real incident direction for this comparison class. [Layer continuation and characteristic circle proof](radial-layer-escape.md)

Writing \(r_0\) for the central outer profile and \(\delta=10^{-5}\), the Fourier bound gives \(|r(t)-r_0(t)|\le2\delta\sum_{j=0}^4 s^{2j}\). The checker proves \(|r_0(t)|^2>(15.83s+2\delta\sum_{j=0}^4 s^{2j})^2\), clears \((2s)^{16}\) and establishes polynomial positivity on \([1,2]\) and \([2,\infty)\) using rational coefficient tests. On each finite subinterval it substitutes \(s=(a+bu)/(1+u)\) and clears the positive denominator. It also proves the perturbed outer wall encloses this closed ball and that every independently perturbed inner radius in the original coefficient box has circumradius less than \(16.683\). Thus for every such pair, contracting the inner wall by a scale \(0<\lambda\le0.948\) gives all-frequency separation. The figure \(0.948\) is a sufficient scale. For the uncontracted two-wall shape box the [frequency cover](refined-frequency-band.md) reaches every positive wavenumber through 1.01, and the [normal ray argument](normal-ray-gap.md) excludes all sufficiently large wavenumbers with a uniform, qualitative threshold for the box.

## When finite outgoing trials can detect a mismatch

For a fixed pair of smooth star-shaped obstacles, every actual far-field mismatch admits a certificate of the disk-separation type above if the observation angle, multipole degree, coefficients and surface quadrature can vary. At any angle with positive physical separation, choose the wall residuals small enough in surface \(L^2\) that the sum of the two reciprocity error bounds is less than one half of that separation. Gutman and Ramm's modified Rayleigh theorem supplies finite outgoing multipoles with arbitrarily small wall residual for each body, with centers inside the obstacles. For axial incidence, averaging the trials about the axis leaves only zonal modes and can only reduce the surface norm. Finite coefficients can then be approximated by rational real and imaginary parts, retaining a strict inequality. A nearby rationally parametrized observation direction also retains it by continuity. [Gutman and Ramm, modified Rayleigh theorem](https://math.k-state.edu/~ramm/papers/482j.pdf)

For compact boxes of positive wavenumbers and strictly positive analytic polynomial radial graphs, strict inequalities obtained this way persist in open neighborhoods with the same trials. A box on which the physical data differ everywhere therefore admits a finite cover by certificates, possibly using different observation angles. One can validate the actual surface integrals of the finite trials by convergent interval quadrature in \(x=\cos\theta\), including the radial surface density. This existence argument uses the surface norm; the implemented fixed-degree checker uses the stronger periodic RMS bound and an explicit forward observation. The finite-cover argument gives no rejection criterion at an exact physical match.
