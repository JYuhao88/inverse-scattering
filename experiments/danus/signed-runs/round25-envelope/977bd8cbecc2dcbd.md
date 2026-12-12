---
fact_id: 977bd8cbecc2dcbd
problem_id: single-wave-uniqueness
author: audit-envelope-twentyfive
predecessors: [d5caf61756e49900, d25916aaab82a66b, bf3ab66644517b6c]
glossary_introduces: {}
external_refs: []
---

## statement
Ordered singular-value envelope and its limiting law for all two-wall translation traces. Let I,O be bounded nonempty connected C∞ domains in R³ with connected exteriors, cl I⊂O, shell Q=O∖cl I connected, k>0, and let the FULL real Dirichlet eigenspace on Q at k² have dimension two. Choose any real basis w₁,w₂. On the restrictions to S² of complex polynomials of degree ≤N take the L² area norm modulo constants, i.e. representatives of spherical mean zero. Denote this quotient by V_N, D_N=dim V_N=(N+1)²−1. For N≥1 consider
 L_N: V_N⊕V_N → L²(∂Q),   (p,q)↦γ[p(T)w₁+q(T)w₂],  T=∇/(ik),
with both wall traces and the usual area norm. List exactly 2D_N singular values s₁≥…≥s_{2D_N} from the finite-domain Gram operator, retaining zero singular values if present. Let m₁≥…≥m_{D_N} be 1,…,N with degree t repeated 2t+1 times.

Assume the two sound-soft obstacles have identical full complex scattered far fields for the same single exp(ik d·x), d real unit, with zero total Dirichlet trace and Sommerfeld outgoing corrections. For a constant C depending on the fixed geometries, experiment and basis but not j,N, for every 1≤j≤D_N,
 s_j ≥ exp(−CN) m_j!,            s_{2D_N+1−j} ≥ exp(−CN)/m_j! .       (A)
