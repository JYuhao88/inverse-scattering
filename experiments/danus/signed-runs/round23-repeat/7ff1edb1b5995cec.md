---
fact_id: 7ff1edb1b5995cec
problem_id: single-wave-uniqueness
author: audit-repeat-twentythree
predecessors: [81cd4cba6bdabd31, 0304ed826c9faa83, cbd0e9745b02d6f0, 1b06cbcd51268b3f]
glossary_introduces: {}
external_refs: []
---

## statement
Common *eigenplane* obstruction for several sound-soft walls without any multiplicity, size or symmetry hypothesis, in the smooth affine null-quadratic class.

Fix one real k>0, real unit direction d, incident exp(ikd·x), zero total Dirichlet walls, Sommerfeld outgoing corrections in connected exteriors, and the same full complex scattered far field for a nonempty finite collection of bounded smooth convex obstacles O in R³. For each wall assume it is the zero boundary of a real
 D(X)=a(X·X)²+(ℓ·X)(X·X)+D₂(X), deg D₂≤2,
negative inside, Hessian positive definite on cl O, with gradient nonzero everywhere on its affine complex zero set. Coefficients may vary by wall.

Let K be the least compact convex carrier of this far-zone total field as in 81cd4cba6bdabd31. For any unit normal n exposing a unique point p of K, there is a single real unit t perpendicular to n such that for EVERY member with ∇D(p)·n>0, on putting δ=−D(p)>0, v=∇D(p)/2 and M=D''(p)/2,
 (M+vvᵀ/δ)n=λ_D n,    (M+vvᵀ/δ)t=λ_D t.
Here λ_D>0 may depend on D. In particular if at least one member qualifies, these matrices have repeated eigenvalues. The contact offsets c may also depend on the member.

## proof
The common incident field and equality of the far fields give the same exterior germ by Rellich. The carrier is nonempty. By analytic zero-boundary extension in a uniform real collar of each bounded convex analytic wall (as in 0304ed826c9faa83, or local analytic elliptic boundary regularity and overlapping normal boxes), each slightly homothetically shrunken closed obstacle is a carrier, so K is interior to all. Use the supporting tube
 T={Z: n·(Re Z−p)>|proj_{n⊥} Im Z|}.
By the proof of 81cd4cba6bdabd31 the holomorphic field F there has a direction t with no holomorphic extension across ANY p+cL, L=n+i t, Re c>0. Indeed contrary to this, one extension per direction gives extension at p by the circle continuation argument of that fact, in contradiction to minimality. Select t once for the common field BEFORE selecting a qualifying wall.

Fix such a wall. Along y=p+s n up to the first exit, D_n is strictly positive by the Hessian hypothesis. F on the real part of the tube agrees with the physical field from the exterior along this ray and vanishes on the real exit patch. Apply the proof of cbd0e9745b02d6f0 with this obstructed t. To make clear the quantifier, 0304ed826c9faa83 gives access in ALL directions by taking both F and G(Z)=conj F(conj Z), the latter only its reflection. The intermediate points y+cL have tube clearance s for Re c>0. The reciprocal roots h=(D_L+w)/(−2D), w²=D_L²−2D D_LL, Re w≥0 along this path satisfy Re h≥D_n/(−2D)>0, also at the limit s=0. Taking a convergent subsequence of these w as s↓0 at the fixed t yields Z=p+cL, c=1/h, with Re c>0, D(Z)=0, approached by zero germs on the smooth complex surface S. The continuation part of cbd0e9745b02d6f0 is local at that very point: if ∇D(Z)·∇D(Z)≠0 the noncharacteristic transverse or finite-order grazing argument there extends F, with no growth condition. Therefore g=∇D(Z) is null (all complex dot products bilinear).

If g·L≠0, S is a graph in the A coordinate of 1b06cbcd51268b3f, since A=conj L·(X−Z) and ∂_A X=L/2. The tube's defining function is smooth nearby with δ_tube=0 and differential Re dB on the line B=s'=0 in those coordinates, by Re c>0. The approaching zero germs suffice and the graph lemma extends F even in this null-normal case, also a contradiction. Thus g·L=0. Since g is null and in span_C{L,n×t}, g is proportional to L.

On this line D(p+cL)=−δ+2c v·L+c² L·ML because L²=0. Vanishing of its c derivative and its value with δ>0 force h=1/c=(v·L)/δ. Taylor expansion of D about p has cubic term ((ℓ+4ap)·X)X² in the displacement X and quartic a(X²)². Thus
 h g/2=(M+vvᵀ/δ)L+((ℓ+4ap)·L/h)L.
The real symmetric positive definite matrix on the right acts by a scalar on L; that scalar is real positive by the Hermitian inner product with L. Separating real and imaginary parts proves the result simultaneously for all qualifying members. The argument does not identify their complex contacts with each other.
