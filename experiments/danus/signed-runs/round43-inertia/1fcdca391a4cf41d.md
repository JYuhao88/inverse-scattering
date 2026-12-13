---
fact_id: 1fcdca391a4cf41d
problem_id: single-wave-uniqueness
author: audit-inertia-forty-three
predecessors: [ce2527b46c1ee14c, 85645dee9fe29552, d2bdc43b5f38550b]
glossary_introduces: {}
external_refs: []
---

## statement
Two-wall inertia test allowing two uncontrolled real dimensions, and a real variational sufficient condition.

Let k>0, D_1,D_2 distinct bounded connected smooth sound-soft domains in R^3 with connected exteriors X_i. Matching means identical full complex scattered far fields (exp(ikr)/r normalization) for the same one incident exp(ik d.x), d a real unit vector, zero total Dirichlet trace and outgoing Sommerfeld corrections. Write G for the unbounded component of the common exterior, K for R^3 minus closure G. Assume K connected and any wall contact on closure G transverse, with no restriction on contacts inside K. Take the full assembly E of d2bdc43b5f38550b in real coordinates of dimension m>0, using its complexification as necessary. Thus W_i are zero extensions of H^1_0(K intersect X_i) Dirichlet kernel elements at k^2, q_i smooth densities on Gamma_i=boundary D_i, and for P0=-Delta-k^2,
 P0 W_i= -q_i delta_{Gamma_i} in K,     P0(W_1-W_2)= -q_1 delta_{Gamma_1}+q_2 delta_{Gamma_2} globally.
All of W_i,q_i depend linearly on the coordinates. Let nu_i point out of the solid, H_i=div_Gamma nu_i, Lambda_i the true exterior outgoing DtN along nu_i.

Keep all three translation indices. For a=(a_1,a_2,a_3) in E^3 define
 p_i(a)=sum_j nu_ij q_i(a_j),    s_i(a)=sum_j (grad_{Gamma_i,j}q_i(a_j)-H_i nu_ij q_i(a_j)).
Use bilinear integrals without conjugation. Define a 3m by 3m matrix C by
 C(a,b)= integral_Gamma1 p_1(a)[Lambda_1 p_1(b)-s_1(b)] - integral_Gamma2 p_2(a)[Lambda_2 p_2(b)-s_2(b)].
Then C is complex symmetric. For a match, some two-dimensional real subspace L in E with one real basis x,y has the following property. Restrict to L^3, in order first the three x slots, then the three y slots. Every real pencil t Re C+u Im C in these coordinates anticommutes with the fixed orthogonal complex structure (b,c) maps to (-c,b). Its positive and negative indices on L^3 are equal and its rank even. For m=2 this applies to the whole matrix up to the stated simultaneous real congruence. For arbitrary m, if some real member is strictly positive or strictly negative on a real subspace of codimension at most two, no direction matches.

Here is an additional sufficient test using only one exterior DtN and real variational forms in the strictly nested case. Set D_1=I compactly contained in D_2=O with Q=O minus closure I connected. Write Lambda_2=L0+iK0 in real and imaginary parts. Let P be the H^{1/2}(Gamma_2) traces orthogonal in L^2 to all q_2(E). With zero inner trace and outer trace in P, solve Helmholtz in Q at k^2 orthogonally to its Dirichlet kernel. Denote its outer DtN bilinear form on P by M. Set A=M-L0, B=K0 as forms restricted to P. For real tau let T=A+tau B and r its nonpositive index (negative plus null). Equivalently
 r=N_mix(tau; <=k^2) - N_Dir(<=k^2),
where Dir is the Dirichlet spectrum on Q and mix uses zero inner trace with outer condition partial_nu w=(L0-tau K0) gamma w, these operators frozen at k. Multiplicities are counted.

Choose tau_*>tau sufficiently large so T_*=A+tau_* B is coercive on P. In the T_* metric take U the span of the eigenvectors of B relative to T_* with eigenvalues >=1/(tau_*-tau). This has dimension r. On its T_*-orthogonal complement V, T is coercive. Define real functionals on P for real input a:
 R(a)=s_2(a)-L0 p_2(a),    J(a)=K0 p_2(a)
