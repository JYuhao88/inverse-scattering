---
fact_id: 9a0d1ed9cd3bc07e
problem_id: single-wave-uniqueness
author: audit-angle-seven
predecessors: [c63da9488f6a20d4]
glossary_introduces: {}
external_refs: []
---

## statement
A uniform quartic estimate for the calibrated quadratic defect.
Let k>0, I,O nonempty bounded connected smooth sound-soft obstacles in R³ with connected exteriors, closure(I) in O, shell Q=O minus closure(I) connected. Fix a real basis w_1,w_2 of the entire real Dirichlet eigenspace of Q at k² of dimension two. Put q_j=∂ν w_j on the outer wall with ν pointing out of O. Use F=(S⁺q_1,S⁺q_2)|_O with outgoing single layer kernel exp(ik|x−y|)/(4π|x−y|). Let E0 be its complex span and E_{n+1}={f in E_n: ∂_j f in E_n for every j}. Assume dim_C intersection E_n=1. Let J(x) be the Gram determinant of the three coordinate derivatives of F(x)*F(x) with the real trace metric.

For real even polynomials p restricted to the unit sphere put P_p=p(∂/(ik)), L(p)=∫∂O(w_1 ∂ν P_p w_2−(P_p w_2) ∂ν w_1), and M the real symmetric 3×3 matrix defined by tr(M B)=L(ωᵀ Bω)/k on symmetric B. For L(p)=0 put x_j=P_p w_j|∂I and y_j=P_p w_j|∂O. Let T map compatible inner data to the outer normal derivative of the Dirichlet shell solution with these inner data, zero outer value, orthogonal to both modes. Set C_Q(p)=∫∂O(y_1 T x_2−y_2 T x_1).

To calibrate from mode data only write b_j(ω)=−(4π)^{-1}∫∂O exp(−ikω·y)q_j(y)dS, R=real span{Re(b_i conjugate(b_j))}. On real homogeneous polynomials of degree N let B_N(h)(p,q)=∫_{S²}p q h. Choose an even N≥2 such that rank B_N(h)≥5 for all nonzero h in R. Use the unique h₀ in R such that the form B_N(h₀)(p,q)−L(pq)/k has rank at most two. Such N and h₀ exist. Put τ=∫h₀ ≠0, V(p)=∫p² h₀−(∫p h₀)²/τ. Define
    G=max_{B=Bᵀ, tr B=tr(M B)=0, ||B||_F=1} sign(τ)[C_Q(ωᵀ Bω)/k−V(ωᵀ Bω)].

The normalized stable exponential exp(ik z·x), z=X+iY with z·z=1 bilinearly, spanning the stable line, satisfies
  G / |τ| ≥ 2 |Y|⁴ .
The inequality is strict if Y≠0. Thus if G/|τ| tends to zero in any such sequence, the imaginary parts tend to zero even with no lower bound on the ratio of the smallest singular value of M to its Frobenius norm. No exclusion of Y=0 by this estimate alone is asserted.

## proof
Use the identities in the proof of c63da9488f6a20d4. With t=∫|A|²>0, A the scattered far field of the normalized exponential, C=4πA(conj z)/k, Im C=t, put
  H=(∫ ωωᵀ |A|²)/t,   a=Re C/t,   S=XXᵀ−YYᵀ,   R=−XYᵀ−YXᵀ .
H is real symmetric positive definite with trace one, by continuity and nonvanishing of A on some open patch. The trace identity and projected quadratic test of that proof give
  M/τ = H−S−aR,   G/|τ|=(1+a²) ||proj_{M^⊥} R||_F²,
since τ=t/det[Re c, Im c] and the trace constraint is automatic for R and M. The projection is in real symmetric matrices with Frobenius metric. For Y=0 both sides vanish.

Let s=|Y|²>0 and use orthonormal axes along X,Y and perpendicular to them (X⊥Y, |X|²=1+s). Write r₀=||R||_F so r₀²=2s(1+s), B=H−S, b=⟨B,R/r₀⟩, P=||B−b R/r₀||_F², m₂=H₂₂>0. As R/r₀ has only the two off-diagonal 12,21 entries, b²=2H₁₂²≤2 H₁₁ m₂≤2 m₂. The diagonal entries B₁₁=−s−m₂−H₃₃ and B₂₂=s+m₂ imply
  P ≥ 2(s+m₂)² .
Computing the projection onto the orthogonal complement of B−aR gives
  G/|τ|=(1+a²)r₀² P/(P+(b−a r₀)²).
Put L=2s². Then P>L, r₀²−L=2s and
  (r₀²−L)(P−L) ≥ 2s(4s m₂+2m₂²) > L b²
by the preceding upper bound on b². Finally,
  (P−L)[(1+a²)r₀² P − L(P+(b−a r₀)²)]
     = (a r₀(P−L)+L b)² + P[(r₀²−L)(P−L)−L b²].
This is strictly positive, proving the assertion.
