# What the complete cylindrical spectrum tests on a fixed analytic wall

Let the prescribed inner obstacle and the strictly enclosing candidate both be axisymmetric for the same axial traveling wave \(p=e^{ikz}\). Assume the *outer boundary is connected and real analytic*. The inner boundary need only be smooth. Choose one meridional outer graph \(b(z)\) at a cylindrical maximum \(R_0=b(z_0)\), and \(R_i<t<R_0\), where \(R_i\) is the inner support radius. In the [cylindrical Fourier formula](cylindrical-tangent-confinement.md) only \(A_0(\xi)\) occurs. Define the finite positive measure and its known spectral phase by
\[
 d\mu(\xi)=\tfrac12 |A_0(\xi)H_0^{(1)}(t\beta)|\,d\xi,\qquad
 h_{\rm phys}(\xi)=iA_0(\xi)/|A_0(\xi)|,\qquad \beta=\sqrt{k^2-\xi^2}
\]
with the outgoing branch. The phase on the zero-density set is immaterial. In a small complex disk about \(w=0\), define
\[
 F(w,\xi)=e^{i(\xi-k)(z_0+w)}
 \frac{H_0^{(1)}(\beta b(z_0+w))}{|H_0^{(1)}(\beta t)|},
 \qquad F_j(\xi)=\partial_w^j F(0,\xi).
\]
Put \(D_0=1+\int F_0h_{\rm phys}\,d\mu\) and \(D_j=\int F_jh_{\rm phys}\,d\mu\) for \(j\ge1\).

**Fixed-pair criterion.** The two obstacles have identical one-wave far fields if and only if every \(D_j=0\). If they differ, a finite \(j\) detects the difference at the prescribed point, including at simultaneous even and odd resonance and arbitrary ordinary curvature. In fact these numbers are the Taylor derivatives of the actual trace \(e^{-ikz}u_i(b(z),z)\). Vanishing to every order forces a zero meridional germ. Rotation gives an open surface patch. Analyticity of the inner field on the whole connected analytic outer wall propagates the zero to the whole wall. Its restriction to the exterior of that wall then solves the physical outer problem by outgoing uniqueness. The reverse direction is common exterior equality followed by the zero Dirichlet trace. A certified nonzero \(D_j\) gives a Green Neumann-distance witness: rotate its phase to be positive, apply that derivative in the wall chart on a small patch, and integrate by parts as in the [polynomial trace construction](cylindrical-polynomial-contact.md). No shell inverse enters. If the outer boundary has multiple components, global propagation must be established on each component separately.

For tail control, shrink a disk \(|w|\le r\) so that \(\Re b(z_0+w)-t\ge r+\eta\) for some \(\eta>0\). In the evanescent range \(\gamma=\sqrt{\xi^2-k^2}\), the integral representation of \(K_0\) gives
\(\left|K_0(\gamma b)\right|/K_0(\gamma t)\le e^{-\gamma(\Re b-t)}\). Also \(|\xi-k|\le\gamma+2k\). On this whole disk the evanescent kernel thus has modulus at most \(e^{2kr}e^{-\eta\gamma}\). The propagating ratio is uniformly bounded by compactness and the order-zero grazing logarithmic expansion, with nonzero denominator on the positive real axis. These bounds justify holomorphy in \(L^1(\mu)\) and differentiation under the integral. Truncating the evanescent integral at \(|\xi|>L>k\) incurs \(j\)-th derivative error at most
\[
       j!\,r^{-j}e^{2kr-\eta\sqrt{L^2-k^2}}\,\mu(\mathbb R).
\]
Thus a fixed-pair computation can certify a finite discrepancy using the complex row, an analytic graph chart and validated frequency integrals. A finite run returning small values gives no conclusion of equality. [Integral for \(K_0\)](https://dlmf.nist.gov/10.32.E9) · [Logarithmic expansion](https://dlmf.nist.gov/10.8.E2)

## The exact limit of using absolute spectral mass

Let \(V\) be the closed complex linear span of \(F_j\), \(j\ge1\), in \(L^1(\mu)\), and let \(\delta=\operatorname{dist}_{L^1}(F_0,V)\). Some normalized finite linear combination of wall derivatives has absolute scattered majorant below one exactly when \(\delta<1\). Indeed its constant coefficient is one and its other coefficients can be arbitrary complex numbers, so its best possible majorant is the distance just defined. If \(\delta\ge1\), Hahn–Banach on the quotient by \(V\) gives a linear functional of norm \(1/\delta\le1\) that kills \(V\) and sends \(F_0\) to \(-1\). The dual of \(L^1\) of this finite measure represents it by \(h\in L^\infty(\mu)\) in the bilinear pairing, with \(|h|\le1\). Conversely any such \(h\) forces \(\delta\ge1\). Holomorphy makes its conditions equivalent to
\[
                 1+\int F(w,\xi)h(\xi)\,d\mu(\xi)=0
                     \qquad (|w|\text{ sufficiently small}).
\]
An absolute test can therefore fail at all orders precisely when a complex density bounded by the measured spectral envelope can synthesize cancellation along the analytic arc. Actual matching requires this identity for the **specific** measured density \(h_{\rm phys}\), whose phase is determined by the direct problem. The unknown global step is to exclude that particular density for every distinct nested pair. On a straight generator the atomless Christoffel argument constructs the separating finite derivative combination directly. [Finite straight-line filter](cylindrical-polynomial-contact.md)
