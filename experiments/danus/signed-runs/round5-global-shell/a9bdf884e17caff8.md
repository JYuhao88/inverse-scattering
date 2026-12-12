---
fact_id: a9bdf884e17caff8
problem_id: single-wave-uniqueness
author: round5-global-shell
predecessors: [831442af63c6e3d1, 5220e87a5b7dba30]
glossary_introduces: {}
external_refs: []
---

## statement
Quantitative isolation of the eightfold spherical shell under perturbations of the entire inner wall.

Take t=2π, b=a+t, u=ab with a>0 the unique solution of 6u²+45u+225−15t²=0. On the reference shell Q={a<|x|<b} the full Dirichlet multiplicity at frequency k=1 is eight. For any real smooth h on S² set Q_h={x=rω : a−h(ω)<r<b}. There exist ε,c>0 such that if ∥h∥_{H^{19}(S²)}<ε then the eight Dirichlet eigenvalues λ_j(h) in the isolated cluster continuing the level 1 satisfy
       max_j |λ_j(h)−1|  ≥  c ∥h∥_{H^{-1/2}(S²)}² .
In particular the reference shell is isolated among all nearby smooth inner-wall perturbations preserving full multiplicity eight at this fixed frequency and keeping the outer sphere fixed. No support restriction is placed on h. At this isolated shell the odd pressure matrices of 5220e87a5b7dba30 span a subspace of dimension at most seven in Sym₈. This strengthens the small-cap obstruction of 831442af63c6e3d1. It does not assert isolation if the frequency or outer wall varies, or any equality of scattering data.

## proof
1. This is the seed of 831442af63c6e3d1 scaled so k=1. We first give radial formulas. For spherical degree l the radial factor times radius obeys L_l=−∂_r²+l(l+1)/r² on (a,b). Write
 x j_l(x)=A_l(x)sin x+B_l(x)cos x,
 x y_l(x)=−A_l(x)cos x+B_l(x)sin x,
 v_l=(A_l,B_l)
for spherical Bessel functions. The first rows, also verified by substitution and the three-term recurrence, are
 v₀=(1,0), v₁=(1/x,−1), v₂=(3/x²−1,−3/x), v₃=(15/x³−6/x,1−15/x²).
As b−a=t, the Dirichlet determinant at k=1 multiplied by ab is
 ab[j_l(a)y_l(b)−y_l(a)j_l(b)]=det(v_l(a),v_l(b)).
For l=3 this equals t(15t²−45u−225−6u²)/u³, zero by definition. The degree-zero second level is 1. The degree-three second level exceeds 1 by comparison with degree zero, so its hit at 1 is the first. Strict monotonicity in l at every radial index rules out all other levels. This gives full multiplicity 1+7. There is one positive root in a since the defining left side increases from negative to positive. Substitution at .70 and .71 using 6.28<t<6.29 gives
 .70<a<.71,    4<u<5,    a/b<1/9.

Use real orthonormal shell modes w_0,...,w_7 adapted to degree 0 and 3. Following 831442af63c6e3d1 use the shell outward normal, pointing radially inward on Σ={|x|=a}. The vector of inner normal derivatives is r_*=(ρ₀,ρ₃Y₁,...,ρ₃Y₇)^T with nonzero constants by radial uniqueness. The Y_i are real degree-three harmonics, commonly scaled from an orthonormal basis to satisfy ΣY_i²=1. Then S=diag(−ρ₀^{−2},ρ₃^{−2}I₇) satisfies r_*^T S r_*=0.

2. Let V be the shell eigenspace. For inner data g use the reduced lifting Rg with inner value g, outer value 0, Rg perpendicular to V, (−Δ−1)Rg in V. Existence and uniqueness follow by trace lifting, correcting on V^⊥ by the reduced Dirichlet inverse and removing the V component as in 831442af63c6e3d1. Let N g=∂_n Rg on Σ, and write ν_l for its scalar action on angular degree l. For l different from 0,3 the lift in that degree has zero Helmholtz source by separation. The inner outward derivative is minus radial differentiation. For l=1,2 the radial factor of the lift is proportional to j_l(r)y_l(b)−y_l(r)j_l(b), normalized to be one at a. The derivative recurrence j_l'=j_{l−1}−(l+1)j_l/r, also valid for y_l, gives
 ν_l=(l+1)/a−det(v_{l−1}(a),v_l(b))/det(v_l(a),v_l(b)).
