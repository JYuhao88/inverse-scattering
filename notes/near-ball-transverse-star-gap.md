# An all-frequency transverse exclusion with only two outer derivatives

Fix \(b,L,h>0\), \(0<\delta<b\), and a center \(c\). Let \(O\) have smooth radial wall \(r=b+\rho(\omega)\) about \(c\). Let \(C\) be a distinct bounded smooth sound-soft solid with connected exterior, \(\overline C\subset\overline B_L(c)\), and a point \(z_C\) satisfying \((y-z_C)\cdot\nu_C(y)\ge h\) everywhere on its wall. Its position, derivatives and symmetry are otherwise unrestricted. Each measurement refers to one unit-amplitude traveling plane wave of direction \(d\).

**There is \(\eta_0(b,L,h,\delta)>0\) such that, whenever \(\|\rho\|_{C^2}\le\eta_0\), the full complex patterns of \(C,O\) differ at every \(k>0\) and every \(d\) for which**
\[
 \exists\, |n|=1,\quad n\cdot d=0,\qquad
                   \sup_{y\in\overline C} n\cdot(y-c)\le b-\delta .
 \tag{1}
\]
In particular, every such \(C\) contained in \(\overline B_{b-\delta}(c)\) is distinguished by each individual incidence at every frequency. Condition (1) also covers crossing obstacles and seals in their common exterior. An explicit tolerance for \(\eta_0\) is not provided.

Two separate estimates hold. For \(0<k\le K<\infty\), one may omit (1) entirely, with the tolerance now depending on \(K\). For \(k\) sufficiently large under (1) we obtain a positive lower bound on an averaged trace of the actual total of \(C\) on an exposed patch of \(\partial O\). Third derivatives of that wall can be arbitrarily large.

## A support ball and compactness for bounded frequencies

