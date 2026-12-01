# An impedance-cavity test with a blind spherical channel

At unit wavenumber consider the measured total field \(U_a\) of the ball of radius \(a=1\) under a traveling plane wave. The trial ball has radius \(b=1+\pi\). Truncate its exterior at radius \(R=5\), and use the homogeneous impedance condition \((\partial_r-i)y=0\) for the correction there. The degree-zero spherical channel has **zero** cavity correction. The degree-one Legendre coefficient of the correction has modulus greater than \(0.3471\) at \(r=19/4\).

## The cavity solve and a contraction bound

More generally let \(H_{\rm imp}=-\Delta\) on the truncated exterior with zero Dirichlet data on the obstacle and \((\partial_\nu-ik)y=0\) on the truncating sphere. Choose a smooth cutoff that vanishes near the obstacle and equals one on a collar of the sphere, on which the measured total field is available. For \(w=\chi U_{\rm meas}\), the solve
\[
            (H_{\rm imp}-k^2)y=(\Delta+k^2)w
\]
makes \(u=w+y\) homogeneous Helmholtz with zero obstacle trace. The data are realized if and only if \(y\) vanishes on a nonempty open ball in the connected collar where \(\chi=1\). In one direction the actual total and measured total coincide in the collar by Rellich. Their difference from \(w\) satisfies the same cavity problem. In the other direction unique continuation propagates the collar vanishing, after which \(u\) glues to \(U_{\rm meas}\) and gives the actual physical solution by outgoing exterior uniqueness.

The real form of \(H_{\rm imp}\) is nonnegative: on its domain \(\operatorname{Re}\langle H_{\rm imp}y,y\rangle=\|\nabla y\|_2^2\). The shifted inverse \(K=(H_{\rm imp}+k^2)^{-1}\) exists by the coercive variational form. The homogeneous problem at \(k^2\) is unique by imaginary Green flux, which makes the outer trace zero and hence its normal derivative zero. Unique continuation then applies in the connected truncated exterior. Invertibility at \(k^2\) follows by Fredholm from the compact shifted inverse. In particular,
\[
 B=I-2k^2K=(H_{\rm imp}-k^2)(H_{\rm imp}+k^2)^{-1},
 \qquad \|B\|\le1.
\]
For the latter estimate subtract the squares of \(\|(H_{\rm imp}-k^2)y\|\) and \(\|(H_{\rm imp}+k^2)y\|\). Their difference is \(-4k^2\operatorname{Re}\langle H_{\rm imp}y,y\rangle\). Thus the natural normal-equation iteration can use \(E=I-B^*B\) directly. It is positive with \(\|E\|<1\), and Hilbert–Schmidt in three dimensions since \(K\) maps into \(H^2\) on the smooth bounded domain. The embedding \(H^2\hookrightarrow L^2\) is Hilbert–Schmidt, for example by extension to a box and the square summability of its Fourier weights \((1+|n|^2)^{-1}\). The two boundary conditions are on disjoint components, so standard elliptic regularity has no mixed-boundary junction here. In any validated computation an upper bound \(e_N<1\) for \(\|E^N\|_{\rm HS}\) certifies
\[
        \|B^{-1}\|\le (1-e_N^{1/N})^{-1/2}.
\]
Such an upper bound exists at finite \(N\) because \(\|E^N\|_{\rm HS}\le\|E\|^{N-1}\|E\|_{\rm HS}\). The numerical example below uses the exact radial channel instead of a discretized inverse.

## Degree one in the physical aperture

On the full annulus \(b<r<R\), the actual cavity discrepancy \(Y=u-U_a\) is homogeneous, has inner-wall value \(-U_a(b)\), and satisfies \((\partial_r-i)Y=0\) at \(R\). On the collar where \(w=U_a\), it equals the computed correction \(y\). Take \(\chi=1\) for \(r\ge9/2\).

Write \(Y_\ell(r)\) for the coefficient of \(P_\ell(\cos\theta)\) with the incidence direction as the polar axis. The measured degree-zero field \(e^{-ia}\sin(r-a)/r\) vanishes at \(b\), so \(Y_0=0\) by cavity uniqueness. For degree one, let \(h(r)=h_1^{(1)}(r)=-e^{ir}(r+i)/r^2\). The measured boundary coefficient is
\[
 U_{a,1}(b)=3i\left(j_1(b)-j_1(a)\frac{h(b)}{h(a)}\right)
           =\frac{3\pi}{a^2 b^2 h(a)} .
\]
In fact \(\sin b=-\sin a,\ \cos b=-\cos a\) at \(b=a+\pi\); the degree-one Bessel cross product reduces to \(j_1(b)y_1(a)-j_1(a)y_1(b)=(a-b)/(a^2b^2)\). [Explicit spherical Bessel functions](https://dlmf.nist.gov/10.49) · [Spherical wave normalization](cylinder-side-mie.md#physical-amplitude-and-integral)

Put \(D_1=(\partial_r-i)h(R)=e^{iR}(R+2i)/R^3\) and
\[
 c=-\frac{D_1}{\overline{D_1}-2i\overline{h(R)}},\qquad
 F(r)=h(r)+c\overline{h(r)},\qquad
 Y_1(r)=-U_{a,1}(b)\frac{F(r)}{F(b)}.
\]
The denominator in \(c\) is the impedance derivative of the incoming wave, and this choice makes the impedance derivative of \(F\) vanish at \(R\). The following complete Arb calculation uses only exact constants and balls, and gives a nonzero coefficient inside the observation collar.

```python
from flint import acb, arb, fmpq, ctx

ctx.prec = 128
i = acb(0, 1)
a, R, r = arb(1), arb(5), arb(fmpq(19, 4))
b = a + arb.pi()

def h(x):
    return -(i * x).exp() * (x + i) / x**2

D1 = (i * R).exp() * (R + 2*i) / R**3
denominator = D1.conjugate() - 2*i*h(R).conjugate()
assert abs(denominator) > 0
c = -D1 / denominator

def F(x):
    return h(x) + c * h(x).conjugate()

assert abs(F(b)) > 0
U1 = 3*arb.pi() / (a**2 * b**2 * h(a))
Y1 = -U1 * F(r) / F(b)
assert abs(Y1) > arb(fmpq(3471, 10000))
print(Y1, abs(Y1))
```

The enclosed modulus is approximately \(0.3471279506238174\); the coefficient itself is approximately \(0.1629979666-0.3064791624i\). Thus the cavity correction cannot vanish on any open observation ball. This illustrates why a blind individual angular channel does not imply a fixed-frequency match for the full measured plane-wave datum.
