# A shell mass centroid and an Airy test from the two physical pressures

Let \(D_i\Subset D_o\) be bounded smooth sound-soft obstacles with connected exteriors, and \(\Omega=D_o\setminus\overline D_i\). Fix the same one traveling plane wave and wavenumber \(k>0\) for the two exterior problems. Denote their physical total Neumann traces by \(g_i,g_o\), with normals pointing out of the respective obstacles. For a real spatial vector field \(X\) define the signed pressure of a pair \(h=(h_o,h_i)\) by
\[
 {\cal P}_X(h)=\int_{\partial D_o} (X\cdot\nu_o)|h_o|^2\,dS
             -\int_{\partial D_i} (X\cdot\nu_i)|h_i|^2\,dS .
\]
This uses the actual data \(h=g=(g_o,g_i)\) at the end. No multiplicity, symmetry, convexity or star-shapedness assumption is imposed.

Fix a unit vector \(e\) and a point \(c\). Write \(y=x-c\), \(s=e\cdot y\), and form three quantities from \(h\):
\[
 D={\cal P}_{y}(h),\qquad B_e={\cal P}_{s e}(h),\qquad
 C_e={\cal P}_{2s y-|y|^2 e}(h).
\]
At an exact match let \(v\) be the shell restriction of the physical inner total. In addition to the dilation and directional identities, the third pressure yields its spatial mass moment:
\[
 D=2k^2\int_\Omega |v|^2,\qquad
 B_e=2\int_\Omega |\partial_e v|^2,\qquad
 C_e=4k^2\int_\Omega s\,|v|^2.                                      \tag{1}
\]
In particular \(C_e/(2D)\) is the centroid coordinate relative to \(c\). The formulas hold for every shell Dirichlet mode when \(h\) is its pair of normal traces, and for each real phase of a matched total by taking the corresponding real phases of \(g_o,g_i\).

## Special conformal multiplier

At equality of the far fields, Rellich and the smooth separation of the walls identify the outer Cauchy data of \(v\) with those of the actual outer total. Both of its Dirichlet traces are zero. The shell's normal on its inner wall is \(-\nu_i\), so the sign in \({\cal P}\) is the ordinary shell orientation. [Shell matching](shell-matching.md)

