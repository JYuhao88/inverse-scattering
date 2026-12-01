# A physical data gap for obstacles collapsing into a plane near a triaxial reference

Let \(E\) be a centered triaxial sound-soft ellipsoid, \(P=\{x_3=0\}\) its focal plane perpendicular to the shortest principal axis, and \(F\subset P\) its filled focal disk. Fix \(k>0\), a real unit direction \(d\) with \(d_3\ne0\), and a finite lateral radius \(M\). There are \(\delta,c>0\) such that for every smooth bounded sound-soft obstacle \(C\) with connected exterior contained in
\[
                   \{|x'|\le M,\ |x_3|\le\delta\},
\]
one has
\[
                         \|A_C(\cdot;k,d)-A_E(\cdot;k,d)\|_{L^2(S^2)}
                                  \ge c .
\]
No direct scattering estimate uniform over the geometry of \(C\) is assumed. The bound in particular excludes sufficiently thin neighborhoods of \(F\). It transfers to each fixed sufficiently small nonquadric smooth deformation of \(E\) by continuity of its direct far field. For the explicit deformation with semiaxes \(3,2,1\), \(d=(1,1,1)/\sqrt3\), and \(k=5\), none of the sufficiently thin slabs above can contain a competing realization of its datum. [The nonquadric family](stable-reflection-data-gap.md#a-nonspheroidal-analytic-reference-above-the-third-solid-level)

## A value jump at an obliquely illuminated focal disk

Use the signed confocal radial coordinate \(s\) and angular variables of the [triaxial continuation](triaxial-focal-disk.md#continuation-to-both-faces). The physical total field \(U\) continues off \(F\), is bounded near its smooth rim, and has separate analytic face values at interior points of \(F\). In the angular coordinates these values are \(V_0(\omega)\) and \(V_0(R\omega)\), where \(R\) reflects the last coordinate. Equality on an open disk patch would give equality on the whole disk interior by real-analytic continuation on the connected upper hemisphere.

Let \(U_{\rm odd}(x)=(U(x)-U(Rx))/2\), where \(R\) now denotes the corresponding physical reflection. Under the proposed equality, its upper face value on the disk interior is zero. It is zero also on the plane outside the disk, because the physical continuation is regular there and the odd part is antisymmetric. Odd reflection of the upper field then solves the Helmholtz equation across the plane away from the rim: each side is smooth locally up to the plane, the values are zero, and the ordinary \(x_3\)-derivatives match. The continuation equals the original odd part wherever the latter is defined by antisymmetry. It stays bounded near the rim. A smooth closed curve has zero Newtonian capacity, and the bounded-solution logarithmic cutoff argument removes it from the Helmholtz equation. This produces an entire Helmholtz field. [Explicit rim removal for bounded fields](triaxial-focal-disk.md#no-interior-patch-admits-one-extension-from-both-faces)

Outside a ball this field has odd incident part
\[
                         i\,e^{ikd'\cdot x'}\sin(kd_3x_3)
\]
and an outgoing correction, since reflection preserves the outgoing radiation condition. The correction is now entire and outgoing, hence zero. But the original odd total field is zero on the ellipsoid wall. The odd incident cannot vanish there when \(d_3\ne0\), since the wall has a nondegenerate interval of heights and the sine has isolated zeros. This contradiction proves a nonzero value jump on some part of every open relative-interior focal disk patch. In particular \(U\) off \(F\) is incompatible with a single local \(H^1\) representative on any such patch, whose two value traces would have to agree.

## Bounded far fields force a bounded local field near a collapsing slab

Suppose the positive separation fails. Take thin slabs with thicknesses \(\delta_j\downarrow0\) containing smooth obstacles \(C_j\) and with \(A_{C_j}\to A_E\) in \(L^2(S^2)\). Enclose them in one fixed ball, and use a larger truncating sphere. Write \(w_j=u_j^s+\eta p\), where \(p=e^{ikd\cdot x}\), \(\eta=1\) near the obstacle-containing ball and \(\eta=0\) near the truncating sphere. Zero extension through \(C_j\) puts \(w_j\) in \(H^1\) of the truncating ball. Its Dirichlet variational equation has bounded fixed volume source \((-\Delta-k^2)(\eta p)\) and the exact outgoing spherical DtN condition. The real part of the spherical DtN form is nonpositive. [Fixed-sphere energy identity](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze)

If the norms of \(w_j\) were unbounded, divide by those norms and extract a unit-norm sequence with a weak \(H^1\), strong \(L^2\) limit \(w\). The limit is homogeneous Helmholtz away from the fixed flat disk \(B=\{x_3=0,\ |x'|\le M\}\), since each separated compact test eventually misses all \(C_j\) and the normalized volume source tends to zero. On an intermediate enclosing sphere interior estimates upgrade normalized local convergence to \(C^1\). One can use the normalized scattered fields there, choosing the sphere where the incident lift is zero, or subtracting the normalized smooth incident lift. Their outgoing Green representation on this sphere passes to the limit both in the exterior and in the far field. The limiting exterior is outgoing and has zero far field since the original far fields are bounded in \(L^2\) while the normalizing norms diverge. Rellich gives \(w=0\) on an annulus. The complement of the flat carrier disk is connected, also inside the truncating ball when this annulus is used to connect the two sides. Unique continuation therefore gives zero away from the disk. The disk has volume zero, so the entire strong \(L^2\) limit is zero. The real energy identity on the normalized sequence makes its gradient norms tend to zero as well, contradicting normalization.

The resulting \(H^1\) bound gives a zero-extended weak limit \(v\) of the physical inner total fields after adding back \((1-\eta)p\). It is a Helmholtz field off \(B\). The same enclosing-sphere convergence gives its exterior outgoing correction the far field \(A_E\). Thus \(v=U\) off \(B\cup F\), by Rellich and connectedness of the complement of the union of the two coplanar disks. This is equality on both sides of the interior focal disk. The \(H^1\) trace of \(v\) across the plane has one value, in contradiction with the value jump. This proves the stated positive \(L^2\) gap, even for thin comparison obstacles whose geometry might trap. No convergence to a predetermined screen boundary condition was invoked.

The argument is also uniform when \((k,d)\) lies in a compact positive-frequency set with \(|d_3|\) bounded below. In a countersequence extract \(k_j\to k_*>0\), \(d_j\to d_*\). The incident lifts are smooth and uniformly bounded, the real spherical DtN sign holds at each \(k_j\), and the intermediate-sphere Green formulas converge with \(k_j\). The limiting reference field has the same value-jump property because \((d_*)_3\ne0\). At a fixed experiment, if a smooth deformation's far field differs from \(A_E\) by less than \(c/2\), then its distance from every thin-slab datum is at least \(c/2\). This is how the theorem applies to a fixed small nonquadric outer wall, without assuming that its total field continues to the reference disk.

## Slabs with arbitrary orientation and offset

The same positive far-field gap holds for all smooth comparators \(C\subset B_M(0)\) with connected exterior that lie in **any** slab
\[
                     |n\cdot x-b|\le\delta,\qquad |n|=1.
\]
In particular \(\delta,c>0\) can be chosen independently of \(n,b\) and uniformly on compact positive-frequency sets with \(|d_3|\) bounded below. Otherwise, take nonempty comparators with \(\delta_j\to0\) and their far fields approaching the corresponding reference data. Extract a subsequence with \(n_j\to n\) and \(b_j\to b\), using \(|b_j|\le M+\delta_j\). All compact sets disjoint from the planar carrier \(L=\overline B_M(0)\cap\{n\cdot x=b\}\) eventually miss the obstacles. The same normalization and energy argument applies with \(L\) in place of the horizontal disk. Its complement in the truncating ball is connected via the free annulus outside \(\overline B_M(0)\). Indeed, a point off the carrier plane can reach the annulus along a ray parallel to that plane. A point on the plane off \(L\) first moves slightly off it inside a ball disjoint from \(L\).

For the unnormalized limit, the connected set for equality with the continued reference is \(\mathbb R^3\setminus(L\cup F)\). Pick a nonzero vector tangent to both carrier planes, which exists also when they are parallel or equal. A line parallel to this vector from a point off both planes avoids both closed carriers and reaches the common far zone. If a point is on either plane but outside \(L\cup F\), a small step inside the open complement reaches a point off both planes. The same argument works inside the truncating ball using an annulus enclosing both carriers. Equality on this connected exterior gives equality with the reference on both sides of any open interior focal disk patch off the other plane if the planes differ. If the planes agree, all points on either open side already avoid both carriers. The two \(H^1\) traces across the focal plane agree, contradicting the reference value jump. The resulting gap likewise persists under small changes to the reference far field. Equivalently, a same-data comparator in the fixed ball has directional width at least \(2\delta\) in every direction.

## Tangential incidence

If \(d_3=0\), reflection covariance gives an even reference total field, so its two value traces agree on the focal disk. The value-jump obstruction is absent. There is nevertheless a necessary real energy constraint on any collapsed \(H^1\) limit, and it excludes collapse strictly below the second solid Dirichlet level.

In fact, for every nonnegative smooth compactly supported \(\psi\) in the truncating ball, multiply the exact inner total-field equation weakly by \(\psi\overline{u_j}\), using its zero trace on the inner wall. Taking real parts gives
\[
 \int\psi|\nabla u_j|^2
   +\Re\int \overline{u_j}\nabla u_j\cdot\nabla\psi
   -k^2\int\psi|u_j|^2=0.
\]
The weak \(H^1\), strong \(L^2\) convergence and lower semicontinuity give the analogous expression at \(v\) bounded above by zero. Choose \(\psi\) approaching the indicator of \(E\) through a shrinking collar of \(\partial E\). Here \(v=U\) almost everywhere off the flat carrier and \(U\) is smooth near \(\partial E\), equal to zero there. Thus the cross term involving \(\nabla\psi\) tends to zero, since \(U=O(\operatorname{dist}(x,\partial E))\) on this collar. Consequently \(v|_E\in H^1_0(E)\) and
\[
                        \int_E(|\nabla v|^2-k^2|v|^2)\le0 .
\]
The same inequality separately holds for each real linear combination of \(\Re v\) and \(\Im v\), by testing the corresponding real solutions before taking the limit. The restrictions of these two quadratures to \(E\) are linearly independent. Any constant-coefficient relation would vanish on an open subset of \(E\setminus F\), continue to the real exterior of the focal disk, and contradict the rotating incident phase and the decaying scattered part along a far ray. Thus their span gives two trial directions with Rayleigh quotients at most \(k^2\). This contradicts min–max for \(k^2<\lambda_2(E)\).

A pointwise necessary condition is also available away from the rim. Keeping the imaginary part of the test identity gives exact conservation of \(\Im(\overline v\nabla v)\) across the plane after passage to the limit. The real inequality and the imaginary equality, localized to a disk patch and integrated by parts on its two sides, therefore give
\[
           \overline U\bigl(\partial_{x_3}U^+-\partial_{x_3}U^-\bigr)
                             \in[0,\infty)
\]
at each relative-interior point, with \(U\) the common value and the same coordinate derivative taken on each side. A violation of this sign or reality condition on any patch likewise excludes collapse at the chosen tangential wavenumber. Above the second solid level, no general proof of such a violation is supplied here.
