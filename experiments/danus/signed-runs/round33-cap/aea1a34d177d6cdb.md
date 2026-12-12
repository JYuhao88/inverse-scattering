---
fact_id: aea1a34d177d6cdb
problem_id: single-wave-uniqueness
author: audit-cap-thirty-three
predecessors: []
glossary_introduces: {}
external_refs: []
---

## statement
Detecting an analytic incoming correction by continuation cost, even for mixtures depending on degree. Use area measure on S². Fix e∈S² and −1<c<1; Γ={ω:e·ω≥c}. Let A be any fixed nonempty finite set of distinct real directions. Let H be any finite-dimensional complex space of complex valued real-analytic functions on S² with its sphere L² norm. For
 a=Σ_{u∈A} b_u δ_u + h dS,   h∈H,
define K_L(a) to be the supremum of |∫p da| over complex spherical polynomials of degree ≤L with area L² norm on Γ at most one. Equivalently it is the minimum L² norm of a density on Γ matching all these polynomial moments by integration without conjugation. Define
 τ(x)=arcosh(max(1,(1+c−2x)/(1−c))),   τ*=τ(−1)>0.
For large L with constants depending only on the fixed setup,
  C^(-1)(L+1)^(-M) D_L(a) ≤ K_L(a) ≤ C(L+1)^M D_L(a),
 D_L(a)=Σ |b_u| exp(L τ(e·u))+||h||₂ exp(L τ*).
In particular a nonzero real-analytic correction costs the maximum exponential rate even if it vanishes to high order at −e, and cannot cancel an atom there to exponential accuracy. If A={e,−e}, there is also the sharper bound
 K_L(a) ≥ (1−o(1)) |b_e| (L+1)/sqrt(|Γ|),   K_L(δ_e)=(L+1)/sqrt(|Γ|).
The o(1) is uniform over the coefficients and h. This is an angular statement and does not require a wave or geometric realization.

## proof
Restrictions of the degree-L polynomials are injective on Γ by analytic continuation. Riesz representation on this finite-dimensional subspace followed by complex conjugation gives the minimum-norm density.

Write x=e·ω. For ||p||_{L²(Γ)}≤1 the azimuthal mean of |p|² is a nonnegative real polynomial F(x) of degree ≤2L: expand monomials and average powers of sqrt(1−x²) times sines and cosines; odd transverse powers integrate to zero. The integral on [c,1] is at most 1/(2π). The Legendre kernel on this interval has absolute value O_c((L+1)²) through degree 2L by orthogonality and |P_j|≤1, so the same bound holds for sup F there. Under y=(1+c−2x)/(1−c), expand F in Chebyshev polynomials on [−1,1]. Each coefficient is bounded by twice that supremum, by the cosine Fourier integral. Since |T_n(y)|≤exp(n τ(x)) for x∈[−1,1], we get F(x)≤C(L+1)^3 exp(2Lτ(x)). At each latitude p has angular frequencies ≤L, so |p|²≤(2L+1)F by Cauchy-Schwarz, also at poles by continuity. This proves the upper estimate.

We give details of the uniform lower estimate for h. There is no such step when H=0. Normalize h to norm one. In transverse Cartesian sphere coordinates z near −e, choose an integer r such that the Taylor polynomial of order r is injective on H. Such r exists by the decreasing kernels in a finite-dimensional space and real-analytic uniqueness. Its coefficient norm is bounded below on the unit sphere, and all fixed-order derivatives are uniformly bounded. On the annulus L^(−1/2)≤|z|≤2 L^(−1/2), the integral of |h|² is at least c₁ L^(−r−1) for large L: scale to the fixed annulus, where the finite polynomial norm dominates its coefficient norm, and the scaled Taylor remainder O(L^{−(r+1)/2}) is smaller. Write q(ω)=Π_{u∈A}(1−u·ω), nonnegative, ≥c₂/L on that annulus since at most one factor vanishes at the pole. Let P be the Taylor polynomial for conjugate h in z to fixed order J>2r+6; transverse coordinates are linear forms in ω, so this is a global sphere polynomial uniformly bounded, with error O(|z|^{J+1}) near the pole. Use the test
       p=q P T_{L−J−|A|}(y).
It has uniformly bounded norm on Γ and kills all atoms. On x<c the Chebyshev factor is positive and at least c₃ exp(Lτ*) on the annulus, since τ*=τ(x)+O(|z|²) there. Its upper bound on a fixed neighborhood of the pole is exp(Lτ*) times C exp(−c₄ L|z|²) by the same expansion with strictly positive quadratic loss. Elsewhere on x<c it is bounded by C exp((τ*−c₅)L). Hence replacing hP there by |h|² costs O(exp(Lτ*) L^{−(J+3)/2}) plus an exponentially lower term, by integrating the Gaussian with the Taylor remainder. The integral over Γ is O(1). Taking the real part gives K_L(a)≥c₆ exp(Lτ*) L^{−r−2}||h||₂, by rescaling the test and restoring the norm. No bound on the atomic coefficients entered.

The triangle inequality and the upper estimate on h alone now control the cost of the atomic part by a polynomial times K_L(a). To isolate u multiply a fixed interpolation polynomial, equal to one at u and zero at all other atoms, by T_{L−deg}(y) if e·u<c and by one otherwise. Its norm on Γ is bounded, and its reading at u has modulus ≥c_u exp(L τ(e·u)). This proves the full comparison.

For the sharper north-pole assertion, averaging in azimuth reduces the extremum at e exactly to zonal polynomials with norm squared 2π∫_c^1 |p|² dx. Summing squared normalized Legendre functions there gives (L+1)²/|Γ|. If b_e≠0 and K_L(a)≤2|b_e|(L+1)/sqrt(|Γ|), the proved lower estimates force |b_{−e}|+||h||≤C(L+1)^{M+1}exp(−Lτ*) |b_e|. Test a against the normalized north-pole extremizer of degree L−floor(sqrt L). Its other two contributions are o(|b_e|) by the upper estimate, while the main term has the desired equivalent. Larger K_L or zero b_e already satisfy the claim.
