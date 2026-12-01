# Incidence dependence of the triaxial core test at \(k=5\)

Use the sound-soft reference ellipsoid with semiaxes \(3,2,1\) and the nonresonant confocal core at \(r=9/25\). At the body diagonal \(d=(1,1,1)/\sqrt3\), the [validated fixed-incidence calculation](affine-radial-benchmark-certificate.md) bounds the larger eigenvalue of the physical \(2\times2\) core defect matrix \(Q(d)\) above by \(-353.38\). The calculations below screen other directions and give a finite covering criterion for proving a uniform sign. The screening itself is floating point and does not extend the certified incidence region.

The [complete whole-sphere certificate](triaxial-core-all-directions.md) has since verified the sign using joint angular eigenfunctions and a tensor grid with a Bernstein bound between nodes. The calculations here record the initial scan and a separate polynomial approach.

## Screening results

The [scan](../experiments/screen_triaxial_core_incidence.py) reuses the angular basis, outgoing derivative multipliers and two real radial branch transfers for all tested directions. With round cutoff 30 and outgoing starting height 8, the numerical eigenvalues of \(Q(d)\) were:

| Incident direction before normalization | Smaller eigenvalue | Larger eigenvalue |
| --- | ---: | ---: |
| \((1,0,0)\) | \(-175.09765\) | \(-164.21880\) |
| \((0,1,0)\) | \(-529.53640\) | \(-501.76895\) |
| \((0,0,1)\) | \(-456.42023\) | \(-366.21809\) |
| \((1,1,0)\) | \(-323.88671\) | \(-307.81354\) |
| \((1,0,1)\) | \(-262.09090\) | \(-240.95238\) |
| \((0,1,1)\) | \(-459.49394\) | \(-433.27530\) |
| \((1,1,1)\) | \(-384.55379\) | \(-358.97166\) |

All 91 directions in the nonnegative integer mesh \(a+b+c=12\), normalized to unit length, had both eigenvalues negative. The \(x_1\)-axis was the least negative sample. Repeating with round cutoff 24, outgoing height 12 and another joint diagonalization mixture kept the same signs and the reported larger eigenvalues within \(0.001\) at the named directions. Restricting the numerical calculation to approximate \(\tau<25\) retained 282 angular modes. This low-mode matrix was negative at all 190 samples on the mesh \(a+b+c=18\), with largest sampled eigenvalue approximately \(-160.09981\), again on the \(x_1\)-axis. The largest sampled Gershgorin upper bound was \(-157.94932\). It is the exact version of this **low-mode upper matrix** that is useful for certification, because the omitted true modes contribute negative semidefinite terms. [Validated high-mode sign](triaxial-core-modal-tail.md)

To reproduce with NumPy and SciPy:

    python experiments/screen_triaxial_core_incidence.py --grid 12
    python experiments/screen_triaxial_core_incidence.py --grid 18 --low-only
    python experiments/screen_triaxial_core_incidence.py --degree 24 --height 12 --mix 0.071 --grid 12

## Exact symmetry and a polynomial reduction

Each coordinate reflection preserves the reference ellipsoid and the confocal core. Covariance carries the physical field for \(d\) to the one for the reflected direction by composing with the same reflection in space. Both core Cauchy traces transform this way, and so does the free core Helmholtz solver. Consequently the two-by-two matrix \(Q(d)\) is unchanged by all independent signs of the components of \(d\). The same holds for \(Q_{\rm low}(d)\), since the exact retained joint basis can be chosen with definite principal parities. One positive octant suffices. Reflection symmetry does not imply that the least negative direction is a coordinate axis.

