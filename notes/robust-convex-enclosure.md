# An open dense set excluding strictly enclosing obstacles at every frequency

Consider a smooth shape chart of bounded convex obstacles in three dimensions with everywhere positive principal curvatures. In each of the following charts there is an **open dense** subset of inner obstacles with the stated property at **every** positive frequency.

| Inner shape chart | Incident plane wave | Strictly enclosing comparisons excluded |
|---|---|---|
| Rotations about a fixed axis and reflection in the equatorial plane | Along the axis | All bounded smooth bodies preserving that reflection |
| Rotations about a fixed axis | Along the axis | All bounded smooth bodies |
| Unrestricted | Every direction simultaneously | All bounded smooth bodies |

All comparisons have connected exterior. Openness and density use the inner chart's smooth topology. Each member of the subset has one shape neighborhood that works for the entire unbounded frequency range, independently of the separation, size, curvature or spectrum of the enclosing obstacle. In the first row, the exact shell Cauchy criterion therefore excludes matching even if both mirror sectors have multiplicity at least two. If the outer body also has a common rotation axis, this is precisely the axisymmetric trace question. [Shell restriction and gluing](shell-matching.md)

## A closed high-frequency estimate

For a shape \(D\) let \(p_D\) be its unique upstream supporting point, and put \(m(s)=\min(s,1)\) for \(s>0\). The reflected-wave estimate on this ray gives constants \(K_D,c_D>0\) such that
\[
  |u^s_{D,k}(p_D-sd)|\le 1-c_Dm(s)
       \qquad (s>0,\ k\ge K_D).
\]
Indeed, on a fixed interval \([0,S]\) the leading amplitude has wall deficit at least \(2\kappa_* s/(1+2\kappa_*S)\), where \(\kappa_*>0\) is the smaller pole curvature. The remainder is bounded by \(C_S s/k\) because it vanishes at the wall. Choose \(S\) first so the scattered amplitude is at most \(1/2\) beyond it, and then increase \(K_D\). This gives a common positive \(c_D\) on both pieces. [Fixed-body high-frequency derivation and its asymptotic inputs](high-frequency-upstream.md)

