# A geometric calibration for the fixed-frequency cavity test

Center the auxiliary sphere of radius \(R\) at a star center of the smooth inner obstacle \(D_i\). The required sign is \(x\cdot\nu_i\ge0\), where \(\nu_i\) points out of the solid. The outer physical obstacle can have any smooth shape strictly enclosing the inner one and strictly enclosed by the auxiliary sphere. The estimate uses the prescribed plane wave and wavenumber in the [cavity trace test](impedance-cavity-trace-test.md). In particular it applies to the [strictly convex nonspherical shells with prescribed multiplicities](convex-shell-prescribed-multiplicities.md).

Write \(G=B_R\setminus\overline{D_i}\), \(\Sigma=\partial B_R\), and \((H-k^2)u=f\) with inner Dirichlet and \(\partial_\nu u=iku\) on \(\Sigma\). With \(X^2=\|\nabla u\|_2^2+k^2\|u\|_2^2\), put
\[
  C=2\sqrt{2R^2+k^{-2}},\qquad L=C/k,\qquad d=(1+2k^2 L)^{-1}.
\]
Then \(X\le C\|f\|_2\), \(\|(H-k^2)^{-1}\|\le L\), and \(\|Bx\|\ge d\|x\|\) for the contraction \(B=I-2k^2(H+k^2)^{-1}\). This calibrates each iteration independently of any real shell spectral gap.

## The multiplier on both boundaries

Use \(Mu=x\cdot\nabla u+(1-ikR)u\). In three dimensions integration by parts with \(2\overline{Mu}\) gives
\[
 X^2=2\Re\!\int_G f\,\overline{Mu}
  +\int_{\partial G}
   \left[2\Re(\partial_\nu u\,\overline{Mu})
       +(x\cdot\nu)(k^2|u|^2-|\nabla u|^2)\right].
\]
The bulk terms follow by integrating \(x\cdot\nabla|u|^2\) and \(x\cdot\nabla|\nabla u|^2\), using \(\mathrm{div}\,x=3\). The imaginary constant contributes only to the boundary. On the inner wall the integrand is \(-(x\cdot\nu_i)|\partial_{\nu_i}u|^2\). On the auxiliary sphere \(Mu=u\) by the impedance condition, so the integrand is \(-R|\nabla_Tu|^2\). Cauchy–Schwarz first in the volume and then in the two gradient/mass coordinates gives
\[
 X^2\le 2\|f\|_2\big(R\|\nabla u\|_2+
           \sqrt{1+k^2R^2}\,\|u\|_2\big)\le C\|f\|_2X .
\]
Conjugation gives the same estimate for the adjoint. The identity for strong solutions extends to \(L^2\) forcing by density and elliptic regularity. The explicit constant comes from these two boundary terms in the spherical impedance problem. [Rellich–Morawetz identity in scattering](https://doi.org/10.1137/130932855)

## Positive trace distance from one residual

Using \(B^{-1}=I+2k^2(H-k^2)^{-1}\) yields the stated \(d\). For \(K=(H+k^2)^{-1}\), \(E=I-B^*B\) has \(\|E\|\le 1-d^2\). The zero-start normal iteration therefore has error at most \((1-d^2)^n\|Kf\|/d\) after \(n\) steps. Combining this calibration with the [adjoint interface identity](impedance-cavity-trace-test.md#what-the-collar-norm-measures-on-the-actual-wall) gives, for any trial \(t\), the physical bound
\[
 \operatorname{dist}_{L^2(\Gamma_o)}(g_o,T)\ge
 \frac{\big[\|t\|_{L^2(C_0)}-\|Kf-Bt\|/d\big]_+}
 {C_{\Gamma_o}\, C\max(1,k^{-1})}.
\]
Here \(C_0\) is any nonempty open ball compactly inside the free outer observation collar and \(C_{\Gamma_o}\) is the interface trace bound. The denominator uses the adjoint energy estimate \(\|V\|_{H^1}\le C\max(1,k^{-1})\|\psi\|_2\). A positive numerator excludes every shell mode at once, including both parity doublets. The sign of that numerator on an independently prescribed pair is a separate question.

For an inner wall with a small negative part of \(x\cdot\nu_i\), a [second multiplier in a tubular collar](cavity-overhang-stability.md) gives an explicit correction to \(C\).
