# A complex equatorial escape outside an inner cylinder

Let \(O\) be a bounded smooth sound-soft body of revolution about the axis \(\mathbb R d_0\), with connected exterior. Here \(d_0\) is a real unit vector and \(c\) is the equatorial height. Suppose a real analytic meridian arc at its equator admits the following continuation. In complex meridian coordinates \((\rho,z)\), the arc germ continues along a path
\[
 \rho=t(h)>0,\qquad z=c-i\tau(h),\qquad
 \tau(0)=0,\quad \tau(h)\ge0,\quad \tau(h)\longrightarrow\infty .
 \tag{1}
\]
The functions of the complex path parameter are holomorphic near every finite point of \(h\ge0\), and at \(h=0\) come from the same holomorphic wall chart as the real arc. Assume
\[
                      \delta=\inf_{h\ge0}(t(h)-\tau(h))>0.
\]
The complex conjugate path is also available, since the initial arc is real.

**Cylinder exclusion.** If a smooth obstacle \(D\) with connected exterior is strictly enclosed by \(O\) and all its points have distance at most \(r<\delta\) from the common reference axis, the two full far fields differ at every \(k>0\) and for every single plane-wave incidence direction. The inner body need not have any symmetry. This gives a condition on transverse size alone, with no extra condition on the extent along the axis other than enclosure.

## Continuing the actual inner layer

