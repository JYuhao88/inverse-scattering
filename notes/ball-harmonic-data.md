# Characterizing a ball by its spherical harmonic far-field data

Let \(D\subset\mathbb R^3\) be a nonempty bounded smooth sound-soft obstacle with connected exterior. For one plane wave \(e^{ikd\cdot x}\), \(k>0\) and \(|d|=1\), let \(A(\omega)\) be the full complex far field normalized by \(e^{ikr}/r\).

For a proposed center \(c\), rephase the data by \(A_c(\omega)=e^{ik(\omega-d)\cdot c} A(\omega)\), and let \(A_{c,\ell}\) be its orthogonal projection onto spherical harmonics of degree \(\ell\). Then \(D\) is a ball centered at \(c\) if and only if there are constants \(C,A_*>0\) such that
\[
 \|A_{c,\ell}\|_{L^2(S^2)}\le C\,\frac{A_*^\ell}{(\ell!)^2}
 \qquad(\ell\ge0). \tag{1}
\]
The constants may depend on the data. The criterion uses one frequency and one incidence direction and applies to a wall with no assumed rotational symmetry.

## The meridian field

The translated total field \(e^{-ikd\cdot c}u(c+x)\) has unit incident amplitude and far field \(A_c\), since \(|c+r\omega|-r\to\omega\cdot c\). Work in these centered coordinates. The outgoing solution has spherical expansion
\[
 U(r,\omega)=e^{ikr\,d\cdot\omega}+
   k\sum_{\ell\ge0}i^{\ell+1}h_\ell^{(1)}(kr)A_{c,\ell}(\omega)
 \tag{2}
\]
outside an enclosing sphere, with the factor \(ki^{\ell+1}\) set by the far-field normalization.

