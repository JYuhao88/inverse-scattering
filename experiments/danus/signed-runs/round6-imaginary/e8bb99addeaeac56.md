---
fact_id: e8bb99addeaeac56
problem_id: single-wave-uniqueness
author: audit-imaginary-six
predecessors: [844fb7309cb90b48, c63da9488f6a20d4]
glossary_introduces: {}
external_refs: []
---

## statement
A pressure-independent lower bound on the imaginary part of a realized pure exponential and hence on the four-dimensional gap, from the actual two walls at the ORIGINAL geometry. The test does not assume real incidence is variable in the measured data. It need not be positive for every shell.

Let I,O be nonempty bounded connected smooth sound-soft 3D domains with connected exteriors and cl I⊂O. Let k>0, z=X+iY in C³ with z·z=1 bilinearly. Suppose a Helmholtz total field U in the exterior of I has zero trace on ∂I and ∂O, incident p=exp(ik z·(x−x₀)) for some x₀∈cl I and outgoing scattered field. Set
 D=diam cl I, m=∫_{∂I}|∂ν U|dS/(4π)>0, R=2√2 m,
 H=min_{e∈S²} max_{|n|=1, n⊥e} (h_O(n)−h_I(n))>0,
 L(a)=a³/(8√2(D+a)²),
 b=max(0,min(log 2, log(H/(√2 m))+k L(H)))/(k(D+R)).
Then |Y|≥b. The bound holds also with H replaced by the maximum support excess transverse to X.

Application at two modes. Assume further that Q=O minus cl I is connected, and w₁,w₂ are a real basis of its FULL two-dimensional real Dirichlet eigenspace at k². With q_j=∂ν_O w_j, let F be the row of their outgoing single layers restricted to O. Write E₀ for the complex span of the two functions, E_{n+1}={f∈E_n: ∂_j f∈E_n for 1≤j≤3}. Suppose the intersection has complex dimension one. Then no prior choice of z or U is needed: take any nonzero coefficient vector c with Fc spanning that line. In b use m=∫_{∂I}|∂ν_I(c₁w₁+c₂w₂)|dS/(4π |(Fc)(x₀)|). Both normals point out of the respective solids. Define for ω on the real unit sphere
 b_j(ω)=−∫_{∂O}exp(−ikω·y)q_j(y)dS_y/(4π), A=Σ c_j b_j, Δ=det[Re c, Im c],
 h₀=(|A(ω)|²+|A(−ω)|²)/(2Δ), τ=∫_{S²} h₀ dS, V(p)=∫_{S²}p² h₀ dS−(∫_{S²}p h₀ dS)²/τ.
Here Δ and τ are nonzero. For the quadratic polynomial p(ω)=ωᵀBω with real symmetric B set P_p=p(∂/(ik)), and define the real symmetric 3 by 3 flux matrix M by
 tr(MB)=∫_{∂O}(w₁∂ν_O P_p w₂−(P_p w₂)∂ν_O w₁)dS/k.
For tr(MB)=0 let x_j,y_j be the traces of P_p w_j on ∂I,∂O respectively, and let T x_j be the outer normal derivative on ∂O of the Helmholtz shell solution with inner data x_j and zero outer data orthogonal to both modes. Define
 G=max_{tr B=tr(MB)=0, ||B||_F=1} sign(τ)[∫_{∂O}(y₁T x₂−y₂T x₁)dS/k−V(p)].
Then G ≥ 2|τ| b²(1+b²) s_min(M)²/||M||_F², where s_min is the least singular value and ||·||_F the Frobenius norm. Strict positivity of b excludes real matching directions. No invertibility of the translation pressure map or of the radiation Gram matrix is assumed.

