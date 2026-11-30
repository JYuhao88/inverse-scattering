# Averaging wall continuations for several inner components

Let \(D_o\) be a bounded sound-soft obstacle with connected exterior and connected real-analytic boundary \(\Gamma\). Let the smooth inner obstacle \(D_i\Subset D_o\) have connected exterior. Its boundary may have several components. Fix \(k>0\) and one unit traveling incidence \(I(X)=e^{ikd\cdot X}\). The following condition excludes equality of the complete far fields at any shell multiplicities.

Start from one real open wall germ of \(\Gamma\). Suppose there are finitely many loops in its complex continuation that return to the same wall germ. Along each loop assume that
\[
                     Q_y(X)=(X-y)\cdot(X-y)\ne0
                     \qquad (y\in\partial D_i).
\]
Here the dot product is complex bilinear. Assume the paths can be continued from a complex neighborhood of the germ, so that the returned identities hold on a real open wall patch. If for every \(y\in\partial D_i\) some loop gives odd winding of \(Q_y\) about zero, there is no match. There need not be a loop with odd winding at all sources at once. [Complex wall-layer continuation](complex-wall-loop-radiation.md) · [Opposed-atom obstruction](opposed-atomic-projection.md)

## Cancellation by averaging the returned identities

Under matching, the physical inner total field is zero on \(\Gamma\). Let \(g\) be its physical outward obstacle normal derivative. The outgoing layer formula gives
\[
 I(X)=\int_{\partial D_i}\frac{e^{ik\sqrt{Q_y(X)}}}{4\pi\sqrt{Q_y(X)}}g(y)\,dS_y
 \qquad (X\in\Gamma),
\]
initially with positive square roots. Strict separation gives a holomorphic outgoing layer near the real germ. Along a loop the square root can be continued by finitely many local steps uniformly over the compact source wall. At each step a common positive lower bound on \(|Q_y|\) allows the holomorphic continuation of the integral. The return root differs from the positive root by the sign \(\chi(y)=(-1)^{\operatorname{wind}(Q_y)}\). By continuity and integer-valuedness this sign is constant on each connected source component \(\Sigma_j\).

For a real \(X\in\Gamma\) put \(r=|X-y|\) and write \(C_j(X)\) and \(D_j(X)\) for the layers on \(\Sigma_j\) with kernels \(\cos(kr)/(4\pi r)\) and \(\sin(kr)/(4\pi r)\), respectively, both with density \(g\). The cosine kernel changes sign under \(r\mapsto-r\). The sine kernel is an entire function of \(Q_y\) and is invariant. Concatenating loops multiplies their signs componentwise. Every element of the finite generated group \(G\subset\{1,-1\}^N\) therefore gives the returned identity
\[
                      I=\sum_{j=1}^N \chi_j C_j+i\sum_{j=1}^N D_j
                      \qquad (\chi\in G)
\]
on a common real open patch. One can shrink the patch to work for a finite collection of concatenations representing \(G\). If some loop flips component \(j\), multiplication by its sign vector pairs the elements of \(G\) with opposite \(j\)-th signs. The average of that coordinate is consequently zero. Averaging gives \(I=i\sum_j D_j\) on the patch. For instance the signs that flip components \(\{1,2\}\) and \(\{2,3\}\) suffice for three components, even though all three coordinate signs cannot simultaneously be negative in their generated group.

The identity
\[
 \frac{\sin(k|X-y|)}{4\pi |X-y|}
   =\frac{k}{16\pi^2}\int_{S^2}e^{ik\omega\cdot(X-y)}\,dS_\omega
\]
shows that \(\sum_j D_j\) is an entire Herglotz wave with a smooth density. It follows that \(I-i\sum_jD_j\) vanishes on \(\Gamma\) by real-analytic continuation on the connected wall. This contradicts the [opposed-atom theorem for a corrected traveling wave](opposed-atomic-projection.md). That theorem requires only an integrable angular correction and a bounded wall. The proof uses neither the multiplicity of a shell eigenvalue nor any bound on the inner Neumann density.

## Prescribed small components in a spheroid

Fix an outer spheroid of equatorial radius \(a>0\) and axial semiaxis \(b>0\). Choose finitely many distinct axial interior centers \(y_j=(0,0,c_j)\), \(|c_j|<b\). For a round outer sphere assume \(c_j\ne0\), and for a prolate spheroid assume \(c_j^2\ne b^2-a^2\). For an oblate spheroid every axial interior center is allowed. There is a positive \(\epsilon\), depending only on the outer wall and the chosen centers, such that every nonempty smooth strict inner with connected exterior and
\[
                         \partial D_i\subset\bigcup_j B_\epsilon(y_j)
\]
is distinguished by a single traveling incident plane wave at every \(k>0\) and every direction. In particular the inner obstacle may consist of several small bodies of revolution with common axis. For a mirror-symmetric configuration the finite center list can be invariant under \(c\mapsto-c\).

