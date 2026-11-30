# Two low spherical channels separate nested balls

Fix \(k>0\) and a unit incident direction \(d\). For concentric sound-soft balls of radii \(0<a<b\), the degree-zero and degree-one zonal coefficients alone distinguish the complete far fields. They also test the actual outer normal trace against every attainable shell trace. This holds at every Dirichlet eigenvalue of the shell, with its full real or complex multiplicity. Concentric shells cannot have two distinct axisymmetric modes in both mirror parities at once. The two-channel test below does not rely on that separate multiplicity theorem. [Spherical shell multiplicities](spherical-shell-angular-multiplicity.md)

## Exact channel phases and a uniform wall gap

Write \(s=ka,\ t=kb,\ D=t-s\), and \(\Delta=\arctan t-\arctan s\in(0,\pi/2)\). The scattering eigenvalues in degrees zero and one, as functions of dimensionless radius \(x\), are
\[
                 S_0(x)=e^{-2ix},\qquad
                 S_1(x)=e^{-2i(x-\arctan x)} .
\]
Indeed \(S_l=-h_l^{(2)}/h_l^{(1)}\). The Wronskian gives minus twice the phase rate \(1/(x^2|h_l^{(1)}|^2)\); in degrees zero and one the latter rate is \(1\) and \(x^2/(1+x^2)\), respectively. Both scattering eigenvalues tend to one as \(x\downarrow0\). [Exact phase rates](scattering-path-spheres.md#exact-operator-actions) · [NIST DLMF, spherical Hankel formulas](https://dlmf.nist.gov/10.49)

The Dirichlet shell in degree \(l\) has a mode at \(k^2\) if and only if \(S_l(t)=S_l(s)\), by the determinant of the two boundary values of \(j_l,y_l\). Thus degree zero requires \(D\in\pi\mathbb Z\), and degree one requires \(D-\Delta\in\pi\mathbb Z\). Both conditions cannot hold. In either degree, Dirichlet shell modes of all the other degrees have zero projection onto the corresponding zonal harmonic.

Let \(\phi_l(\omega)=\sqrt{(2l+1)/(4\pi)}\,P_l(d\cdot\omega)\), so \(\phi_l/b\) has norm one on the sphere of radius \(b\). The incident coefficient in this angular normalization is \(i^l\sqrt{4\pi(2l+1)}\,j_l(kr)\). Cancelling the outer wall value with a multiple of \(h_l^{(1)}(kr)\) and differentiating gives the physical Neumann coefficient
\[
 \left|\left\langle g_b,\frac{\phi_l}{b}\right\rangle_{\partial B_b}\right|
       =\frac{\sqrt{4\pi(2l+1)}}{t\,|h_l^{(1)}(t)|}.
\]
Specifically the derivative of the unit radial total factor at \(b\) is \(-ik/(t^2 h_l^{(1)}(t))\), by the Wronskian. The coefficient moduli are \(\sqrt{4\pi}\) for degree zero and \(\sqrt{12\pi}\,t/\sqrt{1+t^2}\) for degree one. [NIST DLMF, plane-wave expansion](https://dlmf.nist.gov/10.60.E7) · [NIST DLMF, spherical Wronskian](https://dlmf.nist.gov/10.50.E1)

Let \(T\) be the complex space of all outer normal traces of shell Dirichlet modes at \(k^2\). Taking only the two orthonormal zonal observations above yields
\[
 \inf_{\tau\in T}\!
 \left(\sum_{l=0}^1 \left|\left\langle g_b-\tau,\frac{\phi_l}{b}
                         \right\rangle_{\partial B_b}\right|^2\right)^{1/2}
                          \ \ge\ \sqrt{4\pi}.
\]
If zero is absent, its physical coefficient already gives this bound. If zero is present, degree one is absent and \(t>\pi\), so the degree-one coefficient is strictly larger than \(\sqrt{4\pi}\). The inequality is sharp for these two observations: take any \(s>0\) and the unique \(t>s\) satisfying \(t-\arctan t=s-\arctan s+\pi\). The degree-one shell mode has a nonzero outer radial derivative by ODE uniqueness, so its amplitude can fit the degree-one observation, and degree zero cannot be fitted. The lower bound is an unweighted \(L^2\) normal-trace bound with physical surface area even at resonance.

## Two far-field coefficients and radius recovery

Let \(A_a^0,A_b^0\) be the far fields with common center at the origin, and \(P_{01}\) be angular orthogonal projection onto \(\phi_0,\phi_1\). The outgoing asymptotic of the normalized radial modes gives
\[
 \big\| P_{01}(A_b^0-A_a^0)\big\|_2
   =\frac{\sqrt{4\pi}}{k}
        \big(\sin^2D+3\sin^2(D-\Delta)\big)^{1/2}
   \ \ge\
    \frac{\sqrt{3\pi}}{k}
       \frac{t-s}{\sqrt{(1+s^2)(1+t^2)}} .
\]
For the equality, the far-field coefficient in degree \(l\) is \(i\sqrt{4\pi(2l+1)}\,j_l(x)/(k h_l^{(1)}(x))\), and \(2j_l/h_l^{(1)}=1-S_l\). For the bound use \(\sin\Delta\le|\sin D|+|\sin(D-\Delta)|\) and weighted Cauchy–Schwarz with weights \(1,3\). At \(D=m\pi\), the first coefficient agrees exactly while the degree-one discrepancy has modulus \(\sqrt{12\pi}\sin\Delta/k\). More generally if \(\operatorname{dist}(D,\pi\mathbb Z)\le\Delta/2\), the degree-one discrepancy alone is at least \(\sqrt{12\pi}\sin(\Delta/2)/k\), since \(\Delta/2\le |D-m\pi-\Delta|\le3\Delta/2\) for the nearest integer \(m\).

The two observations also recover an individual unknown radius \(r\) when its center and the incident direction are known. Read the two \(S_l(kr)\) from the linear coefficient formula above and form \(z=S_1/S_0\). Then \(z=e^{2i\arctan(kr)}\) and
\[
                          kr=\frac{\operatorname{Im} z}{1+\operatorname{Re} z}.
\]
Each coefficient by itself has infinitely many exact aliases, by increasing \(kr\) or \(kr-\arctan(kr)\) through any positive integer multiple of \(\pi\). The joint reconstruction uses two complex normal probes on any common enclosing observation sphere as well. For a radiating difference with far-field coefficient \(A_l\) on \(\phi_l\), its normal coefficient against \(\phi_l/b\) on the sphere of radius \(b\) is \(b k^2 i^{l+1}(h_l^{(1)})'(kb)A_l\). This follows by expanding the exterior difference in \(h_l^{(1)}(kr)\). The multiplier is nonzero since simultaneous vanishing of \(j_l'\) and \(y_l'\) contradicts their Wronskian. The same argument uses any strictly enclosing observation radius in place of \(b\).

## Eccentric pairs and finite measurements

In the original coaxial setting with a common mirror plane perpendicular to \(d\), both ball centers must lie at the intersection of the common axis and that plane. Eccentric pairs therefore allow one of these symmetry assumptions to be relaxed.

Keep the outer center at the origin and move the inner center to \(c\), with \(a+|c|<b\). The inner far field is \(e^{ik(d-\omega)\cdot c}A_a^0(\omega)\). Let
\[
 L=\frac{\sqrt{3\pi}}{k}
       \frac{t-s}{\sqrt{(1+s^2)(1+t^2)}} .
\]
Projection contraction and \(|e^{it'}-1|\le|t'|\) give
\[
 \big\|P_{01}(A_b^0-e^{ik(d-\omega)\cdot c}A_a^0)\big\|_2
        \ge L-2k|c|\|A_a^0\|_2 .
\]
Thus the same **two** normal probes centered at the outer ball still separate any eccentric pair satisfying \(2k|c|\|A_a^0\|_2<L\). This tolerance is explicit in the spherical scattering norm, which is the square root of the positive Mie sum \( (4\pi/k^2)\sum_l(2l+1)|j_l(s)/h_l^{(1)}(s)|^2\). The series admits the factorial bounds in the [ball partial-wave calculation](sphere-inner.md). For an arbitrary inner obstacle whose direct far field lies within \(L\) of \(A_a^0\) in \(L^2\), the same projection argument also distinguishes it from the outer sphere, provided it is strictly contained. Direct-problem continuity supplies a smooth shape neighborhood of the concentric inner ball with this property. These tests use actual normal data on the outer observation sphere or the equivalent far-field coefficients.

A different finite observation test works at any transverse displacement \(P_d c\ne0\), where \(P_d\) projects orthogonally to \(d^\perp\). For an individual spherical scatterer of center \(c'\), the centered amplitude is zonal in \(d\cdot\omega\). Its tangential gradient at \(\omega=d\) vanishes. Differentiating the translation factor therefore gives
\[
                    \nabla_{S^2} A(d)=-ik\,A(d)\,P_dc'.
\]
The forward value is nonzero. Its imaginary part for a centered ball is \(k^{-1}\sum_l(2l+1)|j_l/h_l^{(1)}|^2>0\), since \(j_0,j_1\) cannot both vanish there. The forward value itself does not change under translation. Thus either the two forward values differ or the two first tangential derivatives distinguish the centers. These are three complex scalar observations. They do not control large displacements parallel to \(d\). The low-mode tolerance above covers small axial displacements, and the general [ball reference theorem](ball-nodal-rigidity.md) applies when the full far field is available. [Translation covariance](translation-finiteness.md)

The [finite exceptional-ray argument](axis-spherical-inner.md) treats comparison with a general wall and gives a finite collection of rays uniform on a compact positive frequency band.
