---
fact_id: e8d1cecc3c7c97b5
problem_id: single-wave-uniqueness
author: audit-spikes-sixty-four
predecessors: [a6a72a99605ab725]
glossary_introduces: {}
external_refs: []
---

## statement
There are explicit smooth solid sequences, with full single-wave uniqueness throughout arbitrary fixed compact positive wave-number bands eventually, that fill every bounded region in local Hausdorff distance while their excess volume tends to zero and their far-wall integral stays between two positive constants. Take any centered ball or triaxial solid ellipsoid E with positive smooth radial function R₀. For large integers n take a maximal 1/n-separated subset of S² in geodesic distance, size N. Write θ_j for angular distance to each center and use any smooth nondecreasing χ from 0 to 1 equal to 0 for argument ≤0 and 1 for argument ≥1. Define
     R_n^(3/2) = R₀^(3/2) + n^(3/2) Σ_j χ( log(exp(−n⁴)/θ_j)/(N n³) )
and D_n the open solid of radii <R_n (including the origin), with center values in the sum set by continuity. For any compact interval I⊂(0,∞), all sufficiently large n, every k in I and every real unit d, D_n is uniquely determined among bounded connected smooth sound-soft domains with connected exterior by its full complex far field for exp(ik d·x) with zero total trace and outgoing correction. One has |D_n minus E|→0 and sup_{|x|≤H}dist(x,cl D_n)→0 for every fixed H. For every fixed T>max R₀ the integral of [1+k²(r−d·x)²]/(x·ν) over the wall with r=|x|>T has strictly positive liminf and finite limsup uniformly in k,d. No growth rate in frequency versus n is asserted.

## proof
The caps θ_j<α=exp(−n⁴) are disjoint for large n. The centers form a 1/n-net and N is bounded above and below by positive constants times n² by the cap area formula and packing. D_n has smooth positive radial graph, thus connected solid and connected exterior. It agrees on an open part with E but differs elsewhere, so it cannot be real analytic everywhere by the real analytic identity theorem on connected surfaces (or restriction of the defining quadratic of E). The maximum radius is O(n), so the excess volume is O(n³Nα²). Each central ray reaches at least n. Every point of radius ≤H can therefore be approximated within H/n for n>H.

Apply signed fact a6a72a99605ab725. For any fixed small ε>0 the closed portion at distance ≥ε from cl E in the closed ball of radius 2T lies in the union of N tubes of radius 2Tα around line segments of length 2T. Their total capacity tends to zero: a test for one tube uses a longitudinal smooth cutoff equal to one on a neighborhood of the segment's longitudinal range and a radial cross-section cutoff equal to one to distance 4Tα, then decreasing linearly in log distance to zero at distance 1. Its gradient energy is O_T(1/|log α|); the squared cross-section cutoff has integral O_T(α²+|log α|^(−2)). Smooth by approximation with slack, then use subadditivity and N=O(n²). The missing volume is zero.

For the wall integral use ρ=x·ν>0 and dS/ρ=(R_n+|∇_S R_n|²/R_n)dω. Write F_n=R_n^(3/2), so |∇_S R_n|²/R_n=4|∇_S F_n|²/(9 R_n²). The integral is at most a fixed multiple of ∫(1+R_n³+|∇_S F_n|²)dω since R_n is bounded below. For a single cap the gradient energy of its summand including n^(3/2) is at most 2π ∫₀¹|χ'|²/N: integrate with sin θ≤θ and substitute the logarithmic argument. Summation yields a uniform bound independent of T,k,d for k in the compact interval, so a fixed B in the cited criterion is available before choosing ε. This proves uniqueness.

For the lower estimate use just centers with d·ω_j≤−1/2. They number at least cN uniformly in d, since their 1/n-caps cover d·ω≤−3/4. In their α-caps the weight 1−d·ω is at least one for large n. Choose a fixed closed subinterval of (0,1) on which χ and χ' are positive, which exists by smoothness and monotonicity. Its angular annulus on each selected cap lies entirely at radius >T for n large. Using sin θ≥θ/2 gives gradient energy for that summand at least c'/N there. The smooth background contributes o(1) in total gradient energy on all caps. By |a+b|²≥|a|²/2−|b|² this gives a positive lower bound for the integral of |∇_S F_n|² on the selected annuli. The wall formula and positive lower bound on k yield the asserted uniform positive liminf.