Use the complex meridian \(X=(a\sin\theta,0,b\cos\theta)\), written rationally in \(w=e^{i\theta}\in\mathbb C^*\). The squared distance for an axial center \(c\), as a function of \(q=(w+w^{-1})/2\), is
\[
                  a^2+(b^2-a^2)q^2-2bcq+c^2 .
\]
When \(a\ne b\), its discriminant is \(4a^2(c^2-b^2+a^2)\), nonzero at each chosen center. When \(a=b\) and \(c\ne0\) it is a nonconstant linear polynomial. Its values at \(q=\pm1\) are \((b\mp c)^2>0\). A simple root in \(q\) thus lifts to a simple root at some \(w\in\mathbb C^*\), since the derivative of \(w\mapsto(w+w^{-1})/2\) vanishes only at \(\pm1\). This applies to each center.

Use the same base point \(w=i\) for all loops. For each center choose a small circle around one simple root, and a stem to it avoiding all the zeros of all centers and \(w=0\). The circle may enclose a coincident root of another center. The finite family of rational functions has no other obstructions to choosing these paths. The selected center has winding one. On the finite compact family of stem-and-circle loops all squared distances for the centers are bounded away from zero. Continuity gives a common radius \(\epsilon>0\) preserving this fact and the winding under perturbation of a center to any source point in its ball. Shrink the balls to lie strictly inside the outer obstacle and to be pairwise disjoint. The holomorphic two-variable parametrization of the spheroid is obtained by allowing the meridian to rotate,
\[
                        X=(a\sin\theta\cos v,a\sin\theta\sin v,b\cos\theta).
\]
Near \(w=i,v=0\) it is a wall chart. Small changes of \(v\) preserve the contour clearances and signs. Base points \(w\) near \(i\) can use a short stem to \(i\) and its retracing, giving the returned identity on an open real wall patch. This proves the stated uniform geometric condition.

## Axial centers in nonspheroidal polynomial walls

The meridian argument also applies when the outer solid is bounded by \(\rho^2=P(z)\), \(z\in[z_-,z_+]\), where \(P\) is a real polynomial positive on the open interval with simple zeros at \(z_-,z_+\). These hypotheses give a smooth connected analytic wall, including at its two poles by the analytic implicit equation for \(z\) in terms of \(\rho^2\).

