---
fact_id: baae98d54fa68fd7
problem_id: single-wave-uniqueness
author: audit-oscillation
predecessors: [7faa96de0fae9d48, 57a9a90a435d6692, 71edb566229508f6, 49b7c32f6fc8f5ab, 916408474953c17b]
glossary_introduces: {}
external_refs: []
---

## statement
Exponential incidence restriction with no convexity or axial coverage assumption on the enclosing body. Fix B>0; scale wave number to one. Distinct nonempty bounded connected smooth sound-soft domains D,O in R^3 have connected exteriors and the same full complex scattered far field under one common real unit plane wave exp(i d.x), with zero total traces and outgoing scattered fields. Use x=(X,t) in R^2 x R, d=(d',d3). Suppose cl D lies in |X|<=B and each wall portion of D in |t-j|<=2 for integer j has Newton capacity <=eta (kernel 1/r). Suppose either cl D lies in O, or O is weakly star shaped about some point of cl O. For 0<eta sufficiently small depending only on B, necessarily
 c0/sqrt(2+span_t D) < |d'| <= C eta exp(-c/eta)
with positive constants depending only on B. In particular when the two bounds cross there is no such distinct comparator in these classes.

More precisely let E=exp(4c/eta). Let A be the integers l for which cl O has a point of radius |X|>=E at a height in [l,l+1]. Write Q for the outward normal derivative of the total field on D times surface measure, and u_j=||chi_j Q||_{H^{-1}(R^3)} with the fixed axial partition of 57a9a90a435d6692. Then A is nonempty and
 sum u_j <= C sqrt(#A) ||u||_2,     ||u||_2^2 <= C eta #A.
The first inequality results from an l^1 absorption outside a bounded enlargement of A, not a lower bound on #A as a fraction of axial length.

## proof
For weak star shape, the large-ball capacity hypothesis in 49b7c32f6fc8f5ab follows by covering the wall portion in any radius r>=r0 by <=C(1+r) axial slabs and using subadditivity, so its conclusion gives strict enclosure. Now 916408474953c17b excludes the near-axis range on the left, reversing the axis if necessary. We prove the upper bound. As in 7faa96de0fae9d48, let P=exp(i d.x), F=G*Q with G=exp(ir)/(4 pi r), and V=P-F in O, zero outside O. Then V vanishes in D, has H^1_0 Dirichlet data on the smooth layer and is Helmholtz there. Write L=Delta+1. We have L|V|>=|Q| in distributions and |V| exp(s) is subharmonic with one additional real variable s.

First a local bound with a small factor:
  u_i <= C sqrt(eta) M_i,    M_i=sup_{|X|<=B+5, |t-i|<=5}|V|.        (1)
Take as in the capacity construction of 7faa96de0fae9d48 a function H between zero and one, equal to one near the wall portion |t-i|<=1, superharmonic in all space with gradient energy <=C eta and L^6 norm <=C sqrt(eta). Mollify on a sufficiently small scale, retaining these properties. Then for smooth compactly supported f,
  ||f grad H||_2 <=2||grad f||_2.
Indeed test -Delta H>=0 with |f|^2/(H+delta) and apply Cauchy, then use H<=1 and let delta decrease to zero. Use a fixed translated cutoff psi supported on |X|<B+3, |t-i|<3, equal to one near the relevant wall portion. Thus g=psi chi_i (2H-1)_+ |f| is nonnegative with H^1 norm <=C||f||_{H^1}, taking cutoffs nonnegative. On its support H>=1/2. Use a larger cutoff psi0 inside the box defining M_i and equal to one near supp psi. The layer identity
 ||grad(psi0 H V)||_2^2 = ||psi0 H V||_2^2 + integral |grad(psi0 H)|^2 |V|^2
gives the L^2 norms of V and grad V on supp g bounded by C sqrt(eta) M_i (expand the product derivative). Therefore
 |integral chi_i f dQ| <= integral g d|Q| <= <L|V|,g> <= C sqrt(eta) M_i ||f||_{H^1}.
Compact Lipschitz tests follow by uniform and H^1 approximation. This proves (1).

Let i have distance >10 to A. Put H_E(n)=1/[(1+|n|)(1+|n|/E^2)]. We claim
 M_i <= C sum_{|j-i|<=20} u_j + C sqrt(eta) sum_j H_E(j-i) u_j.       (2)
Use the four-dimensional submean from above; it suffices to bound the L^1 mass of V in |X|<=B+6, |t-i|<=6. Choose a fixed transverse unit n perpendicular to d'. Integrate on lines along n to a point Y=X+C_B n with C_B=3B+20. Then |Y|>=B+1 and it is bounded in terms of B. Since partial_n V=-1_{layer} partial_n F a.e., the integral of the derivative term is bounded by C times the L^1 norm of grad_X F on a fixed larger box. For sources within 20 cells this costs C_B u_j per cell by local H^{-1} to L^2 boundedness of the gradient of the single layer: for a smooth compact cutoff of G equal to G on the required range, applying 1-Delta to that kernel gives a finite measure, so use its Fourier multiplier. More distant cells cost <=C sqrt(eta) u_j/(1+|j-i|)^2 by the C^1 source testing bound from 57a9a90a435d6692; the transverse derivative and its first source derivatives have this decay on fixed transverse boxes.

If (Y,t) is outside O its V value vanishes. Inside, travel farther on the same ray to its first exit Z from O at that height. Its radius is <E and increases along the ray. F=P on that wall and P is constant along the ray. Thus |V(Y,t)| is bounded by the difference of the two F values. In testing the jth source, the difference kernel and its first source derivatives on its cutoff box have size <=C_B H_E(j-i). Indeed both targets are radially separated from the box by at least one by the choice of C_B. For |j-i|<=C_B' E^2 use the separate inverse-distance bounds. Beyond this range the distances differ by O_B(E^2/|j-i|) by rationalization and the two unit directions differ by O_B(E/|j-i|); differentiating gives the asserted tail. The same C^1 source test proves (2), including the end value.

By (1),(2) the sum of u_i over these i is <=C(sqrt(eta)+eta log(2+E)) sum u_j. Fix c sufficiently small then eta small to make this coefficient <=1/2. Cauchy on the remaining at most 21 #A indices yields the first asserted sum bound. Q is nonzero because F=P on the first wall. By coercivity, partition localization and testing P on each cell from 57a9a90a435d6692,
  ||u||_2^2<=C||Q||_{H^{-1}}^2 <= C Re integral F dQbar <= C sqrt(eta) sum u_j.
This proves A nonempty and the second sum bound.

Finally 71edb566229508f6 yields
 sum_l sup_{l<=t<=l+1, |X|>=E/2} |grad_X F|^2 <= C_B sqrt(1/E) eta ||u||_2^2.
To specify the use for arbitrary B, apply its general measure operator estimate as in its proof: the C^1 source test represents each cell by four measures acting on value and first derivatives in a fixed box, masses <=C_B sqrt(eta) u_j, by Hahn-Banach and Riesz. Thus source offsets are bounded depending on B. For every dyadic annulus [R,2R] starting at E/2 and axial block N<=|l-j|<2N with dyadic N>=1 the separation is >=c_B max(N,R) since E is sufficiently large. With M=max(N,R) the factor in norm from that estimate is C_B (NR/M^2)(1+N^2 R^2/M^3)^(-1/4) times sqrt(eta)||u||_2; the extra spatial derivative in the measure representation is permitted. The diagonal costs C_B/R instead. Summing first in N and then in R gives the stated bound, with independent target choices in each row.

At a height witnessing l in A maximize over that closed transverse slice the projection onto either of the two directions obtained by rotating the witnessing radial direction by +/- pi/4. Both resulting wall points have radius >=E/sqrt(2). The perpendicular of each chosen direction is tangent to the wall by constrained maximization, also at critical heights. Since F=P on the wall, one of these points gives |grad_X F|>=|d'|/sqrt(2). Therefore |d'|^2 #A<=C eta ||u||_2^2/sqrt(E). Substitution and cancellation prove the result.
