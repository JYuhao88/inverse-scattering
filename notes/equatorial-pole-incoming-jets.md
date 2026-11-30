# Incoming angular jets at two accessible equatorial tails

Let \(d_0\) be the symmetry axis, \(e\perp d_0\) a real unit vector, and \(k>0\). An outer wall that would match the inner obstacle's total field has zero trace for that field on its real wall germ. Assume this zero identity has an analytic continuation to two tails
\[
          X_\pm(t)=t e+z_\pm(t)d_0,\qquad
          z_\pm(t)=Z_\pm+O(t^{-1}),\qquad Z_+\ne Z_- ,
          \qquad t\to+\infty,\ t\in\mathbb R .
\]
Assume each \(z_\pm\) is holomorphic in \(1/t\) near zero and that both continuations reach the outgoing determination of the compact inner-source layer. All sufficiently large real \(t\) belong to each tail. These are accessibility and branch hypotheses on the pair. They do not follow just from the location of poles of a meridian parameterization. The conjugate heights \(Z_\pm=\pm iH\) with \(H>0\) are one instance.

For a smooth axisymmetric Herglotz density \(g\), these assumptions force all equatorial normal jets of \(g\) to vanish. If \(g\) is real analytic, it is zero. The proof also applies to a general smooth density if the two tails with outgoing determinations are available for each real equatorial \(e\). A single tail suffices for a density of definite even mirror parity, or of definite odd mirror parity provided its limiting height is nonzero.

## The outgoing layer has only the outgoing radial phase

For a compact real source wall and \(y\) on it, the bilinear squared distance to \(X(t)=t e+z(t)d_0\) is
\[
   t^2-2t\,e\cdot y+y\cdot y-2z(t)d_0\cdot y+z(t)^2 .
\]
On the outgoing determination its square root is \(t-e\cdot y+O(t^{-1})\), uniformly in \(y\). Indeed, factor out \(t^2\) and take the square root near one, holomorphic in \(1/t\) for all \(y\) in the compact source support. The corresponding single-layer kernel \(e^{ik|X-y|}/(4\pi|X-y|)\) is \(e^{ikt}/t\) times a function of \(1/t\) holomorphic on a common disk and bounded uniformly in \(y\) on smaller disks. Integrating against the fixed inner source density preserves holomorphy. In particular the continued scattered field is \(e^{ikt}/t\) times an outgoing symbol with a Taylor series. If a continuation reaches a negative or mixed root instead, this argument for a purely outgoing symbol does not apply.

## The coefficients from integration on the real sphere

