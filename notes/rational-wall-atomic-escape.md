# A rational radial wall forces two independent radiating traces

Fix \(k>0\), a real unit vector \(d\), and a bounded smooth sound-soft body with connected exterior. Suppose a nonempty arc of its wall, in a plane through \(c\) spanned by \(d\) and a real unit vector \(e\perp d\), has the parametrization
\[
 X(w)=c+t(w)e+z(w)d,\qquad
 \mu(w)=(w+w^{-1})/2,\quad \sigma(w)=(w-w^{-1})/(2i),
 \qquad (t,z)=R(w)(\sigma,\mu).
\]
Here \(R\) is rational in \(w\), has no pole on the unit circle, and is real and positive there. The physical arc is parametrized by an open interval of the unit circle. An axisymmetric positive polynomial or rational radial profile \(R(\mu)\) is an example. More generally, restricting a polynomial in the three unit direction coordinates to any great circle gives such an \(R(w)\). The reference center need not be the origin for the incident plane wave.

Let \(p,q\) be the real and imaginary parts of the physical total field for a specified incidence. Denote by \(P v\) the unnormalized radiation pattern of its real Neumann trace:
\[
 P v(\omega)=\int_{\partial D} e^{-ik\omega\cdot y}\,\partial_\nu v(y)\,dS_y.
\]
Let \(\mathcal M\) consist of all finite sums of far fields of finite-order outgoing multipoles at real centers. The centers and orders can vary with the pattern. This is a complex vector space, and we also regard it as a real subspace.

* For a real standing incidence \(I=\sin(kd\cdot x)\) or \(\cos(kd\cdot x)\), \(P(ap+bq)\in\mathcal M\), \(a,b\in\mathbb R\), implies \(a=0\). The actual radiations \(Pp,Pq\) are linearly independent over \(\mathbb R\). The image of \(Pp\) modulo \(\mathcal M\) lies outside the real span of the image of \(Pq\).
* For traveling incidence \(I=e^{ikd\cdot x}\), \(P(ap+bq)\in\mathcal M\) implies \(a=b=0\). In this case both real trace radiations are independent **in the quotient**.

These statements refer to the physical quadratures of one obstacle. In a strictly nested far-field match their restrictions are shell modes with the actual normal traces. If either wall has the indicated arc, the standing conclusion applies to each matching real incidence. With axial incidence and a common equatorial mirror both parities supply such a match. No upper bound on the shell multiplicity enters. [Classical matching](shell-matching.md) · [Finite-source radiation space](finite-point-sources.md)

## Identifying the atomic coefficient on the wall

Let \(S\) be the outgoing single layer of the real Neumann traces, and abbreviate \(S(\partial_\nu v)\) to \(S v\). The interior identity is \(S p+iS q=I\). For a real trace, \(\operatorname{Im}S v=H_{g_v}\) on real space, with \(H_g(x)=\int_{S^2}e^{ik\omega\cdot x}g(\omega)\,dS_\omega\) and \(g_v=k P v/(16\pi^2)\). This follows by integrating the plane-wave kernel over the unit sphere. Thus, including the wall by continuity, for \(v=ap+bq\) one has
\[
  \operatorname{Re}S v=a\,\operatorname{Re} I+b\,\operatorname{Im} I
                          +H_{a g_q-b g_p}.
\]
The Herglotz density is smooth. If \(Pv\) is a finite-source radiation, the exterior layer \(S v\) is a finite outgoing multipole field off its centers, by the far-field expansion, Rellich and unique continuation. The factor \(4\pi\) between the chosen \(P\) and the layer far field has no effect. On a real wall subarc missing the finitely many centers the left side is therefore the half-sum of the finite outgoing expression and its Schwarz conjugate. The latter uses incoming exponentials and conjugated coefficients. For an inner wall use its own physical outward trace. The match gives the same \(P\) on the two walls on the physical real span, by the shell zero-extension identity with opposite signs of the two inner normal conventions. [Layer formula, jump and normalization](resonant-incidence-test.md) · [Two-wall angular identity](fixed-frequency-scattering.md)

## Escaping with a real transverse coordinate