Choose any real unit \(e\perp d\) and put
\[
 \omega(t)=\frac{t+t^{-1}}2\,d+\frac{t-t^{-1}}{2i}\,e,\qquad
 \mu(t)=\frac{t+t^{-1}}2,\qquad t\in\mathbb C^*.
\]
At \(|t|=1\), this parametrizes the real great circle in the meridian plane. Each degree block restricts to a Laurent polynomial of orders \(-\ell,\ldots,\ell\), because it is the restriction of a homogeneous harmonic polynomial. Every Laurent coefficient is bounded by the maximum of the block on the real great circle, which the addition theorem bounds by \(\sqrt{(2\ell+1)/(4\pi)}\|A_{c,\ell}\|_2\). Consequently
\[
 |A_{c,\ell}(\omega(t))|
 \le (2\ell+1)\sqrt{\frac{2\ell+1}{4\pi}}\,
            \|A_{c,\ell}\|_2\, M(t)^\ell,\qquad
 M(t)=\max(|t|,|t|^{-1}) .
\]
Also \(M(t)\le1+2|\mu(t)|\) by \(t+t^{-1}=2\mu(t)\) and applying the triangle inequality to the larger of the two moduli. [Spherical harmonic addition theorem](https://dlmf.nist.gov/14.30.E9)

For any fixed reference length \(a>0\), the finite Hankel polynomial gives, for \(|r|\ge a\),
\[
 |h_\ell^{(1)}(kr)|
 \le \frac{e^{ka-k\operatorname{Im}r}}{k|r|}
             \frac{(2\ell-1)!!}{(ka)^\ell}.
\]
Indeed the coefficients are \(c_{\ell,p}=(\ell+p)!/(2^p p!(\ell-p)!)\), and \(c_{\ell,\ell-j}/c_{\ell,\ell}\le1/j!\). Bound each inverse power in the polynomial by its value at \(ka\), factor out \(c_{\ell,\ell}(ka)^{-\ell}\), and sum the exponential. With \((2\ell-1)!!\le2^\ell\ell!\), (1) now gives constants \(K,L>0\) with
\[
 |U^s(r,\omega(t))|\le \frac{Ka}{|r|}
                   \exp\bigl(L M(t)-k\operatorname{Im}r\bigr)
 \qquad (|r|\ge a). \tag{3}
\]
In the summation, the factor polynomial in \(\ell\) can be absorbed into a geometric factor before summing the remaining factorial. The same estimate with a positive lower annular radius in place of \(a\) proves locally normal convergence on \((\mathbb C^*)^2\). For real \(x=r\omega\), \(r>0\), the addition-theorem bound gives uniform convergence on compact annuli in all directions. Every term solves Helmholtz, so the real continuation solves it in distributions off zero and is real analytic by elliptic regularity. It agrees with the physical solution in the exterior with zero removed by unique continuation from the common tail. Removing one point leaves the connected open exterior connected in three dimensions. Continuity from that exterior gives zero trace on every wall point away from zero. [Hankel coefficients and bounds](outer-sphere-continuation.md#the-ball-field-on-the-complex-radius-cover) · [Exterior field identification](rellich.md)

## What the meridian zeros imply

Write \(U_e(r,t)=U(r,\omega(t))\) and \(U_e^\#(r,t)=\overline{U_e(\bar r,1/\bar t)}\). The reciprocal conjugation fixes the physical unit circle in \(t\). Thus real wall points in the meridian are common zeros of these two holomorphic functions. With \(w=(1-\mu(t))r\), the involution sends \(w\) to \(\bar w\) and preserves \(M(t)\). At a common zero with \(|r|\ge a\), divide (3) by the incident modulus and use both signs of \(\operatorname{Im}w\). Since \(M(t)\le3+2|w|/|r|\), for a constant \(Q>0\) this gives
\[
 \log(|r|/a)+k|\operatorname{Im}w|\le Q(2+|w|/|r|).
\]
In particular \(|r|\le\max(ae^{3Q},|w|)\) everywhere on the common zero set, and \(|r|\le R=\max(ae^{2Q},Q/k)\) over the imaginary \(w\)-axis. For the first bound use the case \(|w|<|r|\). For the second, when \(|r|\ge\max(a,Q/k)\) the term \(Q|w|/|r|\) is absorbed by \(k|\operatorname{Im}w|\). [Lean radius and compactness estimates](../InverseScattering/BallNodalProjection.lean)

On bounded \(w\) sets with \(|r|\) bounded away from zero, both \(|t|\) and \(|t|^{-1}\) are bounded by the estimate on \(M(t)\). Thus any closed common-zero curve has compact positive-radius truncations over compact \(w\) sets in the \((r,t)\) coordinates. On a closed irreducible curve component with constant \(w\), a positive maximum of \(|r|\) is attained. Maximum modulus on a parametrized analytic branch and irreducibility force \(r\) constant. The equation \(t+t^{-1}=2(1-w/r)\) then confines \(t\) to a finite set, incompatible with a curve.

For a curve with nonconstant \(w\), use the [complex curve rigidity argument](ball-nodal-rigidity.md#rigidity-of-a-closed-complex-curve). Its compactness proof works in the present coordinates with the following details. If \(|r|>R\) at a point over \(\operatorname{Re}w>0\), then for small \(\epsilon>0\) the modulus of \(r/(1+\epsilon w)^2\) exceeds \(R\) there. On the closed right half-plane this function tends to zero uniformly as \(|w|\to\infty\) by the linear growth bound, and as \(|r|\to0\). On the imaginary axis its modulus is at most \(R\). A superlevel above \(R\) is compact by the bound on \(M(t)\), so an interior maximum occurs. Maximum modulus on a branch yields \(r=c_\epsilon(1+\epsilon w)^2\) throughout the irreducible curve. Two distinct sufficiently small \(\epsilon\)'s contradict the nonconstant \(w\). Apply the same argument to \(-w\) to get \(|r|\le R\) everywhere.

With this global bound, fix a point with phase \(w_0\) and let \(R_0>0\) be the attained maximum of \(|r|\) over \(|w-w_0|\le1\). Outside that disk use \(r^N/(w-w_0)\) for any integer \(N\ge1\). A modulus greater than \(R_0^N\) would give a compact superlevel and an interior maximum, hence \(r^N=\gamma(w-w_0)\) throughout the curve, impossible at the chosen point. Thus \(|r|\le R_0|w-w_0|^{1/N}\) outside the disk. Letting \(N\to\infty\) gives an attained global maximum of \(|r|\), so \(r\) is constant on the curve. The \(t\) coordinate then varies, and the one-variable identity theorem makes the entire meridian at that radius nodal, including its axial point \(t=1\). The curve argument uses local parametrization of analytic branches and the identity principle on irreducible components. [Detailed analytic-curve argument](ball-nodal-rigidity.md#rigidity-of-a-closed-complex-curve)

## From meridians to the whole wall

Away from the axis and center, the regular points of the azimuth on the wall are dense. If its differential vanished on an open wall patch, the azimuth would be constant on a connected subpatch. This would give an open patch in a real meridian plane on which \(U=0\). The real continuation restricted to that plane minus zero is analytic, so it would vanish along the plane to infinity, contrary to the unit incident modulus and decaying scattered wave.

At any regular azimuth point, intersection with its meridian plane yields a smooth real wall arc. Its image gives distinct common zeros accumulating in the \((r,t)\) chart. The common-zero set of \(U_e,U_e^\#\) has analytic dimension at most one since \(U_e\) is nonzero at sufficiently large real radius. Local irreducible decomposition places any such accumulation point on a closed analytic curve component. Its radius therefore belongs to the positive zero set of the fixed axial trace \(r\mapsto U(r,d)\), which is discrete because that trace is analytic and nonzero for sufficiently large \(r\).

The off-axis regular points are dense on the wall. Continuity places every positive wall radius in the same axial zero set. Each connected wall component then has a connected radius image contained in that discrete set together with zero, so its radius is constant and positive. Its inclusion into the resulting sphere is open by equal dimensions and closed by compactness. Hence each component equals a concentric sphere.

There can be only one such radius. On any two distinct positive nodal spheres, the zonal channels of degrees zero and one would both vanish at both radii. Each channel has nonzero regular incident coefficient and an outgoing Hankel contribution, hence is a nonzero combination of \(j_\ell\) and \(y_\ell\). Vanishing at two radii forces the corresponding radial determinant to vanish. The first two determinants cannot both vanish at distinct nonzero radii. With this single spherical boundary, the interior and exterior of the sphere are the two complementary components. Openness, boundedness and nonemptiness identify the obstacle with the interior ball. [Complex two-determinant theorem](../InverseScattering/SphericalShell.lean) · [Radial determinant calculation](trace-witness.md#a-closed-form-witness-for-concentric-spheres)

## The ball satisfies the spectral bound

For a ball of radius \(a\) centered at the chosen \(c\), put \(b=ka\). Its degree-\(\ell\) far-field norm is
\[
 \|A_{c,\ell}\|_2
 =\frac{\sqrt{4\pi(2\ell+1)}}k
                  \left|\frac{j_\ell(b)}{h_\ell^{(1)}(b)}\right|.
\]
This follows from the Mie Dirichlet coefficient and \(\|P_\ell(d\cdot\omega)\|_2^2=4\pi/(2\ell+1)\). The Bessel series gives \(|j_\ell(b)|\le e^{b^2/6} b^\ell/(2\ell+1)!!\), and the positive Hankel square sum gives \(|h_\ell^{(1)}(b)|\ge (2\ell-1)!!\,b^{-\ell-1}\). Both double factorials are at least \(\ell!\), so the ratio has the decay in (1), with the prefactor \(\sqrt{2\ell+1}\) absorbed into the exponential constant. [Mie bounds and ball nodal rigidity](ball-nodal-rigidity.md#two-holomorphic-fields-from-one-measurement)
