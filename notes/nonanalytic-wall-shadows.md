# Nonanalytic wall points force geometric shadowing

Let \(D,C\subset\mathbb R^3\) be bounded smooth sound-soft solids with connected exteriors \(X_D=\mathbb R^3\setminus\overline D\) and \(X_C=\mathbb R^3\setminus\overline C\). Assume the same complete complex far field for one plane wave at the same \(k>0\) and incident direction \(d\). Let \(G\) be the unbounded component of \(X_D\cap X_C\). Rellich's lemma and unique continuation give \(u_D=u_C\) in \(G\). [The physical Rellich reduction](shell-matching.md)

## From local exposure to inclusion

Every point of \(\partial G\cap X_C\) lies on \(\partial D\). Components of the open common exterior are relatively closed, and no point interior to \(D\) can be in \(\overline G\). Near \(p\in\partial G\cap X_C\), take a smooth wall chart with connected exterior side and closure disjoint from \(\overline C\). That side meets \(G\) and lies in the common exterior, so it lies entirely in \(G\). The Dirichlet condition and continuity therefore give \(u_C=0\) on the whole local wall. The real-analytic function \(|u_C|^2\) has a nonzero germ at \(p\) by unique continuation in \(X_C\) and the unit incident amplitude at infinity. Its zero-set germ has dimension two because it contains this smooth hypersurface. Malgrange's theorem makes the wall analytic near \(p\), including at vanishing normal derivative. [Analytic graph argument and primary references](analytic-boundary.md#the-outer-boundary-must-be-real-analytic) · [Lebl, Theorem 2.1 and proof](https://arxiv.org/pdf/0710.3801#page=4)

Suppose **no nonempty relatively open patch of \(\partial D\) is real analytic**. Then \(\partial G\cap X_C=\varnothing\). The nonempty open set \(G\) is also relatively closed in the connected exterior \(X_C\), so \(G=X_C\subseteq X_D\). Taking complements and interiors gives \(D\subseteq C\), since smooth solids are regular open. In particular:

- A distinct comparator must have strictly greater volume. Proper inclusion implies \(C\setminus\overline D\) contains a ball, since otherwise \(C\subseteq\operatorname{int}\overline D=D\).
- If neither wall contains an analytic patch, interchanging the roles gives equality. The proof permits crossing and touching in the initial comparison class and uses neither symmetry nor a spectral hypothesis.
- For connected boundaries, the known no-tangential-contact theorem for distinct nested matches strengthens containment to \(\overline D\subset C\). The local argument then makes the entire comparison wall analytic, since \(G=X_C\) and \(\partial C\subset X_D\). Thus even one nonanalytic comparison point forces equality in that class. [Nested contact exclusion](touching-nodal-boundaries.md)
- Any incidence-preserving rigid motion whose far-field covariance leaves the datum invariant must preserve \(D\). Compare \(D\) with its image \(C\) and use inclusion and equal volume. This works for discrete reflections and rotations. For \(x\mapsto Qx+b\) with \(Qd=d\), the usual plane-wave normalization gives \(A_C(\omega;d)=e^{ik(d-\omega)\cdot b}A_D(Q^T\omega;d)\).

This argument leaves open strict enclosure by an analytic comparator. It does not depend on the size or zero set of the Neumann trace.

### Recovering the minimal solid from the far-zone germ

For the same nowhere-real-analytic reference, the datum also specifies the following set without supplying a trial comparator. Take the Helmholtz germ in the far zone fixed by the measured outgoing amplitude and the known plane wave. Collect the endpoints of all continuous paths from a far-zone base point along which this germ admits real-analytic continuation in open three-dimensional neighborhoods, including a germ at the endpoint. Their union equals \(X_D\).

Indeed, every point of the connected open exterior can be reached by a path within it, carrying the physical solution throughout. Conversely, a path leaving the exterior has a first boundary contact. A germ existing at this contact would agree with the physical field on an open patch of the exterior side immediately before contact. Shrink to a wall chart inside the germ neighborhood. By connectedness of the exterior side and analytic identity, the germ agrees throughout that side and is zero on the entire wall patch by continuity. Its nonzero analytic squared modulus would make the patch analytic by Malgrange. This excludes even a path with its endpoint at first contact. The same argument works for any fixed real quadrature, whose incident sinusoid ensures a nonzero germ. The argument does not presume analyticity inside the obstacle or the existence of a single global branch on an extension domain.

