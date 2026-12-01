# Containing balls from one measured complex far field

Fix \(k>0\), one unit incident direction \(d\), and the measured full complex amplitude \(A\), with scattered field convention \(u^s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\). A realization means a nonempty bounded smooth regular-open sound-soft solid with connected exterior, at this same \(k,d\). The bounds below use no geometric information about an existing realization.

For any center \(c\in\mathbb R^3\) and radius \(t>0\), set
\[
 A_c(\omega)=e^{ik(\omega-d)\cdot c}A(\omega),\qquad
 M_c(t)=\sum_{\ell\ge0} k|h_\ell^{(1)}(kt)|\,\|\Pi_\ell A_c\|_{L^\infty(S^2)},
\]
where \(\Pi_\ell\) projects onto spherical harmonics of degree \(\ell\). If \(M_c(t)<\infty\), every realization \(D\) satisfies
\[
                 \overline D\subset \overline B_{\,t\max(1,M_c(t))}(c).
\]
An upper bound on the series, for example a certified partial sum plus a tail bound, can replace its exact value.

Indeed \(e^{-ikd\cdot c}u^s(c+x)\) has amplitude \(A_c\) at infinity and accompanies the unit incident wave \(e^{ikd\cdot x}\). Project the physical field on spheres outside the realization. The outgoing radial ODE and the asymptotic \(h_\ell^{(1)}(kr)\sim (-i)^{\ell+1}e^{ikr}/(kr)\) identify its degree-\(\ell\) component as \(k i^{\ell+1}h_\ell^{(1)}(kr)\Pi_\ell A_c\). The positive squared-modulus polynomial makes \(r|h_\ell^{(1)}(kr)|\) nonincreasing. The resulting series converges absolutely and uniformly for \(r\ge t\), with sum of the sup norms of its degree blocks at most \(tM_c(t)/r\). On every sphere outside the realization and of radius \(r\ge t\) this series equals the physical scattered field, by its coefficients and completeness. [Terminating spherical Hankel formula](https://dlmf.nist.gov/10.49.E6) · [Squared-modulus formula](https://dlmf.nist.gov/10.49.iv)

If the maximal radius of \(\overline D\) were \(r_0>t\max(1,M_c(t))\), a maximizing point would be a wall point. Along its outward radial ray at \(r>r_0\), the scattered modulus is at most \(tM_c(t)/r\). Continuity up to the wall would give a scattered modulus strictly below one at the endpoint. This is incompatible with the zero total field there.

## Spectral tests after intersecting the balls

Form the intersection \(K\) of any nonempty family of such certified closed balls. Suppose a bounded open set \(V\) contains \(K\). If \(\lambda_1(V)>k^2\), the datum has at most one realization, including among pairs whose walls cross. To see this, let \(G\) be the unbounded common exterior of a putative distinct pair. The complement of the convex compact set \(K\) is connected and lies in \(G\), so \(\mathbb R^3\setminus G\subset K\). For one ordering, \(W=\mathbb R^3\setminus(\overline D_j\cup\overline G)\) is a nonempty open difference chamber with closure in \(K\). Its physical field has zero wall values on \(\partial D_j\) and on its remaining boundary in \(\partial G\), by Rellich equality and continuity from \(G\). The field is nonzero on \(W\) by unique continuation in the connected exterior of \(D_j\) and the far-zone incident wave. Compact positive-part tests of a nonzero real quadrature contradict the Dirichlet gap on \(V\), irrespective of the regularity or number of components of \(W\). [Discrepancy-domain argument](https://www.math.purdue.edu/~stefanop/publications/obst.pdf#page=3) · [Lean comparison from the physical common exterior](../InverseScattering/CommonExteriorChamber.lean) · [Compact chamber tests](../InverseScattering/NodalChamberTruncation.lean)

For strictly nested realizations invariant under rotations about a common axis and reflection in a common perpendicular plane, with \(d\) parallel to the axis, use a **connected** \(V\) with these same symmetries. Let \(\lambda_2^\pm(V)\) be the second real Dirichlet eigenvalue, counting multiplicity, in the axisymmetric even or odd sector. Either \(\lambda_2^+(V)\ge k^2\) or \(\lambda_2^-(V)\ge k^2\) rules out a strict match in this class. A match gives two independent real Dirichlet shell modes per sector from the two quadratures of the respective standing field. Their zero extensions span a two-dimensional space in \(H^1_0(V)\) of exact Rayleigh quotient \(k^2\). In the sector under test, choose a nonzero vector in that span orthogonal to one first eigenfunction. Its quotient is at least \(\lambda_2^\pm(V)\). If equality holds throughout, spectral expansion puts the vector in the eigenspace at \(k^2\). Orthogonal averaging onto the axisymmetric parity sector commutes with the Dirichlet form and shows that this vector solves Helmholtz against all tests on \(V\). It vanishes on the nonempty open inner solid, contrary to unique continuation. Thus a matched pair would require \(\lambda_2^\pm(V)<k^2\) in both sectors. [Physical even and odd shell modes](shell-matching.md#four-physical-real-modes-from-the-same-measurement)

For a proposed shell already known to have two eigenfunctions of each parity at \(k^2\), every connected symmetric domain containing its two walls and their whole filling already obeys the strict spectral inequalities by the same zero-extension argument. The new datum-dependent step is the necessary *location* of both realizing solids inside \(K\). Once a doubly resonant proposed shell fits inside the measured bounds, the second eigenvalue test alone gives no decision about its actual Neumann trace.

A width test avoids computing a three-dimensional spectrum. For a unit vector \(n\), each measured ball \(\overline B_{\rho_j}(c_j)\) restricts \(n\cdot x\) to \([n\cdot c_j-\rho_j,n\cdot c_j+\rho_j]\). Let \([a,b]\) be the intersection of these intervals. If \(k(b-a)<\pi\), there is at most one realization irrespective of transverse size: cover the compact intersection \(K\) by a bounded open subset of a slightly wider slab whose width is still less than \(\pi/k\). The sharp one-dimensional Dirichlet inequality on lines parallel to \(n\), integrated over the transverse plane, gives \(\lambda_1>k^2\).

If the known common mirror is \(z=0\), the axis is normal to it, and the computed intervals place \(K\) in \(|z|\le H\) with \(kH<\pi\), an odd shell mode already contradicts the half-slab Dirichlet inequality. A smooth odd test vanishes at the mirror. Apply the one-dimensional inequality on \(0<z<H+\eta\) for sufficiently small \(\eta>0\), then use symmetry and density of odd tests; the reflected enclosing cylinder can have arbitrarily large finite transverse radius. This allows a full certified axial thickness almost \(2\pi/k\) for excluding strictly nested symmetric matches. The physical odd field comes from the mirror symmetry and the original single axial experiment. [One-dimensional sharp Dirichlet inequality in Lean](../InverseScattering/RadialCollarPoincare.lean)

## An explicit sufficient data bound

For data from the [one-small-obstacle estimate](one-small-obstacle.md), let \(c\) be the small containing ball's center, \(R\) its radius, and \(kR\le1/4\). The trace \(H=\|e^{-ikd\cdot c}u^s(c+2R\,\cdot)\|_{L^2_{\rm prob}(S^2)}\) satisfies \(H<7/5\), where the subscript denotes probability sphere measure. The Hankel multiplier from \(2R\) to \(4R\) is bounded in degree \(\ell\) by \(\frac12 e^{4kR}2^{-\ell}\). The spherical harmonic addition bound and Cauchy–Schwarz over degrees therefore give a bound on the **sum** of the block sup norms,
\[
 M_c(4R)\le \tfrac12e^{4kR} H
                \left(\sum_{\ell\ge0}(2\ell+1)4^{-\ell}\right)^{1/2}
             =\tfrac12e^{4kR}H\,\frac{\sqrt{20}}{3}<3.
\]
The data test \(M_c(4R)<3\) with \(kR\le1/4\), whenever verified directly, confines all candidates strictly inside \(B_{12R}(c)\) and gives uniqueness by \(\lambda_1(B_{12R})=(\pi/(12R))^2>k^2\). [Spherical harmonic addition theorem](https://dlmf.nist.gov/14.30.E9)

The sharper lift and first three angle multipliers in the [half-wavenumber estimate](one-small-obstacle.md#the-half-wavenumber-bound-using-three-exact-spherical-multipliers) yield \(M_c(9R/2)<21/16\) when \(kR\le1/2\) and one obstacle lies in the radius-\(R\) ball. The measured condition \(M_c(9R/2)<4/3\) suffices for the \(6R\) containing-ball test in its own right.
