# One polar intensity separates the tuned three-dimensional double resonance

Consider the nested coaxial tori from the [five-control construction](exact-double-ring-tuning.md), with common major radius \(R\) and tuned wavenumber \(k_R\). Their smoothly varying meridian sections tend to disks of radii \(t_*,1\), and \(k_R\to k_*>0\). The connected three-dimensional shell has **exactly two** axisymmetric even and two axisymmetric odd Dirichlet modes at \(k_R^2\). Its outer meridian is genuinely noncircular. Use one traveling plane wave \(e^{ik_R z}\) and write \(A_{j,R}(\omega)\) for the coefficient of \(e^{ik_R r}/r\) of wall \(j\)'s scattered field, \(j=i,o\). In the length units in which the limiting outer disk has radius one, for all sufficiently large \(R\),
\[
 \begin{split}
 |A_{o,R}(+e_z)|-|A_{i,R}(+e_z)|&>12R,\\
 |A_{o,R}(-e_z)|-|A_{i,R}(-e_z)|&>R .
 \end{split}                                                       \tag{1}
\]
Thus even a single forward intensity, or a single backward intensity, distinguishes these two obstacles at their actual common two-parity eigenfrequency. The corresponding differences of squared moduli exceed \(144R^2\) and \(R^2\) respectively. The bounds concern this constructed family for sufficiently large \(R\); the convergence proof gives no numerical threshold in \(R\).

## Converting a planar disk amplitude to a three-dimensional pole

