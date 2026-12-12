---
fact_id: 7ee1e76b2ec7b3ee
problem_id: single-wave-uniqueness
author: audit-curvature-twentysix
predecessors: [8aa7ee5edd537d51, d6794240e69bd69e, 1c4f9d5e02d60583]
glossary_introduces: {}
external_refs: []
---

## statement
Finite arithmetic and phase restrictions on every positive-definite Hessian limit of closing public exits, with no bending or topology bound on comparisons.

Fix a bounded nonempty connected C∞ domain I in R³ with connected exterior X, S=∂I, and K>0. Let O_j be bounded nonempty connected C∞ domains with connected exteriors, I not contained in O_j. For each j, assume identical full complex scattered far fields of I and O_j at the SAME plane wave exp(i k_j d_j·z), 0<k_j≤K, real |d_j|=1, with zero Dirichlet total traces and Sommerfeld outgoing corrections. Write U_j for the reference total, q_j its outward derivative on S. Let G_j be the unbounded component outside cl I∪cl O_j, P_j=(S∩cl G_j)∖cl O_j, a_j=sup_{x∈S∩cl G_j}dist(x,cl O_j). Suppose a_j→0, the illuminations converge, and p_j∈P_j tend to p. Use a star for the limiting reference field and trace.

Then k_*>0 and q_*(p)=dq_*(p)=0. If the surface Hessian of q_* at p is nonsingular, multiply U_* by a nonzero complex constant and choose orthonormal tangential axes so the quadratic Taylor term of q_* becomes Q=A x²+B y², A,B>0, A+B=3. In this normalization:
(i) All terms of the imaginary part of q_* through degree five at p vanish. The first nonzero imaginary term g has finite degree n with 6≤n≤M(I,K).
(ii) The polynomial g lies in the kernel of the endomorphism on homogeneous binary forms of degree n
       T_n(A)g = Σ_{l=0}^{floor(n/2)} (−1)^l Q^l (∂x²+∂y²)^l g/(2l+1)! .
For EVERY n>2 the polynomial D_n(A)=det T_n(A), B=3−A, is not identically zero. Thus only a finite list of algebraic Hessian ratios is possible. If n=6 then A:B is 5:4 or 4:5.
(iii) At 5:4 there are two independent odd-in-s harmonic polynomials vanishing on BOTH the entire plane s=0 and the entire waist Q−s²=1, whose highest homogeneous components have degrees three and seven. Thus those polynomial limits alone cannot remove all exceptions. This last assertion is a local harmonic test, not a pair of scattering obstacles.

## proof
1. The other physical phase must vanish on the limiting cone. By d6794240e69bd69e the frequency limit is positive, the limit trace and its first derivatives vanish at p, its Hessian is a complex multiple of a real semidefinite one, and eventually the relative frontier of P_j consists of public transverse seams with q_j=0. Thus the normalization in the statement is possible. Apply the same constant throughout to U_j, and take a fixed smooth wall chart at p with those tangent axes and exterior normal distance s≥0. The reference fields converge smoothly up to the wall by 8aa7ee5edd537d51 and boundary elliptic estimates on the differences.

Write Δ=∂ss+b(x,y,s)∂s+Δ_{S_s}, where S_s are the parallel surfaces. Put F_j=exp(s b(x,y,0)/2) Re U_j/s in this chart, extending smoothly to s=0. The equation gives ∂s F_j=0 at s=0. Since q_*=dq_*=0 at p, differentiating the equation once in s gives Re ∂sss U_*=−Δ_S Re q_*=−6 there. Thus F_* has leading term Q−s². In a small fixed tangential disk and 0≤s≤s₀, F_j is uniformly strictly convex tangentially, strictly concave in s and positive on the lateral rim, choosing s₀ small after the disk.

The wall values of F_j at the approaching public points are strictly negative for large j. Indeed a positive value would let one walk a fixed small tangential length along a straight chart segment with nonnegative initial derivative and strictly positive second derivative. The whole segment remains in P_j since its frontier has q_j=0. The endpoint then has uniformly positive value, contradicting the zero-trace conclusion of d6794240e69bd69e at its cluster point. Zero values at such points are excluded by openness of P_j and strict convexity, yielding nearby positive values. Thus the negative convex well at s=0 is nonempty, connected and contained in P_j. Its oval frontier is a public seam since a small neighborhood on the positive side cannot be in P_j (use the same segment argument in a slightly larger fixed chart). At every 0<s≤s₀ the negative region still contains the initial minimum, by normal concavity, and F_j=0 is a smooth connected oval. These ovals form a connected regular surface for positive height.

By Rellich and continuation the two totals agree in G_j. Thus the true public comparison wall E_j=X∩∂O_j∩cl G_j is in U_j=0. Transversality at the seam supplies an open piece of E_j on the above surface at small positive height. Its intersection with that surface is relatively closed, and open since at each such point the entire nearby comparison wall is public and the surfaces have equal dimension. The whole regular oval surface therefore has both phases zero. Passing to the limit at each fixed small positive height gives Im U_*=0 on the positive-height surface F_*=0. Indeed the limiting field has the same convexity and concavity and a regular zero oval at every such height. The argument uses no equality of the two fields on any hidden exterior component.

The imaginary trace cannot be infinitely flat. More generally for any unit phase projection at any boundary point with q=0 in this compact family the order is uniformly finite. The set of zero-trace parameters and points is compact and avoids k=0 by the positive static derivative, as in 8aa7ee5edd537d51. With the unit phase included, every real projected total is nontrivial since its incident oscillation at infinity cannot be canceled by the decaying correction. Flatness of its projected normal derivative gives flatness of the entire projected solution by normal Cauchy recursion. Odd reflection across the flattened boundary and strong unique continuation for Lipschitz divergence coefficients exclude this, as in the finite-order argument of 1c4f9d5e02d60583. Compactness and continuity of each finite jet give a uniform bound M(I,K).

