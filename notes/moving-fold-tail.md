# Returning walls with nonzero subsonic speed

Fix an axial plane wave at one wavenumber \(k>0\). Use the [simple returning-fold hypotheses](returning-schwarz-branches.md) and the gauge \(V=\sqrt T\,u\), where \(T=\rho\), \(z=-iH\). At late \(T\) the outgoing zero wall is \(H=l(T)\), with speed \(a=l'\). Assume either of the following conditions.

* The speed tends to \(d\in(0,1)\) and \(a',a''\to0\).
* There are constants \(0<a_0\le a(T)\le a_1<1\) eventually and \(a',a'',a'''\to0\).

Then the returning solution for this obstacle has positive real part for all \(l(T)<H<T-\alpha\) at sufficiently large \(T\), with the incident phase chosen as \(e^{ikz}\). In particular, two obstacles with connected globally real analytic walls in the union of these classes and the [sublinear power class](adiabatic-fold-tail.md) are distinguished by one complex far field unless the obstacles coincide. The proof applies to strictly nested pairs at every shell eigenspace multiplicity. The time variable here parametrizes an analytic continuation of a fixed-frequency field.

## Reflected exponential and its residual

Use the fixed coordinate \(s=H-l(T)\) and let \(D=\sqrt T e^{kl(T)}\). In the first case set \(\lambda=k(1+d^2)/(1-d^2)\). In the second case use \(\lambda(T)=k(1+a(T)^2)/(1-a(T)^2)\). Both are uniformly positive and bounded. Subtract from the sheet difference \(M=V_+-V_-\) an incident lifting \(Z=-D e^{-\lambda s}\), a scattered lifting \(-[V_-(T,l(T))-D]e^{-ks}\), and the three cutoff odd half-powers at the characteristic edge described in the [sublinear proof](adiabatic-fold-tail.md#the-returning-correction-and-the-characteristic-edge). As there, first subtract the edge terms and extend that remainder by zero across the edge, and then subtract both liftings on the full half-line. The resulting \(w\) is zero at \(s=0\). For all large \(T\), the edge remains a distance at least \((1-a_1)T-O(1)\) from the wall, with any eventual upper bound \(a_1<1\) in the first case. In a fixed collar of this wall the squared source distance has real part comparable to \(T^2\), imaginary part \(O(T)\) and nonzero principal root. The physical scattered term and its first three derivatives along the wall have polynomial bounds after gauging. The cutoff and scattered liftings hence contribute polynomial bounds for the forcing and its first fixed-\(s\) time derivative in spatial \(L^2\).

For the incident lifting, the logarithmic derivative of the exponential at fixed \(H\) is \(B=(k+\lambda)a-\lambda' s\), and the second derivative of its exponent is \((k+\lambda)a'+2a\lambda'-\lambda''s\). Thus \((\partial_T^2-\partial_H^2+k^2+1/(4T^2))Z=RZ\), where
\[
 R=B^2+k^2-\lambda^2+B/T+(k+\lambda)a'+2a\lambda'-\lambda''s .
\]
The geometric gauge cancels its \(-1/(4T^2)\) contribution exactly. For any speed \(v\in(-1,1)\) and \(\lambda=k(1+v^2)/(1-v^2)\), the dispersion identity is \((k+\lambda)^2v^2+k^2-\lambda^2=0\). With the constant choice of \(\lambda\), the remaining constant-speed error is \((k+\lambda)^2(a^2-d^2)\to0\) and its derivative tends to zero. With the variable choice, the dispersion identity holds at every \(T\), and the first three derivatives of \(\lambda\) tend to zero by the bounds on \(a\). In both cases all coefficients in the polynomials in \(s\) for \(R\) and its fixed-\(s\) time derivative tend to zero. Multiplication by \((1+s)^n e^{-\lambda s}\) has bounded \(L^2_s\) norm for each fixed degree. The fixed-\(s\) derivative of \(Z\) adds the factor \(1/(2T)+ka-\lambda' s\). Since \(l(T)\) grows at least linearly, the resulting forced equation for \(w\) has
\[
                  \|f(T)\|_2+\|\partial_T f(T)\|_2=o(D(T)).
\]
The frozen dispersion and the residual algebra are [verified in Lean](../InverseScattering/FoldMovingExponential.lean).

## Energy relative to the incident amplitude

For the fixed-coordinate energies of \(w,w_T\) in the [differentiated estimate](adiabatic-fold-tail.md#exponential-lifting-and-the-fixed-coordinate-energy), let \(Y=(1+E[w]+E[w_T])^{1/2}\). Coercivity is uniform since \(1-a^2\) is bounded below. Eliminating \(w_{ss}\) by the equation gives, for a fixed constant \(C\),
\[
 Y'\le C(|a'|+|a''|+T^{-3})Y+C(1+|a'|)(\|f\|_2+\|f_T\|_2).
\]
The first coefficient tends to zero; it need not have a finite integral. Since \(D'/D=ka+1/(2T)\) is bounded below by a strictly positive constant, the nonnegative ratio \(y=Y/D\) satisfies \(y'\le-cy+o(1)\) for some \(c>0\). Starting where the additive term is bounded by \(\varepsilon\), integration gives \(\limsup y\le\varepsilon/c\). Consequently \(Y=o(D)\). The equation bounds \(\|w_{ss}\|_2\) by \(C(Y+\|f\|_2)\); one-dimensional Sobolev then yields \(\|w\|_\infty+\|w_s\|_\infty=o(D)\).

At \(0\le s\le1\) the derivative of the real part of the returning field is
\[
            kD e^{ks}+\lambda D e^{-\lambda s}+o(D)>0
\]
uniformly. For \(s\ge1\) the leading value is \(D(e^{ks}-e^{-\lambda s})\). Choose \(a_1<\theta<1\) above the eventual upper speed. Below \(H=\theta T\), the principal physical scattered layer is \(O(T^{-1/2})\) after gauging. Above it, the [inward continued scattered field](adiabatic-fold-tail.md#uniform-inward-field-bounds-up-to-the-fold) is uniformly \(O(e^{C\sqrt T})\), and \(\sqrt T e^{kH}\) dominates both this quantity and \(D\) there. The cutoff edge terms have polynomial size throughout. This proves the strict sign up to the characteristic edge.

For two matched walls their fold coordinates must agree. On any large time slice, choose the lower of the two heights. The upper point belongs to the sheet reached from that lower wall, by continuation at a height above both finite graphs and descent in their common domain. Thus the exclusion applies from whichever wall is lower, without any assumption on their earlier ordering. The only possibility is equality on every late slice. Analyticity recovers the common meridian germ and then the connected real wall. [Identification of the sheets in a comparison](fold-wave-energy.md#the-sheet-difference-has-no-incoming-value-on-the-null-line)

## A class with oscillating speed

For instance, on \(|z|\le 1\) take the solid of revolution with squared meridian radius
\[
          (1-z^2)[3+\epsilon\cos(\log(4-z^2))]^2 .
\]
The factor in brackets is positive on the real meridian for sufficiently small real \(\epsilon\). The two poles are smooth since the squared radius has simple zeros there. Along the imaginary axis its positive radius is \(F(h)=\sqrt{1+h^2}[3+\epsilon\cos(\log(4+h^2))]\). The unperturbed \(F'\) increases from zero and crosses one before \(h=1\), with strictly positive \(F''\) on \([0,1]\). These properties persist there for small \(|\epsilon|\). For \(h\ge1\) the perturbation in \(F'\) is uniformly bounded by \(3|\epsilon|\) and the unperturbed derivative is at least \(3/\sqrt2\). Thus there is exactly one nondegenerate minimum of \(F(h)-h\), and the outgoing speed \(l'=1/F'\) stays in a compact subset of \((0,1)\). Direct differentiation gives \(F^{(j)}=O(h^{1-j})\) for \(2\le j\le4\); differentiating the inverse transfers the corresponding decay to \(a',a'',a'''\). For \(\epsilon\ne0\), the late \(F'\) equals \(3+\epsilon[\cos(2\log h)-2\sin(2\log h)]+o(1)\), so the speed has no limit. The second hypothesis includes such walls.

## Rational squared meridians of arbitrary degree

Let the continued squared radius be \(F(h)^2=P(h^2)/Q(h^2)\) for real polynomials, on the positive branch from the equator, with the positivity, regularity and single-return assumptions above. The degrees and coefficients may differ between the two obstacles. For compact connected globally analytic real walls in this class, a single axial far field determines the obstacle at each \(k>0\).

Indeed \(n=\deg P-\deg Q\) is an integer. Since \(F(h)-h\to+\infty\), one has \(n\ge1\). At infinity \(F(h)=B h^n G(h^{-2})\), where \(B>0\) and \(G\) is analytic at zero with \(G(0)=1\). For \(n=1\), the escape condition forces \(B>1\), since \(B=1\) would give \(F(h)-h=O(h^{-1})\). At \(t=T^{-1/n}\) the inverse height is \(l(T)=\eta(t)/t\), with \(B\eta^n G(t^2/\eta^2)=1\). The derivative in \(\eta\) at \((0,B^{-1/n})\) is nonzero, giving a convergent even expansion for \(\eta\). For \(n=1\) this yields \(l(T)=T/B+O(T^{-1})\), with differentiable expansion and limiting speed strictly between zero and one. For \(n>1\) it gives the sublinear derivative hypotheses with \(\gamma=1/n\). The sign and sheet comparison therefore apply across all these degrees. A rational law on its own imposes no bound on the number of intermediate folds; the single-return assumption is needed here.
