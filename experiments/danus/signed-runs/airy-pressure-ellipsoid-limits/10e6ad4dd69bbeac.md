---
fact_id: 10e6ad4dd69bbeac
problem_id: single-wave-uniqueness
author: cold-review
predecessors: [1d7e8a903068d843]
glossary_introduces: {}
external_refs: []
---

## statement
Let E=diag(a1,a2,a3) B_1(0) with all semiaxes positive and let 0<r<1. Consider the actual three-dimensional outgoing sound-soft Dirichlet total fields of E and rE, each for the same unit traveling plane wave exp(ik x3). Let g_o,g_i be their respective normal derivatives using normals out of the solids. For h=(g_o,g_i), or for h=(Re(zeta g_o),Re(zeta g_i)) with any complex zeta of modulus 1, define P(X)=int_outer (X dot nu_o)|h_o|^2 - int_inner (X dot nu_i)|h_i|^2. Use centered multipliers D=P(x), B_e=P((e dot x)e), C_e=P(2(e dot x)x-|x|^2 e), for each real unit e, and H(e)=|diag(a1,a2,a3)e|. Let alpha be the absolute first negative zero of Ai. If a3>=max(a1,a2), then for all sufficiently large k, uniformly for all e and unit zeta and for the complex traces, D>0, B_e>0, and H(e)-|C_e/(2D)| > [2 alpha^(3/2)/(3 sqrt(3) k)] sqrt(D/B_e). The two full complex far fields differ in this range. In contrast, if a1=a2>=7a3, at all sufficiently large k the same physical pressures have D>0 and C_(e3)/(2D)>a3 for every real phase and the complex traces. Here the multiplier center is fixed at zero. For both cases the limit k^(-2) times the signed constant-vector multiplier force has a strictly negative axial component (uniformly over phase); the centered-pass examples therefore fail the dilation positivity test after a suitable fixed shift of center. Use Taylor's classical corrected Kirchhoff estimate Eq. (5.6), in the exact boundary-data normalization stated in the proof. Nonmatching is proved by the signed force, without any assertion of upstream nonvanishing.

## proof
Predecessor 1d7e8a903068d843 supplies the Airy inequality, the centered multipliers and the shell-Cauchy implication from same data. The only additional incoming scattering estimate used below, Taylor Eq. (5.6), gives a uniform remainder on each fixed strictly positively curved ellipsoid. The two walls are never varied in that asymptotic limit.

# Physical ellipsoid pairs that pass or fail the centered Airy test

Let `E=A B_1(0)`, where `A=diag(a_1,a_2,a_3)` has positive entries, and let the outer and inner obstacles be `E` and `rE` with `0<r<1`. Use incidence `d=e_3`. In the [two-wall Airy test](conformal-pressure-centroid.md) fix the multiplier center at the common center of the ellipsoids, and use the extreme supporting planes of the outer ellipsoid.

- If `a_3 ≥ max(a_1,a_2)`, the actual two physical traces strictly pass every directional Airy test at all sufficiently large wavenumbers. This holds simultaneously for the complex traveling traces and every unit real phase of those traces. The two far fields differ.
- If `a_1=a_2 ≥ 7a_3`, the test in direction `e_3` instead rejects the actual pair at all sufficiently large wavenumbers, for every unit real phase and for the complex traces. Its limiting pressure centroid lies outside the outer slab.

The semiaxes and nesting ratio are fixed in both assertions. The first statement includes triaxial ellipsoids of arbitrarily large aspect ratio. The phase convention refers to the real quadratures of the solution for the single traveling incident wave, as in the pressure test.

## Weak limit of the true wall pressure

