# Critical contact separators for nonnested matching obstacles

Let \(C,D\subset\mathbb R^3\) be distinct bounded connected smooth sound-soft domains, with connected boundaries and connected exteriors. Use the same traveling plane wave \(p(x)=e^{ikd\cdot x}\), with \(k>0\) and \(|d|=1\). Assume neither open domain is contained in the other. If their complete complex far fields agree, then on **each** boundary there is a compact separator consisting of common contact points where both total Neumann traces vanish. Each such separator contains a nontrivial injective rectifiable arc. In particular a connected nonvanishing locus of the physical Neumann trace on either boundary rules out such a nonnested match.

## Exposed boundary and criticality

Write \(X_C=\mathbb R^3\setminus\overline C\), \(X_D=\mathbb R^3\setminus\overline D\), and let \(G\) be the unbounded component of \(X_C\cap X_D\). Rellich and unique continuation give \(u_C=u_D\) on \(G\) for the two total fields. On the \(C\) wall define
\[
       A_C=\partial C\cap X_D\cap\overline G,qquad
       K_C=\partial_{\partial C} A_C .
\]
The closure condition in this definition selects the wall sites accessible from the unbounded common exterior. It permits bounded components of the common exterior at this stage.

The set \(A_C\) is relatively open. At a point of \(\partial C\cap X_D\cap\overline G\), a small connected exterior-side graph collar of \(\partial C\) lies entirely in \(X_D\) and meets \(G\), hence belongs to \(G\). The whole local wall patch therefore lies in \(A_C\). The set is nonempty. Since \(C\nsubseteq D\) and \(D\) is regular open, there is \(x\in C\setminus\overline D\). Join \(x\) in the connected open set \(X_D\) to a point outside a ball containing both obstacles, and continue to infinity there. At the last exit from \(\overline C\) the path gives a point of \(A_C\).

Every point of \(K_C\) lies in \(\partial D\cap\partial C\cap\overline G\). A point of \(D\) cannot be a limit of \(A_C\). A point of \(X_D\) in the closure of \(A_C\) is in \(\overline G\) and hence already in the relatively open set \(A_C\). Smooth-wall boundary regularity gives continuous traces of the total fields and their gradients from their respective exteriors.

For \(q\in K_C\), suppose \(\nabla u_D(q)\ne0\). Then one real quadrature of \(u_D\) has nonzero gradient at \(q\). Extend that scalar field as a \(C^1\) function across its smooth wall in a local graph chart. Its zero set near \(q\) is a single regular hypersurface by the implicit function theorem. This hypersurface is the local \(D\) wall, since the entire wall patch is zero. But there are points of \(A_C\) arbitrarily close to \(q\). At every such point, the outer-side equality on \(G\) and continuity give \(u_D=0\), and these points lie in \(X_D\). This contradicts the unique local zero hypersurface. Thus \(\nabla u_D(q)=0\). Along points of \(G\) approaching \(q\), the two gradients agree. Consequently \(\nabla u_C(q)=0\) as well. This proves
\[
 K_C\subset \{q\in\partial C\cap\partial D:
                \partial_{\nu_C}u_C(q)=\partial_{\nu_D}u_D(q)=0\}.
\]
The symmetric statement holds with the labels exchanged.

## Each exposed frontier separates its wall

The subset \(A_C\) is both open and closed relative to \(\partial C\setminus K_C\). Assume for contradiction that it fills this complement. Then \(\partial C\subset X_D\cup\partial D\), and the full contact set \(T=\partial C\cap\partial D\) equals \(K_C\). Since the connected open set \(D\) misses \(\partial C\), it lies either in \(C\) or in \(X_C\). Noncontainment forces the latter. In particular the interiors are disjoint, and \(C\subset X_D\) also follows by openness.

Under these assumptions the full common exterior is connected. Otherwise a bounded component \(H\) has boundary in \(\partial C\cup\partial D\). No point of \(\partial C\setminus T=A_C\) can lie on \(\partial H\): its local connected exterior collar is already in \(G\). Hence \(\partial H\subset\partial D\), making \(H\) nonempty, open and closed in the connected exterior \(X_D\), an impossibility.

Glue \(u_C|_D\) to \(u_D|_{X_D}\) across \(\partial D\). At its points outside \(T\) their value and normal traces agree from the common exterior, now all of \(X_C\cap X_D\), and from regularity of \(u_C\) across those points. At points of \(T=K_C\), both values and both gradients are zero. Thus the gluing across the single **smooth** surface \(\partial D\) has no source term: integrate each piece by parts against a smooth compact test and cancel both surface terms using the matching traces. This also handles the case of a large contact set and requires no removability theorem for a rough interface. Elliptic regularity now gives an entire Helmholtz field, equal to the total field of \(D\) near infinity. Subtracting \(p\) gives an entire outgoing field, which vanishes by free-space radiation uniqueness. This contradicts the zero Dirichlet value on \(\partial D\) since \(|p|=1\).

