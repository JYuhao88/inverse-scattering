# The prescribed affine-radial benchmark at one traveling wave

Let \(D_\varepsilon\) be the solid with boundary
\[
    x=\operatorname{diag}(3,2,1)(1+\varepsilon\omega_1^2\omega_2^2)\omega,
    \qquad \omega\in S^2 .
\]
Fix \(k=5\), \(d=(1,1,1)/\sqrt3\), and the unit incident field \(e^{ikd\cdot x}\). Using the repository's written continuation and confinement results, there is \(\varepsilon_0>0\) such that for every \(|\varepsilon|<\varepsilon_0\) these full complex far-field data identify \(D_\varepsilon\) among all bounded smooth sound-soft domains with connected exterior. The proof gives an existence threshold. It gives no numerical lower bound for \(\varepsilon_0\).

## Why the finite certificate establishes the exclusion

1. Choose the fixed confocal core \(B\) at \(r=9/25\). Its semiaxes are \((\sqrt{8+r^2},\sqrt{3+r^2},r)\). Since \(9/25>1/(2\sqrt2)\), the [affine-radial continuation and confinement result](affine-radial-confocal-depth.md) yields convergence of both physical Cauchy traces on a collar of this surface. It also places any distinct matching smooth obstacle compactly inside \(B\) for sufficiently small deformation, using an intermediate radius strictly between the two bounds. This covers potential contact and protruding competitors in the preceding confinement step.
2. The empty core has \(\lambda_1(B)<25<\lambda_2(B)\). If a matching obstacle lies in \(B\), zero extend the two real quadratures of its physical field across that obstacle, then subtract their regular Helmholtz fillings of the empty core at the **same** frequency. On this pair of zero-trace differences, the core Dirichlet energy minus 25 times the mass equals the two-by-two measured flux-defect matrix \(Q\). A linear combination can kill the projection on the unique ground state. Its energy is then nonnegative. In particular \(Q\) cannot have two negative eigenvalues. This is a test at the original traveling wave with no restriction on shell eigenvalue multiplicity. [Core index proof](confocal-core-index-test.md)
3. For the exact reference at \(\varepsilon=0\), the [modal sign inequality](triaxial-core-modal-tail.md) puts every mode with \(\tau\ge25\) on the negative-semidefinite side. The full matrix is bounded above as a quadratic form by the sum \(Q_{\rm low}\) on the modes with \(\tau<25\). An independent finite rank count in the eight reflection sectors encloses every such mode. The [angular calculation](triaxial-core-finite-certificate.md) isolates 385 modes below a larger cutoff of a commuting operator, of which 282 pass \(\tau<25\). Complex outgoing data are fixed by the [upper-ray bound](triaxial-outgoing-terminal.md). The finite transfer encloses the outgoing slope at the physical wall and both real radial solutions at the core. Incident and derivative projections use the same physical amplitude and coordinate normalizations as the core energy form.
4. Running the [interval certificate](../experiments/certify_triaxial_core_sign.py) from scratch at round cutoff 38 and 128-bit precision gives the following outward intervals for the entries of \(Q_{\rm low}\).

   | Entry | Enclosure |
   |---|---:|
   | \(Q_{00}\) | \(-379.3929\pm 0.0000235\) |
   | \(Q_{01}\) | \(-9.47692\pm 0.00000655\) |
   | \(Q_{11}\) | \(-362.8616\pm 0.0000600\) |

   Gershgorin gives \(\lambda_{\max}(Q)\le\lambda_{\max}(Q_{\rm low})<-353.38\). The sign follows even after rounding the entry hypotheses to \(a\le-379\), \(|b|\le9.5\), \(c\le-362.5\), under which [Lean checks](../InverseScattering/ConfocalCoreIndex.lean) the bound \(-353(x^2+y^2)\) and the contradiction with a nonnegative quadrature. The independently [screened full matrix](triaxial-core-dtn-screening.md) includes further negative-semidefinite modes, so its entries differ from the certified upper matrix.

The free core DtN map is fixed and bounded at this energy. Convergence in step 1 therefore gives entrywise convergence of the actual matrix for \(D_\varepsilon\) to this strictly negative-definite reference matrix. Both eigenvalues stay negative for sufficiently small \(|\varepsilon|\). This contradicts step 2 for every distinct comparison.

For strict nesting, this also gives a wall test against the complete shell eigenspace for each proposed inner obstacle. Let \(P\) be the \(L^2(\partial D_\varepsilon)\) orthogonal projection onto the complex span of all outer Neumann traces of Dirichlet shell modes at 25. Write \(g\) for the physical outward flux. If \(Pg=g\), the [shell gluing theorem](../experiments/danus/single-wave-uniqueness/first-results/e377db8f0205219e.md) gives an equal-data comparator, which has just been excluded. Thus \(w=g-Pg\) is smooth and nonzero. Testing with \(\overline w\) annihilates every modal trace and gives \(\|w\|_2^2>0\) on the physical flux. Extend this smooth test off the wall with a compact tubular cutoff inside the inner exterior. Here the positive conclusion comes from the core and confinement proof; the projector alone provides no lower bound. The test depends on the proposed inner wall and on its full eigenspace.

## Scope and reproduction

The interval step covers the exact reference. Transfer to deformed shapes uses qualitative analyticity and the [reference inputs listed for the cold review](../experiments/danus/single-wave-uniqueness/affine-depth-review/input.json), including the reduced common-zero set and contact/confinement results. The [review](../experiments/danus/single-wave-uniqueness/affine-depth-review/verification.json) checked the transfer conditional on those inputs. The unrestricted question for arbitrary smooth references remains open in this project. The conclusion extends to a sufficiently small neighborhood of the specified \((k,d)\) by the same proof: the two strict core eigenvalue inequalities persist, the reference traces and free core DtN depend continuously on \((k,d)\), and the continuation and confinement hold uniformly on a compact parameter neighborhood. Every experiment still uses one prescribed wave. No angular aperture size is claimed here.

With python-flint, SciPy and NumPy installed, run from the repository root

    python experiments/certify_triaxial_core_sign.py

This regenerates the angular count, physical coefficients, radial enclosures and matrix in one process. The [run record](../experiments/triaxial-core-sign.txt) includes the environment, cutoffs and output. Binary64 diagonalization proposes trial vectors. The spectral count, residuals, trial normalization, ODE truncation and the accepted sign use Arb enclosures. The negative-definiteness certificate and the paper PDE dependencies have different verification scopes.
