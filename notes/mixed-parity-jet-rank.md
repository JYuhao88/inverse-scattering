# Joint real derivative rank for two standing parities

Let \(D\) be a nonempty smooth bounded sound-soft obstacle of revolution with connected exterior and equatorial reflection symmetry. Fix \(k>0\) and let \(E,O\) be the physical total fields for the axial incidences \(\cos(kz),\sin(kz)\), respectively. Write \(A_E(\mu),A_O(\mu)\), \(\mu=\omega_z\), for their outgoing far fields. The even amplitude \(A_E\) and the odd amplitude \(A_O\) obey the strict two-column tests
\[
 \{A_O,\ \mu A_E\}\ \text{is complex linearly independent},\qquad
 \{A_E,\ \mu A_O\}\ \text{is complex linearly independent}.                \tag{1}
\]
Consequently the two standing fields and their three Cartesian first derivatives, split into real and imaginary parts, give **sixteen real fields independent on every exterior open set**. This holds for any inner obstacle in the stated symmetry class, independently of its interior or surrounding shell resonances.

At a putative nested match, these independent fields force the boundary covariance of every real standing-mode nodal chamber to have rank fifteen. There are higher-order versions below. These are real-domain necessary tests for fixed pairs.

## The first axial derivative cannot interchange the scattered parities

