# How many positive-resolvent steps distinguish a detuned frequency?

Fix the two smooth walls and the incident plane wave, and suppose they match at a positive energy \(\lambda_0=k_0^2\). This is a conditional analysis of an arbitrary possible match, including multiple shell eigenspaces. The [Chebyshev test](yukawa-chebyshev-filter.md) compares its polynomial mass \(J_n(\lambda)\), for odd \(n\), with \(m(\lambda)=\|K_\lambda p(\lambda)\|^2\). Here \(p(\lambda)\) is the physical outer Neumann trace at energy \(\lambda\), and the bounded shell impedance coefficient is fixed and positive. Varying \(\lambda\) varies both \(p\) and the maps. Write \(\Delta(\lambda)\) for the difference of the two full far fields in \(L^2(S^2)\). All differentiations below are in energy.

The first successful odd index has order \(1/|\lambda-\lambda_0|\). More precisely, there are real constants \(\alpha>0,\ \beta,\ \gamma>0\) such that along either side \(s=\operatorname{sgn}(\lambda-\lambda_0)\), the first index \(n_*(\lambda)\) with \(J_n(\lambda)>m(\lambda)\) satisfies
\[
   |\lambda-\lambda_0|\,n_*(\lambda)\longrightarrow
      \frac{-s\beta+\sqrt{\beta^2+4\alpha\gamma}}{2\alpha}.
                                                               \tag{1}
\]
Restricting to the monotone subsequence \(3^j\) preserves the order with a rounding factor at most three asymptotically. The coefficients measuring the slopes are
\[
 \alpha=\frac{\|\Delta'(\lambda_0)\|^2}{3k_0},\qquad
 \gamma=2k_0^3\|G(\lambda_0)A'(\lambda_0)p(\lambda_0)\|^2.
\]
The expression for \(\gamma\) differentiates the interface operator at fixed density. The energy derivative of the physical far field in \(\alpha\) includes the variation of the trace. Its nonvanishing follows by pairing \(A'p+Ap'\) with the matching \(p\). The first term gives the strictly positive shell mass and \(A^*p=0\) eliminates the second. The normal trace of a nonzero incident plane wave cannot vanish identically, by boundary Cauchy uniqueness and the radiation condition. Injectivity of the outer Dirichlet-to-far-field map then gives \(\Delta'(\lambda_0)\ne0\). [Shell crossing form](relative-factorization.md#the-full-crossing-form-at-a-multiply-resonant-value)

## A frequency-uniform expansion

Let \(\nu_\lambda\) be the spectral measure of \(v_\lambda\) in its Cayley coordinate \(x=(t-\lambda)/(t+\lambda)\). On some common interval about zero it has a jointly smooth density \(a_\lambda(x)\), by the [local flux identity](yukawa-iteration-rates.md). In detail the two energy arguments are independent in \(\|G(t)A(t)p(\lambda)\|^2\), and both direct problems have locally analytic inverses. Write \(a_j(\lambda)=\partial_x^j a_\lambda(0)/j!\). Fix an even smooth cutoff \(\chi\), supported inside that interval and equal to one near zero. Define
\[
 \begin{split}
 H(\lambda)={}&\int\frac{1-\chi(x)}{x^2}\,d\nu_\lambda(x)\\
 &+\int\chi(x)\frac{a_\lambda(x)-a_0(\lambda)-a_1(\lambda)x}{x^2}\,dx,
 \qquad I_n=\int\chi(x) R_n(x)\,dx .
 \end{split}
\]
The first multiplier is smooth and bounded across zero. Its pullback by the Cayley coordinate and its energy derivative depend continuously on \(\lambda\) in supremum norm on \(0\le t<\infty\), as is seen by adjoining \(t=\infty\). The form resolvent applied to \(q_\lambda\) is differentiable in \(L^2\) by the resolvent identity and smooth trace dependence. Thus the first integral is differentiable as an inner product of a bounded function of the fixed exterior Dirichlet Laplacian. Smooth dependence in the second integral follows by Taylor's formula. The impedance problem gives differentiability of \(m\) via inversion at \(\lambda_0\). Put \(\beta=(H-m)'(\lambda_0)\). Although \(H\) may depend on the cutoff away from a match, \(\beta\) does not: changing the cutoff changes \(H\) by a constant multiple of \(a_0(\lambda)\), which has a double zero at \(\lambda_0\).

By odd cancellation on the cutoff interval,
\[
 J_n(\lambda)=a_0(\lambda) I_n+H(\lambda)-\frac{\pi a_2(\lambda)}{n}+o(n^{-1}),
 \qquad I_n/n\longrightarrow 2\pi/3 .                           \tag{2}
\]
The remainder is uniform in a compact neighborhood of \(\lambda_0\). To see this, the missing outer integral has \(D_n^2(1-\chi)/x^2\) bounded in modulus by \(C/n^2\), and the \(\nu_\lambda\) masses are uniformly bounded. The missing inner integral has kernel \(D_n^2\) times \(\chi(x)(a_\lambda(x)-a_0-a_1x)/x^2\), jointly continuous up to \(x=0\) with value \(a_2(\lambda)\). After scaling \(y=nx\), the majorant is \(C\min(1,1/y^2)\); uniform continuity on compact sets gives the claimed uniform error. The same rescaling gives the statement about \(I_n\).

## Crossing the finite cap

At the match, \(H(\lambda_0)=m(\lambda_0)\) and \(\pi a_2(\lambda_0)=\gamma\). The physical flux gives \(a_0(\lambda)=\|\Delta(\lambda)\|^2/(2\pi\sqrt\lambda)\). Write \(\epsilon=\lambda-\lambda_0\). Whenever \(n\to\infty\), \(\epsilon\to0\) with \(n|\epsilon|\to u<\infty\) along side \(s\), (2) yields
\[
 n[J_n(\lambda)-m(\lambda)]\longrightarrow
                       \alpha u^2+s\beta u-\gamma .
\]
This polynomial has a single positive root. Below the root, every sequence with \(n\to\infty\) and scaled index bounded away from the root gives a negative limit along a convergent subsequence. A bounded sequence of odd indices cannot reject for small detuning either. At the match each finite deficit is strictly positive because the matching mode's spectral measure has strictly positive density close to zero and \(D_n(0)=1\). This proves the lower bound in (1). Choosing odd indices approaching any scaled value just above the root proves the upper bound. For ternary indices above that value one may round up to the next power of three and use the same compact-interval argument. The constants and the conclusions concern a hypothetical physical matching frequency with fixed walls. They do not assert that such a frequency exists.

## Why separated nearby geometries cannot certify a proposed match by taking limits

Keep the real frequency fixed. Suppose a base pair actually matches and nearby smooth pairs, in a fixed sufficiently regular normal-graph chart, have chart distance at most \(h\). Both the reference and the comparison use the same incident plane wave, impedance and frequency. Then for small \(h\) any odd polynomial index rejecting a comparison must obey \(n\ge c/h\). A comparison that matches has no rejecting index. The constant is local to the base pair. This one-sided degree estimate also holds when the perturbed shell remains exactly resonant.

To justify it, straighten both walls with diffeomorphisms equal to the identity outside a large fixed ball. Take a fixed finite \(C^m\) norm sufficiently high for the trace and the two energy derivatives below. Transfer the inner-exterior Laplacians unitarily to a common volume space using the square root of the volume Jacobian. Their shifted forms differ by \(O(h)\) in the form norm; the coercive form resolvent identity gives \(\|L_h-L_0\|=O(h)\). After straightening the outer interface as well, its source functional is tested on a fixed trace and includes the surface Jacobian and the inverse square root of the volume Jacobian. Smooth dependence of the physical outer Neumann trace therefore gives \(\|v_h-v_0\|=O(h)\). The pulled-back bounded-shell impedance solve likewise gives \(|m_h-m_0|=O(h)\).

For the far field of the interface source, split off the free outer single layer. Its far-field kernel is smooth; the correction on the inner wall has the free layer evaluated on a strictly separated surface as its datum. Locally in energy these kernels are smooth in the shape charts and the pulled-back combined-field inverses stay bounded, including on a common small complex energy disk. The shape Lipschitz estimate for the layer operators and inverse, followed by Cauchy estimates on a smaller energy disk, gives \(\|a_h-a_{\rm base}\|_{C^2[-r,r]}=O(h)\) for the spectral densities in (2). The squared radiation formula improves the value at zero to \(a_h(0)=O(h^2)\) since the base discrepancy is zero. [Joint dependence of far fields and traces](https://arxiv.org/pdf/2110.05393#page=11) · [Shape differentiability of the layer operators](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/POT94.pdf) · [Relative interface formula](relative-factorization.md)

The finite part above satisfies \(|H_h-H_0|=O(h)\). For its near integral use the second-order Taylor remainder; for its far term take the smooth multiplier \((1-\chi)/x^2\) extended smoothly with compact support from \([-1,1]\). It is operator Lipschitz for bounded self-adjoint arguments: Fourier inversion and the Duhamel estimate for \(e^{isL}\) bound its difference by \(C\|L_h-L_0\|\), with \(C\) proportional to the first absolute moment of its Fourier transform. For the missing near integral in (2), the Taylor quotient at the perturbed shape differs uniformly from its base value as a function of \(x\) by \(O(h)\), hence its integrated error is \(O(h/n)\) by the kernel bound. The missing far term is uniformly \(O(n^{-2})\). Since \(\gamma>0\) at the base, these estimates give
\[
 n(J_n-m_h)\le C(nh)^2+Cnh-\gamma+o(1)
          \quad(h\to0,\ n\to\infty).
\]
If \(nh\) is sufficiently small the sign is negative. Every bounded index has a strictly negative margin at the match and stays negative by continuity. This gives the claimed lower bound on the first rejecting index.

In the [exact-resonance perturbations](equatorial-essential-resonance.md), the real deformation size in any fixed finite chart norm is bounded by \(e^{-\sqrt N}\) times a polynomial in \(N\). The constraint correction has that same order: its local quantitative inverse estimate bounds the parameter displacement by a constant times the uncompensated spectral-matrix error. Consequently, **if the original regular pair were a match**, the nearby guaranteed-separated pairs constructed there would require indices at least \(c e^{\sqrt N}/N^M\) for some finite \(M\) in this fixed-frequency mass comparison. No lower bound for other ways of comparing the walls follows. This gives a concrete reason that density of separated pairs and convergence of their finite tests do not settle the unperturbed question.