Thus
 ν₁=2/a−u/t < 2/a,     ν₂=3/a−(u²+3at)/(3t(u+3)) > 3/a−.30 .
The last strict inequality follows from the elementary bounds of step 1.

For l≥4 put δ_l=l(l+1)−12. On zero Dirichlet data the form inequality
 L_l−1 = L₃−1+δ_l/r² ≥ δ_l/r²
holds since L₃ has first eigenvalue 1. Let z_i solve L_l z_i=i z_i with z_i(a)=1,z_i(b)=0 for integers i=0,1. Then ν_l=1/a−z₁'(a), as z₁ is r/a times the radial Helmholtz factor. The static function is
 z₀(r)=[(a/r)^l−(a/b)^{2l+1}(r/a)^{l+1}]/[1−(a/b)^{2l+1}],
and 0≤z₀≤(a/r)^l. With G_l the zero-Dirichlet inverse of L_l−1, z₁−z₀=G_l z₀. The radial Green identity gives
 ν_l=1/a−z₀'(a)−∫_a^b z₀ z₁ dr
    =(l+1)/a+E_l−∫_a^b z₀² dr−⟨z₀,G_l z₀⟩,
 E_l=(2l+1)(a/b)^{2l+1}/[a(1−(a/b)^{2l+1})].
Applying the form inequality to G_l z₀ and using weighted Cauchy-Schwarz yields
 0≤⟨z₀,G_l z₀⟩≤δ_l^{-1}∫ r² z₀² dr≤a³/[δ_l(2l−3)].
Also ∫z₀²≤a/(2l−1) and a²(2l−1)/(δ_l(2l−3))≤.71²·7/40<.1. Consequently
 (l+1)/a−1.1a/(2l−1) ≤ ν_l ≤ (l+1)/a+E_l    for every l≥4.
For l≥5 we have a(2l+1)E_l≤(2l+1)²/(9^{2l+1}−1)≤121/(9^{11}−1)<.01.

3. On smooth functions put Kf=Σ_{j=1}^7 Y_j N(Y_j f)−Nf. We show
 ⟨h,Kh⟩_{S²} ≥ (4a)^{-1}∥h∥_{H^{-1/2}}²  whenever ∫_Σ h r_* r_*^T=0.       (*)
Sobolev squared norms use (1+l(l+1))^s weights. The inner trace products span exactly angular degrees 0,2,3,4,6. Indeed degrees 0 and 3 occur by the constant trace, and the other products are even of degree at most six. The squares of all zonal degree-three harmonics P₃(e·ω) belong to the span. The Legendre identity
 P₃²=P₀/7+4P₂/21+18P₄/77+100P₆/231
and the spherical harmonic addition formula, integrating in e against harmonics of degrees 2,4,6, recover those whole degree spaces. Thus the first-order constraint leaves exactly degrees 1,5 and all l≥7.

K commutes with rotations by the orthogonal transformation law of the Y_j and rotation invariance of N, so it preserves degrees. For a real unit L² harmonic f of degree l write p_s=Σ_j∥Π_s(Y_j f)∥² where Π_s projects to spherical degree s. These nonnegative weights sum to one. Only |l−3|≤s≤l+3 with s≡l+3 mod 2 can occur, by polynomial degree applied to each pair of the three factors in the triple integral, and parity. On the unit sphere ΣY_j∇Y_j=0 and Σ|∇Y_j|²=12 from the constant sum of squares. Therefore
 Σ s(s+1)p_s=Σ_j∥∇(Y_j f)∥²=l(l+1)+12,
 Σ(s−l)p_s=(12−Σ(s−l)²p_s)/(2l+1)≥3/(2l+1).