Let \(d\) denote the incident direction. Suppose the patterns agree. Rellich and continuity make the total field of \(D\) vanish on the real outer wall. Its scattered field in the inner exterior is the outgoing single layer with density \(-\partial_\nu u_D\) on the inner wall. This physical density is kept fixed on its real support. [Colton–Kress, Theorem 2.6, formula (2.20)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

With real transverse orthonormal \(e,e'\), allow a constant imaginary azimuth \(\eta\) on (1), and choose either sign of axial continuation. The resulting complex wall points are
\[
 X(h,\eta)=t(h)\cosh\eta\,e+i t(h)\sinh\eta\,e'
                     +(c\pm i\tau(h))d_0 .
\]
For \(y\in\partial D\) let \(q_y=(X-y)\cdot(X-y)\), using the complex bilinear dot product. At \(\eta=0\),
\[
 \operatorname{Re}q_y \ge (t-r)^2-\tau^2
       =(t-\tau-r)(t+\tau-r)\ge(\delta-r)(1-r/\delta)t .
\]
Changing the azimuth subtracts at most \(2tr(\cosh\eta-1)\) from this lower bound. Choose \(|\eta|>0\) small enough that \(2r(\cosh\eta-1)<(\delta-r)(1-r/\delta)\). Then for all smaller absolute azimuths the radicands satisfy \(\operatorname{Re}q_y\ge C_0t>0\), uniformly on the whole source wall and in \(h\). The principal square roots are consequently holomorphic locally along the path, with a uniform denominator bound on each compact path segment. The layer integral preserves this local holomorphy.

The wall zero identity first extends in the product of meridian and azimuth charts by the one-variable identity theorem in each parameter, using the real wall patch. At \(h=0\) the same radicand estimate allows continuation from zero imaginary azimuth to the chosen \(\eta\), also for \(h\) in small complex neighborhoods of zero. The identity in the meridian parameter then continues along (1) at this fixed azimuth. This argument supplies a zero **germ** at the start of the meridian path, beyond the value at its first point.

For \(s_y=\sqrt{q_y}\), the elementary bound
\[
 |\operatorname{Im}s_y|^2=(|q_y|-\operatorname{Re}q_y)/2
                       \le |\operatorname{Im}q_y|/2
\]
uses \(\operatorname{Re}q_y\ge0\). The imaginary part of \(q_y\) is bounded in modulus by \(C(t|\sinh\eta|+\tau)\) because the inner wall is compact. Also \(|s_y|\gtrsim\sqrt t\). At nonzero imaginary azimuth the entire continued scattered field is bounded by \(C_D t^{-1/2}e^{Ck\sqrt t}\). If \(d\) has nonzero transverse part, choose \(e'\) parallel to it and the sign of \(\eta\) so the incident modulus has the factor \(\exp(kt|d_\perp|\sinh|\eta|)\). The sign of the axial path can make the axial factor at least one. For pure axial \(d\), keep \(\eta=0\). Then \(|\operatorname{Im}q_y|\lesssim\tau\), so the scattered bound is \(C_D t^{-1/2}e^{Ck\sqrt\tau}\) while the incident modulus is \(e^{k\tau}\) on the chosen sign. Either case contradicts the continued zero identity. There is no uniform norm estimate on the physical density in this proof, since all constants stay fixed when taking the complex tail at a specified positive \(k\).

## A restriction on measured axial carriers and bounded source approximations

For axial traveling, cosine or sine incidence on \(O\), a second consequence concerns the normalized scattered germ
\[
                 H(Z)=e^{-ikZ}u_O^{\rm sc}(0,Z)
\]
from the far positive axis. Suppose the real arc in (1) starts at its outermost equatorial radius, so its horizontal exterior ray is accessible. Then **no compact set contained in \(\{|\operatorname{Im}Z|<\delta\}\) is a single-valued holomorphic carrier of \(H\)**. This includes all compact real intervals and their subsets, even connected ones.

Indeed take a fixed contour about a proposed carrier inside a narrower strip of half-width \(r_*<\delta\). The contour representation from Cauchy's exterior formula gives the field off the axis by integration of \(H(a)e^{ika}e^{ik s_a}/s_a\) against \(da/(2\pi i)\), where \(s_a^2=(z+it-a)(z-it-a)\). This is the physical field near a far positive axial interval by the rotation-invariant axial Taylor recurrence. Reach the real equatorial wall patch by going from that interval to a large transverse radius at a height above the carrier, then to the far equatorial ray and along it to the patch. The two roots' endpoints avoid the contour and its enclosed neighborhood all along this real exterior path. The contour can be chosen in advance to have height width \(r_*<\delta\), and the outside starting height can be chosen arbitrarily large. Along (1) and its conjugate the points \(z\pm it\) stay outside this strip, and \(\inf_a|s_a|\to\infty\), because the smaller endpoint distance is bounded below by \(\delta-r_*\) and the other diverges. Since \(t\) is real, \(|\operatorname{Im}s_a|\le|\operatorname{Im}(z-a)|\le\tau+r_*\) on either sheet. Thus the contour field normalized by \(e^{k\tau}\) tends to zero. One sign makes the traveling incident normalized modulus one. Either sign gives limiting normalized modulus \(1/2\) for cosine and sine. This contradicts the zero identity on the continued arc. [Contour representation and compatible root lifting](axial-singularity-carrier.md#a-contour-representation-adapted-to-the-path)

In particular the complete axial far field at fixed \(k>0\) has positive angular \(L^2\) distance from any fixed-budget class of finite axial point multipoles with centers in a fixed compact subset of that strip, derivative order at most a fixed \(M\), and uniformly bounded sum of absolute coefficients. To prove this, group the coefficients by order \(0,\ldots,M\) as finite measures on the compact center set. Bounded variation gives a weak-* convergent subsequence for each order. The far-field kernels \(e^{-ik\omega_z a}(-ik\omega_z)^j/(4\pi)\) are continuous in the center \(a\) and angle \(\omega\), so the corresponding image converges uniformly on the sphere by equicontinuity. In the far real exterior the limiting outgoing field is represented by those same source measures and the differentiated fundamental solutions with the outgoing branches. Its normalized axial germ is a sum of Cauchy transforms and their derivatives. The kernels on the positive axis are obtained by differentiating \(e^{-ika}/(4\pi(Z-a))\) in \(a\). They give a holomorphic representation off the compact center set. A zero far-field distance would therefore give the forbidden carrier by Rellich. The conclusion requires the coefficient and order bounds. Real-domain approximation by multipoles without complex control does not imply it.

## An explicit nonspherical family

In spherical coordinates about \(c d_0\), take the outer radial profile \(R(\mu)=A-B\mu^2\), with \(0<B<A\) and \(\mu\) the axial direction cosine. The wall is a smooth nonconstant positive radial graph, and its equatorial exterior ray is accessible. Set \(\mu=-ih\). Then \(\tau=h(A+Bh^2)\), \(t=\sqrt{1+h^2}(A+Bh^2)\) and
\[
 t-\tau=\frac{A+Bh^2}{\sqrt{1+h^2}+h}\ \ge\ \frac{\sqrt{AB}}2 .
\]
For \(h\le1/2\) the denominator is at most two, so the quotient is at least \(A/2\). For \(h\ge1/2\) the denominator is at most \(1+2h\le4h\), while \(A+Bh^2\ge2\sqrt{AB}\,h\). Thus \(\sqrt{AB}/2\) is an explicit all-frequency transverse size threshold for this nonspherical comparison family, irrespective of the shell's spectral multiplicities. The same construction works for any even polynomial radial profile positive on the imaginary meridian, of degree at least two, since its continued positive value makes \(t-\tau\to\infty\).
