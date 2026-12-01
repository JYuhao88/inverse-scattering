# A transverse near-ball gap without an inner support margin

Fix \(b,L>0\) and \(0<\delta<b\). Translate the reference center to zero. Let \(O\) be a bounded smooth sound-soft solid with radial wall \(r=b+\rho(\omega)\), and let \(C\) be a nonempty bounded smooth sound-soft solid with connected exterior, \(\overline C\subseteq\overline B_L\), star-shaped with respect to some point \(z_C\in C\). Thus every segment from \(z_C\) to a point of \(C\) lies in \(C\). No positive lower bound on \((y-z_C)\cdot\nu_C(y)\) is required. The center may vary with \(C\). For one unit incident direction \(d\), require a unit \(n\perp d\) such that
\[
                       \sup_{y\in\overline C}n\cdot y\le b-\delta .       \tag{1}
\]
There are \(\eta_0>0\) and \(K_0\ge1\), depending only on \(b,L,\delta\), such that \(\|\rho\|_{C^2}\le\eta_0\) and \(k\ge K_0\) imply different complete complex far fields. More precisely, the physical total of \(C\) has an averaged incident-demodulated trace of modulus at least \(1/2\) on a fixed-size exposed chart of \(\partial O\), with cutoff mass one in chart coordinates. This high-frequency statement allows crossing walls and sealed pockets in their common exterior.

## Two cutoffs and a bounded volume source

Write \(p=e^{ikd\cdot x}\), \(u_C=p+w\), \(w\) the outgoing scattered field, and \(P_k=-\Delta-k^2\). Choose a fixed smooth compactly supported \(\zeta\) which is one on a neighborhood of \(\overline B_L\). In the exterior of \(C\), \(v=w+\zeta p\) is outgoing, has zero Dirichlet trace and satisfies \(P_kv=[-\Delta,\zeta]p\). The force is supported in a fixed annulus positively separated from \(\overline C\), and its \(L^2\) norm is bounded by \(M(1+k)\) uniformly in \(d\).

For each \(C\) recenter at \(z_C\) and take the same radius \(S\) large enough that \(B_S(z_C)\) contains the common force support, the obstacle and the entire observation region needed below, with room to spare. This is possible since \(z_C\in B_L\). Graham–Pembery–Spence, Definition 2.1, Definition 2.2(i), Condition 2.4 and Theorem 2.5, apply with \(A=I\), refractive index one, \(\mu_1=\mu_2=1\), zero Dirichlet data and compactly supported \(L^2\) forcing. In dimension three their (1.9)–(1.10) give, with norms on the truncated exterior on the left,
\[
 \|\nabla v\|_2^2+k^2\|v\|_2^2
       \le 4\bigl[S^2+(S+1/k)^2\bigr]\|[-\Delta,\zeta]p\|_2^2.
\]
For \(k\ge1\) the right side is \(O(k^2)\). Subtracting \(\zeta p\) therefore gives \(\|w\|_2\le M'\) and \(\|\nabla w\|_2\le M'k\) on any needed fixed bounded region of the exterior. The positive normal-support constant appearing in the paper's nonzero-boundary-data estimate is unnecessary for this homogeneous boundary problem. [Graham–Pembery–Spence, Theorem 2.5 and (1.9)–(1.10)](https://arxiv.org/pdf/1801.08095)

A second cutoff is adapted to \(n\). Choose a fixed-radius smooth radial cutoff which equals one in a neighborhood of \(\overline B_L\), and multiply it by a smooth function of \(n\cdot y\) which is one for \(n\cdot y\le b-7\delta/8\) and zero for \(n\cdot y\ge b-3\delta/4\). Call the product \(\psi_n\). It equals one on an open neighborhood of \(\overline C\) by (1), with uniform positive distance to its transition. Its support fits in a fixed ball and in \(n\cdot y\le b-3\delta/4\). The entire-space field \(W=(1-\psi_n)w\), set to zero near \(\overline C\), is smooth, outgoing, and satisfies
\[
 P_k W=F_{C,n}=2\nabla\psi_n\cdot\nabla w+(\Delta\psi_n)w .
\]
The second cutoff and its derivatives have shape-independent bounds. Thus \(\|F_{C,n}\|_1\le M'' k\) by the local volume estimates and the fixed support volume. There is no boundary measure in this identity. By outgoing free-space uniqueness,
\[
 W(x)=\int \frac{e^{ik|x-y|}}{4\pi |x-y|}\,F_{C,n}(y)\,dy .
\]
Where \(\psi_n=0\) this represents the actual scattered field \(w\), including the patch used below.

## Exposed chart and the two-stage oscillatory estimate