For \(X=2s y-|y|^2e\), direct differentiation in dimension three gives
\[
 \tfrac12(\partial_jX_\ell+\partial_\ell X_j)=2s\delta_{j\ell},
 \qquad \Delta X=-2e.
\]
Thus the first-order part of \([\Delta,X\cdot\nabla]\) cancels with that of \([\Delta,s]\). For \(L=X\cdot\nabla+s\) the exact identity is
\[
                         [\Delta,L]=4s\Delta.
\]
Green's second identity with \(\bar v\) and \(Lv\) gives
\[
 \int_\Omega\bar v[\Delta,L]v
     =-\int_{\partial\Omega}(X\cdot\nu_\Omega)|\partial_{\nu_\Omega}v|^2 .
\]
Here the zero-order term in \(L\) has zero wall trace, and the gradient on a Dirichlet wall is normal. The equation \(\Delta v=-k^2v\) proves the third identity of (1), including its sign and factor four. The earlier two identities follow by taking the dilation field \(y\) and the directional field \(se\), whose commutators are \(2\Delta\) and \(2\partial_e^2\), respectively. The proof is valid for complex \(v\). [Affine pressure identities](fixed-projector-test.md#an-anisotropic-pressure-test-without-a-spectral-calculation)

## Distance of the pressure centroid from a supporting plane

Suppose \(\ell_-\le s\le\ell_+\) throughout the shell, for example by taking the extremes of the enclosing solid in direction \(e\). Let \(\alpha>0\) be the absolute value of the first negative zero of the Airy function \(\operatorname{Ai}\). At a match \(D,B_e>0\), and (1) forces
\[
 \boxed{\displaystyle
 \min\!\left\{\frac{C_e}{2D}-\ell_-,\;\ell_+-\frac{C_e}{2D}\right\}
 >
 \frac{2\alpha^{3/2}}{3\sqrt3\,k}\sqrt{\frac{D}{B_e}}\ .}       \tag{2}
\]
Thus a centroid in the permitted slab can still be incompatible with its measured directional energy. This is a finite test involving only polynomially weighted wall integrals. The unweighted chord test controls the energy by the available width; (2) adds the actual location of the mass within that width.

To verify the estimate, for any \(\tau>0\) the Dirichlet half-line inequality is
\[
 \int_0^\infty |f'|^2+\tau\int_0^\infty t|f|^2
       \ge \alpha\tau^{2/3}\int_0^\infty |f|^2.
\]
Indeed \(\psi(t)=\operatorname{Ai}(\tau^{1/3}t-\alpha)\) is positive for \(t>0\), vanishes at zero, and solves
\(-\psi''+\tau t\psi=\alpha\tau^{2/3}\psi\). Integration by parts for compactly supported smooth tests identifies the difference of the two sides with \(\int\psi^2|(f/\psi)'|^2\). Extend to \(H^1_0\) functions with bounded support by approximation in a bounded interval. Equality forces \((f/\psi)'=0\) on every compact interior subinterval by local convergence and nonnegativity, hence \(f\) is a multiple of \(\psi\). A nonzero compactly supported function therefore has a strict inequality. [Airy equation and real zeros, NIST DLMF §§9.2 and 9.9](https://dlmf.nist.gov/9.9.i)

Extend \(v\) by zero outside the shell, slice parallel to \(e\), and apply the half-line estimate with \(t=s-\ell_-\). Almost every \(H^1\) slice is in the half-line Dirichlet class and has bounded support; it vanishes on the opposite half-line by the support condition. Integrate the inequality, which is strict on a positive measure set of nonzero slices. Divide by \(\|v\|^2\) and put \(\mu=\int_{\Omega}(s-\ell_-)|v|^2/\|v\|^2>0\). The normalized directional kinetic energy exceeds \(\alpha\tau^{2/3}-\tau\mu\) for every \(\tau>0\). Taking \(\tau=(2\alpha/(3\mu))^3\) gives \(4\alpha^3/(27\mu^2)\) and proves the lower-plane part of (2) using (1). The upper-plane part follows by replacing \(s-\ell_-\) with \(\ell_+-s\). The needed positivity of \(B_e\) follows already from the same inequality or by the zero extension and one-dimensional Dirichlet Poincaré inequality.

## A quadratic certificate and a two-wall trace distance

One may avoid dividing measured quantities by choosing any \(\tau>0\) and retaining the unsimplified half-line estimate. Define on the pair of wall traces
\[
 {\cal K}_{e,\tau}(h)
  = B_e(h)+\frac{\tau}{2k^2} C_e(h)
         -\frac{\tau\ell_-+\alpha\tau^{2/3}}{k^2} D(h).
\]
This quadratic form is strictly positive on every nonzero pair of shell eigentraces at \(k^2\) and vanishes at zero. A nonpositive value at the two physical traces \(g\) thus rejects matching. The same test is available with the other supporting plane by using \(-e\). If a particular real phase of the physical total fails the test, the traveling-wave match fails. One can implement this by polarizing \({\cal K}_{e,\tau}\) on the real and imaginary trace columns and checking its \(2\times 2\) matrix. The matrix must be positive definite at a match, since every nonzero real phase combination is nontrivial by continuation to its nondecaying incoming phase.

Let \({\cal T}\subset L^2(\partial D_o)\oplus L^2(\partial D_i)\) be the paired shell Neumann trace subspace for this \(k\), in the same normal convention, and let \(L_*>0\) bound the absolute value of each scalar wall multiplier defining \({\cal K}_{e,\tau}\). If the measured value is \({\cal K}_{e,\tau}(g)\le-\eta<0\), then
\[
 \operatorname{dist}(g,{\cal T})
       \ge \sqrt{\|g\|^2+\eta/L_*}-\|g\|>0 .                 \tag{3}
\]
For any \(t\in{\cal T}\), multiplication by the signed real wall weights defines a selfadjoint operator of norm at most \(L_*\). Its quadratic form differs between \(g\) and \(t\) by at most \(L_*\|g-t\|(\|g\|+\|t\|)\). Since \({\cal K}_{e,\tau}(t)\ge0\), substituting \(\|t\|\le\|g\|+\|g-t\|\) and solving the quadratic yields (3). The norm uses both surfaces. This gives a test of the physical Cauchy data without computing a shell basis, even at arbitrary resonant multiplicity. It does not assert that every resonant pair fails some choice of \(e,\tau\).

The native Danus cold review checked the special conformal commutator and normal signs, strict half-line Airy inequality and optimization, and the complex two-wall trace-distance bound. [Signed fact](../experiments/danus/signed-runs/conformal-pressure-centroid/1d7e8a903068d843.md) · [Verification receipt](../experiments/danus/signed-runs/conformal-pressure-centroid/receipt.json)
