---
fact_id: c167cadf8d2cdd38
problem_id: single-wave-uniqueness
author: audit-projective-fifty-nine
predecessors: [28d4f1dd24c94696, 53c29c6c9a294035, b51ca24f3daa60e8]
glossary_introduces: {}
external_refs: []
---

## statement
Let D_1,D_2 be distinct nonempty bounded connected smooth domains in R^3 with connected exteriors, k>0, X_i=R^3 minus cl(D_i), G the unbounded component of X_1 intersect X_2, K=R^3 minus cl(G), Q_i=K intersect X_i. Suppose K connected and all common wall points in cl(G) transverse or absent. Set L=-Delta-k^2. Let E be the nonzero finite dimensional complex space of fields F on K assembled from smooth wall densities q_i and w_i in H^1_0(Q_i) with L w_i=0 in Q_i and zero extensions W_i. Require L W_i=-q_i delta_{boundary D_i} on K and L(W_1-W_2)=-q_1 delta_{boundary D_1}+q_2 delta_{boundary D_2} on R^3, with surface area measures, and F=W_i+S_i^+ q_i on K for both i, where S_i^+ is the wall single layer with kernel exp(ik r)/(4 pi r). Identify E with coefficient space in any basis. Use the same joint complex linear reading, injective on the combined span of paired interior value traces of F and of P_i F=partial_i F/(ik), to define B and T_i on coefficients from these respective traces. N is a row basis of fields for ker B and n its dimension. For n by n Hermitian matrices Z_i write Z(t)=sum_i t_i Z_i. No condition (C) of 296a3a19953a7be4 is assumed.
Assume cl D_1 subset D_2, not concentric balls. Consider a nonzero triple with sum_j(P_j N)Z_j=0 on K. Write r for its maximum pencil rank. Compress to the orthogonal complement of the common kernel of the three matrices (using the corresponding subrow M of N), keeping the notation Z for the compressed matrices; write s for the new size, c=s-r. Let l be the degree of the primitive vector of maximal minors after fixing a row set of r generically independent rows and dividing by the polynomial gcd, over C with three variables t. The maximal exterior power factorization of 0a73a6a2e689a147 shows 1<=l<=floor(r/2) and c>=1.
For arbitrary rank and corank, s<n. More precisely, even the single row x -> M(x) Z(x) cannot have all of its entries in the constant complex span of M. Here Z(x)=sum x_i Z_i. Thus the joint kernel on the full n-space contains at least one dimension outside the compression. No assumption that any collection of actual supports at parallel normals spans the pointwise pencil kernel is made.

## proof
Suppose M H=M Z(x) with H constant. Every entry of M Z(x) is a simultaneous zero-trace Helmholtz field by the divergence equation. It belongs to the full ker B by taking its restriction in the shell and using the two zero extensions from the solids with Green's formula, as in b51ca24f3daa60e8. Thus s=n would imply the assumed identity. Take a strictly elliptic inner patch (a regular supporting extremum) with Gauss map invertible, write x=x(nu). Shrink so q_x=normal derivative row of M is nowhere zero and Z(nu) has maximal rank. We have q_x H=q_x Z(x) and q_x Z(nu)=0.

Use the finite family of polynomial kernel columns b(t) from 28d4f1dd24c94696 with a fixed generically invertible pivot minor. Their values together span C^s: on a smaller patch q_x^* is in the pointwise kernel by Hermiticity, so is spanned by the b(nu). The q_x^* span by Cauchy uniqueness on any patch. In particular if a fixed complex row eta satisfies eta Z_i b(t)=0 identically in t for all b,i, then eta Z_i=0 for all i, so eta=0 by compression.

Put w=nu cross x. For each b the normal formula in 28d4f1dd24c94696 says q_x Z_i b(t)=(t cross nu)_i A_b(x,t). Hence
   (t cross nu)_i q_x H b(t)=(t.w) q_x Z_i b(t)
for all t,b,i. Consider the closed complex projective incidence set in P^5 times P^{s-1}, with coordinates [u:w] and [eta] (row). Impose u.w=0 and
   (t cross u)_i eta H b(t)=(t.w) eta Z_i b(t)
coefficientwise for all b,i. There are NO points u=0, since w would be nonzero, forcing eta Z_i b(t)=0 for all b,i by the polynomial domain property, impossible by the previous paragraph.

Fix any real unit a and intersect this projective set with u.a=0. In real orthonormal coordinates with third axis a, u=(u1,u2,0) is nonzero, even over C. On this section the scalar w2/u1 on u1 nonzero, or -w1/u2 on u2 nonzero, is a globally regular function by u.w=0. The two signs give the coefficient of (-u2,u1) in (w1,w2). The section is compact projective so the scalar has only finitely many values: on each irreducible component it is constant (equivalently, its image in P^1 is closed by projectivity and avoids infinity). No connectedness or smoothness of this incidence set is needed.

On the actual patch with u=nu perpendicular to a this coefficient is -x(nu).a by the cross product, taking positively oriented coordinates. Consequently x(nu).a is constant on each small great circle arc perpendicular to a by continuity. At any nu of the open patch let v be any unit tangent and take a=nu cross v. The great circle derivative yields a.dx(v)=0. Also nu.dx(v)=0. Therefore the differential sends every tangent vector to its own line. Thus dx=lambda dnu with smooth scalar lambda, which is constant by commuting the two coordinate derivatives. Hence the inner wall has an open spherical patch. By the inner analyticity argument of 53c29c6c9a294035 it is a sphere.

Finally if the inner sphere is centered at o, consider (x-o).(M Z_i b(t))_i for a nonzero kernel column. This Helmholtz field vanishes on both walls and has zero normal derivative on the sphere by the normal formula. Cauchy uniqueness forces it to vanish throughout. On the outer wall the same formula gives (t.(nu cross (x-o))) R(t.x;t)=0. The polynomial R from 28d4f1dd24c94696 is nonzero and R(t.x;t) is nonzero as a polynomial in t on a dense open wall subset by the height interval argument. Thus all outer normals are radial about o, contradicting the exclusion of concentric balls.
