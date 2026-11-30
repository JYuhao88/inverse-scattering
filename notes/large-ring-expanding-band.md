# An expanding-band planar approximation for large rings

Let \(C\) be a smooth planar inner meridian in \((x,z)\), of uniformly bounded diameter and boundary length. Assume its boundary has uniform chord-to-arclength comparability locally, uniform off-diagonal separation, and strictly positive star support \(p\cdot\nu(p)\ge h>0\) about a common origin. For example take smooth small \(C^2\) radial-graph perturbations of circles with radii in a compact positive interval. Revolve \((R+x,z)\) about the \(z\)-axis and illuminate by \(e^{ikz}\). Write \(u_R\) for the physical three-dimensional total field restricted to a meridian, and \(u_2\) for the planar total field of \(C\) with that same incidence. On any bounded meridian observation set with fixed positive clearance from \(C\), uniformly over this family and \(k\ge k_0>0\), there are \(c_0,C_0>0\) such that
\[
       \sup |u_R-u_2|\le C_0\frac{k}{\sqrt R},
                    \qquad k_0\le k\le c_0 R                       \tag{1}
\]
for sufficiently large \(R\). In particular the absolute error tends to zero uniformly for \(k\le R^\delta\), for every \(\delta<1/2\). On a separated transverse outer patch, direct integration by parts in the three-dimensional field also uses this construction to exclude equality up to \(k=c_0 R\).

## Frequency tracking in the integrated kernels

