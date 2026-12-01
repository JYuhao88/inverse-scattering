# Focal sets forced inside a matching inner obstacle

Fix \(k>0\) and one axial incident plane wave \(e^{ikz}\). Let the reference **outer** sound-soft obstacle be a prolate or oblate spheroid of revolution with focal parameter \(c>0\), centered at the origin. Let a smooth bounded sound-soft obstacle with connected exterior lie strictly inside the spheroid. If its full complex far field agrees with that of the spheroid, the following necessary conditions hold.

- For a prolate outer spheroid, the **closed focal segment** \(\{(0,0,z): |z|\le c\}\) lies in the open inner obstacle. The inner obstacle also inherits rotations about the polar axis. Its symmetry need not be assumed.
- For an oblate outer spheroid, the **closed focal disk** \(\{z=0,\ x_1^2+x_2^2\le c^2\}\) lies in the open inner obstacle if the latter is mirror-symmetric or strictly convex. Here mirror symmetry means reflection in \(z=0\).

These restrictions hold at every frequency and allow arbitrary shell eigenspace multiplicities. For instance any inner ball containing the focal set in its interior must have radius greater than \(c\), even if its center is displaced. If the shortest semiaxis of the outer spheroid is at most \(c\), an inner ball has radius at most \(c\), so there is no matching strictly interior ball. In terms of the ratio of longest to shortest semiaxes, this exclusion applies from \(\sqrt{2}\) upwards for either type of spheroid.

## Continuation from a spheroid