For either fixed ellipsoid, write its physical total normal derivative as `g_k(x)` and put `μ=d·ν(x)`. The positive-curvature Dirichlet asymptotics give
```
k⁻¹ exp(−ik d·x) g_k(x) → 2i μ 1_{μ<0}   in L²(∂E).
```
In Taylor’s normalization, the outgoing solution for boundary value `exp(−ik x·ω)` has demodulated normal derivative `K(x,k,ω)=ik|ν·ω|+O(k^{2/3})` uniformly on the wall. Set `ω=−d` and negate this outgoing solution to give the sound-soft scattered field. Adding the incident normal derivative gives `ik(μ−|μ|)+O(k^{2/3})`, which proves the stated limit on each fixed wall. [Taylor, corrected Kirchhoff approximation, Eqs. (5.1)–(5.6)](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/diffscat.pdf#page=17)

For a unit complex phase `ζ`, the normalized real pressure density `k⁻²|Re(ζg_k)|²` can thus be replaced in a bounded weighted wall integral, with error `o(1)` uniformly over `ζ`, by `4 μ² 1_{μ<0} |Re(iζ exp(ik d·x))|²`. This follows by applying Cauchy–Schwarz to the difference of squares. Its oscillatory term tends to zero against each polynomial wall weight in the test. In fact `x=Aω` on the outer ellipsoid, so `d·x=a_3ω_3`, the sphere measure in longitude and `ω_3` is the product measure, and the azimuthally integrated bounded coefficient is in `L¹([-1,1])`. The Riemann–Lebesgue lemma then applies, with the modulus of the phase factor equal to one. The same argument on the inner ellipsoid uses `ra_3` in the phase. Thus the limiting real-phase pressure measure on either wall is
```
2 μ² 1_{μ<0} dS .
```
The limit for `k⁻²|g_k|²` is twice this measure and gives the same pressure ratios. Uniformity in the test direction follows because the weights are finite polynomials in its components and the finitely many coefficient integrals converge uniformly in phase.

## The normalized moments

Write `N(ω)=|A⁻¹ω|` and let `⟨·⟩` denote expectation on the lower hemisphere `ω_3<0` against the measure proportional to `ω_3²/(a_3² N²) dω`. The unit normal, surface measure and dilation weight on the outer wall satisfy
```
ν=A⁻¹ω/N,   dS=det(A) N dω,   x·ν=1/N.
```
In particular the limiting dilation pressure is strictly positive, since the subtraction of the inner wall multiplies the outer dilation integral by `1−r³`. The directional weight has the same homogeneity. The mixed angular moments vanish by reflection of either transverse coordinate, and for any unit vector `e`,
```
lim B_e/D = Σ_j e_j² ⟨ω_j²⟩ ≥ min_j ⟨ω_j²⟩ > 0 .
```
For example, this follows by writing `(e·x)(e·ν)/(x·ν)=(e·Aω)(e·A⁻¹ω)`; its diagonal terms have no semiaxis factors. The conformal weight has one higher homogeneity after surface integration, so its subtraction factor is `1−r⁴`. The normalized centroid vector has only an axial component, by the same transverse reflections. Its limit is `Z e_3`, where
```
Z/a_3 = −G ⟨u(1−|Aω|²/(2a_3²))⟩,   G=(1−r⁴)/(1−r³),   u=−ω_3 .
```
This uses `(2(e·x)x−|x|²e)·ν/(x·ν)=2(e·x)−|x|²(e·A⁻¹ω)`, followed by the factor `1/2` in the centroid. We have `1<G<4/3`: the upper bound follows by taking the ratio of the integrals of `4s³` and `3s²` on `[r,1]`.

## Uniform margin, and a contrasting flat example

For incidence along a longest semiaxis, `u²≤|Aω|²/a_3²≤1`. Hence
```
|Z|/a_3 ≤ (4/3) max_{0≤u≤1} u(1−u²/2)
        = (8/9) sqrt(2/3) =: q < 1 .
```
The directional half-width is `h(e)=|Ae|≥a_3|e_3·e|`, so the two limiting supporting-plane margins are bounded below by `(1−q) min_j a_j`. At sufficiently large `k`, uniform convergence leaves at least half that margin and leaves `B_e/D` above half its positive limiting lower bound. The right side of the optimized Airy inequality is then `O(1/k)`, uniformly over directions and real phases. Thus the optimized test and each unoptimized half-line inequality are strict. The nonzero signed force calculated below proves nonmatching for the same physical fields. For each fixed sufficiently large `k`, both the strict inequalities and nonmatching persist under sufficiently small smooth perturbations of the pair, by continuity of the direct problem, the support extrema and the compact families of directional and phase parameters.

For short-axis incidence on a rotational ellipsoid put `γ=a_1/a_3=a_2/a_3≥1`. The expectation reduces to a probability on `[0,1]` whose unnormalized density is `w(u)=u²/[u²+γ⁻²(1−u²)]`. Since `u²≤w(u)≤1`, its normalization is at most one, and thus `⟨u(1−u²)⟩≥∫₀¹u³(1−u²)du=1/12`. As `⟨u(1−u²/2)⟩<3/4`, the actual limiting centroid has
```
Z/a_3 = G[(γ²/2)⟨u(1−u²)⟩ − ⟨u(1−u²/2)⟩]
      > G(γ²/24−3/4) > 1    if γ≥7 .
```
The strict violation persists at large finite `k` uniformly over phases. In direction `−e_3`, the centroid is then already below the lower supporting plane, which gives a negative unoptimized Airy form for sufficiently large `τ`.

## Changing the multiplier center

The first result concerns tests with the fixed center. The constant-vector multiplier tests an independent necessary identity. Define the signed force `F_k=∫∂E ν_o |g_o|²−∫∂(rE) ν_i |g_i|²`, using each real phase in turn if desired. At a match Rellich identifies the exterior totals, and the inner total restricts to a shell Dirichlet eigenfunction `v` with these normal traces in the signed orientation. For any constant vector `e`, Green’s identity applied to `v` and `∂_e v` gives `−e·F_k=∫ v̄[Δ,∂_e]v=0`. The same argument applies to a real quadrature. The weak pressure limit gives
```
k⁻² F_k → 2(1−r²) ∫_{∂E, μ<0} ν μ² dS
```
for every real phase, uniformly over phase, with twice that limit for the complex traces. Its axial component is strictly negative. With multiplier center shifted to `c`, the dilation pressure is `D(c)=D(0)−c·F_k`. Therefore a sufficiently large shift in the limiting force direction makes `D(c)<0` at high frequency and rejects these examples even in the longest-axis case. This obstruction uses the signed physical force, outside the centered directional and phase family.
