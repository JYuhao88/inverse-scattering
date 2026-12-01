# Separation at finite cone angles at an axial resonance

Let \(D_i\Subset D_o\) be nonempty bounded smooth sound-soft solids with connected exteriors, a common axis and reflection across \(z=0\). Assume that \(\overline D_o\) is connected. At fixed \(k>0\), write \(m_s\) for the real dimension of the axisymmetric shell Dirichlet eigenspace of parity \(s=E,O\) at \(k^2\). Put \(I_E(z)=\cos(kz)\), \(I_O(z)=\sin(kz)\), and \(R_o=\max_{\overline D_o}\rho\). For \(0<\mu<1\), the real standing cone input of either parity is
\[
 B_s^\mu(\rho,z)=J_0(k\rho\sqrt{1-\mu^2})I_s(\mu z).
\]
This is the even part or the imaginary odd part of the azimuthal average of plane waves at latitude \(\mu\). Let \(j_{0,1}\) be the first positive zero of \(J_0\). The explicit region of angles below is
\[
                      k R_o \sqrt{1-\mu^2}<j_{0,1}.
\]
[NIST DLMF, the integral formula for \(J_0\)](https://dlmf.nist.gov/10.9.E1) · [NIST DLMF, positive-zero notation](https://dlmf.nist.gov/10.21.i)

**Finite-angle test.** If the pair matches for the axial plane wave and \(m_s\le3\), then for every latitude in this region the parity-\(s\) cone-averaged far-field difference is nonzero. In particular the full far fields differ for every single tilted plane wave at any of those latitudes, including every incident azimuth. At arbitrary multiplicity, if \(r\ge1\) distinct latitudes in this region give zero parity-\(s\) cone differences, then \(m_s\ge r+3\). For \(m_s\ge3\), any menu of \(m_s-2\) distinct latitudes in the region therefore contains a detection. These statements concern the full complex angular pattern. They do not specify an individual receiver.

## No nonzero real combination is non-scattering

Set \(H=\max_{\overline D_o}z>0\). For every \(0<z\le H\) the connected compact solid has a nonempty horizontal section. A point of maximum transverse radius on the section lies on the wall, since otherwise it could be moved horizontally outward within the solid. In particular, \(I_s\) alone cannot vanish on the whole wall.

Suppose \(\alpha I_s+\beta B_s^\mu\) vanishes on the wall with \(\beta\ne0\). If \(H\) reaches the first strictly positive node \(\zeta_s\) of \(I_s\), there is a wall point at that height. Here \(\zeta_E=\pi/(2k)\) and \(\zeta_O=\pi/k\). Since \(0<\mu<1\), \(I_s(\mu\zeta_s)>0\). The Bessel factor is strictly positive by the angle condition, so the combination cannot vanish at that point.

For \(H<\zeta_s\), put \(f(z)=I_s(\mu z)/I_s(z)>0\) on \(0<z\le H\). With \(v=I_s\) and \(u(z)=I_s(\mu z)\), the numerator \(W=u'v-uv'\) of \(f'\) satisfies
\[
           W(0)=0,\qquad W'=k^2(1-\mu^2)uv>0
             \quad(0<z\le H).
\]
Thus \(f\) is strictly increasing, also for the odd input whose denominator vanishes at zero. The wall equation at positive heights is \(J_0(k\rho\sqrt{1-\mu^2})f(z)=C\). The order-zero Bessel equation gives \((xJ_0'(x))'=-xJ_0(x)\). Since \(xJ_0'(x)\to0\) at zero, \(J_0'<0\) throughout the interior of its first positive lobe. At a highest wall point off the axis the radial direction lies in the horizontal tangent plane. The radial derivative of the wall expression in this direction is strictly negative, contradicting its constancy. If a highest point instead lies on the axis, the constant is \(f(H)\), whereas at any wall point at \(0<z<H\) the expression is at most \(f(z)<f(H)\). This proves the claimed wall injectivity. [NIST DLMF, Bessel's differential equation](https://dlmf.nist.gov/10.2.E1)

Rellich uniqueness gives zero scattered field when the far field is zero, and the sound-soft condition then makes the incidence vanish on the wall. Thus the outer scattering map is injective over the reals on the two-input span. The same holds for the inner scattering map if the two responses agree on that span, whether or not the inner solid is connected. The geometric wall argument needs the connected height image and a smooth wall. Rotational invariance is used in the next step and in identifying the averaged measurement.

## Shell rank and the measured response

Rotation covariance, linearity and reflection identify the response to \(B_E^\mu\) with the even part of the azimuthally averaged receiver pattern for the traveling wave at latitude \(\mu\). The response to \(B_O^\mu\) is its odd part divided by \(i\). In detail, rotating an incidence rotates its receiver pattern by the same angle. Consequently averaging over incident azimuths gives the receiver azimuthal average of a single measurement at that latitude. Applying reflection to this averaged input changes \(z\) to \(-z\) and gives the respective standing projections. The axial traveling match also splits into matches for \(I_E\) and \(I_O\). [Cone projection and covariance](cone-tilt-at-resonance.md#the-second-cone-derivatives)

For a real incidence \(F\) for which the far fields match, the inner total field \(U_F\) vanishes on both walls by Rellich and continuity to the outer wall. Thus \(\Re U_F\) and \(\Im U_F\) are shell modes in its parity. Suppose in one parity that \(r\) distinct cones match along with the axial input. Real unique continuation extends any relation among their quadratures from the shell to the whole connected inner exterior. On the positive axial ray, beyond both obstacles, the real parts of these totals have the incident leading terms \(I_s(\mu_j z)\) with distinct positive frequencies \(k\mu_j\), including \(\mu_0=1\). All imaginary parts and all scattered corrections on the ray are \(O(z^{-1})\). For either sine or cosine, the Cesàro mean of the square of a finite real combination of the distinct frequencies tends to half the sum of squared coefficients. Thus all coefficients of real parts in the relation vanish.

A relation among the imaginary parts alone says that the scattered field of the associated real combination of incidences is real. A real outgoing field is also incoming and must vanish, for instance by the outgoing far-field expansion on radial phase sequences and Rellich. The dimension of the span of the imaginary shell parts is therefore the real rank of the scattered-field map on the chosen incidence span. For \(r\ge1\) that rank is at least two, by the two-input wall argument. Hence \(m_s\ge(r+1)+2\). This gives both the test at \(m_s\le3\) and the finite menu bound. A nonzero parity-projected average implies a nonzero full mismatch for each incident azimuth by rotation covariance. [Axial-to-shell reduction](uniqueness.md) · [Local small-angle rates and higher derivatives](cone-tilt-at-resonance.md)

## Positive coherent mixtures

The same wall proof separates the axial incidence from
\[
                   B_s^\sigma=\int_{(0,1)} B_s^\mu\,d\sigma(\mu)
\]
for any finite nonzero positive measure \(\sigma\) carried by the first-lobe region. At \(\zeta_s\) the integrand is strictly positive. Below \(\zeta_s\), the ratio to \(I_s(z)\) is the integral of \(J_0(k\rho\sqrt{1-\mu^2})f_\mu(z)\). Its radial derivative is strictly negative for \(\rho>0\), by differentiation under the finite integral. On the axis its value is strictly increasing in \(z\), since each \(f_\mu\) is. The same comparison with \(\rho=0\) rules out a highest point on the axis.

The \(m_s\le3\) detection also holds for this mixture if the set of incident latitudes, including its reflected set and the axial endpoints, misses an open band. This includes every finite mixture and every mixture supported in a closed first-lobe subinterval of \((0,1)\). To see the needed quadrature independence, let \(F\) be a complex combination of the axial and mixture inputs such that \(\Re U_F=0\) on the shell and hence throughout the inner exterior. Its physical Neumann density \(g\) is purely imaginary. With \(P^\pm\) the interior restrictions of the outgoing and incoming single layers with kernels \(e^{\pm ik|x-y|}/(4\pi|x-y|)\) on the inner solid, the interior layer identity and conjugation give \(P^+g=F\), \(P^-g=-\overline F\). The difference kernel is a constant times the spherical integral of \(e^{ik\omega\cdot(x-y)}\). Hence \(2\Re F=(P^+-P^-)g\) is an entire Herglotz field with real-analytic angular density, by continuation from the inner solid. The angular measure of \(2\Re F\) is also supported on the original latitude set and its antipodes. Fourier uniqueness for finite angular measures follows by taking moments at the origin and using density of polynomial restrictions on the sphere. Thus the analytic density vanishes in the missing band and hence everywhere. Axial and mixture angular measures have disjoint latitude supports as measures, so \(\Re F=0\) forces the real coefficients of both inputs to be zero. The remaining imaginary-part relation is excluded by the two-input wall injectivity as before. This argument proves detection for that coherent mixture. The finite-menu count above concerns individual cone latitudes. [Single-layer convention and interior identity](boundary-generators.md)
