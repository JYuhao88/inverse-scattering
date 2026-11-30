# Finite real point multipoles cannot reproduce a physical scattered field

Let \(D\subset\mathbb R^3\) be a nonempty bounded smooth sound-soft obstacle with connected exterior. Fix \(k>0\), a real unit direction \(d\), and incident field \(e^{ikd\cdot x}\), \(\sin(kd\cdot x)\), or \(\cos(kd\cdot x)\). The outgoing physical scattered field and its full far field cannot be reproduced exactly by a finite sum of outgoing point multipoles of finite order at finitely many real centers. The centers may lie on either side of the wall. This extends the [single-center angular-support obstruction](finite-standing-multipoles.md) to finitely many centers.

The exclusion also holds for arbitrarily located complex centers, with the outgoing branch specified at real infinity. This gives a nonmeromorphicity condition on the axial germ for rotational physical fields. [Complex-source proof](complex-source-obstruction.md)

## A generic plane gives distinct square classes

Merge terms at the same center. With \(r_j=|x-y_j|\), a multipole at the distinct real center \(y_j\) has the form \(e^{ikr_j}B_j(x,r_j)\), with \(B_j\) rational in its arguments and denominators only powers of \(r_j\). For Cartesian derivatives of \(e^{ikr_j}/(4\pi r_j)\), this follows inductively using \(\partial_{x_\ell}r_j=(x_\ell-y_{j,\ell})/r_j\). Finite spherical multipoles have the same property by the terminating Hankel formula and the solid harmonic expression for spherical harmonics. In both descriptions \(B_j=O(r_j^{-1})\) uniformly on real directions at infinity. [DLMF, terminating outgoing Hankel expansion](https://dlmf.nist.gov/10.49.E6)

Suppose the full far fields agree. Rellich and unique continuation identify the physical scattered field with the multipole sum in the exterior off the finitely many centers. The punctured exterior stays connected because paths in an open subset of \(\mathbb R^3\) can detour around finitely many points. Boundary continuity therefore gives the zero Dirichlet trace for the multipole total field at every wall point off the centers.

Choose a horizontal unit vector \(e\perp d\) and a maximum point of \(x\cdot e\) on the closed obstacle. Its wall normal is parallel to \(e\). Hence in a neighborhood the wall is a smooth graph of \(t=x\cdot e\) over \(z=x\cdot d\) and the third, horizontal coordinate. A parallel family of planes spanned by \(e,d\) therefore cuts out smooth wall graphs \(t=f(z)\) with \(z\) varying in an interval. Choose one such plane avoiding all source points and every perpendicular bisector plane of a pair of distinct centers. Only finitely many offsets are forbidden. With the coordinates \((t,z)\) on the selected plane, write
\[
 Q_j(t,z)=(t-b_j)^2+(z-a_j)^2+c_j^2,\qquad r_j=\sqrt{Q_j}>0
 \quad\text{on the real plane},
\]
where \(c_j\ne0\) is the signed distance of the center from the plane. The quadratics are pairwise distinct: equality would give the same planar projection and equal unsigned distances, so the plane would bisect the pair. They have identical leading terms, hence distinct members are nonassociate. Each \(Q_j\) is irreducible in \(\mathbb C[t,z]\), since the affine complex coordinates \(u=t-b_j+i(z-a_j)\), \(v=t-b_j-i(z-a_j)\) put it in the form \(uv+c_j^2\). Thus the squared-distance polynomials have independent square classes over the **abstract** rational function field \(\mathbb C(t,z)\) of the plane. Indeed every nonempty product of distinct \(Q_j\)'s has odd valuation at each of its irreducible factors. The multiquadratic extension adjoining their roots consequently has all independent sign changes as Galois automorphisms.

The wall graph has a real-analytic subarc with \(z\) nonconstant. Use the real part \(F(t,z)\) of the explicit total field on this source-free real plane. Shrink the graph interval to heights where the real part of incidence is nonzero. For each such height, \(F(t,z)\) tends to that nonzero value as \(t\to+\infty\), so the zero at \(f(z)\) has finite \(t\)-order. Take the least order \(m\) attained anywhere on the interval and a point attaining it. Along the graph \(\partial_t^{m-1}F=0\), while \(\partial_t^mF\ne0\) at the chosen point. The analytic implicit function theorem, with local uniqueness, makes the graph analytic there.

## The wall arc must be algebraic

Now work in meromorphic germs in the variable \(z\) on this arc. Use \(L=\mathbb C(t,z,r_1,\ldots,r_M)\) for the field of *evaluated* algebraic-coordinate germs, retaining only the centers whose \(B_j\) are not identically zero on the arc. At least one remains since incidence is nonzero there. Complex conjugation of coefficients defines \(B_j^\#\), which on the real arc is the value conjugate to \(B_j\). It too is nonzero as a germ for each retained source. The field \(L\) has transcendence degree at most two. Put \(X=e^{ikz}\), \(Y_j=e^{ikr_j}\), and \(S=\sum_j B_jY_j\). The identities from the real arc extend to holomorphic or meromorphic germ identities.

For traveling incidence \(S=-X\), so
\[
 \Big(\sum_j B_jY_j\Big)\Big(\sum_j B_j^\#/Y_j\Big)=1 .
\]
When \(M\ge2\) this is a nonzero Laurent polynomial relation over \(L\), since each monomial \(Y_j/Y_\ell\) for \(j\ne\ell\) has the distinct, nonzero coefficient \(B_j B_\ell^\#\). Also \(X\) belongs to \(L(Y_1,\ldots,Y_M)\). When \(M=1\) the relation reduces to \(B_1 B_1^\#=1\). Before specializing to the arc, \(B_1B_1^\#-1\) is nonzero in the abstract plane field adjoining \(\sqrt{Q_1}\), since its positive-root values tend to \(-1\) on the real plane at infinity. Its field norm is a nonzero rational function of \(t,z\) vanishing along the arc. All denominators can be cleared with powers of \(Q_1\), nonzero on the real plane. This directly gives algebraic dependence of \(t,z\) for this case.

For standing incidence write \(I(z)=aX+\bar a/X\) with \(a\ne0\). Since \(S=-I(z)\) is real on the arc, the equation
\[
 \sum_j B_jY_j-\sum_j B_j^\#/Y_j=0
\]
is a nonzero Laurent polynomial relation for every \(M\ge1\). Moreover \(aX^2+SX+\bar a=0\), so \(X\) is algebraic over \(L(Y_1,\ldots,Y_M)\).

In either case with a Laurent relation, the field containing \(L,X,Y_1,\ldots,Y_M\) has transcendence degree at most \(2+(M-1)=M+1\) over \(\mathbb C\). If \(z,r_1,\ldots,r_M\) were rationally linearly independent modulo constants, Ax's differential theorem on the logarithmic derivative equations of their exponentials would give transcendence degree at least \(M+2\). The extra unit is the rank of the one derivation \(d/dz\), which is nonzero on \(z\). Thus there is a relation
\[
 q_0 z+\sum_j q_j r_j=A,\qquad q_j\in\mathbb Q ,
\]
with the coefficients not all zero and \(A\in\mathbb C\). At least one \(q_j\) with \(j\ge1\) is nonzero because \(z\) varies. In the abstract multiquadratic plane field the expression \(q_0 z+\sum_j q_j\sqrt{Q_j}-A\) is nonzero, since flipping an active radical changes it by a nonzero term. Take the product over its independent sign changes. This is a nonzero polynomial in \(t,z\): expanding gives an even expression in each radical, and every sign-conjugate factor is nonzero in the field. Its evaluation on the arc vanishes by the actual relation. In all cases \(t,z\) are consequently algebraically dependent, and the evaluated \(L\) has transcendence degree one since \(z\) is nonconstant. [James Ax, Theorem 3 and the formal power series consequence](https://annals.math.princeton.edu/1971/93-2/p03)

## Exponential independence gives an unbounded real nodal branch

Realize \(L\) as the meromorphic function field of the connected compact normalization of its projective algebraic curve. On such a field, exponentials of meromorphic functions \(F_j\) with pairwise nonconstant differences are linearly independent over the meromorphic functions, as local analytic germs away from poles. For a proof, take a relation of minimal length, divide by its last term, and differentiate in any local coordinate that extends a nonzero derivation of the function field, for example \(d/dz\). The last term has become \(1\). By minimality every coefficient in the differentiated relation must vanish. Thus for each surviving term with normalized coefficient \(b_j\), the derivative of \(b_j e^{F_j-F_{\rm last}}\) is zero. This would make \(e^{F_j-F_{\rm last}}\) meromorphic by the identity theorem on the connected complement of the finitely many poles and zeros involved. A nonconstant meromorphic function on a compact curve has a pole, and its exponential has an essential singularity there. This is a contradiction.

Group the exponential terms in the boundary equation by their phases modulo constants. The coefficient of the incident \(e^{ikz}\) is nonzero. In the standing case it cannot be grouped with \(e^{-ikz}\), since \(z\) is nonconstant. By exponential independence it must be grouped with at least one outgoing term \(e^{ikr_j}\). Thus \(w=z-r_j\) is constant on the arc and real. Since \(r_j>|z-a_j|\) on the real plane, \(w<a_j\). Squaring \(r_j=z-w\) gives
\[
 z=\frac{(t-b_j)^2+c_j^2+a_j^2-w^2}{2(a_j-w)} .
\]
This is a real parabola, with \(z\to+\infty\) as \(t\to+\infty\). The wall arc spans a nontrivial \(t\)-interval because \(z\) varies. The explicit total field is real analytic on the entire parabola, which lies in the plane avoiding every source. Its vanishing on the arc makes it zero on the complete parabola by the real-analytic identity theorem.

The finite outgoing sum decays there at infinity. For traveling incidence the incident modulus is one. For standing incidence the parabola covers all sufficiently large heights, so there is a sequence on its tail at which the incident modulus is one. Either contradicts vanishing.

In particular a finite collection of outgoing fundamental solutions at real centers or their derivatives, as in a finite method-of-fundamental-solutions ansatz, cannot give exact far-field equality to the physical solution at any positive frequency for these illuminations. This is a statement about finite sums at a fixed frequency. It gives no error bound for approximate representations and imposes no finite point-source representation on a general physical scattering field.