Use the [exact conjugated ring kernels](large-ring-kernel.md#exact-kernels-and-the-outgoing-planar-limit). Thus \(s=|p-q|\), \(L=2\sqrt{(R+x)(R+y)}\asymp R\), \(r=(s^2+t^2)^{1/2}\), \(a(u)=(1-u^2)^{-1/2}\), and
\[
 I_L=\int_0^L e^{ikr}a(t/L)\,\frac{dt}{r},\qquad
 I_\infty=\int_0^\infty e^{ikr}\,\frac{dt}{r},\qquad
 K_R=I_L/(2\pi),\quad \Phi_2=I_\infty/(2\pi).
\]
The conjugated double layer is \(B_R=\partial_{\nu_q}K_R-[\nu_{q,x}/(2(R+y))]K_R\). Follow the compact-band splitting, but use an endpoint layer of width \(1/k\) on the last part of \([0,L]\). Uniformly for \(0<s\le S\), \(k\ge k_0\), and sufficiently large \(L\), this gives
\[
 \begin{aligned}
 |I_L-I_\infty|&\le C\bigl(L^{-2}+(kL)^{-1/2}\bigr),\
 |\partial_s(I_L-I_\infty)|&\le C(1+k)L^{-1},\
 |\partial_L I_L|&\le C\bigl((1+k)L^{-1}+\sqrt{k/L}\bigr).
 \end{aligned}                                                     \tag{2}
\]

For the first line choose a fixed \(T>\max(1,S)\). The initial difference up to \(T\) has absolute integral \(O(L^{-2})\) because \(a(t/L)-1=O(t^2/L^2)\). On \([T,L/2]\) the difference amplitude is \(O(t/L^2)\), its derivative is \(O(L^{-2})\), and \((d/dt)r\) is bounded below. One integration by parts gives \(O((kL)^{-1})\), also the bound for the infinite unweighted tail from \(L/2\). On the last half the finite amplitude and its derivative are bounded by \(CL^{-1/2}(L-t)^{-1/2}\) and \(CL^{-1/2}(L-t)^{-3/2}\). Integrating by parts up to \(L-1/k\), then integrating absolutely on the endpoint layer, gives \(O((kL)^{-1/2})\). The bound \((kL)^{-1}\le(kL)^{-1/2}\) applies for all these \(k,L\).

For the second line use the absolutely integrable \(s\)-derivative bound \(s/r^3+ks/r^2\). Multiply it by \(O(t^2/L^2)\) on the initial half, and use \(st^2/r^3\le1\) and \(t^2/r^2\le1\). The remaining two tails give the same bound directly since \(r\ge L/2\) and the finite weight has integral \(O(L)\). For the third line rescale the integration variable by \(L\) before differentiating, to obtain
\[
 \partial_L I_L=\frac1L\int_0^L e^{ikr}
          \left(\frac{s^2}{r^3}+\frac{ik t^2}{r^2}\right)a(t/L)\,dt .
\]
The first term has absolute integral \(O(L^{-1})\) with the prefactor. The second costs \(O(k/L)\) up to \(T\) and \(O(L^{-1})\) from \(T\) to \(L/2\) by integration by parts. On the last half the bounds for \((t^2/r^2)a(t/L)\) and its derivative are \(C L^{1/2}(L-t)^{-1/2}\) and \(C L^{1/2}(L-t)^{-3/2}\). The same width \(1/k\) endpoint splitting gives \(O(\sqrt{L/k})\) before multiplying by \(k/L\). This proves (2). Finally \(|I_\infty|\le C(1+|\log s|)\) uniformly for \(k\ge k_0\), by absolute integration on \([0,T]\) and integration by parts on the remainder.

## Uniform inverses and absolute physical field error

Use the standard indirect combined field with coupling \(\eta=k\). With the half-jump included, denote the conjugated three-dimensional and planar boundary operators by
\[
         A_R=\tfrac12 I+B_R-ikK_R,\qquad
         A_2=\tfrac12 I+\partial_{\nu_q}\Phi_2-ik\Phi_2 .
\]
Since \(|\partial_{\nu_q}s|\le1\), \(|\partial_{\nu_q}L|\le C\), and \(L\asymp R\), (2) and the logarithmic diagonal estimate bound the difference of their kernels, away from the common half-jump, by
\[
             C\left(\sqrt{k/R}+\frac{1+|\log s|}{R}\right),
                         \qquad k_0\le k\le R .
\]
Here \((1+k)/R\lesssim\sqrt{k/R}\) and the factor \(k\) on the single-layer error is accounted for. The logarithmic term has uniformly bounded integrals in both Schur tests on the prescribed boundary family. Hence \(\|A_R-A_2\|_{L^2(ds)\to L^2(ds)}\le C\sqrt{k/R}\).

Chandler-Wilde and Monk's Theorem 4.3 gives a uniform bound for the inverse of the ordinary indirect combined field on \(L^2(ds)\) with \(\eta=k\) in two dimensions, for all \(k\ge k_0\). Their operator is twice \(A_2\). Their geometric constants are controlled by the positive lower star support and a uniform containing disk, and their bound contains only bounded ratios \(k/|\eta|\) and \((1+2kR_*)/|\eta|\), with \(R_*\) the containing radius. This applies uniformly to the smooth meridians here. Take \(c_0>0\) sufficiently small that \(C\sqrt{c_0}\|A_2^{-1}\|\le1/2\). Then the inverse perturbation lemma gives a uniform \(A_R^{-1}\) on the rotationally invariant densities throughout \(k_0\le k\le c_0R\). The jump and rotational conjugation have the same operator conventions as the exact ring kernels. [Chandler-Wilde and Monk, *Wave-Number-Explicit Bounds in Time-Harmonic Scattering*, Assumption 3 and Theorem 4.3](https://www.personal.reading.ac.uk/~sms03snc/CWMonkSIMA2008.pdf#page=23)

Let \(\varphi_R,\varphi_2\) denote the respective densities in these conjugated or planar coordinates. The right hand sides \(-\sqrt{1+x/R}\,e^{ikz}\) and \(-e^{ikz}\) are uniformly bounded in \(L^2(ds)\) and differ by \(O(R^{-1})\). Thus
\[
 \|\varphi_R\|_2+\|\varphi_2\|_2\le C,\qquad
 \|\varphi_R-\varphi_2\|_2\le C\sqrt{k/R}.
\]
These densities give the physical outgoing solutions by the indirect combined-layer representation and direct uniqueness. On a separated observation set, the two combined potential operators have difference norm \(O(\sqrt{k/R})\) into the supremum norm, by the same pointwise difference estimate. The planar combined potential itself is \(O(\sqrt k)\) in that norm: at a fixed positive bounded distance, \(|H_0^{(1)}(ks)|+|H_1^{(1)}(ks)|\le C k^{-1/2}\), and both the normal derivative and coupling cost one factor of \(k\). The change back from the conjugated physical field costs a further factor \(1+O(R^{-1})\). The resulting physical difference is \(O(\sqrt{k/R}+\sqrt k\sqrt{k/R}+\sqrt k/R)=O(k/\sqrt R)\) for \(k\ge k_0\), proving (1). [Large-argument Hankel expansion and derivative, NIST DLMF §10.17](https://dlmf.nist.gov/10.17)

## From a planar transverse test to an actual three-dimensional mismatch

Consider smooth nested meridians with a fixed transverse support gap on an outer patch \(p(z)=(H(z),z)\), \(z\in J\), so that
\[
             H(z)-y\ge d_*>0 \qquad ((y,w)\in\overline C, z\in J).
\]
Assume \(\|H'\|_\infty\) is sufficiently small and the higher chart derivatives used below are uniformly bounded. Independent small smooth perturbations of separated concentric circles with radii in compact positive intervals admit uniform such patches near their rightmost meridian points. Let \(\chi\) be a nonnegative compactly supported smooth test on \(J\), \(\int\chi=1\). The relevant phase is the source distance minus \(z\). In the plane its \(z\)-derivative is uniformly strictly negative: the vertical component of the source-to-target unit direction satisfies \((z-w)/s\le M/\sqrt{M^2+d_*^2}<1\), where \(|z-w|\le M\), and the \(H'\) term is small.

Dephase the scattered field by \(e^{-ikz}\) and integrate against \(\chi\). In the planar separated-source kernel the combined-field amplitude after removing the outgoing factor and its first \(z\) derivative are bounded by \(C\sqrt k\). This follows from the differentiated Hankel expansion on a fixed positive distance range, including the source-normal factor in the double layer. One tangential integration by parts and the uniform density bound therefore give
\[
               \int \chi(z)e^{-ikz}u_2(p(z))\,dz
                          =1+O(k^{-1/2}).
\]
Equation (1) transfers the nonzero test to the actual inner three-dimensional field, uniformly for \(k_1\le k\le R^\delta\) once \(k_1\) is large and \(\delta<1/2\). At a match the total field would vanish on the outer patch, so the test excludes equality. [Transverse support phase separation](transverse-support-frequencies.md)

There is a direct continuation of this exclusion from \(R^\delta\) to \(c_0R\), where \(0<\delta<1/2\). At a target of azimuth zero, the source at angle \(\phi\) has horizontal distance at least \(d_*\), and the same bounded vertical separation \(|z-w|\le M\). Hence the three-dimensional phase has the same uniform sign for its \(z\)-derivative, for every \(\phi\). With the source area factor kept separate, the nonoscillatory three-dimensional combined-layer amplitude and its first two \(z\)-derivatives are bounded by \(C k/r_3\), where \(r_3\) is the full distance. This follows directly from the three-dimensional outgoing kernel \(e^{ikr_3}/(4\pi r_3)\), the uniformly bounded wall chart derivatives, and the positive minimal separation. The phase derivatives up to order three are uniformly bounded. Integrating twice by parts in \(z\), with no endpoints, bounds the scattered test by
\[
 \frac{C}{k}\int_{\partial C}\!|\varphi_R(q)|
                    \int_0^{2\pi}\!\sup_{z\in\operatorname{supp}\chi}
                           \frac{R+y}{r_3}\,d\phi\,ds(q)
                 \le \frac{C\log(2+R)}{k}.
\]
In this estimate the conjugation factor on the actual source density is uniformly bounded. The logarithm follows from \(r_3^2=s^2+4(R+H(z))(R+y)\sin^2(\phi/2)\) and \(s\ge d_*\), uniformly for the observation support. The error tends to zero on \(R^\delta\le k\le c_0R\), proving the stated mismatch there. Thus near-circular thick coaxial tori are separated on \(k_1\le k\le c_0R\); the [compact-band result](uniform-ring-parity-trace-gap.md) supplies the positive frequencies below \(k_1\) bounded away from zero, and the [slab energy inequality](large-ring-trace-gap.md#uniformity-down-to-zero-and-up-to-contact) covers the remaining small frequencies. Frequencies beyond \(c_0R\) would require a separate high-frequency estimate on the physical ring.

The [all-frequency theorem](all-frequency-large-rings.md) combines these estimates with a complementary frequency range on the same physical ring pair.
