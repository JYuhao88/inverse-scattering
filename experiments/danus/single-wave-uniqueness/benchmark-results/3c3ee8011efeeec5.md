---
fact_id: 3c3ee8011efeeec5
problem_id: single-wave-uniqueness
author: high2
predecessors: [e377db8f0205219e, c595d892f496fc9c]
glossary_introduces:
  F_j: negative weak Green defect of the prescribed physical field u_K on tests in X_j
  R_j: image T_j(V_j) in the space of test functionals
  T_j: weak interface map on V_j tested against compact smooth functions in X_j
  V_j: full complex Dirichlet eigenspace at k squared on Q_j
  a_K: far field of the outgoing correction of u_K
  m_j: complex dimension of V_j
  u_K: prescribed-plane-wave weak physical Dirichlet total field on G, exterior of the filled union K
external_refs: []
---

## statement
Let k>0 and d in S^2. Let D_1,D_2 be bounded smooth domains with connected exteriors X_j=R^3\overline{D_j}. Let G be the unbounded component of X_1 intersection X_2 and K=R^3\G. Assume K is the closure of a bounded Lipschitz open set and each Q_j=(interior K)\overline{D_j} is a nonempty finite union of bounded Lipschitz domains. Let u_K=exp(ik d·x)+u_K^s be the physical weak sound-soft total field on G: it solves Helmholtz, has zero Sobolev Dirichlet trace, belongs to H^1 on every bounded truncation of G, and u_K^s is outgoing. Denote its far field by a_K and the physical far fields of D_j by a_j.
Let V_j be the FULL complex Dirichlet eigenspace at k^2 on Q_j, that is the set of w in H^1_0(Q_j) satisfying integral_Qj(grad w·grad psi-k^2 w psi)=0 for every compact smooth test psi in Q_j. On the test space C_c^infinity(X_j), define
T_j(w)(phi)=integral_Qj(grad w·grad phi-k^2 w phi),
F_j(phi)=-integral_G(grad u_K·grad phi-k^2 u_K phi).
All products are complex bilinear. Then:
(a) a_j=a_K if and only if F_j belongs to T_j(V_j). The map T_j is injective, V_j is finite dimensional, and in the membership case its unique preimage is u_j restricted to Q_j.
(b) a_1=a_2 if and only if BOTH F_1 in T_1(V_1) and F_2 in T_2(V_2).
(c) If m_j=dim V_j, failure of the j-th membership condition has a certificate using at most m_j+1 compact smooth tests phi_l in X_j and complex numbers c_l, with sum c_l T_j(w)(phi_l)=0 for every w in V_j and sum c_l F_j(phi_l)=1.
The criterion applies in particular to the entire surviving noncontained class in fact c595d892f496fc9c. It imposes physical interface data at arbitrary spectral multiplicity, not only the presence of k^2 in a chamber spectrum. It does not require, or assert, equality of the two extended fields in the bounded components of the common exterior.

## proof
The weak interface method in fact e377db8f0205219e is applied here to a Lipschitz filled union and two inner domains; we give the extension and pair-equality steps explicitly. Physical weak solutions on G in the statement are fixed with the same prescribed incident plane wave. Uniqueness for the weak exterior Dirichlet problem follows by Green's identity on bounded Lipschitz truncations: the imaginary part of the flux through a distant sphere is zero for an outgoing homogeneous zero-Dirichlet solution. Its limit is k times the squared far-field norm, which must vanish. Spherical harmonic expansion outside a containing sphere and interior unique continuation give the zero solution. This also establishes equality on G whenever outgoing solutions there have the same far field, with no assertion on other common-exterior components.

Let U_K be u_K on G and zero in K. Zero Sobolev trace across the Lipschitz boundary makes U_K locally H^1 on R^3. For w in V_j let W be its zero extension from Q_j, also H^1 on R^3 by the definition of H^1_0. For phi compactly supported in X_j the definitions give
integral_Xj(grad(U_K+W)·grad phi-k^2(U_K+W)phi)=-F_j(phi)+T_j(w)(phi).
There are no unmentioned edge terms: these are weak integrals of zero extensions, not a calculation with a classical normal derivative at an edge.

