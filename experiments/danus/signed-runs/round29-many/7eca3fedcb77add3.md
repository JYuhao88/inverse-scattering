---
fact_id: 7eca3fedcb77add3
problem_id: single-wave-uniqueness
author: audit-many-twentynine
predecessors: [9d64e543f9821633, caf09b22e19965a0]
glossary_introduces: {}
external_refs: []
---

## statement
A simultaneous geometric exclusion for arbitrarily many crossing realizations with disconnected pairwise exterior intersections. Fix k>0 and use dimensionless coordinates scaled by k. Consider any finite list of nonempty bounded connected smooth solid domains D_i in R³ with connected exteriors X_i. Assume the same real unit plane wave, zero total Dirichlet data, Sommerfeld outgoing corrections and the same full complex far field, and at least two distinct solids. Write H for the closed complement of the unbounded exterior of their union. For each pair take all bounded components of X_i∩X_j, and let P be the union of all these open sets over the pairs. Write K=(intersection of ALL cl D_i) ∪ cl P. One may instead omit any of those components on which that pair's fields agree. Capacity uses the kernel N=1/r.

(i) Necessarily cap K>12/25. With R=(3|P|/(4π))^{1/3}<√2 there is the same refined bound
  1/cap K < 1.4551+1.7438/3.958+1.29[R³/(3·3.958)+R²/2]/(1−R²/2).
If P is empty then cap K>27/50. There is no multiplicity factor for the number of local continuations.

(ii) For 0<L<π put θ=L/√2, m=θ/sinθ, a=2m−1, g(r)=1_{r<L}sin(θ−r/√2)/(r sinθ), η=g dx/(8π)+m times spherical probability of radius L at the origin. Let W=N*σ for any nonzero finite positive compactly supported measure σ. Define
   B_L W(x)= average_{|z−x|=L} W(z),
   TW=N*(1_P W)/(4π).
If W≥a+2m B_L W+η*TW on K, then necessarily W≥1 throughout H. Moreover P and K cannot be jointly too sparse: if V=N*σ≥1 on K, write J=sup B_L V, γ=sup_x ∫_P (N*η)(x−z) dz/(4π), then
    [2m + a (L+sin L)/(2 sin L)] J + γ ≥ 1.
These implications only test the stated list, not whether an arbitrary unspecified competitor exists. Using the full geometric P gives conditions without any field test on the bounded components.

## proof
1. Construct a finite collection of germs over each point x. Among all i with x∈X_i, group the actual fields by equality of germs at x. Count one representative of each distinct germ, and let U be the sum of their values, f the sum of their moduli (empty sums zero). The values alone need not distinguish germs. In the unbounded common exterior all fields agree. Outside P at most one germ is present by pairwise continuation. On ∂H, every field present vanishes because one wall is reached from that common exterior and all fields agree there. Hence U=f=0 on ∂H.

Here are details ensuring no extra edge sources. For any fixed x, all present indices i remain present on a small ball, with the same partition among them by analytic continuation, since equality on a smaller open set forces equality throughout that ball. All previously absent indices that become present contribute only values bounded in modulus by a uniform local constant times the distance to x (their initial point is on or inside their own wall). Thus U and f have bounded upper pointwise Lipschitz slopes locally, uniformly on compacts: for the old germs use bounded physical gradients, and new germs merging with old ones make no contribution. This implies local Lipschitz continuity by restricting to segments and using the one-dimensional upper right derivative comparison for continuous functions, on real projections in the complex case. For example subtract slope bound plus ε times the parameter. The resulting function has strict negative upper right derivative before the endpoint, so its minimum on each subinterval must be at the right endpoint.

