---
fact_id: d7a3b7bedbc53c3b
problem_id: single-wave-uniqueness
author: audit-visible-fifty-eight
predecessors: [cb08fb28149b37b4, da7764228294d478, 784d70cd5dc69ded, 4b49ba0fe84730fb]
glossary_introduces: {}
external_refs: []
---

## statement
Let D_1,D_2 be distinct nonempty bounded connected smooth domains in R^3 with connected exteriors, k>0, X_i=R^3 minus cl(D_i), G the unbounded component of X_1 intersect X_2, K=R^3 minus cl(G), Q_i=K intersect X_i. Suppose K connected and all common wall points in cl(G) transverse or absent. Set L=-Delta-k^2. Let E be the nonzero finite dimensional complex space of fields F on K assembled from smooth wall densities q_i and w_i in H^1_0(Q_i) with L w_i=0 in Q_i and zero extensions W_i. Require L W_i=-q_i delta_{boundary D_i} on K and L(W_1-W_2)=-q_1 delta_{boundary D_1}+q_2 delta_{boundary D_2} on R^3, with surface area measures, and F=W_i+S_i^+ q_i on K for both i, where S_i^+ is the wall single layer with kernel exp(ik r)/(4 pi r). Identify E with coefficient space in any basis. Use the same joint complex linear reading, injective on the combined span of paired interior value traces of F and of P_i F=partial_i F/(ik), to define B and T_i on coefficients from these respective traces. N is a row basis of fields for ker B and n its dimension. For n by n Hermitian matrices Z_i write Z(t)=sum_i t_i Z_i. No condition (C) of 296a3a19953a7be4 is assumed.
Suppose cl(D_1) subset D_2, not concentric balls. Assume rank B<=7 with NO bound on n and no condition on ranks of arbitrary divergence triples. Use the term match for a real unit d giving equality of the full complex scattered far fields for incident p_d=exp(ik d.x), zero Dirichlet total fields and Sommerfeld outgoing scattered waves. Then there exist Hermitian matrices H>0 and G_j on the reading space with
  sum_j T_j^* H T_j - B^* H B + i sum_j (B^* G_j T_j - T_j^* G_j B)>0
(strict positive definiteness) if and only if both of the following hold:
 (a) there is no matching real direction;
 (b) the vertical stack of the three T_j is injective on E.
Moreover, assuming just (b), the cone of observable covariances B X B^* over all X>=0 with T_i X B^*=B X T_i^* for each i and B X B^*>=sum T_i X T_i^* is exactly the conic hull of the trace rank-one matrices (B p_d)(B p_d)^* from matching real directions. Only X=0 gives zero observed covariance. This is about the visible image, not equality of the full X cone with pure wave mixtures. It does not assert all common Schiffer functions are in E.

## proof
It suffices to show that under (b) for each nonzero feasible X, the particular Hermitian divergence triple from the construction in cb08fb28149b37b4 has pencil rank at most seven. The proof of da7764228294d478 then applies unchanged, since it only uses 784d70cd5dc69ded on that triple. Denote by ell the rank of B X B^*, between 1 and 7. Use the notation V, J, E_i, N, A, D_i, C_i, B_i of the kernel proof (D_i here denotes an ell-square Hermitian matrix). We have P_i V=V D_i+N B_i, C_i=N^*P_i V=E_i^*J and E_i=P_i N, where N is orthonormal in the inner solid. Projecting the mixed derivative equality for V onto N gives
                C_i D_j=C_j D_i
since N^*E_j=0. There is no nonzero common kernel of D_i: otherwise a column combination of V has all first derivative traces zero, violating (b) since paired traces of V are independent.

We claim that D(u)=sum u_i D_i and D(v) have trivial common kernel for generic orthonormal pairs u,v. Otherwise for generic nonzero t the plane of real vectors perpendicular to t gives a common kernel. Equivalently the system
             D_i b(t)=t_i q(t)   (i=1,2,3)
has a nonzero solution generically. This alternative is algebraic: the map b -> (D_i b)_i is injective and the condition on q is that t tensor q lies in its image. In particular we may take a nonzero polynomial solution q by minors and clear denominators, b then polynomial by a fixed left inverse. The spans of b(s) and q(t) over all real parameters are orthogonal: b(s)^*D_i b(t) equals both t_i b(s)^*q(t) and s_i q(s)^*b(t) by Hermiticity. For independent s,t this forces zero pairing and density suffices.

Write h=dim span q(t). If h>=2 the b span has dimension at least five. Indeed its dimension equals the span dimension of the scalar coordinate polynomials of t tensor q(t). Choose two independent coordinates f,g of q. The six polynomials t_i f,t_i g have at most one independent linear dependence: in any nontrivial one L f=M g the two linear forms must be nonproportional and thus coprime, so every second such relation is proportional by cross multiplication. Orthogonality and ell<=7 give h<=2.

Let Q be the h-dimensional q span. If h=1 then all t tensor Q lie in the image of the stack of D_i by polynomiality and density. If h=2 the intersection of that image with C^3 tensor Q has dimension at least five by the preceding argument, hence codimension at most one there. In either case we can select a new homogeneous polynomial solution with q nonzero of degree zero or one: for the one linear constraint L(t)q_1+M(t)q_2=0 in Q coordinates use (-M,L), otherwise use a constant. Lifting by the fixed left inverse gives b homogeneous of degree one or two.

On each wall, F(x;t)=V(x)b(t) has P_i F=t_i V q(t) by the trace identity, so its value and full first derivatives are the Cauchy data of a polynomial p(t.x;t) homogeneous of the degree of b before substitution. Indeed in wall coordinates x_1,x_2 denoting tangent vectors, the derivatives of F are ik(t.x_a)Vq. Commutation gives (t.x_1) partial_2(Vq)=(t.x_2) partial_1(Vq). The independent linear forms are coprime, forcing partial_a(Vq)=(t.x_a)c for the same scalar c independent of t, zero for degree-zero q. In the other case c is smooth by local coefficient comparison and is constant on a connected wall by commuting once more. Integration gives the polynomial assertion. The coefficient of the spatial derivative of p is not identically zero on both walls together by paired independence of V. In fact neither wall can have p independent of the spatial argument: then by Cauchy uniqueness F is a fixed Helmholtz field times a parameter scalar polynomial (nonzero since F is not identically zero), and on the other wall its gradient parallel to every generic t must vanish. This would give both derivative traces zero, impossible.

Finally Green testing against plane waves gives zero moments of (k^2 p+|t|^2 p'')(t.x;t) over each solid on the frequency sphere. The degree-one and degree-two alternatives in the proof of 4b49ba0fe84730fb force both solids to be balls (a quadratic spatial coefficient here is constant as required). If not concentric they cannot carry simultaneous nonzero Dirichlet fields by that same proof. Thus N is empty, in which case the divergence triple is automatically zero. We may and do assume N nonempty throughout the claim about generic planes. This proves the claim in the only case needed.

For an oriented real orthonormal frame (u,v,t), the Pauli expansion of Z=B_b J_b^* E_b in cb08fb28149b37b4 gives
     Z(t)=i(B(u) C(v)^* - B(v) C(u)^*),
using the same linear-combination convention for B_i,C_i. The horizontal matrix [C(u),C(v)] kills the vertical stack of D(v),-D(u) by the mixed derivative equation. Generically the latter has rank ell; thus the former has rank at most ell, hence so does Z(t). Density extends this bound to every real t. This proves the required particular rank bound without asserting any such bound for general triples on N.
