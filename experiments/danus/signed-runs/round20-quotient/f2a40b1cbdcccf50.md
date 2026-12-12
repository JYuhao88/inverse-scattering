---
fact_id: f2a40b1cbdcccf50
problem_id: single-wave-uniqueness
author: audit-quotient-twenty
predecessors: [b6dd978386af2c45, b1a74279eaff3f32, 41762b49a7456d40, 95171e06217dca2b]
glossary_introduces: {}
external_refs: []
---

## statement
The projective phase at ordinary common edges: rank, strict mismatch, transverse transport and removal even for simultaneous touches. Let I be a nonempty bounded connected C∞ open obstacle in R³ with connected exterior, k>0 real, d a real unit vector, U the Dirichlet total field for exp(ikd·x) with Sommerfeld outgoing correction. For Z=X+iV the circle Γ has center X, radius τ=|V|, normal V, singleton if real. In safety it misses cl I with a continuous square root of (Z−a)·(Z−a) on cl I recorded at an interior anchor. Use the component of positive real exterior lifts, F,G the holomorphic lifts of U and conjugate U, and keep the anchor in closures. Dots are complex bilinear.

Consider any smooth real three-dimensional contact patch S with τ>0 as follows. There are either one or two touches throughout, Γ missing I, and each gives a strictly positive second derivative of exterior-positive signed distance along the unit speed circle. Each local minimum value δ_j is a defining function (δ_j>0 in safety). The patch bounds a common simple holomorphic zero hypersurface of F,G on the safe side, smooth up to the edge. Assume the limiting gradients of F,G are proportional, both bilinearly non-null. At two touches require that the two δ_j restricted to that hypersurface have the same boundary and point to the same side with nonzero differentials. For the touching points y_j let e_j=(X−y_j)/τ, v=V/τ, ν_j the outward normal and L_j=(ν_j·e_j−iν_j·v)(e_j+i v); assume g·L_j≠0 throughout with g=∇F. These patches are guaranteed, in particular, by b1a74279eaff3f32 if there is any strictly enclosing smooth sound-soft obstacle O of the same class, cl I⊂O, with the very same full complex far field for this single incident wave at k,d. No spectral condition is imposed.

On S define
   R=(g·∇G)/(g·g),         a=(Hess G−R Hess F)g/(g·g)
using ambient limiting jets. On a dense open subset of S simultaneously:
 (1) R has real rank TWO, |R|≠1, and a·L_j≠0 for EACH active touch. Thus for any real-wall normal derivative q=∂ν U(y_j)≠0, the matrix with rows (q,conj q), (∂_{L_j}F,∂_{L_j}G) is nonsingular.
 (2) Holomorphic removability of both lifted fields at the point is equivalent to holomorphic removability of their quotient G/F alone. Here removal means agreement on the local safe side wherever defined, by a holomorphic function on a full ambient neighborhood. At two touches a single complex transport direction enters both sides. The common zero hypersurface need not have an a priori holomorphic continuation.
On any relatively compact patch with g·L_j≠0 the points of rank two with |R|=1 and the points with a≠0 but a·L_j=0 are locally contained in smooth real surfaces in S. No claim of removability without the quotient condition is made.

## proof
Near any safe interior point of the indicated simple sheet the quotient A=G/F extends by division by a coordinate. The equation 2∇A·∇F+F ΔA=0 follows from the two Helmholtz equations. Thus on the sheet ∇A·g=0 and ∇G=A g. Differentiating G=AF twice and contracting one index with g shows that R=A and a=∇A ON THE SHEET. In particular g·a=0. The formula for a uses two derivatives only, without dividing by the field value. The smooth extensions with holomorphic jets in 95171e06217dca2b and the smooth one-sided sheet permit passage to the edge. Hence for any real tangent W to S,
              W R=a·WZ.
Also any complex linear combination of tangent derivations killing Z kills a, since a is given on the edge by the displayed rational jet formula.

