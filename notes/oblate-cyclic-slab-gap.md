# Cyclic symmetry excludes a horizontally illuminated oblate slab limit

Let \(E\) be an oblate spheroid with transverse semiaxis \(a_\perp\), symmetry axis \(z\), and focal disk \(F\subset\{z=0\}\). Fix a real unit incidence direction \(d\) tangent to that plane and \(k>0\). Choose an integer \(N\) such that
\[
                               \lfloor N/2\rfloor>k a_\perp .
\]
Among smooth bounded sound-soft comparisons with connected exterior, invariant under rotation about the same axis by \(2\pi/N\), the complete complex far field of \(E\) has a positive \(L^2(S^2)\) distance from all comparators contained in a sufficiently thin bounded slab about \(z=0\). The lateral radius of the slab is any fixed finite value. No curvature, axial mirror symmetry, or trapping bound is needed. In particular arbitrary axisymmetric comparisons of this thin type are excluded at every positive frequency. The comparison symmetry is about the reference axis through the same center line.

For non-tangential incidence the odd-observation thin-slab test already gives this exclusion even without the rotation hypothesis on the comparison. Its \(O(\sqrt\delta)\) bound and the argument below combine to give a uniform positive gap for the cyclically invariant comparison class on a compact positive-frequency band and all incidence directions, by choosing the displayed inequality with the upper endpoint of the band. [Thin support and odd reference scattering](flattening-screen-data.md)

## Synthesizing one high azimuthal class from the same data

Put \(m=\lfloor N/2\rfloor\), \(\vartheta=2\pi/N\), and let \(Q\) rotate the transverse plane by \(\vartheta\). For the prescribed plane wave and its rotated incidences, form the finite incident sum
\[
       p_m(x)=\sum_{j=0}^{N-1}e^{imj\vartheta}
                         e^{ik(Q^jd)\cdot x}.
\]
It satisfies \(p_m(Qx)=e^{im\vartheta}p_m(x)\). Since the tangential orbit directions are distinct, the sum is nonzero. For example along a real ray with pairwise distinct projections of the orbit directions, its Cesàro squared modulus tends to \(N\) by integration of the distinct exponential frequencies. The same argument works for any nonaxial direction.

For a comparison invariant under \(Q\), direct uniqueness and rotation covariance give
\[
                 A_C(\omega,Q^jd)=A_C(Q^{-j}\omega,d),
\]
and likewise for \(E\). A hypothetical single-wave convergence in \(L^2(S^2)\) for the comparisons therefore implies convergence for the incident sum \(p_m\), by the finite combination of these rotated patterns. This uses only the one original data function and geometry of the comparison, not an assumption of independently matched measurements. The corresponding total fields for \(p_m\) satisfy the same character identity as \(p_m\), by covariance and uniqueness; their zero extensions do as well.

## The limiting energy cannot lie in a high azimuthal class

For comparisons in shrinking bounded slabs, the fixed-ball outgoing variational estimate gives a uniform \(H^1\) bound for the zero-extended physical total fields. One may use the bound for each plane wave in the finite sum and then add them. Its proof uses that the fixed planar limiting carrier has measure zero and connected complement, the real nonpositive spherical DtN form, and outgoing uniqueness; it requires no uniform direct estimate for the varying obstacles from their shape alone. [Geometry-independent near-slab bound](flattening-screen-data.md#a-shape-independent-local-energy-bound-near-the-disk)

Pass to a weak \(H^1\), strong \(L^2\) limit \(v\) on a fixed large ball. Enclosing-sphere Green representation verifies that its outgoing correction has the reference far field for the synthetic incidence. The oblate reference total field \(U_m\) for that incidence continues analytically off \(F\) by linearity from the individual waves. The complement of the union of the slab's limiting disk carrier and \(F\) is connected. Rellich and unique continuation there yield \(v=U_m\) off that union. In particular \(v|_E\in H^1_0(E)\), since \(U_m\) is smooth near the reference wall, where its value is zero, and the added planar carrier has volume zero. Equivalently one may compute the \(H^1\) trace in a wall collar using the same continued reference representative, which is smooth across the plane away from \(F\). The field is nonzero on \(E\): a zero open subset would make \(U_m\) vanish in the connected complement of \(F\), contrary to the nondecay of \(p_m\) and the decaying scattered part. [Oblate continuation off the focal disk](spheroidal-oblique-projection.md#complex-meridian-growth-of-the-reference-field)

Testing each zero-extended comparison total field \(u_j\) weakly by \(\psi\overline{u_j}\), with \(\psi\ge0\) a fixed compact smooth cutoff, then passing by strong \(L^2\) convergence and lower semicontinuity of the localized gradient energy, gives
\[
 \int \psi|\nabla v|^2
       +\Re\int\overline v\,\nabla v\cdot\nabla\psi
       -k^2\int\psi|v|^2\le0 .
\]
To localize to \(E\), choose cutoffs tending to its indicator, with derivatives only in a vanishing collar of \(\partial E\). The cross term tends to zero because the continued reference field is smooth and vanishes on that wall, so \(|v|=O(\operatorname{dist}(\cdot,\partial E))\) in the collar. Consequently
\[
                              \int_E|\nabla v|^2\le k^2\int_E|v|^2 .
\]
This is the actual physical screen limit inequality. It does not suppose a particular transmission law at the focal disk. [Localized energy for flat limits](flattening-screen-data.md#local-energy-at-a-limiting-screen-and-a-horizontal-incidence-cutoff)

The rotational character survives weak convergence. Thus for almost every meridional coordinate \((\rho,z)\), the angular Fourier series of \(v\) contains only orders \(\ell\equiv m\pmod N\). Each such order has \(|\ell|\ge m\). Parseval on the angular fibers and the cylindrical energy formula give
\[
       \int_E|\nabla v|^2
            \ge \int_E\rho^{-2}|\partial_\varphi v|^2
            \ge \frac{m^2}{a_\perp^2}\int_E|v|^2>k^2\int_E|v|^2 .
\]
The axis has measure zero and the inequality may first be integrated on \(\rho\) bounded away from zero. This contradiction proves that no matching-data sequence collapses into the slab. If there were no positive gap at any sufficiently small thickness, one could choose such a sequence with thickness and data discrepancy both tending to zero, so the claimed positive gap follows.

For uniformity on a compact positive-frequency band, use a violating sequence and extract limits of the experiments. If the limiting direction is non-tangential, odd-observation separation applies without the rotation hypothesis, since the odd reference field has nonzero far field and is continuous in the parameters. If it is tangential, its rotated orbit consists of distinct directions. The synthetic incident sums then converge locally smoothly to the nonzero limiting sum, the cutoff estimate uses the converging wavenumbers, and the same strict azimuthal bound holds. No conclusion for completely nonsymmetric, tangentially illuminated slab comparators above the known real energy threshold follows from the cyclic argument.
