# The two-channel path test on long concentric shells

Fix \(k>0\), an inner sphere of radius \(a>0\), and either axial standing incident measure \(f\) (cosine or sine). Keep the correction \(h=\mathcal C S_a f-f\) from the inner sphere fixed. On the concentric interpolation from \(a\) to \(b\), the length and work of the [two-channel pencil](standing-path-pencil.md) satisfy
\[
  L(\mu)^2 \ge C\,kb\,W(\mu),\qquad \mu=\alpha f+\beta h ,
\]
for all sufficiently large \(b\), with \(C>0\) independent of the complex coefficients \(\alpha,\beta\) and of \(b\). Consequently every weight \(p\) in that pencil eventually gives a positive definite \(D_p-2\pi W\), although the endpoint far fields differ in each standing sector.

Use \(x=ks\) for the sphere of radius \(s\), and put \(x_0=ka\), \(B=kb\). The degree-\(l\) rate in the \(x\) variable is \(r_l(x)=2/P_l(x)\), with \(0<r_l\le2\) and
\[
 P_l(x)=\sum_{j=0}^{l}
    \frac{(2j)!(l+j)!}{4^j(j!)^2(l-j)!}\,x^{-2j}.
\]
On the surviving parity the squared norm of the degree-\(l\) component \(f_l\) is \(w_l=(2l+1)/(4\pi)\). Since \(\mathcal C f=f\) and \(\mathcal C\) preserves degree, \(h_l=c_l f_l\), where \(c_l=\overline{S_l(a)}-1\) and \(S_l(a)\) is the degree-\(l\) scattering eigenvalue at radius \(a\). Then
\[
 \begin{split}
 E(x)&=\sum_l w_l r_l(x)|\alpha+\beta c_l|^2,\qquad
 K(x)=\sum_l w_l r_l(x)^2|\alpha+\beta c_l|^2,\\
 W(\mu)&=\int_{x_0}^B E(x)\,dx,\qquad
 L(\mu)=\int_{x_0}^B\sqrt{K(x)}\,dx.
 \end{split}
\]
The sums run over the chosen parity. The factorial tail below makes the atom sums convergent uniformly on compact \(x\)-intervals. This normalization uses the dimensionless work of the pencil. [Sphere diagonalization and work normalization](scattering-path-spheres.md#exact-operator-actions) · [NIST, squared spherical Bessel functions](https://dlmf.nist.gov/10.49.iv) · [NIST, spherical Bessel Wronskian](https://dlmf.nist.gov/10.50.E1)

The factor \((2j)!/(4^j(j!)^2)\) is at most one, and the other factorial ratio is at most \((2l)^{2j}\) for \(l\ge1\). Thus \(P_l(x)\le4/3\) for \(l\le x/4\) by the geometric series, so \(r_l(x)\ge3/2\) there. The \(l=0\) case is immediate. The highest coefficient is \(((2l-1)!!)^2\ge(l!)^2\), giving \(r_l(x)\le 2(ex/l)^{2l}\) for \(l\ge1\) from \(l!\ge(l/e)^l\). Hence \(r_l(x)\le2\cdot4^{-l}\) for \(l\ge2ex\). Splitting the sum at \(2ex\), and using \(\sum_l w_l|c_l|^2=\|h\|_2^2<\infty\), gives
\[
 E(x)\le C_1\big((1+x)^2|\alpha|^2+|\beta|^2\big).
\]

For the lower bound on \(K\), \(h\) is nonzero in each parity. A bounded ball's wall cannot be contained in the nodal planes of either standing wave. A zero scattered far field would imply exactly that by Rellich. Since \(\|h\|_2<\infty\) and \(w_l\ge1/(4\pi)\), \(c_l\to0\) on the surviving degrees. Thus there are two fixed degrees with distinct \(c_l\). Their contribution to \(K(x)\) is at least \(c_0(|\alpha|^2+|\beta|^2)\) for some \(c_0>0\) independent of \(x\ge x_0\), by injectivity of the two coefficient observations and the positive lower bound \(r_l(x)\ge r_l(x_0)\) at each fixed degree.

On the other hand, summing only \(l\le x/4\) and using \(|u+v|^2\ge |u|^2/2-|v|^2\) gives
\[
 K(x)\ \ge\ (3/2)^2
  \left(\tfrac12|\alpha|^2\sum_{l\le x/4} w_l-|\beta|^2\|h\|_2^2\right)
 \ \ge\ c_1x^2|\alpha|^2-C_2|\beta|^2
\]
for all sufficiently large \(x\), since either parity has \(\sum_{l\le x/4}w_l\gtrsim x^2\). Taking a convex combination of the two lower bounds with small positive weight on this second bound gives \(K(x)\ge c_2(x^2|\alpha|^2+|\beta|^2)\). Integrate \(\sqrt K\) over \([B/2,B]\) and \(E\) over \([x_0,B]\). For large \(B\) these yield
\[
 L(\mu)^2\ge c_3 B^2(B^2|\alpha|^2+|\beta|^2),\qquad
 W(\mu)\le C_3 B(B^2|\alpha|^2+|\beta|^2).
\]
Every nonzero channel has \(W(\mu)>0\) by the positive degree rates. Since \(D_p(\mu)\ge L(\mu)^2\) for each admissible \(p\), every pencil passes strictly as soon as \(CB>2\pi\).

For any fixed \(b>a\), the large-degree bound also gives \(0<\int_{x_0}^B r_l(x)\,dx<2\pi\) at sufficiently large degrees of either parity. As this integral is the magnitude of the phase advance of the scattering eigenvalue, those eigenvalues differ at the endpoints. The standing atom has nonzero coefficients at such degrees, so its full far field differs as well.

The same limitation holds for any **fixed** finite-dimensional space of regular angular densities in \(L^2(S^2)\) adjoined to one standing atom, with the squared norm of the regular component replacing \(|\beta|^2\). The projection onto all harmonics up to some fixed degree is injective on that finite-dimensional sum because the decreasing kernels of these projections have trivial intersection. It supplies the first speed bound, while the \(L^2\) norm of the regular component controls the other estimates. This argument covers the concentric interpolation and fixed channels. It does not address nonconcentric paths or channel spaces that change with the outer radius.
