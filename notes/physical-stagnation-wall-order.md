# Detecting enclosure sheets from the traveling-wave current

Fix a nonempty bounded smooth sound-soft obstacle \(D\subset\mathbb R^3\) with connected exterior \(X=\mathbb R^3\setminus\overline D\), a wavenumber \(k>0\), and incidence \(e^{ikd\cdot x}\) with \(d\) a real unit vector. Write its total field as \(u=f+ig\) and define the real physical current
\[
                     J=\operatorname{Im}(\overline u\nabla u)
                       =f\nabla g-g\nabla f.
\]
The two real Helmholtz solutions \(f,g\) are linearly independent on every open subset of \(X\). A relation would extend throughout \(X\) by unique continuation. Along \(x=rd\), the scattered correction tends to zero, and the phases \(kr\equiv0,\pi/2\pmod{2\pi}\) then force both coefficients to vanish. No symmetry or spectral assumption is used.

## Vanishing current and the wall jet

On a nonempty relatively open smooth surface patch \(\Sigma\subset X\), the vector \(J\) vanishes identically if and only if \(f=g=0\) on the patch. One direction is immediate. For the other, if either quadrature is nonzero at a point, exchange them if needed and take a small connected patch with \(f\ne0\). There \(J=f^2\nabla(g/f)\). Its vanishing forces \(g/f=c\) along the patch and its normal derivative to vanish there. Thus the real Helmholtz solution \(g-cf\) has zero Cauchy data there. Extending one side by zero across the patch gives a local distributional Helmholtz solution by integration by parts. Elliptic regularity and unique continuation force \(g=cf\) on the connected exterior, a contradiction. This uses vanishing of the full vector, beyond its normal component alone.

Let \(\Sigma\) now be a common Dirichlet patch. Choose a unit normal \(n\) and write nearby points as \(x=y+tn(y)\) with \(y\in\Sigma\) and signed normal distance \(t\). The same calculation on the physical inner wall uses only its exterior side. Put \(G=\partial_n u|_\Sigma\) and \(H=\partial_n^2u|_\Sigma\). The Helmholtz equation in normal coordinates gives \(H=-(\operatorname{div}_\Sigma n)G\), since the tangential Laplacian of the zero boundary value is zero. In these coordinates \(u=tG+t^2H/2+O(t^3)\), the tangential gradient is \(t\nabla_\Sigma G+O(t^2)\), and the normal derivative is \(G+tH+O(t^2)\). Its contribution to the current through degree two is zero because \(H/G\) is real wherever \(G\ne0\), and the identity holds also at \(G=0\). Hence
\[
                     J(y+tn(y))=t^2 W(y)+O(t^3),
             \qquad W=\operatorname{Im}(\overline G\nabla_\Sigma G).
\tag{1}
\]
The remainder holds locally uniformly. In particular \(|J|^2=t^4|W|^2+O(t^5)\). For any fixed real vector \(a\), the ambient Hessian on an interior wall patch is
\[
                    D^2(J\cdot a)=2(W\cdot a)n\otimes n .
\]
A nonzero such Hessian recovers the unoriented normal line. Mixed and tangential entries vanish. On the reference boundary the same expression is its one-sided Hessian.

The nonzero locus of \(W\) is relatively open and dense on every common wall patch, and on the smooth reference wall. Indeed \(G_f=\partial_n f\) cannot vanish on an open patch by the same zero-Cauchy uniqueness argument, using the true exterior side on the reference wall. Wherever \(G_f\ne0\), the equation \(W=0\) reads \(\nabla_\Sigma(G_g/G_f)=0\). If it held throughout an open patch it would make \(G_g=cG_f\) on a smaller connected open patch, and the zero Dirichlet data would make the two Helmholtz solutions dependent by Cauchy uniqueness. At any point with \(W\ne0\), one quadrature has nonzero normal derivative. Its analytic implicit graph gives the only local common wall germ, and (1) shows that the zero set of \(J\) near that point is exactly the sheet. A transverse line has a zero of order exactly four in \(|J|^2\) there.

## Generic parallel rays

