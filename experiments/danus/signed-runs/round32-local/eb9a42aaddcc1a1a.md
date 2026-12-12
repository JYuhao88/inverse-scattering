---
fact_id: eb9a42aaddcc1a1a
problem_id: single-wave-uniqueness
author: audit-local-thirty-two
predecessors: [aa7b4c8da7301a39, 902e6ecd2a0d4c4d]
glossary_introduces: {}
external_refs: []
---

## statement
Angular atoms at a SINGLE fixed frequency detectable on ANY interior ball of a discrepancy chamber, no nesting, all multiplicities. Let D be a smooth bounded connected nonempty sound-soft obstacle in R³ with connected exterior X. Fix k>0, B any ball compactly contained in X. H maps L² densities on the sphere (area measure) to the restriction to B of the total field for incidence ∫ exp(ik d·x)g(d)dS_d with zero Dirichlet trace and outgoing correction. The same map is well defined on sphere distributions. For v in L²(B) put
 R_t(v)=min_g (||g||₂²+t^(−1)||Hg−v||²),  g_t=the minimizer,    2N log N=log(1/t), N>1, t↓0.
(a) For each fixed real s≥0, R_t(v)=O((1+N)^(2s)) for ALL small t iff v=Ha for a sphere distribution with angular partial norms ||P_l a||₂=O((1+l)^s) for all l (P_l truncates through spherical harmonic degree l). The distribution is unique.
(b) If a is a finite complex measure, then ||g_t−P_floor(N) a||₂=o(N), R_t(Ha)/N²→Σ_d |a({d})|²/(4π), and as angular measures
       4π |g_t|² dS / N² → Σ_d |a({d})|² δ_d  weakly.
All atoms count, no regularity on the continuous part.
(c) Take ANY two unequal smooth bounded connected nonempty solids in R³ with connected individual exteriors, matching the full complex far fields for the same single real plane wave exp(ikd·x), zero total traces and outgoing scattered parts. Take D either solid, G the unbounded common exterior, Ω any nonempty connected component of int(R³ minus G) minus cl D and B as above inside Ω. On the real Dirichlet eigenspace at k² of Ω restricted to B there must be a two-plane with a basis v₁,v₂ on which, for v=αv₁+βv₂ real,
   4π |g_t(v)|² dS / N² → (α²+β²)(δ_d+δ_{−d})/4,     R_t(v)/N² → (α²+β²)/(8π).
For multiplicity two this tests the full real eigenspace. Thus if in ANY such chamber every two-dimensional real subspace contains a nonzero fixed vector with liminf R_t/N² zero or limsup infinite, or with a limiting angular measure not a positive equal pair at the specified poles, the proposed match is excluded. The auxiliary solves use D and k, no hypothetical second match.

## proof
The normal equations have the unique solution g_t=(H*H+t Id)^{-1}H*v by strict positivity. The field map is continuous on distributions by smoothness of the incidence kernel and exterior well-posedness. To see injectivity use continuation to X, then the incident wave is entire and outgoing, hence zero, and the spherical harmonic plane-wave expansion gives zero coefficients.

We first show that low coefficients can be recovered without loss in the LEADING factorial exponent even when B is very small. Use an origin inside D. This is just a coordinate choice for the following estimates on finite spherical expansions. Under translation, coefficients of the incident density are multiplied in angle by a smooth unimodular plane factor. Alternatively use the original origin throughout by taking all sufficiently large balls below centered there, with D in their interior, which avoids even this change. For a density f of degrees ≤L let p its incident wave and U its total. Choose a large concentric ball B_R containing D and B well inside. Write M=||p|| on B_R. For any larger fixed radius R' the regular Bessel expansion gives ||p||_{L²(B_R')}≤exp(C(L+1))M; also
    ||P_l f||₂ ≤ exp(l log(l+1)+C(l+1)) M   (l≤L).
