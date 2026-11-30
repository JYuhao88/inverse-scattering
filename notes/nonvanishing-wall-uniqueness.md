# A nonvanishing wall trace prevents crossing

Let \(D\) and \(C\) be bounded connected sound-soft domains in \(\mathbb R^3\) with smooth embedded connected boundaries and connected exteriors. Fix one unit incident plane wave at a positive wavenumber. If their full complex far fields agree and the exterior normal derivative of the **total** field \(u_D\) vanishes at only finitely many points of \(\partial D\), then either \(D=C\), \(\overline D\subset C\), or \(\overline C\subset D\). In particular, a nowhere-zero wall trace suffices. The argument uses only the physical field on the exterior of \(D\).

If in addition \(u_D\) has a zero-free exterior curve from its wall to infinity and \(\partial D\) has at least one nonanalytic point, then \(D=C\). A consequence is global uniqueness for the near-ball deformations described below.

## The portion of the comparison wall seen from infinity

Write \(X_D=\mathbb R^3\setminus\overline D\), \(X_C=\mathbb R^3\setminus\overline C\), and let \(G\) be the unbounded connected component of \(X_D\cap X_C\). Equal far fields give \(u_D=u_C\) on \(G\) by Rellich and interior unique continuation. Put
\[
 A=\partial C\cap X_D\cap\partial G,\qquad
 Z=\{p\in\partial D:\partial_\nu u_D(p)=0\}.
\]
Continuity gives \(u_D=0\) on \(A\). The set \(A\) is relatively open in \(\partial C\). Indeed at a point of \(A\), take a small boundary chart for \(C\) contained in \(X_D\). Its exterior side is connected and meets \(G\), so that whole side belongs to \(G\). The boundary patch in this chart is therefore approached by \(G\). [Exterior equality by Rellich and continuation](rellich.md)

At any \(p\in\partial D\setminus Z\), use exterior normal coordinates \(y+t\nu(y)\). The Dirichlet trace gives
\[
 u_D(y+t\nu(y))
    =t\int_0^1\nabla u_D(y+st\nu(y))\cdot\nu(y)\,ds .
\]
Continuity keeps the integral nonzero on a neighborhood of \((p,0)\) in the one-sided collar. Thus no sequence in \(A\) can approach \(p\). A limit point of \(A\) in \(X_D\) still lies in \(\partial G\), which is closed. Consequently \(A\) is relatively closed in \(\partial C\setminus Z\). When \(Z=\varnothing\), compactness of \(\partial D\) gives a single positive collar width.

A connected surface remains connected when finitely many points are removed. For example a path between two remaining points can detour around each deleted point in a small coordinate disk. Hence \(A\) is empty or equals \(\partial C\setminus Z\).

- If \(A=\varnothing\), then \(\partial G\subseteq\overline D\). Indeed \(\partial G\subseteq\partial D\cup\partial C\), since a small ball in the common exterior is connected and cannot meet the boundary of one of its components. Also \(\partial G\) is disjoint from either open obstacle. A point of \(\partial G\) outside \(\overline D\) would thus lie in \(A\). Now \(G\) has empty relative boundary in connected \(X_D\), so \(G=X_D\). It follows that \(\overline C\subseteq\overline D\) and \(C\subseteq D\).
- If \(A=\partial C\setminus Z\), then \(\partial C\) avoids the open set \(D\). Connectedness places \(D\) either in \(C\) or in \(X_C\). In the first case \(D\subseteq C\). In the second the interiors are disjoint and the closures can meet only at a finite set in \(Z\), since every point of \(\partial C\setminus Z\) belongs to \(X_D\).

For weak containment in either direction, the [no-contact theorem](touching-nodal-boundaries.md) gives equality or strict containment. The disconnected-geometry alternative in the second bullet is excluded as follows.

[ExposedBoundary.lean](../InverseScattering/ExposedBoundary.lean) derives the exposed zero trace from equality of the physical far fields and proves the inclusion alternatives under the stated collar, chart and preconnectedness hypotheses. The finite-contact removal and subsequent geometric steps below are paper proofs.

## Disjoint interiors and finitely many contacts

Let \(T=\overline D\cap\overline C\) be the finite contact set in this case. The common exterior \(X_D\cap X_C\) is path connected. Given a starting point in it, choose a path in \(X_D\) to a point outside a large ball containing the obstacles. If this path meets \(\overline C\), its first and last hits lie in \(\partial C\setminus T\). Join them by a path on \(\partial C\setminus T\). That boundary path is compact and disjoint from \(\overline D\), and a sufficiently small shift in the outward normal of \(C\) keeps it in \(X_D\cap X_C\). At each end a small boundary chart lying in \(X_D\) joins the shifted path to the original path just before its first hit or just after its last hit, on the connected exterior side of the chart. This gives a path into the common unbounded component.

