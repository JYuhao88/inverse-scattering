# A matching obstacle must penetrate the analytic collar of a reference

Let \(D\) be a fixed bounded smooth sound-soft domain with connected exterior. Let \(K\Subset D\) be a smooth closed solid with connected interior and exterior. Suppose the total field of \(D\) at the prescribed positive wavenumber and plane wave has a single-valued Helmholtz continuation \(U\) to \(X_K=\mathbb R^3\setminus K\). Then every bounded connected smooth sound-soft domain \(C\) with connected exterior and identical full complex far field satisfies
\[
                              \overline C\cap K\ne\varnothing .
\tag{1}
\]
The result permits crossing, contact, and bounded pockets in the common exterior of \(D\) and \(C\). If the continuation is available on the exterior of some smooth core \(K_0\Subset\operatorname{int}K\), then the stronger conclusion is
\[
                                  C\cap\operatorname{int}K\ne\varnothing .
\tag{2}
\]
In particular mere contact with \(\partial K\) fails under this buffered hypothesis.

## Gluing across disjoint solids

If \(\overline C\) and \(K\) are disjoint, the common exterior \(X_K\cap X_C\) is connected. Given any point there, take a path in \(X_K\) to a sufficiently distant point. Choose a thin closed smooth enlargement of \(\overline C\) disjoint from \(K\) and from the path endpoints. If the path enters the enlargement, replace the segment between its first and last contacts by a path on the outer offset wall. That wall is connected. Indeed a bounded connected smooth solid with connected exterior has connected boundary by Jordan–Brouwer separation, and the normal offset preserves its topology. The modified path avoids both original closed solids. This detour works in the common exterior of the core and the comparison, irrespective of the topology of the common exterior of the original reference and comparison. [The related disjoint-solid argument](ordered-or-crossing-loop.md)

By Rellich uniqueness the physical comparison total agrees with \(U\) in the far zone. Helmholtz unique continuation gives agreement throughout \(X_K\cap X_C\). Since \(X_K\cup X_C=\mathbb R^3\), the two solutions glue to an entire Helmholtz field. Subtract the given incident plane wave. The entire outgoing difference vanishes by free-space radiation uniqueness, whereas the total has zero trace on the reference wall and the plane wave has modulus one there. This proves (1). For (2), if \(C\) were disjoint from \(\operatorname{int}K\), then its closure would also be disjoint from that open set. It would therefore be disjoint from \(K_0\), contrary to (1) for \(K_0\). This step uses genuinely deeper continuation. The gluing argument by itself gives (1) for a core known only through its open exterior.

There is also a symmetric version. If the comparison field continues outside its own smooth core \(L\Subset C\), apply the same detour and gluing directly to the two continued fields outside \(K\) and \(L\). Equality of the data requires \(K\cap L\ne\varnothing\), so \(C\cap\operatorname{int}K\ne\varnothing\) even without any deeper reference continuation: any point of \(K\cap L\) has an open neighborhood in \(C\), and \(K\) is the closure of its interior. This covers real-analytic comparisons by the collar argument below. With buffers for both reference and comparison, (1) for their two deeper cores gives an intersection in the interiors of both larger cores.

## A fixed penetration depth for an analytic reference

If \(\partial D\) is real analytic, one can choose \(\eta>0\) independently of the positive wavenumber and the plane-wave direction such that every matching comparison has
\[
                    C\cap\{x\in D: \operatorname{dist}(x,\partial D)>\eta\}\ne\varnothing .
\tag{3}
\]
To justify one collar for all fields, at each reference wall point use the harmonic lift \(e^{kx_4}u_D(x)\) with zero trace on the fixed analytic cylinder. A fixed real local patch and the Banach subspace of harmonic \(C^{2,1/2}\) functions with zero trace on its wall part suffice. Each member has a local holomorphic extension by analytic boundary regularity. The sets admitting an extension of sup norm at most \(m\) on a polydisk of radius \(1/m\) are closed by Montel compactness and cover the Banach space. Baire gives one with interior. Subtracting an extension at a center of that interior and rescaling gives one common extension radius for the entire subspace. Restriction to \(x_4=0\) gives a real Helmholtz extension on a fixed reference patch for each \(k\), with constants in the amplitude allowed to depend on the field. The physical lifts lie in the indicated subspace by local smooth Dirichlet regularity on a slightly larger patch. [Fixed-wall analytic boundary continuation](near-tangent-analytic-walls.md)

