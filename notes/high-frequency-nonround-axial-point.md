# A checked upstream point for two nonround obstacles

At wavenumber \(k=1\), fix any incident unit direction \(d\). Center the inner obstacle at the origin and let its smooth radial wall \(R_i(\omega)\omega\), \(\omega\in S^2\), satisfy
\[
      |R_i-30|\le10^{-9},\qquad |\nabla_{S^2}R_i|\le1.
\]
Its physical total field has \(|u_i(-35d)|>1.63\). Consequently it cannot have the same complete far field as any smooth strictly enclosing obstacle with connected exterior whose wall contains \(-35d\). For an explicit nonround pair take \(R_i(\omega)=30+10^{-9}P_2(d\cdot\omega)\) and the outer spheroid with semiaxes \(31,31,35\), its long axis along \(d\). The argument uses a separated physical point and does not require spectral information about the shell or analytic continuation of the outer wall. [Executable Arb checker](../experiments/certify_sphere_upstream_high_band.py)

## A spherical trial and its actual error

Write \(U_{30}\) for the total field of the reference radius-30 ball under the same incidence. At \(-35d\), the axial plane-wave expansion is
\[
 U_{30}(-35d)=e^{-35i}-\sum_{\ell\ge0}(2\ell+1)(-i)^\ell j_\ell(30)
                         \frac{h_\ell^{(1)}(35)}{h_\ell^{(1)}(30)} .
\]
The checker evaluates degrees through 86 in Arb. The positive inverse-power polynomial for \(r^2|h_\ell^{(1)}(r)|^2\) bounds the Hankel ratio by \(30/35\). The Poisson bound \((2\ell+1)|j_\ell(30)|\le30^\ell/(2\ell-1)!!\) bounds the omitted modes by a decreasing geometric series. The resulting directed modulus exceeds \(1.678\). [Spherical Hankel amplitudes and Poisson bound](sphere-upstream-certificate.md#uniform-bounds-for-truncation)

Use the same spherical field, continued through its sphere, as an outgoing trial for the nonround inner obstacle. On \(29.99\le r\le30.01\) the Hankel ratio and derivative satisfy
\[
 \left|\frac{h_\ell^{(1)}(r)}{h_\ell^{(1)}(30)}\right|
       \le (3000/2999)^{\ell+1},\qquad
 \left|\frac{(h_\ell^{(1)})'(r)}{h_\ell^{(1)}(r)}\right|
       \le1+\frac{\ell+1}{r}.
\]
The first inequality follows by comparison of each nonnegative squared-amplitude term at the two radii. For the second, the real logarithmic derivative is \(-(1+m)/r\) with \(m\in[0,\ell]\) the mean of the inverse-power degree in the normalized squared-amplitude polynomial. The Hankel Wronskian bounds the imaginary logarithmic derivative by one. The retained mode estimate uses \(|P_\ell|,|j_\ell|\le1\), \((3000/2999)^{87}<11/10\), and \(1+87/29.99<4\). For the omitted derivative terms multiply the Poisson majorant by \((3000/2999)^{\ell+1}(1+(\ell+1)/29.99)\). The ratios are decreasing and are below \(1/4\) from degree 87. Including the incident derivative gives \(|\partial_rU_{30}|<40000\). Hence the pointwise trial residual on the actual inner wall is at most \(40000\cdot10^{-9}\).

For the [weighted reciprocal point-error estimate](reciprocal-point-error.md#weighted-reciprocity-and-a-scalar-point-source-bound), the weight for the boundary area divided by normal support is \(W=R_{\max}+T^2/m<32\), using \(m=29,R_{\max}=31,T=1\). Here the receiver is of radius 35 and its distance from all wall sources is at least 4. The reciprocal point-source multiplier has norm
\[
    B_x^2\le\frac{32}{4\pi}
            \left(\frac{35^2}{4^4}+\frac{4\cdot31^2}{4^2}\right)<26^2 .
\]
The weighted residual norm is at most \(\sqrt{128\pi}\) times its pointwise bound, with \(\sqrt{128\pi}<21\). The physical point error is therefore below \(2\cdot26\cdot21\cdot40000\cdot10^{-9}=0.04368\). Subtracting this from the directed spherical bound proves the claimed \(1.63\) gap. At equal data, Rellich and continuation would make the inner total field agree with the zero outer Dirichlet trace at this point.

## Independent axial range for the exact sphere

The same checker also ran the existing [frequency Taylor/Bernstein enclosure](sphere-upstream-extension.md) for all 5,120 closed cells of width \(1/256\) covering \(20\le ka\le40\), retaining modes through 86. The smallest directed lower endpoint for the exact pairing \(Q_b(v)\) was greater than \(0.05299\), with \(b=ka\), \(v=a/r\), and the script asserting \(Q_b(v)>1/25\) throughout \([20,40]\times[0,1]\). The analytic remainder formula is unchanged with the new upper frequency and cutoff. Integrating \((|u^s|^2)'=2vQ_b(v)\) from \(v\) to the wall and using \(|u^s|=1\) there gives the explicit total-field bound
\[
                 |u(-rd)|\ge (1-(a/r)^2)/50,qquad r>a.
\]
Every strict smooth enclosure of the reference ball intersects this open upstream ray, so this axial certificate applies simultaneously to all such enclosures. It extends the prior prescribed upstream interval through \(ka=40\). It is independent of the specified nonround pair and does not transfer the entire-ray bound to perturbations arbitrarily close to their walls.

To run only the fast fixed-point certificate, use `--point-only` as a command-line option; omit it to run both checks.
