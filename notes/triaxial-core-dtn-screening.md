# Numerical screening of the two-quadrature triaxial core test

For the sound-soft ellipsoid with semiaxes \((3,2,1)\), take \(k=5\) and incidence \(d=(1,1,1)/\sqrt3\). This computation screens the matrix \(Q\) in the [confocal core index test](confocal-core-index-test.md). The free Dirichlet-to-Neumann map is the **Helmholtz** map at \(k=5\) on the empty core \(B\). Chart radius \(r=9/25=0.36\) is the value for which that test proves \(\lambda_1(B)<25<\lambda_2(B)\).

At maximum round degree \(30\), the matrix at \(r=0.36\) is approximately
\[
 Q =
 \begin{pmatrix}
   -380.35267455 & -9.47755872\\
   -9.47755872 & -363.17277403
 \end{pmatrix} .
\]
The coordinates are the real and imaginary parts of the physical total field under unit incident amplitude. The eigenvalues are approximately \(-384.55379011\) and \(-358.97165847\). This is floating-point evidence for a two-negative-direction obstruction.

| Round degree | Core radius | Smaller eigenvalue | Larger eigenvalue |
| ---: | ---: | ---: | ---: |
| 22 | 0.360 | \(-384.553941\) | \(-358.971795\) |
| 26 | 0.360 | \(-384.553790\) | \(-358.971659\) |
| 30 | 0.360 | \(-384.553790\) | \(-358.971658\) |
| 30 | 0.357 | \(-391.672166\) | \(-365.890897\) |
| 30 | 0.355 | \(-396.486067\) | \(-370.565041\) |

The table uses angular mix \(0.047\) and outgoing starting height \(8\). Changing the height to \(12\) preserves the displayed entries. With mix \(0.071\), the two degree-30 matrices agree to the shown precision. The unsymmetrized real matrices had antisymmetric parts below \(7\times10^{-13}\) in maximum entry norm in the tested runs. At degree 30, the largest compressed joint mode residual for columns whose total-field amplitude exceeds \(10^{-4}\) of the maximum was \(1.5\times10^{-3}\) or less. The diagnostics and convergence table do not bound the omitted modes or the truncation uncertainty. [Runnable screen](../experiments/screen_triaxial_core_dtn.py)

The [separate interval certificate](affine-radial-benchmark-certificate.md) supplies a rigorous upper bound for the full physical matrix at the benchmark.

## Normalizations and reproduction

The code builds the two confocal angular matrices in complex round spherical harmonics. Their multiplication potentials for the shifted \(A=\operatorname{diag}(-8,-3,0)\) are \(k^2(-11+8\omega_1^2+3\omega_2^2)/4\) and \(6k^2\omega_3^2\). The second-order terms use the round Laplacian and the standard rotation matrices. In each \(z\)-reflection sector it diagonalizes a linear combination of the two truncated matrices, then uses the diagonal entries of each operator separately. Changing that combination probes the effect of finite-cutoff commutation errors. [Confocal operators](triaxial-confocal-input-audit.md)

For each approximate joint eigenvalue pair \((\tau,\eta)\), integrate
\[
 Dv''+\tfrac12 D'v'+(k^2r^4-4r^2\tau+4\eta)v=0,
 \qquad D=(r^2+8)(r^2+3).
\]
The outgoing logarithmic derivative at the wall \(r=1\) is approximated by starting at \(1+ih\) with \(v=1\), \(v'=ik-1/(1+ih)\), and integrating down to the real wall. This uses the outgoing asymptotic slope along the upper complex ray. The effect of this finite-height initialization is tested by the second starting height. The total-field initial value at the wall is zero, and its derivative is the incident radial derivative coefficient minus the incident value coefficient times that outgoing logarithmic derivative. Both incident coefficients are projected by angular quadrature.

The interior filling at the same \(k\) uses the regular radial initial conditions \((v,v')=(1,0)\) or \((0,1)\) at \(r=0\), according to whether the angular eigenfunction is even or odd under \(z\)-reflection. These choices match the two physical faces of the disk when written in signed confocal coordinates. The resulting individual physical fields are bounded at the rim and extend by the removable-curve argument. In a nonresonant core the regular radial ratio \(v'(r)/v(r)\) is therefore the chart DtN entry. For the physical trace pairing, \(\partial_r X\) is outward normal and
\[
                         \frac{dS}{|\partial_r X|}=\sqrt{D(r)}\,d\omega .
\]
Thus the code pairs radial derivatives with real quadratures on the round sphere and multiplies by \(\sqrt{D(r)}\). [Signed chart and removable rim](triaxial-focal-disk.md)

Run with NumPy and SciPy from the repository root.

    python3 experiments/screen_triaxial_core_dtn.py \
      --degree 22 26 30 --height 8 12 --mix 0.047 0.071 --rtol 4e-11

The script limits BLAS threads to one. The test also prints the matrix before subtracting the interior DtN form. Its negativity alone has no index implication at this energy because the interior DtN form can be indefinite.

## A route to an enclosure of the sign

An exact high-mode sign bound could avoid estimating the magnitude of the full outgoing tail. For large degree the separated potential in the selfadjoint form is positive on \(0\le r\le1\), by the angular deficit estimate. The real radial mode \(S\) with \(S(1)=0,S'(1)=1\) then has \(S(r)<0<S'(r)\) for \(0<r<1\). The regular interior branch \(R\) is positive there with \(R'\ge0\), for either choice of parity. In an exact real joint basis the contribution of a high mode to \(Q\) is the scalar
\[
 \sqrt{D(r)}\,S(r)\bigl(S'(r)-R'(r)S(r)/R(r)\bigr)<0
\]
times the positive semidefinite outer product of the two real wall-derivative coefficients. An exact finite-mode sum therefore bounds the full matrix from above once the high-degree cutoff is justified. A certified sign requires angular mode and radial error bounds for that finite sum. [High-degree angular deficit at the radial endpoint](convex-comparisons-near-triaxial.md#convex-compactness-and-exclusion-of-a-flat-limit)
