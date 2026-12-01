# An open family separating the cylindrical data tests

Let \(D_h\) be the bounded region enclosed by the normal graph \(y_h(\omega)=(17/10+h(\omega))\omega\), \(\omega\in S^2\). For every \(0<\alpha<1\) there is a \(C^{1,\alpha}\) neighborhood of \(h=0\) and a positive frequency interval about \(k=1\) with the following property. For every smooth wall in this neighborhood, each frequency in the interval, and **any one incident direction**, the complete far field passes the tangential cylindrical uniqueness test. Its ordinary absolute cylindrical majorant exceeds one at every radius allowed by the disk spectral test. The comparison class is all bounded smooth regular-open obstacles with connected exterior. The neighborhood contains nonspherical walls, including walls without axial or mirror symmetry. The result uses the two strict bounds for the reference sphere, with the neighborhood obtained from continuity. [Tangential cylindrical test](cylindrical-tangent-confinement.md) · [Certified sphere bounds](cylinder-side-mie.md)

## A summable estimate for moving physical sources

Use the incident direction as the \(z\)-axis. Write \(T\) for a fixed test cylinder radius and \(r_0<T\) for a fixed upper bound on the transverse source radius, valid for all graphs in a sufficiently small neighborhood. Let
\[
  A_{h,k}(\omega)=\frac{1}{4\pi}\int_{S^2}
         e^{-ik\omega\cdot y_h(v)}\,F_{h,k}(v)\,dS_v ,
\]
where \(F_{h,k}\) is the pulled-back physical single-layer density \(-\partial_{\nu_h}u_{h,k}\) multiplied by the surface Jacobian. The formula holds on the complex unit quadric by continuation of the compact source integral. The pulled-back exterior Dirichlet-to-Neumann map is continuous in \((h,k)\) in the operator topology from \(C^{1,\alpha}\) to \(C^{0,\alpha}\). The incident boundary trace, its normal derivative, and the surface Jacobian are continuous in their respective boundary norms. It follows that \(F_{h,k}\) is continuous in \(L^1(S^2)\) and has locally bounded \(L^1\) norm. This compares densities on the fixed parameter sphere while the source points move. [Dalla Riva, Luzzini and Musolino, Theorem 4.3 and Corollary 4.4](https://arxiv.org/abs/2110.05393)

For a source with cylindrical coordinates \((r,\theta_y,z_y)\), the azimuthal source coefficient in the definition of \(A_m(\xi)\) has modulus \(|J_m(\beta r)|\), since the axial phase \(e^{-i\xi z_y}\) has unit modulus. Here \(\beta=\sqrt{k^2-\xi^2}\) on the outgoing branch. This follows from the plane-wave Fourier expansion. Its phase and value are continuous in the actual source point by their original angular integral, including on the axis. Thus each product \(A_m(\xi)H_m^{(1)}(\beta T)\) varies continuously away from grazing, including jointly in the separately parametrized propagating and evanescent regions below.

On the propagating region put \(\xi=k\eta\), \(-1<\eta<1\), so \(\beta=k\sqrt{1-\eta^2}\). Graf's formula identifies
\[
 J_m(\beta r)H_m^{(1)}(\beta T)
 \quad\text{as the \(m\)-th Fourier coefficient of}\quad
 H_0^{(1)}\!\left(\beta\sqrt{T^2+r^2-2Tr\cos\phi}\right).
\]
Choose \(\sigma>0\) with \(2Tr_0(\cosh\sigma-1)<(T-r_0)^2/2\). On the closed strip \(|\operatorname{Im}\phi|\le\sigma\), the radicand has real part at least \((T-r_0)^2/2\) and bounded modulus, uniformly over \(0\le r\le r_0\). Its principal square root stays in a compact subset of the right half-plane. On every compact positive \(k\)-interval the small-argument logarithmic series for \(H_0^{(1)}\), together with continuity away from zero, bounds the strip supremum of the kernel by \(C(1+|\log\beta|)\). Shift the periodic Fourier contour by \(-i\sigma\) for \(m>0\) and \(+i\sigma\) for \(m<0\). This gives the uniform majorant
\[
 |J_m(\beta r)H_m^{(1)}(\beta T)|
 \le C e^{-\sigma |m|}(1+|\log\beta|).
\]
It is summable in \(m\) and integrable in \(\eta\) since \(\log(1-\eta^2)\) is integrable on this interval. The change of variables contributes only the bounded factor \(k\). [Graf's formula](https://dlmf.nist.gov/10.23.E7) · [Logarithmic series for \(Y_0\)](https://dlmf.nist.gov/10.8.E2)

On the evanescent region put \(\xi=\pm\sqrt{k^2+\gamma^2}\), \(\gamma>0\), and \(\beta=i\gamma\). The radial product in absolute value is \((2/\pi)I_{|m|}(\gamma r)K_{|m|}(\gamma T)\). The coefficients of the power series for \(I_{|m|}\) are nonnegative, and at zero angular separation the positive modified addition formula gives
\[
 \sum_{m\in\mathbb Z} I_{|m|}(\gamma r_0)K_{|m|}(\gamma T)
       = K_0(\gamma(T-r_0)).
\]
Consequently each absolute spectral integrand is dominated, up to a uniform constant, by
\[
 (1+\gamma) I_{|m|}(\gamma r_0)K_{|m|}(\gamma T).
\]
This covers both weights \(1\) and \(|3+5\xi/k|/8\), since \(k\) is bounded away from zero, and the Jacobian \(\gamma/\sqrt{k^2+\gamma^2}\le1\). The sum of the envelope is integrable in \(\gamma\), using the logarithmic singularity at zero and exponential decay at infinity over the fixed positive gap \(T-r_0\). [Modified addition formula, order zero and the minus sign](https://dlmf.nist.gov/10.44.E3) · [Hankel to \(K_\nu\) conversion](https://dlmf.nist.gov/10.27.E8) · [Integral for \(K_\nu\)](https://dlmf.nist.gov/10.32.E9)

These estimates allow dominated convergence for the full azimuthal sum and axial integral. In particular each of the two majorants is jointly continuous in \((h,k)\) at any fixed \(T>r_0\). Continuity here includes the evanescent portion and does not follow just from continuity on the real observation sphere.

## Applying both strict margins

Take \(T=12/5\) for the weight \(|3+5\xi/k|/8\), whose signed multiplier at the incident frequency \(\xi=k\) equals one. Take \(T_+=241/100\) for the ordinary weight. The sphere calculation gives a value below one at \(T\) for the weighted test and above one at \(T_+\) for the ordinary test. Both inequalities persist in some common neighborhood of \((0,1)\). As \(12/5<j_{0,1}<241/100\), the neighborhood can be shrunk so that \(kT<j_{0,1}<kT_+\). The weighted condition then confines every realization and gives uniqueness by the cylinder gap. Since the ordinary majorant is nonincreasing in the radius, it stays above one throughout \(0<R\le j_{0,1}/k\), allowing the value \(+\infty\) where the majorant diverges. Finally choose the graph neighborhood to be a ball in a rotation-invariant \(C^{1,\alpha}\) norm on \(S^2\). Rotating any chosen incidence to the positive \(z\)-axis preserves that neighborhood and both conclusions. This argument supplies an open family and does not compute its neighborhood radius. [Certified margins and radial comparison](cylinder-side-mie.md)
