---
fact_id: c4d96a08df6f4bbf
problem_id: single-wave-uniqueness
author: audit-coupling-fiftythree
predecessors: [12d29493436ebd7c]
glossary_introduces: {}
external_refs: []
---

## statement
A frequency-uniform transverse tail bound, with no convexity or regularity of moving sections. Fix a bounded connected nonempty C∞ sound-soft obstacle I⊂R³ with connected exterior X. For k>0, real unit d, let p=exp(ik d·x), U=p+s be its physical zero Dirichlet total solving Helmholtz in X with Sommerfeld outgoing correction. Let W be the union of ALL bounded connected components of {x∈X: U(x)≠0}. For every bounded connected nonempty C∞ sound-soft O with connected exterior, zero Dirichlet total, outgoing correction and identical COMPLETE complex far field for this same ONE plane wave, let G_O denote the unbounded common exterior component. Let K be I together with W and the union over all these O of R³ minus cl G_O. Write r=|x|, z=d·x and ρ=|x−z d|. There are C,P₀ depending only on I, independent of k,d, all O and the two scales, such that for every R≥P≥P₀,
       vol(K ∩ {r≤R, ρ≥P}) ≤ C R/P².
For W the same bound holds with volume density 1+|U|²+|s|². In particular, for 0<δ≤1 and R≥P₀/δ, the total volume in K at r≥R away from the two axial cones (ρ≥δr) is ≤C/(δ²R). This includes arbitrary crossings and hidden common exterior components. It does not bound the maximum transverse extent of a protrusion of arbitrarily small volume.

## proof
Step 1. We use 12d29493436ebd7c including its first sphere estimate and proof. In particular K is bounded by r≤C_I(1+k), |K|≤C_I(1+k), and K outside I differs from W by at most a volume-null set there. Put ω=x/r and E=∇s/k−iωs. For all sufficiently large r and k≥1,
            ||s||_{L²(S_r)}≤C,    ||E||_{L²(S_r)}≤C/r,
with physical area on S_r. Take P₀ so large that the assertion for k≤1 is empty and I lies at r<P₀/10. It remains to treat k≥1.

Step 2. The outgoing wave satisfies the following stronger integrated estimate for every H≥P₀/2:
          ∫_{H≤ρ≤2H} r |E|² dx ≤ C .                                     (1)
There is no upper cutoff in r here. We give details, since integrating the sphere bound alone gives a logarithmic loss.

Use the spherical harmonic expansion of the cited predecessor. Write A_l for the degree l projection on the unit sphere of the far field, so
 r s=Σ_l w_l(kr) A_l(ω),    w_l(u)=i^{l+1} u h_l^{(1)}(u),
where h_l^{(1)} is the outgoing spherical Hankel function. We have Σ_l ||A_l||²≤C. Write L=l(l+1). For u≥2(l+1), the cited estimates give |w_l|≤C, |w_l'|≤C. In fact
                    |w_l'−iw_l|≤ C L/u².                                (2)