In the exact retained real angular basis, let \(w_j\) be the real radial scalar in the matrix term and \(\mu_j\) its complex outgoing logarithmic derivative at the reference wall. With \(M=\operatorname{diag}(3,2,1)\), \(M'=\operatorname{diag}(1/3,1/2,1)\), the physical wall coefficient is
\[
             c_j(d)=\int_{S^2}Y_j(\omega)
                  (5i M'd\cdot\omega-\mu_j)e^{5i Md\cdot\omega}\,d\omega .
\]
The mode contributes \(w_j\,v_j(d)v_j(d)^{\mathsf T}\), where \(v_j=(\Re c_j,\Im c_j)\). The angular and radial constants in this expression are independent of \(d\). The bound on the input exponential difference from \(d\) to \(d'\) alone gives a global Lipschitz constant for \(Q_{\rm low}\) of at most
\[
          40\pi\sum_j |w_j|(5+|\mu_j|)(16+3|\mu_j|).
\]
This follows from \(|e^{it}-e^{is}|\le|t-s|\), Cauchy–Schwarz with \(\|Y_j\|_2=1\), and the difference of two rank-one matrices. The floating-point versions of the factors give about \(9.7\times10^9\). This bound is too coarse for a useful direct point-mesh extension.

A smaller polynomial degree is available from the Jacobi–Anger Chebyshev expansion
\[
           e^{15i x}=J_0(15)+2\sum_{n\ge1} i^n J_n(15)\,T_n(x),
                         \qquad |x|\le1 .
\]
The real Bessel integral gives \(|J_n(15)|\le(15/2)^n/n!\) by taking the modulus before integration. Since \(|T_n(x)|\le1\) and the factorial majorant has ratio at most \(7.5/(N+2)\) past degree \(N\), the truncation error is bounded by
\[
       \delta_N=\frac{2(7.5)^{N+1}}{(N+1)!\,[1-7.5/(N+2)]},
                         \qquad N+2>7.5 .
\]
Use \(x=(Md\cdot\omega)/3\), whose absolute value is at most one. Replace the exponential in \(c_j\) by the resulting polynomial and use the same \(w_j,\mu_j\), giving the matrix \(Q_N\). Then
\[
     \|Q_{\rm low}(d)-Q_N(d)\|_{\rm op}
       \le F\,\delta_N(2+\delta_N),\qquad
     F=4\pi\sum_j |w_j|(5+|\mu_j|)^2.                         \tag{1}
\]
Indeed, the coefficient error is at most \(\sqrt{4\pi}(5+|\mu_j|)\delta_N\) and the polynomial coefficient itself has bound \(\sqrt{4\pi}(5+|\mu_j|)(1+\delta_N)\). The same rank-one comparison then gives (1). This uses only integrated \(L^2\) norms and avoids control of the full infinite physical mode magnitudes. Using the certified degree-38 angular cache and the same radial Arb enclosures, summing over the 282 retained modes verifies \(F<3.2\times10^8\). For \(N=37\) the exact scalar \(\delta_N\) is less than \(8.47\times10^{-12}\). The resulting uniform operator truncation error is less than \(0.006\). This is an interval bound on the truncation error. It does not enclose the actual values at different directions. [Jacobi–Anger expansion](https://dlmf.nist.gov/10.12) · [Real Bessel integral](https://dlmf.nist.gov/10.9.E4)

The budget can be replayed with a cache generated by the [validated angular solver](../experiments/certify_triaxial_core_angular.py):

    python experiments/certify_triaxial_core_angular.py --output /tmp/triaxial-angular.json
    python experiments/screen_triaxial_core_incidence.py \
      --certified-weight-budget /tmp/triaxial-angular.json

## A finite covering certificate with about 1,500 direction evaluations

Parameterize the unit sphere by
\[
                      d=(\cos\theta,\sin\theta\cos\varphi,\sin\theta\sin\varphi).
\]
Each entry of \(Q_N(d)\) is a real polynomial of degree at most \(2N+2\) in \(d\) and retains the three coordinate reflections. Thus each entry in these angles is an even, \(\pi\)-periodic trigonometric polynomial in each variable separately. Write \(M_0=N+1\). In the variables \(X=\cos(2\theta)\), \(Y=\cos(2\varphi)\), the entries are ordinary polynomials of degree at most \(M_0\) in each variable. This follows by expanding the trigonometric monomials and using reflection to remove odd frequencies and sine terms.

It suffices to control the four scalar functions \(Q_{{\rm low},ii}\pm Q_{{\rm low},01}\), \(i=0,1\), since their strict negativity implies negative definiteness by Gershgorin. For each scalar function certify its values at the \((M_0+1)^2\) tensor nodes \(\theta_i=i\pi/(2M_0)\), \(\varphi_j=j\pi/(2M_0)\), and use any fixed representatives of the stored node values to form the tensor Lobatto interpolant \(p\). The validated direction evaluation can use the actual plane-wave angular coefficients at these nodes. It need not expand the polynomial incident wave explicitly. If the maximum certified radius around the representatives is \(e_{\rm mesh}\), each node differs from the corresponding value of the exact approximating scalar polynomial by at most
\[
                e_{\rm mesh}+2F\delta_N(2+\delta_N)=:e .
\]
The factor two bounds the scalar Gershgorin combination error by the operator error. Tensor interpolation then gives a uniform error between \(p\) and the exact approximating scalar polynomial of at most \(2(M_0+1)e\). For an elementary bound, normalized endpoint-half weights on the cosine grid give discrete orthogonality, with squared norms of the univariate cosine basis equal to one at the two endpoint frequencies and one-half at interior frequencies. The tensor squared norm of any basis function is at least \(1/4\). For an error bounded by \(e\) at all nodes, discrete Parseval consequently bounds the coefficient Euclidean norm by \(2e\). The sum of their magnitudes is at most \(2(M_0+1)e\), which bounds the error everywhere as each basis function has absolute value at most one.

The interpolant is cheap to evaluate on a finer grid than the expensive physical nodes. For instance, take \(J\) equal intervals in each of \([0,\pi/2]\) and let \(b\) bound \(\max_{\rm grid}p\), \(B\) bound \(\max_{\rm grid}|p|\) on that finer grid. Classical trigonometric Bernstein inequalities give
\[
 \max p\le b+\frac{\beta}{1-\beta}B,\qquad
                    \beta=\frac{M_0^2\pi^2}{4J^2}<1.          \tag{2}
\]
To check this, take a maximum in the first variable at a fixed second variable and move to a closest grid point. The first derivative vanishes at the maximum by periodicity and the even reflections at the grid endpoints. The loss is at most \(\frac12(2M_0)^2\|p\|_\infty[\pi/(4J)]^2\). At the selected first grid coordinate, maximize in the second variable and apply the same bound. Applying the argument to both \(p\) and \(-p\) gives \(\|p\|_\infty\le B+\beta\|p\|_\infty\), and hence (2). An interval evaluation of the interpolant, or subdivision in its ordinary polynomial coordinates, gives the required bounds \(b,B\). [Bernstein inequality for trigonometric polynomials](https://publicatio.bibl.u-szeged.hu/3240/1/2150364.pdf#page=1)

If the right side of (2), plus the interpolation error \(2(M_0+1)e\) and the uniform scalar truncation error \(2F\delta_N(2+\delta_N)\), is strictly negative for all four functions, it certifies the sign for the entire octant. With \(N=37\) this procedure uses 1,521 expensive direction nodes. The finer grid can use only the reconstructed polynomial, for example \(J=150\) gives \(\beta<0.16\). The observed margins make these parameters plausible. Completing the certificate requires reusing the verified angular spectral vectors and radial enclosures to evaluate all the direction nodes with rigorous errors. In particular the existing one-direction coefficient file cannot be reused as direction-dependent data. No such node enclosures or global sign are claimed here. Were this sign certified, compactness of the direction sphere and the existing uniform inward continuation would give a common small-deformation tolerance at \(k=5\), with each individual experiment still using one prescribed plane wave.