Fix a unit ray direction \(e\) and let \(\pi_e\) be orthogonal projection onto \(e^\perp\). The real analytic set \(Z=\{J=0\}\subset X\) has only strata of dimension at most two. Indeed it is semianalytic and a three-dimensional stratum would give an open zero set. In the far zone the differentiable radiation expansion gives \(J(x)=kd+O(|x|^{-1})\) uniformly, so analyticity on connected \(X\) forbids such an open zero set. Apply the locally finite semianalytic stratification to \(Z\). Each two-dimensional stratum is an analytic surface patch, and the current criterion makes it a common Dirichlet sheet. On it \(|W|^2\) is real analytic in local normal charts and it vanishes on no open subset. Its zero set has dimension at most one by the same stratification theorem. [Bierstone–Milman, Proposition 2.10 and Corollary 2.11](https://www.numdam.org/item/PMIHES_1988__67__5_0.pdf#page=11)

The projections of all strata of dimension at most one, and of the exceptional sets \(W=0\) on the two-dimensional strata, have planar measure zero. This follows locally in smooth charts from the dimension of their parametrizations. On each two-dimensional stratum, the tangential hits are critical points of the restriction of \(\pi_e\). Their projected values have measure zero by Sard's theorem. The collections are countable, by local finiteness and a countable atlas of the exterior. Therefore, for almost every basepoint in \(e^\perp\), every zero of \(J\) along the line within the physical exterior is a transverse hit of a genuine local common Dirichlet sheet, with order exactly four for \(|J|^2\). No isolated, curve, critical-wall, or tangential hits remain on these lines.

To obtain actual escaping rays, take a support point of the reference in direction \(e\). A smaller smooth graph patch over \(e^\perp\) about this point has upward rays entirely in \(X\). Within the chart they remain above the local graph until the global support height, beyond which the whole obstacle is absent. Shrink to a nonempty open subpatch with \(W\ne0\) by the wall-jet result. The ray starts transversely there, so (1) gives no zeros on its initial positive segment despite the reference wall being merely smooth. It has no zeros in the far zone by the uniform asymptotic. The intervening compact exterior segment therefore contains finitely many zeros, since the analytic line function \(|J|^2\) is not identically zero. The generic line conclusion applies to almost every basepoint of this exposed subpatch.

## Counting connected strictly enclosing walls

Fix any of the escaping rays with nonzero initial \(W\), including a nongeneric choice. End it beyond a ball where the known reference current is nonzero. Let \(h(t)=|J(p+te)|^2\) on the finite positive test segment, and let \(Z_h\) be its finite zero set. Then
\[
 \#\{\text{distinct smooth strict enclosures with connected wall and equal data}\}
          \ \le\ \sum_{t\in Z_h}\left\lfloor\frac{\operatorname{ord}_t h}{4}\right\rfloor .
\tag{2}
\]
Equal data here means the same full complex far field at the fixed \(k,d\); the comparison exterior is connected. Each such wall is a common Dirichlet surface for the reference by Rellich and continuity under strict enclosure. It is itself real analytic, since it is a smooth hypersurface in the zero set of the nontrivial real analytic function \(|u|^2\) in the inner physical exterior. Every enclosing wall must meet the escaping ray, and all its hits lie in the test segment since \(J\ne0\) beyond it. [Analytic nodal-wall regularity](analytic-boundary.md#the-outer-boundary-must-be-real-analytic) · [Escaping-ray count using the total field directly](escaping-ray.md)

For completeness, take any finite list of distinct wall germs through one hit. Their local analytic defining functions \(\ell_j\) have nonzero gradients. Dividing in coordinates with last coordinate \(\ell_j\), a function zero on that graph is divisible by \(\ell_j\). Each such factor is prime since restriction to the graph takes values in the domain of convergent real analytic germs in two variables. Distinct wall germs give nonassociate factors. Thus their product \(P=\prod_j\ell_j\) divides both real quadratures, and locally \(u=PU\) for a complex-valued real analytic germ \(U\). Since \(P\) is real, the terms with \(\nabla P\) have zero imaginary part, giving
\[
                  J=P^2\operatorname{Im}(\overline U\nabla U),
                  \qquad |J|^2=P^4|\operatorname{Im}(\overline U\nabla U)|^2 .
\]
Each factor has positive finite order on the ray by the analyticity and isolated zeros of \(h\); their orders add. The fourth-power factorization gives (2) even at nongeneric coincidences or tangencies. Distinct closed connected analytic walls cannot share the same open germ. Equality of germs is open and closed on the first wall: compactness and continuity of tangent planes at a limit point reduce closedness to identity of two local analytic graphs in a common tangent chart. Connectedness then gives equality of both walls, and the closed embedded wall determines its bounded solid. These arguments apply to every finite collection and hence bound the full count. For almost every ray chosen above, all counted zeros have order four and each corresponds to one actual local Dirichlet sheet. That sheet need not extend to a distinct compact enclosing obstacle.

For nonnested protrusions, a visible last hit along a ray in \(X\) is still a necessary current zero if the ray runs into the unbounded common exterior past the hit. A small free neighborhood of that point disjoint from \(\overline D\) then makes the exposed comparison patch a common Dirichlet patch. One fixed ray need not see every protrusion, and an exposed analytic patch alone does not supply the globally analytic connected wall used in (2). For a smaller comparison strictly inside the known reference, these exterior ray data do not test its hidden interior wall. The count needs an inner reference or an independently justified physical continuation. All assertions concern the exact field in the known exterior. A certified zero-free segment with the stated endpoint controls excludes every strict enclosure, but the argument supplies no universal zero-free ray and no inference from unvalidated samples.

The [independent native review](../experiments/danus/single-wave-uniqueness/physical-stagnation-wall-review/receipt.json) covers the patch criterion, its normal expansion and the finite count for strictly enclosing candidates.
