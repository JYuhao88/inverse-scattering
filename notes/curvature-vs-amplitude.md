# A physical comparison of the farthest-wall curvature and amplitude tests

For a smooth sound-soft realization of one plane-wave far field, the [farthest-wall equation](farthest-wall-curvature.md) at a farthest point \(r\omega\) gives, with \(\mu=d\cdot\omega\),
\[
 B+\eta a=-e^{i\lambda r}(J+\eta F_r),\qquad
 F=r e^{-ikr}u^s(r\omega),\quad J=F_{rr}+2ikF_r,
\]
where \(\eta\ge0\), \(\lambda=k(1-\mu)\), \(a=1-i\lambda r\), and \(B=k^2r(1-\mu^2)+2ik\mu\). The equality \(\operatorname{Re}(B\bar a)=k^2r(1-\mu)^2\ge0\) yields the direction-resolved necessary bound
\[
 1 \le \frac{|F_r|^2}{|a|^2}+\frac{|J|^2}{|B|^2}.
\]
Indeed \(|B+\eta a|^2\ge |B|^2+\eta^2|a|^2\), while \((|J|+\eta |F_r|)^2\) is at most the product of that same lower bound and the displayed sum, by Cauchy–Schwarz. The denominators are nonzero for \(k,r>0\). The outgoing Helmholtz equation gives \(J=-r^{-2}\Delta_{S^2}F\), so the test uses a first radial derivative and a spherical multiplier.

## A point where exact modulus is compatible and curvature excludes

Take the actual scattered field of the centered sound-soft ball of radius \(b=20\), with \(k=1\) and unit plane-wave incidence. On its downstream axis \(\mu=1\), an Arb calculation certifies
\[
 |u^s(31.5d)|>1,\qquad |u^s(31.6d)|<1.
\]
There is consequently some \(r_*\in(31.5,31.6)\) with \(|u^s(r_*d)|=1\), exactly the modulus required for Dirichlet cancellation. Throughout this whole interval the certificate gives \(|F_r|<1/2\) and \(|J|<4/5\). Here \(|a|=1\) and \(|B|=2\), so the curvature sum is less than \(41/100\). The point \(r_*d\) cannot be a farthest wall point of a smooth sound-soft obstacle with this same far field, since Rellich identifies fields on its outward ray past \(r_*\). This compares pointwise necessary tests. A containing-ball consequence would require estimates for all candidate farthest directions and larger radii.

## Reproducing the bounds

The certificate sums the first 121 terms of the separated ball series and evaluates the resulting polynomials in \(1/r\) on 1,000 closed cells covering \([63/2,158/5]\). At the axial point, \(P_\ell(1)=1\). For the individual degree-\(\ell\) term of \(F\) the exact expression is
\[
  -b(2\ell+1)i^\ell j_\ell(b)e^{-ib}
  \frac{q_\ell(r)}{q_\ell(b)},
  \qquad q_\ell(s)=\sum_{p=0}^\ell c_{\ell,p}(i/s)^p,qquad
  c_{\ell,p}=\frac{(\ell+p)!}{2^pp!(\ell-p)!}.
\]
Its contributions to \(F_r\) and \(J\) use \(q_\ell'(r)\) and \(\ell(\ell+1)q_\ell(r)/r^2\), respectively, in place of the numerator. [Ball Mie normalization](outer-sphere-continuation.md#the-ball-field-on-the-complex-radius-cover) · [Hankel coefficients and modulus formulas](https://dlmf.nist.gov/10.49) · [Spherical Bessel series](https://dlmf.nist.gov/10.53.E1)

For \(r\ge b\), the positive squared-modulus polynomial for \(q_\ell(b)\) gives \(|q_\ell(b)|\ge c_{\ell,\ell}b^{-\ell}\). The coefficient bound \(c_{\ell,\ell-p}/c_{\ell,\ell}\le1/p!\) gives \(\sum_j c_{\ell,j}r^{-j}\le e^b c_{\ell,\ell}b^{-\ell}\). Hence dividing this sum by \(|q_\ell(b)|\) costs at most \(e^b\), and the derivative sum costs at most \((\ell/r)e^b\). Using \(|j_\ell(b)|\le e^{b^2/6}b^\ell/(2\ell+1)!!\), each of the three omitted series is majorized termwise by
\[
 W_\ell=b e^{b+b^2/6}(2\ell+1)(\ell+1)^2
                  \frac{b^\ell}{(2\ell+1)!!}.
\]
For \(\ell\ge121\), \(W_{\ell+1}/W_\ell=b(\ell+2)^2/[(2\ell+1)(\ell+1)^2]\) decreases and is less than \(1/2\). The summed tail is bounded by \(2W_{121}<6.3\times10^{-36}\) for every certified quantity. Run the certificate with Python and `python-flint`. [Interval certificate](../experiments/certify_curvature_vs_amplitude.py)