For an axial center \(c\in(z_-,z_+)\) the squared distance on the complex meridian \(w^2=P(z)\) is \(Q_c=P(z)+(z-c)^2\). If \(Q_c\) has a repeated zero, at that point one has
\[
                  c=z+\frac{P'(z)}2,\qquad P'(z)^2+4P(z)=0.
\]
The second polynomial is nonzero, since \(P\) is positive at real points of the interval. It has finitely many complex roots. Exclude the corresponding finite real list of centers, and also the possibility of a constant \(Q_c\). In degree at least three the latter is impossible, and in degree two it can occur at at most one center. Each remaining center gives a simple zero of \(Q_c\) with \(P(z)\ne0\), since \(P(z)=0=Q_c\) would give \(z=c\), contrary to \(P(c)>0\).

The normalized complex meridian is a connected Riemann surface, because \(w^2=P(z)\) is irreducible over \(\mathbb C(z)\) by the simple real zeros of \(P\). Away from the finitely many zeros of \(P\), it is the usual unbranched two-sheeted square-root cover. That punctured cover is already connected: traversing a small loop about either simple real zero interchanges the two sheets. Deleting the finitely many zeros of all \(Q_c\) still allows paths between any points in the remaining surface. Choose the stem-and-circle contours from a common real meridian point to one simple zero per center. The small circle at a zero lies on a regular chart of the cover and gives winding one for its center. Varying the complex azimuth through the map \((z,w,v)\mapsto(w\cos v,w\sin v,z)\) provides the transverse surface chart and preserves the compact path clearances. The same small-ball conclusion follows for any prescribed finite list of centers outside the finite exceptional set.

For example, \(P(z)=(1-z^2)(1+z^4/4)\) has the required physical interval \((-1,1)\) and is nonspheroidal. At \(c=0\) the center polynomial is \(1+z^4/4-z^6/4\). Its derivative is \(z^3(1-3z^2/2)\), whose zeros give polynomial values \(1\) or \(28/27\). Hence even the central location is admissible, and one may also choose any finite number of sufficiently near, distinct axial locations, with symmetric configurations available by using opposite pairs.

## Off-axis locations for a general analytic wall of revolution

Let \(\Gamma\) be any connected compact analytic wall of revolution with connected exterior. Prescribe finitely many interior centers away from the axis. Choose one wall circle of radius \(\rho>0\) and height \(z_0\), and let \(w=e^{i\varphi}\) be its complex azimuth. For an interior source center \((b\cos\psi,b\sin\psi,z_c)\), \(b>0\), its squared distance along this circle is
\[
    Q(w)=\rho^2+b^2+(z_0-z_c)^2-\rho b(e^{-i\psi}w+e^{i\psi}w^{-1}).
\]
The constant term is strictly greater than \(2\rho b\) because the center does not lie on the wall. Consequently the two roots are distinct nonzero finite points, one inside the unit circle and the other outside. Use one simple root per center and choose loops with a common real base on the unit circle as above. Varying the meridional chart parameter locally gives the transverse germ. Again all strict inner obstacles with their boundary contained in sufficiently small balls about the prescribed centers are excluded at every \(k>0\). This includes walls of torus topology. These localized off-axis inner components can be nonsymmetric.

## A partial-loop test using the outer scattering phase

The same averaging extracts a cosine layer even when some inner components are never flipped. Write \(G\) for the sign group above and \(\chi_j:G\to\{1,-1\}\) for its coordinate characters. Fix a nontrivial character \(\vartheta\) occurring among them and let \(J=\{j:\chi_j=\vartheta\}\). Multiply every returned identity by \(\vartheta(\chi)\) and average over \(G\). The average of a nontrivial character is zero, and the average of \(\vartheta\chi_j\) is one exactly when \(\chi_j=\vartheta\). This gives
\[
                           C_J:=\sum_{j\in J}C_j=0
                           \qquad \text{on }\Gamma .
\]
The layer is real analytic near the entire connected outer wall, since it is separated from its sources, so the open-patch identity propagates. With just one loop, \(J\) is the union of all flipped components.

Suppose this class consists of the complete boundaries of finitely many disjoint smooth inner solids, a condition satisfied in the separated-component examples above. Use the outgoing and incoming layers \(S_J^+,S_J^-\) on these boundaries, with density \(g\) in both. Put \(D_J=(S_J^+-S_J^-)/(2i)\). Then
\[
                  D_J+iS_J^+=i C_J=0\quad\text{on }\Gamma .
\]
In the outer exterior this is a physical total field for the smooth Herglotz incidence \(D_J\), since \(iS_J^+\) is outgoing. Let \(A_J\) be the outgoing amplitude of \(S_J^+\), with coefficient \(r^{-1}e^{ikr}\). The formula for the sine kernel shows that the angular density of \(D_J\) is \(h_J=kA_J/(4\pi)\). The outgoing part of this incident Herglotz field is \((2\pi/(ik))h_J=A_J/(2i)\). Its sum with the scattered coefficient \(iA_J\) is \(-A_J/(2i)\). In the normalization \(S_o=I+(ik/(2\pi))F_o\), where \(F_o\) is the outer far-field operator, this means \(S_o h_J=-h_J\). [Herglotz and scattering normalizations](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel)

If \(A_J=0\), Rellich and continuation give \(S_J^+=0\) in the connected exterior of the selected solids. That exterior is connected if the exterior of the full separated union is connected: adding an omitted solid and its boundary to the exterior of the full union connects it through an exterior collar, and the omitted solids have positive distance from the retained ones. The layer's continuous trace is therefore zero on the selected boundaries. Inside each selected solid it solves the homogeneous Helmholtz equation and has outward normal derivative \(g\), by the single-layer jump and vanishing from outside. The physical total field cannot have zero normal derivative on an open patch of its own wall, by the zero Dirichlet data and boundary Cauchy uniqueness. Thus the layer is a nonzero Dirichlet eigenfunction at \(k^2\) on each selected solid.

In particular, a single partial flip excludes matching if the outer scattering operator has no eigenvalue \(-1\) and at least one flipped solid is nonresonant for the interior Dirichlet problem. The other inner components need no winding condition. More generally, count the nontrivial character classes containing at least one nonresonant solid. Their \(h_J\) are linearly independent: if a linear combination has zero amplitude, use the same Rellich, jump and nonresonance argument on one nonresonant solid in each class to kill its coefficient. Thus the multiplicity of the outer scattering eigenvalue \(-1\) at a match must be at least the number of these classes. This bound uses a different spectrum from the even and odd shell multiplicities.

For fixed outer geometry, the positive frequencies at which \(-1\) is an eigenvalue are locally finite. Indeed \(S_o(k)+I\) is \(2I\) plus an analytic compact family near the positive real axis. The exterior combined-field construction supplies this analyticity and makes \(F_o(k)\) bounded down to \(k=0\) by using a fixed nonzero coupling parameter in the Laplace limit. Thus \(S_o(k)+I\) is invertible for small positive \(k\), and analytic Fredholm on a connected neighborhood of the positive real axis gives discreteness. For a fixed geometry and an admissible partial loop, the dichotomy leaves only a discrete union of outer phase frequencies and interior Dirichlet frequencies of any one chosen flipped component. The all-components criterion above excludes these frequencies as well when its stronger winding coverage holds.

For a connected source wall the sign of each admissible loop is constant over the whole wall. In that case the condition reduces to a single uniform odd loop. Thus the averaging criterion enlarges the multiple-component class and leaves open the general connected-wall problem at double or higher multiplicity.

[ComponentMonodromyAveraging.lean](../InverseScattering/ComponentMonodromyAveraging.lean) verifies both finite sums directly: the unweighted cancellation under complete coverage and the character-weighted extraction of each nontrivial class. The wall continuation and scattering applications are the analytic inputs above.
