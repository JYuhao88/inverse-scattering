# A measured ball that every realizing obstacle must meet

Fix a positive wavenumber \(k\), one unit plane-wave incidence \(d\), and the full complex far field \(A\) with normalization \(u^s(x)=e^{ik|x|} A(\widehat x)/|x|+O(|x|^{-2})\). Suppose it is realized by a nonempty bounded smooth sound-soft solid \(C\) with connected exterior. For any \(q\in\mathbb R^3\) put
\[
 A_q(\omega)=e^{ik\omega\cdot q}A(\omega),\qquad
 R_A(q)=\frac1k\limsup_{\ell\to\infty}
    \left[(2\ell-1)!!\,\|\Pi_\ell A_q\|_{L^2(S^2)}\right]^{1/\ell},
 \tag{1}
\]
where \(\Pi_\ell\) is the spherical-harmonic projection of degree \(\ell\), and the sphere has its usual area measure. Then
\[
      \operatorname{dist}(q,\overline C)\ \le\ R_A(q)\
            \le\ \max_{x\in\overline C}|x-q|. \tag{2}
\]
The function \(R_A\) is 1-Lipschitz. In particular every realization at that one experiment meets the closed measured ball \(\overline B_{R_A(q)}(q)\). At radius zero this means \(q\in\overline C\).

## The exact continuation radius

In the shifted coordinates \(x=q+r\omega\), the outgoing spherical coefficients of the scattered field are
\[
             k i^{\ell+1} h_\ell^{(1)}(kr)\Pi_\ell A_q(\omega).
 \tag{3}
\]
The phase in \(A_q\) follows by expanding \(|q+r\omega|\) at infinity. Formula (3) follows by solving the spherical radial equation in the outgoing branch and comparing its \(e^{ikr}/r\) coefficient.

