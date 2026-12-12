---
fact_id: 7c05bad537ff5afe
problem_id: single-wave-uniqueness
author: audit-formal-ten
predecessors: [41762b49a7456d40, 9e468e04cab0b82a]
glossary_introduces: {}
external_refs: []
---

## statement
What the contact jet conditions actually detect. Work at either type of contact lift for the real sound-soft single wave of 41762b49a7456d40 (same fixed I,k,d), and use the formal Taylor series F,G of the continued total and continued conjugate at that lift, with three complex increments. No convergence of these series is assumed. The jet rank tests at every order are equivalent to the two formal series having a common nonunit factor (if both zero, take any linear form). In fact for any two formal series in three variables the following applies.

Write A_n for the algebra truncated at total degree n and r_n for the dimension of the ideal generated in A_n. If F,G are nonzero nonunits of orders f,g and there is no common nonunit formal factor, choose coordinates (x,y,w) with both regular in w of orders f,g, and form the resultant R(x,y) of their two monic formal Weierstrass polynomials in w. Then R≠0, and for s=ord R one has
      dim A_n − r_n ≤ min(f,g) s (n+1)   for all n≥0.
Thus for n+2>2 min(f,g) s the required r_n≤binom(n+2,3) fails. A unit gives failure already at n=0.

For the compact positive-scale contact tests of 9e468e04cab0b82a, fix one experiment and a selected axis v, and a continuous escape path from the projected ball, at projected clearance ≥a. In either contact construction if no candidate contact over this path has a formal common divisor, finitely many orders suffice to reject all its contact lifts simultaneously. Here candidate means all the geometric and size constraints in that test, without the rank condition. The same applies to any compact family of candidate lifts. This is a finite-order failure certificate, not a claim that the common divisor cannot exist or converges.

## proof
For any common factor of positive order all generated jets are multiples of its jet, and multipliers of degree through n−1 suffice. Their dimension is binom(n+2,3), zero at n=0. If one series is zero and the other a nonunit the common-factor conclusion is immediate (including both zero). A unit makes r₀=1.

Assume then two nonzero nonunits. An invertible linear change preserves the filtration. Choose the w direction off the zeros of both leading polynomials, possible since their product is nonzero. For convenience we include the requisite formal algebra. Over B=C[[x,y]], divide F by the unit series F(0,0,w)/w^f to arrange F=w^f+D with D in (x,y)B[[w]]. To divide any series by F, split it at w degree f, retain the polynomial of degree <f and subtract the high part divided by w^f times F. The new error is that negative high quotient times D, gaining one power of (x,y). Iterate to obtain exact division by coefficientwise convergence. Uniqueness follows by reducing first mod (x,y), then modulo successive powers (the lowest nonzero coefficient layer of a quotient times F is multiplied by w^f). Dividing w^f itself gives a quotient equal to 1 modulo (x,y), hence a unit, and a remainder of degree <f vanishing modulo (x,y). Thus the original series is associate to a monic polynomial P reducing to w^f. Obtain Q for G in the same way.

Here B is factorial. Explicitly any nonzero nonunit of B can first have its largest power of x removed. The remaining series, if a nonunit, restricts to a nonzero series in y at x=0 and the preceding division with base C[[x]] writes it up to a unit as a monic polynomial in y reducing to a pure power. Factor in C[[x]][y], a unique factorization ring by Gauss's lemma over the discrete valuation ring C[[x]]. All factors can be made monic and reduce to pure powers of positive degree if nonconstant. Each monic irreducible remains prime in B since the quotient by it agrees with the polynomial quotient by the same division and uniqueness, hence is a domain. The element x is prime too. This gives factorization into primes as claimed.

Now a nontrivial gcd of P,Q over the fraction field of B would give a common positive-degree monic polynomial factor over B by Gauss's lemma and monicity. It reduces to a positive pure power of w and is a nonunit of the full series ring, excluded. So the Sylvester determinant R is nonzero: the linear map (U,V)↦UP+VQ for degrees <g,<f is injective over the field by coprimality, with square matrix on coefficients. The adjugate applied to the constant target 1 shows R belongs to (P,Q) over B. Since the specializations are positive powers of w, s≥1. By another linear choice in the x,y plane make R regular in y of order s, preserving w regularity. Formal division now reduces R up to a unit to a monic polynomial in y of degree s.

Modulo (F,G), use the smaller of P,Q to reduce w exponents below min(f,g), then use R to reduce y exponents below s. This spans the quotient as a module over C[[x]] by min(f,g)s monomials. Projection to A_n kills x^{n+1}, giving the asserted dimension bound even if the representatives had higher total degree before projection. The rank test would instead require codimension at least binom(n+3,3)−binom(n+2,3)=(n+1)(n+2)/2. Comparing proves the finite cutoff and the equivalence.

Finally the lifts with all size and contact restrictions but no rank tests form a compact set by the contact compactness proof in 41762b49a7456d40 (the positive lower radius a is fixed). A path tending to infinity has closed image by compactness of bounded time intervals, so restricting the projection to it retains compactness. Failure of an individual jet rank test is open there by continuity of each matrix. The equivalence gives a cover by these open failures whenever no formal common factor occurs. A finite subcover suffices. No uniform bound on the order of an arbitrarily small nonzero resultant is assumed.
