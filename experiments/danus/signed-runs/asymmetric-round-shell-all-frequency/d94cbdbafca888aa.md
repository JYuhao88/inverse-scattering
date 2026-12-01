---
fact_id: d94cbdbafca888aa
problem_id: single-wave-uniqueness
author: asymmetric-round-shell-all-frequency-independent-review
predecessors: [2dfc13ed72936389, d47993303c019506]
glossary_introduces: {}
external_refs: []
---

## statement
Fix the exact real-analytic nested fivefold-resonance family of signed fact 2dfc13ed72936389, with reference spherical radii 1/3 and 1. For each sufficiently small fixed positive family parameter ε there is c_ε>0 such that at every real k>0 and unit incidence d, the actual physical outer Neumann trace under unit plane-wave incidence lies at L² distance at least c_ε(1+k)^(2/3) from the full complex Dirichlet shell outer normal trace space at k². In particular every such prescribed wave separates the pair, at the exact fivefold resonance and elsewhere. The constant c_ε is allowed to depend on the chosen fixed pair.

## proof
The family construction, strict positive curvatures and nesting, and the positive compact-band gaps for small C² deformations are supplied by signed fact 2dfc13ed72936389. The two-sided real-geometry Morawetz–Ludwig estimate used to obtain the polynomial bound on the inner physical Neumann mass is also explained in signed fact d47993303c019506, but its theorem concerns another family and its geometric conclusions are not used here. The new proof below only invokes well-posedness, Rellich, the cited primary estimates of the star-shaped outgoing resolvent and curved single layer, and the smoothness and fixed positive shell thickness of this family. The compact-band step handles each actual shell eigenfrequency separately. No all-frequency statement for arbitrary unconstrained outer enclosures is needed or claimed as part of this review.

## All frequencies for each fixed tuned pair

For each sufficiently small **fixed** positive \(\epsilon\) in the exact fivefold family above, there is a pair-dependent \(c_\epsilon>0\) such that every \(k>0\) and every unit incident direction satisfy
\[
  \operatorname{dist}_{L^2(\partial D_o)}(g_o(k,d),T(k))
                       \ \ge c_\epsilon(1+k)^{2/3}.                     \tag{2}
\]
The exact fivefold tuning remains at \(k_*^2\). The growing bound (2) relies on the smooth convergence of the constructed pair and on a fixed positive-curvature outer wall. The earlier band result requires only small \(C^2\) distance and has a lower constant uniform over its prescribed positive band and over both shapes.

### Separation by every prescribed wave

The constructed inner and outer radii of signed 2dfc13ed72936389 converge smoothly to their two distinct concentric spheres, because their profiles lie in fixed finite-dimensional spaces and the analytic control correction is O(ε²). The following separated-support estimate gives all-frequency separation for this specified pair.

