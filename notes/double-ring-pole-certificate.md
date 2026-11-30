# Polar disk samples at the annulus double crossing

Consider the two planar sound-soft disks of radii \(t\) and \(1\), for unit incident amplitude in direction \(d=e_z\). The [crossing checker](annulus-crossing-certificate.md) places the planar double-resonance seed in
\[
 0.62824197052014<t<0.62824197052015,\qquad
 16.9362515295228<k<16.9362515295242 .
\]
The bounds below hold on the entire closed box. They give the planar inputs for the polar observation test in the [three-dimensional receiver theorem](double-ring-polar-receivers.md).

## Normalization and bounds

For radius \(s\), define
\[
 C_s(\theta)=\sum_{n=0}^\infty (2-\mathbf 1_{n=0})
       \frac{J_n(ks)}{H_n^{(1)}(ks)}\cos(n\theta),
\]
where \(\theta\) is the observation angle measured from \(d\). Use \(\theta=0,\pi\) for the forward and backward samples. The planar physical far field, with radial convention \(e^{ikr}/\sqrt r\), is
\[
 A_s^{(2)}(\theta)=-\sqrt{\frac2{\pi k}}e^{-i\pi/4} C_s(\theta).
\]
Indeed the degree-\(n\) plane wave coefficient is \(i^nJ_n(kr)\) and its scattered radial coefficient follows by cancellation on the disk boundary. The outgoing Hankel asymptotic cancels \(i^n\). This can be carried out degree by degree by projecting the smooth far field onto angular harmonics. The convergent series below then identifies the full function by Fourier uniqueness. Equivalently, with outward disk normal trace \(g_s\), planar exterior representation with kernel \((i/4)H_0^{(1)}(k|x-y|)\) gives
\[
 -\frac12\int_{\partial B_s}e^{-ik\omega\cdot y} g_s(y)\,ds_y
       =2i C_s(\theta).
\]
This last normalization is the one obtained by dividing the three-dimensional polar wall integral of a rotation-invariant field by ring radius before taking its planar limit. [NIST DLMF 10.12.3, Jacobi–Anger formula](https://dlmf.nist.gov/10.12.E3) · [NIST DLMF 10.17.5, outgoing Hankel asymptotic](https://dlmf.nist.gov/10.17.E5)

Put \(\Delta=C_t-C_1\). Its even and odd samples at \(\theta=0\) are the corresponding partial sums \(\Delta_{\rm e}\), \(\Delta_{\rm o}\). The [Arb checker](../experiments/certify_double_ring_poles.py) verifies

| Normalized complex quantity | Enclosure of its modulus | Certified lower bound |
| --- | --- | --- |
| \(\Delta(0)\) | \(6.4887051033\pm7.51\cdot10^{-11}\) | \(6.48\) |
| \(\Delta(\pi)\) | \(0.7622007690\pm6.21\cdot10^{-11}\) | \(0.76\) |
| \(\Delta_{\rm e}\) | \(3.1639253784\pm3.26\cdot10^{-11}\) | \(3.16\) |
| \(\Delta_{\rm o}\) | \(3.3662587786\pm3.69\cdot10^{-11}\) | \(3.36\) |

For the \(2i\)-scaled normalization it also verifies the individual amplitude differences
\[
 2\bigl(|C_1(0)|-|C_t(0)|\bigr)>12,\qquad
 2\bigl(|C_1(\pi)|-|C_t(\pi)|\bigr)>1 .
\]
The enclosed centers are approximately \(12.9244893509\) and \(1.5056987722\), respectively. The coherent combinations obey
\[
 |2i(\Delta(0)+\Delta(\pi))|>12,\qquad
 |2i(\Delta(0)-\Delta(\pi))|>12 .
\]
They equal \(4|\Delta_{\rm e}|\) and \(4|\Delta_{\rm o}|\). The sine standing physical amplitude includes the unit factor \(1/i\); this does not alter any modulus comparison. In particular the signed amplitude differences imply different squared intensities in either direction.

Write \(b_{s,+}=2iC_s(0)\) and \(b_{s,-}=2iC_s(\pi)\) for the two scaled polar samples of each disk. For both signs the checker also gives
\[
       |b_{1,+}\pm b_{1,-}|^2-|b_{t,+}\pm b_{t,-}|^2>740.
\]
The enclosed centers are approximately \(749.306\) for the plus sign and \(852.894\) for the minus sign. The computations use \(16(|C_{1,\mathrm e}|^2-|C_{t,\mathrm e}|^2)\) and the corresponding odd expression. These are power differences for the two coherent parity channels.

## Certified remainder

The sums keep \(0\le n<36\). For each of the two argument intervals \(x=kt,k\), Arb checks
\[
             -Y_{36}(x)>-Y_{35}(x)>0,\qquad 0<x<17.
\]
The recurrence \(Y_{n+1}=(2n/x)Y_n-Y_{n-1}\) therefore implies \(-Y_{n+1}(x)\ge2(-Y_n(x))\) for all \(n\ge36\), by induction. The power series for \(J_n\) yields the majorant
\[
 |J_n(x)|\le B_n:=\frac{(17/2)^n}{n!}\exp\!\left(\frac{17^2}{4(n+1)}\right).
\]
Indeed \((n+j)!\ge n!(n+1)^j\), and summing the absolute terms gives the exponential. Since \(B_{n+1}/B_n<1/3\) for \(n\ge36\), the bound for the \(n\)-th omitted ratio decreases at least geometrically with factor \(1/6\), using \(|H_n^{(1)}|\ge|Y_n|\). The combined error from both tails is below \(1.3\cdot10^{-14}\), including the factor two in each angular term. [NIST DLMF 10.2.2, Bessel series](https://dlmf.nist.gov/10.2.E2) · [NIST DLMF 10.6.1, order recurrence](https://dlmf.nist.gov/10.6.E1)

The checker evaluates finite sums at the rational midpoint arguments and bounds their variation throughout each argument interval using
\[
 \left|\frac{d}{dx}\frac{J_n(x)}{H_n^{(1)}(x)}\right|
     =\frac{2}{\pi x\big(J_n(x)^2+Y_n(x)^2\big)} .
\]
This follows by the real-argument Wronskian. The checker encloses the positive denominator on the whole interval for each \(n<36\). Combined finite-sum variation plus the two infinite tails is less than \(3\cdot10^{-11}\) in the unscaled normalization, independently of angle. Arb also encloses the midpoint rounding in the printed balls. [NIST DLMF 10.5.2, Bessel Wronskian](https://dlmf.nist.gov/10.5.E2)

Run with Python and python-flint from the repository root.

~~~sh
python -B experiments/certify_double_ring_poles.py
~~~

The planar sample bounds are certified for the full crossing box. Their application to finite tuned rings uses convergence of the physical normal traces and the polar layer formula.