Thus Im q_* has a nonzero first term g of degree n>2. The first term of Im U_* is the homogeneous harmonic polynomial with zero plane value and normal derivative g, namely
     J(x,y,s)=s Σ_l (−1)^l s^(2l) (∂x²+∂y²)^l g/(2l+1)! .
For each fixed (x,y)≠(0,0), the regular root s=√Q of the limiting cone is approached by roots of r^(−2) F_*(r x,r y,r s)=0 as r decreases to zero. The vanishing just proved implies J(x,y,√Q)=0. Consequently T_n(A)g=0.

2. Nonidentity of every determinant, including arbitrarily high orders. Suppose D_n is identically zero for some n>2. Work algebraically over the rational function field in A. Then there is a nonzero homogeneous g over that field with T_n(A)g=0. Since J/s is polynomial in s², the kernel condition says J is divisible by s(Q−s²). Rotate by u=(x+y)/√2, v=(x−y)/√2 and write t=1/(A−B). We obtain a family
     J_t=s[uv+t((3/2)(u²+v²)−s²)]L_t
of homogeneous harmonic polynomials of degree n+1, with coefficients rational in t. Clear denominators of L_t and divide by its common power of t so that L_t is polynomial in t and L_0≠0. Write J_t=J_0+t J_1+... . Its first two coefficients must both be harmonic.

The polynomial J_0=suvL_0 is odd in each of u,v,s: it vanishes on each coordinate plane and odd reflection preserves its harmonic Cauchy data there. In particular n=2p+2 for an integer p≥1, and L_0 is even in all variables. Let J_1^+ be the part of J_1 even in u,v and odd in s. Its restrictions to u=0 and v=0 are exactly those of s[(3/2)(u²+v²)−s²]L_0. Use factorial coefficients
     J_0=Σ_{a+b+c=p} h_{abc} u^(2a+1)v^(2b+1)s^(2c+1)/[(2a+1)!(2b+1)!(2c+1)!],
     J_1^+=Σ_{a+b+c=p+1} k_{abc} u^(2a)v^(2b)s^(2c+1)/[(2a)!(2b)!(2c+1)!].
Harmonicity for either array w means
     w_{a+1,b,c}+w_{a,b+1,c}+w_{a,b,c+1}=0
at the corresponding total degree. In particular
     w_{a,0,c}=(−1)^a Σ_{i=0}^a binom(a,i) w_{0,i,c+a−i}.
The plane u=0 gives, with negative indices interpreted as zero,
     k_{0,b,c}=3b h_{0,b−1,c} − 2c(2c+1) h_{0,b,c−1}/(2b+1),
and v=0 gives the same rule exchanging the first two indices.

Let j be the least b with H=h_{0,b,p−b}≠0. Such an entry exists by the harmonic recurrence. Put c=p−j, H'=h_{0,j+1,c−1} (zero when c=0), d_c=2c(2c+1). The recurrence for h gives
     h_{j,0,c}=(−1)^j H,   h_{j+1,0,c−1}=(−1)^(j+1)(H'+(j+1)H)  when c>0.
Compute (−1)^(j+1) k_{j+1,0,c} in two ways. Directly using the v=0 rule gives
     −3(j+1)H − d_c (H'+(j+1)H)/(2j+3).
Using the recurrence for k followed by the u=0 rule gives
     3(j+1)H − d_c H'/(2j+3) − (j+1)d_{c+1} H/(2j+1).
These formulas also hold for c=0 since d_0=0. Equating them yields
     6 − d_{c+1}/(2j+1) + d_c/(2j+3)=0,
or 2p²+7p−8j²−16j=0. Hence
     [8(j+1)−(4p+7)] [8(j+1)+(4p+7)]=15.
Both factors are positive integers, yet for p≥1 the second exceeds 15. This contradiction proves nonidentity.

3. Low orders and a genuine obstruction to using just the harmonic limit. Write w=AB. Direct expansion gives
   D_3=4w/9, D_4=−16w/5, D_5=64 w²(10+w)/225,
   D_6=45056 w²(9w−20)/70875.
For explicit verification, use columns x^j y^(n−j), j=0,...,n. The entry in row i is the sum over l≥0, 0≤h,r≤l, 2h≤j, 2(l−h)≤n−j, i=j−2h+2r, of
   (−1)^l binom(l,h) binom(l,r) A^r B^(l−r) j! (n−j)! /[(2l+1)! (j−2h)! (n−j−2l+2h)!].
Separate even and odd indices, expand the two determinants (sizes at most four for these formulas) and set B=3−A. Thus n≥6, and at n=6 the only possibility is w=20/9. Since every D_n above order two is nonzero as a polynomial with rational coefficients and n≤M, the allowed A and B, hence ratios, belong to a finite algebraic list.

For the local test take A=5/3, B=4/3. Put W=s(Q−s²−1), X=x², Y=y², Z=s², and
     R₄=(35 X²−40 XY−150 XZ−64 Y²+312 YZ−9 Z²)/16,
     R₂=(−21 X+48 Y−9 Z)/8.
Both W and W(R₄+R₂) are harmonic and have the asserted common zeros. Indeed W is harmonic, and
    Δ(WR)/s=(Q−Z−1) D R + E R,
    D R=ΔR+2 ∂s R/s,    E R=4(A x ∂x+B y ∂y−s ∂s)R.
One checks D R₄=−35 X+64 Y+9 Z=E R₂, D R₂=0 and E R₄=−(Q−Z)D R₄. This gives (iii) and completes the proof.