In particular det(L_N* L_N)≥exp(−C' N³).

Suppose also there is a nonzero real shell mode w with
 ∫_{∂O} e^{−ikω·y}∂ν w(y)dS_y=0  for all ω∈S²,
where ν points out of O. Then both estimates in (A) have matching upper bounds with exp(CN) in place of exp(−CN). In this branch the empirical probability measures of log(s_j)/(N log N), 1≤j≤2D_N, converge weakly as N tends to infinity to the density |x| on [−1,1] and zero outside. The condition number satisfies log(s₁/s_{2D_N})=2N log N+O(N).

Separately, even WITHOUT matching, the estimate s₁≤C^N N! for all N≥1 holds exactly when both walls are real analytic. This does not imply that a merely smooth matched pair must have these upper bounds. No existence of a matched pair is asserted.

## proof
Constant terms have zero two-wall trace and the sphere relation acts as zero by the Helmholtz equation, so L_N is well-defined. All fixed invertible complex changes of shell basis change each singular value by factors bounded above and below independently of N: precompose by the same two-dimensional matrix acting pointwise, and apply the singular-value min-max principle. We write g for the norm of the output on a trial pair. Representatives p,q below have zero mean unless projected constants are explicitly subtracted.

1. Lower half and a preliminary estimate. We use the preceding factorial-gap fact d5caf61756e49900 and its proof with exactly the same physical hypotheses. In particular the inner total U=exp(ikd·x)+s and bar U form a basis in Q. On a fixed smooth inner parallel surface Σ of ∂O inside Q, use
 B_F(ω)=∫_Σ[e^{−ikω·y}∂ν F−F∂ν e^{−ikω·y}]dS_y
with ν pointing out of the enclosed domain. Set b₁=B_U, b₂=B_{bar U}; each is nonzero. For W=p(T)U+q(T)bar U, set W₀=W−aU−b bar U by orthogonal projection off the shell eigenspace. We recall the two estimates actually needed from the proof of d5caf61756e49900:
 ||B_{W₀}||₂≤C g,     B_{W₀}=(p−a)b₁+(q−b)b₂,                    (1)
 ||p−a||₂≤C^{t+1} t! g     if deg p≤t,                              (2)
and likewise for q−b. The bounds (2) hold SEPARATELY, independently of the other polynomial degree, also for t=0. Indeed the incoming fundamental solution on Σ applied to W₀'s Cauchy data inside a fixed small ball in I gives the two plane terms plus a nonzero constant times the Herglotz wave of (p−a)b₁. The outgoing solution gives the same two plane terms plus the analogous wave of (q−b)b₂. The data are bounded by Cg from the projected Dirichlet estimate of d5caf61756e49900. Apply 1−(d·T)² to kill both plane terms and use the Bessel lower bound (4) of its proof on the ball separately with each fixed nonzero density (1−(d·ω)²)b_j. Degree zero uses the same estimate at degree one or injectivity on constants.

For any polynomial r of degree ≤N, the multiplication estimate (3) of d5caf61756e49900 gives ||r b_j||₂≥c N^{-M}||r||₂, with fixed finite M. In particular for p of degree ≤t and q unrestricted through N, (1) and (2) imply
 ||q−b||₂ ≤ C N^M (g+||p−a||₂),     ||p||₂+||q||₂ ≤ exp(CN)t! g.
This subspace has dimension D_t+D_N, so s_{D_N+D_t}≥exp(−CN)/t!. Write H(t)=D_N−D_{t−1}, 1≤t≤N, H(N+1)=0. For m_j=t, one has H(t+1)<j≤H(t), hence 2D_N+1−j≤D_N+D_t, as required in the second inequality of (A). Interchanging the roles and taking q=0 also shows g≥c N^{-M}||p||₂ for the entire p-only space, since |b|≤C g by (2) with t=0 on the q side.

2. Upper half of the ordered list. Restrict now to q=0 and p of norm one supported in degrees t through N. For t≤sqrt(N), the preliminary p-only estimate already implies g≥exp(−CN)t!. Take t>sqrt(N) and N large. Put l=ceil(log(N+2)). By the compact-source Taylor estimate in d5caf61756e49900, b₁ is approximable in sup norm by degree l with error C^l/l!=o(N^{−M}). Multiplying the approximant by p cannot give any degree below t−l by spherical orthogonality. Thus
 ||Π_{≥t−l} p b₁||₂ ≥ c' N^{-M}.
On the other hand p b₁=B_{W₀}+a b₁+b b₂. The last two terms TOGETHER have norm ≤C(1+g) by (1), even if b₁ and b₂ are dependent. Their sum lies in a fixed finite-dimensional space with the factorial approximation estimate. B_{W₀} has the same estimate with bound Cg by the fixed separating-surface Cauchy estimate. Consequently
 c' N^{-M} ≤ [C^t/(t−l−1)!] (1+g).
For t>sqrt(N) this prefactor is o(N^{-M}) uniformly, since t−l−1≥t/2 eventually. Absorbing the term independent of g and using t!/(t−l−1)!≤N^{l+1} proves g≥exp(−CN)t!. Finite smaller N can be included by injectivity from d5caf61756e49900. The trial space has dimension H(t), so s_{H(t)}≥exp(−CN)t!, giving the first inequality of (A). Multiplying both bounds over j and squaring cancels the factorials and proves the determinant estimate.

3. The analytic-wall criterion. This paragraph does not use matching. If the walls are real analytic then both fixed shell modes extend real analytically through the walls by the same local analytic Dirichlet regularity argument used at the start of bf3ab66644517b6c: lift by exp(kb) to a harmonic function with zero trace on the analytic wall cylinder. The regularity step only needs this local hypothesis. By compactness, derivatives of order t on the walls have sup norm ≤C^{t+1}t!. On the degree t spherical harmonic subspace the sum of absolute coefficients of the homogeneous harmonic representative is ≤C^{t+1} times its spherical L² norm. Indeed for its symmetric t-linear tensor the real polarization formula on coordinate unit vectors bounds each entry by t^t/t! times the sup norm on the unit sphere; summing over 3^t ordered entries and using the addition formula proves this claim. The factors k^{-t} and summation over degrees are absorbed into exponentials. This proves the s₁ bound.

Conversely suppose s₁≤C^N N! for all N. For either fixed mode w and each |α|=n≥1, test with ω^α in its slot, subtracting its spherical mean. Its quotient norm is bounded, so W=∂^α w has ||γ W||≤C^{n+1} n!, including k^n. The estimate (1) in the proof of d5caf61756e49900, namely ||W₀||_{L²(Q)}≤C||γ W|| after subtracting the orthogonal projection onto the full eigenspace, needs no physical hypothesis. It follows by solving (−Δ−k²)v=W₀ on the orthogonal complement with zero Dirichlet data, using H² regularity and Green's identity against W. On a fixed interior ball W already has L² norm ≤C^{n+1} n! by interior analyticity of w. The difference W−W₀ belongs to the fixed finite-dimensional eigenspace, on which the interior ball norm is a norm by unique continuation and controls the global norm. Hence ||∂^α w||_{L²(Q)}≤C^{n+1} n!. Applying this through two additional derivatives and H²(Q) embedding in C⁰(cl Q) gives the same type of bound in sup norm. Taylor's theorem along interior line segments gives a convergent extension at a boundary point agreeing on a nonempty inward cone. A sufficiently small one-sided wall chart is connected, so agreement propagates there by interior analyticity. The nontrivial extension vanishes on the smooth wall. The smooth graph argument of d25916aaab82a66b applies at each point: the analytic zero set has local real dimension exactly two because it contains a smooth hypersurface but has no open germ, so the smooth hypersurface germ is real analytic by Malgrange. This proves the equivalence.

4. Saturation in the nonradiating branch. The assumed integral equals B_w since w has zero Dirichlet trace. By d5caf61756e49900 the nonzero real w is the restriction of an entire sum of two opposite plane waves with constant coefficients and a Herglotz wave of a compact-source analytic density h. The same smooth graph argument on this nontrivial entire solution implies both walls are analytic. Complete w to a fixed real basis w,v. For every mean-zero p up to degree N one has ||γ p(T)w||≤C(N+1)||p||₂ by spherical point evaluation at ±d and the Herglotz formula. For any mean-zero q of degree ≤t, ||γ q(T)v||≤C^{t+1}t!||q||₂ by Step 3. On the resulting D_N+D_t dimensional space the norm is ≤exp(CN)t!. Therefore s_{H(t+1)+1}≤exp(CN)t!, giving the upper bound for s_j when m_j=t.

For the opposite end take q=0. If t≥2 use p in degrees t−1 through N with p(d)=p(−d)=0. This space has dimension at least H(t−1)−2≥H(t), since the newly available band has dimension 2t−1. The two plane terms disappear. The density h(ω) exp(ikω·x) on the compact walls is uniformly approximable to degree t−2 with error ≤C^t/(t−1)! by d5caf61756e49900 (enlarge C for t=2). Orthogonality thus gives output norm ≤exp(CN)||p||₂/t!. For t=1 take the whole p space, with the elementary C(N+1) bound above. Hence s_{2D_N+1−H(t)}≤exp(CN)/t!, yielding the opposite upper bound.

5. The limiting law. Uniformly for t between 1 and N, log(t!)=t log N+O(N), by integral comparison and boundedness of (t/N)log(t/N). Thus in the nonradiating branch the two lists after normalization differ uniformly from ±m_j/N by O(1/log N). The weights (2t+1)/(2D_N) on each sign give the Riemann sums for |x| on [−1,1]. The condition number follows from j=1 and log(N!)=N log N+O(N).