Write \(\sigma=1\) for prolate and \(\sigma=-1\) for oblate, \(\gamma=kc\), and use the radial and angular variables \(\xi,\eta\) with
\[
 \rho=c\sqrt{\xi^2-\sigma}\sqrt{1-\eta^2},\qquad
 z=c\xi\eta,\qquad -1\le\eta\le1 .
\]
The reference boundary is \(\xi=b\), with \(b>1\) in the prolate case and \(b>0\) in the oblate case. Away from the corresponding focal set, the chart can be written globally with \(\omega\in S^2\), \(\omega_3=\eta\), as
\[
 X(\xi,\omega)=c\bigl(\sqrt{\xi^2-\sigma}\,\omega_1,\sqrt{\xi^2-\sigma}\,\omega_2,\xi\omega_3\bigr).
\]
For fixed \(x\) outside the focal set, the equation \(\rho^2/[c^2(\xi^2-\sigma)]+z^2/(c^2\xi^2)=1\) has one root in the stated radial range. Its left-hand side decreases strictly there, with limit greater than one at the lower endpoint and zero at infinity. The implicit function theorem makes the inverse smooth, including on the axis. The symmetry of the direct problem makes the field zonal. Multiplying the Helmholtz equation by the appropriate metric factor gives the equations
\[
 A S_n=\lambda_n S_n,\qquad A=-\frac{d}{d\eta}\left((1-\eta^2)\frac{d}{d\eta}\right)
                                    +\sigma\gamma^2\eta^2,\qquad
 \big(p R_n'\big)'=(\lambda_n-\gamma^2\xi^2) R_n,\quad p(\xi)=\xi^2-\sigma .
 \tag{1}
\]
We use real, regular angular eigenfunctions \(S_n\) orthonormal in \(L^2(-1,1;d\eta)\), chosen of definite parity. They are the zonal eigenfunctions of the corresponding smooth potential perturbation of \(-\Delta_{S^2}\). Min–max gives \(|\lambda_n-n(n+1)|\le\gamma^2\) when numbered in increasing order. Elliptic estimates give polynomial bounds in \(n+1\) on each fixed spherical Sobolev or smooth norm. [DLMF prolate chart](https://dlmf.nist.gov/30.13) · [DLMF oblate chart](https://dlmf.nist.gov/30.14) · [DLMF angular orthogonality and completeness](https://dlmf.nist.gov/30.4)

Let \(R_n\) be the radial coefficient of the actual total field, and \(g_n=R_n'(b)\). Then \(R_n(b)=0\). Every \(g_n\) is nonzero. Indeed a nontrivial regular \(S_n\) has \(S_n(\pm1)\ne0\) by its regular singular equation. Projection of the incident field at large \(\xi\), followed by two integrations by parts, gives
\[
 R_n^{\rm inc}(\xi)=
    \frac{S_n(1)e^{i\gamma\xi}-S_n(-1)e^{-i\gamma\xi}}{i\gamma\xi}
    +O(\xi^{-2}).
\]
The outgoing correction has only an \(e^{i\gamma\xi}/\xi\) term at this order, since \(|x|=c\xi+O(\xi^{-1})\) uniformly on a spheroidal slice. Thus the mode is nontrivial, and \(R_n(b)=R_n'(b)=0\) would contradict ODE uniqueness. This also applies to every odd mode of the odd standing-wave field \(O=(u-u\circ S)/(2i)\), with \(S\) reflection in \(z=0\). See the [incoming coefficient argument](confocal-spheroids.md#a-boundary-test-for-every-sufficiently-high-degree).

### Why the physical Cauchy coefficients decay rapidly enough

Let \(P_L\) project onto the first \(L+1\) ordinary Legendre modes of degrees \(0,\ldots,L\), and write \(A_0=-\frac{d}{d\eta}((1-\eta^2)\frac{d}{d\eta})\). Multiplication by \(\eta^2\) couples degrees differing by at most two, by the Legendre recurrence. Since \(A_0\) commutes with \(P_L\), the angular equation gives
\[
 \|P_L S_n\|_2
 \le \frac{\gamma^2}{\lambda_n-L(L+1)}\,\|P_{L+2}S_n\|_2
 \qquad \big(\lambda_n>L(L+1)\big).
\]
Iterating from \(L=\lfloor n/4\rfloor\) until \(L\) reaches about \(n/2\) gives \(O(e^{-d n\log(n+2)})\) for some \(d>0\): each of a number proportional to \(n\) of the factors is at most \(C/(n+1)^2\). The Taylor polynomials for \(e^{i\gamma b\eta}\) and \(i\gamma\eta e^{i\gamma b\eta}\) approximate these functions in \(L^2\) with factorially small error. Pairing each polynomial with \(P_LS_n\) shows that both incident coefficients \(R_n^{\rm inc}(b)\) and \((R_n^{\rm inc})'(b)\) obey the same type of superexponential bound. [DLMF Legendre multiplication recurrence](https://dlmf.nist.gov/18.9)

On the fixed outer boundary the outgoing exterior Dirichlet-to-Neumann map is bounded from \(H^{1/2}\) to \(H^{-1/2}\). In the angular basis its weighted form \(\partial_\xi\) is diagonal. To check this, solve with datum \(S_n\), project onto \(S_j\), and reconstruct each projected mode. The far-field expansion with its first derivatives gives \(R_j^s=O(\xi^{-1})\) and \((\partial_\xi-i\gamma)R_j^s=O(\xi^{-2})\), because \(X/|X|=\omega+O(\xi^{-2})\) and \(|X|=c\xi+O(\xi^{-1})\). In the reconstructed mode at a fixed physical direction, \(\partial_r\xi=c^{-1}+O(r^{-2})\) and \(\partial_r\eta=O(r^{-3})\). Thus it retains the physical Sommerfeld condition. If \(j\ne n\), it has zero Dirichlet data and vanishes by exterior uniqueness. The boundary metric satisfies \(h_\eta h_\varphi/h_\xi=c p(b)\) in both charts. Therefore for the \(S_n\) datum the scalar multiplier \(M_n\) is its Dirichlet-to-Neumann pairing divided by \(2\pi c p(b)\), so \(|M_n|\le C\|S_n\|_{H^{1/2}}^2\le C(n+1)^2\). For the scattered datum, bilinear Green reciprocity against the \(S_n\) datum gives its \(n\)-th weighted Neumann coefficient as \(-M_n R_n^{\rm inc}(b)\). The two outgoing terms on the remote sphere cancel in that pairing. It follows that
\[
 |g_n|\le C e^{-d' n\log(n+2)}
 \tag{2}
\]
for some \(d'>0\). This argument keeps the frequency fixed and does not use a lower bound on denominators in a special-function normalization. [Baskin–Spence–Wunsch, exterior DtN estimate, Theorem 1.4](https://arxiv.org/abs/1504.01037) · [DLMF metric formulas](https://dlmf.nist.gov/30.13.ii)

On every compact \(\xi\) interval where \(p>0\), the Cauchy solutions of (1) with \((R_n(b),R_n'(b))=(0,g_n)\) have size at most \(|g_n|e^{C(n+1)}\). This follows from the first-order system for \((R_n,R_n'/(n+1))\), whose coefficient matrices have norm \(O(n+1)\) there. Together with (2) and the real angular bounds this gives local uniform convergence of \(\sum_n R_n(\xi)S_n(\eta)\) on the full chart. The separated summands solve the equation and are smooth on all angular slices, including the poles. Local uniform convergence gives a distributional Helmholtz solution, hence a real-analytic solution on the complement of the focal set. At \(\xi>b\) it agrees with the physical total field by completeness.

We also use exponential bounds for the angular modes on sufficiently small complex neighborhoods of \(\eta\in[-1,1]\). Away from the endpoints they follow from the same rescaled first-order argument for \((S_n,S_n'/(n+1))\), starting from real points with polynomial bounds. At \(\eta=1\), put \(v=1-\eta\). The regular solution has the Volterra equation
\[
 S_n(1-v)=S_n(1)-
 \int_0^v\frac{1}{w(2-w)}
   \int_0^w\big(\lambda_n-\sigma\gamma^2(1-s)^2\big)S_n(1-s)\,ds\,dw.
\]
On rays \(|v|\le r<1\), the absolute kernel maps the bound \(u^j\) to \(C(n+1)^2u^{j+1}/(j+1)^2\). Iteration gives a convergent analytic series bounded by a polynomial in \(n+1\) times \(\sum_{j\ge0}(C(n+1)^2r)^j/(j!)^2\le e^{C_r(n+1)}\). The other endpoint follows by reflection. Thus sums with the coefficient bound (2), even after multiplying by \(e^{Cn}\), are locally normally convergent through all real angular points and can be differentiated in \(\eta\).

## Prolate focal segment

For all sufficiently high modes, \(\lambda_n>\gamma^2 b^2\). Let \(F_n\) be the regular radial solution with \(F_n(1)=1\). In the variable \(q=\operatorname{arcosh}\xi\), it obeys
\[
  \big(\sinh q\,\partial_q F_n\big)'=
    \big(\lambda_n-\gamma^2\cosh^2 q\big)\sinh q\,F_n,\qquad
    F_n(0)=1,\quad \partial_q F_n(0)=0,
\]
where the initial values in this display refer to \(q\). Integrating twice gives a Volterra equation with nonnegative kernel on the interval to \(b\). Thus \(F_n\ge1\). For \(s\le t\) the factor \(\sinh s/\sinh t\le1\), so the absolute iterates are bounded by \((C(n+1)^2q^2)^j/(2j)!\). This gives \(F_n\le e^{C(n+1)}\) uniformly up to \(b\).

Reduction of order, with \(W_n=p(b)F_n(b)g_n\), gives
\[
 R_n(\xi)=-W_n F_n(\xi)\int_\xi^b\frac{ds}{(s^2-1)F_n(s)^2}.
\]
In particular \(R_n(\xi)/\log(\xi-1)\to W_n/2\) as \(\xi\downarrow1\). The quotient is bounded by \(C|g_n|e^{Cn}\) uniformly near \(\xi=1\), because \(F_n\ge1\) and \(\int_\xi^b(s^2-1)^{-1}ds=O(1+|\log(\xi-1)|)\). The finitely many low modes each have a regular branch and at most logarithmic growth by the repeated zero exponent in the regular-singular equation at \(\xi=1\). This gives a limit of the angular series after division by \(\log(\xi-1)\), locally normally through \([-1,1]\). Denote this analytic coefficient by \(A_{\log}(\eta)\). It is nonzero because its high-mode coefficients are \(W_n/2\ne0\), and the angular eigenfunctions are orthonormal.

Under matching, the physical inner total field agrees with the continuation in the inner exterior minus the focal segment, by Rellich and continuation. Removing a segment from a connected open subset of \(\mathbb R^3\) preserves connectedness, since paths can be perturbed around a closed subset of an axis. If an interior focal point belonged to the open exterior, a nearby focal point with \(A_{\log}(\eta)\ne0\) would also belong there. Along fixed \(\eta\) the continued field would grow logarithmically as \(\xi\downarrow1\), contradicting physical regularity at that focal point. It follows that the focal segment lies in the inner closure.

The comparison automatically inherits rotation symmetry. Its boundary away from the focal segment is nodal for the continued total field by continuity of the comparison trace. Each nonzero point in the inner obstacle off the segment has a connected rotation orbit of nonzero points, which avoids the segment. It cannot leave the obstacle across the nodal boundary. These points are dense by analyticity of the nontrivial field in the chart and the empty interior of the focal segment. Taking closures and interiors gives invariance of the smooth regular-open obstacle.

An interior focal point on the inner boundary would now be a smooth axial pole. Its normal must be axial, so one of the adjacent axial intervals lies in the open exterior, already excluded. At the upper endpoint \(z=c\), contact would similarly make the outward normal point up the axis, since the focal points immediately below are inside. The observation point \(\eta=1,\ \xi>1\) then lies in the open exterior for sufficiently small \(\xi-1\). Because \(A_{\log}\) is analytic through \(\eta=1\) and nonzero, some finite \(\eta\)-derivative there is nonzero. The normal convergence above forces that derivative of the continued field at \((\xi,1)\) to diverge logarithmically. On the other hand the comparison field is smooth up to the boundary. Its local smooth rotation-invariant extension can be obtained by smoothly extending in a boundary chart and then averaging over rotations near the pole. A smooth rotation-invariant function is smooth in \((\rho^2,z)\) for \(\rho^2\ge0\), by applying the ordinary even Taylor expansion to the signed transverse radius. In \((\xi,\eta)\) these two arguments are \(c^2(\xi^2-1)(1-\eta^2)\) and \(c\xi\eta\), with bounded derivatives as \(\xi\downarrow1\). The finite derivative in question is therefore bounded. The lower endpoint is handled by the same argument with the axis reversed. This proves strict containment of the closed segment.

## Oblate focal disk

The oblate radial equation is regular at \(\xi=0\), with \(p=1+\xi^2\). The compact interval ODE estimate from \(b\) extends through \(0\). For each odd angular eigenfunction, write \(R_n^O=R_n/i\) for the radial coefficient of \(O=(u-u\circ S)/(2i)\). At sufficiently high odd modes, \(R_n^O(0)\ne0\). Otherwise \(R_n^O(0)=R_n^O(b)=0\) and integrating the radial equation against \(\overline{R_n^O}\) gives zero for the sum of the nonnegative derivative term and the positive term \((\lambda_n-\gamma^2\xi^2)|R_n^O|^2\). This contradicts the nonzero incoming coefficient. The functions therefore have the limiting trace
\[
 J(\eta)=\lim_{\xi\downarrow0}O(\xi,\eta)
       =\sum_{S_n\ {\rm odd}} R_n^O(0)S_n(\eta),
\]
where the sum is over odd angular modes. It is nonzero, odd, and analytic through the angular interval. The same convergence holds after every fixed \(\eta\)-derivative.

The mirror-symmetric comparison has connected upper-half exterior: any exterior path from an upper point to a far upper point can be folded by \(z\mapsto |z|\). The folded path is compact in the open exterior and may be pushed slightly upwards, joining the displaced endpoints by short vertical segments. The continued odd field therefore equals the physical inner odd field throughout that upper-half exterior. On the disk approached from above, \(0<\eta<1,\ \xi\downarrow0\) gives radius \(c\sqrt{1-\eta^2}\). If a disk interior point belonged to the open exterior, there would be a nearby such radius with \(J(\eta)\ne0\). This contradicts continuity and the zero trace of the odd physical field on the equator. Thus the disk is in the inner closure. Its open interior lies in the open inner obstacle, since a smooth boundary at an equatorial point has horizontal normal by reflection and would leave nearby equatorial exterior points.

At an alleged contact point on the rim, the horizontal outward normal is radial because the disk lies inside and its own supporting in-plane normal at that point is radial. Thus the equatorial points at radius \(c\sqrt{1+\xi^2}\), for \(\xi>0\) sufficiently small, lie in the comparison exterior. Choose an odd integer \(m\) with \(J^{(m)}(0)\ne0\), which exists by analyticity and oddness. Approaching those equatorial points from above identifies \(\partial_\eta^m O(\xi,0)\) with the same derivative of the smooth physical comparison field in the oblate chart. In that chart \(\rho=c\sqrt{1+\xi^2}\sqrt{1-\eta^2}\) is even in \(\eta\), while \(z=c\xi\eta\). Each nonzero chain-rule term of odd order at \(\eta=0\) uses a factor \(c\xi\), and the spatial derivatives are bounded up to the smooth rim contact. The derivative therefore tends to zero. The modal limit is \(J^{(m)}(0)\ne0\), a contradiction. The closed disk lies inside the comparison.

For a strictly convex comparison, the exterior in each open half-space is connected. At any fixed positive or negative height, a point outside the closed horizontal slice of the obstacle can escape along a horizontal ray by separation from that compact convex slice. The part of the half-space outside a sufficiently large ball is path connected, which joins all such escapes. The full continued reference field therefore agrees with the full physical comparison field separately in each half-space. At an interior disk radius \(c\sqrt{1-\eta^2}\), the two one-sided traces of the reference continuation differ by \(2iJ(\eta)\). An open exterior point on the disk would thus violate continuity at a nearby radius where \(J\ne0\). The disk is again contained in the inner closure. Strict convexity puts each disk point off the rim in the interior, by writing it as an interior point of a disk chord.

At a rim contact in the convex case, the outward supporting normal has a nonzero horizontal component. A vertical supporting normal would put the interior disk in a supporting plane, although these disk points are in the open obstacle. Its horizontal component points in the outward radial direction, by the supporting inequality for the disk. Hence the slightly larger equatorial radii are exterior. Apply the same odd-order derivative argument to the full field from above. The even part of the reference contributes zero to that derivative, so the nonzero limiting value is \(iJ^{(m)}(0)\). The physical field has bounded derivatives up to the rim and forces the derivative to tend to zero. This proves strict containment for strictly convex inner obstacles without assumptions on their symmetry.

For an arbitrary nonconvex, nonmirror comparison, removing the disk from its exterior can disconnect that exterior. Identifying both one-sided limits in this case requires another argument.

## Related results and scope

Miloh represents individual outgoing prolate Helmholtz modes by multipoles distributed along the focal segment. The argument here uses the actual sound-soft plane-wave Cauchy coefficients, which ensures a nontrivial analytic logarithmic coefficient for the summed field and excludes even endpoint contact. Lin and Hu analyze related continuation singularities for point-source scattering by planar ellipses. The focal containment conditions here complement the [full confocal exclusion](confocal-spheroids.md). For an arbitrary smooth inner comparison containing the focal set, the containment test alone allows a match. The final section treats the case when both candidates are spheres or spheroids. [Miloh, prolate Helmholtz multipoles](https://doi.org/10.1134/S1063771016060105) · [Lin–Hu, continuation for planar ellipses](https://my.nankai.edu.cn/_upload/article/files/b7/86/e529188948769fd00179fc2a96be/5662b29d-9cee-4215-8db2-9460a16dcb16.pdf)

## Identifying a spheroid among all axially illuminated spheroids

For two bodies of revolution that are each a ball or a spheroid, a single plane wave parallel to each nonspherical body's axis determines which body it is, at every $k>0$. The bodies may have different centers, symmetry axes on different lines, different eccentricities or different types. They may intersect or be disjoint. The point here is to compare **both** continued fields, including their continuations inside the two physical obstacles.

Associate to a ball its center, to a prolate spheroid its closed focal segment, and to an oblate spheroid its closed focal disk. Call the resulting sets $K_1,K_2$. For each field the preceding mode estimates, or the [punctured ball expansion](sphere-all-frequency.md#an-all-frequency-spherical-continuation-obstruction), give a single-valued Helmholtz continuation $U_j$ on $\mathbb R^3\setminus K_j$. In coordinates relative to a center $q_j$, the global incident wave is $e^{ikd\cdot q_j}e^{ikd\cdot(x-q_j)}$. Linearity and uniqueness of the direct problem give the same constant factor for its total field in those coordinates. The focal set is translated along with the body, and the factor does not affect singularities. Let $L_j$ be the points of $K_j$ where $U_j$ has no finite limit along $\mathbb R^3\setminus K_j$. Then $\overline{L_j}=K_j$.

- For a ball the continuation is unbounded in every punctured neighborhood of the center. A fixed sufficiently high spherical mode has $j_\ell(ka)\ne0$ and its Hankel factor diverges at the center. If the field were bounded, its projection on that fixed mode would also be bounded.
- At any point of a prolate focal segment represented by $-1<\eta<1$ with $A_{\log}(\eta)\ne0$, approach at fixed angular coordinate and let $\xi\downarrow1$ to obtain divergent values. These points are dense by analyticity of $A_{\log}$.
- For $0<\eta<1$, the chart paths with angular coordinates $\eta$ and $-\eta$ approach the same oblate disk point of radius $c\sqrt{1-\eta^2}$ from opposite sides. The even angular part has equal limits, and the odd part gives difference $2iJ(\eta)$. The analytic, nonzero $J$ gives a dense set of such radii in $(0,c)$, for every azimuth. Closure includes the disk center and rim.

The complement of $K_1\cup K_2$ is path connected. Use $d$ as the vertical direction. There are at most two horizontal disk planes. Move a point of the complement vertically a sufficiently small distance to a level outside all these planes, inside a ball disjoint from the closed union. On that horizontal plane the remaining point and vertical segment supports remove at most two points. Follow a planar path to the exterior of a vertical cylinder containing both supports. This cylinder exterior is path connected. Equal far fields give equality first outside a large ball containing both obstacles by Rellich, and unique continuation gives $U_1=U_2$ on the entire complement of $K_1\cup K_2$. For a point of $K_1$ outside $K_2$, choose a ball disjoint from $K_2$ and then choose a point of $L_1$ in that ball by density. Near the latter point the second field is continuous, and the equality holds at every point off $K_1$. This gives a finite limit for $U_1$, contradicting the definition of $L_1$. Thus $K_1\subseteq K_2$, and exchanging the fields gives equality. [Lean comparison of the closed singular sets](../InverseScattering/FocalSupport.lean)

Different types have focal sets of different dimensions. For equal nonpoint focal sets, the common segment or disk determines its center, its axis and $c$, placing the two spheroids in a single confocal family. Distinct levels of that family are strictly nested and the [confocal high angular mode test](confocal-spheroids.md) excludes a match. For a common point the balls are concentric, and the [two-degree radial test](trace-witness.md#a-closed-form-witness-for-concentric-spheres) determines their radius. In particular even an arbitrarily small nonzero eccentricity distinguishes a spheroid from every ball, with no aspect-ratio threshold if both candidates have these continuations. The spectral estimates providing the physical singular sets and the confocal chart identifications are paper arguments. The general smooth inner obstacle treated earlier need not admit such an interior continuation.

For a comparison wall with an algebraic meridian, the [compact meridian continuation](algebraic-meridian-monodromy.md) gives a solid-eigenspace obstruction in either nesting order and for crossing walls. The [infinity criterion](spheroidal-algebraic-infinity.md) treats polynomial height walls and extends the comparison of coaxial nonspherical spheroids to nonaxial incidence.
