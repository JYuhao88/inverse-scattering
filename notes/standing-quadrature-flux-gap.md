# A test on every real quadrature of the physical pressure traces

Fix a real wavenumber \(k>0\). The two prescribed sound-soft obstacles are strictly nested, smooth, have connected exteriors, and share a mirror taking the incident axial direction \(d\) to \(-d\). Use the origin on the mirror so this reflection preserves \(\cos(kd\cdot x)\) and negates \(\sin(kd\cdot x)\). For either of these two real incident fields denote the complex outer total normal trace by \(g\), the orthogonal residual of \(g\) off the whole complex shell Neumann trace space by \(r\), and the inner minus outer far-field row for this incidence by \(a\). All measures on surfaces and on the unit sphere are ordinary area. These two standing observations are recovered by reflection of the *same* traveling-wave experiment.

The norm of a complex residual alone can be positive while some real quadrature lies exactly in the target space. The radiation flux supplies a separate test for that possibility. Denote by \(T_{\mathbb R}\) the real shell trace space in the chosen mirror parity. Let \(S\) be the outgoing single layer of the inner Dirichlet Green function traced on the outer wall, and \(b=\int_{\Gamma_o}r\,Sr\) the **bilinear** quantity. For every real \(\theta\),
\[
 2\,\|Sr\|_2\,
 \operatorname{dist}_{L^2(\Gamma_o;\mathbb R)}
       (\Re(e^{i\theta}g),T_{\mathbb R})
 \ \ge\ k\|a\|_{L^2(S^2)}^2-|b| .                                 \tag{1}
\]
The numerator is determined by the two far-field rows being compared under the original traveling wave. Writing \(F=(A_i-A_o)(d,d)\) and \(B=(A_i-A_o)(-d,d)\), one has \(b=2\pi(F+B)\) in the cosine sector and \(b=2\pi(F-B)\) in the sine sector. In the second formula the standing sine is normalized by \(1/(2i)\). Its bilinear square accounts for the minus sign relative to the odd projection of the traveling trace. [Green pairing and the two receivers](fitted-pair-parity-trace-gap.md)

## Flux with a real quadrature as test

The layer of \(r\) has Dirichlet value zero on the inner solid, equals the physical total-field difference outside the outer wall, and has derivative jump \(r\) there. Its exterior far field is \(a\), and its interface value \(Sr\) equals the actual inner total field there. Green's formula using the conjugate field, with the outgoing normalization \(e^{ikR}/R\), gives
\[
  \Im\int_{\Gamma_o}\bar r\,Sr=k\int_{S^2}|a|^2 .                   \tag{2}
\]
The sign comes from the shell-side minus outer-side derivative at the wall. The imaginary flux on a remote sphere equals the imaginary part of this pairing. [Layer flux identity](relative-factorization.md#a-bounded-interface-operator-at-resonance)

Set \(z=e^{i\theta}r\). Adding the sesquilinear and bilinear pairings gives
\[
 2\int_{\Gamma_o}\Re(z)\,S z
       =\int_{\Gamma_o}\bar r\,S r+e^{2i\theta} b.
\]
Taking imaginary parts and applying Cauchy–Schwarz bounds the left side by \(2\|\Re z\|_2\|Sr\|_2\), while (2) bounds the right side below by the numerator of (1). The orthogonal projection onto the full shell trace space commutes with conjugation since the shell operator is real, and with mirror reflection since the walls are invariant. Hence \(\Re z\) is the **optimal real residual** for the tested quadrature, proving (1).

An upper bound \(P\) on \(\|Sr\|_2\) is enough. The [reciprocal bound on the physical inner field](refined-farfield-certificate.md#turning-the-observed-gap-into-a-shell-trace-distance) for a unit traveling wave works for each real standing wave by taking the half-sum or the difference divided by \(2i\) of the two opposite fields. It is valid at arbitrary shell multiplicity.

A positive right side in each parity gives more than four individual tests. If their certified lower bounds after division by \(2P\) are \(l_e,l_o>0\), then every real combination of the four quadratures obeys
\[
 \operatorname{dist}(a_e\Re g_e+b_e\Im g_e+a_o\Re g_o+b_o\Im g_o,T_{\rm full,\mathbb R})^2
 \ \ge\ l_e^2(a_e^2+b_e^2)+l_o^2(a_o^2+b_o^2).
\]
Indeed each sector combination is a real multiple of a unit-phase quadrature, and the two projected residuals are orthogonal by their opposite parities. The inequality estimates the smallest singular value of the four-column physical trace map **after** removing all shell traces.

The [tuned double-resonance family](double-ring-quadrature-flux.md) gives an instance of this test on actual three-dimensional shells with two even and two odd modes. The [complex pairing identity](standing-quadrature-complex-pairing.md) also recovers the real part of the sesquilinear pairing from the same observations.

## Certifying the energy from the single measured row

For an axial fit with certified outgoing Legendre coefficients \(c_{j,\ell}\) of the two numerical trials, \(u_j^{\rm trial,sc}=\sum c_{j,\ell}h_\ell^{(1)}(kr)P_\ell(\mu)\), put \(t_\ell=(-i)^{\ell+1}(c_{i,\ell}-c_{o,\ell})\). For the selected parity let \(N=\sqrt{4\pi\sum |t_\ell|^2/(2\ell+1)}\) and \(Z=\sum t_\ell\), both sums in that parity only. The norm uses Legendre orthogonality; the unit sine factor does not change \(N\). Suppose the physical row differs from the trial difference by at most \(E\) uniformly in angle, with trials and errors expressed in the physical units of the current cell. Mirror projection preserves the same uniform error. At a single \(k\) this yields
\[
 k\|a\|_2^2\ge k\,[N/k-\sqrt{4\pi}\,E]_+^2,\qquad
 |b|\le4\pi(|Z|/k+E).
\]
On an interval use its upper \(k\) in the lower estimate of \(N/k\), its lower \(k\) in the upper estimate of \(|Z|/k\), and its lower \(k\) ahead of the squared lower bound. When a frequency cell is rescaled to center one, convert its trial and error amplitudes back to physical units before using the flux. The two terms can be resolved by refining the frequency cells while keeping every wall coefficient free over the full prescribed box.

## Four real columns in the fitted nonspherical box

Keep the [ten-coefficient box](fitted-pair-parity-trace-gap.md) and \(1-10^{-5}\le k\le1+10^{-5}\). Four closed frequency cells cover that whole interval, retaining the full independent widths on every shape coefficient in each cell. For the cosine and sine standing waves respectively the validated lower bounds on \(k\|a\|^2\) exceed 591.6020 and 591.6229. The corresponding upper bounds on \(|b|\) are 356.6281 and 366.1102, and the common upper bound on \(\|Sr\|\) is 28035. In every cell compute the quotient (1) before taking the minimum. The [Arb checker](../experiments/certify_fitted_quadrature_flux.py) certifies
\[
       l_e>0.00419,\qquad l_o>0.004022.
\]
In particular every normalized real combination of the four physical quadratures has distance greater than 0.004022 from the entire real shell trace space throughout this box. These values have physical surface \(L^2\) units. Comparison with the larger [complex standing trace estimates](fitted-pair-parity-trace-gap.md) must allow that one may choose the most nearly matching real phase here. The use of a coefficient box permits both walls to vary and makes no claim about exact spectral multiplicities of those fitted shapes.

Reproduce the numerical conclusion from the repository root with the same NumPy, SciPy and python-flint environment as the other fitted-pair certificates.

```sh
OPENBLAS_NUM_THREADS=1 python -B experiments/certify_fitted_quadrature_flux.py
```