Indeed Im(w̄_l w_l')=1 and the derivative of |w_l'|²+(1−L/u²)|w_l|² is 2L|w_l|²/u³, with limit of the energy 2 at infinity. Subtracting the constant modulus contribution gives, with F=w_l'−i w_l,
 |F(u)|²=(L/u²)(|w_l(u)|²−1)−∫_u^∞ 2L(|w_l(t)|²−1)/t³ dt .
Since ||w_l|²−1|≤|w_l||F| by the flux, taking suprema on [u,∞) proves (2).

For clarity, the high angular tail s_hi with l>Mk also satisfies
             ||s_hi||_{S_r}+r ||E_hi||_{S_r}≤C e^{−c k},                  (3)
where E_hi is formed from s_hi. Indeed ||A_l||≤C exp(Ck)(Ck/l)^l and the finite sum
 e^{-iu} w_l(u)=Σ_{j=0}^l i^j (l+j)!/(j!(l−j)!(2u)^j)
has modulus ≤C^l(1+l/u)^l for l≥1 by the factorial estimate of 12d29493436ebd7c. Differentiating this polynomial in 1/u costs at most the extra factor l/u in the same absolute sum bound. Consequently for all r above a large fixed r₀ the degree l contribution on S_r to ||s_hi||+r||E_hi|| is ≤C(1+l/k) exp(Ck)(Ck/l+C/r₀)^l, including the tangential derivative. Choosing M,r₀ large bounds this by C e^{−c l}. For (1) use also the spherical harmonic addition formula: the supremum of a scalar degree l function is at most √((2l+1)/(4π)) times its spherical L² norm. This applies to the radial parts and to each rotation derivative, which preserves degree, with the absolute tangential gradient obtained from the three rotations. The part H≤ρ≤2H of the unit angular sphere at radius r≥H has area ≤C H²/r², and there are no such points when r<H. Thus the contribution of degree l to the weighted norm in (1) is at most C√(2l+1)e^{−c l} times (∫_H^∞ H² dr/r³)^{1/2}. This is summable, proving the tail claim.

Step 3. First consider u the low angular sum, with bandwidth l≤Mk, and r≥r_* large enough for (2) throughout. Use the rotation vector fields Ω_j=(x×∇)_j, j=1,2,3. For words w over the three letters put u_w=k^{−|w|}Ω_w u, including u_empty=u. All are outgoing Helmholtz solutions. Take a fixed λ>0 sufficiently small depending on M and write
  S=Σ_w λ^{2|w|}|u_w|²,    F_r=Σ_w λ^{2|w|}|(∂_r+1/r) u_w/k−i u_w|²,
  J=Σ_w λ^{2|w|} Im(ū_w ∇u_w)/k .
On a single degree l the sum of the squared angular L² norms over all words of length j gives the factor (L/k²)^j by ΣΩ_j^*Ω_j=−Δ_{S²} and invariance of each degree. Thus
 ∫_{S_r} S ≤ C B²,      ∫_{S_r} F_r ≤ C B² (1+M)^4/r⁴,                (4)
with B²=Σ_{l≤Mk}||A_l||² and λ=c/(1+M). The added real multiple 1/r in F_r removes the radial derivative of the amplitude 1/r without changing any imaginary flux. Rotations preserve degree and commute with radial differentiation. All sums converge in the requisite smooth norms on compact r intervals by finite angular bandwidth and geometric convergence. In particular div J=0,
 |J·ω−S|≤√(S F_r),        |J−ω(J·ω)|≤S/(λr).
The last inequality follows pointwise from summing the three one-letter extensions of each word and Cauchy–Schwarz.

Choose a bounded smooth nondecreasing h on the line with nonnegative derivative supported in (1/2,3), h'≥1 on [1,2]. Test div J=0 by h(ρ/H) on r_*≤r≤T. The boundary fluxes are bounded by C B² using (4) and enlarging r_* to a suitable multiple of 1+M. The radial derivative of this test equals h'ρ/(Hr), while its transverse-to-ω gradient has size ≤h'/H. If H≥4/λ, the tangential term is absorbed by half the positive radial term on the support of h'. The radial flux error is absorbed by Young with remainder C∫ F_r/r≤C B², using (4). Thus
              ∫_{r≥r_*, H≤ρ≤2H} S/r ≤ C B².                            (5)
This follows on sending T to infinity. Here and below constants in (4),(5) may be taken absolute when λ=c/(1+M) and r_*≥C(1+M). The tangential vector E for u has square bounded by S/(λr)². For the radial part, the component from w_l'−i w_l in (2) costs at most C(1+M)²B in the norm with squared weight r dx, by integration of r/r⁴. The derivative of 1/r costs at most C B/k by (5), since its square is |u|²/(kr)². This proves (1) for u, increasing P₀ if needed.

Step 4. Write J_U=Im(Ū ∇U)/k, B_0=Im(p̄ s)=Im(p̄ U). By 12d29493436ebd7c, on W away from cl I one can integrate J_U·∇φ to zero, and integrate gradients of B_0 by parts with no boundary terms. This follows by local H¹ zero extension of U off W and weak testing, and applies to our tests using a harmless outer cutoff beyond the bounded W. For any such real φ put a=ω·∇φ, b=d·∇φ. Exact expansion gives
 J_U·∇φ = b|U|²+(a−b)|s|²+Im(s̄ E·∇φ)+∇B_0·∇φ/k.                  (6)
In particular only a quadratic scattered-wave error remains outside the divergence term.

Fix R≥P≥P₀. Choose h_1(u) smooth zero for u≤1/2, with nondecreasing derivative ranging from 0 to 1 and equal to 1 for u≥3/4. Then 0≤h_1≤u h_1' for u>0 and h_1≥u/4 on u≥1. Set
  D=(R²+ρ²)^{1/2},    q=ρ/P,    v=z/D,    G(v)=1+ε arctan v,
  φ=P² h_1(q) G(v)
with fixed sufficiently small ε>0. Then b=P² h_1 G'/D≥0, and
  a−b=P²/r [ q h_1' G + h_1 G'(v R²/D²−r/D)] ≥ c P² q h_1'/r ,
since r/D≤1+|v| and G'=ε/(1+v²). On the target ρ≥P, r≤R, both b and a−b are ≥c P²/R. We also have
                 |∇φ|≤C P h_1',      |Δφ|≤C.
Indeed |∇v|≤C(1+|v|)/D and |∇²v|≤C(1+|v|)/D², so the first two derivatives of G(v) cost C/D and C/D². For the radial factor use q≥1/2 on the support, h_1≤q and bounded first and second derivatives. The cutoff away from the axis ensures smoothness.

Pair (6) on W. By Young the scattered error is absorbed into half the (a−b)|s|² term up to
               C ∫_{ρ≥P/2} (P/ρ) r |E|² dx ≤ C ,
using (1) and a dyadic sum in ρ. The zero coefficients cause no division since ∇φ=0 there. The remaining divergence term costs at most
   (C/k) ∫_{W∩{ρ≥P/2}} |s| dx ≤ C
by the volume and confinement of Step 1 and the sphere L² bound. Consequently the integral on W of b|U|²+(a−b)|s|² is ≤C. Use the target coefficient bounds and 1=|U−s|²≤2(|U|²+|s|²) to conclude. For the final assertion sum the main estimate on dyadic shells 2^j R≤r≤2^{j+1}R with transverse threshold δ 2^j R.
