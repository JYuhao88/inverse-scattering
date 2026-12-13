---
fact_id: 9b8329e3af3fdeee
problem_id: single-wave-uniqueness
author: audit-disk-sixty-two
predecessors: [32730c813c7bce90]
glossary_introduces: {}
external_refs: []
---

## statement
Constructive disk multiplier alternative for the critical intensity test with any number of partial wall constraints. Let Ω⊂R³ bounded open of positive volume, F,S square-integrable complex rows of length m≥1, N=average F*F positive definite, G=F/√2. Let L be any real linear subspace of Hermitian matrices, c a real scalar. Exactly one holds:
(A) There is D∈L and a measurable complex scalar α on Ω with ess sup |α|<1 such that
        c N+D−∫Ω (S−α G)*(S−α G)/(1−|α|²) ≻0.
One may use a finite-valued α.
(B) There is X≥0 Hermitian, Tr(NX)=1, X orthogonal to L by trace pairing, with
 ∫Ω [a−b+√((a+b)²−4|h|²)]/2 ≥ c,  a=SXS*, b=GXG*, h=SXG*.
No rank or invertibility is imposed on X. In the two-obstacle setup of signed fact 32730c813c7bce90 take its assembled rows F,S on one discrepancy room, with N positive, and any partial Hermitian tests vanishing on every matching column z (e.g. products expressing constant intensity, or ∂jF z=ik d_j Fz for a prescribed d, tested by squared norm). Then (A) at c=V/5, V=4π⁴/(3k³), excludes all such matches. Formula (B) is an obstruction to this particular certificate only, not a physical counterexample. The test uses the positive eigenvalue after compression, not the positive part of the scalar trace.

## proof
Write H(α)=(S−αG)*(S−αG)/(1−|α|²), J=S*S−G*G. Then H(α)≥0 and H(α)−J=(G−conj(α)S)*(G−conj(α)S)/(1−|α|²)≥0. For X≥0 the matrix X^(1/2) J X^(1/2) is a difference of two rank-at-most-one positive matrices. Its positive part has trace
 f(X)=(a−b+√((a+b)²−4|h|²))/2
by restriction to the at most two-dimensional span and the two-vector Gram determinant ab−|h|² (the collinear case gives max(a−b,0)). Consequently Tr(XH)≥f(X) by pairing the compressed upper bound with the positive spectral projection. A direct scalar check also shows
 inf_{|α|<1} Tr(XH(α))=f(X).
Indeed the trace is (a−2 Re(conj(α)h)+|α|² b)/(1−|α|²). For h=0 take α=0. Otherwise a+b>0, |h|²≤ab, and α=2h/(a+b+√((a+b)²−4|h|²)) attains f if |α|<1 by substitution. On the boundary a=b=|h| and radial approximation gives zero. For fixed X the infimum of the integrated trace over finite-valued measurable multipliers equals ∫f. Enumerate a countable dense subset of the disk beginning with 0; at stage n use a measurable first minimizing index among the first n. The costs decrease to f and are bounded by the integrable a. This avoids any measurable selection at rank drops.

Consider the open set of Hermitian matrices
   C={ ∫H(α)−D+P : α finite-valued in the open disk and measurable, D∈L, P≻0 }.
It is nonempty and convex. For convexity H is matrix-convex with respect to the scalar disk variable in the ordinary real convex-combination sense. Indeed for any test column z, z*H z is the supremum over complex scalars w of 2 Re(conj(w)(S−αG)z)−(1−|α|²)|w|², all convex. Finite-valued multipliers are closed under convex combinations, and the extra semidefinite slack is absorbed by P. If cN∉C, separation from this open convex set gives nonzero Hermitian X with Tr(X cN)≤inf_{Y∈C} Tr(XY). The arbitrary positive and linear terms force X≥0 and X⊥L. Normalize by Tr(XN)>0. The infimum then equals ∫f(X), hence (B). Conversely pairing (A), even for arbitrary multipliers uniformly inside the disk, with X from (B) is impossible. This proves the alternative with the claimed finite-valued option.

For a matching column z, z*Nz=1 from |Fz|=1, and z*H z≥(|Sz|²−1/2)_+. Thus (A) would give integral <V/5, contradicting fact 32730c813c7bce90. This argument needs only that the tests vanish on each true candidate, and never applies a nonlinear positive-part operation to signed sums. For prescribed d the tests restrict the conclusion to that d.
To see why the distinction in (B) matters take m=2, F equal to √2(1,0) on half of a unit volume set and √2(0,1) on the rest, S equal to (0,1) and (1,0) respectively. Then N=I, and at X=I/2 both scalar differences vanish but f=1/2 everywhere. This is a purely algebraic illustration, not Helmholtz data.
