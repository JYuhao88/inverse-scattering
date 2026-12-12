---
fact_id: 5f18798daa0dbefc
problem_id: single-wave-uniqueness
author: audit-escape-thirty-three
predecessors: [902e6ecd2a0d4c4d, 3a149f01970ae68f, 2b323311752f47e9]
glossary_introduces: {}
external_refs: []
---

## statement
Three independently oriented singular multipliers for fixed actual walls. Let D1,D2 be distinct nonempty smooth bounded connected domains in R³ with connected exteriors. G is their unbounded common exterior, K its closed complement, Ω_i=int K minus cl D_i (two separate copies in bounded common-exterior pockets), E_i=∂D_i∩∂K, H_i=∂D_i∩int K, ν_i solid outward normals. Empty faces and chambers are ignored. Take real affine fields V_j(x)=L_j x+b_j, j=0,1,2, with A_j=(L_j+L_j^T)/2 positive semidefinite and NONZERO, possibly rank one, independent of one another. Assume
 V_i·ν_i≥0 on H_i,    (V_0−V_{3−i})·ν_i≥0 on E_i off the other wall.
In particular V_0=V_1=V_2 is permitted, in which case there is no exposed-face sign requirement. Conversely, if x·ν_i has a uniform positive lower bound on the exposed faces, one can take V_0=x and independently scale any admissible hidden-face fields by small positive constants.

Only finitely many positive wavenumbers admit even one real unit direction d for which the same exp(ikd·x) gives identical complete complex far fields, with Dirichlet zero total traces and Sommerfeld outgoing corrections. More precisely the two physical normal derivatives have L² norms O(k²) uniformly at matches for sufficiently large k. There is no assumption that the individual exterior problems are nontrapping or admit these affine multipliers on their entire walls, and no restriction on shell multiplicities. The theorem concerns the given pair itself, not a deformation.

## proof
Assume a match occurs. The face geometry from step 1 of 902e6ecd2a0d4c4d gives transverse accessible contacts, piecewise smooth Lipschitz boundaries, and the following exact bookkeeping. On G the physical totals coincide; on each Ω_i the actual U_i has zero Dirichlet trace. In the chamber flux the outward normal on E_{3−i} is ν_{3−i}, with gradient q_{3−i}ν_{3−i}, q_j=∂_{ν_j}U_j. On H_i the chamber normal is −ν_i, with gradient q_iν_i. Interior common-exterior pockets are never identified. These assertions apply with bounded derivatives up to seams for each experiment; no uniform regularity of arbitrary corner modes is needed.

For clarity define the flux vector for a solution (Δ+k²)u=f by
 J=2 Re[(V·∇conj(u)+(α+ikL)conj(u))∇u]−V(|∇u|²−k²|u|²)−(∇α)|u|²,
where V,α,L are real, L here is a scalar. If L is constant and θ=div V−2α then the divergence is
 Re[((2 sym DV−θ Id)∇u)·∇conj(u)] + (k² θ−Δα)|u|² + 2 Re[(V·∇conj(u)+(α+ikL)conj(u))f].
For Dirichlet data the outward boundary flux is (V·n)|∂_n u|². On Ω_i take V=V_i, α=tr(A_i)/2, L=0. Its integrated divergence 2∫ Re[(A_i∇U_i)·∇conj(U_i)] bounds the L² MASS below by a positive constant times that mass. Indeed a unit eigenvector e_i with positive eigenvalue controls ∂_{e_i}U_i. Extend U_i by zero, which is H¹ by the zero trace, and apply one-dimensional Poincare along parallel lines in a fixed enclosing box. Write M for the sum of chamber masses. Adding the two inequalities and using both normal signs gives
 P:=Σ_i ∫_{E_i} (V_0·ν_i)|q_i|² ≥ c M,
where all constants c>0 are allowed to depend on this fixed pair and fields.

We next control G, even when V_0 itself has rank-one symmetric part. Write X=x, r=|X|. Use a smooth nondecreasing θ(r), equal to 0 on a large closed ball containing K in its interior, positive immediately beyond that ball, and identically 1 past a larger radius. Let ζ(r)=1 through a still larger radius and decrease smoothly to zero beyond that, with |r ζ'| arbitrarily small, by a long finite transition in log r. Set V=ζ V_0+θ X and α=(div V−θ)/2. Where ζ=1 we have
 2 sym DV−θ Id = 2 A_0+θ Id+2r θ' (X/r)⊗(X/r).
In the ζ-transition θ=1 and the error in 2 sym DV−Id compared with 2ζ A_0+Id is bounded by 2|ζ'||V_0|≤1/2, choosing the transition sufficiently slow. Thus everywhere the derivative form dominates c(|∂_e u|²+θ|∇u|²), where e is a fixed positive-eigenvalue direction of A_0. At large r, V=X, α=1. On any fixed ball, (Δα−k²θ/2)_+ tends uniformly to zero as k grows: at every point where θ=0 the function α is constant to all positive orders, and away from a neighborhood of that closed set θ has a positive minimum.

Use a fixed radial incident cutoff χ equal to 1 through the two transitions and decreasing smoothly to zero farther out, and let R be larger than its support. In B_R∩G take L=R and u=s+χp where p=exp(ikd·x) and s the common scattered field. Then f=p(Δχ+2ikd·∇χ) is supported where θ=1 and V=X, with ||f||_2=O(k) for k≥1. Put
 D=∫_{B_R∩G} (|∂_e u|²+θ(|∇u|²+k²|u|²)).
We have ||u||²_{L²(B_R∩G)}≤C D. Indeed multiply by a spatial cutoff equal to one through the inner region and vanishing near the sphere of radius R, with its transition where θ=1. Apply the preceding directional Poincare inequality after extension by zero into K; outside the cutoff core θ=1 controls the mass directly. Thus the entire negative zero-order error above can be absorbed for large k. The volume forcing term has absolute integral at most C k sqrt(D) since θ=1 on its support. The outward flux on the sphere of radius R is nonpositive: extend L as r beyond R and use V=X, α=1 there. The exterior divergence is |∂_r u−iku|²+|∇_tan u|² and the integral at infinity tends to zero by the ordinary outgoing expansion, as in step 2 of 3a149f01970ae68f. The G inner boundary contributes −P. We conclude
 c D + c M ≤ c D + P ≤ C k sqrt(D)
with c decreased if necessary. Hence D+M=O(k²). No estimate on the incident-frequency dependence of the outgoing amplitude was used.

Each original exterior has mass O(k²) near the walls, by splitting it almost everywhere into G and its own chamber where the incident cutoff equals one. Test the homogeneous physical equation against a compactly supported cutoff squared times the conjugate total on each smooth exterior (zero trace). The standard Cauchy inequality gives ∫|∇U_i|²≤C(1+k²)∫|U_i|²=O(k⁴) on a slightly smaller neighborhood. Applying the flux formula with α=L=0 and a local smooth compactly supported field equal to ν_i on the full physical wall gives ||q_i||²_2=O(k⁴). If matching frequencies were unbounded, a convergent subsequence of directions and 2b323311752f47e9 would give an exponentially growing L¹ norm on one wall, contrary to finite area and these uniform bounds. Finally a fixed nonempty chamber exists and at every match has k² as Dirichlet eigenvalue, since the actual total cannot vanish on a chamber component by continuation in the connected individual exterior. Bounded Dirichlet spectrum below the cutoff is finite, completing the proof.