Moreover ⟨f,Kf⟩=Σp_sν_s−ν_l. In the allowed degrees no s is 0 or 3.
For l=1, only s=2,4 occur, and step 2 gives ⟨f,Kf⟩≥1/a−.30. For l=5, only s=2,4,6,8 occur and ν_s≥(s+1)/a−.30. Hence
 a(2l+1)⟨f,Kf⟩≥3−.30·11a−.01>1/2.
For l≥7 we have s≥l−3≥4 and
 a(2l+1)⟨f,Kf⟩≥3−1.1a²(2l+1)/(2l−7)−.01≥3−1.1·.71²·15/7−.01>1.
Together these imply ⟨f,Kf⟩≥1/[2a(2l+1)] in all allowed degrees. Since 2l+1≤2√(1+l(l+1)), summing over the orthogonal degrees proves (*). Smooth harmonic expansions converge in all fixed Sobolev norms.

4. Use the real symmetric cluster matrix T(h) of 831442af63c6e3d1, here at k=1. Its construction and variation formulas work without support restrictions: the radial collar change r↦r−χ(r)h(ω) with χ one near a and zero near b gives, after unitary pullback, operators analytic in small C⁴ heights from H²∩H¹₀ to L². The resolvent on a fixed contour around 1 and the spectral projection are analytic by the Neumann series. Project and orthonormalize the reference basis. T(h) in this basis is analytic near zero with T(0)=I, and E=∥T(h)−I∥_op is precisely the maximum cluster displacement. Along smooth height lines the pulled-back basis has the required spatial regularity by elliptic estimates.

Recall the variations. On the straight line of height τh, physical eigencluster functions satisfy −Δw=T w. Their first derivatives at zero have inner values −h r_* and outer zero, so T'[h]=−∫_Σ h r_* r_*^T by Green. On the first-order kernel the first derivatives equal −R(hr_*) up to terms in V. The second derivatives satisfy (−Δ−1)w''=T''[h,h]w with outer zero and inner values −2h∂_n w'+(div_Σ n)h² r_* by differentiating the zero boundary data twice. Pair with the original modes and contract with S. The curvature term vanishes pointwise by r_*^T S r_*=0, and the V contributions from w' vanish by the first-order kernel condition. This gives
 tr(S T''[h,h])=2a² ⟨h,K h⟩_{S²}
on that kernel, without any assumption of a tuned curve.

5. Let d=∥h∥_{C⁴}. Then E=O(d), ∥T'[h]∥≤E+C d². Choose a fixed linear right inverse J on the image of T' on smooth functions, with values in a fixed finite span of smooth preimages of a basis. Put h₀=h−J(T'[h]), giving T'[h₀]=0, ∥h−h₀∥_{C⁴}≤C(E+d²) and ∥h₀∥_{C⁴}≤C d. In the second-order Taylor formula for tr(S(T(h)−I)), the first variation vanishes for every h. Replacing the quadratic term's arguments by h₀ costs O(dE+d³) by bounded bilinearity in C⁴. Using (*) and step 4, and |tr(S(T(h)−I))|≤C E, gives
 ∥h₀∥_{H^{-1/2}}²≤C(E+d³),     ∥h∥_{H^{-1/2}}²≤C'(E+d³)
since the correction squared is O(E²+d⁴). Finally on S², H⁶ embeds into C⁴ and
 d³≤C∥h∥_{H⁶}³≤C∥h∥_{H^{-1/2}}²∥h∥_{H^{19}}
by interpolation. Taking ε sufficiently small absorbs the cubic term and proves the stated uniform estimate.

Odd differential polynomials reverse parity under central inversion and shell normal derivatives preserve the original modal parities. Thus both same-parity diagonal blocks vanish. Symmetry of the pressure matrices from 5220e87a5b7dba30 leaves only a 1-by-7 block and its transpose, proving the last assertion.
