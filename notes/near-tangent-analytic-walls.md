# One plane wave separates analytic walls just after a finite-order tangency opens

Let the smooth bounded inner sound-soft obstacle be fixed, with connected exterior. Near one point of its boundary use real orthonormal coordinates \((x_1,x_2,y)\) with horizontal tangent plane and wall \(y=f(x)\), the inner exterior locally above the graph. Let a family of smooth outer obstacles have a wall patch \(y=g(x,\epsilon)\), with both graphs real analytic near \((x,\epsilon)=(0,0)\). Assume strict nesting and connected exteriors for small real \(\epsilon>0\). At zero assume
\[
 h(x,0)=g(x,0)-f(x)\ge0,\qquad h(0,0)=0,\qquad
 h(\cdot,0)\text{ is not identically zero as a germ},\qquad
 a=\partial_\epsilon h(0,0)>0 .
\]
There exists an \(\epsilon_0>0\) such that for every \(0<\epsilon<\epsilon_0\), every \(k>0\), and each real direction of plane-wave incidence, the full complex far fields are different. Only these local graphs need be analytic. No symmetry of either obstacle is required. The neighborhood is existential and depends on the geometries. The argument also forbids any nonzero exterior Helmholtz field smooth up to the inner patch from having zero Dirichlet data on both patches for these parameters.

## A complex angle forced by the Helmholtz equation