via bilinear pairing. Require R(a), J(a) both to vanish on U, at cost at most 2r real dimensions. On V let f,g be their respective Riesz representatives using T, and B' the T-operator of B. Put
 S=(1+tau^2)B'-tau Id,      D=(Id-tau B')^2+(B')^2.
If there is a real subspace of E^3 of total codimension <=2 subject to the preceding vanishing conditions on which, for every nonzero a,
 2 T(f+Sg,Y) - T(Y,DY) > (1+tau^2) T(g,g)
for some Y=Y(a) in V, then no direction matches. One may use chosen trial vectors, without solving an outgoing problem for I. In particular r=1 allows elimination of both real components on that mode before testing positivity on the remainder. The variational inequality is essential to this sufficient test, and no universal sign of Im C is claimed.

## proof
1. Symmetry. In each smooth sector write w_i(a)=sum_j partial_j W_i(a_j). On an internal wall in K its exterior value is p_i(a) and exterior normal derivative is s_i(a), since W_i=0 on the wall, partial_nu W_i=q_i on its exterior side and partial_nu^2 W_i= -H_i q_i there. Consider the vector
 J_i=w_i(a) grad w_i(b)-w_i(b) grad w_i(a)
defined by the ordinary derivatives in each sector, not by differentiating discontinuous traces distributionally. Its divergence in each open sector is zero. We claim that the distributional divergence of J_1-J_2 consists of (p_1(a)s_1(b)-p_1(b)s_1(a)) delta_Gamma1 minus the corresponding term on Gamma_2. This is the derivative Wronskian analogue of the stress jump in ce2527b46c1ee14c.

Indeed in K, W_i is the common smooth field minus the single layer S_i^+ q_i, with zero value inside D_i. Thus each i separately is smooth on each side up to its own wall even at hidden contacts. In G both functions vanish. At a point of boundary G on just one wall i, the exterior side locally is in G, and on the interior side the other W equals S_i^+ q_i minus the other layer, by the global assembly identity. Since this difference vanishes on the exterior side, the interior-side W has zero trace and derivative q_i along nu_i. Its differentiated values are p_i and s_i on this side. The side reversal cancels the exchange of indices in J_1-J_2. At a transverse joint point on boundary G the local exterior to both walls is connected in a small coordinate box and belongs to G. In every remaining open sector at least one W vanishes and the other is zero or a difference of layers. Thus sector derivatives through order two are bounded locally. Cutting out a tube of radius epsilon about the transverse intersection curve costs O(epsilon^{-1}) times O(epsilon^2) volume, tending to zero. No curve measure remains. This proves the claim. Testing against a cutoff equal to one on the compact support gives symmetry of the difference of p times s. Outgoing exterior DtN pairings without conjugation are symmetric by Green and the vanishing far Wronskian. Therefore C is symmetric.

2. By ce2527b46c1ee14c a match gives z=x+i y with x,y real independent, annihilated by every translation block D_{e_l,j}. The (l,j) block of C is -ik D_{e_l,j}. Consequently the kernel contains the three vectors putting z in one slot each. Upon restriction by congruence to L^3, L=span_R{x,y}, the symmetric matrix must have blocks [[N,iN],[iN,-N]] with N complex symmetric 3 by 3. Every claimed real pencil thus has blocks [[X,Y],[Y,-X]] with X,Y real symmetric. Anticommutation pairs the eigenvalues with their negatives, including multiplicities. If a real member has fixed strict sign on a subspace of codimension <=2, its intersection with L^3 has dimension at least four, impossible since either strict index there is at most three.

3. Nested factorization. In this case the full space is identified with the real Dirichlet kernel on Q, with w(a_j) its eigenfunctions. The inner and outer derivatives in solid orientation are q_1 and q_2. The q_2 columns are independent by boundary Cauchy uniqueness. Green compatibility gives exactly the trace space P stated above. The reduced solution defining M exists, is bounded from H^{1/2} into H^1 and M is real symmetric: lift the trace, solve on the orthogonal complement of the finite Dirichlet kernel, then use Green. Adding a kernel member does not change the normal derivative as a functional on P. A,B below are both real symmetric. B is strictly positive by exterior flux (k times squared outgoing far-field norm) and uniqueness.

Fix a and let u(a)=sum_j partial_j w(a_j) in Q, with data p_i,s_i. Let v(a) be the outgoing solution exterior to I with inner trace p_1(a). The outer trace h(a)=p_2(a)-gamma v(a) of u(a)-v(a) belongs to the complexification of P because this difference solves Helmholtz with zero inner trace. Its outer normal derivative is s_2(a)-Lambda_2 gamma v(a), so on P
 (A-iB) h(a)=R(a)-iJ(a).
Also C(a,b) equals the difference of the pairings integral p_i(a) Lambda_i p_i(b) -s_i(a) p_i(b), since the previously proved cancellation allows transposing s. Green on Q applied to u(a),v(b) replaces the i=1 pairing by
 integral_Gamma2 p_2(a) Lambda_2 gamma v(b)-s_2(a) gamma v(b).
Subtracting the i=2 pairing gives exactly
 C(a,b)=(R(a)-iJ(a))[h(b)] .
This is a bilinear, not Hermitian, inverse compression.

4. Real inertia. On the space of H^1 functions on Q with zero inner trace take the real form
 t_tau(w)=integral_Q (|grad w|^2-k^2|w|^2) - <gamma w,(L0-tau K0)gamma w>.
It is coercive modulo compact terms. For details, the outgoing solution exterior to O with data g is bounded from H^{1/2} to H^1 on a fixed surrounding annulus by the exterior Dirichlet solution theorem. Equivalently use exact outgoing DtN on a large enclosing sphere, bounded on trace spaces with nonpositive real part by the radial expansion in 85645dee9fe29552, so the truncated variational problem is coercive modulo compact L² and invertible by uniqueness and Fredholm. Green on this annulus bounds -<g,L0 g> below by minus k^2 times its solution's squared volume norm, a compact seminorm by Rellich compactness. K0 is a compact form by the far-field flux identity and interior smoothness of the exterior solution on a farther fixed enclosing sphere. Thus t_tau is bounded below by the H^1 norm squared minus compact seminorms squared. The same argument plus the trace bound on the harmonic lifts defining M gives coercivity modulo compact terms on P for T. For t_tau the compact seminorms squared are bounded by epsilon times the H^1 norm squared plus a constant times the squared L² norm by compactness and injectivity of H^1 into L² (otherwise take a bounded weakly convergent contradicting sequence). This also justifies the discrete mixed counting convention by the variational spectral theorem.

Split off the zero-both-traces subspace orthogonal in volume to the Dirichlet kernel. Its restriction is invertible by the Dirichlet spectral gap and contributes exactly N_Dir(<k^2) negative directions. Use its t_tau orthogonal complement for the rest, obtained by bounded projection. The remaining variables are the kernel of dimension m, harmonic lifts of P, and m extra lifts with traces spanning the q_2 columns, adjusted by the projection. The kernel is neutral and pairs trivially with the P lifts, and pairs invertibly with the m extra lifts by Green (the Gram matrix of q_2). The P block is T. In coordinates kernel, extra, P the form is [[0,H,0],[H^t,J0,W],[0,W^t,T]] with H invertible. Shifting kernel coordinates removes both J0 and W, leaving m positive and m negative directions in addition to T. This proves the claimed index count including nullities.

For large tau_* the form T_* is coercive: otherwise unit vectors of P with A+tau_*B tending to a nonpositive upper limit along tau_* tending to infinity have B-energy tending to zero, hence weak limit zero by compactness and strict positivity of B. This contradicts coercivity modulo compact terms for A. In the T_* metric B is positive compact and has a complete eigenbasis with eigenvalues beta>0 tending to zero. T has entries 1-(tau_*-tau)beta, proving the asserted splitting. A-iB has entries 1-tau_* beta-i beta in this metric, uniformly bounded away from zero. The inverse is thus well defined.

5. Square completion. For inputs satisfying both annihilations on U, the inverse solution h is in the complexification of V. In the T metric on V a B' eigenvalue lambda has A-iB entry 1-tau lambda-i lambda. Its contribution to C(a,a) is (f_lambda-i g_lambda)^2/(1-tau lambda-i lambda), in real orthonormal coordinates. The contribution to Re C + tau Im C is
 (f_lambda^2-g_lambda^2+2 s_lambda f_lambda g_lambda)/d_lambda
where s_lambda=(1+tau^2)lambda-tau, d_lambda=(1-tau lambda)^2+lambda^2. Since 1+s_lambda^2=(1+tau^2)d_lambda this is (f_lambda+s_lambda g_lambda)^2/d_lambda -(1+tau^2)g_lambda^2. D is positive boundedly invertible. Summing and testing the first square against any real Y in V gives the lower bound
 2 T(f+Sg,Y)-T(Y,DY)-(1+tau^2)T(g,g).
The stated strict inequality therefore makes the real pencil positive on a subspace of codimension at most two. Step 2 rules out a match. The proof needs no assertion that the real and imaginary parts of Lambda commute with M.
