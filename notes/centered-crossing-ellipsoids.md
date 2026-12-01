# Identifiability of equal-volume ellipsoids with a common center

Fix any one positive wavenumber and one unit incident direction in three dimensions. Within the class of solid sound-soft ellipsoids having a prescribed center and prescribed volume, the full complex far field is injective. The principal axes, their orientation and their lengths are free. More generally, two centered ellipsoids with neither contained in the other have different data. For the last statement the two volumes may differ. The volume-interval corollary below also treats small volume differences. Strictly nested pairs with larger volume gaps and pairs with different centers require further arguments.

The direct geometric part below excludes all crossings except between two spheroids of revolution sharing a symmetry axis. For that residual class we use the repository's earlier spheroid results, as specified at the end. No numerical separation or regularity of a shell eigenspace enters this argument.

## From constant intersection angle to a quadratic identity

Put the common center at the origin and write the two walls as \(x^TAx=1\) and \(x^TBx=1\), with real symmetric positive definite matrices. Set \(D=A-B\). Noncontainment in both directions means that \(D\) is indefinite. Each real projective direction on \(x^TDx=0\) gives two antipodal intersection points by radial normalization. Outward normals point along \(Ax,Bx\). Their angle is unchanged at the antipodal point. At a transverse crossing the [smooth-wall angle theorem](exposed-crossing-angle.md) applies since the solids are convex.

If \(D\) has rank two, its null cone consists of two real planes meeting along \(\ker D\). Either plane supplies a transverse arc ending at the common tangent direction in \(\ker D\). Indeed parallel normals at an intersection must be equal before unit normalization, as is seen by dotting with \(x\). Thus transversality fails exactly on \(\ker D\). On the open arc the angle is strictly between zero and π, yet tends to zero at the endpoint. This excludes matching.

Suppose \(D\) is invertible. The projectivized real cone is a connected nonsingular conic (in diagonal coordinates it is an ellipse in an affine chart). Every point is transverse, so equality of the measured rows would force a constant squared cosine \(C<1\). Write
\[
  q=x^TDx,\quad f=|Ax|^2,\quad g_0=|Bx|^2,\quad h=Ax\cdot Bx .
\]
Then \(h^2=C f g_0\) on the cone. A quadratic form vanishing on this cone is proportional to \(q\): in coordinates where the cone is \(x_1^2+x_2^2=x_3^2\), substitute \((\cos t,\sin t,1)\) and compare the five Fourier coefficients. In particular \(C\ne0\). Otherwise \(h\) would be proportional to \(q\), whereas on a generalized eigenvector \(Ax=rBx\) its value is \(r|Bx|^2>0\). Such vectors occur with \(r<1\) and \(r>1\) by indefiniteness, so \(q\) has both signs on them.

Use the variable \(y=Bx\) and the symmetric matrix \(K=B^{-1}DB^{-1}\). Now \(g_0=|y|^2\), \(q=y^TKy\) and \(Ax=(I+BK)y\). We classify the constant-angle possibilities separately for the two possible spectra of \(K\).

## Three distinct eigenvalues of K

Complexify the projective conic \(q=0\). Each quadratic restricts to a homogeneous binary quartic under the usual quadratic parametrization. For example after a real linear coordinate change the parametrization is \([2uv:u^2-v^2:u^2+v^2]\); it covers the complex conic. The identity between the restrictions holds there since it holds on the real parametrization. At a complex point the symbol \(|y|^2\) here denotes the polynomial \(\sum y_i^2\), with no conjugation. In orthonormal eigen-coordinates of \(K\), the equations \(\sum y_i^2=\sum \kappa_i y_i^2=0\) have four distinct projective solutions, all coordinates nonzero. Indeed the vector of squares is determined up to scale by the two equations and each entry is nonzero when the three eigenvalues differ. Independent sign choices modulo a simultaneous sign give four points. Consequently the restriction of \(g_0\) has four simple roots.

