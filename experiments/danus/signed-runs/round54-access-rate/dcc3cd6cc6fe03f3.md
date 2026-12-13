---
fact_id: dcc3cd6cc6fe03f3
problem_id: single-wave-uniqueness
author: audit-access-fiftyfour
predecessors: [db6118f035249638, 5025961ead58459e]
glossary_introduces: {}
external_refs: []
---

## statement
A quantitative support-plane rate from one real projection. In R³ let D,O be distinct nonempty bounded connected smooth sound-soft domains with connected exteriors, zero exterior total Dirichlet trace, and outgoing Sommerfeld corrections for the SAME single plane wave exp(ik d.x), k>0, d a real unit vector. Suppose their full complex scattered far fields agree. Scale lengths by k to wave number one. Write G for the unbounded common exterior component, K=R³ minus closure G. For E=D,O, let g_E(y) be the supremum over continuous paths from y to infinity of the infimum distance to closure E along the path. Let P_eps(E)={y outside closure E:g_E(y)<eps}.
Fix R,eps,delta>0, assume the solids lie in B_R and the direct sum of the Dirichlet Laplacians on H¹_0(P_eps(D)) and H¹_0(P_eps(O)) has at most ONE eigenvalue in (1-delta,1+delta), counting multiplicity. Then there is C=C(R,eps,delta) such that
       |K intersect B_r(x)| >= exp(-C/r³)
for all 0<r<=1 and x in closure K at distance <=r/8 from a supporting plane of closure K. All incident directions and arbitrarily many eigenvalues below the window are allowed.

## proof
1. Uniform field bounds. Call the body with no eigenvalue in the window D and denote the zero-extended totals by U for D and V for O. Use the smooth cutoffs and the approximate eigenvector lemma of Step 1 of db6118f035249638, and take S>100(R+eps+10). By Step 2 there, ||U||_{L²(B_S)} is uniformly bounded. In detail, any sequence with diverging norm would give normalized fields with unit norm there, vanishing locally outside B_R by the outgoing representation and zero imaginary flux argument, and a norm-one approximate eigenvector in the empty D window. This uses neither the access point nor shrinking volume of that proof. Moreover U is uniformly bounded on every fixed exterior shell separated from B_R by interior estimates and outgoing Green representation.

For each pair choose a unit complex number a making the cutoff of Re(a V) from that lemma orthogonal to the O window. It is at most one real linear equation, since the cutoff depends only on the geometry and a simple eigenfunction can be chosen real. Put u=Re(a U), v=Re(a V). Uniformly over all such choices ||v||_{L²(B_S)} is bounded. Otherwise divide v by its diverging norm. Outside B_R it is the equally divided projection of U by equality of far fields and Rellich, so it vanishes locally there and remains bounded on the shell to S+2. The same approximate eigenvector lemma contradicts the imposed orthogonality. By the cutoff energy identity of db6118f035249638 both u and v are thus uniformly H¹ on B_{S-1}.

2. A holomorphic estimate in the outward normal. Take the foot of x on a supporting plane as origin in local orthonormal coordinates, with upper unit normal e_3 directed outside. This origin is in B_{R+1} in the original frame. The entire upper half-space is obstacle free. At e_3 some ordinary spatial derivative of u, say of multi-index beta with |beta|<=p (including order zero), has absolute value >=c>0 for fixed p and c uniform in these choices. Otherwise take a sequence with all derivatives through increasing orders tending to zero. Extract convergent frames, directions and phases, and smooth local limits on the open upper half-space using the uniform bounds, interior estimates and the exterior representation. The limit is the real projection of a plane wave of nonzero unit amplitude plus a correction decaying at infinity. Its jet cannot vanish at e_3, by real analyticity and continuation to infinity within the half-space. This reasoning is uniform even for projections varying with the geometries.

We show that h(z)=partial^beta u(z e_3), initially for 0<z<2, extends holomorphically to the complex disc |z-1|<1 with
                 |h(z)|<=C (Re z)^(-M)