The rational function \(t(w)\) is nonconstant: it vanishes at \(w=1,-1\) and has nonzero real values elsewhere on a physical half-circle. Choose any pole \(w_*\) on the Riemann sphere. It lies off the unit circle. In a local coordinate at this pole, \(1/t\) has a zero of finite order. Taking a local root of its nonvanishing factor gives a branch \(w(t)\to w_*\) for all sufficiently large positive **real** \(t\). The axial slope has the limit
\[
 \frac{z(w(t))}{t}=\frac{\mu(w(t))}{\sigma(w(t))}
   \longrightarrow \alpha=i\frac{w_*^2+1}{w_*^2-1},\qquad \operatorname{Im}\alpha\ne0 .
\]
At infinity the value is \(i\), and at zero it is \(-i\). At any other pole, the Cayley transform in the display is real only when \(|w_*|=1\), which is excluded. In particular \(\tau=|\operatorname{Im}z|\) grows linearly in \(t\).

For a real source \(y_j\) the squared complex distance \(Q_j(w)=(X(w)-y_j)\cdot(X(w)-y_j)\) is rational with the bilinear dot product. It is positive on some real wall subarc, so it is not identically zero. Remove its finitely many zeros and poles and those of \(t,z\), for all sources. The remaining punctured parameter sphere is connected. Continue the wall identity from the real subarc to one point of the terminal branch along a path in that complement, then along its real-\(t\) tail. Continue each square root from its positive physical germ. Herglotz and incident terms are entire in \(X\). The analytic identity continues on the path; either sign of the resulting square roots satisfies the needed bound.

Put \(q_j=\sqrt{Q_j(w(t))}/t\). Its square tends to \(1+\alpha^2\). If \(\beta^2=1+\alpha^2\), then \(|\operatorname{Im}q_j|\to|\operatorname{Im}\beta|\), since for every \(q\) one has \(2(\operatorname{Im}q)^2=|q^2|-\operatorname{Re}(q^2)\). To see the **strict** deficit, writing \(\alpha=x+iy,\ \beta=h+iv\) gives
\[
 (y^2-v^2)(h^2+y^2)=y^2>0 .
\]
In particular \(|v|<|y|\), also when \(\beta=0\). Rational coefficients of each multipole in \(X,\sqrt{Q_j},1/\sqrt{Q_j}\) have at most polynomial growth on this algebraic branch. This follows directly by taking a further local root of the parameter at the finite-order zeros or poles of \(Q_j\) at \(w_*\). Both outgoing and incoming exponential factors consequently have magnitude at most \(\exp(k(|\operatorname{Im}\alpha|-\delta)t)\) on a sufficiently late tail, with \(\delta>0\) smaller than half the limiting speed gap. The [Lean estimates](../InverseScattering/ComplexRaySpeed.lean) also turn convergence of the squared distances into an eventual speed gap and absorb a polynomial prefactor into the exponential deficit. The continued left side divided by \(\exp(k\tau)\) tends to zero.

## A smooth correction cannot cancel the atomic term

Only the axial component of \(X\) has nonzero imaginary part on the terminal branch. With \(\varepsilon=\operatorname{sgn}\operatorname{Im}z\), eventually fixed, the entire correction satisfies
\[
 e^{-k\tau}|H_g(X)|
 \le\int_{S^2}\exp[-k\tau(1+\varepsilon\,d\cdot\omega)]\,|g(\omega)|\,dS_\omega
 \longrightarrow0 .
\]
The integrand is bounded by one against the finite measure \(|g|dS\); it tends to zero away from the single pole \(-\varepsilon d\), which has zero mass. The same argument works for any finite complex angular measure whose total variation has no atom there. In contrast, for real \(A,B\) the normalized modulus of \(A\cos(kd\cdot X)+B\sin(kd\cdot X)\) tends to \(\sqrt{A^2+B^2}/2\). Expanding in the two exponentials proves this even when \(\operatorname{Re}z\) is unbounded. For a real standing incidence this leaves precisely \(|a|/2\). For traveling incidence it leaves \(\sqrt{a^2+b^2}/2\). The wall identity proves the two finite-source implications. [Standing-wave growth in Lean](../InverseScattering/StandingAtomicLimit.lean) · [Sphere measure and Herglotz limits in Lean](../InverseScattering/HerglotzAtomicLimit.lean) · [Normalized limits and radiation ranks in Lean](../InverseScattering/AtomicWallEscape.lean)

