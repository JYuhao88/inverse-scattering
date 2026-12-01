# One-wave uniqueness for obstacles with a prescribed convex hull

Let \(D_1,D_2\subset\mathbb R^3\) be bounded connected smooth sound-soft domains with connected exteriors. For \(K_i=\overline D_i\) and \(n\in S^2\) set
\[
 h_i(n)=\max_{p\in K_i}p\cdot n,\qquad T=\{n:h_1(n)=h_2(n)\}.
\]
A direction in \(T\) means the two obstacles have the same outer supporting plane with outward normal \(n\). Their points on that plane could be different.

**At any fixed \(k>0\) and \(d\in S^2\), the full complex far field is injective among all such obstacles with a prescribed convex hull.** More generally, if two distinct obstacles have the same far field for even one wave, then \(T\) is contained in finitely many Lipschitz curves on \(S^2\). In particular \(\mathcal H^1(T)<\infty\) and \(T\) has zero spherical area. Knowing that two candidates have equal support heights on a set of infinite length suffices to distinguish them at an individual wave, irrespective of trapping, eigenvalue multiplicity, nesting, or the size of \(k\). The support heights are an a priori constraint on the shape class. The assertion does not recover those heights from far-field data.

## A direct proof for a prescribed hull

The shared compact convex hull \(H\) has an exposed singleton. For example, take any \(a\) and choose \(p\in H\) farthest from \(a\), at distance \(R>0\). The ball \(\overline B_R(a)\) encloses \(H\); its plane tangent at \(p\) meets that ball only at \(p\). Both compact solids attain their maxima for the outward normal of this plane and have the same support function as \(H\), so both contain \(p\). It lies on both smooth walls with that outward normal, and the outward open ray reaches infinity in the common exterior. The [accessible-tangency theorem](../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md) identifies the two domains if their fields agree at the prescribed wave. In particular the conclusion holds for nonconvex obstacles with potentially different indentations.

## How many supporting planes can agree for distinct matching obstacles?

Assume a match at one fixed wave and \(D_1\ne D_2\). Record all possible choices of witnesses in the compact set
\[
 \mathcal T=\{(n,p,q)\in S^2\times K_1\times K_2:
                 p\cdot n=h_1(n)=h_2(n)=q\cdot n\}.
\]
Compactness follows from continuity of the support functions. Its projection is \(T\). If \(p=q\), the outward ray gives precisely the accessible tangency in the preceding proof. Thus \(p\ne q\) throughout \(\mathcal T\). If \(\mathcal T\) is empty there is nothing to cover. Otherwise \(|p-q|\) has a strictly positive minimum there. The following local estimates use just the separation at the chart center.

Fix a triple \((n_0,p_0,q_0)\), let \(s=|p_0-q_0|>0\), and put \(v=(p_0-q_0)/s\), which is orthogonal to \(n_0\). In a closed box about that triple take \(|n-n_0|\le1/4,\ |p-p_0|,|q-q_0|\le s/8\). Its interior contains the triple. Denote the projection of its intersection with \(\mathcal T\) by \(P\). For any \(n,m\in P\), select witnesses \(p_n,q_n,p_m,q_m\) inside the same box and write \(\Delta=m-n\). The common support increment \(a=h_1(m)-h_1(n)=h_2(m)-h_2(n)\) satisfies
\[
 p_n\cdot\Delta\le a\le p_m\cdot\Delta,\qquad
 q_n\cdot\Delta\le a\le q_m\cdot\Delta .
\]
Consequently \(|(p_0-q_0)\cdot\Delta|\le(s/4)|\Delta|\). Also \((m+n)\cdot\Delta=0\) since \(m,n\) are unit directions. Subtracting their midpoint from \(n_0\) shows \(|n_0\cdot\Delta|\le|\Delta|/4\). For \(w=n_0\times v\), Pythagoras now gives
\[
        |w\cdot(m-n)|\ \ge\ \sqrt{7/8}\,|m-n| .
\]
Thus \(n\mapsto w\cdot n\) is injective on \(P\) with a Lipschitz inverse on its compact image in the real line. If the image has more than one point, extend that inverse by affine interpolation on each complementary interval between its extrema. The extension stays in the closed Euclidean ball \(\overline B_{1/4}(n_0)\), on which radial projection to \(S^2\) is Lipschitz. This gives a Lipschitz curve on the sphere containing \(P\); a point image gives a constant curve. A finite family of the interiors of the triple boxes covers the compact \(\mathcal T\). Their associated closed projections cover \(T\), proving the finite-length assertion. No topology of \(T\) itself is needed. [Native proof review](../experiments/danus/single-wave-uniqueness/union-support-first-hit-review/support-heights/receipt.json) · [Support increment estimate in Lean](../InverseScattering/TransverseSupportGap.lean) · [Axiom audit](../experiments/devcloud/20261201T172834Z-edb74dfa/lean-target-axioms.log)

