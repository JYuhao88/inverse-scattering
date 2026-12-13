---
fact_id: 9b94add94ea1cd6c
problem_id: single-wave-uniqueness
author: audit-center-sixty-nine
predecessors: [3f412b973193feef, 8aa7ee5edd537d51, efbcf718f2e7a3f1]
glossary_introduces: {}
external_refs: []
---

## statement
Physical-center stability in the weak screened-measure topology. Fix L,K>0. Let D and I_j be arbitrary bounded nonempty connected smooth sound-soft domains with connected exterior, closures contained in B_L in R^3. Define V_I=1 on the closed domain, solving (-Delta+1)V_I=0 in the exterior with decay, and mu_I=(-Delta+1)V_I/(4 pi) including interior volume mass. Suppose mu_{I_j} converges weakly on the closed ball to mu_D. Then V_{I_j} converges strongly to V_D in H^1(R^3), and the zero extensions of total fields for one real plane wave exp(ik d.x), zero Dirichlet data and outgoing correction converge strongly to those for D in H^1 on every fixed ball uniformly in k in [0,K] and real unit d, with the static convention at zero. Scattered complex far fields converge uniformly in k,d and all observation directions. No inclusions, graph bounds or uniform curvature are assumed.

## proof
By the static properties of 3f412b973193feef the measures are positive and the potentials in H^1. Testing against V_I, equal to one on the entire support of the measure, gives the squared H^1 norm 4 pi mu_I(cl B_L) (or integrate by parts on the smooth exterior and add volume). Weak convergence of measures and the distributional equation identify every weak H^1 limit since -Delta+1 has trivial H^1 kernel. Norms converge, proving the first assertion.

On a fixed larger ball B_T use the fixed truncation and variational forms of 8aa7ee5edd537d51 and efbcf718f2e7a3f1, now with the following argument for the varying spaces. Put H_I={z in H^1(B_T): z=0 a.e. in I}. If z_j in H_{I_j} converges weakly in H^1 to z, then for each smooth test phi supported compactly inside D,
  0= integral grad V_{I_j}.grad(phi z_j)+V_{I_j} phi z_j.
Indeed phi z_j has zero boundary trace on I_j and vanishes inside. Pass to the limit by strong convergence of the potentials; as V_D=1 in D this gives integral phi z=0, hence z belongs to H_D. Conversely for every smooth test v up to the outer sphere supported off the closed D choose a smooth cutoff chi=1 on its support and zero near D. Use v_j=v(1−chi(V_{I_j}−V_D)/(1−V_D)), interpreting the fraction with cutoff as zero near D. The denominator has a positive lower bound away from D by strict maximum principle, multiplying by the fixed cut-off reciprocal is bounded on H^1. These v_j belong to H_{I_j} and converge strongly to v. Such v are dense in H_D by the wall trace characterization. No sign assumption on the limiting field is involved.

For any convergent parameter sequence k_j,d_j take the total fields on the truncated ball. If their H^1 norms were unbounded, normalize on that ball along a subsequence tending to infinity and take a weak limit. It belongs to H_D and solves the homogeneous limiting truncated problem by testing against the above strong approximations. Uniqueness implies zero. The difference of the forms from the static coercive form is a norm-continuous compact perturbation by the cited facts; hence testing against the conjugated normalized fields contradicts unit norm. For the unnormalized fields the same passage to the limit gives the unique total field on D. Testing against their conjugates gives convergence of static energy norms, since sphere right sides converge in norm and the compact terms converge. This proves strong convergence by coercivity. On an intermediate sphere outside B_L use interior estimates and the free Green representation as in 8aa7ee5edd537d51; the far-field kernels and first derivatives converge uniformly in observation direction, including k=0 with decaying coefficient. Taking T arbitrarily large and using parameter compactness and continuity for the fixed D proves uniformity.