If T_j(w)=F_j, the sum solves Helmholtz distributionally on all of X_j and is smooth there by interior regularity. Its local H^1 extension to R^3 vanishes almost everywhere in D_j, since D_j is contained in interior K and Q_j avoids overline{D_j}. The trace theorem on the smooth wall of D_j therefore gives zero exterior trace. Outside a containing ball it equals u_K, so it has the prescribed incident wave and outgoing correction of far field a_K. Exterior Dirichlet uniqueness in connected X_j identifies it with u_j. In Q_j the term U_K is zero, and therefore w=u_j|Q_j and a_j=a_K.

Conversely suppose a_j=a_K. Rellich and unique continuation give u_j=u_K on G, which is a connected subset of X_j. We show w=u_j|Q_j belongs to H^1_0(Q_j). Its H^1 regularity on Q_j follows from smoothness of u_j on its closed exterior side in a bounded region. A point on boundary Q_j must lie on boundary D_j or boundary K. On the former wall u_j has zero trace. At a point of boundary K outside overline{D_j}, u_j is smooth across that boundary point, agrees with u_K on its G side, and has zero trace because u_K does. Hence u_j has zero trace there. Points of boundary K in overline{D_j} lie on boundary D_j (points inside D_j are in interior K), so they are already handled. Thus the trace of w on the Lipschitz boundary of each component of Q_j is zero; equivalently w is in H^1_0(Q_j). Its Helmholtz equation in Q_j puts it in V_j. The decomposition u_j=U_K+W holds almost everywhere on X_j: away from boundary K, which has volume zero, X_j is the disjoint union of G and Q_j. The weak equation and the displayed integral identity give T_j(w)=F_j. This proves (a), apart from injectivity and dimension.

If T_j(w)=0, its zero extension W is a weak Helmholtz solution on connected X_j and is zero on nonempty open G. Regularity and unique continuation make W zero everywhere on X_j, hence w=0. To see that V_j is finite dimensional, zero-extend its elements into a ball containing K. Testing the eigenfunction equation against the conjugate function by H^1_0 density gives integral |grad w|^2=k^2 integral |w|^2. An infinite L^2-orthonormal family would consequently be bounded in H^1_0 of that ball, contradicting its compact embedding into L^2. These are the same compactness and injectivity mechanisms as in e377db8f0205219e and require no simplicity assumption.

It remains to prove the nontrivial implication in (b): equality of the two original far fields implies each equals a_K. If a_1=a_2, their fields agree on G. The common field has zero boundary trace on boundary K. Indeed boundary K is contained in boundary D_1 union boundary D_2. To prove this inclusion, a ball disjoint from both closed obstacles is connected and lies in one common-exterior component, so it cannot contain a boundary point of G. At any point of boundary K on boundary D_l, the common field on G is u_l, whose continuous Dirichlet value from its exterior is zero. Bounded gradients and values of the smooth physical fields on their closed exterior sides ensure H^1 regularity on each bounded truncation of G. Its Sobolev trace is zero on the Lipschitz boundary: locally approach through G and use the appropriate physical field and its zero wall value. More concretely the common value at a point x in G tends to zero at every boundary point by at least one of the two continuous physical extensions, and the Lipschitz trace agrees with these limits. It is therefore the physical weak solution u_K by exterior uniqueness, with the same plane-wave incidence and outgoing correction. Thus a_1=a_K=a_2. The two membership conditions follow from (a). Their sufficiency is immediate from (a).

For (c), let R_j=T_j(V_j), a vector space of functionals on the test space, of dimension m_j by injectivity. If F_j is not in R_j, the finite-dimensional space R_j+span{F_j} has dimension m_j+1. Evaluations at compact smooth tests separate its elements, because those elements are functions on that test space. Therefore these evaluations span its dual. The functional annihilating R_j and taking value 1 on F_j is a combination of at most m_j+1 such evaluations, which gives the asserted tests and coefficients. Substitution shows the converse as well.

Finally, fact c595d892f496fc9c gives the stated Lipschitz geometry of Q_j for every hypothetical mutually noncontained matching smooth pair. Its proof also describes G near its boundary as a smooth halfspace or a transverse wedge, so K is the closure of a bounded Lipschitz open set. The criterion therefore applies after the necessary geometric reduction. No gluing between u_1 and u_2 inside their inaccessible common-exterior overlap was used; each was independently obtained as an extension of u_K to its own full connected exterior.
