# Meridional current for a common nodal shell

The [odd Neumann probe](thin-mirror-odd-trace-probe.md) now excludes every shell mode for an explicit class of thin mirror references and for sufficiently thin connected disk stacks with an axial bridge. For a general reference at axial incidence, a resonant outer wall necessarily meets an odd standing-wave antinode. A putative match must cancel the unit odd incident amplitude at every such wall point. The [odd angular-spectrum test](odd-weyl-antinode-data.md) can exclude this cancellation using the measured data. The unresolved case includes fields with large odd corrections at the accessible antinodes and no established nonzero trace test.


For a putative nested match under the same axial plane wave, let \(u=e^{ikz}+u^s\) be the inner obstacle's total field. Exterior Rellich uniqueness and continuity give \(u=0\) on both boundaries of the shell. This note assumes an axisymmetric \(u\), classical through the shell interior, and one-sided \(C^1\) regularity up to each nodal boundary. The inner exterior is connected. The outgoing correction tends to zero uniformly as \(|x|\to\infty\). The repo proves this decay from the uniform far-field expansion. [Exterior equality](shell-matching.md) · [Uniform decay](../InverseScattering/FarZone.lean)

## Conservation and the stream function

Write \(u=v+iw\), so \(J=\operatorname{Im}(\bar u\nabla u)=v\nabla w-w\nabla v\). The reality of \(k^2\) gives \(\nabla\cdot J=0\). The current vanishes at each nodal boundary, and axisymmetry gives \(J_\varphi=0\). In coordinates \((\rho,z)\) with \(\rho>0\), the equation is

\[
\partial_\rho(\rho J_\rho)+\partial_z(\rho J_z)=0.
\]

The checked [MeridionalCurrent module](../InverseScattering/MeridionalCurrent.lean) derives this identity from the radial and axial partial derivatives and the meridional Helmholtz equation multiplied by \(\rho\). The [cylindrical reduction](../InverseScattering/CylindricalHelmholtz.lean) derives the reduced equation from the Euclidean Laplacian and rotational symmetry. The stream-function maximum principle below is a paper argument.

Let \(G\) be the bounded connected meridional section of the shell in the open half-plane \(\rho>0\). For the stream-function obstruction assume \(\partial G\) is a single piecewise \(C^1\) Jordan curve formed by nodal arcs and segments of the axis \(\rho=0\). This describes a meridional shell with nested sphere-type boundaries meeting the rotation axis and with the indicated simple section. More generally, the argument applies when the stream function has a common value on all of \(\partial G\).

Extend \(J_\rho,J_z\) by zero outside \(G\) on the half-plane. Their radius-weighted extensions are continuous and divergence-free in the distributional sense, by integration by parts and their zero boundary trace. Define

\[
\Psi(\rho,z)=\int_0^\rho s\,\widetilde J_z(s,z)\,ds .
\]

Then \(\Psi_\rho=\rho\widetilde J_z\) and \(\Psi_z=-\rho\widetilde J_\rho\). The second identity follows distributionally from conservation and the zero value of \(s\widetilde J_\rho(s,z)\) at \(s=0\). The continuous right-hand sides give a \(C^1\) stream function. Its gradient vanishes on each nodal arc and on the axis, so the connected boundary has constant stream value. The normalization on the axis makes that value zero.

At any interior point where \(u\ne0\), take a local phase \(u=|u|e^{i\phi}\). With \(A=\rho |u|^2>0\), the stream equation there is

\[
A^{-1}\nabla\Psi=(\phi_z,-\phi_\rho),
\qquad
\nabla\cdot(A^{-1}\nabla\Psi)=0 .
\]