For each unit complex β, f+Re(β U) is globally a nonnegative subsolution of (Δ+1)v≥0. To see this without regularity assumptions on ties, use induction on the number of still absent indices in an open ball with some fixed persistent indices, all of the latter present throughout the ball. Remove the contributions |u|+Re(βu) of their distinct germs; these separately are subsolutions. The remaining continuous nonnegative function, a sum of contributions of the other distinct germs, vanishes wherever no other index is present. In the open set where an additional index is present, pass to a smaller ball keeping that index persistent as well. The remainder there is the new persistent contribution (zero if already represented) plus a subsolution by induction, with the case of no remaining indices immediate. The nonnegative extension property in step 1 of 9d64e543f9821633 now makes the remainder a subsolution throughout the ball. Start with the persistent set empty. In particular ρ=(Δ+1)U is a measure dominated in total variation by (Δ+1)f. Where x is off K there is some open exterior chart throughout which all present germs coincide, so ρ is supported on K.

2. Write μ=|ρ|/(4π), Q=N*μ. We recall explicitly how the pair argument of 9d64e543f9821633 applies. The Lipschitz bound and positive cutoff tests give μ(B_r)≤Cr², hence finite self-energy and a continuous potential. At infinity U agrees with the physical total field, so the outgoing representation gives |U|≤1+Q on R³. Consequently Q≥1 on ∂H and then throughout H by comparison. The total mass is at least 2^{1/3}π by two sign domains and isocapacity as in that proof. Indeed H contains a nonempty difference int H minus one closed solid, whose actual total field has zero boundary values and independent real components by continuation. The sole discrepancy between f and |U| is confined to P. In particular on ∂P there is at most one germ, even when P contains extra compatible components. As in the pair proof,
           f≤1+Q+Tf
by the subharmonic maximum principle on P. This estimate uses no bound on the number of germs. The integral estimate for Tf, the balanced positive convolution, and averaging against the source probability now give exactly the claimed R-dependent inequality and the strict 12/25 bound. In detail ∫_P f≤4π(R³/3+μ(R³)R²/2)/(1−R²/2) for R<√2, and the paired error ≤1.29∫_P f/(4πμ(R³)). If P is empty, equality f=|U| lets the phase-loss proof in the same fact give 27/50 as claimed. In particular K is nonempty.

3. For the new localized conclusions use the balanced test for the indicated general θ, as in caf09b22e19965a0. The exact inequality before averaging on K is
           f+Q ≤ a + 2m B_L Q + η*Tf.                         (1)
Indeed (Δ+1)g=4π(η−δ₀) so f+g*μ≤η*f. Insert the upper bound of step 2 and use N−g+η*N=2m/max(r,L). The averaged potentials and correction terms are finite by Newton's sphere formula and N*η bounded. W is lower semicontinuous and strictly positive, with positive minimum on K; infinite values are allowed. Set M=max_K (f+Q)/W, with zero quotient at infinity-valued denominators. This maximum exists by upper semicontinuity. For M>1 one has f≤M W on P and Q≤M W everywhere, the latter by comparison off K since Q is harmonic there, W superharmonic and both decay. Applying (1) at a maximizing point gives
              M W ≤ a+M(W−a) < M W,
impossible. Thus M≤1 and comparison gives Q≤W globally. This proves W≥1 on H.

For the scalar obstruction set D=max_K(f+Q), B=sup B_L Q. Then Q≤D V everywhere by the same comparison, so B≤D J, and η*Tf≤γ D by positivity and Fubini. Hence D≤a+2mB+γD. If γ≥1 the conclusion is immediate. Otherwise we have (1−γ)B≤(a+2mB)J. At an interior maximum of the positive part of a real difference-domain field normalized to one, the fraction of the radius L sphere in H is at least sin L/L. This is the spherical sine comparison in caf09b22e19965a0: convex positive truncation and zero extension give (Δ+1)f₀≥0, then integrate the radial inequality for r times the spherical mean after mollifying. Since Q≥1 on H and on that sphere Q is everywhere at least half its own spherical mean by Newton's formula and the triangle inequality, we obtain B≥2 sin L/(L+sin L). Substitution gives the last assertion.
