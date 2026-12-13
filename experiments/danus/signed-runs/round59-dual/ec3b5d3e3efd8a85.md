---
fact_id: ec3b5d3e3efd8a85
problem_id: single-wave-uniqueness
author: nested-audit-59-dual
predecessors: [2bc0f7aeb864fa20, d2bdc43b5f38550b, f6a5bace042ddc9b]
glossary_introduces: {}
external_refs: []
---

## statement
A two-wall real-column obstruction without any antipodal phase condition, allowing in particular two independent radiating phases. Let D₁,D₂ be different nonempty bounded connected smooth domains in R³ with connected exteriors X_i, k>0 fixed. A match uses a single real unit d with incident exp(ik d·x), zero Dirichlet total fields, Sommerfeld outgoing corrections and equal full complex scattered far fields (exp(ikr)/r convention). Let G be the unbounded component of X₁∩X₂, K=R³ minus closure G, Q_i=K∩X_i, Γ_i=boundary D_i. Under a match, K is connected and there is no common exposed patch of either wall. In this geometry use real tuples of smooth real wall densities q_i and real H¹₀(Q_i) zero modes of L=−Δ−k², extended by zero as W_i, with
   L W_i=−q_i δ_{Γ_i} in K,   L(W₁−W₂)=−q₁ δ_{Γ₁}+q₂ δ_{Γ₂} globally,
using surface area measures. For a real tuple η set F_η=W_i+S_i^+q_i in K for either i, with outgoing single layer kernel exp(ik r)/(4πr). Write Bη for the common negative layer amplitude, namely −(4π)^{-1}∫_{Γ_i}exp(−ikω·x)q_i(x)dS_x. Use complex linear extension on complexified tuples.

Suppose a match occurs. There is a tuple z with F_z=exp(ikd·x) in K. Choose ANY α real and write exp(−iα)z=η+iβ in real tuples. Put X=kx for scaled coordinates, H=k(D₁∩D₂), and take any bounded real C² function h on R³ with bounded first and second derivatives and with values Re F_η(X/k) on BOTH scaled walls kΓ_i (solid interior traces). Define
   c=‖h‖∞,    δ=sup_X |(∂_d h, ∂_d² h)(X)|_{R²},    g=−kBβ.
The spherical norms below use probability measure μ=dS/(4π). For ANY splitting g=u+v with u∈L² and v∈L¹ both satisfying conjugate(f(−ω))=f(ω), at least one of
   δ+‖v‖₁+‖u‖₂/√3 ≥ 1,          c+‖v‖₁+sqrt(7/15) ‖u‖₂ ≥ 1                  (A)
must hold. Moreover H is a nonempty open set. If the function w=Re F_η(X/k)−h(X) on H belongs to H¹₀(H) and satisfies
                ∫_H |∇w|² ≤ (3/2) ∫_H |w|²,                              (R)
one may replace sqrt(7/15) in (A) by 1/√3. The strengthened exclusion also applies when w is identically zero. No global Helmholtz extension of the error h or its smallness from a bare far-field norm is assumed. No interior or shell multiplicity restriction is required.

## proof
Geometry. By 2bc0f7aeb864fa20 and Rellich, the two walls cannot be tangent at any common point in closure G. In particular common exposed open patches are excluded. By d2bdc43b5f38550b K must be connected and a match supplies the stated physical tuple. Every common exposed point, if present, is transverse, so there is an open overlap. If there are no common exposed points, each wall's part in closure G is relatively open as well as closed: at a point on it the other closed body is absent and the exterior side of a small wall chart is connected and meets G. Each wall is connected by the separation argument of 2bc0f7aeb864fa20. At least one entire wall is exposed since the boundary of G is nonempty. Both cannot be exposed: then neither body meets the other's wall, and an interior intersection would make the overlap relatively closed as well as open in each connected body, forcing equality. With disjoint closures and both walls exposed, each body would be closed and open relative to K, contradicting its connectivity. Thus just one wall is exposed. Then G equals the whole exterior of that body by relative closedness and openness there; the other closed body lies strictly inside it. Hence H is always nonempty. In all cases the projection of the common exposed points onto d-perp has planar measure zero by transversality. For any projected y in the projection of H outside that exceptional set, the uppermost and lowermost points of the two scaled closed bodies on y+R d give FOUR distinct wall points: they straddle a common interior point and any common upper or common lower point would be exposed by the open ray to infinity.

Real part. Linearity gives
  Re F_η(X/k)=cos(t−α)+Im F_β(X/k),    X=y+t d in kK.
Since the β modes and densities are real, the imaginary part is the sine kernel contribution of the layer. Its entire extension is G_g(X)=∫g(ω) exp(iω·X)dμ by the spherical sinc identity. This uses the minus sign in B. It is real, as are G_u,G_v. Consequently
        W(X)=cos(t−α)+G_g(X)−h(X)
is a real C² function vanishing on both complete scaled walls, agreeing with w on H. In particular h is not silently discarded when using the wall values. We need no equation for W.

