# The exponential spike at six and on a larger one-wave band

Let \(e\) be the geometric north axis and \(D_n\) the analytic solid of radius \(1+\exp[-n(1-\omega\cdot e)]\). On the unit-core scale put
\[
 K_2=\pi\left(\frac{4}{3(\log 2-2/3)}\right)^{1/3}.
\]
**On each compact positive band \(I\subset(0,K_2)\), all sufficiently large integers \(n\) have the following property. For each \(k\in I\) and each single real unit incidence \(d\), the full complex far field identifies \(D_n\) against every bounded connected smooth sound-soft obstacle with connected exterior.** Here \(K_2\) is about 11.6. The threshold \(n_0(I)\) is implicit. In particular this resolves the previous \(k=6\) benchmark, including in the original axial direction and with a comparison that could have been nonconvex and resonant. The original axial result has its own [native proof and review](../experiments/danus/single-wave-uniqueness/analytic-spike-at-six-review/full-uniqueness/receipt.json).

The [independent all-incidence review](../experiments/danus/single-wave-uniqueness/analytic-spike-at-six-review/all-incidence-band/receipt.json) checks the full two-quadrature band deduction against the cited analytical predecessors. In particular the shifted-half-ball bound at six and the compact-band result have separate model reviews; the underlying PDE continuation is a paper proof.

## The reflected field bounds where a second wall could accumulate

Suppose there were exact distinct comparisons \(C_j\) with \(n_j\to\infty,\ k_j\to k_*\in I,\ d_j\to d_*\). The [finite-tree argument](arbitrary-ball-core-and-thin-branches.md) and accessible tangency put \(\overline C_j\) strictly inside \(D_{n_j}\) eventually. Pass to a Hausdorff limit \(L\subset\overline B_1\cup[e,2e]\). Use \(r=|x|,\ z=e\cdot x,\ X=\log r,\ Y=\theta\) with \(z=r\cos\theta\).

