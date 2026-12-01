# The inner quartic is identified by one axial wave at six

Let \(D\) be the actual inner quartic at parameter \(c=1\). Its positive radial graph is given by
\[
 r^2+z+r=1,\qquad r=|x|,\quad z=x\cdot e_3.
\]
At \(k=6\), **either one of the two axial traveling plane waves determines \(D\)** among all bounded connected smooth sound-soft obstacles with connected exteriors. The comparison may be placed arbitrarily, including a crossing or touching configuration. The reference is the unchanged real-analytic, nonspherical quartic. The argument combines a certified real exterior barrier with two strict spectral inequalities and uses neither the prescribed outer quartic nor a comparison symmetry. [Earlier test for the prescribed two walls](quartic-physical-gap-at-six.md)

The axial tips have heights \(-1\) and \(\sqrt2-1\). A sphere of revolution with those tips has squared section radius \(\sqrt2-1>2/5\) at \(z=0\), whereas this quartic has squared section radius \((3-\sqrt5)/2<2/5\) there.

## Shifted balls and the two spectral bounds

Take \(b=-e_3/3\), \(a=2/3\), and \(\beta=187/250\). The radius on the wall ranges over \([\sqrt2-1,1]\) by the positive quadratic root of \(r^2+(1+\omega_3)r-1=0\). The wall equation gives
\[
 |x-b|^2=r^2+\frac23 z+\frac19=\frac{(r-1)^2}{3}+\frac49.
\]
Hence \(B_a(b)\subset D\) and \(\overline D\subset B_\beta(b)\), since \(b\in D\) and \(4/9+(2-\sqrt2)^2/3<\beta^2\). The first eigenvalue on \(B_1(b)\setminus\overline D\) is at least \(\pi^2/(1-a)^2=9\pi^2>36\). For the larger spherical shell with radii \(a,1\), this lower bound follows on smooth compact tests by writing \(w(r,\omega)=r v(b+r\omega)\) in polar coordinates. Integration by parts identifies \(\int r^2|\partial_r v|^2\,dr=\int|\partial_r w|^2\,dr\), and the two fixed radial endpoints give the interval Dirichlet inequality. Drop the angular energy, then pass by density and domain monotonicity. [Weighted interval inequality in Lean](../InverseScattering/RadialCollarPoincare.lean)