Each of \(A_E,A_O\) is nonzero. Otherwise the corresponding total field would equal its incident standing wave by Rellich, which cannot be zero on the wall of a bounded nonempty obstacle. A horizontal slice through the obstacle at a nonnodal height gives a boundary point there. Each complex total field also has independent real and imaginary parts. In fact a constant complex phase relation on an exterior open set extends throughout the exterior by unique continuation. The real nonzero incident limit along an appropriate fixed-height exterior ray then fixes the phase to be real, which makes the scattered field real and outgoing. Such a field vanishes. This again contradicts the sound-soft condition. [Standing-phase independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

For a radiating field with amplitude \(A(\omega)\), the amplitude of its axial derivative is \(ik\mu A(\omega)\). This follows by differentiating the actual compact-wall representation; the corresponding first derivative still solves Helmholtz and is outgoing. [Colton–Kress, Theorem 2.6 and formula (2.20)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

Suppose \(A_O=c\,ik\mu A_E\) for some \(c\ne0\). Rellich gives \(O^{\rm sc}=c\partial_z E^{\rm sc}\), and so
\[
 O=c\partial_z E+(1+ck)\sin(kz).
\]
On the actual physical wall, both total fields have zero trace and \(\partial_z E=\nu_z\partial_\nu E\). On any open patch where \(\nu_z\ne0\) this gives
\[
 \partial_\nu E=-\frac{1+ck}{c}\frac{\sin(kz)}{\nu_z}.
\]
Such a patch exists at an extremum of \(z\). The displayed Neumann data lie in one fixed real line in \(\mathbb C\), also when the coefficient vanishes. Some nontrivial real combination of the quadratures of \(E\) therefore has zero Cauchy data on the patch. Extending it by zero across a small patch introduces no distributional source, and interior continuation then forces that real combination to vanish throughout the exterior. This contradicts the phase independence just proved.

The other proportionality is excluded in the same way: \(A_E=c\,ik\mu A_O\) gives \(E=c\partial_z O+(1-ck)\cos(kz)\), forcing a constant phase for the Neumann data of \(O\). This proves (1). Since the amplitudes are analytic in \(-1<\mu<1\), on every open latitude interval each independence assertion is witnessed by a nonzero two-row complex determinant. The two determinants can be made nonzero on the same pair of latitudes, since both are nonzero analytic functions of the latitude pair and each nonzero set is open dense. These determinants test a proposed differential relation of the two parities for a single obstacle.

## Joint derivatives and a chamber covariance

Suppose a real relation among the quadratures of two constant-coefficient derivatives of \(E,O\) holds on an exterior open set. Write it as
\[
 \operatorname{Re}\{P(\partial)E+T(\partial)O\}=0
\]
with complex polynomial symbols \(P,T\). Unique continuation extends it throughout the exterior. The incident part is a real linear combination of \(\cos(kz),\sin(kz)\). The scattered part is \(O(r^{-1})\) for each finite derivative order, by differentiating the compact-wall representation. Taking limits at two fixed axial phases kills the incident combination. The real part of the outgoing combination now vanishes; extracting its far field on two radial phase sequences gives the complex relation
\[
 P(ik\omega)A_E(\mu)+T(ik\omega)A_O(\mu)=0.                 \tag{2}
\]
Here \(\mu\) is measured with respect to the common axis, and the amplitudes are independent of azimuth.

For first derivatives, isolate the azimuthal modes \(0,\pm1\) of (2). In modes \(\pm1\), divide out the common \(\sqrt{1-\mu^2}\) factor. Reflection \(\mu\mapsto-\mu\) separates the even and odd amplitudes, forcing both transverse coefficients to vanish. In mode \(0\) the remaining symbols are affine in \(\mu\). Reflection gives the two separate combinations of \(\{A_E,\mu A_O\}\) and \(\{A_O,\mu A_E\}\). Their coefficients vanish by (1). Thus the sixteen real fields are independent. [Lean reduction of the four affine columns to the two parity tests](../InverseScattering/MixedParityJet.lean)

More generally, for total order at most \(N\ge1\), use all homogeneous harmonic differential operators in \((x_1,x_2)\) of degrees \(0\) through \(N\) and their compositions with \(\partial_z\) for degrees \(0\) through \(N-1\). Harmonic operators of degree \(m>0\) have the real basis given by the real and imaginary parts of \((\partial_{x_1}+i\partial_{x_2})^m\). The azimuthal modes \(\pm m\) each have the same nonvanishing transverse factor, proportional to \((1-\mu^2)^{m/2}\) in the open angular interval. After dividing this factor, the symbols are again at most affine in \(\mu\), and (1) closes the identical parity argument mode by mode. There are \(4N\) real operators, and their action on the four real quadratures gives \(16N\) independent real fields. A different family uses all purely transverse derivative monomials of degree at most \(N\) on the four quadratures, giving \(2(N+1)(N+2)\) independent fields. In this case (2) separates the two parities at fixed transverse momentum without using (1), because the symbols themselves are unchanged by \(\mu\mapsto-\mu\). Nonzero amplitudes then force both transverse polynomials to vanish on an open projected disk.

At a match for one axial traveling wave of two strictly nested mirror-symmetric bodies of revolution, reflection and linearity give the matching pair of standing fields. Each of their four real quadratures vanishes on both walls. Use any of the independent differential families above and denote it by \(J\), ordered to include the four real undifferentiated fields. Let \(v\) be a nonzero real combination of these four fields, with sign chosen to be positive on a connected sign chamber \(C\) of the shell. Let \(b\) be the coefficient vector of \(v\) in \(J\). The positive chamber measure has full support \(\partial C\), and its mean of every component of \(J\) is zero. The boundary covariance can be tested wholly in the volume:
\[
 M_{ij}=
 \frac{\displaystyle\int_C v
   \bigl(2\nabla J_i\cdot\nabla J_j-k^2J_iJ_j\bigr)\,dx}
 {\displaystyle k^2\int_C v\,dx}.
\]
This is the covariance identity with the normalized positive measure \((\Delta+k^2)(v\mathbf 1_C)\). Its nullspace is exactly \(\mathbb R b\): a combination with zero quadratic form vanishes on the whole chamber boundary by full support and is a multiple of \(v\) by ground-state simplicity on the chamber. Exterior continuation and the above independence make that the only coefficient relation. [Positive nodal chamber measure](nodal-chamber-balance.md#positive-measure-on-one-chamber) · [Covariance identity and irregular chamber approximation](nodal-jet-covariance.md#a-chamber-matrix-computed-by-volume-integration) · [Sogge–Zelditch, Proposition 1](https://arxiv.org/abs/1009.3573)

Thus the first-derivative matrix has prescribed rank fifteen, and the higher-order matrices have rank one less than the indicated number of probes. An additional null direction, an indefinite quadratic form, or a one-sided boundary functional in an independent probe direction excludes that candidate chamber. These statements impose conditions at every resonance multiplicity. They do not establish that one of the tests fails for every hypothetical matching pair.