At each root the identity forces \(h=0\), and comparing vanishing orders forces \(f=0\) since the squared left side has even order. Neither restriction is identically zero. The quartics for \(f,h\) are therefore each proportional to that for \(g_0\). The proportionality constants are real by evaluation on the real cone. Back in the original coordinates the quadratic-vanishing test gives
\[
                    D^2=\alpha B^2+\beta D
\]
for some real numbers: subtract twice the quadratic for \(h\) from those for \(f\) and \(g_0\). Here \(\alpha\ne0\), since \(D^2\) is positive definite while \(D\) is indefinite. Thus \(D\) commutes with \(B^2\) and with its positive square root \(B\). In particular \(A,B\) are simultaneously orthogonally diagonalizable.

Write their diagonal entries as \(a_i,b_i\) and let \(r_i=a_i/b_i\). The weights \(p_i=b_i^2 x_i^2/\sum b_j^2x_j^2\) run through the positive part of the line
\[
   \sum p_i=1,\qquad \sum (r_i-1)p_i/b_i=0 .
\]
It contains a nontrivial open segment because the factors \(r_i-1\) have both signs. The squared cosine on the segment is \((\sum p_i r_i)^2/(\sum p_i r_i^2)\). Constancy forces both moments to be constant: the square of an affine function of the line parameter can be affine only if that function is constant, and the ratio is positive. Three distinct ratios are impossible because the linear forms with coefficients \(1,r_i,r_i^2\) form an invertible Vandermonde system. If \(r_1=r_2\ne r_3\), constancy of the first moment fixes \(p_3\). The line equation now forces \((r_1-1)/b_1=(r_1-1)/b_2\), and \(r_1\ne1\) by invertibility. Thus \(b_1=b_2\) and \(a_1=a_2\), giving spheroids with a common axis. This actually contradicts the three distinct eigenvalues of \(K\). [Lean check of the three-moment obstruction](../InverseScattering/EllipsoidCrossingMoments.lean)

## A repeated eigenvalue of K

Choose orthonormal coordinates with \(K=\operatorname{diag}(t,t,s)\), where \(s=-\gamma t\), \(\gamma>0\) and \(t\ne0\). Put \(u^2=\gamma/(1+\gamma)\), \(v^2=1/(1+\gamma)\) with positive square roots. Unit upper-cone directions have the form \(y=(u e,v)\), where \(e=(\cos\phi,\sin\phi)\). Let \(M=I+BK\), and write \(B\) in blocks with symmetric transverse block, cross vector \(b\) and last diagonal entry \(c\). The identity becomes \((y\cdot My)^2=C|My|^2\). Its right side has Fourier degree at most two. The degree-four coefficient on the left is the square of the Fourier coefficient at index +2 of \(y\cdot My\). This coefficient must vanish. Only the transverse quadratic term \(t u^2 e^TB_{2\times2}e\) contributes at index two, hence \(B_{2\times2}=aI\) for some \(a>0\).

Set \(L=1+at,\ W=1+cs,\ w=b\cdot e\). Direct multiplication gives
\[
\begin{aligned}
 y\cdot My &= Lu^2+Wv^2+(t+s)uv w,\\
 |My|^2 &= L^2u^2+(W^2+s^2|b|^2)v^2+2uv(Ls+Wt)w+t^2u^2 w^2 .
\end{aligned}
\]
If \(b\ne0\), then \(w\) runs through an interval. The quadratic coefficient gives \(C=(1-\gamma)^2/(1+\gamma)\), hence \(0<\gamma\le3\) and \(\gamma\ne1\). The linear coefficient gives \(\gamma L+W=(1-\gamma)(W-\gamma L)\), or \(W=(\gamma-2)L\). The constant term then gives \(s^2|b|^2=\gamma(3-\gamma)L^2\). Combining,
\[
   \gamma t^2(ac-|b|^2)=-L^2+(\gamma-1)L-1\le0 .
\]
The inequality follows from \(|\gamma-1|\le2\). Positive definiteness requires \(ac>|b|^2\) (the Schur complement), a contradiction. [Lean coefficient comparison and positive-definiteness contradiction](../InverseScattering/EllipsoidCircularCone.lean)

Thus \(b=0\). Both \(B\) and \(A=B+BKB\) have scalar transverse blocks and the same symmetry axis.

## Completing the scattering implication

