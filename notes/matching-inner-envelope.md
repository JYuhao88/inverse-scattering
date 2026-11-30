# A finite filled envelope for all strictly nested matches

Fix a nonempty bounded smooth sound-soft outer obstacle \(O\subset\mathbb R^3\) with connected exterior, a wavenumber \(k>0\) and a unit plane-wave direction \(d\). Let \(\mathcal F\) be the family of nonempty smooth obstacles \(D\Subset O\) with connected exteriors and the same full complex far field as \(O\) at \((k,d)\). Put \(S=\partial O\) and
\[
                    q_k=2|B_{\pi/k}|=\frac{8\pi^4}{3k^3}.
\]
The family, if nonempty, has a unique maximal filled envelope \(K_*\Subset O\), realized as the filled union of finitely many members. Every member lies in \(K_*\). The number needed to realize the envelope is strictly less than \(|O|/q_k\). In particular there is one positive collar of \(S\) disjoint from all the matching inners. Moreover the distinct minimum gaps
\[
                       \operatorname{dist}(S,\overline D),\qquad D\in\mathcal F,
\]
form a finite set of cardinality at most \(\lceil |O|/q_k\rceil-1\). Pairwise common exteriors of inners may be disconnected, and no nesting between the inner members is assumed.

## Successive filled unions

For a finite nonempty selection \(D_1,\ldots,D_j\) set \(A_j=\bigcup_{i\le j}\overline D_i\). Let \(G_j\) be the unbounded component of \(\mathbb R^3\setminus A_j\), and set \(K_j=\mathbb R^3\setminus G_j\). Thus \(K_j\) consists of \(A_j\) and its bounded complementary chambers. It is compact and contained in \(O\). All of the connected exterior of \(O\) lies in \(G_j\), and each point of \(S\) also lies there because it has a ball disjoint from the finite union and meeting the exterior of \(O\). Moreover
\[
                          \partial G_j\subseteq\bigcup_{i\le j}\partial D_i .
\tag{1}
\]
Indeed, a point off \(A_j\) has a ball in its complement. If the ball meets \(G_j\) it belongs to the same component. A point of the interior of any \(D_i\) cannot be approached from \(G_j\). By Rellich and unique continuation, the physical total fields of the first \(j\) obstacles agree on \(G_j\), starting from their agreement near infinity. Write \(u\) for the restriction of the first total field to \(G_j\). For every point of \(\partial G_j\), continuity and (1) give \(u=0\) there, by using a wall incident to that point and equality on \(G_j\). [Far fields and equality on the unbounded common component](shell-matching.md)

If the next closure is not contained in \(K_j\), then
\[
                        H_j=G_j\cap\operatorname{int}K_{j+1}
\]
is nonempty and open. Indeed an open piece of \(D_{j+1}\) lies in \(G_j\). At any point of \(\partial H_j\), either the point is in \(\partial G_j\) or it belongs to \(G_j\cap\partial K_{j+1}\). In the latter case it lies on the new wall by (1) for \(j+1\) and the fact that it lies off all older closures. The new physical field agrees with \(u\) on \(G_{j+1}\), and its zero wall trace gives \(u=0\) at this boundary point. Thus \(u\) solves Helmholtz in \(H_j\) and vanishes continuously on its entire boundary.

The same holds for the terminal region \(H_{\mathrm{out}}=O\setminus K_j\). It is a nonempty open region because \(K_j\Subset O\), and its inner boundary is covered by (1). At the outer boundary \(u=0\) by its equality with the physical outer field in the exterior of \(O\).

These zero values give membership in \(H^1_0\) on each of these open regions even if its boundary is irregular. On a fixed bounded box the first total field, extended by zero through its own smooth Dirichlet obstacle, is Lipschitz. The extension has bounded piecewise gradients and no boundary jump, so belongs to \(W^{1,\infty}\) there. For \(H=H_j\) or \(H_{\mathrm{out}}\), the restricted field is therefore bounded by a constant times \(\operatorname{dist}(x,H^c)\) inside \(H\). Cut it off to zero within distance \(\epsilon\) of \(H^c\), retaining it beyond \(2\epsilon\), with cutoff gradients of size at most \(1/\epsilon\). The difference tends to zero in \(H^1(H)\) because the gradient error is bounded on the shrinking interior collar, whose measure tends to zero. Interior mollification finishes the approximation by compact smooth tests. This supplies the weak Dirichlet eigenfunction on \(H\) with eigenvalue \(k^2\).

## The volume budget and the gap count

On every nonempty open subset of \(G_j\), the real and imaginary parts of \(u\) are linearly independent over \(\mathbb R\). A real linear relation on that subset extends throughout the connected \(G_j\). Evaluate along the two sequences \(r d\) with \(kr=2\pi m\) and \(kr=2\pi m+\pi/2\) as \(m\to\infty\). The scattered correction decays and the two incident phases force both coefficients to be zero.