The scattered fields therefore agree throughout their overlap and glue on \(X_D\cup X_C=\mathbb R^3\setminus T\). The glued field is bounded near \(T\) by the physical wall regularity on the two sides. Bounded point singularities are removable here. In the distributional equation, multiply a compactly supported test function by a cutoff vanishing in radius \(\epsilon\) and equal to one beyond radius \(2\epsilon\) around each missing point. The error in testing against the full test function tends to zero, since the largest cutoff derivative scales as \(\epsilon^{-2}\) on volume \(O(\epsilon^3)\). Interior elliptic regularity gives an entire solution. It is outgoing, so the imaginary flux identity on balls and Rellich give zero. Then the unit incident wave itself would have zero trace on the reference wall, a contradiction.

## From strict nesting to uniqueness

If \(D\) is strictly inside \(C\), a continuous curve starting on \(\partial D\) and escaping to infinity meets \(\partial C\) at a positive parameter. For an equal far field, \(u_D=0\) on \(\partial C\) by exterior equality and continuity. A zero-free curve at every positive parameter excludes this case.

If \(C\) is strictly inside \(D\), its physical total field solves Helmholtz on a neighborhood of the entire reference wall and vanishes there. Its nontrivial analytic zero set contains the smooth hypersurface \(\partial D\), so \(\partial D\) is analytic by Malgrange's theorem. One nonanalytic reference point excludes this case. This is the [analytic outer-wall obstruction](analytic-boundary.md#the-outer-boundary-must-be-real-analytic). Ramm used the outer-wall analyticity consequence in a nonanalytic convex class. [Ramm, Case 2.2](https://www.math.ksu.edu/~ramm/papers/487j.pdf#page=3)

## A uniform neighborhood of the ball

Fix a ball of radius \(a>0\) and \(0<\alpha<1\). There is a \(C^{2,\alpha}\) neighborhood of the identity among smooth ambient deformations of the ball such that every deformed obstacle with at least one nonanalytic boundary point is uniquely determined by its full complex far field for **any** one unit plane wave with \(0<ka\le20\). The comparison can be any bounded connected smooth sound-soft domain with connected boundary and connected exterior. The neighborhood is independent of the comparison.

For the reference ball the complex total Neumann trace is nowhere zero for \(0<ka\le20\) by the [wall-trace certificate](crossing-ball.md). At \(k=0\) take the decaying harmonic scattered solution \(u^s=-a/r\), with incident constant one. The total wall slope is then \(1/a\). The trace is continuous in direction, positive frequency, and at zero, so its modulus has a strictly positive minimum on the whole compact parameter set \(0\le k\le20/a,\ d\in S^2\), jointly with the wall point. Pulled-back Neumann traces depend continuously on the boundary embedding, the exterior Dirichlet data and the wavenumber, including at \(k=0\) with the decay convention. The total trace adds the incident normal derivative, also continuous in these parameters. Thus the uniform positive minimum persists for small deformations. [Dalla Riva–Luzzini–Musolino, §1 and Theorem 4.3](https://arxiv.org/pdf/2110.05393)

To transfer an escape curve, use any equatorial ray for \(ka\le6\), and the upstream ray for \(6\le ka\le20\). Along the reference ray at \(r=a+t\), \(t>0\), the existing certificates give
\[
 |u_0|\ \ge\ \frac{1}{20000}\frac{t}{a+t}.
\]
For the upstream ray this follows from \(1-|u^s|=(1-|u^s|^2)/(1+|u^s|)\) and \(1-(a/r)^2\ge t/(a+t)\). The equatorial inequality applies also at the static solution at \(k=0\). [Equatorial estimate](sphere-inner.md) · [Upstream estimates through 12](sphere-upstream-certificate.md) and [through 20](sphere-upstream-extension.md)

Apply the collar, middle interval and far-tail argument of [escape stability](escape-stability.md) to the image of this ray under the ambient deformation \(\Psi\). The deformation may be cut off to the identity beyond radius \(a+\ell\), with fixed \(0<\ell<\pi a/20\). In the fixed collar the difference \(u_\Psi\circ\Psi-u_0\) vanishes on the reference wall and is small in \(C^1\) uniformly in direction and frequency. Indeed the fixed zero-trace annular operator is invertible uniformly for \(0\le k\le20/a\) by its radial Poincaré bound, the Schauder inverse argument and continuity of inversion on this compact interval. The separated outer traces converge in \(C^3\) by the joint dependence of the outgoing solutions, and the estimates for the pulled-back coefficients are uniform. Thus the difference along the ray is bounded by \(t\) times a uniformly small derivative error, which fits the displayed margin. On each separated bounded annulus the fields converge uniformly. In the far zone the same normal-trace bound and the single-layer representation give a uniform \(O(1/r)\) bound for \(u_\Psi^s\). These three regions give one escape curve for each \(k,d\) in a single shape neighborhood. [Dalla Riva–Luzzini–Musolino, Theorem 4.1 and Remark 4.2](https://arxiv.org/pdf/2110.05393)

The wall-trace argument and the two strict-nesting exclusions now apply to every comparison. Smooth nonanalytic deformations exist arbitrarily close to the sphere. For example take a nonzero smooth normal displacement supported in a small patch with smooth boundary. At a patch edge where the perturbed wall agrees with the sphere on one side and differs immediately on the other, the identity theorem would contradict analyticity.