Indeed the radial norm in degree j is 4π times the L²(r²dr) norm of j_j(kr). For large j use (kr)^j/(2j+1)!! times (1+O(1/j)) on bounded radii, as in aa7b4c8da7301a39, with a lower integral over the outer half-radius. The finitely many low radial norms are positive. The first estimate uses the cancellation of the double factorial in ratios. Exterior Dirichlet well-posedness on fixed compact sets and interior estimates for p therefore give ||U|| on any bounded fluid region ≤exp(C'(L+1)) M.

On a fixed larger spherical annulus outside B_R one has M ≤ C ||U||_{annulus}. Indeed the interior Green formula on a sphere strictly inside that annulus applied with the outgoing fundamental solution to the entire p recovers p on B_R, and the outgoing correction has zero contribution by the exterior Green identity, so one can use the Cauchy data of U there, bounded by interior estimates. Propagate from B by finitely many balls inside X to cover the closed annulus. This is possible by connectedness and compactness. The concentric three-ball inequality for Helmholtz solutions at fixed k follows, for instance, by applying harmonic three-ball to exp(ky)U(x) in four variables, comparing inner and outer 4D ball norms to 3D ones and using half the middle radius in 3D. With fixed radii ratios e.g. 1,4,8 this propagates a power from radius 1 to radius 2 in scaled units. Hence
   M≤C||Hf||^θ(exp(C'(L+1))M)^(1−θ)
for θ>0 fixed by the paths. Divide if M>0, and obtain
   ||P_l f||≤ exp(l log(l+1)+C''(L+1)) ||Hf||.                (1)
For an arbitrary input g in L² the H-image of its tail above L has norm ≤ exp(−L log L+C'''(L+1)) ||g|| by the same Bessel estimate and the bounded domain solution map. This tail bound also holds, with a constant depending on a, for a sphere distribution a of polynomial coefficient growth.

If R_t(v)=O((1+N)^(2s)), then ||g_t||≤C(1+N)^s and ||Hg_t−v||≤C sqrt(t)(1+N)^s. Index t by N and denote g_t by f_N. For any N≤M'≤2N, (1) applied to the difference truncated at ceil(2N), with its H tail bounded as above, gives
 ||P_l(f_N−f_{M'})|| ≤ exp(l log(l+1)−N log N+C₀ N)            (2)
for all l≤N and large N. Sum (2) over dyadic doublings of N and one last comparable step. All fixed coefficients have limits defining a sequence a, and
 ||P_{L−}(f_N−a)||=o(1),   L±=floor(N±N/sqrt(log N)).
Indeed for l≤L− the first term is ≤exp(−cN sqrt(log N)) and later terms decay still faster. Taking N=2l proves the desired coefficient bound for a, hence distributionality by Sobolev summation. The H tail bounds and this low-degree convergence imply Ha=v. Conversely use P_{L+}a as a trial: its H error is o(sqrt t), and the asserted partial growth bounds its cost. This proves (a).

For a finite measure the squared partial norm divided by l² tends to Σ|a({d})|²/(4π). Indeed the spherical projector kernel divided by l² is uniformly bounded, tends to 1/(4π) on the diagonal and zero off it by the Legendre telescoping identity (1−x)Σ_{j≤l}(2j+1)P_j^Leg(x)=(l+1)(P_l^Leg(x)−P_{l+1}^Leg(x)); integrate by dominated convergence. Apply (2) at s=1. The low degrees up to L− give the lower norm and cost, and the L+ trial gives the upper cost with identical leading term. Thus the remaining angular norm of g_t is o(N), proving (b)'s strong estimate. For a single atom the normalized kernel mass concentrates at its pole: multiplication by 1−ω·d has L² norm O(sqrt l) on P_l δ_d by telescoping and the Legendre L² norms. For finitely many atoms, cross terms against bounded continuous tests vanish by disjoint neighborhoods and Cauchy-Schwarz. The rest has arbitrarily small normalized L² norm after retaining sufficiently many atoms by the partial norm formula, including non-atomic measures. This proves the weak law.

At a match, 902e6ecd2a0d4c4d gives the chamber zero traces and eigenfunctions. The real and imaginary parts of U for D are independent on B by continuation to infinity and plane oscillation along d. The conjugate U is an actual total field with incidence exp(−ik d·x) plus a smooth Herglotz wave: cancel the incoming spherical coefficient of the conjugate correction by choosing the unique smooth density whose incoming coefficient is that one, using −2π h(−ω)/(ik) by stationary phase. Thus the two real phases as a basis give for α Re U+β Im U the respective atom weights (α−iβ)/2 and (α+iβ)/2 with a smooth remainder. Part (b) yields (c).
