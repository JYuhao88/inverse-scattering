# A radiation-rank obstruction for the frozen polynomial walls

A subsequent [fixed-wall theorem](polynomial-radius-entire-fields.md) excludes every nonzero entire Dirichlet field. Its [finite-source extension](polynomial-wall-all-incident-multipoles.md) gives independence of both standing quadratures modulo finite multipoles on either frozen wall. The explicit meridian estimate below gives the earlier one-sided coefficient test.

Take the [frozen fitted pair](../experiments/baseline/refined_pair.json) as exact decimal data and illuminate it by one axial plane wave. At any positive wavenumber where its complete complex far fields hypothetically match, the real shell radiation map must have rank at least two **in each mirror sector**. On the two-dimensional span of the physical real and imaginary standing responses it is injective. At exact shell multiplicity two in a sector, its nonradiating kernel is therefore zero even if both solid domains are resonant. The result imposes no unconditional separation at multiplicity two.

Here the finite-source obstruction behind the rank statement is stronger than excluding a zero amplitude. It applies to each real linear combination of the two physical standing quadratures whose angular amplitude is a finite sum of real-center outgoing multipoles.

## The explicit complex path for each wall

The first five frozen entries are the coefficients of \(R_i(\mu)\) in \(P_0,P_2,P_4,P_6,P_8\), and the last five are the coefficients of the **gap** \(R_o-R_i\) in that order. Thus the coefficient of \(P_8\) is \(-0.39999999999999997\) for the inner wall and \(-0.58054026160570180\) for the outer one. Since the coefficient of \(\mu^8\) in \(P_8(\mu)\) is \(6435/128\), both ordinary leading coefficients are negative and nonzero. The profiles are even and real. They stay positive and strictly ordered on the real angular interval by the [existing exact rational geometry check](../experiments/certify_refined_escape.py). That check also covers independent radius-and-gap coefficient perturbations by at most \(10^{-5}\), which preserve the signs of both top coefficients.

On either complexified meridian write \(X=(t,0,z)\) with \(t=R(\mu)\sigma,\ z=R(\mu)\mu,\ \sigma^2=1-\mu^2\). Take
\[
 \mu=is,\qquad \sigma=-\sqrt{1+s^2},\qquad s\to+\infty .
\]
The value \(R(is)\) is real and tends to \(-\infty\) in both cases. Hence \(t\to+\infty\) through real values, \(\Im z\to-\infty\), and
\[
 \frac{z}{t}=-\frac{is}{\sqrt{1+s^2}}\longrightarrow-i .
\]
This path lives on the meridian's rational normalization \(\mu=(w+w^{-1})/2,\ \sigma=(w-w^{-1})/(2i)\), with \(w=i(s-\sqrt{1+s^2})\) tending to zero. It also works for every profile in the stated shape box. No high-frequency approximation is used.

For a finite collection of real sources \(y_j\) lying off the wall, the quadratic distances \(Q_j(w)=(X(w)-y_j)\cdot(X(w)-y_j)\) are rational in \(w\) and do not vanish identically, because they are positive at a real starting point. A path in the parameter sphere from that real starting point to the tail can avoid all their finitely many zeros and poles and the meridian's poles. Continue the square roots and both the outgoing and Schwarz-conjugate incoming multipoles along this path from their physical values. On the chosen tail every branch of \(r_j=\sqrt{Q_j}\) obeys
\[
 r_j^2/t^2\longrightarrow 1+(-i)^2=0,\qquad |r_j|=o(t).
\]
All nonzero \(r_j\) and their inverses have at most power growth there by algebraicity. Thus the continuation of the real part of any finite outgoing multipole field grows at most as a power of \(t\) times \(\exp(o(t))\). It is \(o(e^{k|\Im z|})\) at every fixed \(k>0\). This does not require that the individual point-source roots stay on their initial principal sheets.

For comparison, let \(H_\nu(X)=\int_{S^2}e^{ik\omega\cdot X}\,d\nu(\omega)\) for a finite complex measure \(\nu\) with no atom at \(+e_z\). The normalized absolute integrand on this tail is \(\exp(-k|\Im z|(1-\omega_z))\), bounded by one and tending to zero away from \(+e_z\). Dominated convergence against \(|\nu|\) gives \(H_\nu(X)=o(e^{k|\Im z|})\). In particular this holds for every smooth Herglotz density. For \(I(z)=\cos(kz)\) or \(\sin(kz)\), on the other hand, \(|I(z)|e^{-k|\Im z|}\to1/2\). Thus a real part of a finite outgoing multipole field cannot agree on either real polynomial wall with \(aI+H_\nu\) for nonzero real \(a\). The real-wall identity continues along the source-avoiding parameter path by the one-variable identity theorem. [General rational-wall continuation argument](rational-wall-atomic-escape.md)

## Consequences for the shell trace maps

