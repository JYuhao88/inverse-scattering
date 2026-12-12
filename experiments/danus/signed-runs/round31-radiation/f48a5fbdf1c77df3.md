---
fact_id: f48a5fbdf1c77df3
problem_id: single-wave-uniqueness
author: audit-radiation-thirty-one
predecessors: [c60379cf6e6bc180, 722bcdbb4b87de1e]
glossary_introduces: {}
external_refs: []
---

## statement
All-order auxiliary radiation at a real plane-wave match is controlled, up to polynomial loss, by twelve REAL first and second derivative tests, and up to absolute factors by degrees O(k). No bound on either physical wall trace is assumed.

Take fixed nonempty smooth bounded connected obstacles I compactly inside O in R³ with connected exteriors and connected shell Ω. Assume at some k>0 and real unit d the Dirichlet totals for the SAME unit exp(ik d·x), with outgoing scattered fields, have equal complete complex far fields A in the exp(ikr)/r convention. Write U for the inner total, continued through the outer wall. For a real shell mode w in span_R{Re U,Im U} write w=αU+bar α bar U. These two real phases are independent and span the entire real eigenspace if the shell multiplicity is two.

For D=I,O let T_D(P,w) be the far field of the auxiliary OUTGOING Dirichlet solution with boundary value the shell trace of P w on ∂D. Here P is a constant-coefficient differential polynomial and p(ω)=P(ikω). Let R_{D,N}(w) be the supremum of ||T_D(P,w)||₂ over REAL-coefficient P of order at most N with sup_{real S²}|p|≤1; R_{D,∞} uses all finite orders. Define
 G_D(w)² = Σ_j ||T_D(∂_j/k,w)||₂² + Σ_{j,l} ||T_D(∂_j∂_l/k²,w)||₂²,
 b=∫_{S²}(1−(d·ω)²)|A(ω)|²dS / ||A||₂² > 0 .
Then at each match
 (2/3)b |α| ||A||₂ ≤ G_D(w) ≤ √12 R_{D,2}(w) ≤ √12 R_{D,∞}(w) ≤ 4√12 |α| ||A||₂.