The inners have a common positive star support about zero and a common volume and radius upper bound. Their physical total Neumann densities \(g_i\) satisfy \(\|g_i\|_{L^1}\le C(1+k)\) uniformly. In fact the two-sided Morawetz–Ludwig identity applied to the outgoing layer of \(g_i\), which equals the incident wave inside and minus the scattered wave outside, gives
\[
 \|\sqrt w\,g_i\|_2\le
 2\|(x\cdot\nabla+1-ik|x|)e^{ikd\cdot x}/\sqrt w\|_2,\qquad
 w=x\cdot\nu_i.
\]
The multiplier on the incident wave has modulus at most \(1+2k\max|x|\). By Cauchy–Schwarz, \(w\ge h>0\) on every inner wall, and \(\int w\,dS=3|D_i|\), this gives \(\|g_i\|_1\le6|D_i|(1+2k\max|x|)/h^2\). [Two-sided Morawetz–Ludwig identity, Spence et al., equations (2.14), (2.15), (4.12)](https://people.bath.ac.uk/eas25/papers/scom.pdf)

On the round outer sphere, choose a support direction \(n\perp d_0\) for a reference incident direction \(d_0\). At its support point \(p=bn\) choose a chart \(X\) with first tangent \(d_0\). For \(y\) in a fixed closed neighborhood of the inner ball, \((p-y)\cdot n\) has a uniform positive lower bound. Therefore
\[
  \left.\partial_1(|X-y|-d_0\cdot X)\right|_{p}
    =\frac{p-y}{|p-y|}\cdot d_0-1<0
\]
uniformly in such \(y\). The strict inequality persists on a small chart, transported to every small-\(\epsilon\) outer wall, and for \(d\) near \(d_0\). Use a smooth, compactly supported chart weight \(\chi\) with integral one. The physical inner total has the demodulated average
\[
 J=\int\chi(q)e^{-ikd\cdot X(q)}u_i(X(q))\,dq=1+O(k^{-1}).
\]
Indeed its incident average is exactly one, while its outgoing single layer tested with this weight is \(O(k^{-2})\|g_i\|_1\). Two integrations by parts in the first chart coordinate suffice, with no endpoints and with uniform bounds through three chart derivatives. A finite incidence cover gives one common high threshold \(K_0\) for \(|J|\ge1/2\). At exact matching the inner total vanishes on the outer wall, contradicting this average. [Transverse support estimate](transverse-support-frequencies.md#the-exact-test-at-a-transverse-support-point)

All shells lie in the fixed ball \(B_{2b}\), so \(k^2<\lambda_1(B_{2b})\) prevents a shell mode by Dirichlet monotonicity, and therefore prevents a match. On the remaining compact positive band through \(K_0\) use the \(C^2\) pressure theorem above, shrinking the family's deformation interval once. This gives all-frequency separation for the family using only smooth fixed-gap estimates.

### From separation to the growing distance

For a fixed member, the inner exterior has a polynomial cutoff outgoing Dirichlet resolvent at every sufficiently large real \(k\). It is star-shaped about zero with a positive margin and a positive inradius. The standard star-shaped estimate applies to arbitrary compactly supported volume forcing in its exterior. The fixed outer wall is strictly convex and smooth with both principal curvatures positive everywhere. Hence the [general three-dimensional transverse trace estimate](transverse-farfield-trace-growth.md#general-three-dimensional-walls) gives \(\operatorname{dist}(g_o,T(k))\ge c'_\epsilon k^{2/3}\) for \(k\ge K_\epsilon\), uniformly in \(d\). The relevant primary results are the star-shaped case of Chandler-Wilde et al., Theorem 1.10 and (1.13), and Galkowski–Spence, Theorem 2.10(c), for the outgoing free single layer on this convex outer wall. [Outgoing resolvent](https://arxiv.org/abs/1708.08415) · [Convex single-layer bound](https://arxiv.org/abs/1807.09719)

One can check that this estimate tests the **actual** \(L^2\) trace at every resonance. For an arbitrary shell mode \(v\), glue \(u_i-v\) in the shell to \(u_i-u_o\) outside. The common Dirichlet trace on the interface is \(u_i|_{\partial D_o}\); the distributional source of \(-\Delta-k^2\) is the surface density \(r=g_o-\partial_{\nu_o}v\). The glued field is outgoing and has zero inner trace. Let \(G_i^+\) be the outgoing Dirichlet Green kernel of the inner exterior. Then \(J=\int_{\partial D_o} r\, G^+_i b_k\,dS\), where \(b_k\,dS=\chi(q)e^{-ikd\cdot X(q)}\,dq\). This is bilinear reciprocity, with no conjugation. The free potential \(L_k=S_k b_k\) is \(O(k^{-N})\) in \(C^1\) on a neighborhood of the inner solid for every fixed \(N\), by further integrations in the same chart coordinate. For a volume cutoff \(\psi=1\) near the inner wall supported in that neighborhood, \(G_i^+ b_k-(1-\psi)L_k\) has zero inner trace and a compact volume commutator source of size \(O(k^{-N})\) in \(L^2\). The star-shaped resolvent estimate and a fixed outer-boundary trace inequality keep this correction rapidly small. The free-layer bound gives \(\|L_k\|_{L^2(\partial D_o)}\lesssim_\epsilon k^{-2/3}\|b_k\|_2\), and the chart density norm is bounded independently of \(k,d\) on the finite cover. Cauchy–Schwarz and \(|J|\ge1/2\) therefore give the stated \(k^{2/3}\) bound by taking the infimum over all \(v\). [Interface source and sign](local-neumann-trace-distance.md#the-signed-source-and-the-local-testing-kernel) · [Reciprocal correction](transverse-green-correction.md)

For the remaining \(0\le k\le K_\epsilon\), the shell has finitely many eigenfrequencies. At a positive eigenfrequency \(k_j\), the finite-dimensional space \(T(k_j)\) is fixed as \(d\) varies. A zero distance would give a shell mode whose outer derivative equals \(g_o\). Gluing that mode to \(u_o\) across the common zero Dirichlet trace and the equal normal derivative gives a sound-soft solution exterior to \(D_i\) with the same incident wave and outgoing scattered part. Exterior uniqueness would then force equal far fields, already excluded. Thus the distance has positive minimum over \(d\) at each of these finitely many frequencies.

Off the shell spectrum \(T(k)=\{0\}\). The outer physical trace is continuous in \((k,d)\) down to zero. The zero-frequency scattered part is the decaying harmonic solution with boundary value \(-1\), so the total field is one minus the capacitary potential. Its Neumann trace is nonzero by the boundary point lemma. At every positive \(k\) a zero Neumann trace, together with the zero Dirichlet value, contradicts boundary Cauchy uniqueness and the unit plane-wave incidence at infinity. Compactness therefore gives a positive lower bound for the trace norm on this whole compact band. Taking its minimum with the finitely many resonant distance minima gives a positive lower bound on the entire band. [Normal trace continuity including the static limit, Dalla Riva–Luzzini–Musolino, problem (2) and Theorem 4.3](https://arxiv.org/html/2110.05393v2)

Together with the high-frequency bound this implies (2), absorbing the bounded factor \((1+k)^{2/3}\) on the compact part into \(c_\epsilon\). This argument uses continuity of the physical trace and only compares it to a **fixed** trace space at each shell eigenfrequency. The constant in (2) is for an individual pair. The result extends the all-frequency trace growth conclusion for prescribed axisymmetric parities to an exact full-multiplicity family with no rigid symmetry on either wall. [Earlier symmetric families with all-frequency growth](convex-shell-uniform-neumann-gap.md)