Use a combined double and single layer with density \(\mu_R(q)\), real coupling \(\eta\ne0\), meridian point \(q=(x,z)\) of cylindrical radius \(R+x\), and normal \((\nu_x,\nu_z)\). Write \(s=\sin\theta\), \(c=\cos\theta\) for the observation direction. In the exact 3D formula the azimuthal integral gives
\[
 \frac{A_R(\theta)}R=\frac12\int_{\partial D_2}
 (1+x/R)e^{-ikcz}\mu_R(q)
 \left[(-ikc\nu_z-i\eta)J_0(k(R+x)s)-ks\nu_x J_1(k(R+x)s)\right]ds_q .
\]
Here \(D_2\) is the meridian section at the current \(R\); the densities are the unconjugated physical layer densities. At \(s=0,\ c=\sigma=\pm1\), the azimuth integral before division by \(4\pi\) equals \(2\pi\). In two dimensions the coefficient of \(e^{ikr}/\sqrt r\) uses \(\gamma_2=e^{i\pi/4}/\sqrt{8\pi k}\) multiplying the same meridian integral. Consequently, on any fixed smooth section,
\[
          \frac{A_R(\sigma e_z)}R=
             \frac{A_2(\sigma e_z)}{2\gamma_2}+O(R^{-1/2}).        \tag{2}
\]
The density convergence and fixed-chart combined-field estimates are uniform on the compact smooth family of tuned sections and a compact positive frequency band about \(k_*\). The two-dimensional direct map is continuous in both the section and \(k\). Hence (2), when evaluated on the varying tuned section and frequency, converges to the right side for the limiting disk at \(k_*\). This use of the exact integral at a pole avoids applying an off-axis stationary-phase expansion at its singular endpoint. [Meridian layer integral and planar constant](large-ring-directional-data.md#the-two-azimuthal-stationary-contributions) · [Density convergence](large-ring-kernel.md#operator-and-physical-trace-convergence) · [Smooth dependence along the tuned family](exact-double-ring-tuning.md#physical-separation-at-the-tuned-wavenumber)

For a disk of radius \(a\) and incidence \(\tau e_z\) (\(\tau=\pm1\)), use polar angle \(\varphi\) measured from the incident direction. Define
\[
 B_\epsilon(x)=\sum_{n=0}^{\infty}(2-\mathbf 1_{n=0})\,\epsilon^n
                  \frac{J_n(x)}{H_n^{(1)}(x)},\qquad \epsilon=\sigma\tau .
\]
The \(n\)-th outgoing partial wave has coefficient \(-i^n J_n(ka)/H_n^{(1)}(ka)\) for an angular exponential \(e^{in\varphi}\). Its large-radius angular Fourier coefficient carries the factor \(\sqrt{2/(\pi k)}e^{-i\pi/4}e^{-in\pi/2}\). Combining \(+n,-n\) and inserting the pole angle gives
\[
 A_2(\sigma e_z;\tau e_z)=-\sqrt{2/(\pi k)}\,e^{-i\pi/4} B_{\sigma\tau}(ka),
 \qquad \frac{A_2}{2\gamma_2}=2i B_{\sigma\tau}(ka).              \tag{3}
\]
One may take the fixed angular Fourier coefficient of the uniform far-field expansion first. Absolute convergence reconstructs its value at the pole, as also follows from the tail estimate in the [disk certificate](double-ring-pole-certificate.md). Equations (2)–(3) establish the normalization independently of the enclosure of the disk sums. [NIST DLMF, Hankel asymptotics](https://dlmf.nist.gov/10.17.E5)

## Strict gaps at exact double multiplicity

Put \(b_{j,\epsilon}=2i B_\epsilon(k_* a_j)\) with \(a_i=t_*,a_o=1\), and \(d_\epsilon=b_{o,\epsilon}-b_{i,\epsilon}\). The [Arb certificate](double-ring-pole-certificate.md) uses the whole certified crossing box for \(t_*,k_*\). In particular it gives
\[
 |b_{o,+}|-|b_{i,+}|>12,\quad |b_{o,-}|-|b_{i,-}|>1,\quad
                    |d_++d_-|>12,\quad |d_+-d_-|>12 .
\]
There is slack in each strict bound. Convergence in (2) and continuity of absolute value transfer them to the actual three-dimensional coefficients for all sufficiently large \(R\). This proves (1). The squared-modulus gaps follow by multiplying each positive difference by the sum of the two moduli.

The same two receivers separate all coherent axial illuminations uniformly. With complex input coefficients \(a,b\) on the waves \(e^{ik_R z},e^{-ik_R z}\), the normalized discrepancy matrix for the two pole receivers has diagonal \(d_{+,R}\) and off-diagonal \(d_{-,R}\), by mirror symmetry, with \(d_{\epsilon,R}\to d_\epsilon\). The symmetric and antisymmetric unit vectors diagonalize this complex normal matrix. Its two singular values are \(|d_{+,R}\pm d_{-,R}|\), both strictly above 12 for large \(R\). Thus for any \(a,b\),
\[
 \left(|\Delta A_R(+e_z;a,b)|^2+|\Delta A_R(-e_z;a,b)|^2\right)^{1/2}
       \ \ge\ 12R\,\big(|a|^2+|b|^2\big)^{1/2}.                  \tag{4}
\]
The intensity claim (1) uses the prescribed single traveling wave. The coherent bound (4) concerns complex differences at both receivers. [Lean estimate for the mirror matrix](../InverseScattering/PolarReceiverGap.lean)

There is also a phaseless bound uniform over coherent inputs. The certified differences of outer minus inner **squared** moduli of the two parity eigenvalues are both strictly greater than 740 in the limiting matrix. They retain this strict lower bound for all sufficiently large \(R\). Applying the same unitary parity change of basis to the two physical receiver vectors shows
\[
 \sum_{\sigma=\pm1}\left(|A_{o,R}(\sigma e_z;a,b)|^2-|A_{i,R}(\sigma e_z;a,b)|^2\right)
    \ \ge\ 740 R^2 (|a|^2+|b|^2).
\]
Here both summands use intensity data. This estimate does not require that each summand have the same sign for every coherent input. For the prescribed single beam, (1) separates them individually.

In particular, in each standing parity a single angular test in the [integrated bilinear Neumann identity](swept-neumann-traces.md#stationary-tests-and-running-time-reversal) detects the obstruction. For the normalized cosine and sine measures \(f_\pm=(\delta_{e_z}+\delta_{-e_z})/2,(\delta_{e_z}-\delta_{-e_z})/(2i)\), respectively, the pairing \(((F_o-F_i)f_\pm,\mathcal C f_\pm)\) has modulus \(R|d_{+,R}\pm d_{-,R}|/2>6R\). The meridian radial graphs admit a smooth increasing interpolation. For any such path the time integral of \(V_t(Q_t f_\pm)^2\) therefore has modulus greater than \(24\pi R\). A physical trace match would force this complex moment to vanish. This explains the two-receiver result directly in the boundary quantities of the original question.

The resonant examples can be placed at any prescribed positive wavenumber \(k\). Dilate both obstacles with factor \(s=k_R/k\). The rescaled total field is \(u(x/s)\), satisfying the equation at \(k\), with the same incident direction, and its far field is multiplied by \(s\). The new major radius is \(sR\), so the normalized amplitude and power inequalities and the two shell multiplicities are preserved. For a fixed sufficiently large member the strict receiver gaps persist under sufficiently small smooth changes of both shapes and frequency by continuity of the exterior problems. Retaining exact double resonance requires staying on a tuned family.

## Receivers close to a pole

The leading field also persists inside a cap of angular width of order \(1/R\). If \(u=k_R R\sin\theta\) stays in a fixed bounded interval at either pole, the exact integral gives, uniformly on that interval,
\[
       A_{j,R}(\theta)/R = J_0(u)b_{j,\sigma}+o(1)
       \qquad (\operatorname{sgn}(\cos\theta)=\sigma).
\]
Indeed \(c=\sigma+O(R^{-2})\), \(k_R(R+x)\sin\theta=u+O(R^{-1})\), and the \(J_1\) term vanishes uniformly. The Bessel identity follows directly by integrating \(e^{-iu\cos\varphi}\) in azimuth. On any closed interval of \(u\) avoiding the zeros of \(J_0\), the magnitude gaps persist with the appropriate factor \(|J_0(u)|\). Thus a small angular alignment error on the scale \(1/(k_RR)\) is compatible with detection. Uniform estimates across a fixed, \(R\)-independent angular aperture use the separate [off-axis energy argument](large-ring-directional-data.md).