Graph argument. Suppose both candidate inequalities fail, using either coefficient in the second inequality as appropriate. The pair ((G_u)_t,(G_u)_{tt}) has length at most ‖u‖₂/√3 by the two orthogonal derivative rows of squared norms 1/3 and 1/5. The analogous pair for v has length at most ‖v‖₁ since for m=ω·d and a=v(ω)exp(iω·X) the real integrand is (−m Im a,−m² Re a), of length at most |v|. Thus the derivative pair of G_g−h has length strictly less than one. Put a_n=α+nπ. At every W_t=0 one has cos(t−α)≠0 and W_tt of opposite sign to that cosine. At the endpoints of each strip |t−a_n|<π/2 the derivative W_t has fixed opposite signs. There is exactly one critical graph t_n(y) in that strip by the simple crossing orientation; it is C¹ and (−1)^n W has its strip maximum there. W is strictly monotone between successive graphs.

As in f6a5bace042ddc9b define ℓ by ℓ(y,t_n(y))=n with affine interpolation in t. The image of the union of the walls under ℓ is an interval [a,b] by connectedness of intersecting walls, or by fiberwise bracketing in the strictly nested case. Every integer n in it gives some point (y,t_n(y)) where W=0. Comparing with the strip center shows, for any such point,
  −(−1)^n G_u(y+a_n d) ≥ 1−c−‖v‖₁=:λ >0.                             (1)
The signed rows of these readings have norm one. For index differences j=1,2,3,4 the real parts of their pairings are at most .23,.14,.107,.08 respectively, by the signed sinc bounds in Step 3 of f6a5bace042ddc9b, independent of their horizontal positions.

By the four distinct wall zeros above and Rolle there are at least three critical points between the extremes on some line, so [a,b] contains three consecutive integers. Summing (1) at these heights yields
        9λ² ≤ [3+2(2·.23+.14)]‖u‖₂² = (21/5)‖u‖₂².
This contradicts the failure of the second inequality of (A) with coefficient sqrt(7/15), proving the basic assertion.

For the strengthened assertion ‖u‖₂²<3λ². There cannot be five consecutive integers in [a,b], since the same sum over five gives
 25 λ² ≤ [5+2(4·.23+3·.14+2·.107+.08)] ‖u‖₂² <25 λ².
If w=0 throughout H, then W vanishes on an open set contrary to the graph argument. Otherwise by (R) some nonzero sign part w₊ or w₋ has Rayleigh quotient at most 3/2. Let Ω be the open subset of H where that part is positive, possibly disconnected, and P its projection onto d-perp. The sign part restricted to Ω belongs to H¹₀(Ω), by truncation at small positive levels since W is C² and zero on ∂H. Zero extension of approximants to the cylinder over P and horizontal slicing shows λ₁(P)≤3/2 for the planar first Dirichlet Rayleigh minimum.

Every vertical interval of Ω has zero endpoint values and contains a graph giving an extremum of the chosen sign. For such an index n one has a<n−1 and b>n+1: for generic y in this open set there are two distinct wall roots below and two above, and at most one below (respectively above) could be in [t_{n−1},t_n] (respectively [t_n,t_{n+1}]) by strict monotonicity. At exceptional y, graph membership in Ω persists for nearby y off the exceptional projection. Hence at most two consecutive indices are possible, and the chosen sign determines parity, leaving a single n. Thus (y,t_n(y)) belongs to Ω for every y in P and to its boundary for every y in ∂P, so (1) holds on ∂P at that fixed n. It also holds somewhere at each of n−1,n+1.

Step 5 of f6a5bace042ddc9b supplies a probability ν on ∂P with ∫∫sinc(|y−z|)dν(y)dν(z)≤.355 with the following minor changes. If λ₁(P)<.55 its area and four-point argument is unchanged. Otherwise the first nonnegative Dirichlet minimizer ψ on the bounded open P, of integral one and extended by zero, still yields the positive probability (Δ+λ₁(P))ψ/λ₁(P) on ∂P. This needs no connectedness: testing with χ min(ψ/ε,1) for nonnegative smooth compactly supported χ and passing to the limit uses that the weak gradient of ψ vanishes almost everywhere on its zero set. The bound from that step is 1−4/(3λ₁)+8/(15λ₁²), still at most .355 for .55≤λ₁≤1.5 by convexity in 1/λ₁ and the endpoints. The area argument there likewise needs no connectedness: the diameter endpoints and the hull of uncovered boundary cover the open set by the same escape-to-infinity argument.

The signed row averaged with ν at the central height has squared norm ≤.355. The half-sum of two chosen side rows has squared norm ≤.57, and the real cross pairing is ≤.23. Twice the central row plus the half-sum therefore has squared norm ≤2.91 and reads at least 3λ on u. Thus 9λ²≤2.91‖u‖₂²<8.73λ², a contradiction. No artificial extension was used to assert a Dirichlet eigenvalue at one: exactly (R) supplies the spectral input.