In particular R_{D,∞}(w)≤(6/b) G_{D'}(w) on either wall D using either wall D', including the other one.

Uniformly for every match k≥1, constants depending only on the fixed geometry give
 exp(−Ck) ≤ ||A||₂ ≤ C,   ||A||_∞ ≤ Ck ||A||₂,   b≥c/k²,
 R_{D,∞}(w) ≤ C k² G_{D'}(w),    R_{D,∞}(w) ≤ 8√2 R_{D',ceil(Ck)}(w).
At every sufficiently high match there is a real shell mode w of unit L²(Ω) norm with BOTH R_{D,∞}(w)≤exp(−ck), even for higher multiplicity. Thus a subexponential lower bound for the minimum of (G_I²+G_O²)^(1/2) on the full real unit eigensphere along a high-frequency sequence excludes all sufficiently late matches. When the multiplicity is two, the comparison of first/second degree with all orders applies to every real mode and is independent of the normalization chosen for that mode. These are necessary tests, not a proof that every pair fails them.

## proof
The zero-extended physical total for D has source q_D dS under Δ+k², where q_D is its normal derivative out of D. Thus its scattered wave outside D is the negative single layer of q_D with kernel exp(ik|x|)/(4π|x|), and
 A(ω)=−(4π)^(−1) ∫_{∂D} exp(−ikω·y)q_D(y)dS_y .
It is analytic and nonzero, since otherwise Rellich would leave only the nowhere-vanishing incident wave. In particular b>0. By Rellich and continuation U coincides with the outer total outside O and vanishes on both walls. Its two real phases are independent on Ω by continuation to infinity followed by restriction to the ray in direction d.

1. Incident removal. Let F_D map a smooth density h to the physical scattered far field under incidence H_h(x)=∫_{S²} exp(ikω·x)h(ω)dS. The scattering operator L_D=Id+ik F_D/(2π) is an isometry in sphere L²: H_h has outgoing and incoming amplitudes 2πh(ω)/(ik), −2πh(−ω)/(ik) by sphere stationary phase, and the physical total has zero imaginary flux by Green's formula. Write W(ω)=overline{A(−ω)}. For operators P even with complex coefficients, linear extension in the second variable gives
 T_D(P,U)=(p−p(d))A,    T_D(P,bar U)=L_D[ W (p−p(−d)) ].
Indeed P U−p(d)U is outgoing with the required boundary value. For the other identity P bar U−p(−d) bar U has only incoming radiation with coefficient (p(−ω)−p(−d)) overline{A(ω)}, by differentiating the incoming compact layer. Subtract the physical total field for h=−ik W(p−p(−d))/(2π); this cancels all incoming amplitude and retains the trace, giving the claimed outgoing amplitude. Hence the unrestricted bound R_{D,∞}≤4|α| ||A||₂.

For any two real boundary traces f,g, their auxiliary outgoing far fields have real L² inner product. Indeed bilinear reciprocity makes ∫ f Λ g symmetric for the outgoing exterior Dirichlet-to-Neumann map Λ; applying the sesquilinear Green formula to the two outgoing solutions gives 2ik times the far-field inner product equal to ∫(f Λ g−overline{Λ f} g), purely imaginary. Thus on a real mode w the square norm for P=P₁+iP₂ with real operators is the sum of the two real square norms. Both real operators have real-sphere symbol sup bounded by that of P, since their symbols are (p(ω)+overline{p(−ω)})/2 and (p(ω)−overline{p(−ω)})/(2i).

2. Eliminate cancellation. Put t=d·ω, and simultaneously use p_j=(1+t)ω_j, corresponding to P_j=−i∂_j/k−∂_j∂_d/k², j=1,2,3. Let X=(T_D(P_j,U))_j, Y=(T_D(P_j,bar U))_j. By the isometry and the change ω to −ω,
 ||X||²−||Y||² = ∫ (|(1+t)ω−2d|²−|(1−t)ω|²)|A|² = 4 b ||A||₂².
Also ||X||+||Y||≤6||A||₂. The reverse triangle inequality gives ||α X+bar α Y||≥(2/3)|α| b ||A||₂. For real w the preceding real-trace pairing splits these mixed symbols into their real and imaginary operator parts exactly. By Cauchy-Schwarz in the d coefficients of ∂_d, the result is bounded above by G_D(w). All twelve defining operators have symbol sup at most one. This proves the finite-frequency assertions.

3. Uniform bandwidth at matches. The only general resolvent input needed is step 1 of predecessor c60379cf6e6bc180: for the fixed smooth reference I, ||q_I||₁≤exp(C₀ k) for k≥1 uniformly in real incident direction (its L² trace bound implies this by the fixed area). Constants below may increase. Take R₀≥1 enclosing cl O in the origin ball and fix R>4e R₀. On the annulus R<|x|<R+1 the scattered wave s of I satisfies
              ||s||_{L²(annulus)} ≥ exp(−C₁ k).
To see this, take a fixed point x₀ of ∂O. It is in the open exterior of I, and |s(x₀)|=1 by matching. Choose a fixed compact path in that connected exterior from x₀ to the open annulus, with endpoint of radius R+1/2. Lift s to the harmonic function exp(k t)s(x) in four real variables. Along the path at t=0 choose a finite chain of equal-radius balls with consecutive centers separated by less than one radius and all fourfold enlargements contained in the lifted exterior, at fixed positive distance from I. Take radius <1/4. The lifted L² norms on the enlarged balls are at most exp(C k) by the layer formula. The first ball has norm bounded below by the mean value property. The preceding ball lies within twice the next ball, so the L² harmonic three-ball inequality at radii 1,2,4 times that radius propagates a lower bound exp(−C' k) over this fixed chain (log convexity follows from the orthogonal homogeneous harmonic expansion, also for complex functions). Removing the bounded-height lift costs at most exp(C k). This proves the annular lower bound without continuation across either physical wall.

Write A_l for the orthogonal projection to degree l. Taylor subtraction of degrees <l in the integral for A gives for l≥1
 ||A_l||₂ ≤ C exp(C₀ k) (e R₀ k/l)^l .
Indeed the real exponential Taylor remainder has modulus at most (R₀ k)^l/l!. By separation of variables the outgoing spherical component on the annulus is exp(ikr)A_l/r times
 Σ_{j=0}^l i^j(l+j)!/[j!(l−j)!(2kr)^j] .
This finite radial solution follows by substitution in the radial ODE with leading coefficient one. Its modulus is at most (1+l/(kr))^l, since (l+j)!/l!≤(2l)^j. Thus for l≥Lk and L>4e R₀, the annular norm of that component is at most C exp(C₀ k)2^(−l). Choose L so large that the sum of the tail is below half the annular lower bound for all k≥1. The multiplier for l<Lk is bounded by exp(C_L k). Orthogonality now gives ||A||₂≥exp(−C₂ k). This is a bound only at matching experiments.

Next take a possibly larger fixed cutoff L' k. The addition theorem gives ||A_l||_∞ ≤ sqrt((2l+1)/(4π)) ||A_l||₂. The same Taylor bound makes the summed sup tail at l≥L'k smaller than exp(−C₂ k) by enlarging L'. For the whole low-frequency projection its point-evaluation norm is at most (1+L' k)/sqrt(4π) by the addition theorem. This proves ||A||_∞≤C k ||A||₂. The optical theorem k ||A||₂²=4π Im A(d) (zero imaginary total flux with the plane-wave/outgoing pairing −4π A(d)) gives ||A||₂≤C. Finally the two caps 1−t²≤δ/k² have total area ≤4πδ/k² for 0<δ<1, so the sup bound leaves at least half the L² mass outside them for a sufficiently small fixed δ. This yields b≥δ/(2k²).

4. Constant-factor recovery. Use the complex-operator symbol
 p_N(ω)=(N+1)^(−2) Σ_{l=0}^N (2l+1) Legendre_l(d·ω).
It is realized by a differential polynomial of order ≤N. The addition theorem gives ||p_N||_∞=p_N(d)=1 and ||p_N||₂=sqrt(4π)/(N+1). Also p_N(−d)=(−1)^N/(N+1). For either wall the two identities of step 1 show that
 ||T_D(P_N,w)+α A||₂ ≤ |α| [2 sqrt(4π) ||A||_∞ + ||A||₂]/(N+1).
Choose N=ceil(C k) so this is ≤|α| ||A||₂/2. Splitting into two real operators as before gives R_{D,N}≥|α| ||A||₂/(2√2). Together with step 2 this proves all comparisons.

5. Finally predecessor 722bcdbb4b87de1e, assertion (1) with n=1 and coefficient one, gives ||U||_{L²(Ω)}≥exp(c₀ k) at every sufficiently high match of the fixed pair. Choose its real or imaginary part having at least 1/√2 of the norm and normalize that real part or imaginary part to norm one. It then has |α|≤exp(−c₀ k)/√2. The uniform far-field bound and step 1 give exponential smallness on both walls simultaneously for the same real mode. The claimed exclusion using the minimum follows since G_D≤√12 R_{D,∞}.
