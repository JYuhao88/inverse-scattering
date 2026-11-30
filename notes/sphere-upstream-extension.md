# Extending the zero-free upstream ray through \(ka=20\)

For a sound-soft ball of radius \(a\) and one unit incident plane wave, the [upstream interval certificate](sphere-upstream-certificate.md) proves \(|u^s(-rd)|<1\) at every \(r>a\) for \(6\le ka\le12\), with the ball center used as the origin. The certificate below extends the same bound to \(12\le ka\le20\). Together with the low-frequency [equatorial ray](sphere-inner.md), these results exclude every strictly enclosing smooth bounded outer obstacle with connected exterior for \(0<ka\le20\). No reflection symmetry of the outer obstacle is needed.

## The frequency Taylor enclosure

Use \(b=ka\), \(v=a/r\), and the notation \(C_b(v)\) of the previous certificate. Set \(D_b(v)=\partial_v(vC_b(v))\) and \(Q_b(v)=\operatorname{Re}(D_b(v)\overline{C_b(v)})\). The quantity \(|u^s|^2=|vC_b(v)|^2\) has derivative \(2vQ_b(v)\), and its wall value is \(1\). The aim is \(Q_b(v)>1/64\) for \(b\in[12,20]\) and \(v\in[0,1]\). It gives the margin \(1-|u^s|^2\ge(1-v^2)/64\).

Truncate after mode 53, retaining the same exact factorial tail bound for \(Q_b\) with \(20\) as the upper frequency. On a frequency cell of radius \(\delta\) centered at \(b_0\), represent the truncated \(C,D\) by \(C_0+\Delta C_1+E_C\) and \(D_0+\Delta D_1+E_D\), where \(\Delta=b-b_0\), subscripts zero denote midpoint values, and subscripts one denote frequency derivatives at the midpoint. All four coefficients in this frequency expansion are polynomials in \(v\). Calculate the midpoint polynomial \(Q_0\) and its frequency derivative \(Q_1\) **before** applying interval bounds in the frequency direction. This preserves cancellation across modes. For \(Q_0+\Delta Q_1\), take the minimum over Bernstein coefficients of the lower endpoint of \(q_{0,j}-\delta |q_{1,j}|\). Let \(\|\cdot\|\) denote the supremum norm in \(v\) and \(e_C,e_D\) bound \(\|E_C\|,\|E_D\|\). The difference between the truncated real pairing and its frequency-linear part is bounded by
\[
 \delta^2\|C_1\|\|D_1\|
 +e_C(\|D_0\|+\delta\|D_1\|)
 +e_D(\|C_0\|+\delta\|C_1\|)+e_Ce_D.
\]
The maximum modulus of Bernstein coefficients bounds all four norms, including for the complex polynomials.

## Bounds uniform in the radial variable

For mode \(\ell\), let \(P(t)\) denote its outgoing Hankel polynomial \(D_\ell(t)\) from the previous certificate, \(L=P'/P\), \(F=|P|^2\), and \(\alpha=\sqrt{\ell(\ell+1)}\). For each \(t>0\), interpret the nonnegative terms \(c_{\ell p}t^{-2p}/F(t)\) as a probability on \(p=0,\ldots,\ell\). Write \(m\) for the mean, \(V\) for the variance, and \(\varepsilon=1-1/F\). The coefficient ratio gives \(t\varepsilon\le\alpha\), as in the earlier certificate. Differentiation gives
\[
 m'=-2V/t,\qquad V'=-2\mathbb E[(p-m)^3]/t,\qquad
 L=-m/t+i(1/F-1).
\]
For the imaginary part use \(|m|\le\ell\varepsilon\), \(V\le\ell^2\varepsilon\), and \((1/F)'=2m/(tF)\). For the real part the unweighted bounds \(m\le\ell\), \(V\le\ell^2\) and \(|\mathbb E[(p-m)^3]|\le\ell^3\) suffice. Product differentiation gives
\[
\begin{aligned}
 |tL|&\le K_0=\ell+\alpha,\\
 |t^2L'|&\le K_1=\ell+2\ell^2+2\ell\alpha,\\
 |t^3L''|&\le K_2=2\ell+6\ell^2+4\ell^3+(2\ell+8\ell^2)\alpha .
\end{aligned}
\]

Set \(t=b/v\), \(H=P(t)/P(b)\), and \(T=\partial_v(vH)=H(1-tL(t))\). Since \(|H|\le1\), differentiation in \(b\) gives
\[
 |\partial_bH|\le 2K_0/b,\qquad
 |\partial_b^2H|\le(4K_0^2+2K_1)/b^2.
\]
For \(Z(t)=1-tL(t)\), use \(|Z|\le1+K_0\), \(|tZ'|\le K_0+K_1\), and \(|t^2 Z''|\le2K_1+K_2\). Applying the product rule to \(T=HZ\) bounds its first two frequency derivatives uniformly as well. These estimates extend to \(v=0\) by polynomial continuity.

In the finite sums, each mode is multiplied by \(w_\ell=(2\ell+1)(-i)^\ell j_\ell(b)\). Bounds for \(|j_\ell|,|j_\ell'|,|j_\ell''|\) enter the product rule with the bounds just given. The checker uses the Poisson bound \(|j_\ell(b)|\le b^\ell/(2\ell+1)!!\), the Legendre integral bounds \(|j_\ell|\le1,|j_\ell'|\le1/2,|j_\ell''|\le1/3\), midpoint Taylor estimates, the derivative recurrence, and the spherical Bessel equation. The resulting second derivative bounds multiplied by \(\delta^2/2\) are \(e_C,e_D\). [DLMF integral formulas](https://dlmf.nist.gov/10.54) · [DLMF derivative recurrence](https://dlmf.nist.gov/10.51.E2) · [DLMF spherical Bessel equation](https://dlmf.nist.gov/10.47.E1)

## Reproduction

The fixed partition has 1,024 frequency cells of width \(1/128\). Each accepted test covers the whole radial interval \(v\in[0,1]\). The program raises an error if any cell's lower bound fails to exceed \(1/64\). It passed all 1,024 cells, with minimum certified lower bound greater than \(0.01649\). The formulas use Arb balls for special-function and polynomial calculations and exact rationals for the partition and factorial tail. [Arb error bounds](https://fredrikj.net/math/arbpaper.pdf) · [Executable checker](../experiments/certify_sphere_upstream_extension.py)

```sh
python3 -m venv /tmp/sphere-upstream-extension
/tmp/sphere-upstream-extension/bin/python -m pip install python-flint==0.6.0
/tmp/sphere-upstream-extension/bin/python experiments/certify_sphere_upstream_extension.py
```