At a hypothetical match in either standing sector set \(p=\operatorname{Re}u,\ q=\operatorname{Im}u\) in the shell, and write \(v=a p+b q\). Let \(P v\) denote the outgoing angular transform of the real outer normal trace, using the normalization of the [spectral budget](interface-spectral-budget.md). If \(P v\) is a finite multipole amplitude, the genuine real source centers lie strictly inside \(D_i\). Indeed the two-wall source identity identifies the outgoing fields of \(S_o t_o(v)\) and \(-S_i t_i(v)\). The latter is regular in the exterior and bounded up to its wall. A nonremovable point multipole would violate regularity at an exterior center, or unboundedly grow along some exterior ray at a boundary center. After discarding removable terms, both generating layers therefore agree with the finite representation in the appropriate exterior and continuously on each wall, with the minus sign on the inner one. [Localization of genuine centers](finite-source-quotient.md#localization-of-finite-multipole-centers)

For \(Jp=q,\ Jq=-p\), taking the real part of the physical layer identity gives, in the outer solid and by continuity on each wall,
\[
 \operatorname{Re}S_o t_o(v)=aI+H_{g_{Jv}},\qquad
 g_w=\frac{k}{16\pi^2}Pw .
\]
On the inner wall one may replace \(S_o t_o(v)\) by \(-S_i t_i(v)\) using the shell zero-extension identity and the zero trace there. The density \(g_{Jv}\) is smooth. The complex-path obstruction therefore forces \(a=0\) whenever \(Pv\) has a finite-source representation, including the zero representation. In quotient form, the class of \(Pp\) modulo the real finite-source amplitudes cannot lie in the real span of the class of \(Pq\).

The optical identity gives \(Pq\ne0\). If \(P(ap+bq)=0\), the new obstruction yields \(a=0\), and then \(b=0\). Hence the map \(P\) is injective on the physical span. Writing \(r_j,m_j\) for the strict count and multiplicity of the two solids and shell as in the spectral budget, every hypothetical match requires, separately in each parity,
\[
 \operatorname{rank}_{\mathbb R}P\ge2,\qquad
 \dim_{\mathbb R}\ker P\le m_s-2,\qquad
 r_o\ge r_i+r_s+m_i+2 .
\]
At exact double resonance this forces \(\dim\ker P=0\). The argument makes no claim that either physical quadrature has a finite-source representation or that either spectral inequality fails for the frozen data. Approximate finite multipole fits do not test any of these exact conditions.

## A two-angle certificate near the fitted wavenumber

Take each of the ten coefficients of the fitted inner radius and gap within \(10^{-5}\) of its recorded value, and \(|k-1|\le10^{-5}\). The bounds below apply to the physical far field everywhere in that eleven-dimensional box. With \(\mu=\omega\cdot d\), let \(A_s\) be the true amplitude for the cosine or sine standing incidence extracted from the original traveling measurement at reflected directions. Use the same two observation cosines, \(179/200\) and \(1\), for both walls and parities. Define
\[
 D_s=\operatorname{Im}\big(A_s(179/200)\,\overline{A_s(1)}\big).
\]

| Standing sector | Inner wall, strict interval for \(D_s\) | Outer wall, strict interval for \(D_s\) |
|---|---:|---:|
| Cosine (even) | \((46,208)\) | \((-786,-233)\) |
| Sine (odd) | \((207,412)\) | \((-698,-47)\) |

For the **original traveling plane wave** a different pair needs only two raw observations, with no parity projection. For \(D=\operatorname{Im}\big(A(9/25)\overline{A(1)}\big)\) the same checker certifies \(965<D_i<1311\) and \(-2114<D_o<-972\) throughout the same box. In particular these two complex observations exclude matching even if the two measurements have separately unknown nonzero constant complex gains.

All four intervals exclude zero. Their opposite signs also distinguish the walls if an unknown nonzero complex constant multiplies the entire measured amplitude, since that operation multiplies \(D_s\) by \(|c|^2\). In raw axial traveling-wave data, extracting each standing sector uses the reflected directions as well, so the four cosines needed are \(\pm179/200,\pm1\). The signed determinant uses relative phase information. [Gain invariance in Lean](../InverseScattering/RadiationGramRecovery.lean) · [Recovering standing radiations from one scan](measured-radiation-rank.md)

The [reproducible Arb checker](../experiments/certify_refined_radiation_rank.py) uses the certified uniform far-field error of the [two-wall calculation](refined-farfield-certificate.md). Reflection and averaging preserve its error radius. If \(a,b\) are the trial values of \(kA_s\) and the errors in each are at most \(e\), the error in the imaginary cross product is at most \(e(|a|+|b|)+e^2\). The checker encloses these four products with outward-rounded interval arithmetic and divides by the positive interval for \(k^2\). Run it with the same dependencies as the original certificate.

```sh
OPENBLAS_NUM_THREADS=1 python -B experiments/certify_refined_radiation_rank.py
```