The actual nonlinear [meridian reflection](../experiments/danus/single-wave-uniqueness/analytic-spike-at-six-review/predecessors/ab0ea043b782b390.md) extends the reference fields to compact off-axis tubes in
\[
 0<r<1,\qquad \cos\theta\cosh(\log r)<1 .
\]
For any target satisfying the strict inequality one can enlarge its angular interval a little and take a logarithmic depth \(T>|\log r|\) so that \(\cos(\Re Y)\cosh(\Im Y)<1-\delta\) throughout the bounded complex wall rectangle. For \(\cos(\Re Y)<0\) the maximum is at zero imaginary part. Thus the logarithmic wall height \(\log(1+\exp[-n(1-\cos Y)])\) tends to zero with all derivatives there. The [azimuthal-mode argument](rational-spike-uniqueness.md#summing-the-physical-azimuthal-modes) uses precisely this smallness on each selected rectangle, and gives convergence to the actual ball field \(U_B\) for \((k_*,d_*)\). Its constants are chosen before \(j\) for each compact path. It permits arbitrary varying incident directions and frequencies in a compact positive band.

Inside the unit ball the inequality is \(z<2r^2/(1+r^2)\). The region missed by the continuation has closure contained in
\[
 H=\{r\le1,\ (2-z)r^2\le z\}.
\]
It is contained in the ball of radius \(1/2\) centered at \(e/2\), since \(z\ge2r^2/(1+r^2)\ge r^2\) on \(H\). [Half-ball inequality in Lean](../InverseScattering/PolarSpikeReflection.lean)

Each off-axis point in the continuation region can be joined inside it to a regular point below the wall. In the meridian move radially out toward \(r=1\) at fixed angle, where a collar covers any compact interval of angles strictly between the poles. The punctured three-dimensional region is connected. Paths can avoid the spike axis, the incidence axis, and the countably many ball-zero circles by the elementary path construction in the [rational-spike proof](rational-spike-uniqueness.md#excluding-a-second-wall-from-compact-zero-free-paths). Divide the total reference field by \(r-R_{n_j}(\theta)\) to cross the known zero surface at a regular point; its quotient converges there to \(U_B/(r-1)\). The first hit of \(\overline C_j\) along a tube with nonzero reduced reference field would contradict the Dirichlet trace on the comparison wall. The neighborhood version excludes the endpoint from \(L\). Regular off-axis points of the unit sphere are treated directly in that collar.

It follows that outside \(H\), the set \(L\) is contained in the stem, the two axes and at most countably many smooth circles. The open exterior of \(H\) is connected: at \(0\le z\le1\) a point outside it can move horizontally outward at fixed \(z\), since the excluded cross sections are centered disks; points with \(z<0\) or \(z>1\) already lie outside its full height range. Thus all points of that exterior away from those curves belong to the unbounded component \(E\) of \(\mathbb R^3\setminus L\). In particular the complement of \(E\) outside \(H\) has zero volume.

For the original axial experiment at six there is already a shorter contradiction. The [limiting cavity theorem](analytic-spike-limit-cavity.md) requires a bounded component of \(\mathbb R^3\setminus L\) with a Dirichlet mode at 36. Such a component lies in the closed half-ball above, since outside it \(E\) occupies full volume. The lowest Dirichlet eigenvalue of that half-radius ball is \(4\pi^2>36\). The argument below removes the axial restriction and enlarges the band.

## Both physical quadratures must grow

Take a smooth real cutoff \(\chi\), one in a neighborhood of the closed \(B_3\) and supported in \(B_4\); all obstacles lie in \(B_3\) eventually. For a real unit vector \((a,b)\) set
\[
 w_j(a,b)=\chi\,[a\Re u_{C_j}+b\Im u_{C_j}]
\]
on the comparison exterior, extended by zero through \(C_j\). The Dirichlet condition gives an \(H^1\) field. Its compactly supported forcing \(f_j=[-\Delta,\chi]\,\bigl(a\Re u_{C_j}+b\Im u_{C_j}\bigr)\) in the exterior lies in a fixed annulus. Its \(L^2\) norm is uniformly bounded by the direct convergence of the reference fields there, since Rellich identifies the two physical fields outside the reference. Testing the exterior equation by \(w_j\) gives
\[
 \|\nabla w_j\|_2^2-k_j^2\|w_j\|_2^2=\langle f_j,w_j\rangle .
\]

The minimum \(L^2\) norm of these fields over all real unit \((a,b)\) tends to infinity. Otherwise take a bounded subsequence of such fields and convergent coefficients. The testing identity gives an \(H^1\) bound. On \(E\cap B_3\) away from the origin, its limit is \(a\Re U_B+b\Im U_B\) for the limiting unit coefficients. In fact local tests there eventually miss \(C_j\); exterior convergence identifies the limit on the common annulus inside \(\{\chi=1\}\), and unique continuation propagates it along paths in \(E\) inside \(B_3\). Such paths to the annulus exist since \(L\subset\overline B_2\); one stops at their first exit from an enclosing sphere. Removing one point from a connected open region in three dimensions preserves path connectivity.

This limit is impossible in \(L^2\). In spherical coordinates about \(d_*\), write \(\mu=d_*\cdot x/r=\lambda r\). The [ball's uniform small-radius asymptotic](../experiments/danus/single-wave-uniqueness/analytic-spike-at-six-review/predecessors/356c7e8f11d113f5.md), for bounded real \(\lambda\), is
\[
 U_B(r,\lambda r)=-\frac{e^{k_*/(2r)}}{\sqrt2 r}
                  e^{ik_*\lambda/2}(1+O(r)).
\]
For \(d_*=\pm e\) choose a \(\lambda\)-interval with sign giving \(z<0\). Otherwise restrict to an open arc of azimuths in \(d_*^\perp\) whose directions have strictly negative \(e\)-projection, so \(z<0\) there for all sufficiently small \(r\). In either case shrink a bounded interval in \(\lambda\) so that the absolute value of \(a\cos(k_*\lambda/2)+b\sin(k_*\lambda/2)\) has a strictly positive lower bound. Such an interval exists for every real unit pair. The wedge lies outside \(H\) and hence almost everywhere in \(E\). Its volume element is \(r^3\,dr\,d\lambda\,d\phi\); the squared norm of the quadrature dominates a constant times \(\int_0^\delta r e^{k_*/r}\,dr=\infty\). This proves the claimed uniform divergence along the sequence.

## Two limiting trials on the same small region

Choose an \(L^2\)-orthonormal basis of the two real cutoff fields' span at each \(j\). The divergence of the minimum on the coefficient unit circle shows that the coefficients of every normalized basis vector tend to zero. Its commutator therefore tends to zero in \(L^2\). The energy identity now gives bounded \(H^1\) norms. On a common subsequence they converge strongly in \(L^2\) and weakly in \(H^1\) to two orthonormal real fields. Both are zero in \(E\): their uncut restrictions converge to zero in the common exterior annulus, and uniqueness continues this zero inside the region where the cutoff is one. In the remaining exterior annulus the fields equal small multiples of uniformly bounded reference fields. Both limits are supported, up to null sets, in \(H\). For every real linear combination of them, weak lower semicontinuity and the same energy identity give Rayleigh quotient at most \(k_*^2\).

The cross section of \(H\) at \(0\le z\le1\) has squared radius \(z/(2-z)-z^2\). Hence its volume is
\[
 |H|=\pi\int_0^1 \left(\frac{z}{2-z}-z^2\right)dz
       =2\pi(\log2-2/3).
\]
For each \(\delta>0\) the two global \(H^1\) trials lie in \(H^1_0(H_\delta)\), with \(H_\delta=\{x:\operatorname{dist}(x,H)<\delta\}\), by compact support and mollification. Thus \(\lambda_2(H_\delta)\le k_*^2\). The Krahn–Szegő inequality for the second Dirichlet eigenvalue bounds it below by the first eigenvalue of a ball of volume \(|H_\delta|/2\). Letting \(\delta\downarrow0\) gives \(k_*\ge\pi[8\pi/(3|H|)]^{1/3}=K_2\), contradicting \(I\subset(0,K_2)\). This uses the two independent physical quadratures of the **one** incident wave. [Brasco–Pratelli, Corollary 3.2](https://cvgmt.sns.it/paper/1034/)

The same spectral bound also gives a gap in the measured data. For each fixed compact set \(\Gamma\) of zero \(H^1\) capacity, comparison obstacles confined to a sufficiently thin neighborhood of \(H\cup\Gamma\) have far fields at an \(L^2(S^2)\) distance of at least \(\eta>0\) from those of the unit ball. The bound is uniform on \(I\times S^2\). Both the neighborhood thickness and \(\eta\) are implicit. [Proof of the measured gap](ball-data-gap-outside-hidden-region.md)
