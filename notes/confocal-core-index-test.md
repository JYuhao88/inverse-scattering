# A two-quadrature Cauchy test in an explicit thin confocal core

Fix \(k=5\) and take the confocal family of the ellipsoid with semiaxes \(3,2,1\). At signed radial value \(r=9/25\) the core \(B\) is the ellipsoid with semiaxes
\[
               A=\sqrt{8+r^2},\qquad B_\perp=\sqrt{3+r^2},\qquad r .
\]
Its Dirichlet Laplacian has exactly one eigenvalue below \(25\), and none at \(25\). For the affine radial perturbations of the larger ellipsoid, the [inward continuation estimate](affine-radial-confocal-depth.md) confines every distinct competitor to this core and supplies the continued physical Cauchy data on \(\partial B\) for sufficiently small perturbation. Indeed \(9/25>1/(2\sqrt2)\). The benchmark and comparison are sound soft, and the comparisons may be arbitrarily nonconvex with connected exterior.

For any such core, the measured Cauchy data of two physical quadratures determine a real symmetric matrix whose negative index is at most the number of strictly lower core Dirichlet eigenvalues for every realization contained in the core. In the explicit geometry the matrix must have at most one negative eigenvalue. A certified negative-definite matrix, including for the exact ellipsoidal datum with a strict margin, would therefore exclude a distinct comparator for the perturbed family at this wave. The [interval certificate](affine-radial-benchmark-certificate.md) establishes the strict sign for the specified physical datum.

## A strict second-level lower bound