The second Dirichlet eigenvalue of \(B_\beta(b)\), counted with **full** multiplicity, exceeds \(36\). With \(t=6\beta=561/125\), the checker proves
\[
 \pi<t<\tfrac32\pi,\qquad t<2\pi,\qquad \sin t-t\cos t>0.
\]
The numerator of \(j_1(s)=(\sin s-s\cos s)/s^2\) increases on \((0,\pi)\) and decreases on \((\pi,3\pi/2)\), since its derivative is \(s\sin s\). It stays positive up to \(t\). Therefore the degree-one ground eigenvalue exceeds \(36\), and so do all degrees \(\ell\ge1\) by comparison of the one-dimensional Dirichlet potentials \(\ell(\ell+1)/r^2\) after multiplication of the regular radial function by \(r\). The next radial degree-zero root is \(2\pi>t\). This leaves at most one eigenvalue at or below \(36\). Domain monotonicity gives \(\lambda_2(D)>36\). [Spherical Bessel formulas](https://dlmf.nist.gov/10.49.i)

## Uniform field bounds on the sphere and a whole ray

For \(\sigma\in\{1,-1\}\), write \(u_\sigma=e^{6i\sigma z}+s_\sigma\) for the physical total field. The [Arb checker](../experiments/certify_quartic_inner_uniqueness.py) verifies these strict, rounded bounds on the entire indicated sets.

| Incidence sign | Total modulus on the sphere exceeds | Scattered modulus on the ray is below |
|---|---:|---:|
| \(+1\) | \(0.111\) | \(0.517\) |
| \(-1\) | \(0.137\) | \(0.579\) |

The trial \(T=\sum_{\ell=0}^{36}a_\ell h_\ell^{(1)}(6r)P_\ell(z/r)\) uses a SciPy fit only to propose coefficients. The verifier treats the resulting binary64 numbers as exact dyadics. The shared quartic wall residual check gives an upper bound \(m\) on the flat periodic meridional RMS of \(f=(e^{6i\sigma z}+T)|_{\partial D}\) from 1,024 nodes and an analytic-strip aliasing bound. The measured fit accuracy is accepted only after this evaluation. [Quartic wall RMS enclosure](quartic-physical-gap-at-six.md#one-periodic-quadrature-for-a-parameter-box)

Every point with \(|x-b|\ge 1\) has distance at least \(\delta=1-\beta\) from the physical wall. For the error bound use the star center at the **original** origin, where the wall radius is in \((2/5,1]\) and \(|R_\theta|\le1/2\). Thus the angular area factor \(R\sqrt{R^2+R_\theta^2}\) is bounded by \(J=\sqrt5/2\), and the star support \(R^2/\sqrt{R^2+R_\theta^2}\) is bounded below by \(h=(2/5)^2/J\). These give \(J/h=125/16\). For the outgoing fundamental solution \(\Phi_x(y)\) on the source wall, direct differentiation gives
\[
 \big|(y\cdot\nabla+1-6i|y|)\Phi_x(y)\big|
 \le \frac{13+1/\delta}{4\pi\delta}.
\]
In fact \(|\nabla\Phi_x|\le(6+|x-y|^{-1})|\Phi_x|\) and \(|y|\le1\). In weighted point-source reciprocity, use \(\|f/\sqrt w\|_2\le \pi\sqrt{2J/h}\,m\), where \(w=y\cdot\nu\) and the factor follows from integration over azimuth and \(\sin\theta\le1\). The multiplier divided by \(\sqrt w\) has \(L^2\) norm at most its displayed maximum times \(\sqrt{4\pi J/h}\). The physical error bound becomes
\[
 |u_\sigma-(e^{6i\sigma z}+T)|
 \le\sqrt{2\pi}\frac{125}{16}\frac{13+1/\delta}{\delta}\,m <0.0002.
\]
This uniformly bounds the error on both the sphere and the whole ray. [Physical weighted reciprocity estimate](reciprocal-point-error.md#weighted-reciprocity-and-a-scalar-point-source-bound)

On the sphere take the meridian \(x=b+(\sin\theta,0,\cos\theta)\). The original radius satisfies \(r\ge2/3\), \(|r'|\le1\) and \(|r''|\le1+1/r\le5/2\). The signed original meridian angle \(\gamma=\arg(\cos\theta-1/3+i\sin\theta)\) has \(|\gamma'|\le3/2\) and \(|\gamma''|\le6\) by differentiating the nonvanishing complex function. The cosine coefficients of \(P_\ell(\cos\gamma)\), in exponential form, are nonnegative and sum to one, by multiplying the two binomial factors of the Legendre generating function on the unit circle. Thus the derivative in \(\gamma\) of order \(j=1,2\) is bounded by \(\ell^j\). The positive sum-of-squares formula makes \(|h_\ell^{(1)}(s)|\) nonincreasing for real \(s>0\). Set \(H_\ell=|h_\ell^{(1)}(4)|\). For \(s=6r\ge4\), \(|h_\ell'|\le F_\ell:=\ell H_\ell/4+H_{\ell+1}\) by the derivative recurrence, and \(|h_\ell''|\le G_\ell:=(1+\ell(\ell+1)/16)H_\ell+F_\ell/2\) by the radial equation. The meridional second derivative of the trial total has norm at most
\[
 42+\sum_\ell |a_\ell|\left(36G_\ell+(15+18\ell)F_\ell
          +(9\ell^2/4+6\ell)H_\ell\right).
\]
For each of 4,096 equal panels covering \([0,\pi]\), the straight chord through the endpoint trial values has modulus at least the smaller endpoint modulus minus half their distance. The second derivative bound times the panel length squared divided by eight bounds the interpolation error. This encloses all points on the sphere by axial symmetry. [Hankel sum of squares](https://dlmf.nist.gov/10.49.E18) · [Hankel derivative recurrence](https://dlmf.nist.gov/10.51.E2)

On the ray \(b-\sigma t e_3\), the original angle has cosine \(-\sigma\). Put \(s=6|x|\) and \(s_0=6+2\sigma\). The factor \(e^{-is}T\) is a degree-at-most-37 polynomial in \(s_0/s\), by the finite spherical Hankel formula. The checker evaluates its Bernstein coefficients of degree 80 on \([0,1]\). Their largest modulus bounds the polynomial on the full interval, because the Bernstein basis is nonnegative there and sums to one. The point error makes this an enclosure of the actual scattered field. In particular the total field is nonzero everywhere on the ray since the plane wave has unit modulus. [Finite spherical Hankel formula](https://dlmf.nist.gov/10.49.E6)

## Arbitrary comparison and robustness

The [exterior collar theorem](exterior-collar-barrier.md) now confines every matching smooth connected comparison \(C\) to \(D\). Its hypotheses are the nonzero sphere joined to infinity by the certified ray and the first spectral gap of the bounded collar. The theorem uses equality on the unbounded common exterior and also excludes a disjoint comparison wholly outside the barrier sphere. If \(C\subsetneq D\), choose a nonempty component of \(D\setminus\overline C\). The two real quadratures of the physical total field of \(C\) are independent Dirichlet eigenfunctions at \(36\) on that component. The boundary value on the exposed reference part follows from Rellich, and the other part lies on \(\partial C\). Value truncation gives the Sobolev zero trace even if the chamber boundary is irregular. Independence follows by unique continuation on the physical exterior of \(C\) and the two independent incident phases at infinity. Zero extension supplies two independent trials of Rayleigh quotient \(36\) throughout their span in \(D\), contradicting \(\lambda_2(D)>36\). [Chamber zero-trace and phase independence](traveling-chamber-scattered-mass.md)

The same conclusions hold in a sufficiently small \(C^{2,\alpha}\) neighborhood of the reference positive radial graph, for any fixed \(0<\alpha<1\), with \(k\) sufficiently near six and \(d\) sufficiently near either axial direction. The shapes in this neighborhood may lose all axial symmetry. The circumball bound is strict, and the smaller inball \(B_{13/20}(b)\) persists, giving the two spectral inequalities with the new \(k^2\) on a small common neighborhood. On the fixed sphere and a finite segment of the same upstream ray the strict field margins persist by continuity of the exterior solution on separated compact observation sets. On the remaining infinite ray a uniform \(O(|x|^{-1})\) layer bound follows from the uniform positive star support about the original origin and the star-combined estimate for the physical Neumann density. The continuity argument gives existence of a neighborhood. The numerical certificate itself checks only the center experiment for each sign. [Shape and field continuity](https://arxiv.org/abs/2110.05393) · [Star-combined uniform bound, Theorem 1.1 and equation (1.18)](https://people.bath.ac.uk/eas25/papers/scom.pdf)

## Reproduction

```sh
python3 experiments/run_remote.py python experiments/certify_quartic_inner_uniqueness.py
```

The checker uses NumPy, SciPy and python-flint with 256-bit Arb precision in the verification. [DevCloud log](../experiments/devcloud/20261201T173846Z-2e11b267/run.log) · [Exit status](../experiments/devcloud/20261201T173846Z-2e11b267/exit-code)