At each point TS has complex span ker(g·), since S has real dimension three. Its complex tangent is the complex line cut out there by L_j·ξ=0, the same for the two faces, by dδ_j=Re(L_j·dZ) and the boundary assumptions. This line has strictly negative Levi trace for δ_j. Indeed for ξ∈ker(L_j·), the trace along Z+(u+i s)ξ is −|b_j·ξ|²/(τ²α_j) by b6dd978386af2c45, with b_j=e_j×v and α_j the positive arclength second derivative. The kernel on that plane is C L_j, disjoint except for zero from ker(g·). On S let X₁,Y₁ be real tangent fields with X₁Z=ξ, Y₁Z=iξ for a smooth nonzero local section of the complex tangent line. The chain rule gives
        ((X₁+iY₁)L_j)·ξ = −|b_j·ξ|²/(τ²α_j) ≠ 0,
since the derivatives of L_j here are taken on the pair of tangent vectors at the point; ξ in the last factor is not differentiated.

The three real fields X₁,Y₁,[X₁,Y₁] span TS. To see this put D=X₁+iY₁, so DZ=0 and the conjugate operator sends Z to 2ξ. Since L_j·ξ=0, L_j·Dξ is nonzero by the formula. But 2Dξ=[D,conj D]Z=−2i[X₁,Y₁]Z. The bracket therefore leaves the complex tangent line. If R failed to have rank two on an open piece, X₁R and Y₁R=iX₁R would both vanish there. The bracket then kills R as well, so R is constant on a smaller open piece.

This is impossible for a physical incident plane wave. On the complex sheet R is holomorphic and smooth to its boundary. Constancy there on a real three-dimensional open boundary piece forces the same constant inside. For example project the sheet to two complex-linear coordinates nonsingular on ker(g·); the edge becomes a smooth real hypersurface. Subtract the constant and extend the projected function by zero across the edge. Its distributional antiholomorphic derivatives are zero by integration by parts since its trace vanishes. Convolving locally with compactly supported smooth approximate identities gives holomorphic functions vanishing on a fixed open part across the edge and hence zero on a smaller connected ball; take limits. Then G−R F and its first derivatives vanish on the interior open sheet. The sheet is noncharacteristic, so solving the equation for the second normal derivative and differentiating recursively gives vanishing Taylor series. On the connected lifted component this would give conj U=R U on the real exterior. Along x=r d the quotient has distinct subsequential limits since U=e^{ikr}+O(1/r). Thus rank two is open dense. In this set the modulus-one locus is locally a smooth real surface.

At a zero a·L_j=0 with a≠0 the vector a is in the complex tangent line. Use a local section ξ equal to a at the point. Since Da=0,
       D(a·L_j)=a·D L_j≠0
there. The vanishing set lies locally in a smooth surface by taking one real component of this complex scalar with nonzero differential. At rank two a cannot vanish. This proves the density assertions and the determinant claim, using ∇G=R∇F.

Suppose G/F has holomorphic removal A near one of the good points. The jet computation on the sheet gives ∇A=a at that point. On ker(g·) the real differentials of the two defining functions, if both present, are positive multiples of one another, since their common kernel is TS and the sheet approaches from the positive side of both. The complex restrictions L_j· on that complex plane are therefore positive multiples as well. Choose a nonzero complex scalar λ so that Re(λ L_j·a)>0 for every active j. The vector field λ∇A is holomorphic on a full neighborhood. Its local flow Φ_t for real time depends holomorphically on the initial point. For small fixed t>0 all nearby points flow to safety; those already in safety remain there during this time since the face derivatives stay positive by continuity. The local half-space or quadrant in safety has a single lift with the specified anchor sign, by the connected side and root continuation. The function
       F(Φ_t Z) exp( (λ/2)∫₀ᵗ ΔA(Φ_s Z) ds )
is holomorphic across the contact and agrees with F on the safe side by the transport equation. Multiplication by A extends G. Conversely, when both fields extend, the simple F graph is holomorphic across the point and G vanishes identically on its connected small graph by the interior common germ. Local holomorphic division gives the desired quotient.