## Orthogonal silhouettes

For a unit \(v\), the support function of the orthogonal projection of \(\operatorname{conv} K_i\) onto \(v^\perp\) is exactly \(h_i\) restricted to \(S^2\cap v^\perp\). Thus equal projected convex silhouettes on that plane give a whole great circle in \(T\). Distinct unoriented axes give distinct great circles, and each two meet in only two points. For every \(N\) such viewing axes, \(\mathcal H^1(T)\ge2\pi N\). A distinct pair that matches in one wave can therefore share equal convex silhouettes in only finitely many unoriented views. If a comparison class prescribes identical silhouettes in any infinite set of different unoriented views, the far field of any one wave distinguishes every member. Each silhouette is compared in the same spatial coordinates.

This argument concerns a single prescribed incident direction and frequency. The [high-frequency proof for a fixed pair](union-support-first-hit.md) uses the same accessible-tangency result together with new estimates on the physical Neumann densities.

## A single additional support height for a fixed datum

Fix \(k,d\) and a realizable full far field. By the [finite-fiber theorem](single-wave-finite-fiber.md) the candidate list is finite. For each distinct pair on it, its set \(T\) above is a compact subset of finitely many Lipschitz curves. Their finite union has zero area. Outside this union **one real number \(h_D(n)\) distinguishes all candidates for this datum simultaneously**. If there are at least two candidates, the minimum of their finitely many pairwise height differences in absolute value is positive at each such \(n\), and stays positive on a neighborhood by continuity. Neither this separation nor the permissible directions are claimed to be uniform over all possible data. The silhouette argument also leaves at most finitely many unoriented viewing axes for which one projected convex silhouette fails to separate this list. The extra geometric measurement in each corollary is additional to the one-wave far field.

## Testing a support recovery formula against the ball

A sufficient next step for the unaugmented problem would be to prove, from the physical data alone, that indistinguishable obstacles have equal support heights on a set of infinite length. The most direct exponential-growth indicator fails a simple calibration. For perpendicular unit \(v,n\), define \(\zeta_t=\sqrt{1+t^2}\,v+itn\), so \(\zeta_t\cdot\zeta_t=1\). The analytically continued far-field representation on this complex quadric gives the upper bound
\[
 |A_D(\zeta_t)|\le (4\pi)^{-1}\|g_D\|_1 e^{kt h_D(n)}.
\]
For a ball of radius \(a>0\) centered at zero, the normalized upper growth \(\limsup_{t\to\infty}\log(1+|A_D(\zeta_t)|)/(kt)\) is **zero** for every \(v,n\); the support height is \(a\). To see this, set \(z=ka\). In the sphere's separated solution the degree-\(\ell\) term of the far field has modulus bounded by a fixed constant times
\[
 (2\ell+1)\,\left|\frac{j_\ell(z)}{h_\ell^{(1)}(z)}\right|\,
 |P_\ell(d\cdot\zeta_t)|.
\]
For fixed positive \(z\), the fixed-argument large-order estimates give \(|j_\ell(z)/h_\ell^{(1)}(z)|\le C_z A_z^\ell/(\ell!)^2\). In the Legendre generating function \((1-2xw+w^2)^{-1/2}\), take \(|w|=[4(1+|x|)]^{-1}\). Cauchy's estimate bounds \(|P_\ell(x)|\le 2[4(1+|x|)]^\ell\). Here \(|x|\le 2(1+t)\), uniformly in \(v,n,d\). The series converges on compact complex sets and is bounded by \(C\exp(C'\sqrt{1+t})\), since \(2\ell+1\le3^\ell\) for \(\ell\ge1\) and \(\sum x^\ell/(\ell!)^2\le\exp(2\sqrt{x})\) for \(x\ge0\). This proves the calibration. It leaves a precise requirement on a data-only recovery argument: it must detect information that the linear exponential growth rate discards even for a sphere. [Physical spherical coefficients](spherical-two-channel.md) · [NIST spherical Bessel definitions](https://dlmf.nist.gov/10.47.ii) · [NIST fixed-argument asymptotics](https://dlmf.nist.gov/10.19.i) · [Legendre generating function](https://dlmf.nist.gov/18.12.E11)