Thus the complement of the reachable set is exactly \(\overline D\) whenever a nowhere-real-analytic representative exists. It is the least closed solid among all smooth representatives of those exact data by the inclusion theorem. This characterizes an exact-data reconstruction. The argument gives no rate for numerical analytic continuation of noisy observations.

## Shadows and area costs at individual points

Let \(p\in\partial D\) be a point where the wall is not real analytic in any neighborhood, and suppose \(p\notin\overline C\). The exposure calculation gives \(p\notin\overline G\). In particular every path starting at \(p\), staying in \(X_D\) after departure and reaching outside a ball containing both obstacles, must meet \(\overline C\). A clear path would belong to \(G\) after departure.

Let \(\Pi=\{x:n\cdot(x-p)=0\}\) support \(D\), with \(|n|=1\) and \(D\) on the negative side. Then \(p\) lies in a bounded component of \(\Pi\setminus\overline C\). If its component were unbounded, a compact planar path from \(p\) to beyond the common bounding ball would have positive distance from \(\overline C\). Translate it by a sufficiently small \(\varepsilon n\), and join its starting point to \(p\) by a short normal segment. This path clears \(\overline C\) and stays in the open supporting half-space after departure, contradicting the preceding condition. The argument permits flat support faces.

Consequently \(p\in\operatorname{conv}(\overline C\cap\Pi)\), since any strict planar separating line would give a ray to infinity. More quantitatively, put \(\delta=\operatorname{dist}(p,\overline C)>0\). Every ray in \(\Pi\) from \(p\) meets \(\partial C\cap\Pi\). Thus radial projection about \(p\) maps \(\partial C\cap\Pi\) onto the unit circle in \(\Pi-p\). This map is \(1/\delta\)-Lipschitz on \(\partial C\), because for \(r,s\ge\delta\) and unit \(u,v\),
\[
 |ru-sv|^2=(r-s)^2+rs|u-v|^2\ \ge\ \delta^2|u-v|^2.
\]
The Lipschitz bound for Hausdorff measure gives
\[
 \mathcal H^1(\partial C\cap\Pi)\ \ge\ 2\pi\delta.
\]
There is also a surface-area cost on the outward side,
\[
 \mathcal H^2\bigl(\partial C\cap\{x:n\cdot(x-p)>0\}\bigr)
 \ \ge\ 4\pi\delta^2.
\]
Every strictly outward ray clears \(D\), so it meets \(\overline C\). For almost every such direction the radial projection from the smooth \(\partial C\) has a regular value by Sard's theorem. Along each such ray there is a transverse entry and a distinct transverse exit, since it starts and ends outside the bounded solid. The disjoint outward wall subsets where \(\nu_C(x)\cdot(x-p)<0\) and where \(\nu_C(x)\cdot(x-p)>0\) each project onto almost the entire open hemisphere. Each has area at least \(2\pi\delta^2\).

If \(\overline C\) is convex, its planar section has no bounded complementary component, so it must contain every nonanalytic supporting point of \(D\). The same conclusion at \(p\) holds if the section is the union of at most two compact convex sets. Indeed, strictly separate a point outside the sets from each nonempty piece. In the plane one can choose a nonzero direction in both closed outward half-planes of directions, including a common perpendicular when the two normals are opposite. The ray avoids both pieces and escapes.

## A strict support law for distinct matches

In this and the next section assume both domains and their exteriors
are connected, so the accessible-tangency theorem for smooth walls
applies. For a unit direction \(n\), let \(h_D(n)=\max_{\overline D}x\cdot n\)
be the support function, and define \(h_C\) similarly. In a distinct
same-data pair, **if \(h_D(n)\ge h_C(n)\), every supporting point of
\(D\) in direction \(n\) is real analytic on the wall.**

Indeed, take any supporting point \(p\) of \(D\) in direction \(n\).
The whole outward ray \(p+tn\), \(t>0\), lies in \(G\), since it is
strictly beyond the support planes of both solids. If
\(p\notin\overline C\), the exposed-wall argument at the start of
this note makes \(D\) analytic near \(p\). Otherwise the support
values must be equal, and \(p\) is a supporting wall point of both
solids. The oriented smooth normals there both equal \(n\). This
is an accessible tangent contact, forcing equality of the two
domains. [Accessible tangency theorem](../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)

