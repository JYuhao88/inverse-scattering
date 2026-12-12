---
fact_id: b6dcb7c55eeaaab7
problem_id: single-wave-uniqueness
author: audit-both-twentythree
predecessors: [73bf192f5653cb07]
glossary_introduces: {}
external_refs: []
---

## statement
A two-ended penalty for the reach on opposite sides of the comparison wall.

Assume bounded nonempty connected C∞ obstacles I,O in R³ with connected exteriors, the same full complex scattered far field for the SAME single real incident plane wave exp(ik d·x) at k>0, |d|=1, zero Dirichlet total traces and Sommerfeld outgoing corrections. Assume I is not contained in O. Let G be the unbounded exterior component outside cl I∪cl O. Write
   a=sup{dist(x,cl O): x∈∂I∩cl G},    R=reach(cl O),    L=reach(R³∖O).
Take the empty supremum as zero. Thus L is the analogous nearest-point radius measured from inside O. Assume a<R. Define H(x,y)=[x²−yx+y² log(y/(y−x))]/6 for 0<x<y and H(x,∞)=x²/4. Then
   k² > 1/H(a,a+L).
For finite R put S=L+R. The following simultaneous cost holds:
   k² ≥ 1/H(R,S) + 1/H(a+L,S).
In particular as ka→0 over any such putative matches,
   max{L,R−a} ≤ (1+o(1)) a exp(−6/(ka)²),
   min{L,R−a} ≤ (1+o(1)) a exp(−12/(ka)²).
No assertion is made for a≥R. In particular the comparison may have sealed a passage before the width a.

## proof
Apply 73bf192f5653cb07. It gives a>0 and a nonzero Dirichlet restriction u of the physical total for O, in H¹₀(Q) for Q=R³∖(cl O∪cl G) inside the exterior normal collar 0<t<a of O, with energy k² times its mass. It also gives k²>1/H(a,R). Write κ₁,κ₂ for the eigenvalues of Dν with outward normal to O. In addition to κ_i≥−1/R, we have κ_i≤1/L. Indeed the same nearest normal statement on the interior side applied to R³∖O with reversed normal gives this by taking the second derivative of squared distance. The proof uses only compactness of the boundary, not of the full complement: nearest points from the interior are on the compact boundary, giving continuity under uniqueness, and the same invariance-of-domain proof applies. Moreover 0<L<∞ by the smooth collar and boundedness of O, which precludes arbitrarily long inward normal segments realizing distance.

Use the normal energy identity of 73bf192f5653cb07 for J=(1+tκ₁)(1+tκ₂) with potential
  V_J=−(α₁−α₂)²/4,   α_i=κ_i/(1+tκ_i).
Now −1/(a−t)<−1/(R−t)≤α_i≤1/(t+L). Thus V_J is strictly greater than the potential for b₁(t)=(t+L)(a−t), whose logarithmic factor derivatives are 1/(t+L) and −1/(a−t). Reflection t↦a−t changes b₁ to (a+L)t(1−t/(a+L)). The identical normal comparison and positive-defect passage to H¹₀ of 73bf192f5653cb07 yield k²>1/H(a,a+L).

For finite R use instead b₂(t)=(t+L)(R−t). We still have V_J≥V_{b₂}, with no strict inequality required. For any smooth compactly supported complex v on (0,a) and any real c, use
  v(t)=c ∫_0^t v'(s)ds − (1−c) ∫_t^a v'(s)ds.
By weighted Cauchy–Schwarz on the two disjoint intervals together, integrating against b₂(t) gives
  ∫ b₂|v|² ≤ [c² A+(1−c)² B] ∫ b₂|v'|²
with
  A=∫_0^a b₂(t) ∫_0^t ds/b₂(s) dt,
  B=∫_0^a b₂(t) ∫_t^a ds/b₂(s) dt.
Extend the outer integral of A up to R, then reflect both variables via t↦R−t, s↦R−s. The weight becomes S t(1−t/S), giving A≤H(R,S) by the integral formula in 73bf192f5653cb07. For B extend the outer integral down to −L and translate both variables by +L to get B≤H(a+L,S). These integrals are finite for L>0 and R>a. Minimizing in c gives the bound AB/(A+B), whose reciprocal is the sum of the two reciprocals. As in 73bf192f5653cb07, first compare compact normal test functions by substituting v=√(J/b₂) f, then integrate in the base point and pass by approximation to u. This proves the simultaneous inequality.

Finally set q=6/(ka)² and let q→∞. The strict bounds k²>1/H(a,Y) for Y=R,a+L force Y finite for large q and give 1−a/Y<exp(3/2−q), by the logarithm expansion in 73bf192f5653cb07. In particular S/a=1+O(exp(−q)). With y=Y/a, the exact inequality reads
  q<1−y+y² log(y/(y−1)).
Since y=1+O(exp(−q)), this implies y−1≤(1+o(1)) exp(−q), proving the first asymptotic estimate. For the second note 6H(x,S)/S²≤log(S/(S−x)). Thus
   6/(k²S²) [ 1/log(S/L)+1/log(S/(R−a)) ] ≤ 1.
At least one logarithm is at least 12/(k²S²)=2q+o(1). As S/a→1 this proves the second estimate.
