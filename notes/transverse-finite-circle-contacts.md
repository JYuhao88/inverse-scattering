# A finite contact bound for circles around a rotational inner obstacle

Let \(D\) be a bounded smooth sound-soft solid invariant under rotations about \(e_3\), with connected exterior. Fix \(k>0\) and one transverse traveling incidence \(d\cdot e_3=0\). Let \(K\) be a compact set of off-axis meridian points \((\rho,z)\) with \(\rho>0\) whose entire azimuth circles lie in that exterior. The actual inner total field has at most \(N_K<\infty\) zeros on each of these circles, counted with analytic multiplicity. The bound below depends on the actual inner field and \(K\). It does not depend on a proposed outer wall. In particular a strictly enclosing smooth wall meeting one of these circles in more than \(N_K\) distinct points cannot have the same full data. This gives a finite-contact extension of the [azimuthal projection test for circular wall arcs](oblique-circular-wall-contacts.md).

## Positivity of all sufficiently high projected modes in a bounded meridian

Align azimuth zero with the horizontal propagation direction. Write \(u_m=e^{im\varphi}\widehat u_m(\rho,z)\) for the Fourier projection of the physical total field with convention
\[
 \widehat u_m(\rho,z)=\frac1{2\pi}\int_0^{2\pi}u(\rho,\varphi,z)e^{-im\varphi}\,d\varphi .
\]
The incident part is \(i^m e^{im\varphi}J_m(k\rho)\) by Jacobi–Anger. We show \(\operatorname{Re}(i^{-m}\widehat u_m)>0\) throughout any fixed bounded off-axis exterior meridian region for all sufficiently large \(m\).