Write \(N_D\subset S^2\) for the directions at which \(D\) has at
least one nonanalytic supporting point. Thus a distinct match
satisfies \(h_C>h_D\) on \(N_D\), and \(h_D>h_C\) on \(N_C\).
In particular, **a single direction in \(N_D\cap N_C\) forces
uniqueness**, even when the two supporting points are at different
positions and neither body is convex. At a tied support value
all supporting points on the two actual walls are analytic and
the two sets of supporting points are disjoint. If both support functions are differentiable
at a tie, their tangential gradients differ: the unique maximizing
point of each is \(h(n)n+\nabla_{S^2}h(n)\). Thus in a region
where both support functions are \(C^1\), a tied direction lies
on a regular zero curve of \(h_D-h_C\), across which its sign
changes. [Support-point formula](single-wave-finite-fiber.md#ordering-any-finite-list-along-one-direction)

The direction set \(N_D\) is closed. The incidence relation
\(p\cdot n=h_D(n)\) is closed, and the nonanalytic wall points
are closed on the compact wall. Projection to the unit sphere
preserves compactness. If such directions are dense in a fixed
open aperture \(A\), they therefore fill \(A\) and every
supporting point of \(C\) with a normal in \(A\) is analytic.
If \(N_D=S^2\), the support gap has a positive minimum \(\delta\), so
\[
 \operatorname{conv}(\overline D)+\delta\,\overline B_1(0)
                     \subseteq \operatorname{conv}(\overline C).
\]
In particular the mean width of the comparison hull exceeds that
of the reference hull by at least \(2\delta\), averaging
\(h(n)+h(-n)\) over the unit sphere. Prescribing the reference
mean width, or using it as an upper bound on the comparison
class, gives exact uniqueness there. The supporting-point condition
leaves open analyticity on hidden portions of a nonconvex reference
wall.

### Nonconvex obstacles with just one nonanalytic point

Fix a unit vector \(n=e_3\). Consider all admissible obstacles that have at least one nonanalytic wall point attaining the maximum of \(x\cdot n\). The strict support law gives injectivity on this class for every prescribed single wave. No value of that maximum, location of the point, or regularity of any other support point is specified. Here is an explicit family in this class. For any integer \(N\ge3\), use the radial graph
\[
 r_N(\omega)=1-\tfrac14 \exp[-1/(1-\omega_3)]\cos^2(N\omega_1)
 \quad(\omega_3<1),\qquad r_N(e_3)=1 .
\]
Its radius stays positive, giving a bounded smooth connected domain with connected exterior. Its wall is real analytic away from the north pole. At the pole, the exponential extends smoothly with zero jet, and the wall agrees to every order with the unit sphere. It departs from that sphere arbitrarily close to the pole, for instance along \(\omega_1=0\). If the wall were analytic there, its radial parametrization would be analytic by the analytic inverse function theorem, since the radial direction is transverse. The identity of analytic germs would force \(r_N=1\) locally. The pole uniquely maximizes the third coordinate since \(r_N\le1\).

These solids are nonconvex. In the equatorial section write \(\omega(t)=(\sin t,\cos t,0)\), \(r(t)=r_N(\omega(t))\) and \(y(t)=r(t)\cos t\). Then \(r'(0)=0\) and
\[
 y''(0)=\frac{N^2}{2e}-\left(1-\frac{1}{4e}\right)>0 .
\]
For small \(t>0\) the boundary points at \(t\) and \(-t\) have the same second coordinate strictly greater than \(r(0)\). Their midpoint is outside the closed solid on the positive second axis. Translations and positive scalings also preserve membership in the class. This supplies concrete comparisons without requiring any matched pair to exist. Ramm's earlier single-wave result was stated for strictly convex obstacles with nonanalytic boundaries. [Ramm (2005)](https://doi.org/10.1016/j.physleta.2005.08.088)

## A one-point escape criterion that allows crossing comparisons

Let \(p\in\partial D\) be nonanalytic, and suppose there is a
continuous path \(\gamma:[0,\infty)\to\mathbb R^3\) with
\(\gamma(0)=p\), \(\gamma(t)\in X_D\) and
\(u_D(\gamma(t))\ne0\) for \(t>0\), and
\(|\gamma(t)|\to\infty\). Assume either of the following.

- The physical Neumann trace at \(p\) is nonzero.
- The analytic-point locus on \(\partial D\) has upper surface
  density less than \(1/2\) at \(p\). The density is the limsup
  of the area fraction in \(\partial D\cap B_r(p)\) as \(r\)
  decreases to zero.

Then the datum identifies \(D\) among the stated smooth connected
comparison domains. The criterion tests a single path endpoint.
It needs no information about the physical Neumann zero set
elsewhere on the reference wall.

To prove this, any hit of \(\overline C\) at a positive parameter
would give a last hit at a positive parameter, since the path
escapes to infinity. That last point lies on \(\partial C\cap X_D\);
the path after it lies in \(G\). The equality of the physical
fields and the Dirichlet trace of \(C\) give \(u_D=0\) at the
last point, contrary to the path condition. Thus the path at
every positive parameter lies in \(G\). In particular
\(p\in\partial G\). If \(p\notin\overline C\), exposure makes
\(p\) analytic. If \(p\in C\), its open interior contains
initial path points, already ruled out. Therefore \(p\) is an
accessible common boundary point.

For distinct domains, accessible tangency is impossible.
At the resulting transverse intersection the two physical
gradients agree at \(p\) by taking limits from the common
exterior. They are normal to their respective walls by the
Dirichlet conditions. Independent real normals therefore force
both complex gradients to vanish, contradicting the first
condition. For the second condition, a local transverse wall
chart has a connected common exterior wedge. Because \(p\)
is accessible, this wedge is in \(G\). On either wall its
flank outside the other closed solid is therefore analytic,
by the same exposed-wall argument. On each smooth wall this
flank has asymptotic area fraction \(1/2\) at \(p\): the other
wall's defining function has nonzero differential along the
first wall, so its zero curve divides the tangent disk into
two half-disks to first order. Hence the analytic-point locus
on each wall has lower density at least \(1/2\) there. This
contradicts the second condition. The argument does not
require analyticity of the crossing curve itself.
[Accessible transverse loops and wall flux](ordered-or-crossing-loop.md)


### Passage through zeros with no common tangent factor

In the one-point escape criterion, the path may pass through zeros
of \(u_D\) at positive parameters. At every such point \(x\) in the
reference exterior require that the first nonzero homogeneous
Taylor polynomials \(P_x\) of \(\operatorname{Re}u_D\) and \(Q_x\)
of \(\operatorname{Im}u_D\) have no common homogeneous real linear factor.
These polynomials exist at each exterior zero. Each quadrature is
real analytic, and neither is identically zero on the connected exterior:
its incident cosine or sine attains modulus one along an unbounded
sequence on the incident ray, whereas the scattered field decays.
The degrees of the two first nonzero terms may differ. In particular
a zero where the two real gradients are linearly independent
satisfies the new path condition.

If a comparison has any positive-parameter hit, take its last hit
\(x\). As before, the subsequent path lies in the unbounded common
exterior. A sufficiently small comparison wall chart lies wholly
in the reference exterior, and its connected exterior side meets
the subsequent path. Thus the entire comparison wall germ there
lies in the joint zero set of the two quadratures. Parametrize the
smooth wall near \(x\) by a map with derivative spanning its tangent
plane. Scaling its real parameters to zero shows that both \(P_x\)
and \(Q_x\) vanish identically on that plane, by taking the leading
nonzero order of each quadrature separately. In coordinates taking
the plane to \(x_3=0\), each polynomial is therefore divisible by
\(x_3\). Its real defining linear form is a common factor, contrary
to the new path condition. So there can be no positive-parameter
hit. The endpoint argument from the preceding section applies
without change.

More generally, keep the endpoint hypotheses and suppose only
finitely many **points** of the positive-parameter path are joint
zeros whose leading polynomials have a common real linear factor.
At such a point \(x\), let \(b_x\) be the number of distinct real
linear factors, up to nonzero scaling, of
\(\gcd(P_x,Q_x)\). Every comparison other than the reference must
have a last hit at one of these points, and its wall there uses one
of the \(b_x\) tangent planes. Two comparisons assigned the same
point have the same last-hit time. Otherwise the later visit to
this point would revisit the earlier comparison. The common path
tail shows accessibility for those two comparisons as a pair.
If their tangent planes agree, accessible tangency forces them to
coincide. Hence the number of connected smooth realizations of
the datum in the stated class is at most
\[
                       1+\sum_x b_x .
\]
The initial one accounts for the reference, and the sum can be
bounded by the sum of the degrees of the corresponding gcds.
The bound allows comparisons that cross the reference wall.
[Accessible tangency theorem](../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)
