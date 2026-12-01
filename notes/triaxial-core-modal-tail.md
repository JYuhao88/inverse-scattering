# A signed high-mode tail for the triaxial core flux matrix

Use the triaxial reference with semiaxes \(3,2,1\), \(k=5\), and a free confocal core of radius \(0<r_0<1\) at which \(25\) is outside the core Dirichlet spectrum. In particular \(r_0=9/25\) is nonresonant. The measured core matrix \(Q\) is the two-real-quadrature Cauchy pairing minus the free core filling term. There is an exact finite-mode upper bound: every real joint angular mode with \(T\) eigenvalue \(\tau\ge25\) contributes a negative semidefinite rank-one matrix. With the ordered-round-degree labeling of the exact \(T\) spectrum, this includes every degree label \(n\ge19\). Thus a finite sum over the exact modes of labels \(n\le18\) bounds \(Q\) from above in matrix order. One may further omit from that sum any terms with certified nonpositive scalar contribution. This cutoff uses the actual outgoing coefficients and no estimate on their magnitudes. [Measured core matrix, normalization and nonresonance](confocal-core-index-test.md) · [Floating-point screening](triaxial-core-dtn-screening.md)

## A quantitative joint angular lower bound

Let \(Y\) be a real joint \(L^2(S^2)\)-unit mode with eigenvalues \((\tau,\eta)\) for \(T,H\). Such a basis can be chosen with definite last-coordinate reflection parity, since the real operators and that reflection commute. Write \(L_j=(e_j\times\omega)\cdot\nabla_{S^2}\), and \(x=\omega_3\). For the shifted confocal matrix \(\operatorname{diag}(-8,-3,0)\), the exact operator and form identities are
\[
 4T=-\Delta_{S^2}+25V,\qquad
 V=-3-5\omega_2^2-8x^2,\qquad
 -4\eta=8\|L_1Y\|_2^2+3\|L_2Y\|_2^2-600\|xY\|_2^2.
\]
Here the positive \(H\) multiplication term is \(150x^2\), so its contribution to \(-4\eta\) is negative. [Exact global angular operators and their signs](triaxial-confocal-input-audit.md#metric-separation-and-commutation)

Set \(s=\|xY\|_2^2\). The identities \(\Delta x=-2x\) and \(|\nabla x|^2=1-x^2\) give \(\Delta x^2=2-6x^2\). Test the \(T\) eigenvalue equation with \(x^2Y\), integrate by parts, and use \(\|Y\|_2=1\). This yields the exact identity
\[
 \int_{S^2} x^2|\nabla Y|^2
       =1+(4\tau+72)s+
                   25\int_{S^2}x^2(5\omega_2^2+8x^2)|Y|^2 .
\]
For the last term, \(\int x^4|Y|^2\ge s^2\) by Cauchy–Schwarz for the probability measure \(|Y|^2d\omega\). Also
\[
 |L_1Y|^2+|L_2Y|^2
   =|\nabla Y|^2-|L_3Y|^2
   \ \ge\ x^2|\nabla Y|^2,
\]
because \(|e_3\times\omega|^2=1-x^2\). Consequently
\[
                        -4\eta\ge 3+(12\tau-384)s+600s^2.       \tag{1}
\]
When \(\tau\ge25\), the right side is at least \(3-84^2/2400=3/50>0\) by completing a square. The angular \(T\) eigenvalue count gives
\[
                           4\tau\ge n(n+1)-275
\]
for label \(n\), since \(V\ge-11\) and \(4T\) differs from the round Laplacian by the bounded multiplication \(25V\). At \(n=19\) this lower bound is \(105>100\). All higher labels also pass the test. One can therefore cut either at the exact eigenvalue threshold \(\tau=25\) or at the degree cutoff just stated. The degree label refers to ordered eigenvalue comparison with round harmonics, not membership in a pure round degree or a low-dimensional truncated eigensystem. [Ordered angular clusters](confocal-angular-weight-equivalence.md)

## Radial sign and the physical boundary pairing

Let \(D(r)=(r^2+8)(r^2+3)\). On a joint mode the radial equation with the real signed coordinate is
\[
 \bigl(\sqrt{D(r)}\,v'(r)\bigr)'
 =\frac{4r^2\tau-4\eta-25r^4}{\sqrt{D(r)}}v(r).
\]
For a mode covered by (1) with \(\tau\ge25\), the coefficient on the right is strictly positive for \(0\le r\le1\): the first and last terms combine to \(r^2(4\tau-25r^2)\ge0\), and \(-4\eta>0\).

Let \(S(1)=0,S'(1)=1\). On \(0<r<1\) one has \(S(r)<0<S'(r)\). To see this, run the equation backwards with \(W(t)=-S(1-t)\), whose initial data at zero are \(0,1\). Its radial flux \(\sqrt{D(1-t)}\,W'\) increases as long as \(W>0\), which prevents either a return to zero or a zero derivative. Let \(R\) denote the free regular radial branch with \(R(0)=1,R'(0)=0\) in the even sector and \(R(0)=0,R'(0)=1\) in the odd sector. The same increasing-flux argument forward gives \(R(r)>0,\ R'(r)\ge0\) for \(0<r\le1\). These two regular choices match the signed coordinate parity across the focal disk. Away from the rim they supply the usual local physical solutions, and boundedness and removability of the rim give the free physical solutions. [Signed confocal equation and removable rim](triaxial-focal-disk.md#continuation-to-both-faces)

Write \(c\in\mathbb C\) for the actual \(Y\) coefficient of the total-field chart radial derivative at the reference wall \(r=1\). The full continued radial component is \(cS(r)\), since its Dirichlet value at that wall is zero. Its free core filling has chart radial derivative \(cS(r_0)R'(r_0)/R(r_0)\) at \(r_0\). For each mode the physical normal points toward increasing \(r\), and
\[
       \frac{dS_{\partial B}}{|\partial_r X|}=\sqrt{D(r_0)}\,d\omega .
\]
Indeed \(dS/|\partial_\lambda X|=2\det M_\lambda=2r_0\sqrt{D(r_0)}\) and \(\partial_r X=2r_0\partial_\lambda X\). Thus when the reference trace is paired with the **outward** normal derivative minus the free outward derivative, the mode contributes exactly
\[
 \sqrt{D(r_0)}\, S(r_0)
       \left[S'(r_0)-S(r_0)\frac{R'(r_0)}{R(r_0)}\right]
 \begin{pmatrix}\Re c\\ \Im c\end{pmatrix}
 \begin{pmatrix}\Re c&\Im c\end{pmatrix}.                      \tag{2}
\]
The scalar is strictly negative by the proved radial inequalities. If \(c=0\) the contribution is zero. There is no additional sign from the inner orientation, since \(Q\) uses the outward normal of the core for both terms. [Confocal surface pairing](triaxial-confocal-input-audit.md#physical-boundary-pairing)

The sum of (2) is the exact physical matrix. For this reference the continued angular field and its chart derivative have convergent modal expansions on the selected real confocal level. The free trace map is bounded in the trace Sobolev spaces since \(25\) is outside the fixed core spectrum. Orthogonal modal projections therefore give the pairing in the limit, with physical surface factor as above. Equivalently the incident wall coefficients and radial propagation have the established factorial-angular bounds, sufficient to converge in the boundary Sobolev norms. In matrix order, dropping the signed high tail can only increase the two-quadrature matrix. [Angular and radial convergence bounds](triaxial-complex-modes.md)

This removes the need for a magnitude enclosure of the high physical tail. The [finite-mode certificate](affine-radial-benchmark-certificate.md) encloses the actual retained modes, physical coefficient vectors, and outgoing slopes. A floating-point compressed eigenvector residual or agreement between two complex starting heights does not by itself certify any of those quantities.