For fixed \(z>0\), the \(\ell\)-th root of \(|h_\ell^{(1)}(z)|/(2\ell-1)!!\) tends to \(1/z\). A locally uniform bound that suffices follows directly from the finite positive magnitude formula
\[
 z^2 |h_\ell^{(1)}(z)|^2
   =\sum_{m=0}^\ell \frac{(2m)!(\ell+m)!}{4^m(m!)^2(\ell-m)!}z^{-2m}.
\]
The \(m=\ell\) coefficient is \(((2\ell-1)!!)^2\). Dividing the \(m=\ell-h\) coefficient by that one gives at most \(2^h/h!\). Indeed the factors from \((2m)!\), \(4^m\), and \((m!)^2\) give \(\prod_{u=\ell-h+1}^{\ell}2u/(2u-1)\le2^h\), and the remaining factorial ratio \((2\ell-h)!/(2\ell)!\) is at most one. Consequently
\[
 (2\ell-1)!!\,z^{-\ell-1}
 \ \le\ |h_\ell^{(1)}(z)|\
 \le e^{z^2}(2\ell-1)!!\,z^{-\ell-1}.
 \tag{4}
\]
[NIST DLMF, finite Hankel expansion and squared magnitude](https://dlmf.nist.gov/10.49#iv)

On any closed annulus \(r>R_A(q)\), the root test with (4) gives uniform angular \(L^2\) convergence of the sum of (3). In particular the partial sums converge locally in spatial \(L^2\). Each solves Helmholtz, so the limit solves it distributionally and is real analytic by interior regularity. The series equals the physical scattered field far out by the outgoing spherical expansion. It thus gives an outgoing Helmholtz continuation on \(\{|x-q|>R_A(q)\}\). Conversely, whenever there is such a continuation on \(\{|x-q|>t\}\), projection onto each spherical harmonic and the radial equation give (3) on every sphere \(r>t\) from its agreement on the tail. On each such sphere the actual projected norms are bounded by the full \(L^2\) trace norm. The lower estimate in (4) implies \(R_A(q)\le r\), and hence \(R_A(q)\le t\). This proves the exact characterization and the upper bound in (2) by taking the circumball of \(C\).

The ball about \(q'\) of radius \(R_A(q)+|q-q'|\) contains the radius-\(R_A(q)\) ball about \(q\). Restrict the constructed continuation to the exterior of the larger ball and use the converse characterization to obtain \(R_A(q')\le R_A(q)+|q-q'|\). Interchanging the centers proves the Lipschitz bound.

## From continuation to intersection

Suppose \(\overline C\) misses \(\overline B_{R_A(q)}(q)\). The common exterior of the two closed sets is connected. Indeed, choose a slightly larger ball still disjoint from \(\overline C\). In the connected physical exterior of \(C\), take a path to the far region. If its start is inside the larger ball but outside the measured ball, first move radially to the larger boundary. Any portion that enters the larger ball can be replaced, between the first entry and last exit, by a path along its connected sphere. This detour avoids both closed sets and works also if \(R_A(q)=0\).

On that common exterior the physical scattered field and the measured continuation agree by continuation from the far region. The two open domains cover all of \(\mathbb R^3\) because the removed closed sets are disjoint. Gluing therefore gives an entire outgoing Helmholtz solution, which vanishes by free-space outgoing uniqueness. The physical total field would then be the unit-modulus plane wave, which is incompatible with zero trace on the nonempty sound-soft wall. This proves the lower bound in (2). The argument is related to the minimum-source-region and continuation viewpoint of [Kusiak and Sylvester, *The Scattering Support*](https://doi.org/10.1002/cpa.3038). Here the conclusion is stated directly for each centered test ball and uses the physical Dirichlet wall after gluing.

## A test for a prescribed internal pocket

For \(P=B_s(p)\) with \(|p-q|>s+\epsilon\), a proposed comparison confined by \(\overline C\subset\{x:\operatorname{dist}(x,\partial P)<\epsilon\}\) has \(\operatorname{dist}(q,\overline C)\ge |p-q|-s-\epsilon\). Therefore
\[
                  R_A(q)<|p-q|-s-\epsilon \tag{5}
\]
excludes that proposed realization, even when the pocket is entirely internal to the reference, and for every possible pocket multiplicity. The test applies at a fixed experiment and requires no limiting shape argument. For a bound in (5), it suffices that scattered trace coefficients on an enclosing receiver sphere of radius \(S\) about \(q\) in an actual reference experiment producing \(A\) decay as \(O(e^{-\sigma\ell})\) in angular \(L^2\). Equations (3)–(4) give \(R_A(q)\le S e^{-\sigma}\). The [complex-rotation trace estimate](near-ball-complex-rotations.md) supplies such angular bounds for actual analytic near-ball references. The [weighted ball-data criterion](weighted-ball-data-uniqueness.md) instead uses a stronger weighted comparison with a known ball to obtain a shape conclusion. The [separating-sphere collar argument](off-center-dipole-robin-detuning.md) gives a different necessary condition for small full \(L^2\) discrepancies. The [measured containing-ball test](measured-containing-balls.md) bounds where a realizing solid can lie, whereas (2) requires it to meet a specific ball.

For exact sphere data with center \(c\), one has \(R_A(q)=|q-c|\). The scattered field is analytic and outgoing off \(c\) by the [punctured Mie continuation](ball-nodal-rigidity.md#two-holomorphic-fields-from-one-measurement). The singularity at \(c\) cannot be removable, since an entire outgoing scattered field would be zero. The continuation characterization then gives the claimed radius.

Equation (5) is an exact-data certificate. It reads the whole large-degree tail and does not by itself give an \(L^2(S^2)\) stability margin. For example, in the unrestricted space of patterns the finite harmonic truncations about \(q\) converge in \(L^2\) while every such truncation has radius zero at \(q\). This observation concerns the radius functional on patterns and makes no assertion about physical realization of the truncations.

The native review checked the exact continuation radius, detour and gluing, Lipschitz estimate, and internal pocket test. [Signed radius review](../experiments/danus/signed-runs/measured-inner-pocket-penetration/receipt.json)

## Intersecting the measured balls

Define \(K_A=\bigcap_{q\in\mathbb R^3}\overline B_{R_A(q)}(q)\). The exterior continuations from the data glue to an analytic outgoing Helmholtz field on \(\mathbb R^3\setminus K_A\). In fact, the overlap of the exteriors of any two of the balls is connected. At a point outside both, a ray in a direction perpendicular to both center displacements stays outside both and reaches the common distant exterior. Thus the separate continuations agree on every pairwise overlap. The set \(K_A\) is compact and convex. It is nonempty, since an empty intersection would give an entire outgoing scattered field. By the continuation characterization,
\[
                  R_A(q)=\max_{x\in K_A}|x-q| .
\]
One inequality follows by inclusion of \(K_A\) in each defining ball. For the reverse, restrict the glued field outside the circumball of \(K_A\) about \(q\).

More generally, any compact set \(J\) outside which this far field has an outgoing continuation satisfies \(K_A\subseteq\operatorname{conv}J\). Every ball containing \(J\) is an allowable enclosing test ball. Their intersection is exactly \(\operatorname{conv}J\): for a point strictly separated from \(J\) by a plane with unit normal \(n\), take the center \(-Ln\) and \(L\) large. The squared distance to the separated point then exceeds its maximum over \(J\). In particular \(K_A\subseteq\operatorname{conv}\overline C\) for every realization. Conversely a smooth cutoff equal to zero near \(K_A\) and one outside any specified neighborhood gives an entire outgoing field with a smooth compact volume source in that neighborhood. It retains \(A\). This identifies \(K_A\) with the convex scattering support, the intersection of compact convex carriers of the outgoing continuation. The range-test formulation states the continuation and intersection properties in its Lemma 3.1, Definition 3.2, and Lemma 3.3. [Kusiak and Sylvester, *The Scattering Support*](https://doi.org/10.1002/cpa.3038) · [Potthast, Sylvester and Kusiak, *A range test*, §3](https://sites.math.washington.edu/~sylvest/papers/rangetest.pdf#page=6)

The realizing sound-soft solid must meet \(K_A\) itself. If it misses \(K_A\), use a small closed convex parallel body of \(K_A\) disjoint from \(\overline C\) in the earlier detour argument. Its boundary is path connected. A point inside the parallel body but outside \(K_A\) can move radially outward from a point of \(K_A\) until it reaches that boundary, remaining outside \(K_A\) by convexity. A path in the connected physical exterior can now bypass the parallel body along its boundary, proving connectedness of \(\mathbb R^3\setminus(K_A\cup\overline C)\). Gluing on this overlap gives the same entire outgoing contradiction. This excludes a comparison confined near a carrier separated from \(K_A\), even when the carrier surrounds \(K_A\).

If the full common exterior \(\mathbb R^3\setminus(K_A\cup\overline C)\) is connected, the two fields glue on the complement of \(K_A\cap\overline C\). Minimality then gives
\[
              K_A=\operatorname{conv}(K_A\cap\overline C).
\]
Every extreme point of \(K_A\) lies in \(\overline C\), by the finite convex-combination property in \(\mathbb R^3\). If \(K_A\) is full-dimensional and strictly convex, every boundary point is extreme. The connected physical exterior of \(C\) cannot contain an interior point of \(K_A\) in that case, since a path to infinity would cross \(\partial K_A\subseteq\overline C\). Thus \(K_A\subseteq\overline C\) under these extra hypotheses. Without the connected joint exterior, the gluing argument only identifies the fields on its unbounded component.

For a finite family \(C_1,\ldots,C_N\) realizing the same complex data, suppose every full pairwise common exterior is connected. Their scattered fields agree on every pairwise overlap and therefore glue on \(\mathbb R^3\setminus J\), where \(J=\bigcap_i\overline C_i\). Thus \(J\ne\varnothing\) and \(K_A\subseteq\operatorname{conv}J\). The [matched-intersection capacity argument](matched-intersection-capacity.md) uses the same physical exterior gluing to derive a separate capacity restriction on \(J\).

A separate native review checked the convex continuation carrier, physical intersection, extreme-point and strictly convex containment conclusions with their topology assumption, and the matched-family intersection. [Signed convex-support review](../experiments/danus/signed-runs/measured-convex-pocket-support/receipt.json)
