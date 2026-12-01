# Directional pressure and plane-filled fibers at six

The fixed measuring core is the open ellipsoid with boundary \(\partial B=A S^2\), where \(A=\operatorname{diag}(\sqrt{8+r^2},\sqrt{3+r^2},r)\) and \(r=9/25\). The reference wall has semiaxes \(3,2,1\), the wavenumber is six, and the traveling incidence is \((1,1,1)/\sqrt3\). This note proves a directional necessary condition and reports a **floating-point screen**. The numerical sign has no interval enclosure here.

## The exact one-direction test

For a coordinate \(i\), set \(X=(x_i-c_i)e_i\) and use
\[
 J_i=2\operatorname{Re}((X\cdot\nabla\bar u+\tfrac12\bar u)\nabla u)
           +X(k^2|u|^2-|\nabla u|^2),\qquad
 M_i(c_i)=\int_{\partial B}J_i\cdot\nu.
\]
The product rule and \(\Delta u=-k^2u\) give \(\operatorname{div}J_i=2|\partial_i u|^2\). In detail, the gradient terms involving \(\operatorname{div}X=1\) cancel against the coefficient of \(\bar u\) in the multiplier. The remaining term is \(2\operatorname{Re}(\nabla\bar u\cdot (DX)\nabla u)=2|\partial_i u|^2\). For any smooth sound-soft comparison \(C\Subset B\), whose exterior field is identified with the measured data on \(\partial B\), the divergence theorem gives
\[
 M_i(c_i)-2\int_B|\partial_i\widetilde u_C|^2
     =\int_{\partial C}(x_i-c_i)\nu_{C,i}|\partial_{\nu_C}u_C|^2\,dS .
\]
Here the total field is extended by zero through \(C\). The boundary term uses the fact that the tangential Dirichlet derivative vanishes and that the exterior domain has outward normal \(-\nu_C\) on the comparison wall. The formula holds for the complex traveling field and for any of its real quadratures.

Put \(f(\omega)=u(A\omega)\) and let \(R_i\) reflect the \(i\)-th coordinate. By the one-dimensional Cauchy–Schwarz inequality on each full core fiber, followed by integration in the perpendicular projection,
\[
 2\int_B|\partial_i\widetilde u_C|^2\ge V_i(f),\qquad
 V_i(f)=\frac{\det A}{2a_i^2}\int_{S^2}|f(\omega)-f(R_i\omega)|^2\,d\omega .
\]
The fiber length is \(2a_i|\omega_i|\), and the projected area element on either hemisphere is \((\det A/a_i)|\omega_i|\,d\omega\). [Full Morawetz test and core data](triaxial-k6-morawetz-screen.md)

Assume now that every line parallel to \(e_i\) that meets \(C\) meets it in one open interval containing the coordinate \(x_i=c_i\). At each boundary point with \(\nu_{C,i}\ne0\), the line is transverse to the wall. It meets the solid on one side of the point, so that point is an upper or lower interval endpoint with the corresponding sign of \(\nu_{C,i}\). Consequently \((x_i-c_i)\nu_{C,i}\ge0\) everywhere on the wall, and a match requires \(M_i(c_i)-V_i(f)\ge0\). This class allows different upper and lower height functions and a nonconvex footprint, with no star center or reflection symmetry. Since \(c_i\in[-a_i,a_i]\) and the flux depends affinely on \(c_i\), it would suffice to certify strict negativity at the two endpoints of that interval. Under this strict criterion the exclusion would persist for sufficiently small benchmark perturbations by the known continuation of the core Cauchy data and the confinement theorem. [Continuation and confinement](affine-radial-confocal-depth.md)

## DevCloud screen

The [screening driver](../experiments/screen_triaxial_k6_directional_pressure.py) reconstructs the physical gradient from the round spherical gradient and the confocal radial derivative. It evaluates the affine coefficients and the three fiber terms by quadrature. Run it on DevCloud through the dispatcher.

    python3 experiments/run_remote.py --detach python \
      experiments/screen_triaxial_k6_directional_pressure.py

The `orbenchtest` run `20261201T151456Z-53a9bf2e` exited zero with degree 32, radius \(0.36\), and outgoing start height 14. Its source snapshot and run log are under `~/research-compute/inverse-scattering/runs/20261201T151456Z-53a9bf2e`. For the full complex traveling field it returned these approximate extrema of \(M_i(c_i)-V_i(f)\).

| Coordinate | Minimum | Maximum |
|---|---:|---:|
| \(x_1\) | \(-696.69\) | \(644.97\) |
| \(x_2\) | \(-1166.22\) | \(325.07\) |
| \(x_3\) | \(-1424.15\) | \(-760.62\) |

The vertical residual is negative throughout the offset interval in the screen. The four individually tested real phases also have negative screened vertical maxima. The full complex field already supplies the necessary inequality, so a certificate would not require controlling all real phases separately. These numbers use finite truncation and ordinary numerical ODE and angular quadrature. They do not prove exclusion at the benchmark.

A possible interval route uses the same directional identity on the reference shell between \(B\) and the ellipsoid. It expresses \(M_i(c_i)\) as the outer wall pressure in direction \(i\) minus twice the shell's \(i\)-derivative energy. The outer pressure can be reduced to finite weighted stress moments and an omitted-mode bound. For example, for the vertical shell energy, integrate the one-dimensional Dirichlet inequality between the core endpoint and the reference wall, where the reference field is zero. This gives a lower bound from the measured core values alone. At \(x'= (a_1\omega_1,a_2\omega_2)\), the length of either shell segment over the projected core is
\[
 \ell(\omega)=\sqrt{\omega_3^2+(1-r^2)(\omega_1^2/9+\omega_2^2/4)}-r|\omega_3|.
\]
In particular, twice the vertical shell gradient energy is at least \(2a_1a_2\int_{S^2}|\omega_3|\,|f|^2/\ell\,d\omega\). Whether this more elementary bound suffices for a strict interval certificate was not evaluated in this run.
