# Finite angular sampling on a parameter family

Fix one incident plane-wave direction. Let \(U\subset\mathbb R^d\) be open, and let \(F(p,\omega)\) be the difference of two complex far fields at parameter \(p\in U\) and observation direction \(\omega\in S^2\). Suppose \(F\) is jointly smooth and, for each \(p\), real analytic in \(\omega\). For almost every tuple of \(d+1\) observation directions, one has simultaneously throughout \(U\)
\[
 F(p,\cdot)\equiv0
 \quad\Longleftrightarrow\quad
 F(p,\omega_1)=\cdots=F(p,\omega_{d+1})=0.
\]
The directions can be chosen in any open observation cap. For axisymmetric far fields one may instead choose them on any open interval of a fixed observation meridian away from the poles, using Lebesgue measure in the polar angle. The incident direction stays fixed in both statements. [Angular analyticity of far fields](https://doi.org/10.3934/ipi.2013.7.491)

To prove the assertion on the sphere, let \(m=d+1\). Consider any incidence \((p,\omega_1,\ldots,\omega_m)\) with \(F(p,\cdot)\not\equiv0\) and with all sampled values zero. For each \(i\), choose a nontrivial real or imaginary component at this \(p\). In an analytic angular chart at \(\omega_i\) that component has a nonzero angular derivative of some finite order by analyticity and the connectedness of the sphere. Choose a multi-index \(\alpha_i\) of the least such order and a coordinate \(j_i\) with \(\alpha_{i,j_i}>0\). If \(g_i\) denotes the component differentiated in angle with multi-index \(\alpha_i-e_{j_i}\), then
\[
 g_i(p,\omega_i)=0,\qquad \partial_{\omega_{i,j_i}}g_i(p,\omega_i)\ne0.
\]
For a prescribed set of these choices the \(m\) equations \(g_i(p,\omega_i)=0\) have a diagonal invertible Jacobian in the selected coordinate of each angle on the open set where the displayed derivatives are nonzero. The resulting smooth incidence manifold has dimension \(d+2m-m=d+m<2m\). Its projection to the observation tuples has measure zero by Sard's theorem. A countable atlas, the two component choices, and the countable lists of multi-indices cover all bad tuples by countably many such null projections. In the meridian case the same proof uses one coordinate per direction, so the incidence dimension is \(d<m\). A nonzero axisymmetric row cannot vanish on a polar-angle interval by analytic continuation.

## Quantitative bounds on compact parameter sets

Assume now also that the samples are real analytic in \(p\), and write
\[
 A(p)=\left(\sum_{i=1}^{m}|F(p,\omega_i)|^2\right)^{1/2}.
\]
For any compact parameter box \(Q\subset U\), put \(Z=\{p\in Q:F(p,\cdot)=0\}\). If \(Z\ne\varnothing\), there are \(c,\beta>0\) with
\[
 A(p)\ge c\,\operatorname{dist}(p,Z)^\beta\qquad(p\in Q).
\]
Indeed \(Z\) is the zero set on \(Q\) of the analytic sum of squares, hence compact subanalytic. The distance to \(Z\) has a compact subanalytic graph when restricted to \(Q\). Apply the Łojasiewicz inequality to the sum of squares and the distance, and take square roots. If \(Z=\varnothing\), \(A\) has a positive minimum. This works for positive-dimensional zero sets as well. The constants depend on the family, parameter box and chosen angles. [Bierstone–Milman, Remarks 3.11 and Theorem 6.4](https://www.numdam.org/item/PMIHES_1988__67__5_0.pdf)

## Homothetic obstacles through the equal-shape diagonal

Let \(D\) be a fixed smooth bounded sound-soft obstacle with connected exterior and write \(a_D(k,\omega)\) for its amplitude in the convention \(u^s(r\omega)=e^{ikr}a_D(k,\omega)/r+O(r^{-2})\). For \(s,k>0\), exact scaling gives \(a_{sD}(k,\omega)=s\,a_D(sk,\omega)\). Thus in the two parameters \((s,k)\) three generic angles detect all matches, simultaneously even when the frequency varies. The relevant residual is real analytic in \((s,k,\omega)\). On the fixed surface this follows from the combined-field layer representation. The kernels are holomorphic in \(k\) locally in operator norm, the combined-field equation is invertible at each positive real \(k\), and its inverse is holomorphic locally by a Neumann series. The far-field operator has an analytic plane-wave kernel in the observation variables. [Fixed-surface combined-field formulation](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

The same sampling result applies to the divided residual
\[
 H(s,k,\omega)=\frac{a_D(k,\omega)-s\,a_D(sk,\omega)}{1-s},
\]
with its analytic extension across \(s=1\). The diagonal row is
\[
 H(1,k,\cdot)=\left.\partial_s a_{sD}(k,\cdot)\right|_{s=1}.
\]
This row never vanishes identically. The shape derivative is the far field of an outgoing solution whose Dirichlet value on \(\partial D\) is \(-(x\cdot\nu)\partial_\nu u\), where \(u\) is the physical total field of \(D\). If the derivative far field vanished, exterior Rellich would force its boundary value to vanish. There is a patch where \(x\cdot\nu\ne0\), since \(\int_{\partial D}x\cdot\nu\,dS=3|D|\). The total field would therefore have zero Cauchy data on this patch. Local zero extension across the wall, followed by elliptic regularity and continuation, would make the total field identically zero in the exterior, contrary to its incident plane wave plus outgoing scattered field. [Kirsch, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf)

Choose three angles for \(H\). For any compact positive frequency interval \(I\), the sampled norm of \(H\) has a strictly positive minimum on \(\{1\}\times I\). Continuity gives constants \(\varepsilon,c_I>0\) such that
\[
 \left(\sum_{i=1}^3 |a_D(k,\omega_i)-a_{sD}(k,\omega_i)|^2\right)^{1/2}
 \ge c_I |1-s|
 \qquad(k\in I,\ |1-s|\le\varepsilon).
\]
Off the diagonal, the zero set of the sampled \(H\) is exactly the genuine matching set. If \(D\) is strictly convex with positive principal curvatures and the center is interior, the scale finiteness theorem applies directly for \(s>1\). For \(0<s<1\), scale both obstacles by \(1/s\) to put the pair in the theorem at scale \(1/s\) and frequency \(sk\). Thus there are only finitely many off-diagonal zeros. The compact inequality bounds the normalized sampled residual by a positive power of distance to those in the chosen parameter box. [Scale finiteness](scale-finiteness.md)