Translate \(c=0\). The support condition puts \(B_h(z_C)\) in the star kernel and makes the wall a radial graph \(y=z_C+R(\theta)\theta\). Indeed any point in this ball has strictly positive outward support at every wall point. A nearest-point test puts it inside the solid and every ray crossing from it is transverse and outward. In particular \(h\le R\le2L\) and the identity \(R^2/\sqrt{R^2+|\nabla_S R|^2}\ge h\) gives a uniform Lipschitz constant. The divergence theorem bounds the surface area by \(3|C|/h\). For the actual exterior Neumann density \(g_C\) the star-combined boundary equation gives
\[
 \|g_C\|_{L^2(\partial C)}\le 2(1+4kL)|\partial C|^{1/2}/h,
 \qquad \|g_C\|_1\le M(1+k)
\]
with \(M\) depending only on \(h,L\). [Spence, Chandler-Wilde, Graham and Smyshlyaev, Theorem 1.1 and the star-combined equation](https://people.bath.ac.uk/eas25/papers/scom.pdf) · [Physical trace normalization](return-boundary-trace.md)

Suppose there are distinct matches with \(\eta_j=\|\rho_j\|_{C^2}\to0\) and \(0<k_j\le K\). Take subsequences with \(k_j\to k_*\ge0\), \(d_j\to d_*\), \(z_j\to z\) and uniformly convergent radial profiles \(R_j\to R_*\). They define a positive Lipschitz radial limiting solid \(C_*\) with connected exterior. Compact subsets of its interior or exterior eventually lie on the corresponding side of every wall: the strict radial inequalities persist uniformly away from the center, and a ball about the center stays inside.

The wall measures \(q_j=g_j\,dS_j\) are bounded in \(H^{-1}(\mathbb R^3)\). In fact the one-dimensional \(H^1\) point evaluation bound on \([h/2,2L+1]\) controls the trace of a smooth test function on each ray from \(z_j\). Integrate against the uniformly bounded radial area Jacobian, using \(s^2\ge h^2/4\) on this interval to compare with the three-dimensional norm. Thus \(\|v\|_{L^2(\partial C_j)}\le C(h,L)\|v\|_{H^1(\mathbb R^3)}\), giving the assertion by the density bound.

Extend the physical total by zero inside \(C_j\). On the whole space this equals \(e^{ik_jd_j\cdot x}-\Phi_{k_j}*q_j\), with \(\Phi_k(x)=e^{ik|x|}/(4\pi |x|)\), by the distributional direct equation and outgoing uniqueness. The potentials are uniformly \(H^1\) on each fixed ball even as \(k_j\downarrow0\). To see this use a compactly supported smooth cutoff equal to one on all observation–source displacements of that ball. Applying \(1-\Delta\) to the cut-off kernel gives the unit point mass plus an \(L^1\) function, uniformly on \(0\le k\le K\). Fourier transformation therefore bounds its operator norm \(H^{-1}\to H^1\). A weak \(H^1_{\rm loc}\) subsequential limit \(U\) vanishes inside \(C_*\) and solves the limiting Helmholtz equation in its exterior. Its exterior trace is zero by the trace theorem on the Lipschitz wall.

Beyond a fixed large sphere the two physical totals agree at **each** \(k_j>0\), by Rellich in the unbounded common exterior. The totals of \(O_j\) converge there to the ball total at \(k_*,d_*\), including the static total \(1-b/|x|\) when \(k_*=0\). This follows from the [fixed-ball direct-field convergence under spherical squeeze](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze). Thus \(U\) agrees on the tail with this ball field. Its continuation is analytic off the origin, and \(X_{C_*}\setminus\{0\}\) is connected. Unique continuation transfers the equality to that set. At positive \(k_*\), the [ball nodal classification](ball-nodal-rigidity.md) puts all real zeros off \(\{|x|=b\}\cup\{0\}\) in the union of at most countably many azimuthal circles and points. They have zero surface area. At \(k_*=0\) the only exterior continuation zeros lie on the same sphere. Because \(U\) has zero trace and the continued ball field is smooth away from zero, no relatively open Lipschitz wall patch can lie away from this sphere and the origin. Hence \(\partial C_*\subset\{|x|=b\}\), using absence of isolated wall points. Its compact embedded Lipschitz wall is a two-manifold, so invariance of domain and connectedness of the sphere give \(C_*=B_b\).

For each small \(\epsilon>0\), the two solids now both contain \(B_{b-\epsilon}\) and lie in \(B_{b+\epsilon}\) eventually. A distinct match supplies a nonempty zero-Dirichlet chamber for a physical quadrature inside the open annulus, even with pockets. Its zero extension gives \(k_j\ge\pi/(2\epsilon)\) from the first radial level of this annulus, which contradicts \(k_j\le K\). [Filled-chamber construction](annular-discrepancy-count.md) This proves the bounded-frequency statement. It permits nonsymmetric, nonconvex comparisons at all relative placements subject to the fixed support and size bounds.

## The exposed transverse patch at high frequency

For (1) choose orthonormal tangent coordinates \(s,t\) along \(d,e\) in the plane normal to \(n\) at \(bn\). On a fixed small rectangle the round wall has graph \(X_0(s,t)=sd+te+\sqrt{b^2-s^2-t^2}\,n\). For small \(\eta=\|\rho\|_{C^2}\), the corresponding wall patch \(X(s,t)\) has \(\|X-X_0\|_{C^2}\le C_b\eta\), by the graph formula and the inverse function theorem with its transverse derivative bounded below. The rectangle and constants work in every such frame by rotation. Its height exceeds \(b-\delta/2\) after shrinking. A small \(C^2\) radial perturbation of the sphere remains strictly convex; from every patch point the open \(+n\) ray misses \(O\) by the supporting plane and positive normal component, and misses \(C\) by (1). At a match continuity from this unbounded common exterior would force \(u_C=0\) on the full patch.

For every source \(y\in\overline B_L\) of height at most \(b-\delta\), set \(\phi_X=|X-y|-d\cdot X\). At the central round point,
\[
 \partial_s\phi_{X_0}
       =d\cdot (bn-y)/|bn-y|-1\le-\gamma<0
\]
uniformly, since the displacement has \(n\)-component at least \(\delta\) and bounded length. By compactness and smallness, \(\partial_s\phi_X\le-\gamma/2\) on the rectangle. All source distances are at least \(\delta/2\). Fix a nonnegative smooth interior cutoff \(\chi(s,t)\) of integral one and put \(\alpha_X=\chi/(4\pi |X-y|)\). The plane-demodulated trace of the physical single layer involves
\[
 I_X(y)=\int e^{ik\phi_X}\alpha_X\,ds\,dt.
\]
After one integration in \(s\) by parts its amplitude, apart from \(-1/(ik)\), is \(B_X=\partial_s(\alpha_X/\partial_s\phi_X)\). Both \(B_X\) and its round counterpart \(B_0\) have compact support; \(\|B_X-B_0\|_1\le C\eta\) by the two-derivative graph bound and the nonvanishing denominators. Keep the oscillation at the **actual** phase \(X\) in both terms. Integrate \(B_0\) once more by parts. Now only \(\partial_s B_0\), \(\partial_s\phi_X\) and \(\partial_s^2\phi_X\) occur. They are uniformly bounded, with \(|\partial_s\phi_X|\) bounded below. This proves
\[
                   |I_X(y)|\le C\bigl(\eta/k+1/k^2\bigr).
\]
In particular, no third derivative of the actual wall enters. This refines the [smooth transverse-support patch estimate](transverse-support-frequencies.md).

The incident wave contributes exactly one to \(\int\chi e^{-ikd\cdot X}u_C(X)\). For \(k\ge1\) the scattered contribution has modulus at most \(2CM(\eta+1/k)\). Choose a small upper bound for \(\eta\) and then a sufficiently large \(K_0\) to make this less than \(1/2\) for all \(k\ge K_0\). The averaged trace therefore has modulus at least \(1/2\), ruling out the wall zero forced by a match. Combining with the bounded-band result up to this fixed \(K_0\) proves the all-frequency assertion.

## Examples with uncontrolled higher derivatives

In units \(b=1,L=2,h=1/8,\delta=1/4\), consider reference graphs
\[
 r_j(\omega)=1+j^{-5/2}\operatorname{Re}\big((\omega_1+i\omega_2)^j\big)+j^{-3}\omega_1 .
\]
Their \(C^2\) perturbations tend to zero, whereas their third equatorial azimuthal derivatives have supremum growing on the order of \(\sqrt j\). For all sufficiently large \(j\), every one-wave experiment distinguishes this reference from **every** comparison in \(\overline B_{3/4}\) with the prescribed support margin. This permits nonconvex comparison graphs with unbounded curvatures. For instance \(r'_m=1/2+(20m)^{-1}\operatorname{Re}\big((\omega_1+i\omega_2)^m\big)\) has uniformly positive radial support exceeding \(1/8\).

Crossing comparisons are also possible. The ellipsoid with semiaxes \((3/5,5/4,4/5)\) lies on both sides of the reference wall for large \(j\). For \(d=e_3\) its first-coordinate support is \(3/5\), giving (1) with slack, and its ball-centered star support exceeds \(1/8\). Small \(C^1\) perturbations retain these properties and may break its symmetries. Each axial experiment separates every such comparison at all positive frequencies. For a comparison without a transverse support deficit, the high-frequency argument supplies no contradiction.

[Lean two-stage integral estimate](../InverseScattering/TransversePatchRemainder.lean) · [Axiom audit](../experiments/devcloud/20261201T213033Z-bca57449/lean-target-axioms.log) · [Native review of the physical theorem](../experiments/danus/signed-runs/near-ball-transverse-star-gap/receipt.json) · [High-frequency extension to point-star comparisons](weak-star-transverse-volume-gap.md)