Write \(x,y,z\) in the principal coordinates and \(p=\pi/(2r)\). On a vertical fiber at \((x,y)\) inside the footprint of \(B\), the core is an interval of half-length \(r\sqrt{1-q}\), where \(q=x^2/A^2+y^2/B_\perp^2\). For \(v\in H^1_0(B)\) the vertical Dirichlet Poincaré estimate gives, after integration,
\[
 \int_B |\partial_z v|^2 \ \ge\ p^2\int_B\frac{|v|^2}{1-q}
                             \ \ge\ p^2\int_B(1+q)|v|^2 .
\]
The first inequality follows by density from the one-dimensional zero-endpoint estimate, or by applying the line restrictions of the zero extension. Keep a fraction \(\theta=1/20\) of the vertical energy on the larger slab \(\mathbb R^2\times(-r,r)\), and apply the improved bound to the other fraction. After zero extension the core Dirichlet energy dominates there the quadratic form of
\[
 -\partial_x^2-\partial_y^2-\theta\partial_z^2
       +(1-\theta)p^2\left(1+\frac{x^2}{A^2}+\frac{y^2}{B_\perp^2}\right),
\]
with Dirichlet endpoints at \(z=\pm r\). The comparison uses the identical volume \(L^2\) norm. The two one-dimensional oscillators have positive frequency parameters \(\beta/A,\beta/B_\perp\), where \(\beta=\sqrt{1-\theta}\,p\). Their eigenvalues are the respective odd positive multiples of those parameters, and the slab eigenvalues are \(\theta p^2n^2\), \(n\ge1\). The tensor product thus gives by min–max
\[
 \lambda_2(B)\ge p^2+\beta(A^{-1}+B_\perp^{-1})
                     +\min\{2\beta/A,\ 3\theta p^2\}.          \tag{1}
\]
The second transverse oscillator increment can be omitted since \(A>B_\perp\). This comparison counts multiplicities. [Harmonic oscillator eigenvalues and Hermite functions](https://dlmf.nist.gov/18.39#i)

For \(r=9/25\), use \(p>13/3\) from \(\pi>78/25\), \(\sqrt{19/20}>19/20\), \(A<3\), and \(B_\perp<9/5\). The right side of (1) is strictly greater than
\[
     \frac{169}{9}+\frac{247}{60}\frac89
                   +\min\left\{\frac{247}{90},\frac{169}{60}\right\}
       =\frac{6799}{270}>25.
\]
Hence the estimate has an explicit positive gap at the second level.

For the first level, pull the core back to the unit ball by the semiaxes and use the real zero-trace polynomial
\[
       v(X)=(1-|X|^2)\left(1-\tfrac32(X_1^2+X_2^2)-\tfrac15X_3^2\right).
\]
With integrals divided by \(4\pi\), its mass is \(9584/259875\) and its three separate coordinate gradient energies are \(1424/7875,\ 1424/7875,\ 2504/23625\). These follow by expanding and using
\[
 \frac1{4\pi}\int_{B_1}X_1^{2i}X_2^{2j}X_3^{2l}\,dX
  = \frac{(2i-1)!!(2j-1)!!(2l-1)!!}{(2(i+j+l)+3)!!}
\]
with \((-1)!!=1\), obtained by separating radius and integrating the angular moments. Multiplying the respective energies by \(A^{-2},B_\perp^{-2},r^{-2}\) yields the Rayleigh quotient
\[
                   \frac{3913145575625}{160734325428}<25 .
\]
The volume Jacobian cancels. Combining both estimates proves \(\lambda_1(B)<25<\lambda_2(B)\) for this fixed rational radial value, with no exception set of radii.

## The index of a measured flux defect

More generally, let \(B\) be any fixed smooth connected bounded core, let \(k^2\) be outside its Dirichlet spectrum, and let \(f_1,f_2\) and \(g_1,g_2\) be the real and imaginary quadratures of a Cauchy trace on \(\partial B\). Here \(g_j\) are ordinary outward normal derivatives of a continued physical total field. In the confocal benchmark the continuation exists on an open collar of this fixed surface. Let \(v_j\) be the free interior solution of
\[
                 (\Delta+k^2)v_j=0\ \text{ in }B,\qquad v_j=f_j\ \text{ on }\partial B,
\]
and write \(\Lambda_0f_j=\partial_\nu v_j\). These are well defined by free Dirichlet nonresonance. Define the real matrix by the trace dualities
\[
                   Q_{ij}=\langle g_j-\Lambda_0 f_j,f_i\rangle_{\partial B}.
\]
The apparent ordering of the indices has no effect. If a smooth \(C\Subset B\) realizes the same datum, the total field of \(C\) and the measured continuation agree near \(\partial B\) by exterior uniqueness and continuation from the common far exterior. Let \(u_j\in H^1(B)\) be its two real quadratures extended by zero through \(C\). They have trace \(f_j\) and are weak Helmholtz solutions on \(B\setminus\overline C\). Use
\[
 q_B(v,w)=\int_B(\nabla v\cdot\nabla w-k^2vw).
\]
Green's identity in \(B\setminus\overline C\), with zero values on the inner wall, gives \(\langle g_j,f_i\rangle=q_B(u_i,u_j)\). Likewise \(\langle\Lambda_0 f_j,f_i\rangle=q_B(v_i,v_j)\). Both pairings are symmetric. Subtracting the free fillings, \(w_j=u_j-v_j\) belongs to \(H^1_0(B)\), and all cross terms with \(v_i\) vanish by the free weak equation. Therefore
\[
                             Q_{ij}=q_B(w_i,w_j).              \tag{2}
\]
The same symmetry of the measured \(Q\) itself holds without a candidate whenever the measured continued solution is Dirichlet at a closed outer wall enclosing \(B\), as in the benchmark: Green reciprocity in the outer annulus gives the symmetry of \(\langle g_j,f_i\rangle\). This uses the actual two quadratures in the same coordinate convention at both sides of \(\partial B\).

A negative-definite subspace for \(Q\) maps injectively by \(a\mapsto a_1w_1+a_2w_2\) to one for \(q_B\). Thus its dimension is bounded by the number of core eigenvalues strictly below \(k^2\). For the displayed confocal core this number is one. The test is at the fixed physical energy and does not presume that the shell has small multiplicity. A single negative eigenvalue of \(Q\) is compatible with (2).

There is also a controlled real phase for every putative realization. Let \(\varphi_1\) be a real unit ground state of the core. There exists a real unit row \(a\in\mathbb R^2\) for which \(w_a=a_1w_1+a_2w_2\) is \(L^2(B)\)-orthogonal to \(\varphi_1\), since this is one homogeneous linear equation in two coefficients. By (1)–(2) and the spectral expansion,
\[
   \frac{49}{6799}\|\nabla w_a\|_{L^2(B)}^2
      \le \left(1-\frac{25}{\lambda_2(B)}\right)\|\nabla w_a\|_{L^2(B)}^2
      \le q_B(w_a,w_a)=a^TQa
      \le \|Q\|_{\mathrm{op}} .
\]
Adding the bounded free filling controls one normalized real combination of the two physical total quadratures in \(H^1(B)\) using the measured data. The phase can vary with the unknown comparison. No bound on the other phase, or on the full complex field, follows from this argument.

For the affine-radial family, normal convergence of the continued fields on a fixed collar of \(\partial B\) gives convergence of both measured traces to the reference traces. The free core is fixed, so its bounded DtN map gives convergence of the entire matrix \(Q\). Accordingly a strictly negative reference matrix would persist for the sufficiently small affine perturbations and close this benchmark within the full comparison class, after the existing confinement step. Ordinary unweighted far-field closeness alone is not used to control an interior continuation on \(\partial B\). The [complete physical sign calculation](affine-radial-benchmark-certificate.md) supplies the last hypothesis at the chosen incident direction.