The coefficient is \(C^1\) and uniformly positive on compact neighborhoods away from the axis and zeros. If a global maximum or minimum of \(\Psi\) on \(\overline G\) is attained at an interior point where \(u\ne0\), the local strong maximum principle makes \(\Psi\) constant nearby and \(J\) vanishes on an open set. [Strong maximum principle](https://web.math.princeton.edu/~const/maxhar.pdf)

Here \(J\) cannot vanish on an open subset of the shell. Where one real component of \(u\) is nonzero, \(J=0\) gives a locally constant ratio of the two components. If the real part vanishes on an open set, that alone gives a linear dependence. In each case Helmholtz unique continuation extends a nontrivial real linear relation between the components to the connected inner exterior. At fixed heights \(z=0\) and \(z=\pi/(2k)\), take \(\rho\to\infty\). Uniform decay of \(u^s\) then forces both coefficients in the relation to vanish.

Thus \(\Psi\) is nonconstant, and at least one of its global extrema is attained in \(G\) at a zero of \(u\). In particular **a common nodal shell with the stated meridional topology requires an interior off-axis zero**. This implication allows nonisolated zeros.

## Cross-sections and isolated phase vortices

For the bounded three-dimensional shell, the extension of \(J\) by zero is continuous, compactly supported, and divergence-free distributionally. Test the divergence equation against a function of \(z\) times a transverse cutoff equal to one on the support. This shows that \(F(z)=\int_{\mathbb R^2}\widetilde J_z(x_1,x_2,z)\,dx_1dx_2\) has zero distributional derivative. It is continuous and compactly supported, so \(F(z)=0\) for every \(z\). If \(J_z\equiv0\) in the shell, conservation of the meridional extension gives \(\partial_\rho(\rho\widetilde J_\rho)=0\) for \(\rho>0\). Compact support and the absence of swirl would give \(J=0\). Hence some transverse cut through a matching shell must have both positive and negative axial current.

In Lean the [meridian flux theorem](../InverseScattering/MeridianFlux.lean) works on the open signed section \(s=\{(r,z):(r,0,z)\in\Omega\}\). At ordinary shell points on the axis, this avoids an artificial boundary condition. The rectangle integrates over \(0\le r\le L\). The weight \(r\) gives zero radial flux at its left edge. On each physical boundary the Dirichlet values and parallel normal gradients give first-order vanishing of the weighted Wronskian for smooth fields. The [reduced-field integral theorem](../InverseScattering/EquatorialFlux.lean) propagates the divergence identity to the axis by continuity and integrates the zero-extended current.

If an interior stream maximum above the boundary value occurs at an **isolated** zero, choose a small disk about it containing no other zero. The maximum principle makes the stream strictly less than its maximum at every other point of that disk. A regular superlevel component around the zero then has outward flux of \(A^{-1}\nabla\Psi\) strictly negative. Integrating its zero divergence on the region with a small disk about the zero removed identifies this flux with the flux on a positively oriented small circle about the zero. In the \((\rho,z)\) orientation, the counterclockwise unit tangent is \(T=(-\nu_z,\nu_\rho)\) for outward normal \(\nu\). Thus \((\phi_z,-\phi_\rho)\cdot\nu=\nabla\phi\cdot T\), and that circle flux is \(2\pi\) times the degree of \(u/|u|\). The degree is negative at such a maximum and positive at a corresponding minimum. This index test is additional to the interior-zero conclusion.

For a reflection-symmetric shell the real incident fields \(\cos(kz)\) and \(\sin(kz)\) give an even and an odd outgoing total field, respectively. If the original axial plane-wave data match, reflection gives the opposite incidence match, and linear combinations give matches in these two sectors. For each sector its own \(J_\rho\) is even in \(z\), its own \(J_z\) is odd, and the normalized stream is odd. Each sector has nonconstant stream. A local constant phase would extend to the inner exterior and the real nonzero incident limit along a fixed-height ray makes this phase real. Its correction would then be real and outgoing, so it vanishes by Sommerfeld and Rellich. A nonempty bounded open obstacle cannot have boundary entirely in the discrete horizontal nodal planes of the incident standing wave. A nonnodal horizontal slice through its interior is bounded and has a nonempty planar boundary contained in the obstacle boundary. Thus each sector requires interior zeros off the equator. When the extremal zeros are isolated, the paired extrema have opposite winding signs.

For the plane-wave total field written as \(u=E+iO\) with even and odd standing-wave fields \(E,O\), one has \(O=0\) and \(\partial_z E=0\) at the equator. There \(J_z=\operatorname{Re}(\overline E\,\partial_z O)\), so the common-shell condition forces its integral over the equatorial shell section to vanish. This pairing has two different fields and is distinct from the nonnegative outgoing power of either sector.

## Limits of a current sign argument

A prescribed axial plane wave plus an outgoing correction does not by itself impose \(J_z\ge0\). For the axisymmetric exterior Helmholtz field \(u=e^{ikz}+C e^{ik|x|}/|x|\), take \(x=-r_0 e_z\) and \(C=M r_0 e^{-2ikr_0}\), where \(M>1\). At that point \(u=(1+M)e^{-ikr_0}\) and \(u_z=(ik+M(r_0^{-1}-ik))e^{-ikr_0}\), giving \(J_z=k(1-M^2)<0\). This is a radiating point-source example. A physical sound-soft obstacle imposes further boundary data.

The local shell PDE and analytic nodal boundaries also admit nontrivial current. In the spherical shell \(a<r<1\), the normalized radial operator in angular degree \(\ell\) is \(-d^2/dr^2+\ell(\ell+1)/r^2\), with Dirichlet endpoints. The first radial eigenvalue in degree \(8\) lies between \(\pi^2/(1-a)^2+72\) and \(\pi^2/(1-a)^2+72/a^2\) by the Rayleigh quotient. It exceeds the second degree-zero radial eigenvalue \(4\pi^2/(1-a)^2\) at \(a=1/4\), and is smaller at \(a=9/10\). Rescaling the interval to \((0,1)\) makes both quadratic-form coefficients continuously varying, so the two eigenvalues coincide at some intermediate \(a\). The degree-zero second radial eigenfunction and the degree-eight first radial eigenfunction times \(P_8(\cos\theta)\) then give independent real axisymmetric modes. Their complex combination has nonzero current and two closed analytic boundary zero surfaces. On the second degree-zero mode's interior nodal sphere, the eight simple roots of \(P_8\) give transverse meridional zeros. This example is a bounded-shell solution. The exterior Cauchy data and the prescribed incident wave are additional conditions.

The optical theorem controls integrated flux at infinity. Its incident-scattered interference term balances the positive outgoing flux for a sound-soft obstacle. A pointwise current sign or exclusion of interior phase zeros would require a further argument. The common-shell condition imposes axial backflow and interior phase zeros, while excluding such behavior for the actual physical exterior field remains open. [Far-field operator and flux identities](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf)
