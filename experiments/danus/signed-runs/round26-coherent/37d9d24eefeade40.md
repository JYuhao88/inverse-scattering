---
fact_id: 37d9d24eefeade40
problem_id: single-wave-uniqueness
author: audit-coherent-twentysix
predecessors: [d5caf61756e49900]
glossary_introduces: {}
external_refs: []
---

## statement
Coherent sums of two translations of one fixed spherical harmonic degree: angular dichotomy and two-wall singular values. For N≥1 let H_N be the COMPLEX space of spherical harmonics of exact degree N on S² (equivalently homogeneous harmonic polynomials of degree N), with area L² norm. For any real analytic complex function A on S² put A#(ω)=overline{A(−ω)}. Suppose A,A# are linearly independent over the constants. Set
 M_N(p,q)=p A+q A#,   (p,q)∈H_N⊕H_N,     K_N=ker M_N.
Exactly one of the following alternatives holds.

(a) K_N=0 for every sufficiently large N.
(b) In some real orthonormal frame with polar coordinates θ,φ there exist an integer m≥1, a constant complex invertible 2 by 2 matrix S, and a nonzero real analytic complex function H on 0<θ<π, periodic in φ, such that
 (A,A#)=(H exp(imφ), H exp(−imφ)) S.
In this case K_N has dimension zero for N<m and exactly one for every N≥m. In the transformed input pair S(p,q)^t it is spanned by (Y_N^{−m},−Y_N^m), using L² normalized harmonics with the SAME real latitudinal factor for the two signs. At both poles A vanishes.

In both alternatives for sufficiently large N,
 ||M_N(p,q)||₂ ≥ exp(−C N) dist((p,q),K_N).                        (1)
The exceptional angular case is possible abstractly even for an entire amplitude of exponential type on ω·ω=1 having no nonzero polynomial first-order angular relation.

Physical consequence. Fix bounded nonempty connected smooth sound-soft obstacles I,O in R³ with connected exteriors, cl I⊂O, connected shell Q=O∖cl I and FULL real shell Dirichlet multiplicity exactly two at k². Use k>0 and a single real unit d, and assume their full complex scattered far fields coincide for exp(ik d·x), homogeneous total Dirichlet data and outgoing Sommerfeld corrections. Write U for the inner total field, A for its scattered amplitude in the exp(ikr)/r convention. Assume its A,A# are independent (equivalently the real two-mode radiation Gram on this shell is positive definite). Write T=∇/(ik), γ for the two wall Dirichlet traces in the direct sum L² area norm. Define
 L_N(p,q)=γ[p(T)U+q(T)bar U],       (p,q)∈H_N⊕H_N.
Then for all sufficiently large N,
 ||L_N(p,q)|| ≥ N! exp(−C N) dist((p,q),K_N).                      (2)
The trace map itself has zero kernel for every N≥1. In (a) every singular value is at least N! exp(−C N) eventually. In (b) at least 4N+1 of the 4N+2 singular values satisfy this lower bound. The smallest s_N satisfies for all sufficiently large N
 C^{−N}/N! ≤ s_N,    c |Y_N^m(d)|−C^N/N! ≤ s_N ≤ C |Y_N^m(d)|+C^N/N!,
 c ≤ s_N+s_{N+1} ≤ C .
Here and throughout c,C>0 may change and depend on fixed data only. The singular value estimates persist under replacement of U,bar U by ANY fixed real shell basis, with K_N transformed by the corresponding fixed change of coordinates in (2). Without the Gram assumption, if a nonzero real mode has zero radiation, there is a subspace of dimension 2N+1 on which the norm of L_N is at most C sqrt(N), and within it one of dimension at least 2N on which it is at most C^N/N!. No realization of an exceptional matched pair is asserted.

## proof
1. Local estimates for exact degree. On each nonempty fixed open patch D of the sphere,
 ||p||_{L²(D)} ≥ exp(−C_D N) ||p||₂,    p∈H_N.                    (3)
Indeed take a cap with its double inside D. The restriction to every great circle through its center is a trigonometric polynomial of degree ≤N. Multiplying by exp(iNt) on the circle gives an ordinary polynomial in exp(it) of degree ≤2N. Interpolate at 2N+1 equally spaced parameters on a fixed arc in the cap of length <π. The chord distances are bounded below by c|i−j|/N. Thus the supremum on the circle is bounded by the cap supremum times (C N)^{2N} Σ_{j=0}^{2N}1/(j!(2N−j)!)≤exp(C'N). All points can be reached on such circles. For an L² normalized harmonic the addition formula gives sup norm ≤sqrt((2N+1)/(4π)). Also every fixed order of derivatives on a compact subchart is bounded by a fixed polynomial in N times the L² norm: rotation fields span tangent spaces locally, preserve H_N, and each has L² operator norm ≤sqrt(N(N+1)) by the sphere energy identity, so iterate and apply the same sup bound. A cap of radius exp(−C''N) about a point of large modulus in the smaller cap now proves (3), increasing constants if necessary.

Write e=M_N(p,q), normalizing ||(p,q)||=1. If |A(ω)|²−|A(−ω)|² is nonzero somewhere, use e(ω), (−1)^N e(−ω) as two equations for p,q on a fixed patch. The determinant is precisely that difference. This proves (a) and (1) by (3).

2. Local differential elimination. Assume the two moduli agree everywhere. Off the common zeros the ratio A/A# has modulus one and is even. Independence and analyticity give a patch where both are nonzero and the ratio is exp(2iψ) with real analytic ψ and dψ≠0. All operations below may shrink this patch. Set λ=N(N+1), u=exp(iψ)p, so q=−exp(iψ)u+e/A#. Call an error any fixed finite linear combination of derivatives of e with smooth fixed coefficients polynomial in λ. These errors are closed under differentiation and fixed smooth multipliers. From (Δ+λ)p=(Δ+λ)q=0 for the unit sphere Laplacian, conjugating by the opposite phases and adding and subtracting gives, up to such errors,
  2∇ψ·∇u+(Δψ)u=0,    (Δ+λ−|∇ψ|²)u=0.
Use orthogonal local coordinates s=ψ and t constant on the integral curves of ∇ψ, obtained by flowing a transverse arc, with metric σ² ds²+τ² dt² for positive σ,τ. Write u=sqrt(σ/τ) F. The transport equation becomes F_s=error. The second equation, removing derivatives involving s with this first identity and multiplying to make the coefficient of F_tt one, gives
 F_tt+B F_t+(λ τ²+C)F=error,                                   (4)
with fixed real smooth B,C. Indeed Δ=(στ)^{-1}[∂s(τ/σ ∂s)+∂t(σ/τ ∂t)]; in particular the displayed substitution follows directly from 2u_s+∂s log(τ/σ)u=error.

Put h=(τ²)_s, l=B_s, v=C_s, M=λ h+v. Differentiate (4) in s and then the resulting identity in t. Eliminating F_tt gives two rows on (F,F_t) equal to errors:
 (M,l),       (M_t−l(λτ²+C),  M+l_t−l B).
Their determinant is
 Δ₀=M²+M(l_t−l B)−l M_t+l²(λτ²+C).
If h does not vanish identically, its leading term λ² h² dominates on a smaller fixed patch. If h≡0 and l is nonzero somewhere, the leading term there is λ l² τ². Finally if h=l=0 and v is nonzero somewhere, Δ₀=v². In each case choose a fixed smaller patch where Δ₀≥c>0 for all large N. Since Δ₀F is an error, test against a fixed nonnegative cutoff supported there, equal to one on a still smaller open cap, times bar F. Integrate derivatives off e. All coefficients and cutoff derivatives are bounded on the support except for fixed polynomial powers of λ, and the same polynomial control holds for each needed fixed derivative of F by Step 1. Thus on the smaller cap
 ||p||_{L²(cap)}² ≤ C (1+N)^J ||e||₂ .
The same bound holds for q up to constants by q=−exp(iψ)u+e/A#, since e has bounded L² norm. Equation (3) proves (a) and (1) here. In particular no regularity assumption on a sequence of normalized nearly cancelling pairs was used.

3. Classification in the remaining case h=l=v=0 throughout the patch. Reparametrize t by arc length, since τ is independent of s. The vanishing of B_s,C_s is preserved under this change: reparametrization of (4) only changes coefficients by t-dependent operations, and the replacement of F required by the new sqrt(σ/τ) factor is also multiplication by a t-dependent function. Now τ=1 and B=2∂t log σ. Hence σ=a(s)b(t) with a,b positive. For metric dt²+σ² ds² the Gaussian curvature is −σ_tt/σ (by the Christoffel formula); on the unit sphere it is one. Consequently b''+b=0. After translating t and absorbing a positive constant into a, write t=θ and b=sin θ, 0<θ<π, and set dφ=a(s)ds. These are ordinary local polar coordinates after an orthogonal frame change: the local isometry to the standard sphere determined by the metric agrees with an orthogonal map matching one orthonormal frame and base point, since both preserve geodesics with given initial data.

In these coordinates p=sqrt(sin θ) Z(φ) F with Z=sqrt(a(s)) exp(−is), s=s(φ). The quantity Im(bar Z Z') is −1. Therefore Z''/Z is real. Substitution into (Δ+λ)p=0 and removal of F_φ derivatives yields (4) with C equal to a function of θ plus (Z''/Z)/sin²θ: apply ∂θ²+cot θ ∂θ+(sin θ)^{-2}∂φ² to the product. This is the same C as in (4) since their difference before removing s derivatives comes solely from the first transport equation, which is exactly a multiple of F_s. Thus C_s=0 forces Z''/Z to be a real constant. Extend Z and bar Z as solutions on the whole real φ-line; their Wronskian is nonzero constant, hence neither vanishes there. On this patch
 A Z=A# bar Z .
This identity extends by real analyticity to the connected covering cylinder 0<θ<π, φ∈R. It is an identity of products and makes no division at possible zeros. The even ratio on the original nonzero patch and its antipode now gives bar Z/Z periodic with period π, first on an interval and then on the whole line. Translation by π on the two-dimensional complex solution space acts by a constant invertible matrix on the column (Z,bar Z). It fixes infinitely many projective points because the Wronskian is nonzero and the ratio is π-periodic. Hence the matrix is scalar. For a real constant c₀ in Z''=c₀Z, the translation is not scalar if c₀>0 (distinct real exponential multipliers) or c₀=0 (a nontrivial shear). For c₀<0 this requires sqrt(−c₀)=m a positive integer. Thus Z,bar Z are invertible constant linear combinations of exp(±imφ), and taking H=A/bar Z=A#/Z gives (b). At either pole, continuity of A,A# and the nonconstant ratio bar Z/Z along the different meridians force both values to be zero.

4. Exact exceptional kernel and estimate away from it. Make the invertible constant change of pair by S, keeping the letters p,q for the new pair; norms and distances to corresponding subspaces are comparable. Choose a fixed polar patch away from the poles where |H| is bounded below. There e divided by a nonvanishing fixed factor is
 e₀=exp(2imφ)p+q .
The identities
 sin²θ exp(−2imφ)(Δ+λ)e₀=4im(∂φ+im)p,
 sin²θ exp(2imφ)(Δ+λ)(exp(−2imφ)e₀)=−4im(∂φ−im)q
hold on that patch. For e=0 the right sides vanish globally by analyticity. On H_N, ∂φ has simple eigenvalues ij for −N≤j≤N, by the usual spherical harmonics. This proves the stated kernel dimensions and vector, using the equal real latitude factor for Y_N^m,Y_N^{−m}. Conversely that vector cancels on the cylinder and hence everywhere.

Quantitatively test each identity with a compact nonnegative cutoff on the patch times the conjugate of the right hand side, integrating by parts. As in Step 2 the squared local norms of (∂φ+im)p,(∂φ−im)q on a fixed smaller cap are bounded by C(1+N)^J||e||₂. These are harmonics of the same degree, so (3) and the unit gap of the nonzero azimuthal frequencies imply that p,q differ from αY_N^{−m}, βY_N^m respectively by at most exp(CN)||e||₂^{1/2} for N≥m. Reinserting into e₀ on the patch gives |α+β|≤exp(C'N)||e||₂^{1/2} by (3) again. Thus a unit pair perpendicular to the kernel has ||e||₂≥exp(−C''N). Apply this to the normalized orthogonal remainder of any pair to get (1), including the original coordinates by norm equivalence.

For an abstract example take A(ω)=(ω₁+iω₂)^m Σ_{j=1}³ exp(−ik y_j·ω), with three noncollinear real points y_j and k>0. It gives (b), since the sum is fixed by # and H is that sum times sin^m θ. It has no nonzero identity (V·∇+g)A=0 with polynomial tangent V and scalar g on the sphere. Indeed the three exponentials are linearly independent over the rational functions of the complex sphere. On the dense chart
 ω₁=a+(1−a²)u,  iω₂=−a+(1+a²)u,  ω₃=1−2au
restrict to a generic fixed a. The exponentials have distinct linear rates in u since the coefficient vectors (1−a²,−i(1+a²),−2a) span C³ as a varies. After clearing denominators, linear independence follows by going to infinity on a complex ray separating their growth rates. The chart is birational by u=(ω₁+iω₂)/2 and a=(1−ω₃)/(2u) generically. An identity holding on the real sphere extends by holomorphic uniqueness. Subtracting the resulting coefficient equations gives V·(y_i−y_j)=0, so V is proportional to a fixed nonzero normal to their plane. Tangency on an open set forces V=0 and then g=0. This is not asserted to be a sound-soft example.

5. Transfer to the physical traces. Use d5caf61756e49900 in its exact setting. With the shell moment
 B_F(ω)=∫_Σ[e^{−ikω·y}∂ν F−F∂ν e^{−ikω·y}]dS_y
on a fixed separating inner parallel surface of the outer wall, B_U=−4πA and B_{bar U}=−4π A#. For real shell modes the moments have antipodal conjugacy, hence their Hermitian Gram is real; nondegeneracy is equivalent to independence above by the invertible basis change to U,bar U. For W=p(T)U+q(T)bar U project off the full shell eigenspace as W₀=W−aU−b bar U. Write g=||γ W||, δ=dist((p,q),K_N). We have
 B_W=−4π M_N(p,q)=B_{W₀}+aB_U+bB_{bar U},    ||W₀||_{C¹(Σ)}≤C g .
Consequently ||B_W||₂≤Cδ by subtracting the angular kernel and ||a B_U+bB_{bar U}||₂≤C(δ+g). Its coefficients obey |a|+|b|≤C(δ+g) by independence.

Let l=ceil(L N/log(N+2)), L a sufficiently large fixed constant. Use N large enough that l<N−1. As in d5caf61756e49900, the fixed densities B_U,B_{bar U} admit uniform spherical polynomial approximation to degree l with error C₀^l/l!, by Taylor expansion of the exponential on the bounded surface including its normal derivative. Remove K_N and approximate just these densities in B_W. Products of an exact degree N harmonic with a polynomial of degree ≤l have no degrees below N−l by orthogonality. Hence by (1), enlarging L so C₀^l/l!=exp(−L N+o(N)) is negligible,
 ||Π_{≥N−l} B_W||₂ ≥ exp(−C₁ N) δ .
Conversely Taylor expansion through degree N−l−1 for B_{W₀},B_U,B_{bar U} and the above bounds show that this is at most
 (C₂^N/N!)(g+δ),
since N!/(N−l−1)!≤N^{l+1}≤exp(C₃ N). Absorption gives (2). By min-max this bounds all singular values except at most dim K_N from below as stated. The pure translation lower bound (i) in d5caf61756e49900 gives the remaining factorial reciprocal lower bound and injectivity since N≥1.

6. The one exceptional value. On a fixed small closed ball inside I, apply the outgoing layer C_+ of the proof of d5caf61756e49900 to W₀. We obtain
 C_+W₀=(p(d)−a)e^{ikd·x}+(q(−d)−b)e^{−ikd·x}
         +[ik/(8π²)] H[(q−b)B_{bar U}],
where H denotes here the Herglotz integral with area measure. The left side has ball norm ≤C g. For unit input, H[q B_{bar U}] is bounded there, also on both compact walls, by C^N/N!: expand the fixed density times exp(ikω·x) through degree N−1 and use orthogonality. By (2), δ≤C^N g/N!, hence |a|+|b|≤Cg. Independence of the two plane waves on the ball yields
 |p(d)|+|q(−d)| ≤ C g + C^N/N!.
For a unit vector of K_N the left side is comparable to |Y_N^m(d)|, by the fixed invertible matrix, parity and equal latitude factors. For this same kernel vector, W itself equals the sum of its two plane terms and [ik/(8π²)]H[q B_{bar U}] throughout the shell. Indeed B_W=0, so the layer C_+W on the outside of Σ is zero by Rellich, and between two parallel surfaces the difference of their layers equals W. The outer surface interior formula therefore gives this entire field on an annulus, hence on Q, as in Step 5 of the predecessor. This yields the asserted upper bound on s_N. Conversely any unit input differs from some unit kernel vector by at most 2δ, by normalizing the orthogonal projection (choose any such vector if it is zero). Point evaluation on H_N costs O(sqrt(N)), so its error is ≤C^N g/N!. The last displayed plane estimate now gives the claimed lower bound involving |Y_N^m(d)|.

The optical identity 4π Im A(d)=k∫|A|², obtained by Green flux for the incident plus outgoing total, gives A(d)≠0. Thus d is not a pole. To see the consecutive-degree assertion without assuming a uniform lower bound at any individual degree, put x=cos θ_d in (−1,1). With the usual common real associated Legendre normalization, r_N=Y_N^m(d) satisfies
 x r_N=α_{N+1} r_{N+1}+α_N r_{N−1},   α_j=sqrt((j²−m²)/(4j²−1)).
This is the standard three-term recurrence from the associated Legendre formula. The vector (r_{N+1},r_N) advances by a matrix differing by O(N^{−2}) from the constant matrix with rows (2x,−1),(1,0). The latter has distinct eigenvalues of modulus one. In the norm diagonalizing it the products and their inverses are bounded by convergence of the product of 1+O(N^{−2}), starting after the initial finite steps. The sequence has no consecutive zeros since r_m is nonzero. Thus |r_N|+|r_{N+1}| is bounded above and below by positive constants. The assertions for s_N follow.

Finally if the Gram is singular there is a nonzero real mode w with B_w=0. The representation in d5caf61756e49900 gives w as a constant combination of the two plane waves plus a Herglotz wave of compact-source density. On the copy H_N acting on w, the traces have norm O(sqrt(N)) by point evaluation, and the codimension-one condition p(d)=0 kills both plane terms by parity, leaving norm ≤C^N/N! by the same Taylor estimate. Fixed changes of basis preserve all stated comparisons by the singular-value min-max principle.
