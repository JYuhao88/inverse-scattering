# A rational Dirichlet energy certificate on a circular cylinder

Let \(C_R=\{(x_T,z)\in\mathbb R^2\times\mathbb R:|x_T|<R\}\), \(R>0\). For every \(u\in H^1_0(C_R)\),
\[
 \frac{577}{100R^2}\int_{C_R}|u|^2
       \le \int_{C_R}|\nabla_Tu|^2
       \le \int_{C_R}|\nabla u|^2.                                      \tag{1}
\]
The exact transverse constant is \(j_{0,1}^2/R^2\) by the positive radial disk ground state \(J_0(j_{0,1}\rho/R)\). At the exact threshold \(kR=j_{0,1}\), the full energy is still strictly above \(k^2\|u\|_2^2\) for nonzero tests because zero axial derivative would make a square-integrable test constant on almost every axial line. The rational constant in (1) suffices throughout \(kR\le12/5\), including for domains of arbitrary axial height. [NIST Bessel equation and zeros](https://dlmf.nist.gov/10.2.E1) · [NIST first-kind positive zeros](https://dlmf.nist.gov/10.21.i)

Set \(\alpha=577/400\), \(P(t)=\sum_{j=0}^5(-\alpha)^jt^j/(j!)^2\), and \(p(r)=P(r^2/R^2)\). For \(0\le t\le1\),
\[
 P'(t)\le-\alpha+\alpha^2/2+\alpha^4/144<0,
 \qquad P(1)=\frac{207621006523343}{147456000000000000}>0.
\]
Thus \(p\) is positive on the full closed radial interval. Consecutive terms cancel in the radial differential expression, giving the exact identity
\[
 -(rp')'-\frac{577}{100R^2}rp
    =\frac{4\alpha^6}{(5!)^2}\frac{r^{11}}{R^{12}}\ge0
 \qquad(0\le r\le R).
\]
The finite polynomial uses the coefficients of the first-kind Bessel series and involves only rational arithmetic. [NIST Bessel power series](https://dlmf.nist.gov/10.2.E2)

For any real \(C^1\) radial test \(f\) with \(f(R)=0\), put \(\lambda=577/(100R^2)\). Differentiating gives
\[
 r(f')^2-\lambda r f^2
 =r\bigl(f'-p'f/p\bigr)^2
   +\bigl(-(rp')'/p-\lambda r\bigr) f^2
   +\bigl(rp'f^2/p\bigr)' .
\]
The last term integrates to zero by the factor \(r\) at the axis, positivity of \(p\), and the zero endpoint value. Apply this along each horizontal ray of a smooth compactly supported cylinder test, separately to the real and imaginary parts. The polar Jacobian is \(r\) and the squared radial derivative is bounded by the squared horizontal gradient. Integrating in the polar angle and in \(z\) gives (1); approximation by compactly supported smooth tests gives the \(H^1_0\) statement. A test on any open subdomain of the cylinder extends by zero to this space.

The Lean module checks the positive polynomial, radial weighted inequality, and its integration over the horizontal disk and along the cylinder axis for real differentiable tests. The Sobolev density argument above gives the physical \(H^1_0\) extension. [Lean radial certificate](../InverseScattering/CylinderDirichletGap.lean)


[CylinderEnergyUniqueness](../InverseScattering/CylinderEnergyUniqueness.lean) identifies the two transverse coordinates and the remaining axial coordinate in the project's Euclidean three-space by a measure-preserving map. Applying the energy gap to a compact test in the coordinate cylinder and then to the common-exterior discrepancy proves equality for two actual sound-soft fields with identical far fields and closures inside that cylinder at \(kR\le12/5\). The coordinate index is arbitrary; the theorem imposes no symmetry, nesting, height, or incident-direction restriction.