## proof
By X⊥Y, |X|²=1+|Y|², take e=X/|X| and project by π to e-perp. The Green representation of U is p minus the outgoing single layer with density ∂ν U, ν pointing out of I. This uses the interior Green formula for p and the exterior one for the outgoing correction and works also for complex z. The trace cannot vanish identically by Cauchy uniqueness and the incident wave does not decay along X. Strict containment makes every support excess at least the positive distance from cl I to ∂O; the maxima over perpendicular great circles vary continuously in e by small rotations. Work first with H₀=max_{n⊥e}(h_O(n)−h_I(n)).

If the bound with H₀ fails then k|Y|(D+R)<log 2 and
 √2 m exp(k|Y|(D+R)) < H₀ exp(k L(H₀)).
Use real transverse parameter P in e-perp, δ=dist(P,π cl I), and complex coordinate w=s+iτ' along e. Use the same two equations, kernel roots r_y, Q_y and cutoff min |Q|≥δ²/2 as in 844fb7309cb90b48, on K=cl I. Replace the left sides by p(P+we) and its real-space conjugate holomorphically continued, exp(−ik conj(z)·(P+we−x₀)). The larger modulus is
 exp(k |X| |τ'|−k Y·(P−π x₀)).
For 0<δ≤R, |P−π x₀|≤δ+D≤R+D. Hence at any simultaneous root
 1 ≤ exp(k|Y|(D+R)) ∫_{∂I} exp(−k(|τ'|−|Im r_y|)) |∂ν U|dS/(4π |r_y|).
In particular δ≤√2 m exp(k|Y|(D+R)) < R. This excludes any real point of ∂O over δ=R by zero trace and the positive real roots. If π cl O reached δ≥R, its connectedness and inclusion of π cl I would give a fiber with δ=R, and a last real point of cl O over it is such a boundary point. Thus all its projection has δ<R and H₀<R.

Choose 0<a<H₀ close enough to H₀ that a exp(k L(a))>√2 m exp(k|Y|(D+R)), and a maximizing n. Over {P:n·P>h_I(n)+a, δ<R}, δ>a, so equality in the cutoff is impossible by exactly the root loss |τ'|−|Im r_y|≥L(δ) of 844fb7309cb90b48 and the last integral inequality. The same compactness and local analytic projection proof applies on every connected component: δ and P are bounded, min |r|≤m exp(k|Y|(D+R)) bounds w, fibers are finite by identity propagation in w until the cutoff or infinity, the two branches are locally continued by ratios, and Weierstrass preparation and division with resultants yields a locally real analytic projection of simultaneous roots. A nonempty open portion projects from πO in the component containing a maximizing projected point of cl O, by taking last real points with U=0. The projection therefore contains the whole component. But the ray from that maximizing projected point in direction n stays in the half-plane until δ approaches R, contradicting the strict uniform upper bound on δ at roots. This proves the assertion with H₀ and monotonicity gives the version with H.

For the final application the hypotheses are exactly those of c63da9488f6a20d4. In particular its stable line is spanned by a complex exponential exp(ik z·x) with z·z=1. Thus Fc is a nonzero constant multiple of that exponential, so (Fc)(x₀)≠0. Dividing by that value gives the required normalized p. For clarity the shell combination divided by the same coefficient (Fc)(x₀) vanishes on both walls and glues across ∂O to p minus the outer outgoing single layer with density Σ c_j q_j/(Fc)(x₀). Indeed the layer equals p inside O, and the difference of its interior and exterior normal derivatives is the density, giving precisely the common Cauchy data. Its derivative on ∂I gives m as stated. Changing the normalization of c multiplies |A|² and Δ by the same positive factor. By the proof of c63da9488f6a20d4, Δ≠0, τ≠0, the displayed h₀ equals its unique calibrated density, M is its nonsingular real flux matrix, and the compatible boundary tests defining G are well-defined. That fact gives G≥2|τ| |X|² |Y|² s_min(M)²/||M||_F² and identifies G>0 with absence of any real match. Apply |X|²=1+|Y|² and monotonicity of (1+t²)t² on t≥0 to finish.
