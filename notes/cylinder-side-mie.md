# A physical sphere separating the two cylindrical data tests

At unit wavenumber, the sound-soft ball of radius \(b=17/10\) gives a weighted cylindrical majorant below \(0.759268\) at radius \(R=12/5\). The ordinary majorant exceeds \(1.093272\) at every radius in the disk spectral range \(0<R\le j_{0,1}\). The data therefore meet the [tangential cylindrical uniqueness test](cylindrical-tangent-confinement.md). The numerical inequalities concern integrated absolute majorants.

## Physical amplitude and integral

Use the normalization \(u^s(r\omega)=e^{ir}A(\omega)/r+O(r^{-2})\). The degree-\(\ell\) outgoing coefficient in the separation of variables is \(-(2\ell+1)i^\ell j_\ell(b)/h_\ell^{(1)}(b)\). Since \(h_\ell^{(1)}(r)\sim(-i)^{\ell+1}e^{ir}/r\), the complexified axial amplitude is
\[
 A(\xi)=\sum_{\ell\ge0}a_\ell P_\ell(\xi),
 \qquad
 a_\ell=i(2\ell+1)\frac{j_\ell(b)}{h_\ell^{(1)}(b)} .
\]
For \(\chi(\xi)=1\) or \(w(\xi)=|3+5\xi|/8\), the corresponding test majorant is
\[
\begin{split}
 M_\chi(R)
 &=\frac12\int_{-1}^1\chi(\xi)|A(\xi)|
     \left|H_0^{(1)}\!\left(R\sqrt{1-\xi^2}\right)\right|\,d\xi\\
 &\quad+\frac1\pi\int_0^\infty
   \frac{\gamma K_0(R\gamma)}{\sqrt{1+\gamma^2}}
   \sum_{\pm}\chi(\xi_\pm)|A(\xi_\pm)|\,d\gamma,
 \qquad \xi_\pm=\pm\sqrt{1+\gamma^2}.
\end{split}
\]
The signed multiplier \((3+5\xi)/8\) equals one at the incident axial frequency \(\xi=1\).

## Directed bounds

The [python-flint checker](../experiments/certify_cylinder_side_mie.py) uses 128-bit Arb arithmetic, retains degrees zero through 58, and takes 4,096 whole-cell enclosures on each of the three compact integration intervals. It bounds the moduli of the kernels by evaluating at the endpoints of the argument ranges, using monotonicity from Nicholson's integral for the propagating kernel and the positive integral for \(K_0\). [Nicholson's integral](https://dlmf.nist.gov/10.9.E30) · [Integral for \(K_\nu\)](https://dlmf.nist.gov/10.32.E9)

For the omitted modes, the series for \(j_\ell\) gives \(|j_\ell(b)|\le e^{b^2/6} b^\ell/(2\ell+1)!!\), and the top inverse-power term of the positive polynomial for \(|h_\ell^{(1)}|^2\) gives \(|h_\ell^{(1)}(b)|\ge (2\ell-1)!!/b^{\ell+1}\). The Legendre integral bounds \(|P_\ell(\xi)|\le(2\max(1,|\xi|))^\ell\) on the real axis. Thus, for \(|\xi|\le29\) the absolute contribution at degree \(\ell\) is at most
\[
 b e^{b^2/6}(2\ell+1)\frac{(58b^2)^\ell}{(\ell!)^2}.
\]
From degree 59 onward the ratio is decreasing and below \(1/2\), and the full omitted amplitude is below \(5.854\times10^{-27}\). [Spherical Bessel series](https://dlmf.nist.gov/10.53.E1) · [Legendre integral](https://dlmf.nist.gov/14.12.E7)

Write \(\delta=1/2048\). On the propagating endpoints, \(|H_0^{(1)}(x)|\le4-\log x\) for \(0<x\le1\). In the logarithmic series for \(Y_0\), the sum with harmonic-number coefficients is bounded in modulus by \(u e^u<1\), with \(u=x^2/4\), and \(|J_0(x)|\le1\). Also \(x=R\sqrt{1-\xi^2}\ge\sqrt{1-|\xi|}\) on these cells. Therefore the two caps together contribute at most \(C_A\delta(9/2-(\log\delta)/2)\), with \(C_A=\sum_{\ell\le58}|a_\ell|+5.854\times10^{-27}\). [Logarithmic series for \(Y_0\)](https://dlmf.nist.gov/10.8.E2)

For the evanescent tails use the physical sphere layer. The spherical Wronskian gives the total outer normal derivative the coefficients \(-i i^\ell(2\ell+1)/(b^2 h_\ell^{(1)}(b))\). Their absolute sum is at most \((1+2b)e^b/b\) by the same Hankel lower bound. The layer expression for the far field then yields
\[
             |A(\xi_\pm)|\le b(1+2b)e^b e^{b\gamma}.
\]
This uses \(1/(4\pi)\) times the source integral over the sphere of area \(4\pi b^2\), with modulus of its complex Fourier factor at most \(e^{b\gamma}\). Near zero, \(K_0(R\gamma)\le2-\log\gamma\) follows by replacing \(\cosh v\) by \(e^v/2\) in its positive integral and splitting the resulting exponential integral at one. Beyond \(\gamma=28\) the bound \(K_0(R\gamma)\le\sqrt{\pi/(2R\gamma)}e^{-R\gamma}\) follows from \(\cosh v\ge1+v^2/2\). The evanescent weight is bounded by \(1+\gamma\). At \(R=12/5\) the propagating end caps, the evanescent near-zero part and the evanescent far tail have upper bounds \(0.015035\), \(3.151\times10^{-5}\), and \(5.327\times10^{-7}\), respectively.

The checker gives the directed bounds
\[
 M_w(12/5)<0.759268,\qquad
 M_1(12/5)>1.097054,\qquad M_1(241/100)>1.093272 .
\]
The last inequality uses just the positive, compactly integrated portion of the majorant. The same run proves \(J_0(12/5)>0>J_0(241/100)\). Since \(J_0'=-J_1\) and the decreasing alternating series gives \(J_1(x)\ge(x/2)(1-x^2/8)>0\) for \(0<x\le12/5\), the first root lies strictly between the two radii. Monotonicity in \(R\) therefore proves the claimed failure of the ordinary absolute majorant throughout the disk spectral range.
