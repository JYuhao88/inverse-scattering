# Comparing the bounded-cavity observation with the physical far field

Fix one positive wavenumber \(k\) and one incident plane wave. Suppose two smooth sound-soft obstacles with connected exteriors fit in \(B_b\). Measure the second obstacle and use the first as the trial cavity wall in the [impedance construction](impedance-cavity-trace-test.md). This part also applies when the two walls cross. Write \(W=u_{\rm trial}-u_{\rm meas}\) outside \(B_b\) and \(A=A_{\rm trial}-A_{\rm meas}\) for its coefficient of \(e^{ikr}/r\). Write \(y_R\) for the cavity correction when the remote boundary sphere has radius \(R>b\). Use a cutoff supported beyond \(B_b\) and equal to one near \(\Sigma_R=\partial B_R\). All angular norms use ordinary area on the unit sphere, and \(\|\cdot\|_{\Sigma_R}\) uses physical area on the remote sphere.

If \(Q\) majorizes the sum of the two actual physical \(L^1\) Neumann norms divided by \(4\pi\), put \(D=R-b\). Then
\[
 \left\|R e^{-ikR} y_R(R\,\cdot)-A\right\|_{L^2(S^2)}
 \le \sqrt{4\pi}\,Q\left[
  \frac{b+kb^2/2}{D}+\frac R{D^2}
           \left(\frac1k+\frac{b^2}{2D}\right)\right]=:\varepsilon_R.        \tag{1}
\]
In particular the measured correction on the artificial boundary converges to the entire complex physical far-field discrepancy in angular \(L^2\) after the displayed normalization, with an explicit rate. At a single finite \(R\) the error bound also applies after any angular orthogonal projection. One resolved spherical harmonic can give a certified lower bound on the norm of the full physical difference. The estimate applies at every shell multiplicity.

## Boundary flux and the elementary far-zone errors

Let \(z=w+y_R-u_{\rm trial}\) throughout the trial cavity. It solves homogeneous Helmholtz, vanishes on the trial obstacle, and equals \(y_R-W\) on the remote collar. Its impedance datum on \(\Sigma_R\) is \(-(\partial_r-ik)W\). The imaginary part of Green's identity for \(z\) gives
\[
 k\|z\|_{\Sigma_R}\le \|(\partial_r-ik)W\|_{\Sigma_R}.
\]
This bound uses neither a volume resolvent estimate nor an assumption about the shape of the trial wall.

Use the free outgoing single layers of the two physical Neumann densities for \(W\). For a source point \(p\in\overline B_b\), direction \(\omega\in S^2\), set \(s=|R\omega-p|\), \(v=R-\omega\cdot p\). Both are at least \(D\) and \(0\le s-v=|p-(\omega\cdot p)\omega|^2/(s+v)\le b^2/(2D)\). Since \(|R/s-1|\le b/D\) and \(|e^{it}-1|\le |t|\) for real \(t\),
\[
 |(R/s)e^{ik(s-R)}-e^{-ik\omega\cdot p}|\le (b+kb^2/2)/D .
\]
Differentiating the kernel with \(\partial_Rs=v/s\) gives
\[
 R|(\partial_R-ik)e^{iks}/s|\le
             R[D^{-2}+kb^2/(2D^3)] .
\]
Integrate these uniform bounds against the absolute source densities. Multiplication by \(\sqrt{4\pi}\) passes to angular \(L^2\). The bound on \(z\) supplies the second term of (1). For a smooth strictly star-shaped obstacle with area \(S\), support radius \(b_j\), and \(h_j=\min_{\partial D_j}(x-c_j)\cdot\nu_j>0\) about its own star center \(c_j\), the contribution to \(Q\) is at most \(S\sqrt{1+4k^2 b_j^2}/(2\pi h_j)\), where \(b_j\) is measured from \(c_j\). Alternatively a validated direct calculation can bound the densities. [Physical Neumann estimate](cross-section-gap.md) · [Kernel and radial derivative in Lean](../InverseScattering/CavityFarZoneError.lean)

## A posteriori error for the computed trace

Let \(H,K,B,f\) be the operators and forcing of the trial cavity, \(\tau=k^2\) and \(L\ge\|(H-\tau)^{-1}\|\). Given any volume trial \(t\in L^2\), set \(r=Kf-Bt\) and \(v=t+r=K(f+2\tau t)\). This last update supplies a trial in the physical operator domain, even when \(t\) has no boundary trace. Its strong residual is \(f-(H-\tau)v=2\tau r\). For \(e=y_R-v\), Green's imaginary identity yields
\[
 k\|e\|_{\Sigma_R}^2\le 2\tau\|r\|\|e\|_{G}
              \le (2\tau)^2 L\|r\|^2 .
\]
Consequently the exact far field belongs to an explicit angular ball,
\[
 \boxed{\quad
 \left\|A-R e^{-ikR}v(R\,\cdot)\right\|_2
       \le \varepsilon_R+2k^2\sqrt{L/k}\,\|r\|_G .\quad}           \tag{2}
\]
For a projected observation, project the center and retain the same error bound. The [star-shaped constant](star-cavity-calibration.md) or the [Hilbert–Schmidt bound](impedance-cavity-trace-test.md#certifying-the-inversion-with-coercive-solves) gives \(L\). For fixed walls and a certified finite \(Q\), increasing \(R\) and then the number of coercive solves approximates the actual full complex difference to any prescribed absolute tolerance. The order of these choices matters because the cavity inverse bound can grow with \(R\). This procedure gives a quantitative recovery guarantee and detects any nonzero difference. It provides no universal positive lower bound over the class of nested obstacles.

## Numerical far-field bound at the blind monopole frequency

Take \(k=1\), measure the radius-\(a=1\) ball, and use the radius-\(b=1+\pi\) ball as the trial. The zero-degree difference vanishes exactly. Use the [degree-one cavity formula](impedance-cavity-spherical-channel.md#degree-one-in-the-physical-aperture) now on the remote sphere \(R=10^4\). The degree-one Legendre coefficient \(Y_1(R)\) of the correction contributes \(R\sqrt{4\pi/3}\,|Y_1(R)|\) to the physical boundary norm. The surface-density bound gives \(Q=2a\sqrt{1+4a^2}+2b\sqrt{1+4b^2}\). The following interval calculation subtracts the full error in (1) from this single projected observation.

```python
from flint import acb, arb, ctx, fmpq

ctx.prec = 144
i = acb(0, 1)
a, R = arb(1), arb(10_000)
b, pi = a + arb.pi(), arb.pi()

def hankel(x):
    return -(i*x).exp() * (x+i) / x**2

hR = hankel(R)
dR = (i*R).exp() * (R + 2*i) / R**3
c = -dR / (dR.conjugate() - 2*i*hR.conjugate())
def radial(x):
    return hankel(x) + c * hankel(x).conjugate()

wall = 3*pi / (a**2 * b**2 * hankel(a))
Y = -wall * radial(R) / radial(b)
Q = 2*a*(1+4*a*a).sqrt() + 2*b*(1+4*b*b).sqrt()
D = R - b
error = (4*pi).sqrt()*Q*((b+b*b/2)/D + R/D**2*(1+b*b/(2*D)))
single_mode = R*(4*pi/3).sqrt()*abs(Y)
print(single_mode, error, single_mode-error)
assert single_mode-error > arb(fmpq(2843, 1000))
```

The single projected boundary norm exceeds \(3.20116\), and the full far-zone error is below \(0.35801\). Their difference certifies \(\|A_{\rm trial}-A_{\rm meas}\|_{L^2(S^2)}>2.843\) at the original real frequency.