For the remaining coaxial spheroids and incidence off their common axis, rotation covariance gives identical full far fields for infinitely many distinct incident directions. The fixed-frequency Schiffer argument then distinguishes the obstacles. For clarity, take a nonempty component of the part inside one ellipsoid exterior to the other. Its boundary consists of smooth wall pieces; in this rank-three case the crossing is transverse. The two fields coincide in the connected common exterior (the union of the centered solids is star-shaped). For every rotated incidence the physical field of the other obstacle is a Dirichlet mode on this bounded Lipschitz component. The modes are linearly independent: a finite dependence continues through that obstacle's exterior, but distinct incident plane waves cannot sum to a decaying field. Choose a ray separating their axial frequencies and take the long-interval mean of the squared sum. This contradicts finite Dirichlet multiplicity. For axial incidence the two-reference focal-support argument distinguishes the two spheroids directly. Each prolate (respectively oblate) physical solution continues off its focal segment (respectively disk) and is singular at a dense subset there. If the solutions agree in the far zone, continuation off both supports forces the supports to coincide: a point of one support outside the other would have a neighborhood where the other field was regular, whereas the adjacent sides of the support are accessible off their union. Centered coaxial spheroids with the same focal support are confocal. Distinct levels in one confocal family are strictly nested, so two crossing spheroids cannot be in that case. A ball has singleton focal support in this argument. These continuation and nonremovability results are analytical inputs proved in the earlier spheroid notes. [Two-reference focal-support proof](finite-farfield-tail.md#arbitrary-real-center-finite-residuals-for-two-balls-or-axial-spheroids) In a nonnested pair there is at least one nonspherical reference unless the two spheres are identical or nested. [Prolate case](near-prolate-arbitrary-inner.md) · [Oblate case](near-oblate-arbitrary-inner.md)

Finally, equal volume is equivalent to equal determinant of the positive matrices. If \(A\succeq B\) and their determinants agree, all eigenvalues of \(B^{-1/2}AB^{-1/2}\) are at least one with product one, so \(A=B\). The same holds in the opposite order. Every distinct equal-volume pair therefore falls within the crossing result. Equal volume and common center are assumptions about the comparison class, not quantities recovered here from the wave.


## A volume interval suffices

Fix a center, one measured row and the original positive wavenumber. All compatible ellipsoids with that center are ordered by inclusion by the crossing theorem. A weakly nested distinct matching pair would be strictly nested by the [no-contact theorem](touching-nodal-boundaries.md). For successive distinct candidates their shell volume satisfies
\[
 V_{j+1}-V_j \;\ge\; \Delta_k=\frac{8\pi^4}{3k^3}.
\]
Indeed the real and imaginary parts of the inner physical total field are independent Dirichlet modes on the shell. Independence follows by continuation and the two incoming phases in the far zone. A real combination takes both signs, so its two sign parts are nonzero Dirichlet trials at energy ratio \(k^2\) on disjoint sets. Faber–Krahn bounds each set's volume below by that of a radius-\(\pi/k\) ball. [Sign-set proof and weak boundary details](nodal-count.md#explicit-volume-estimate)

Thus even a known volume **interval of width strictly smaller than** \(\Delta_k\) suffices for single-wave identifiability within the entire class of centered ellipsoids, with no bound on absolute volume or eccentricity. More generally a finite interval of width \(W\) permits at most \(1+\lfloor W/\Delta_k\rfloor\) candidates. A [containing ball from the measured harmonic coefficients](measured-containing-balls.md) supplies an upper volume bound if no volume information is available. These statements still allow several nested ellipsoids with widely spaced volumes for the same datum. [Some comparisons with different centers](translated-ellipsoid-crossings.md)


## Symmetries of a centered realization

Even when the volume is unknown, the row determines the orthogonal symmetries fixing the beam of **every centered ellipsoidal realization**. Translate the known common center to the origin and use the corresponding phase-corrected row. Let an orthogonal transformation \(R\) fix the incident direction. Covariance sends a realizing ellipsoid \(E\) to one with row \(A_E(R^{-1}\omega)\). If this row agrees with the measured row, the two ellipsoids \(E,RE\) have equal volumes, so the theorem gives \(E=RE\). The converse follows by forward uniqueness. For example an observed reflection across a plane containing the beam forces this plane to be a symmetry plane of each centered ellipsoid candidate, regardless of its volume.