For standing incidence one further needs \(Pq\ne0\). The optical identity gives \(-\int_{\partial D} I\,\partial_\nu q=k\|A^\infty\|_{L^2(S^2)}^2>0\). The physical standing wave must scatter since its nodal planes cannot contain the wall of a bounded open body. If \(Pq=0\), testing against the same standing plane-wave combination makes the integral zero. Thus a zero radiating combination first forces \(a=0\) and then \(b=0\). The argument leaves open whether \(Pq\) itself can be a **nonzero** finite-source radiation for a general body of this class. [Optical identity and trace test](interface-spectral-budget.md#which-part-of-the-budget-is-used-by-a-physical-match)

## Consequence for a multiply resonant shell

Use the strict solid and shell eigenvalue counts \(r_o,r_i,r_s\), the solid inner multiplicity \(m_i\) and the real shell multiplicity \(m_s\) in one standing sector. A match with a wall of the indicated class forces
\[
 \operatorname{rank}_{\mathbb R}P\ge2,\qquad
 \dim\ker P\le m_s-2,\qquad r_o\ge r_i+r_s+m_i+2 .
\]
Hence a budget with at most one spare dimension excludes the pair even if both solids and both symmetry sectors resonate. When \(m_s=2\), every nonzero shell mode in that sector radiates. A budget allowing two independent radiations still requires testing the actual Neumann trace. The corresponding all-frequency application to the repository's two variable radial profiles is detailed in the [fitted-wall calculation](polynomial-wall-trace-rank.md). [Interface dimension budget](interface-spectral-budget.md)

## Stability on a compact frequency band

Fix a center and take the smooth positive radial graphs over the unit sphere, with the \(C^\infty\) topology. For an individual standing incident wave and its physical quadratures, form the real \(2\times2\) matrix \(G(D,k,d)\) of the two columns \(Pp,Pq\) in the real Hilbert space underlying \(L^2(S^2;\mathbb C)\). It is positive definite precisely when these two columns are real linearly independent. One can obtain them directly from the measured standing-wave amplitude \(A\). With \(\mathcal C A(\omega)=\overline{A(-\omega)}\) and the normalization above,
\[
 Pp=-2\pi(A+\mathcal C A),\qquad Pq=2\pi i(A-\mathcal C A).
\]
The [measured Gram criterion](measured-radiation-rank.md) gives its two eigenvalues and an aperture test. Thus \(G\) varies continuously with the shape, the positive wavenumber and the incidence direction. For the standing wave the two plane-wave boundary data used in forming \(A\) vary continuously in the moving-boundary chart. [Dalla Riva, Luzzini and Musolino, Theorem 4.5](https://arxiv.org/pdf/2110.05393#page=12)

Let \(K\subset(0,\infty)\) be a nonempty compact interval. For a spherical-polynomial radial graph the minimum of \(\lambda_{\min}(G)\) over \(K\times S^2\) and the two standing incidences is positive. Indeed every great circle through the chosen axial direction has a rational parametrization as above, so every matrix in this compact family is positive definite. The same positive-rank condition holds in a neighborhood of that shape, by joint continuity and compactness. Positive spherical-polynomial profiles are dense among positive smooth profiles: their spherical harmonic truncations converge in every smooth seminorm and are eventually positive. Truncation also preserves rotations and mirror symmetries of a profile. The bandwise condition is therefore open dense, including within a chart with these prescribed symmetries. Intersecting the conditions for \(K=[1/n,n]\), \(n\ge2\), gives a residual set with ordinary radiation rank two simultaneously for every positive frequency and every incidence direction.

For the concrete rational fitted walls this gives rank two throughout any prescribed compact band for all sufficiently small smooth shape perturbations. The neighborhood and the positive lower bound can depend on the band. This argument concerns ordinary rank. The finite-source space contains every centered finite angular sum, which is dense in angular \(L^2\), so the algebraic quotient assertion above supplies no positive quotient distance in that norm. When the shell has dimension and rank two, the [angular and Cauchy residual](gram-cauchy-recovery.md) determines whether the actual measured trace matches.