For integers \(n\ge1\) define
\[
 H_n=\bigcap_{k\ge n,\ s>0}
     \left\{D: |u^s_{D,k}(p_D-sd)|\le1-\frac{m(s)}{n+1}\right\}.
\]
Each set in the intersection is closed in the chart. The support point depends continuously on the body by compactness and uniqueness of the minimizer. For each fixed positive \(s\), the moving observation stays in a compact neighborhood separated from the wall under sufficiently small perturbations. Shape continuity of the exterior solution there gives continuity of the displayed value. No estimate of its shape derivative uniform in \(k\) is needed. The individual constants above show that the countable family \(H_n\) covers the chart. The Baire theorem then gives a dense open union of their interiors. The bound on a whole such interior uses its one integer \(n\). A point of a strictly enclosing wall has to lie on the ray, by boundedness and strict enclosure. There the physical total field cannot vanish because the incoming wave has modulus one. [Dalla Riva–Luzzini–Musolino, Theorem 4.1](https://arxiv.org/pdf/2110.05393#page=10) · [Mathlib's Baire covering lemma](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Baire/Lemmas.html#dense_iUnion_interior_of_closed)

## Completing the bounded part of the spectrum

At each base shape there is a neighborhood and a number \(\delta>0\) excluding every strictly enclosing comparison for \(0<k\le\delta\). For the outward trace of the total field write \(M=(4\pi)^{-1}\|\partial_\nu u\|_{L^1(\partial D)}\). Joint continuity of the pulled-back scattered Neumann datum, including at \(k=0\), continuity of the incident derivative and bounded surface Jacobians bound \(M\) on a neighborhood of \((D,0)\). Every match would require \(M^3\ge 2(\pi/k)^3\) by the capacity and shell-volume inequality. This supplies the entire low-frequency interval locally. [Mass and volume calculation](capacity-obstruction.md) · [Dalla Riva–Luzzini–Musolino, Theorem 4.3](https://arxiv.org/pdf/2110.05393#page=11)

For \(n\ge1\) let \(B_n\) be the union of all open shape neighborhoods on which every \(0<k\le n\) excludes every allowed strict enclosure. It is dense. In any nonempty open shape set first take a smaller open set with the common small-frequency cutoff just proved. For a fixed incident direction, on the remaining compact interval \([\min(\delta,n),n]\), the two-site result gives a dense open set of shapes with neighborhoods and nonvanishing escape paths over the entire band. Use the odd standing field for the mirror chart and the physical complex field in the other two charts. Intersect with the smaller open set. Every point of the intersection has a neighborhood belonging to \(B_n\). [Mirror-odd field, two-site rank and band stability](meridian-phase-jets.md#stability-on-a-compact-frequency-band) · [Unrestricted and rotation-only escape paths](paired-meridian-escape.md)

Finally take
\[
  G=\bigcup_{n\ge1}\big(B_n\cap\operatorname{int}H_n\big).
\]
Any nonempty open set meets some \(\operatorname{int}H_n\) in a nonempty open set. This in turn meets the dense \(B_n\). Thus \(G\) is open dense and has the asserted simultaneous-frequency property. In particular, all inner bodies admitting at least one matching strict enclosure at some frequency lie in a *single closed nowhere dense set*. This strengthens a countable intersection of compact-band open dense sets. The argument gives no membership test for a prescribed exceptional body and no numerical high-frequency cutoff.

## All directions on the same unrestricted neighborhood

For the unrestricted chart use the [four-site result](generic-shape-extensions.md#varying-the-illumination-direction-in-the-unrestricted-chart). Its residual set has no smooth exterior zero surface for any pair \((k,d)\). The [escape-path construction](paired-meridian-escape.md) at each such pair is stable in direction as well: the plane wave and its pulled-back Dirichlet and Neumann data vary continuously in \(d\). The compact middle has a positive minimum modulus, the first segment has a nonzero normal derivative in a fixed phase, and the outgoing tail retains a uniform layer bound. A finite cover of \([\delta,n]\times S^2\) gives one shape neighborhood for this whole product. At zero frequency the incident data are independent of direction, and the low-frequency bound above extends uniformly to nearby shapes and all directions by compactness.

On the high-frequency end, Taylor's corrected Kirchhoff expansion has the incident direction among its parameters. The [direction-uniform upstream calculation](uniform-incidence-upstream.md) gives the required positive \(c_D\) and finite \(K_D\) jointly for all directions of a fixed body. Merely knowing one cutoff for each direction would be insufficient for this step. Add a universal quantifier over \(d\) in \(H_n\); it remains closed, and the fixed-body uniform estimate ensures it still covers the chart as \(n\) varies. The same Baire argument now gives the third row of the table. For such an inner body, *one measurement* at any chosen \((k,d)\) suffices to distinguish it from every strict enclosure. No comparison using multiple incident directions is needed. [Taylor, Theorem 5.3](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/diffscat.pdf#page=20)

The argument also holds relative to smooth convex charts allowing zero principal curvatures, by density and openness of the positive-curvature locus described in the [compact-band note](paired-meridian-escape.md). For analytic even radial profiles on a fixed Bernstein ellipse, the same conclusion holds on the open positive-curvature locus in that Banach topology: the [analytic rank argument](meridian-phase-jets.md#real-analytic-radial-profiles) gives the dense two-site exclusion there, and the remaining estimates need only continuity under smooth convergence. No transversality in a prescribed finite-dimensional subfamily follows from either topology.

[Lean frequency cover](../InverseScattering/BaireFrequencyTail.lean) proves closedness, the Baire upgrade, and density and openness after intersecting with the corresponding band sets. To put the ray estimate in its additive-margin form, take the quantity \((|u^s|-1)/m(s)\) at positive \(s\), ceiling zero, with positive distances as samples, and with directions included in the unrestricted case. The moving-boundary continuity, high-frequency parametrix and generic rank estimates used to instantiate the physical hypotheses are written arguments.