Suppose a nonzero holomorphic solution of the complexified Helmholtz equation on a neighborhood in \(\mathbb C^3\) vanishes on two smooth holomorphic walls \(F_1=0,F_2=0\). At an intersection put \(n_j=\nabla F_j\) using the complex **bilinear** Euclidean product. Write \(A=n_1\cdot n_1,\ B=n_1\cdot n_2,\ C=n_2\cdot n_2\). Assume \(AC(AC-B^2)\ne0\). On the local intersection curve one must have
\[
                    J=\frac{B^2}{AC}\ \in [0,1].
\]
In fact at generic points of that curve it equals \(\cos^2(\pi j/m)\) for integers \(m\ge2\) and \(j\). In fact the same minimal transverse degree works throughout a small connected piece of this smooth intersection. Continuity into the associated finite set makes the angle invariant constant there. Multiplying either defining function by a local holomorphic unit leaves the ratio unchanged. For real nodal planes the link between intersection angle and vanishing order also appears in work of Cao, Diao, Liu and Zou. Here the walls and their intersection points are complex and can be curved. [Cao–Diao–Liu–Zou, SIAM Journal on Mathematical Analysis](https://doi.org/10.1137/19M1292989)

Indeed take coordinates \((u,v,w)=(F_1,F_2,w)\), where \(w\) parametrizes the curve. Expand the solution in \(u,v\) with coefficients holomorphic in \(w\). Since it vanishes on both coordinate walls, each surviving monomial contains both variables. Some least transverse degree \(m\) occurs, else the solution germ is zero. Freeze \(w\) where its degree-\(m\) polynomial \(H\) is nonzero. Such points are dense. The terms of degree \(m-2\) in the transformed equation give
\[
              A H_{uu}+2B H_{uv}+C H_{vv}=0 .
\]
The coefficients are evaluated on the curve. Derivatives in \(w\) preserve transverse degree. First-order terms and the Helmholtz potential do not contribute at this degree. Let \(\ell_1,\ell_2\) be the distinct nonzero roots of \(A+2B\ell+C\ell^2=0\). In coordinates \(u+\ell_1 v,u+\ell_2 v\) the principal operator is a nonzero multiple of the mixed derivative. Hence \(H=\alpha(u+\ell_1v)^m+\beta(u+\ell_2 v)^m\). Vanishing on \(v=0\) gives \(\beta=-\alpha\ne0\). Vanishing on \(u=0\) gives \((\ell_1/\ell_2)^m=1\). Vieta's relations yield \(J=(2+\ell_1/\ell_2+\ell_2/\ell_1)/4\). The same degree works wherever at least one of its holomorphic coefficients is nonzero. Such points are dense on the local curve, so their finite set of allowed values also contains every limit value. [Lean checks of the characteristic polynomial and angle invariant](../InverseScattering/WallIntersectionAngle.lean)

## A common holomorphic neighborhood for every frequency

Center a small four-dimensional real patch at the contact point with fourth coordinate zero. The lift \(e^{k x_4}U(x_1,x_2,y)\) is harmonic whenever \(U\) solves Helmholtz. The lifted inner wall is a fixed analytic cylinder, with homogeneous Dirichlet data. A holomorphic neighborhood of the contact point can be chosen independently of \(U\) and \(k\). Here is an argument that needs only qualitative analytic boundary regularity. [Morrey, §6.7, Theorem 6.7.6′](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf)

Use a fixed small real ball intersected with the lifted exterior, and take the Banach subspace of \(C^{2,1/2}\) on its closure consisting of harmonic functions with zero trace on the cylinder patch. The conditions are closed in this norm. Physical solutions lifted from a slightly larger smooth Dirichlet patch belong to this space by local smooth boundary regularity. After analytic flattening the boundary theorem gives a holomorphic germ for each member at the center. For sufficiently large integers \(n\), take the sets of functions admitting an extension bounded by \(n\) on the complex polydisk of radius \(1/n\), equal to the function on the real exterior side there. If needed shrink the starting polydisk so this real patch is connected. These sets cover the space. Each is closed by normal-family compactness on the polydisk and uniform convergence on the real side. One has interior by Baire. Subtracting an extension of its center and scaling each vector into the resulting neighborhood gives an extension at that same radius for every vector. Restrict to \(x_4=0\). Bounds on the extension amplitudes may depend on the individual field.

## A reachable intersection with an impossible angle

Let \(P_m(x)\) be the first nonzero homogeneous polynomial of \(h(x,0)\). The local minimum and analyticity make \(m\ge2\) even, with \(P_m\ge0\) on real vectors. Choose a real unit vector \(e\) with \(b=P_m(e)>0\). Euler's identity gives \(e\cdot\nabla P_m(e)=m b\), so its real gradient is nonzero. Put \(\tau=\epsilon^{1/m}\). Along the complex line \(x=\tau q e\) the equation \(h(x,\epsilon)/\tau^m=0\) is analytic in \(q,\tau\) at \(\tau=0\), with limiting polynomial \(b q^m+a\). Its root
\[
 q_0=(a/b)^{1/m}e^{i\pi/m}
\]
is simple. There is a solution \(q(\tau)=q_0+O(\tau)\). Thus both complex graphs meet at \(x=\tau q(\tau)e,\ y=f(x)\), inside the fixed neighborhood above for all sufficiently small \(\epsilon\). Under a far-field match, the inner physical total field vanishes on the real outer patch by Rellich and on the real inner patch by the Dirichlet condition. Composition with either holomorphic graph is identically zero on a fixed smaller connected complex disk in \(x\). Both germs of zeros therefore reach this intersection on a single holomorphic sheet. The total field germ is nonzero by unique continuation and unit incident modulus at real infinity. [Physical shell and Cauchy traces](shell-matching.md)

At this point write \(p=\nabla f(x)=O(\tau)\) and \(d=\nabla h(x,\epsilon)=\tau^{m-1}q_0^{m-1}\nabla P_m(e)+O(\tau^m)\). The graph normals are \((-p,1)\) and \((-p-d,1)\). Their bilinear Gram determinant is exactly
\[
         AC-B^2=(1+p\cdot p)(d\cdot d)-(p\cdot d)^2 .
\]
Since \(AC=1+O(\tau^2)\), their squared angle invariant is
\[
 J=1-\tau^{2m-2}q_0^{2m-2}|\nabla P_m(e)|^2+O(\tau^{2m-1}).
\]
The leading coefficient of \(1-J\) is nonzero. In particular the principal normal form is nondegenerate. For \(m=2\) the leading coefficient is negative real, giving \(\operatorname{Re}J>1\). For even \(m>2\), its phase is \(-2\pi/m\), so \(J\) has a nonzero imaginary part. Both contradict the local angle condition. Every threshold used to produce this contradiction depends only on the fixed inner patch and on the analytic outer family.

## Two strictly convex quartic bodies without rotational symmetry

Let the inner and outer solids in real coordinates \((x,t,y)\) be
\[
\begin{aligned}
 4x^2+2t^2+y^2+2x^4+3t^4 &<1,\\
 4x^2+2t^2+y^2+x^4+2t^4 &<1+\epsilon .
\end{aligned}
\]
The polynomials are strictly convex, proper, have a unique critical point at the origin, and define regular analytic boundaries with connected exteriors. The closed inner body lies in the outer for every \(\epsilon>0\), since the excess of the outer allowance over the inner one is \(\epsilon+x^4+t^4\). Both bodies are centrally symmetric. Their only points of maximal distance from the origin are their poles on the \(y\)-axis. A continuous group of rotations preserving either solid fixes its centroid and these poles, but its sections across the \(y\)-axis have unequal widths in the \(x\) and \(t\) directions near the pole. Thus neither body is a solid of revolution.

At the north pole the upper graphs \(f,g_\epsilon\) are positive square roots, and
\[
 g_\epsilon-f=\frac{\epsilon+x^4+t^4}{g_\epsilon+f}.
\]
Their limiting contact has order four and the opening derivative is \(1/2\). The complex intersection can even be located exactly at \(t=0,\ x=e^{i\pi/4}\epsilon^{1/4},\ y=f(x,0)\). Thus the theorem separates these two strictly nested quartic shapes without rotational symmetry for all positive frequencies once \(\epsilon\) is sufficiently small. The proof supplies no numerical value of this upper threshold. [Exact quartic geometry in Lean](../InverseScattering/QuarticContact.lean)

For arbitrary fixed walls a complex intersection can lie beyond the domain of the physical inner solution. A family obtained by opening an actual finite-order contact with positive speed avoids that difficulty. When the walls share a meridian mirror, a [gap integral and its complex residues](nodal-gap-residue.md) exclude every nearby strictly nested analytic graph without a prescribed deformation rate. The same criterion works on certain transverse critical slices for asymmetric walls. Comparisons far from a reachable contact or contour remain open in general.