Put \(\mu=\omega\cdot d_0\) and \(a_z(\omega)=e^{ikz\mu}g(\omega)\), with \(\omega\) on the **real** sphere. For a real \(u=\omega\cdot e\), let \(F_z(u)\) be the normalized azimuthal average of \(a_z\) over the circle \(\omega\cdot e=u\). Then the incident Herglotz wave is exactly
\[
              H_g(te+zd_0)=2\pi\int_{-1}^1 e^{iktu}F_z(u)\,du .
\]
In local planar coordinates at either pole \(\pm e\), rotational averaging makes the smooth function radial in the tangent coordinates. Its restriction to any radial line is smooth and even, hence is a smooth function of the squared radius up to radius zero. The squared radius on the sphere is \(1-u^2\). This proves smoothness of \(F_z\) to both endpoints. This argument also gives uniform bounds of every fixed order for \(z\) in a compact set, by the Taylor formula for the even radial restrictions. There is no need to extend \(g\) to complex angles. [The leading real-sphere Herglotz asymptotic](https://discovery.ucl.ac.uk/id/eprint/1405897/1/1308.1489v1.pdf#page=3)

Repeated integration by parts gives, for every fixed \(N\),
\[
 H_g(te+z(t)d_0)
 =2\pi\sum_{j=0}^N\frac{(-1)^j}{(ikt)^{j+1}}
    \bigl(e^{ikt}F_{z(t)}^{(j)}(1)-e^{-ikt}F_{z(t)}^{(j)}(-1)\bigr)
      +O(t^{-N-2}).
\]
One further integration by parts bounds the remainder uniformly. Write \(\mathscr D=(1-u^2)\partial_u^2-2u\partial_u\). The Laplace–Beltrami operator commutes with rotation averaging, where its averaged action is \(\mathscr D\), and
\[
 (\mathscr D F)^{(j)}(-1)
       =2(j+1)F^{(j+1)}(-1)-j(j+1)F^{(j)}(-1).
\]
This endpoint identity follows by writing \(u=-1+v\) and differentiating \((2v-v^2)F''+2(1-v)F'\). Iteration proves
\[
    F_z^{(j)}(-1)=
      \frac{1}{2^j j!}
      \left[\prod_{\ell=0}^{j-1}
             \bigl(\Delta_{S^2}+\ell(\ell+1)\bigr)a_z\right](-e).
      \tag{1}
\]
The empty product is the identity. All endpoint coefficients, including the outgoing coefficients at \(+e\), are holomorphic in \(z\), since they are finite differential expressions in \(e^{ikz\mu}g\). Consequently they can be expanded in powers of \(1/t\) when \(z=z(t)\).

Multiplying the continued zero identity by \(t\) gives an outgoing series times \(e^{ikt}\) and an incoming series times \(e^{-ikt}\). Both series vanish to all orders separately. At order zero this follows by taking two unbounded sequences of real \(t\) on which \(e^{2ikt}\) is respectively \(1\) and \(-1\). Inductively, after the previous coefficients vanish, multiply by the next power of \(t\) and use the same two sequences. In particular the incoming coefficients vanish, with each endpoint derivative in (1) carrying the nonzero prefactor \(-2\pi(-1)^j/(ik)^{j+1}\).

## Two heights determine both new derivatives at each order

The zero-order incoming coefficient is a nonzero multiple of \(g(-e)\). Suppose by induction that the normal derivatives of \(g\) of orders \(0,\ldots,2j-2\) vanish along the equator. In the axisymmetric case it suffices to have verified each of these derivatives at \(-e\), since the density is independent of the equatorial angular coordinate. In a general direction-dependent problem use the assumed family of real equatorial directions. The lower endpoint derivatives \(F_z^{(\ell)}(-1)\) for \(\ell<j\) vanish for every \(z\), by (1); thus varying \(z(t)\) contributes no Taylor corrections from lower orders. The order-\(j\) coefficient is obtained simply by evaluating (1) at the limiting height \(Z\).

To compute it, the sphere away from its \(d_0\)-poles uses coordinates \((\mu,\varphi)\) with
\[
     \Delta_{S^2}=(1-\mu^2)\partial_\mu^2-2\mu\partial_\mu
                         +(1-\mu^2)^{-1}\partial_\varphi^2 .
\]
In the product in (1), any term containing a tangential derivative has at most \(2j-2\) normal derivatives. It therefore vanishes at \(\mu=0\) by the induction hypothesis, including its tangential differentiations. Pure normal terms below order \(2j-1\) also vanish. The coefficient of \(\partial_\mu^{2j}\) is one at the equator. The coefficient of \(\partial_\mu^{2j-1}\) is zero there, since the operator commutes with the reflection \(\mu\mapsto-\mu\). It follows that the only remaining contribution, apart from the nonzero prefactors, is
\[
       \partial_\mu^{2j}g(-e)
             +2j\,ik Z\,\partial_\mu^{2j-1}g(-e).                     \tag{2}
\]
Using \(Z_+\) and \(Z_-\) in (2) and subtracting gives \(\partial_\mu^{2j-1}g=0\), and then \(\partial_\mu^{2j}g=0\). This closes the induction. With a definite even density the odd derivative in (2) is already zero. With a definite odd density the even derivative is already zero, and \(Z\ne0\) then suffices. An analytic density flat in this manner vanishes on a neighborhood of the equator by its Taylor series and on the whole sphere by connected analytic continuation. For merely smooth densities the conclusion at this stage is flatness.

There is an additional exact consequence of flatness. At both stationary points of a given equatorial direction, all derivatives of \(a_z\) then vanish, so the real-sphere integration by parts makes the incident term \(O(t^{-N})\) for every \(N\). The outgoing symbol of the scattered term is holomorphic at \(1/t=0\). The continued zero relation forces its Taylor series to be zero and hence forces both the incident and scattered terms to vanish **separately** on each sufficiently late tail. This does not by itself show that a smooth density vanishing to infinite order at the equator is zero; a separate uniqueness statement for these two variable-height traces would be needed.

## Every smooth matching channel is non-scattering under the two-tail test

For smooth matching data \(g\), corrected time reversal gives another smooth matching datum \(Tg=\mathcal Cg-i(k/(2\pi))\mathcal C(Fg)\), where \(F g\) is the common outgoing far field. The accessibility assumption applies to both data if the continued layer is outgoing for all sources on the same compact inner wall. The preceding result makes \(g\) and \(Tg\) flat at the equator; \(\mathcal C\) preserves this flatness. Hence the common far field is flat there as well. The compact-source integral makes it real analytic, so it vanishes identically. This conclusion applies within one definite mirror parity under its corresponding one-tail hypothesis. The additional symmetry and height hypotheses below also exclude nonzero incident densities themselves. [Time reversal on matching data](time-reversal.md#the-corrected-incidence-is-an-involution)

## The measured standing quadratures supply analytic incident densities

For a coaxial mirror-symmetric pair, an axial traveling-wave match implies matches for the two real standing waves by reflection and linearity. Write \(f_s\) for the standing atomic incidence in the even or odd sector, \(A_s\) for its measured outgoing far field, and \((\mathcal C h)(\omega)=\overline{h(-\omega)}\). Corrected time reversal of the common standing field gives the smooth matching incidence
\[
      h_s=-i\frac{k}{2\pi}\mathcal C A_s .
\]
The associated standing total field is the difference of the conjugate and physical standing total fields, hence is \(-2i\) times the imaginary standing quadrature. Both \(h_s\) are analytic by the compact-source far-field formula, axisymmetric, and have their respective mirror parities. Applying the preceding jet test to them gives \(h_s=0\). Equivalently the real and imaginary parts of both measured standing amplitudes would vanish. This is impossible for either individual standing incidence: a zero amplitude forces the scattered field to be zero by Rellich, and the bare sine or cosine cannot be zero on the whole wall of a bounded nonempty obstacle. Choose an interior point at a height where the standing wave is nonzero and follow a horizontal line to the boundary at that same height. Thus a single accessible outgoing equatorial tail already contradicts the even correction in this symmetry class. The two-tail proof applies to smooth incident densities with mixed mirror parity and preserves the implication to all four measured real quadratures. [Corrected time reversal of the physical standing fields](time-reversal.md#the-corrected-incidence-is-an-involution)

## An Abel–Volterra argument eliminates smooth axisymmetric densities

For axisymmetric \(g\), if \(Z_\pm=\pm iH\) with \(H>0\), exact separate vanishing strengthens the flatness conclusion to \(g=0\), even without analytic regularity. After the separate vanishing proved above, the entire incident field satisfies \(H_g(te+z_\pm(t)d_0)=0\) for every large positive real \(t\). The composition is holomorphic on the connected domain \(|t|>T_0\), so the equality also holds at \(t=iT\), \(T>T_0\). Write \(p=kT\). For each tail, expand
\[
      e^{ikz_\pm(ip/k)\mu}=\sum_{\ell=0}^\infty p^{-\ell}m_{\pm,\ell}(\mu).
\]
These coefficients satisfy \(\sup_{[-1,1]}|m_{\pm,\ell}|\le C B^\ell\) by Cauchy's estimate in \(p^{-1}\), and \(m_{\pm,0}(\mu)=e^{ikZ_\pm\mu}\). Let \(F_{\pm,\ell}(s)\) be the azimuthal average of \(m_{\pm,\ell}g\) at \(u=\omega\cdot e=s-1\), extended by zero outside \(0\le s\le2\). The exact real-sphere integral at \(t=iT\), after division by \(2\pi e^p\), says
\[
                  \sum_{\ell\ge0}p^{-\ell}\mathcal L F_{\pm,\ell}(p)=0,
                 \qquad p\text{ large and real}.
\]
For \(\ell\ge1\) let \(\mathcal I^\ell\) be \(\ell\)-fold integration from \(s=0\). The Laplace transform of \(\mathcal I^\ell F_{\pm,\ell}\) is \(p^{-\ell}\mathcal L F_{\pm,\ell}\) by Fubini. The summed series is locally uniformly convergent and of exponential order, since its \(\ell\)-th term is bounded by \(C B^\ell s^\ell/\ell!\). Uniqueness of the Laplace transform gives
\[
                     F_{\pm,0}+\sum_{\ell\ge1}\mathcal I^\ell F_{\pm,\ell}=0
                     \quad (0<s<1).
                     \tag{3}
\]
For this uniqueness, one can weight a function of exponential order by \(e^{-p_0s}\) for sufficiently large \(p_0\), push forward to \(e^{-s}\in[0,1]\), and use the vanishing transforms at \(p_0+n\) as the polynomial moments of a finite measure.

Set \(a=s(2-s)\) for \(0<s<1\), so \(s=s(a)=1-\sqrt{1-a}\). On the latitude \(u=s-1\), the variable \(\mu\) has the arcsine density on \([-\sqrt a,\sqrt a]\). Write
\[
     U(b)=\frac1{\sqrt b}\binom{g(\sqrt b)}{g(-\sqrt b)},\qquad
     M_{\pm,\ell}(b)=\bigl(m_{\pm,\ell}(\sqrt b),
                           m_{\pm,\ell}(-\sqrt b)\bigr).
\]
The axisymmetric density is here a function of \(\mu\). Substitution \(b=\mu^2\) in the circle integral gives
\[
       F_{\pm,\ell}(s(a))
          =\frac1{2\pi}\int_0^a(a-b)^{-1/2}M_{\pm,\ell}(b)U(b)\,db .
          \tag{4}
\]
In particular \(U\) is integrable near zero.

Let \(\mathcal A w(a)=\int_0^a (a-b)^{-1/2}w(b)\,db\). Then \((\mathcal A^2 w)'=\pi w\) almost everywhere, by Fubini and the elementary beta integral. Apply \((\mathcal A\,\cdot\,)'\) to (3) after changing to \(a\), and use (4). The leading term is \(\tfrac12 M_{\pm,0}(a)U(a)\). The remainder obeys, on each \(0<a<a_0<1\),
\[
 \left|\left(\mathcal A
          \sum_{\ell\ge1}(\mathcal I^\ell F_{\pm,\ell})(s(\,\cdot\,))\right)'(a)\right|
                       \le C_{a_0}\int_0^a |U(b)|\,db .              \tag{5}
\]
Indeed each integrated term vanishes at \(a=0\), so the derivative of its Abel integral is the Abel integral of its derivative. The derivative gives \(s'(a)(\mathcal I^{\ell-1}F_{\pm,\ell})(s(a))\). Here \(s'\) is bounded for \(a\le a_0\). For \(\ell=1\), use (4) and two Abel kernels to get \(\pi\int_0^a|U|\), up to the bounded multipliers. For \(\ell\ge2\), their composition with the remaining integrations is bounded by a constant times \(B^\ell/(\ell-2)!\): in \(s\)-coordinates the kernel of \(\mathcal I^{\ell-1}\) has that factorial denominator and numerator at most one, and changing back to \(a\) gives only bounded \(s'\) factors. The two remaining Abel kernels compose to the ordinary integral; the extra bounded integration contributes a factor at most \(a_0\). Summing these estimates proves (5) and justifies differentiation in the integrated identity.

The rows \(M_{+,0}(a),M_{-,0}(a)\) are \((e^{-kH\sqrt a},e^{kH\sqrt a})\) and \((e^{kH\sqrt a},e^{-kH\sqrt a})\). The absolute value of the determinant is \(2\sinh(2kH\sqrt a)\ge4kH\sqrt a\), with bounded cofactors. Equations (3)–(5) therefore give
\[
                 |U(a)|\le C_{a_0}a^{-1/2}\int_0^a |U(b)|\,db .
\]
Since \(a^{-1/2}\) is integrable at zero, Gronwall applied to \(U\)'s cumulative absolute integral gives \(U=0\) on \((0,a_0)\). Taking \(a_0\uparrow1\) and using continuity proves \(g=0\). A single tail with nonzero pure imaginary limiting height also suffices in a definite parity sector. In that case (4) has one scalar unknown, and the zero-order multiplier is \(2\cosh(kH\sqrt a)\) in the even sector or a signed \(2\sinh(kH\sqrt a)\) in the odd sector. Its inverse has the same or a better bound.

## General finite angular measures when exact separation holds in every azimuth

The [even pole construction](equatorial-pole-perturbation.md) gives exact vanishing of the entire incident field on both tails from its \(t\mapsto-t\) symmetry and the corresponding identities in opposite horizontal directions. Assume this exact incident vanishing for every horizontal unit \(e\), with the same two heights \(z_\pm(t)\) and \(Z_\pm=\pm iH\). Then every finite complex angular measure \(g\) is zero. This extension uses exact separation as an input. A finite measure need not have the smooth endpoint expansion used above.

Use \((\mu,\varphi)\) for the sphere minus its two axial poles. For every \(m\in\mathbb Z\), define the finite measure \(\eta_m\) on \((-1,1)\) by projecting \(e^{-im\varphi}dg\) to \(\mu\). Average the zero incidence identity over the azimuth \(\varphi_e\) of \(e\) against \(e^{-im\varphi_e}d\varphi_e/(2\pi)\). At each \(|\mu|<1\), the push-forward of the resulting phase average to \(u\) has kernel
\[
   \frac{T_{|m|}(u/\sqrt{1-\mu^2})}{\pi\sqrt{1-\mu^2-u^2}}\,
                 \mathbf 1_{\{|u|<\sqrt{1-\mu^2}\}}\,du .
                 \tag{6}
\]
Here \(T_j(\cos\theta)=\cos(j\theta)\). In fact, set
\(u=\sqrt{1-\mu^2}\cos(\varphi-\varphi_e)\) and combine the two azimuth preimages of \(u\); their sine parts cancel and give (6), with the factor \(e^{-im\varphi}\) already absorbed in \(\eta_m\). At an axial pole the horizontal phase is constant, so that contribution occurs only for \(m=0\), at \(u=0\).

Perform the same Laplace transform step leading to (3), now with finite measures \(F_{\pm,\ell}\) on \(0\le s\le2\), where \(s=u+1\). Their total variations are bounded by \(C B^\ell\|g\|_{\rm TV}\) because \(|T_{|m|}|\le1\) on \([-1,1]\). For \(\ell\ge1\), the term \(\mathcal I^\ell F_{\pm,\ell}\) is locally integrable, bounded by \(C B^\ell s^{\ell-1}/(\ell-1)!\) for \(s>0\). The same weighted-moment argument gives the equality of measures \(F_{\pm,0}+\sum_{\ell\ge1}(\mathcal I^\ell F_{\pm,\ell})\,ds=0\). The polar contributions at \(s=1\) play no role on \(0<s<1\).

For \(s<1\), set \(a=s(2-s)\) as before. Let \(U=(U_+,U_-)\) be the vector of measures obtained from the positive and negative \(\mu\) parts of \(\eta_m\) by \(b=\mu^2\). Assign the atom at \(\mu=0\), if any, to \(U_+\) alone. On this interval \(F_{\pm,\ell}\) all have densities by the integrable arcsine kernel (6). Below \(F_{\pm,\ell}(s(a))\) is the density with respect to \(ds\), evaluated at \(s(a)\). The Jacobian \(s'(a)\) enters when composing the subsequent integrals. As functions of \(a\) these densities are
\[
       \frac1\pi\int_{[0,a)} (a-b)^{-1/2}\,
          K_m(a,b)\,M_{\pm,\ell}(b)\,dU(b),
        \qquad
        K_m(a,b)=T_{|m|}\left(-\frac{\sqrt{1-a}}{\sqrt{1-b}}\right).
\]
The row \(M_{\pm,\ell}\) is the one in (4). On \(0\le b\le a\le a_0<1\), \(K_m\) is smooth with diagonal value \((-1)^m\). Therefore \(K_m(a,b)=(-1)^m+(a-b)L_m(a,b)\) with \(L_m\) and its \(a\)-derivative bounded there. After applying the Abel inverse to the zeroth term, its diagonal contributes \((-1)^m M_{\pm,0}(a)\,dU(a)\). The off-diagonal correction has density bounded by \(C|U|([0,a])\). Indeed its inner kernel is \((a-b)^{1/2}L_m(a,b)\), with derivative bounded by \(C(a-b)^{-1/2}\), and the exterior Abel integral composes these bounds to the ordinary cumulative integral. For \(\ell\ge1\) the same argument as in (5) applies with \(|U|\) a measure and with bounded \(K_m\). Cauchy's geometric coefficient bound and the iterated integration factorial make the sum finite. These estimates are valid for the distributional derivative of the Abel integral on the half-line, with all functions extended by zero to \(a<0\): the identity \((\mathcal A^2 U)'=\pi U\) includes any atom at zero, while all remainder terms are absolutely continuous there. To see that the zero relation extends to this boundary step, the densities in the displayed formulas are locally integrable up to \(a=0\), and the integrated terms have no atom there. For instance, Tonelli gives \(\int_0^{a_0}\int_{[0,a)}(a-b)^{-1/2}d|U|(b)\,da\le2\sqrt{a_0}|U|([0,a_0])\). Thus their zero extensions still sum to zero as distributions before applying the Abel inverse.

It follows that \(M_{\pm,0}(a)\,dU(a)\) are absolutely continuous with densities at most \(C|U|([0,a])\) in modulus. At \(a=0\) the two multipliers in either row equal one, and by the chosen convention only \(U_+\) can have an atom there. It follows that this atom is zero. At \(a>0\) the two-by-two matrix is invertible with inverse norm \(O(a^{-1/2})\), so \(U\) is absolutely continuous on \((0,a_0)\) with
\[
              \frac{d|U|}{da}\le C a^{-1/2}|U|([0,a]) .
\]
Gronwall and \(|U|(\{0\})=0\) give \(U=0\) there. Letting \(a_0\uparrow1\) proves \(\eta_m=0\) off the two axial poles for every \(m\). For every compactly supported continuous latitude function \(f\) one has \(\int f(\mu)e^{-im\varphi}\,dg=\int f\,d\eta_m=0\). Thus finite sums of such tests integrate to zero. For any continuous compactly supported function \(h(\mu,\varphi)\) on the nonpolar cylinder, convolve in azimuth with the normalized Fejér kernels \(M^{-1}|\sum_{j=0}^{M-1} e^{ij\theta}|^2\) using circle probability measure. Each convolution is a finite sum of the indicated tests, with continuous coefficient functions supported in the same compact latitude interval. The kernels have mass one by orthogonality and their mass away from any fixed neighborhood of zero tends to zero by the geometric-series bound. Uniform continuity of \(h\) gives uniform convergence of the convolutions to \(h\). Its integral against the finite measure is therefore zero. Uniqueness of finite regular measures on compactly supported continuous tests yields zero restriction to the cylinder, leaving only the poles. The integral inequality at zero and the two-height determinant are [verified in Lean](../InverseScattering/PoleAxialWeights.lean). The exact vanishing identity at the two limiting heights then has determinant of modulus \(2\sinh(2kH)>0\) on these two atomic coefficients, forcing both to be zero.

The [Danus review record](../experiments/danus/equatorial-angular-measure/verification.jsonl) covers the [finite-measure implication from exact vanishing on both tails](../experiments/danus/equatorial-angular-measure/proposal.json). Its revised submission gives the explicit Fejér approximation at the last step. The construction reaching the tails and the exterior scattering argument have their own hypotheses in the meridian proof.
