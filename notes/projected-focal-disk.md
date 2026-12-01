# A projected focal disk excludes thin obstacles even at tangential incidence

Let \(E\) be a fixed oblate spheroid with focal disk \(F\subset\{z=0\}\) centered at zero. Fix a closed planar patch \(P\) with nonempty relative interior, strictly inside \(F\) and separated from its center and rim. Choose \(b_1<\inf_{x'\in P}|x'|\). Suppose the far-field discrepancy from the physical reference, at the **same** positive \(k,d\), has an outgoing Helmholtz continuation \(W\) on \(|x|>b_1\), including the vertical lines \(P\times\mathbb R\). The total field of any realizing obstacle \(D\) equals \(U_E+W\) in the common exterior near infinity. Then
\[
                 P\subset \operatorname{proj}_{z=0}(\overline D).
\]
All unit incident directions are allowed, and the obstacle can be nonconvex and break all reference symmetries. A finite weighted discrepancy with any \(\sigma_1>\max(1,\log(10s/b_1))\), \(s=2a_\perp\), gives the required continuation by the [spherical series estimate](weighted-ball-data-uniqueness.md#from-measured-coefficients-to-a-common-continuation).

## The physical cut cannot be removed on a disk patch

In oblate coordinates \(0<\xi,\ -1\le\eta\le1\), \(\rho=c\sqrt{1+\xi^2}\sqrt{1-\eta^2}\), \(z=c\xi\eta\). At interior disk points away from the rim and center the two angular representations at \(\xi=0\) have opposite signs of \(\eta\) and the same azimuth. The full field \(U_E\) has analytic value trace \(V(\eta,\varphi)\) and \(\xi\)-derivative trace \(H(\eta,\varphi)\) on the angular sphere. The radial equation is regular at zero. The factorial wall coefficients of both the plane wave and its radial derivative, and of the outgoing Cauchy data, remain summable with derivatives after the radial ODE growth \(e^{C(\ell+1)}\) down to zero. Angular analyticity follows by the exponentially bounded complexified angular harmonics, or by expanding in ordinary spherical harmonics with their factorial degree tails. [Endpoint angular traces](convex-comparisons-near-spheroids.md#oblate-limits-of-empty-interior) · [Uniform modal estimates](spheroidal-complex-hypersurfaces.md#stability-on-compact-sets-off-the-wall-and-carrier)

There are two distinct consequences at each \(k>0,d\). First \(V\) cannot vanish on an open upper face of the disk. Otherwise angular analyticity would make \(V\) zero on the entire angular sphere. Each projected total radial mode would vanish both at zero and at the wall \(\xi=\xi_b\). Second, the two physical determinations cannot be restrictions of one analytic solution across any open disk patch. Such a solution would make \(V\) even and \(H\) odd under \(\eta\mapsto-\eta\), by equality of the values and of \(\partial_z=(c\eta)^{-1}\partial_\xi\) on that patch. Analyticity again extends both identities to the full angular sphere. Choose angular modes of definite reflection parity. Then the odd modes have zero value at zero and the even modes have zero derivative there.

In both cases the radial energy boundary term vanishes at both ends of \([0,\xi_b]\) for each mode. The coefficient in the oblate radial equation is
\[
    \lambda_{\ell m}-(kc)^2\xi^2-m^2/(1+\xi^2)
            \ \ge\ \ell-(kc)^2(1+\xi_b^2),
\]
using \(|m|\le\ell\) and the angular min–max bound. Multiplication by the conjugate radial mode and integration imply every sufficiently high mode vanishes on that interval, hence on every exterior slice by ODE uniqueness. On large real slices the unit-modulus plane wave plus a uniformly decaying scattered correction cannot stay in any fixed finite angular span: its pairings with each fixed angular function tend to zero by the Riemann–Lebesgue lemma, while its \(L^2\) norm tends to \(\sqrt{4\pi}\). This proves both assertions for all incidences. [Finite-span exclusion](spheroidal-oblique-projection.md#smooth-wall-patches-and-the-comparison)

## Projection and the two choices of thickness

If a vertical line over any point of \(P\) missed \(\overline D\), both its open half-lines would join the far exterior without hitting the comparison or the disk. By elliptic continuation from infinity on overlapping neighborhoods of those rays, \(u_D-W\) would coincide with the two reference determinations above and below a small disk patch. Both \(u_D\) and \(W\) are analytic on the whole small ball at the crossing. This would remove the reference cut there, contrary to the preceding result. Every point of the test patch is strictly inside the focal disk, so this argument applies to its boundary points as well. The tube radius may depend on the chosen line. The same local argument works for any individual interior disk point with radius greater than \(b_1\).

Now fix a compact positive \(k\)-band. There are \(\delta>0\) and \(\epsilon_1>0\) such that **no** smooth candidate in \(F_\delta=\{\operatorname{dist}(x,F)\le\delta\}\) can have weighted discrepancy smaller than \(\epsilon_1\) at the above \(\sigma_1\), uniformly in \(d\). Otherwise take \(\delta_j,\epsilon_j\downarrow0\), \(k_j\to k_*>0,\ d_j\to d_*\). By the [uniform Dirichlet estimate for flattening obstacles](flattening-screen-data.md#a-shape-independent-local-energy-bound-near-the-disk), the physical total fields extended by zero into the obstacles have uniformly bounded \(H^1\) norm in a fixed ball containing the disk. Take a weak limit \(v\).

For each \(x'\in P\), the projection constraint supplies a point \((x',z')\in\overline D_j\), \(|z'|\le\delta_j\). The zero extension has value zero there by continuity of the Dirichlet field. On almost every vertical line its Sobolev representative is absolutely continuous and agrees with the continuous one. The one-dimensional Cauchy–Schwarz inequality gives
\[
   \int_P |u_j(x',0)|^2\,dx'
       \le \delta_j\!\int_{P\times(-\delta_j,\delta_j)}
                    |\partial_z u_j|^2\,dx'dz\ \longrightarrow\ 0 .
\]
The [Lean slice estimate](../InverseScattering/ProjectedDiskTrace.lean) uses an almost-everywhere existential zero on each line, including either side of height zero. Continuity of the interior planar trace map gives \(v|_P=0\). On compact sets just above \(P\), the upper ray stays outside \(D_j\) for all large \(j\), and the discrepancy continuation tends uniformly to zero. Hence \(v\) there equals the upper reference field at \(k_*,d_*\). Its smooth trace is \(V\), giving zero on an open upper face of the disk, also impossible. This proof does not require a nonzero odd far-field coefficient; it covers exactly horizontal incidence.

The exponent \(\sigma_1\) was selected using the fixed off-center test patch **before** obtaining \(\delta\). In the [oblate data uniqueness theorem](weighted-oblate-data.md) one may then select a smaller central ball inside \(F_{\delta/2}\), increase the exponent to continue the discrepancy on the complement of that core, and decrease the tolerance. Neither change weakens the initial projection test.
