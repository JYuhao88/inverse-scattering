# Which overlap classes can seal a pocket under a half-turn?

Let \(D_1,D_2\) be bounded smooth connected sound-soft obstacles with connected exteriors. Write \(K_i=\overline D_i\), \(L=K_1\cap K_2\), and \(K=K_1\cup K_2\). A pocket is a bounded connected component of \(\mathbb R^3\setminus K\). Let \(T\) be a half-turn exchanging \(K_1\) and \(K_2\). All cohomology below is Čech cohomology with real coefficients, which permits a closed overlap with tangencies or nonmanifold points. Define the restriction image and its quotient by
\[
 {\cal R}=\operatorname{im}\big(\check H^1(K_1)\longrightarrow\check H^1(L)\big)
         +\operatorname{im}\big(\check H^1(K_2)\longrightarrow\check H^1(L)\big),
 \qquad Q=\check H^1(L)/{\cal R}.
\]
The half-turn acts on \(Q\) since it preserves \({\cal R}\). The number of \(T\)-orbits of pockets equals \(\dim Q^-\), and the number of two-element pocket orbits equals \(\dim Q^+\). As dimension bounds, these apply to every finite selection of orbits even when the full spaces are infinite dimensional.

In particular, the common exterior is connected if every odd overlap class belongs to \({\cal R}\). This holds if \(T^*\) is the identity on \(\check H^1(L)\), for instance when \(L\) is invariant under all rotations about the half-turn axis. The two individual obstacles need only be exchanged by the half-turn. They may have nonzero first cohomology and need not be star-shaped. Without the half-turn, the same quotient \(Q\) still has one basis vector per pocket, with the equivariant information omitted.

## The sign due to exchanging the two solids

Compactify to \(S^3\) by adjoining the point at infinity. Alexander duality for compact subsets identifies \(\check H^2(K)\) with \(\widetilde H_0(S^3\setminus K;\mathbb R)\). The same statement for \(K_i\) gives \(\check H^2(K_i)=0\) since its exterior is connected. The reduced homology on the common exterior has basis \(e_P=[P]-[G]\), one vector per pocket \(P\), where \(G\) is the component containing infinity. Euclidean open sets are locally path connected, so their connected components are path components. The compactification just adds infinity to the one unbounded component. The duality preserves the half-turn action, because a proper rotation preserves the ambient orientation and \(T^{-1}=T\). [Hatcher, Algebraic Topology, Corollary 3.45 and its Čech extension, pp. 255–257](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=264)

The closed-cover Mayer–Vietoris sequence gives
\[
 \check H^1(K_1)\oplus\check H^1(K_2)
 \xrightarrow{\;r_1-r_2\;}\check H^1(L)
 \xrightarrow{\;\delta\;}\check H^2(K)
 \longrightarrow 0.
\]
One construction is to use the ordinary Mayer–Vietoris sequence for the open \(\epsilon\)-neighborhoods of the two compact sets and pass to the direct limit as \(\epsilon\) decreases to zero. Their unions are cofinal among neighborhoods of \(K\). Their intersections are cofinal among neighborhoods of \(L\), because a sequence with distance tending to zero from both compact sets has limit points only in \(L\). The direct limits are the Čech groups, and filtered direct limits of vector spaces are exact. This also covers tangencies in the closed union. [Hatcher, neighborhood formulation of Čech cohomology, pp. 256–257](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=265)

On each open cover \(T\) exchanges the two entries. Applying its pullback and interchanging the order gives \((u,v)\mapsto(T^*v,T^*u)\) on the middle cochains of the Mayer–Vietoris short exact sequence. This is compatible with \(T^*\) on the union cochains and \(-T^*\) on the overlap cochains, because the latter map in the short exact sequence is \(r_1-r_2\). Naturality of the connecting homomorphism gives
\[
                          \delta\, T^*=-T^*\,\delta.
\]
The ordinary small-cochain construction for an open cover makes the same sign computation exact before passing to the limit. Thus \(\delta\) induces an isomorphism from \(Q^-\) to the invariant part of the pocket representation and from \(Q^+\) to its odd part. A fixed pocket contributes one invariant vector. A pair \(P,T(P)\) contributes \(e_P+e_{T(P)}\) and \(e_P-e_{T(P)}\). This proves both count formulas. It also gives the sufficient condition using odd overlap classes, since the \(\pm1\) projections over \(\mathbb R\) commute with taking a quotient by the invariant subspace \({\cal R}\).

## A consequence for one measured half-turn symmetry

In the annular size class \(B_a(c)\subset D\subset B_R(c)\), assume \(k^2\le\lambda_5(A)\) with \(A=B_R(c)\setminus\overline B_a(c)\). Fix incidence \(d\), and suppose the full complex measured pattern, centered at \(c\), is invariant under the half-turn about \(c+\mathbb R d\). If a realizing obstacle has closed overlap \(L=\overline D\cap T\overline D\) whose odd classes all belong to \({\cal R}\), then this datum identifies it among all competitors in the size class. Indeed two distinct candidates would have to be exchanged by the half-turn, and their union would seal a pocket. The topological test excludes such a pocket. This uses the strict endpoint of the annular theorem and no continuation through a sealed component. [Half-turn alternative](annular-rotational-uniqueness.md) · [Strict two-chamber annular bound](annular-discrepancy-count.md)

