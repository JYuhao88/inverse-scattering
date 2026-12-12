---
fact_id: 3f0bc3d1bde4dc10
problem_id: single-wave-uniqueness
author: audit-count-twentyfour
predecessors: [6c12a77879f05795, bf3ab66644517b6c, bc4270826eed634a]
glossary_introduces: {}
external_refs: []
---

## statement
A linear frequency bound and a one-ray uniqueness certificate for the full smooth comparison class. Fix one reference O={xᵀQx+a|x|⁴<1}, Q=diag(q₁,q₂,q₃), 0<q₁≤q₂<q₃, a≥0, in R³. At any k>0 and any real unit d take all nonempty bounded connected smooth sound-soft obstacles with connected exteriors whose complex scattered far field in all observation directions for the SAME incident exp(ik d·x), zero total Dirichlet condition and outgoing Sommerfeld correction agrees with that of O. Count O as well. Their TOTAL number satisfies
     N(k,d) ≤ C_O (1+k),
with no bounds on shapes, reach, relative positions, sizes or multiplicities of the comparisons. The cardinality is also bounded by a single explicit zero count:

Take any p of the rim of the focal disk K in 6c12a77879f05795 and n the unit in-plane outward normal. On x(t)=p+(t/(1−t))² n, 0<t<1, let U(t) be the continued reference TOTAL field off K and let P(t) be the incident. Then
 N(k,d) ≤ Σ_{0<t<1: U(t)=0} ord_t U
        ≤ Σ_{0<t<1: H(t)=0} ord_t H,      H(t)=1−|U(t)−P(t)|² .
Both sums count multiplicity. In particular if along even one such ray the sole zero of the total field is a simple one at the reference wall, uniqueness holds against ALL smooth comparisons for that experiment. The hypotheses do not guarantee this simple zero test.

## proof
Fix the rim point once. The open ray misses K. Every realizing body must intersect this ray in its closure: otherwise its field would agree with the reference continuation in germs along the ray all the way down to p by connected continuation from infinity and Rellich. Even if p itself were on the comparison wall, the field and all fixed derivatives would stay bounded as t↓0 by smooth boundary regularity, in contradiction to the diverging derivative in 6c12a77879f05795. Hence each has a last point on its closed body as t increases to one, a point of its boundary. The physical exterior solution agrees with the continued reference on the incoming open side of the local wall by the free tail of the ray and local connectedness in a small wall box missing K. Thus the entire local wall germ lies in U=0, where here U denotes the ambient analytic continuation.

At a common last point, every pair of the walls in question has this point in the closure of the unbounded common exterior by that same straight tail. Distinct ones have different tangent planes by bc4270826eed634a. For any finite subcollection there, write each as a smooth graph in a coordinate transverse to all. Smooth division by the first defining function holds by integrating the transverse derivative. The quotient still vanishes on every other graph by continuity, since away from the first graph it vanishes there and distinct tangent planes guarantee transverse intersection near the point. Iterate the division. Each factor restricted to the ray vanishes at that point, so the analytic ray trace has order at least the subcollection size, including when a wall is tangent to the ray. This proves the first count for every finite subset. U is nonzero far out. Since H=2 Re(U conj P)−|U|² for real t, every such zero is a zero of H of at least that order.

We prove H extends holomorphically to a FIXED complex neighborhood of [0,1], bounded by C exp(Ck) there uniformly for real d, with H(1)=1. On compact real intervals including 0 but missing 1, use bf3ab66644517b6c applied to v=t/(1−t), and multiply U−P by its Schwarz reflection to replace the modulus squared (subtract the product from one). At infinity put R=(t/(1−t))² and u=1/R. For large R, U−P is the physical scattered outgoing field, represented as minus the outgoing single layer of the total normal derivative on ∂O as in bf3ab66644517b6c. For a source y,
 |p+Rn−y|=R sqrt(1+2u n·(p−y)+u²|p−y|²)
on the positive real ray. The square root with value one at zero is holomorphic on a uniform u disk and the difference between this distance and R is holomorphic and bounded there. Removing the factor e^{ikR} from the layer thus gives u times a function holomorphic and bounded by C exp(Ck) on a common disk, by the L² derivative bound of bf3ab66644517b6c. On real t the removed factor has unit modulus. The reflected product of the demodulated scattered term gives exactly the required extension of 1−H near t=1, zero there. These local holomorphic functions glue by the identity theorem, shrinking to a fixed tube around the compact interval.

Choose a fixed bounded simply connected neighborhood inside this tube and map the unit disk conformally onto it, sending 0 to 1. The inverse image of [0,1] lies in |z|≤ρ<1. Jensen's formula at any fixed larger radius below one (or a limit avoiding zeros on that circle), using center value one, bounds the total multiplicity on |z|≤ρ by C'(1+k). The conformal map preserves orders. This also proves both counts finite, and hence the asserted cardinality bound by the preceding finite-subset argument. No partition into nested and crossing candidates was used.
