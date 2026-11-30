# Equatorial and axial tests for a nested symmetric pair

Let \(D_{\rm in}\) and \(D_{\rm out}\) be strictly nested smooth sound-soft obstacles, invariant under rotations about the \(z\)-axis and under reflection in \(z=0\), with connected exteriors. Fix \(k>0\). All fields and traces below are obtained from the inner obstacle.

Let \(u_{\rightarrow}\) be its total field for incidence \(e^{ikz}\), and let \(u_{\leftarrow}\) be its total field for \(e^{-ikz}\). Forward uniqueness gives \(u_{\leftarrow}(\rho,z)=u_{\rightarrow}(\rho,-z)\). Set

\[
 E=\tfrac12(u_{\rightarrow}+u_{\leftarrow}),\qquad
 O=\tfrac1{2i}(u_{\rightarrow}-u_{\leftarrow}),\qquad
 F(\rho)=E(\rho,0),\quad H(\rho)=\partial_z O(\rho,0),
\]

where \(\rho=\sqrt{x_1^2+x_2^2}\). The standing-wave incidences of \(E\) and \(O\) are \(\cos(kz)\) and \(\sin(kz)\), respectively. The total fields have even and odd reflection parity. If the two obstacles have the same complex far field for \(e^{ikz}\), Rellich uniqueness and symmetry give \(E=O=0\) on both shell boundaries. The real and imaginary parts in each standing-wave sector are independent by the real-phase argument in the [uniqueness notes](uniqueness.md#axial-incidence-with-a-common-mirror-plane). The two parity sectors intersect only at zero, so these give four independent real shell solutions. The tests below use their actual values and do not make a simplicity assumption at \(k^2\).

## A primitive test from the half-shell

Write \(\Omega^+=(D_{\rm out}\setminus\overline{D_{\rm in}})\cap\{z>0\}\) and \(A=(D_{\rm out}\setminus\overline{D_{\rm in}})\cap\{z=0\}\). At any point on the intersection of a shell boundary with the mirror plane, its unit normal is fixed by reflection and is horizontal. The plane meets the shell boundaries transversely, so \(\Omega^+\) has piecewise smooth Lipschitz boundary. Edges have zero surface measure.

Put \(F_1=\operatorname{Re}F\), \(F_2=\operatorname{Im}F\), \(H_1=\operatorname{Re}H\), and \(H_2=\operatorname{Im}H\). For each \(i,j\in\{1,2\}\), apply Green's second identity on \(\Omega^+\) to the corresponding real components \(E_i,O_j\). The divergence of \(E_i\nabla O_j-O_j\nabla E_i\) is zero. Both factors vanish on the obstacle surfaces. On the planar face, the outward normal is \(-e_z\) and \(O_j=0\), so the integrand there is \(-F_i H_j\). Consequently matching forces

\[
 \int_A F_i H_j\,dA=0\quad (i,j\in\{1,2\}).
\]

When both obstacles are star-shaped about the origin with smooth single radial graphs, \(A\) is a single annulus. Let \(r_a\) be the inner equatorial radius and \(R>r_a\) a proposed outer equatorial radius. The condition is

\[
 P_{ij}(R)=0\quad(i,j\in\{1,2\}),\qquad
 P_{ij}(s)=\int_{r_a}^{s}\rho F_i(\rho)H_j(\rho)\,d\rho .
\]

The factor \(2\pi\) from the planar area element cancels. Without the single-annulus hypothesis the condition uses the whole planar cut. The gradients of the scattered fields, like the fields, are \(O(\rho^{-1})\) on the equatorial ray. One can differentiate the exterior single-layer representation since the source surface is compact and the Helmholtz kernel and its observation derivative are \(O(\rho^{-1})\) in this region. Hence \(F_1=1+O(\rho^{-1})\), \(H_1=k+O(\rho^{-1})\), and \(P_{11}(s)=ks^2/2+O(s)\). In particular \(P_{11}\) is positive and strictly increasing at sufficiently large \(s\). Any interval on which \(F_1H_1\ge0\), with a positive value somewhere, also gives a strict positive integral over that interval. The Green identity by itself gives no fixed sign on an arbitrary full candidate annulus. [Colton–Kress, Green representation and sound-soft single-layer formula (2.20)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

For a quantitative upper bound on candidate radii, let \(M\) satisfy \(\overline{D_{\rm in}}\subseteq\overline B_M\), and let \(g_E\) be the inner normal derivative of the total field \(E\) taken in the outward direction of the inner obstacle. For \(\rho>M\), the single-layer formula gives

\[
 |F(\rho)-1|\le\frac{\|g_E\|_{L^1(\partial D_{\rm in})}}{4\pi(\rho-M)}.
\]

In particular \(F_1(\rho)>0\) for \(\rho>M+\|g_E\|_{L^1}/(4\pi)\), which bounds all possible matching radii using the inner solution. [Colton–Kress, formula (2.20)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

## Equatorial roots and curvature

At an outer equatorial circle \(\rho=R\), rotation and reflection force the normal to be horizontal and radial. The circle cannot meet \(\rho=0\), where a rotation-invariant normal would instead be vertical. A neighborhood of the circle has a meridian graph \(\rho=R+\alpha z^2+O(z^4)\), even in \(z\). Under matching the outer boundary is analytic by the [nested-boundary argument](analytic-boundary.md). Vanishing of \(E\) on the graph gives \(F(R)=0\). Vanishing of \(O\), or equivalently of the analytic quotient \(O/z\) away from the plane and then by continuity on it, gives \(H(R)=0\).

Use the conjugated fields \(\widetilde E=\sqrt{\rho}E\), \(\widetilde O=\sqrt{\rho}O\). They satisfy

\[
 \partial_z^2 W+\mathcal P W=0,\qquad
 \mathcal P=\partial_\rho^2+k^2+\frac1{4\rho^2},
\]

where the potential term follows by direct differentiation of \(W/\sqrt{\rho}\) in the cylindrical Laplacian. Write \(f=\sqrt{\rho}F\), \(h=\sqrt{\rho}H\). The exact analytic Cauchy series near an equatorial point in the inner exterior are

\[
 \widetilde E(\rho,z)=\sum_{j\ge0}\frac{(-1)^j z^{2j}}{(2j)!}\mathcal P^j f(\rho),
 \qquad
 \frac{\widetilde O(\rho,z)}z=\sum_{j\ge0}\frac{(-1)^j z^{2j}}{(2j+1)!}\mathcal P^j h(\rho).
\]

These follow by differentiating in \(z\) and using parity. A nontrivial even or odd field cannot have identically zero corresponding equatorial Cauchy trace on an open interval, by these series and continuation. Let \(m,n\) be the orders of the roots of \(f,h\) at \(R\), and \(f_j,h_j\) their Taylor coefficients at \(R\). Under matching, both numbers are finite and odd. To see this, put \(x=\rho-R\) and \(w=x+iz\). For either field, the homogeneous Taylor terms of degrees \(d,d+1\), starting at its leading order \(d\), are harmonic polynomials. Indeed, the remaining potential term is analytic and contributes only at degree \(d\) and above. Even parity gives a leading term proportional to \(\operatorname{Re}(w^d)\), and odd parity gives a leading term proportional to \(\operatorname{Im}(w^d)\). The proportionality constants may be complex. For the even field \(d=m\), and for the odd field \(d=n+1\), as follows from restriction or differentiation on \(z=0\). The vertical tangent \(x=0\) lies in the nodal set of the leading term. Thus \(m\) is odd and \(n+1\) is even.

Evaluate the first two homogeneous terms on \(x=\alpha z^2+O(z^4)\). For the even field they are \(f_m\operatorname{Re}(w^m)\) and \(f_{m+1}\operatorname{Re}(w^{m+1})\). For the odd field they are \(h_n\operatorname{Im}(w^{n+1})/(n+1)\) and \(h_{n+1}\operatorname{Im}(w^{n+2})/(n+2)\). In each case the signs of the relevant powers of \(i\) differ between the two contributions. Comparing degree \(m+1\), respectively \(n+2\), gives

\[
 \alpha=\frac{f_{m+1}}{m f_m}
        =\frac{h_{n+1}}{(n+2)h_n}\in\mathbb R.
\]

In the simple-root case this reads \(2\alpha=(F''+F'/R)/F'=(H''+H'/R)/(3H')\), all at \(R\). The formula with \(m,n\) applies also at higher-order complex roots.

## One candidate meridian per equatorial radius

Fix a possible matching radius \(R\) and rotate the complex phase of \(\widetilde E\) so the real part has first term \(c\operatorname{Re}(w^m)\) with \(c>0\). Write that real analytic part as \(V(x,z)\). Its leading zero directions are distinct lines. To isolate the vertical one, set \(x=zt\) and divide \(V(zt,z)\) by \(z^m\). The quotient extends analytically in \((t,z)\) and equals \(c\operatorname{Re}(t+i)^m\) at \(z=0\). Its derivative at \((0,0)\) in \(t\) is \(cm\operatorname{Re}(i^{m-1})\ne 0\). The real analytic implicit function theorem gives a unique branch \(t=t(z)\) near zero. A smooth meridian with vertical tangent lies in this branch if it matches, since \(x/z\to0\). The graph \(x=zt(z)\) is even by reflection and branch uniqueness. Other nodal directions do not provide extra meridians with vertical tangent. The second field and the remaining real component of the first must vanish on this same graph. Their full local checks can be obtained by substituting the graph into the Cauchy series.

The candidate radii form a finite set for any fixed smooth inner obstacle in this symmetry class. In the mirror plane, the smooth inner boundary intersects transversely in a compact one-dimensional manifold. The intersection avoids the axis by the normal argument above. Its connected components are circles, since a rotation orbit is open and closed in its component. A compact manifold has finitely many components, as they form an open cover. Thus the equatorial radii in the inner exterior form finitely many intervals, possibly including the axis as an endpoint. A connected mirror-invariant outer boundary must have an equatorial point, since its connected set of heights is invariant under \(z\mapsto-z\). Such an intersection gives at least one equatorial circle with radius in the inner exterior.

On each exterior radial interval, \(F_1\) is real analytic and is not identically zero. If it vanished on any open radial subinterval away from the axis, even parity would provide both zero Cauchy data on the equator there. The recurrence and interior analyticity would give \(\operatorname{Re}E=0\) in an open subset of the physical exterior, and unique continuation in the connected exterior would contradict \(F_1\to1\) at infinity.

The zeros cannot accumulate at any endpoint on the inner boundary either. Smooth Dirichlet regularity gives a smooth one-sided jet of \(F_1\) at each such endpoint; the side can be either toward larger or toward smaller radii. An accumulation of zeros on its exterior side would make this jet flat by Taylor expansion. Even parity and the Helmholtz recurrence would then make all meridional jets of \(\operatorname{Re}E\) vanish at the corresponding inner boundary point. The recurrence applies up to this point by limits from the exterior. Axial invariance converts meridional flatness into Cartesian flatness because the radius is positive.

The harmonic lift \(e^{kt}\operatorname{Re}E(x)\) on \((\mathbb R^3\setminus\overline{D_{\rm in}})\times\mathbb R\) would then be flat at a smooth boundary point with homogeneous Dirichlet data. Boundary strong unique continuation for harmonic functions excludes this for a nonzero field. The boundary theorem applies to the lift in dimension four. If the inner boundary is analytic locally, analytic elliptic boundary regularity also excludes accumulation by extending \(F_1\) through that endpoint. At an axis endpoint in the exterior, the signed Cartesian radial restriction is analytic through the axis and cannot vanish on an interval. Finally, the uniform far limit excludes zeros sufficiently far out. These endpoint facts and the finite interval decomposition give the claimed finite list of exterior roots of \(F_1\). [Kenig–Zhao, Theorem 1.1](https://arxiv.org/pdf/2107.06324) · [Morrey–Nirenberg, analytic elliptic boundary regularity](https://doi.org/10.1002/cpa.3160100204)

A connected analytic outer boundary is determined by the germ of an open patch. At a limit of common patches of two compact embedded analytic boundaries, both surfaces contain the limit point and have the same tangent plane there. Their local analytic graphs over that tangent plane agree on an open subset and hence near the limit point by the identity principle. The common-patch set is therefore both open and closed in either surface. Thus a fixed inner obstacle has finitely many possible matching connected outer boundaries, with at most one per candidate radius. The common-root and jet tests apply at each equatorial circle. The primitive test above applies when the cut is one annulus. For a general meridian the Green identity uses the sum over all cut components.

Any surviving meridian germ must still extend to a closed nested surface on which the total field vanishes. If it does and the outer exterior is connected, the restriction of the inner total field solves the outer forward problem with the same incidence, and the far fields agree. The finite reduction gives a way to rule out all such surfaces for a given inner obstacle if its candidate list can be exhausted. The argument does not show that the list is empty for every inner obstacle.

## Lean coverage

The [physical meridian construction](../InverseScattering/PhysicalMeridianFlux.lean) provides the chart pullback and the real components of each complex standing wave. The [real-pair equatorial flux theorem](../InverseScattering/EquatorialFlux.lean) integrates each of the four pairings over the full cut, given regular weighted currents and their boundary jets. The [analytic zero-set lemmas](../InverseScattering/EquatorialCandidates.lean) treat both bounded radial components and the unbounded ray; on each they take nonvanishing near the ends as input. The boundary strong unique continuation, analytic nodal branch and global continuation arguments above supply the remaining geometric steps on paper.

## A separate pole test

At an upper pole of an outer star-shaped meridian, smooth rotational invariance gives a graph \(z=z_0+\beta\rho^2+O(\rho^4)\). For either standing field or any nonzero complex linear combination of them, let \(W(z)=u(0,z)\) be its axial value. Axisymmetric analyticity near the pole gives

\[
 u(\rho,z)=\sum_{j\ge0}\frac{(-1)^j\rho^{2j}}{4^j(j!)^2}
                  (\partial_z^2+k^2)^j W(z).
\]

The recurrence follows since the radial cylindrical Laplacian on \(\rho^{2j}\) is \(4j^2\rho^{2j-2}\). In particular the pole requires a common zero of both standing fields on the axis. If a field's axial root has order \(\ell\) with coefficients \(w_\ell,w_{\ell+1}\), its first two homogeneous terms are the zonal harmonic polynomials of degrees \(\ell,\ell+1\) with those axial coefficients. The horizontal tangent forces \(P_\ell(0)=0\), so \(\ell\) is odd, where \(P_\ell\) here is the Legendre polynomial. Evaluating the two terms on the graph, and using \(P_\ell'(0)=-(\ell+1)P_{\ell+1}(0)\), gives

\[
 \beta=\frac{w_{\ell+1}}{(\ell+1)w_\ell}\in\mathbb R.
\]

For a simple root this is \(\beta=W''(z_0)/(4W'(z_0))\). The two standing fields must give the same \(\beta\); these pole conditions provide independent checks on the continuation of a candidate meridian. [DLMF, Legendre recurrence and derivative identities](https://dlmf.nist.gov/14.10)

## A six-derivative test and an order-ten Wronskian

At any axis point \(p=(0,0,z_0)\) in the inner exterior where a smooth rotationally invariant matching outer boundary meets the axis, form four real **axis** profiles \(f_j(t)\) from \(\operatorname{Re}E,\operatorname{Im}E,\operatorname{Re}O,\operatorname{Im}O\) at \((0,0,z_0+t)\). These four germs are linearly independent: a linear combination vanishing on an axis interval gives a zero three-dimensional germ by the cylindrical recurrence above. Continuation and the independent even and odd standing modes exclude such a relation. The obstacle may have arbitrary shell multiplicities.

The \(7\times4\) real matrix \((f_j^{(n)}(0))_{0\le n\le6,\,1\le j\le4}\) must have rank at most three. Thus a single nonzero \(4\times4\) minor rules out this pole regardless of the outer graph's unknown curvature or higher derivatives. There is also a scalar test. Define on the exterior axis interval
\[
 {\cal W}(t)=\det\bigl(f_j^{(i)}(t)\bigr)_{\ 0\le i\le3,\,1\le j\le4}.
\]
At the proposed pole, \({\cal W}^{(i)}(0)=0\) for every \(0\le i<10\). The Wronskian is not identically zero on the interval. This test applies when the outer boundary meets the axis; a toroidal comparison avoiding the axis requires a different test.

To see the rank restriction, write the shared analytic pole graph as \(z=z_0+H(s)\), \(s=\rho^2,\ H(0)=0\). In the radial Taylor series \(U(s,t)=\sum_a s^a g_a(t)\) the equation is \(4(sU_{ss}+U_s)+U_{tt}+k^2U=0\). Thus \(4(a+1)^2g_{a+1}=-(\partial_t^2+k^2)g_a\) with \(g_0=f\). If every coefficient below \(2j\) of an axis germ \(f\) vanishes, the coefficient of \(s^j\) in \(U(s,H(s))\) is
\[
 \frac{(-1)^j(2j)!}{4^j(j!)^2}\,[t^{2j}]f .
\]
In fact for \(a<j\), \(g_a\) vanishes to order at least \(2j-2a\), and substitution of \(H\) preserves that lower bound. Multiplying by \(s^a\) gives order greater than \(j\). The single remaining term gives the displayed coefficient, which must vanish on the common graph. This applies to every real linear combination of the four germs. Killing the three odd coefficients of degrees \(1,3,5\) in four unknowns therefore kills **all** coefficients through degree six.

More generally, the coefficient directions killing the first \(j\) odd coefficients have codimension at most \(j\). The same pivot shows that these directions kill every coefficient below \(2j+1\). Choosing independent directions along this decreasing sequence of subspaces gives a basis with successive lower bounds \(1,3,5,7\) on the orders. In its Wronskian, the column lower bounds add to sixteen, and the four derivative orders subtract at most six. A constant change of basis multiplies the Wronskian by a nonzero scalar. Its nonidentity follows also from Taylor elimination to distinct finite leading orders: the coefficient of the lowest possible degree is the product of the leading coefficients times their Vandermonde determinant. The same argument in each two-dimensional equatorial parity sector gives order at least three for the Wronskian of the real and imaginary equatorial traces \(f\), respectively \(h\), at a matching equatorial crossing. [Bostan–Dumas, analytic Wronskians](https://arxiv.org/abs/1301.6598)

Lean checks the radial PDE coefficient extraction, substitution into a shared graph, adapted-basis construction and the two pole certificates in the original four coordinates. Its inputs are the Taylor series of the four meridians satisfying the formal Helmholtz equation and vanishing on the common formal graph. Deriving these identities from physical analytic fields in Cartesian coordinates uses the coordinate and boundary arguments above. [Pole Helmholtz equation](../InverseScattering/PoleHelmholtz.lean) · [Wronskian divisibility](../InverseScattering/PoleJets.lean) · [Four-field theorem](../InverseScattering/AdaptedPoleBasis.lean)
