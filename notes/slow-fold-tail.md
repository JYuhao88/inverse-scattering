# Returning fold tails with arbitrarily slow height growth

Use the [two lifted physical fields of a returning fold](returning-schwarz-branches.md). Take one axial traveling incidence \(e^{ikz}\) with \(k>0\) and write \(T=\rho,\ H=iz,\ x=T-H,\ y=T+H\) on the imaginary meridian, so \(H\) is real there. Suppose the outgoing wall is \(H=l(T)\) at late \(T\); assume
\[
 l(T)\longrightarrow+\infty,\qquad a(T)=l'(T)\ge0,\qquad
 a(T)\longrightarrow0,\qquad
 \int^\infty (|a'|+|a''|)\,dT<\infty .
\]
The real analytic geometry and same-sheet reachability assumptions are those of the [sublinear energy argument](adiabatic-fold-tail.md). Under these conditions the physical returning field has no second zero on \(l(T)<H<T-\alpha\) for large \(T\). No lower rate of increase of \(l\) is needed. This includes logarithmic and slower growth satisfying the stated derivative conditions.

## A cutoff of shrinking width at the characteristic

Let \(M=V_+-V_-\) be the difference between the two gauged sheets, with \(V_+\) zero on the returning wall. Set \(X=x-\alpha\) near the upper characteristic \(H=T-\alpha\). As in the [odd-coefficient regularization](adiabatic-fold-tail.md#the-returning-correction-and-the-characteristic-edge), write
\[
 M=\sum_{j=0}^2 c_{2j+1}(y)X^{j+1/2}+O(X^{7/2}).
\]
The coefficient \(c_1\) is constant; \(c_{2j+1}=O(y^j)\) and \(c_{2j+1}'=O(y^{j-1})\) for \(j=1,2\) follow from the mixed equation and the triangular recurrence. Differentiating the recurrence also bounds the next fixed number of coefficient derivatives. Denote the displayed sum by \(N_0\) and now put \(N=\chi(TX)N_0\) on \(X>0\), where \(\chi\) is a fixed smooth cutoff equal to one near zero and supported in \(0\le TX\le c_0\). The term \(N\) is \(O(T^{-1/2})\) on this narrow region, where \(y\asymp T\).

Here the localization derivative in the slow characteristic variable is small. With \(T=(x+y)/2\), the derivatives of \(TX\) in \(x,y\) have respective sizes \(O(T),O(T^{-1})\) on the cutoff transition, and its mixed derivative is \(1/2\). On that transition \(N_{0,x}=O(T^{1/2})\) and \(N_{0,y}=O(T^{-3/2})\). In \((\partial_x\partial_y-Q)(\chi N_0)\), each cutoff product is consequently \(O(T^{-1/2})\). Where \(\chi=1\), the recurrence cancels through order \(X^{3/2}\), leaving \(O(T^2 X^{5/2})=O(T^{-1/2})\) in the core. The \(x,y\) derivatives of these residuals are at most \(O(T^{1/2})\), by differentiating the same products on the transition and the \(X^{5/2}\) remainder in the core. The resulting \(L^2\) bounds, at fixed \(T\) in \(s=H-l(T)\), are
\[
 \|f_{\rm edge}(T)\|_2=O(T^{-1}),\qquad
 \|(\partial_T|_s)f_{\rm edge}(T)\|_2=O(1).
\]
Indeed the support has width \(O(T^{-1})\), and \(\partial_T|_s=(1-a)\partial_x+(1+a)\partial_y\). The factor of four between the mixed and Klein–Gordon operators is constant. As before \(M-N\) is \(C^3\) across \(X=0\) after extension by zero, so the cutoff error introduces no distribution supported on the characteristic. For large \(T\) its support is separated from the moving Dirichlet wall.

## The boundary lift and its two energy orders

Use the same fixed exponential lift \(M_{\rm app}(T,H)=-V_-(T,l(T))e^{-ks}\) and subtract it from the zero-extended \(M-N\), giving \(w\) with zero trace at \(s=0\). Put \(D(T)=\sqrt T e^{kl(T)}\). In fixed coordinates the operator is
\[
 P w=w_{TT}-2a w_{Ts}-(1-a^2)w_{ss}-a'w_s+
                 \left(k^2+\frac1{4T^2}\right)w .
\]
The previous energy estimates for \(w\) and \(w_T\) apply on the half-line. For the lower order energy they use the norm of the forcing \(f\); for the pair of energies they use \(\|f\|_2+\|f_T\|_2\). Constants are uniform into the future since \(a\to0\), \(a',a''\) are integrable, and the mass is positive. The second estimate uses the equation to eliminate \(w_{ss}\) from the commutator with \(\partial_T\). [Fixed-coordinate energy and differentiated equation](adiabatic-fold-tail.md#exponential-lifting-and-the-fixed-coordinate-energy)

The incident lifting part gives forcing \(f_{\rm inc}\) proportional to
\[
 D(T)\left(4k^2a^2+2ka'+2ka/T\right)e^{-ks}.
\]
Its \(L^2\) norm together with that of its \(T\) derivative is bounded by \(C D(T)(a^2+a/T+|a'|+|a''|)\) at late \(T\). Since \(D'\ge ka D\) and \(D\) is nondecreasing, the weighted integrals of \(a^2\) and \(a/T\), divided by \(D(T)\), tend to zero by bounding their extra factors on each late tail. The integrable \(a'\) and \(a''\) terms are treated by taking their \(L^1\) tails and using \(D(t)\le D(T)\). Finite prefixes divided by \(D(T)\) also vanish. Thus the integrated forcing norms are \(o(D(T))\). The undifferentiated norm is pointwise \(o(D(T))\), using \(a'\to0\), which follows from \(a',a''\in L^1\).

The scattered boundary lift does not need the same interpolation as the characteristic forcing. Along the wall, \(l=o(T)\) because \(a\to0\). The actual physical source distance squared has real part \(\asymp T^2\), and its square root has bounded imaginary part. Its derivatives along the graph through order two are bounded, and the third is bounded by \(C(1+|a''|)\). Indeed the squared distance is a sum of terms of degrees at most two in \(T,l(T)\), its first two derivatives are \(O(T)\), and its third is \(O(T(1+|a''|))\); the denominator on differentiating its root is \(\asymp T\). Here \(a,a'\) are bounded. After gauging and integrating the compact layer, the scattered boundary value and its first two derivatives are \(O(T^{-1/2})\), and its third derivative is \(O(T^{-1/2}(1+|a''|))\). The fixed exponential lift therefore gives scattered forcing and differentiated forcing with total time integral \(O(\sqrt T)\). Since \(l(T)\to\infty\), this is \(o(D(T))\), and the undifferentiated scattered forcing also has pointwise norm \(o(D(T))\).

Group these incident and scattered lift contributions, the actual finite initial data, and any fixed bounded startup part of the edge forcing in a single response. The two ordinary energies, plus the equation for its second \(s\) derivative and one-dimensional Sobolev control, give \(o(D(T))\) for both its value and its first \(s\) derivative in supremum norm.

## Summing the characteristic forcing by time scale

It remains to estimate the late edge forcing. Decompose it by a smooth time partition into blocks supported on \(S\le T\le4S\) with dyadic \(S\), bounded overlap, and \(|\chi_S'|\le C/S\) for the partition functions. Start the late part away from the initial time. Each block has zero initial data and zero Dirichlet trace. Its forcing has integrated \(L^2\) norm \(O(1)\) and integrated differentiated norm \(O(S)\). The block solutions can be obtained by ordinary hyperbolic evolution. In this case the first-order system for \(w_T,w_s,w\) has symmetrizer \(\operatorname{diag}(1,1-a^2,m^2)\) and the two nonzero speeds are \(-a\pm1\). The boundary relation \(w_T=0\) has zero flux and is maximally dissipative. The blocks vanish near the initial time and near the wall, so no extra corner data are imposed. Smooth solutions and then the energy limits can be used for the finitely regular cutoff forcing. [Halpern–Rauch, maximally dissipative symmetric hyperbolic evolution](https://www.numdam.org/item/10.5802/slsedp.101.pdf)

For the block response \(w_S\) the lower and higher square-root energies are \(O(1)\) and \(O(S)\), respectively, including after the forcing has ceased. All constants are uniform in the block because the coefficient-derivative norms are integrable over the entire tail. In particular \(\|(w_S)_s\|_2=O(1)\), and the equation gives \(\|(w_S)_{ss}\|_2=O(S)\). On the half-line, integration of the derivative of \(|(w_S)_s|^2\) gives
\[
 \|(w_S)_s\|_\infty^2
 \le 2\|(w_S)_s\|_2\|(w_S)_{ss}\|_2=O(S).
\]
The value supremum is \(O(1)\) by the lower \(H^1\) bound. At any finite \(T\) only blocks with \(S\le T\) contribute. Their sum equals the late edge response by linearity and uniqueness. The geometric sum of \(\sqrt S\) is \(O(\sqrt T)\), and the sum of the value norms is \(O(\log T)\). Both are \(o(D(T))\) for every \(l(T)\to\infty\). Summing the low energies first and interpolating only after the summation would introduce an avoidable logarithmic loss.

Together these bounds give \(\|w\|_\infty+\|w_s\|_\infty=o(D(T))\). In a fixed-width collar of the lower wall the characteristic regularization is absent. The positive incident and reflected derivatives there dominate this remainder and the physical scattered derivatives, so \(\operatorname{Re}V_+\) increases strictly from zero. Above that collar, the same value comparison works as in the [sublinear proof](adiabatic-fold-tail.md#excluding-a-second-zero). The cutoff has size \(O(T^{-1/2})\), and the [uniform inward bound to the fold](adiabatic-fold-tail.md#uniform-inward-field-bounds-up-to-the-fold) compares the physical incident exponential with the scattered layer and its inward continuation. Since \(l=o(T)\), the incident term in the upper strip also dominates the lift scale \(D(T)\). This proves the no-second-zero claim on the whole reached returning sheet.

An independent [free Cauchy evolution of the fold cusp](fold-cusp-propagation.md) gives the same result by removing the entire characteristic singularity before the energy estimate.