Use \(d,e,n\) as orthonormal directions at \(bn\), and write the reference round chart as \(X_0(s,t)=sd+te+\sqrt{b^2-s^2-t^2}\,n\). For a sufficiently small fixed rectangle and sufficiently small \(\eta=\|\rho\|_{C^2}\), the actual chart \(X\) has \(\|X-X_0\|_{C^2}\le M_b\eta\) and height \(n\cdot X>b-\delta/2\). Indeed radial parametrization over the round chart followed by horizontal projection is a \(C^2\)-small perturbation of the identity, with uniformly invertible derivative and inverse \(C^2\)-close to the identity on a smaller rectangle. All constants work in every orthonormal frame. Small \(C^2\) radial perturbations retain positive principal curvatures and strict convexity. The outer normals on this chart have positive \(n\)-component. Hence each open \(+n\) ray from the chart stays exterior to \(O\) by support and exterior to \(C\) by height. The ray belongs to the unbounded common exterior. A match would give \(u_C(X)=0\) by Rellich and continuity.

For source points \(y\) in the allowed fixed ball and \(n\cdot y\le b-3\delta/4\), put \(\phi_X=|X-y|-d\cdot X\). At the center of the round chart \(\partial_s\phi_{X_0}=d\cdot(bn-y)/|bn-y|-1<0\) uniformly, by the positive \(n\)-separation and bounded source positions. After reducing the rectangle and \(\eta_0\), this derivative stays bounded above by a negative constant, uniformly for \(X\) and \(y\). Source distance stays at least \(\delta/4\). Choose a fixed nonnegative smooth \(\chi(s,t)\) compactly supported in the rectangle with integral one. Define
\[
 I_X(y)=\int e^{ik\phi_X(s,t)}\frac{\chi(s,t)}{4\pi|X(s,t)-y|}\,ds\,dt,
 \qquad B_X=\partial_s\left(\frac{\chi}{4\pi|X-y|\,\partial_s\phi_X}\right).
\]
The first integration by parts leaves \(B_X\) and costs \(1/k\). Its difference from the same \(B_0\) for the round chart has \(L^1(ds\,dt)\) norm at most \(M_1\eta\), because this amplitude involves only two chart derivatives and uses the separated denominators. For \(B_0\), integrate by parts a second time at the **actual** phase \(\phi_X\), using \(\partial_s(B_0/\partial_s\phi_X)\), whose \(L^1\) norm is uniformly bounded. Compact supports kill endpoint terms in both steps. It follows uniformly on the source support that
\[
                            |I_X(y)|\le M_2(\eta/k+1/k^2).
\]
The claim is the same scalar two-stage estimate as in the [positive-support argument](near-ball-transverse-star-gap.md), with a volume source in place of the physical wall density. [Lean integration-by-parts estimate](../InverseScattering/TransversePatchRemainder.lean)

The averaged incident contribution is \(\int\chi e^{-ikd\cdot X}p(X)=1\). Fubini and the exact volume representation bound the scattered contribution by \(M''M_2(\eta+1/k)\). Choose \(\eta_0\) small and \(K_0\) large so the latter is at most \(1/2\). This proves the asserted trace bound and contradiction to an exposed wall zero.

## All-frequency consequences using the bounded-band hypotheses

Keep \(b,L,\delta\) and (1). In either of the following cases a single smaller \(C^2\) tolerance on \(\rho\) gives separation for every \(k>0\). First choose \(K_0\) from the high-frequency proof, then decrease the tolerance using the two-sided set squeeze \(B_{b-\epsilon}\subset O\subset B_{b+\epsilon}\) required by the corresponding bounded-band result.

- **Arbitrary smooth convex comparisons in the fixed size class.** Take any direction \(d\) satisfying (1). Every such comparator is star-shaped about an interior point. The bounded-frequency result for a reference squeezed between concentric balls permits arbitrary smooth convex comparisons, including crossing ones, and has no lower curvature bound or inradius bound. The high-frequency part here uses the common size bound \(L\). [Bounded-band convex comparison theorem](hausdorff-near-ball.md#arbitrary-convex-comparisons-including-flat-limits)
- **Axial reference and axial incidences.** Suppose \(O\) is rotation invariant about a line through the reference center and \(d\) is one of its two unit directions. The comparison retains the general point-star hypothesis and can be nonsymmetric. The bounded-band theorem uses exact symmetry of the reference and incidence; a hypothetical matching comparison inherits that symmetry. It works with a varying interior star point and no uniform star kernel. The high-frequency part needs only (1) and the fixed size bound. [Bounded-band axial star comparison theorem](star-shaped-comparisons-near-ball.md)

Both corollaries apply in particular to \(\overline C\subseteq\overline B_{b-\delta}\), by taking \(L=b\). There is no claim of a shared high-frequency cutoff for unbounded sizes with only (1), or of a bounded-frequency result for all point-star \(C\) under nonaxial incidence. The uniform averaged trace margin is the high-frequency conclusion.

The independent native review verified the high-frequency volume-source proof and both bounded-band applications, including convex degeneration and axial star centers without a uniform kernel. [Signed review receipt](../experiments/danus/signed-runs/weak-star-transverse-volume-gap/receipt.json)