Choose \(S\) so that the region lies in \(B_S\) and \(S>8R\), with \(R=\max_{\overline D}|y|\). On the outer semicircle \(r=S,\ \rho>0\) in the meridian half-plane, use an imaginary azimuth shift of size \(b=\log(2S/\rho)>0\). There \(\rho\cosh b\le5S/4\) and \(\rho\sinh b\le S\). Uniformly over wall sources, the real part of the squared complex distance throughout the closed strip of size \(b\) is at least
\[
 (S-R)^2-\frac52 SR>0 .
\]
Indeed \( \rho^2+(z-y_3)^2\ge(S-R)^2\), and the possible loss from the transverse cosine is at most \(2\rho R\cosh b\). Complex observer coordinates stay bounded independently of \(\rho\), including as \(\rho\) tends to zero. The separated combined layer and its source-normal kernel are thus uniformly bounded on the shift, using the physical positive square root. The fixed-wall combined-field inverse, Bessel series and pure azimuth covariance give, exactly as in the [circle projection estimate](oblique-circular-wall-contacts.md#a-nonzero-fourier-coefficient-on-the-circle),
\[
 |\widehat u_m-i^m J_m(k\rho)|
 \ \le C\frac{(kR/2)^m}{m!}\left(\frac{\rho}{2S}\right)^m,\qquad r=S.
\]
The variable shift is legitimate for each \(\rho>0\); the preceding estimates give the crucial common kernel constant. Moreover \(J_m(k\rho)\ge (k\rho/2)^m/(2m!)\) throughout \(0<\rho\le S\) for sufficiently large \(m\), by the same Bessel series. The relative error above is then \(O((R/(2S))^m)\) uniformly on the semicircle. Thus the rephased real coefficient is positive there.

On the truncated meridian exterior, \(w_m=\operatorname{Re}(i^{-m}\widehat u_m)\) solves
\[
 w_{\rho\rho}+\rho^{-1}w_\rho+w_{zz}-(m^2/\rho^2-k^2)w=0 .
\]
It is zero on the inner wall and on the axis wherever the coefficient has an exterior trace. The latter follows from the order-\(m\) rotation character and continuity for \(m>0\). For \(m>kS\), a negative minimum cannot be interior, and all boundary values are nonnegative. By the strong maximum principle the solution is positive on each component meeting the outer semicircle. Every component does meet it in closure with positive trace. Each off-axis exterior point can be joined in the connected three-dimensional exterior to a point beyond \(S\) by a path that avoids the axis, using small polygonal detours from the line. Stop at the first exit and project the path to the meridian. This proves the positivity assertion without a claim at unbounded radii for a fixed \(m\).

This proof also works for a fixed slightly oblique \(d\) when \(|k d_3|S<\pi/2\). Replace \(k\rho\) in the Bessel and factorial estimates by \(k|d_\perp|\rho\); on the sphere the leading rephased real factor is \(\cos(kd_3z)>0\) with a uniform positive bound. It does not give an axial-incidence statement. For axial incidence all nonzero azimuthal modes are absent, and a meridian zero, if present, is an entire nodal circle.

## The strip normalization and count

Fix one positive \(m\) from this argument and let \(q>0\) be a common lower bound for \(w_m\) on \(K\), by compactness. Choose a positive strip half-width \(a\) so that the physical total field on each circle of \(K\) extends holomorphically and is bounded by a common \(M\) for \(|\operatorname{Im}\varphi|<a\). The real circle family is compact and separated from the source wall. Hence on a sufficiently small fixed complex azimuth strip the bilinear squared distances to all wall sources have positive real part, with a positive uniform lower bound. The outgoing single layer and the incident plane wave then give the desired estimate. This is the same complex distance as in the [original strip calculation](oblique-circular-wall-contacts.md#a-nonzero-fourier-coefficient-on-the-circle).

On a given circle the coefficient bound supplies a real point \(\varphi_0\) where \(|u(\varphi_0)|\ge q\), by the defining Fourier average. The strip centered at \(\varphi_0\) maps biholomorphically to the disk by
\[
 \zeta=\tanh\!\left(\frac{\pi(\varphi-\varphi_0)}{4a}\right),
 \qquad r_a=\tanh\!\left(\frac{\pi^2}{4a}\right).
\]
Indeed the exponential with exponent \(\pi(\varphi-\varphi_0)/(2a)\) maps the strip to the right half-plane, and the displayed map is the Cayley transform of it. For each zero on the physical circle choose its nearest periodic copy in \(\varphi_0+[-\pi,\pi)\). Its image lies in \(|\zeta|\le r_a<1\). The half-open convention counts an antipodal zero only once, while keeping its multiplicity.

Divide the bounded holomorphic disk function by the finite Blaschke product of any \(n\) of these zeros with their multiplicities. The quotient is holomorphic, and its norm is at most \(M\) by the maximum principle on concentric disks approaching the unit circle, since the finite product has boundary modulus one. At \(\zeta=0\) this gives \(q\le M r_a^n\). Consequently one can take
\[
                   N_K=\left\lfloor
                      \frac{\log(M/q)}{-\log r_a}
                        \right\rfloor .
\]
Any acoustic zero surface has at most this many distinct contacts with each circle in \(K\). For a strict enclosing comparator at equal far field, Rellich and continuity give those zero values on its wall. No claim follows for a general enclosing wall with fewer contacts. The strip count itself only needs a uniform nonzero Fourier coefficient. For any fixed oblique incidence it therefore also applies on compact meridian sets that satisfy the [original strip criterion](oblique-circular-wall-contacts.md) with a positive uniform margin, including the single equatorial circle used below.

One can count finite tangency orders as well. In wall coordinates a smooth acoustic field vanishing on the wall factors as the smooth defining function times a smooth coefficient, by integrating its normal-coordinate derivative. If the defining function has a zero of order \(j\) along a contact circle, the analytic restricted acoustic field has order at least \(j\). Thus the sum of contact orders at distinct sites is also bounded by \(N_K\), with a tangent site counting at least twice. An infinitely flat contact forces the analytic circle field to vanish identically and is excluded.

## Real-analytic enclosing walls with many finite contacts and no symmetry

Fix \(B>R\). For each integer \(N\ge4\) consider the positive radial graph
\[
 R_o(\omega)^4=B^4+\epsilon\operatorname{Re}[(\omega_1+i\omega_2)^N]
        +\delta(P_2(\omega)+P_3(\omega)),
\]
where \(P_2=\omega_1^2+2\omega_2^2-3\omega_3^2\), \(P_3=\sum_{j=1}^3(5\omega_j^3-3\omega_j)\), and \(0<\delta\|P_2+P_3\|_\infty<\epsilon/2\). Take \(\epsilon\) sufficiently small for strict enclosure of \(\overline D\). The positive fourth root gives a real-analytic strictly star-shaped wall. Its centroid is zero because its radial fourth power has no degree-one spherical harmonic. Every rigid symmetry therefore fixes zero. The degree-two part, with three distinct eigendirections, allows only coordinate sign changes. The degree-three part forces every sign to be positive by evaluation at each coordinate pole. Thus no nonidentity Euclidean symmetry remains.

On any coaxial circle with \(\rho>0\), the boundary equation for the fourth power is a trigonometric polynomial with nonzero coefficient at order \(N\), proportional to \((\rho/r)^N\). There are at most \(2N\) intersections, by multiplying the trigonometric polynomial by \(e^{iN\varphi}\) and applying the degree bound for polynomial roots. On the particular circle \(\rho=B,z=0\), the sign of \(R_o^4-B^4\) alternates at the \(2N\) equally spaced points \(\varphi=j\pi/N\), by the choice of \(\delta\). It follows that there are exactly \(2N\) distinct intersections there. For \(2N>N_K\) with \(K\) containing \((B,0)\), the finite-contact bound excludes matching these walls at the prescribed transverse experiment even though each circle meets the wall only finitely many times.
