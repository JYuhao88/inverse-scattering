# Quartic cylindrical data majorant beyond all affine weights

At wavenumber \(k=1\), let \(A\) be the actual axial traveling-wave far field of the sound-soft ball of radius \(43/20\). For a weight \(Q(\xi)\), write \(M_{|Q|}(T)\) for the [cylindrical absolute majorant](cylinder-side-mie.md#physical-amplitude-and-integral), with test cylinder radius \(T\). There is a strict separation
\[
\begin{aligned}
 M_{|P|}(12/5)&<0.931921,\\
 \inf_{a+b=1} M_{|a+b\xi|}(T)&>1.048696
     &&(0<T\le j_{0,1}),
\end{aligned}
\]
for the normalized quartic
\[
       P(1+x)=1+\frac{578132x-462494x^2-161175x^3+48302x^4}{10^6}.
\]
The lower estimate holds for real or complex affine coefficients. The quartic inequality is a data certificate against a wall whose farthest radial contact has vertical trace vanishing through the fourth derivative. For example it excludes a smooth wall with \(\rho=R-O((z-z_0)^6)\) locally at a radial maximum \(R>12/5\). Indeed the zero on the graph forces the same vanishing order for the vertical restriction \(U(R,z)\). The ordinary second-order contact need only have value and first derivative zero. The example separates the two spectral majorant tests and does not turn the quartic inequality by itself into an exclusion of such ordinary contacts. [Radial-contact order](cylindrical-contact-order.md)

## Certified upper bound

The [Arb checker](../experiments/certify_cylinder_polynomial_mie.py) uses the same Mie normalization as the [affine sphere certificate](cylinder-side-mie.md) and retains degrees through 120. The uniform degree tail is below \(6.215\times10^{-27}\) for \(|\xi|\le129\), by the factorial majorant with the new sphere radius and the evanescent cutoff \(\gamma=128\). It encloses the propagating integral on the full cells in \([-1+\delta,1-\delta]\), with \(\delta=1/8192\). The evanescent variable is \(\gamma=\sqrt{\xi^2-1}\); the checker integrates over whole cells on \([\delta,4]\), \([4,16]\), and \([16,128]\), using the explicit upper bound \(K_0(x)\le\sqrt{\pi/(2x)}e^{-x}\) on the last two ranges. At each grazing endpoint the logarithmic bounds from the affine certificate are multiplied by a whole-cap bound on \(|P|\).

For \(\gamma\ge128\), the physical layer amplitude satisfies \(|A(\pm\sqrt{1+\gamma^2})|\le b(1+2b)e^{b(1+\gamma)}\), where \(b=43/20\). The polynomial is bounded by \(C_P(\gamma+2)^4\) for \(C_P\) the sum of the absolute coefficients in \(x\). Combining these with the exponential bound for \(K_0\) gives an elementary upper integral of a degree-four polynomial times \(e^{-(T-b)\gamma}\). At \(T=12/5\) this omitted far integral is below \(0.000165\). All terms are enclosed in 128-bit intervals, and the final upper bound is asserted against the stated rational threshold.

## One certificate for every affine weight

At \(T_+=241/100\) use only disjoint compact intervals of the axial spectral variable \(\xi\), including both evanescent branches. Each cell \(I\) is centered at a rational \(x_I\). Let \(m_I\) be its length times the nonnegative directed lower bound on its physical spectral density. This is an exact rational number. For an affine multiplier \(1+s(\xi-1)\) and real \(s\), Jensen's inequality for the uniform probability measure on the cell gives
\[
       M_{|1+s(\xi-1)|}(T_+)
        \ \ge\ \sum_I m_I |1+s(x_I-1)|.
\]
For \(d_I=x_I-1\ne0\), the right side is a sum of weighted absolute deviations from \(-1/d_I\), with weights \(m_I|d_I|\). Its minimum is attained at a weighted median, which the checker finds and evaluates using exact rational arithmetic. The resulting lower bound exceeds \(1.048696\). If \(s\) is complex, the modulus is pointwise at least that obtained with \(\operatorname{Re}s\), so the same lower bound applies. The already certified bracket \(12/5<j_{0,1}<241/100\) and radial kernel monotonicity extend it to the entire disk spectral range. [First-root bracket](cylinder-side-mie.md#directed-bounds) · [Radial Hankel modulus monotonicity](https://dlmf.nist.gov/10.9.E30)

## Uniform mixed derivatives for the same data

Write \(v=e^{-iz}u^s\). The [derivative checker](../experiments/certify_cylinder_mie_derivatives.py) gives the following bounds simultaneously for real \(z\) and \(\rho\ge12/5\):
\[
      |v_\rho|<1.169,\qquad |v_{\rho z}|<1.003,\qquad
      |v_{\rho zz}|<1.415,\qquad |v_{\rho\rho}|<1.288 .
\]
In the propagating integrals the first radial derivative uses \(\beta|H_1^{(1)}(\beta\rho)|\), and the second is majorized by \(\beta^2(|H_0^{(1)}(\beta\rho)|+|H_2^{(1)}(\beta\rho)|)/2\). The axial derivatives add factors \(|\xi-1|\) and \(|\xi-1|^2\), since the field is demodulated. In the evanescent integrals the corresponding radial factors are \(\gamma K_1(\gamma\rho)\) and \(\gamma^2(K_0(\gamma\rho)+K_2(\gamma\rho))/2\), with the same normalization as for \(K_0\) in the field. All absolute kernel terms decrease in \(\rho\), so it suffices to integrate at \(T=12/5\). The tail bounds give absolute local differentiation and uniformity up to this testing radius. [Bessel derivative recurrences](https://dlmf.nist.gov/10.6) · [Modified Bessel derivative recurrences](https://dlmf.nist.gov/10.29) · [Nicholson's integral](https://dlmf.nist.gov/10.9.E30)

At the propagating caps put \(x=T\beta\le1\). One has \(x|H_1^{(1)}(x)|\le4\). To see this, differentiate the series \(Y_0=(2/\pi)[(log(x/2)+\gamma_E)J_0+S(x^2/4)]\), where the coefficients of \(S\) have moduli at most the harmonic numbers divided by \((m!)^2\). With \(w=x^2/4\le1/4\), the derivative of the last term with respect to \(x\) has modulus at most \((x/2)(1+w)e^w<x\), by using the bound \(H_m\le m\). Use \(|J_0|\le1\), \(|J_0'|=|J_1|\le x/2\), and \(-x^2\log x\le1/4\). The recurrence for \(H_2^{(1)}\) and \(|H_0^{(1)}|\le4-\log x\) then give \(x^2(|H_0^{(1)}|+|H_2^{(1)}|)/2\le9\). The axial factor is at most \(2\) on these caps. [Logarithmic series for \(Y_0\)](https://dlmf.nist.gov/10.8.E2)

On the evanescent near-zero interval, \(K_n(x)\le\Gamma(n)(2/x)^n\) for \(n=1,2\), using \(\cosh(ns)\le e^{ns}\) and \(\cosh s\ge e^s/2\) in its positive integral. The weighted radial derivatives are therefore bounded, with \(\gamma^2K_0(T\gamma)\le3\) from the logarithmic bound. For \(\gamma\ge4\) the checker uses
\[
      K_n(x)\le \sqrt{\frac{\pi}{2x}}\exp\!\left(-x+\frac{n^2}{2x}\right),
      \qquad n=0,1,2,
\]
obtained from \(\cosh s\ge1+s^2/2\) and the half-line Gaussian integral with factor \(\cosh(ns)\). Beyond \(\gamma=128\) use the physical-layer bound on \(|A|\) and the common polynomial multiplier bound \((\gamma+2)^3\). The exponential decay rate remains \(T-b=1/4\), and the resulting polynomial times exponential tail is integrated in closed form. The four bounds above are tested against exact rational thresholds. [Positive integral for \(K_n\)](https://dlmf.nist.gov/10.32.E9)

## Signed point test at the same equator

The physical total field at \((\rho,z)=(241/100,0)\) is approximately \(0.17623032433-0.15091266535i\). The same quartic checker independently certifies the actual point value, with
\[
             |u_i(241/100,0)|>0.232016 .
\]
It uses
\[
 u_i(R,0)=1-\sum_{\ell\ge0}(2\ell+1)i^\ell P_\ell(0)
         j_\ell(b)\frac{h_\ell^{(1)}(R)}{h_\ell^{(1)}(b)}.
\]
The finite sum retains degrees through 24. The positive polynomial in \(1/R^2\) for \(|R h_\ell^{(1)}(R)|^2\) gives \(|h_\ell^{(1)}(R)/h_\ell^{(1)}(b)|\le b/R\) for \(R\ge b\). With the factorial bound on \(j_\ell(b)\) and \(|P_\ell(0)|\le1\), the omitted term at degree \(\ell\) is bounded by \(e^{b^2/6}b^{\ell+1}/(R(2\ell-1)!!)\). From degree 25 the ratios of these bounds are below \(1/2\); the full omitted tail at the tested radius is below \(1.350\times10^{-23}\).

The derivative bound \(|v_\rho|<1.169\) gives \(|u_i(R,0)|>0.2203\) uniformly for \(R\in[12/5,241/100]\), by integration along the radius. Thus the signed point probe excludes any comparison wall passing through this equatorial annulus, regardless of its curvature. The quartic example establishes a strict separation among absolute spectral majorants. For these specific wall points, the signed data already give a certificate without derivatives of the wall. [Point and patch tests for the Neumann distance](local-neumann-trace-distance.md)

The earlier [equatorial escape ray](sphere-inner.md) already proves qualitative nonvanishing outside this inner ball throughout the equator. The finite complex sum here certifies its magnitude on the actual comparison ring. The all-affine lower bound concerns cancellation lost when absolute values are taken before integrating the spectrum.