Thus each nonempty \(H\) above supports two independent real modes at \(k^2\), which implies \(|H|\ge q_k\). For a direct proof, choose a nonzero real combination \(f\) with \(\int_H f=0\). Its positive and negative parts are both nonzero. They are Dirichlet trials with Rayleigh quotient \(k^2\), by testing the \(f\) equation with each part. Each part belongs to \(H^1_0\) of its own open sign set, by the same distance cutoff using Lipschitzness and the zero values on the sign-set boundary. Faber–Krahn gives each sign set volume at least \(|B_{\pi/k}|\), since the ball's ground eigenvalue is \(\pi^2/r^2\) in three dimensions. This is the two-ball spectral bound. [Brasco–Pratelli, the Krahn–Szegő inequality](https://cvgmt.sns.it/media/doc/paper/1034/brascopratelli_SI_revised.pdf#page=6)

For a finite selection of \(m\) candidates in which each new closure lies partly outside the preceding fill, the \(m-1\) successive \(H_j\) are mutually disjoint, and the terminal \(H_{\mathrm{out}}\) is disjoint from them. All these regions lie in \(O\setminus K_1\). Consequently
\[
                  m q_k\le |O|-|K_1|=|O|-|D_1|<|O|.                 \tag{2}
\]
The last equality uses the connected exterior and smooth boundary of the first inner. Each successive fill contributes one increment and the terminal region contributes the final term, including when there is only one inner.

Filling preserves every distance from the outer wall. For \(p\in S\) any segment from \(p\in G_j\) to \(x\in K_j\) first meets \(K_j\) on \(\partial G_j\subseteq A_j\). This gives \(\operatorname{dist}(p,K_j)\ge\operatorname{dist}(p,A_j)\), and the reverse holds by inclusion. Take any finite selection representing distinct minimum gaps and sort it by decreasing gap. The minimum distance from \(S\) to the preceding fill is the minimum among the preceding individual gaps. The new gap is strictly smaller, so its closure cannot lie wholly in that fill. Equation (2) applies to any such finite selection, giving the stated ceiling bound for the entire set of gap values.

## Attainment and the common collar

Start with any member. Whenever the current fill fails to contain a member, adjoin one such member and take the next fill. Equation (2) makes indefinite addition impossible. The final compact \(K_*\Subset O\) equals the fill of the closed union of the entire family. Indeed that closed union lies in \(K_*\), while the finite witness union lies in the full closed union. Monotonicity of filling and the fact that filling a filled set changes nothing give both inclusions. This proves uniqueness and realization by finitely many witnesses, with the bound (2).

The common collar has positive width \(\operatorname{dist}(S,K_*)\), which equals the smallest gap among the finite witnesses. Pointwise, \(\operatorname{dist}(p,K_*)=\inf_{D\in\mathcal F}\operatorname{dist}(p,\overline D)\) for every \(p\in S\), and one of the finite witnesses realizes this infimum. All the physical inner fields agree on the connected exterior of \(K_*\), since each is defined there and agrees near infinity. In particular they give the same analytic continuation of the exterior outer field through this common collar. The count bounds gap values and the size of a witness selection, and allows more than one obstacle at the same gap.

## Axial incidence with a common equatorial reflection

If the fixed outer and all comparison obstacles are mirror-symmetric in \(z=0\) and the incident direction is axial, the same conclusions hold with \(q_k=4|B_{\pi/k}|\). Indeed all the filled regions and increment regions are mirror-symmetric. Reflection of the physical traveling field gives the opposite incidence, and the difference divided by \(2i\) is the odd total field with incident part \(\sin(kz)\) for \(d=e_z\), or its negative for \(d=-e_z\). This field vanishes on every chamber wall above and on the equator.

On each nonempty open upper chamber the two real odd quadratures are independent. If a linear relation holds there, it continues throughout the exterior of the first inner obstacle. Along a far horizontal ray at a fixed nonnodal height, the incident standing wave is a nonzero real constant and the scattered wave decays. This forces the coefficient of the real part in the relation to vanish. If the imaginary part were identically zero, the scattered correction would be real and outgoing, hence zero by the Sommerfeld condition and Rellich. The remaining incident standing wave cannot vanish on the whole boundary of a nonempty bounded open obstacle. A nonnodal horizontal slice through its interior must end at one of its wall points at that same height. Thus the odd field on the upper portion of a chamber incurs the same two-ball cost, with its equatorial trace handled by the distance cutoff. Reflection doubles the volume cost for the full chamber. [Physical standing-wave independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)