It follows that \(A_C\) is a proper nonempty relatively clopen subset of \(\partial C\setminus K_C\), so \(K_C\) separates \(\partial C\). Exchanging the labels gives a separator on \(\partial D\). A compact totally disconnected metrizable set has covering dimension zero, and such a set cannot separate a connected two-dimensional manifold. Thus each separator has a connected subset with at least two points. Its closure in the compact separator is a nondegenerate continuum. If \(Z_C=\{q\in\partial C:\partial_{\nu_C}u_C(q)=0\}\), the complement of \(Z_C\) still meets both open parts of the separation of \(\partial C\setminus K_C\), since \(Z_C\) has empty relative interior by boundary Cauchy uniqueness. Therefore the full zero set \(Z_C\) also disconnects the wall. [Classical manifold nonseparation, recalled by Krupski and Valov, p. 1](https://arxiv.org/pdf/0901.1329)

## Finite length and an injective arc

For either obstacle the real field \(v=\Re u\) is a nontrivial real Helmholtz solution in the connected exterior \(X\), vanishes on its wall, and is smooth up to the wall. Nontriviality follows from traveling incidence and outgoing decay along the sequence \(x_n=(2\pi n/k)d\). On \(X\times\mathbb R\subset\mathbb R^4\), the lift
\[
               w(x,t)=e^{kt}v(x)
\]
is harmonic and zero on the product wall. On that wall, \(\partial_t w=0\), while \(\nabla_xw=e^{kt}\nabla v\). In particular the entire wall set \(Z=\{\partial_\nu u=0\}\), times an interval, lies in the boundary singular set of \(w\).

Apply Kenig–Zhao's Theorem 1.1 in dimension four at \((q,0)\) for any wall point \(q\). The product wall is smooth and hence \(C^1\)-Dini, with the small-radius conditions of Definition 2.4 satisfied after shrinking the local graphical radius. The lift is nontrivial on that chart by unique continuation. Its modified frequency at the fixed positive scale is finite. The surface denominator cannot vanish: the transformed spherical portion corresponds to the artificial boundary of a bounded local truncation, with zero data on the rest of its boundary; harmonic Dirichlet uniqueness would force the lift to vanish in a nonempty local open set. Thus the theorem gives a finite upper two-dimensional Minkowski content, including boundary points, in a smaller ball about \((q,0)\). [Kenig and Zhao, Definition 2.4 and Theorem 1.1](https://arxiv.org/abs/2102.07281)

Choose a compact smaller horizontal patch \(Z_*\subset Z\) and an interval \([-\ell,\ell]\), \(\ell>0\), with the product contained in that smaller four-dimensional ball. Denote the lifted singular set in this ball by \(S\), and write \(N_\epsilon\) for open ambient neighborhoods by distance less than \(\epsilon\). For each sufficiently small \(\epsilon>0\) the Minkowski bound and
\[
                 N_\epsilon(Z_*)\times[-\ell,\ell]
                    \subset N_\epsilon(S)
\]
give \(2\ell\,|N_\epsilon(Z_*)|_3\le |N_\epsilon(S)|_4=O(\epsilon^2)\). Here points need only be close in the horizontal coordinates, so no slicing estimate at a distinguished exceptional height is necessary. This bounds the upper one-dimensional Minkowski content of \(Z_*\), and implies \(\mathcal H^1(Z_*)<\infty\). A finite cover of the compact wall by such patches yields \(\mathcal H^1(Z)<\infty\). Thus each exposed separator, and each continuum found in it, has finite length. [Minkowski-to-Hausdorff comparison, Kenig and Zhao, Definition 2.7 and Remark 2.8](https://arxiv.org/abs/2102.07281)

In a nondegenerate continuum of finite \(\mathcal H^1\), any two distinct points can be joined within it by an injective Lipschitz path of finite length, by Alberti–Ottolini's Proposition 3.4. This proves that the common contact set contains a nontrivial rectifiable arc on which both complex Neumann traces vanish. The argument supplies a Lipschitz parametrization of an arc. Additional hypotheses are needed for a smooth or analytic contact arc. [Alberti and Ottolini, Proposition 3.4, p. 11](https://arxiv.org/pdf/1705.09941#page=11)


## A volume interval for arbitrary smooth competitors

Suppose the reference obstacle has connected nonvanishing locus for its complex total Neumann trace. The separator theorem reduces every compatible smooth connected-wall competitor to one of the two nesting orders or equality. In the two nesting orders the [no-contact theorem](touching-nodal-boundaries.md) gives strict inclusion for different walls. The [two sign-set volume bound](nodal-count.md#explicit-volume-estimate) then forces the two volumes to differ by at least \(8\pi^4/(3k^3)\). Thus a volume interval of smaller width containing the true and candidate volumes gives uniqueness, for this single fixed experiment, with no size, shape, or symmetry condition on the competitor beyond the initial smoothness and connectedness. It suffices in particular that the reference Neumann trace have only isolated zeros on its compact connected surface. The volume condition is additional information. Without it the argument leaves the strictly nested case open.