for a fixed integer M. Use a fixed smooth cutoff psi equal to one through radius 8 and zero beyond radius 9 about the local origin. Put T=(Delta+1)(psi u). This compact distribution is supported where y_3<=0 or 8<=|y|<=9, inside the closed radius-9 ball. On real points where psi=1 away from the source, use
             psi u= -Psi*T,        Psi(y)=cos(|y|)/(4pi |y|),
which follows distributionally by commuting derivatives in convolution since psi u is compactly supported. Evaluate the spatial derivatives of the kernel at z e_3-y. Its squared distance is Q=(z-y_3)²+y_1²+y_2². On y_3<=0, Q avoids the nonpositive real axis and |Q|>= (Re z)² by factorization. The same is true with bound (Re z)²/4 when y_3<=Re z/2. For |y|>=7 (on the bounded neighborhoods used here), Re Q is uniformly positive since |z|<=2.
For clarity on the distributional evaluation, locally near each z_0 use a smooth test cutoff equal to one near supp T supported in |y|<11 and in the union of y_3<Re z_0/4 and |y|>7. One may take a fixed radial cutoff times one minus the product of the complements of two ordinary cutoffs to these regions, with derivatives through order two bounded by C (Re z_0)^(-2) up to an absolute constant. Use the principal square root and pair the resulting differentiated kernel with T. These local definitions are holomorphic and agree on overlaps since the cutoffs coincide near the support. Through |beta|+2 derivatives in the spatial variables the kernel costs at most a fixed power of (Re z_0)^(-1) there, by differentiation of Q and boundedness of the complex arguments. Testing T costs only the L² norm of psi u times the H² norm of the test. This proves the estimate.
Consequently F(z)=z^(2M)h(z) is bounded by a fixed C_0 on the disc since |z|²<=2 Re z, and |F(1)|>=c.

3. Transmission to scale r. Set s=r/16 and m=||u||_{L²(B_{2r/5}(x))}. On |z-s|=s/64 one has
                     |F(z)|<= C s^(-M') m
for a fixed M'. Indeed take a second smooth cutoff equal to one through radius s/4 about s e_3 and zero beyond s/2. Its support is in the upper half-space and inside B_{2r/5}(x), since the distance from x to the local origin is at most r/8. Repeat the representation above. The new source is supported in the annulus [s/4,s/2] there and the L² norm of the cut field is <=m. Use test cutoff equal to one near that annulus and supported between s/8 and 3s/4. Throughout this set Re Q>=c' s² for |z-s|<=s/64 by the triangle inequality on real and imaginary parts, so derivatives through any fixed order cost only a power of s^(-1), including derivatives of the test cutoff. The local holomorphic formula agrees on the real interval with h and hence on the whole small disc, proving the estimate.

Use the Green function in the disc |z-1|<1 with pole s,
            G_s(z)=log |(1-(z-1)(s-1))/(z-s)|.
It vanishes on the outer circle, is bounded above by log 129 on the inner circle |z-s|=s/64, and G_s(1)=-log(1-s)>=s. Write A=min(C_0,C s^(-M')m), which is positive since F(1) is nonzero. On the punctured region outside the small disc, the subharmonic function
        log(|F|/C_0) + G_s(z) log(C_0/A)/(log 129)
has nonpositive boundary limsup, including at zero by boundedness of F. By the maximum principle and evaluation at 1, A>=C_0 exp(-C/s). Absorbing the polynomial loss gives
                       m >= exp(-C/r).

4. Use 5025961ead58459e at radius r/5 with this same phase a. The center x is in closure K, m is the nonzero norm at twice that radius, and the norm at four times that radius is uniformly bounded by Step 1. Hence the parameter N there is at most C/r. It follows that
        ||1_K u||_{L²(B_r(x))} + ||1_K v||_{L²(B_r(x))} >= exp(-C/r³).
On the other hand the H¹ bounds on a fixed larger ball give uniform L^6 on these balls, so the left side is at most C |K intersect B_r(x)|^(1/3). This proves the result with an adjusted C. No choice of phase depending on r to maximize m is made or needed.