For an example beyond common-center star-shapedness, take \(c=0,a=1,R=3\), the closed unit ball, and the coaxial solid torus \((\sqrt{x_1^2+x_2^2}-2)^2+x_3^2\le1/16\). These two pieces are disjoint. Join them along the positive \(x_1\) direction by a thin smooth neck with attachments at small disks, and take the half-turn image as the second obstacle. The necks and their attachment neighborhoods can be confined to disjoint open sets on the two sides. The usual outward rounding of a tubular attachment can be done inside its chosen neighborhood, keeping the original closed ball and torus in the closed solid and leaving their walls unchanged elsewhere. For example first overlap the tube by a small amount through each of the two attachment disks, then round their transverse unions in local defining-function charts by a smooth approximation of the minimum from below which agrees with the minimum off a small neighborhood of the equality set. The resulting boundary joins the two punctured connected walls by a cylinder, so is connected and bounds a connected solid with connected exterior. The additions to the shared ball and torus are disjoint. Thus \(L\) is exactly the union of the closed ball and torus, and \(\check H^1(L)\) has dimension one with trivial half-turn action. Neither solid is star-shaped about the origin, since a radial segment across the ball-to-torus gap on the far side of its neck is not contained in it. Both lie in the prescribed size class, so the criterion applies to this shape and its half-turn image in the band \(kR\le121/20\). If the shape were to realize a half-turn-invariant datum in this band, it would have to coincide with its image by the result above, contrary to the disjoint neck locations. In particular its measured pattern has no half-turn symmetry in this band.

The native Danus cold review checked the compact-overlap duality, the sign under exchanging the cover, both pocket orbit counts, and the annular application including the shared-wall example. [Signed fact](../experiments/danus/signed-runs/half-turn-pocket-cohomology/ef26cb39b6127eb7.md) · [Verification receipt](../experiments/danus/signed-runs/half-turn-pocket-cohomology/receipt.json)

## A transverse example with constant rational crossing angle

The preceding simple example has shared wall patches. A variant removes those patches and keeps the same equivariant overlap type. Use the half-turn \(T\) about the \(x_3\)-axis. Choose \(m\ge100\) integral and set \(\alpha=\pi/(2m)\), \(\epsilon=\tan\alpha\), \(b=1/4\), \(B=11/10\) and \(\delta=B\sin\alpha\). For each sign use two disjoint compact pieces
\[
 K_{{\rm b},\pm}=\overline B_B(\pm\delta e_1),\qquad
 K_{{\rm t},\pm}=\left\{(\rho,z,\varphi):
         \sqrt{(\rho-2)^2+z^2}\le b\pm\epsilon\rho\cos\varphi\right\}.
\]
The toroidal pieces are smooth solid tori: their defining equation is smooth on the wall, with \(\rho>0\) and meridian distance to \((2,0)\) positive, and the meridian gradient of that distance has norm one whereas the correction has gradient norm at most \(\epsilon<1/50\). Each meridian section is a disk specified by a positive continuous radial endpoint about \((2,0)\). Indeed, with \(s\) the meridian distance and direction \((\cos\psi,\sin\psi)\),
\[
 s\big(1\mp\epsilon\cos\varphi\cos\psi\big)
       \le b\pm2\epsilon\cos\varphi .
\]
Thus each torus is within meridian distance \((b+2\epsilon)/(1-\epsilon)<3/10\) of its core circle. The displaced balls contain \(B_1(0)\), lie strictly inside the radius \(17/10\) sphere, and are disjoint from both tori. All pieces lie strictly within \(B_3(0)\).

In \(x_1>0\), the minus pieces are contained in the corresponding plus pieces on that half-space, with strict wall ordering away from the plane. For the ball this follows by comparing the squared distances to the two centers; for the torus it is the sign of \(\epsilon x_1\). Join the plus pieces by a thin neck and smooth outward in a strictly positive-\(x_1\) neighborhood of the radial gap and its attachments. Only the plus body changes there, and the added material is outside the minus pieces by the strict ordering. Use its half-turn image for the other neck. The two closed domains still intersect exactly in the disjoint union of the ball lens and the thinner common torus. The lens contracts equivariantly toward the origin by convexity. The common torus contracts equivariantly to its core circle by linear contraction in the meridian displacements, since the disk inequality is \(\sqrt{(\rho-2)^2+z^2}+\epsilon\rho|\cos\varphi|\le b\) and each disk is convex and contains \((2,0)\). The induced half-turn on the circle is homotopic to the identity. Therefore the odd overlap cohomology still vanishes.

All mutual wall contacts are on \(x_1=0\), outside the attachment neighborhoods, and transverse. On the sphere intersection the unit normals have opposite \(x_1\) components of magnitude \(\delta/B=\sin\alpha\) and equal perpendicular components, so their angle is \(2\alpha\). On the torus intersection the two normal directions are \(\nabla s\mp\epsilon e_1\), where \(\nabla s\) has unit norm and is perpendicular to \(e_1\) on this plane. Their angle is \(2\arctan\epsilon=2\alpha\). These contact loops therefore have the same rational angle \(\pi/m\), with no accessible tangency or varying-angle obstruction. The bodies are distinct and neither is star-shaped about the origin. The odd-cohomology criterion rules out a half-turn exchange for these walls in the stated annular band. This construction is a geometric instance of the criterion and leaves the general pocket-bearing case open.

A second native cold review checked the transverse example, including the unchanged overlap under smooth neck attachment and the common rational angle on all three contact loops. [Signed example](../experiments/danus/signed-runs/transverse-half-turn-pocket-example/80896b7602a55965.md) · [Verification receipt](../experiments/danus/signed-runs/transverse-half-turn-pocket-example/receipt.json)