A finite cover makes this local argument into a single collar. In a tubular product about the reference wall, shrink each tangential patch and take a common thickness so its whole product lies in a local extension neighborhood. On each component of an overlap product the local fields agree on its exterior side and hence everywhere by the analytic identity theorem. Gluing with the physical exterior gives one single-valued field on the exterior of the depth-\(2\eta\) core, after reducing \(\eta\) to be below the tubular radius and one half the collar thickness. The two depth cores are smooth solids with the original topology, since a smooth ambient normal-coordinate isotopy carries the reference wall to each inward level. Apply (2) with the depth-\(2\eta\) and depth-\(\eta\) cores. This proves (3), uniformly on every compact positive band and in fact for all positive wavenumbers. The depth is implicit.

This is also a geometric tolerance statement. If a closed candidate lies outside the open depth-\(\eta\) core, every candidate within Hausdorff distance less than \(\eta\) of it misses the closed depth-\(2\eta\) core. In fact points there have distance at least \(\eta\) from the complement of the open depth-\(\eta\) core, by the distance-to-wall inequality and the fact that a path exiting \(D\) must cross its wall. None of those smooth candidates can match.

## Positive data separation for rigid copies of a fixed comparison

Fix one comparison shape \(C_0\) in the same smooth connected class and a compact positive frequency band. On all rigid copies \(QC_0+a\), with \(Q\in SO(3)\), that avoid the open depth-\(\eta\) core, the \(L^2(S^2)\) distance of the physical complex far fields from that of \(D\) has a uniform positive lower bound over the band and all directions. For bounded translations this follows from compactness. Avoiding the open core is closed on the rigid-motion parameters by testing the closed translated solids, physical far fields depend continuously on the fixed-shape frequency and angular parameters, and (3) rules out equality at every parameter.

For unbounded translations use covariance, with the reference coordinate origin fixed:
\[
 A_{QC_0+a}(\omega;k,d)=
       e^{ik(d-\omega)\cdot a}A_{C_0}(Q^T\omega;k,Q^Td).
\]
The cross inner product with the reference datum tends to zero uniformly in the band, \(Q\), and \(d\). Its angular amplitude belongs to a compact subset of \(C(S^2)\) by joint continuity. Approximate that subset uniformly by a finite set of smooth functions. For a fixed smooth amplitude, integrate in latitude \(s=\omega\cdot\widehat a\) and azimuth. The latitude integral has phase \(e^{\pm ik|a|s}\); the azimuthal average is bounded at the endpoints and has integrable derivative bounded by \(2\pi\|\nabla_{S^2}f\|_\infty(1-s^2)^{-1/2}\), uniformly in \(\widehat a\). Integration by parts and the positive band minimum give uniform decay. The reference far-field norm has a positive minimum on the band and direction sphere: zero far field would make its scattered field vanish by Rellich and violate its sound-soft boundary condition. The square of the difference norm therefore has a positive lower bound for all sufficiently large translations as well. This conclusion needs a fixed comparison shape up to rigid motion, and makes no uniform direct-scattering claim for arbitrarily varying smooth geometries.

For the outer quartic at \(c=1,k=6\), this penetration condition supplements the certified containment and the north–south height condition. It excludes all remaining smaller candidates confined to a sufficiently thin outer boundary layer. It provides neither an explicit collar width for that quartic nor a complete classification of the strictly smaller candidates. [Certified quartic confinement](outer-quartic-confinement-at-six.md) · [The two-sided height test](quartic-north-stem.md)

The persistent Danus verifier accepted the standalone geometric, all-frequency, and rigid-motion arguments. The reviewed proof ends before the numerical quartic application. [Native fact](../experiments/danus/single-wave-uniqueness/analytic-collar-penetration-review/430045a60315f1f5.md) · [Review receipt](../experiments/danus/single-wave-uniqueness/analytic-collar-penetration-review/receipt.json)
