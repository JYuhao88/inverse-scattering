---
fact_id: 512fe2fddaae51a1
problem_id: single-wave-uniqueness
author: audit-flow-twentyeight
predecessors: [c2de0e1fb14761a7]
glossary_introduces: {}
external_refs: []
---

## statement
Analytic trajectories for a phase-dependent tangency law. Let u,v be two real smooth one-sided solutions of (Δ+k²)w=0 up to a smooth open surface patch S in R³ with both traces zero, ν the inward normal of the solution side, ∂νu nowhere zero. Put R=∂νv/∂νu. Suppose an ambient real analytic vector function b(X,s) near (X,R(X)) on the patch satisfies b(X,R(X))·ν(X)=0. Then the wall flow X'=b(X,R(X)) is locally real analytic in time and so are both normal derivatives along it. At points with b≠0 this gives a regular real analytic arc of the wall decorated by both Cauchy data. No prior analyticity of S, no fixed plane of motion and no rank condition on the Gauss map are required.

## proof
We give the argument, in particular how to control the varying tangential direction without loss of derivatives. Work near any given point on a smaller patch; all statements about small times and bounds are local, uniform after shrinking. Use the scalar boundary estimates proved in the proof of c2de0e1fb14761a7 (the zero Dirichlet and the Neumann estimates with an extra sup norm, obtained there by scaling and reflection). Extend R smoothly and harmonically to the solution side as r, e.g. prescribe R times a cutoff as smooth Dirichlet data on a smooth bounded subdomain sharing the local patch, then shrink. Define B=∇v−r∇u. In the interior and on the wall respectively we have
 (Δ+k²)u=0, (Δ+k²)B=−2D²u ∇r, Δr=0,
 u=B=0, ∂νr=−ν·∂νB / ∂νu.
The second normal derivatives cancel because each is minus the same signed mean curvature (trace convention) times the first normal derivative, by the equation and zero trace. These are identities for the given functions.

Write a fixed closed half-box chart Φ₀(y,t)=X₀(y)+t e, with e constant transverse into the solution side and y two graph variables. Take smooth cutoffs χ₀(y), χ₁(t) equal to one near the center and vanishing near sides or top respectively. For small λ take the genuine smooth surface flow Xλ(y) with X'λ=χ₀(y)b(Xλ,R(Xλ)), initial X₀(y). The factor χ₀ is a fixed label, so this is the usual smooth flow evaluated at time λχ₀(y). Extend its displacement, not its velocity field, by
 Φλ=Φ₀+χ₁(t)(Xλ−X₀).
These are smooth diffeomorphisms onto the same patch of the domain for small λ: near bottom they replace the base point of each e segment by another on the same graph, near other faces are unchanged, and in between are C¹ small perturbations of the fixed chart. Equivalently compose with Φ₀ inverse, obtaining near-identity injective local diffeomorphisms of the closed box preserving its faces, hence onto. Pull u,B,r back by Φλ, denoting the resulting tuple by Wλ. Two identities suffice:
 ∂λΦλ=χ₁χ₀ b(Φλ|₀,rλ|₀),
 ∂λ Wλ=(D Wλ)(DΦλ)⁻¹∂λΦλ.
Here |₀ is bottom restriction extended constantly in t on the box; rλ is the r component of Wλ. D means box derivatives. Thus first identity uses NO coordinate derivative, second uses only first derivatives. This avoids taking even one tangential derivative of the highest coefficient of R.

Take Taylor coefficients divided by factorial at an arbitrary small time λ*, indexed by n>0 as Φ_n,W_n=(u_n,B_n,r_n); we have made no convergence assumption. Denote C^{j,α} norms by ‖ ‖_j (0<α<1) and sup by | |. All positive coefficients are supported away from sides and top and may be put on a fixed smooth subdomain by the chart at λ* and zero extension there away from the patch, with uniform norm equivalences. Pull back the displayed elliptic system by Φλ. Regard Φ,W as independent variables. Interior residuals are analytic from C^{2,α} to C^{0,α}, and the last boundary residual is analytic into C^{1,α}. Indeed physical derivatives use inverse Jacobians, second derivatives involve at most two chart derivatives, and the unit normal is a normalized cross product. Nonzero denominators persist. Write E_n for the sum in those output norms of the order n residual coefficients after removal of the entire linearization at λ* applied to (Φ_n,W_n). These remainders only involve lower orders.

With D_n=E_n+‖Φ_n‖₂+|W_n| the scalar estimates give in order
 ‖u_n‖₂ ≤ C D_n,
 ‖B_n‖₂ ≤ C(D_n+‖u_n‖₂+‖r_n‖₁),
 ‖r_n‖₂ ≤ C(D_n+‖u_n‖₂+‖B_n‖₂).
Indeed the chart variations multiply smooth fixed fields, the Dirichlet traces stay zero, in the second equation the source variation involves only D²u_n and ∇r_n besides chart variations, and the Neumann boundary variation besides the normal derivative of r_n involves only first derivatives of u_n,B_n and chart terms. The zeroth order k² terms are absorbed by interpolation using sup norms. Interpolating ‖r_n‖₁ ≤ ε‖r_n‖₂+Cε|r_n| gives ‖W_n‖₂ ≤ C D_n. Constants are uniform in λ* by compactness and smooth dependence, using the same physical scalar estimates.

Put a_n=‖Φ_n‖₂+‖W_n‖₂, a(T)=Σ_{n≥1} a_n T^n formally. The right sides of the two flow identities (substitute the first into the second) are analytic maps of (Φ,W) in C^{2,α} into respectively C^{2,α} and C⁰. For b this follows by the uniform analytic bounds on a compact range including derivatives up to three extra orders for Hölder norms. All these maps and the residual maps admit geometric bounds C L^j on multilinear Taylor coefficients uniformly at the compact family of centers. Therefore n(‖Φ_n‖₂+|W_n|) is bounded by coefficient n−1 of C/(1−L a), and E_n by coefficient n of C(La)²/(1−La). Increasing C,L, a_n is bounded by coefficient n of C[T+(La)²]/(1−La). The analytic scalar implicit solution A=C[T+(LA)²]/(1−LA), A(0)=0, has nonnegative coefficients and dominates by induction (no linear term in A at the origin). This gives uniform factorial derivative bounds at ALL small times, proving analyticity in time by Taylor's theorem. At the bottom the normal derivative of u is obtained from first derivatives of Φ,W by analytic operations, and ∂νv=r∂νu. On the smaller patch χ₀=1, these are the asserted time-dependent normal traces.
