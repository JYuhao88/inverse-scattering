# A certified core gap for every incidence direction at \(k=5\)

For the triaxial reference with semiaxes \((3,2,1)\), let \(B\) be the fixed confocal core at \(r_0=9/25\). Let \(Q(d)\) be the two-real-quadrature core matrix of the reference total field under the unit plane wave \(e^{5id\cdot x}\), \(d\in S^2\). The free Dirichlet-to-Neumann map in \(Q(d)\) is taken at the same Helmholtz frequency. The interval certificate below proves
\[
                     \lambda_{\max}(Q(d))<-41\qquad(d\in S^2).
\]
Together with \(\lambda_1(B)<25<\lambda_2(B)\), this excludes every smooth sound-soft comparator compactly contained in \(B\) with the same datum. Confinement and uniform continuation then give one \(\varepsilon_0>0\) such that, for all \(|\varepsilon|<\varepsilon_0\) and **each individual** \(d\in S^2\), the wall
\[
 x=\operatorname{diag}(3,2,1)(1+\varepsilon\omega_1^2\omega_2^2)\omega
\]
is determined among bounded smooth sound-soft obstacles with connected exterior by the full complex far field for that wave. No numerical value of \(\varepsilon_0\) is claimed. [Core index test](confocal-core-index-test.md) · [Continuation and confinement](affine-radial-confocal-depth.md) · [Interval checker](../experiments/certify_triaxial_core_directions.py)

## The incident kernel commutes with both angular operators

Use shifted confocal coordinates with \(A=\operatorname{diag}(a_1,a_2,a_3)=\operatorname{diag}(-8,-3,0)\) and \(M(r)=(r^2I-A)^{1/2}\). Write \(T,H\) for the angular operators on the unit sphere. Their scaled forms are
\[
 4T=-\Delta_{S^2}+k^2 V,\quad
 4H=-\sum_i a_i L_i^2+k^2 W,\quad
 V(\omega)=\operatorname{tr}A-\omega\cdot A\omega,\quad
 W(\omega)=\sum_{(i,j,\ell)\ \mathrm{cyclic}}a_j a_\ell\,\omega_i^2,
\]
where \(L_i=(e_i\times\omega)\cdot\nabla_{S^2}\). For any real \(r>0\), put
\[
 K_r(\omega,d)=e^{ik\omega\cdot M(r)d}.
\]
For \(T\), applying \(-\Delta_\omega\) gives the coefficient
\[
 k^2\bigl(|Md|^2-(\omega\cdot Md)^2\bigr)+2ik\,\omega\cdot Md .
\]
The linear and scalar-product terms are symmetric in \(\omega,d\), and
\[
 |Md|^2-|M\omega|^2+V(\omega)-V(d)=0
\]
by \(M^2=r^2I-A\). Thus \(T_\omega K_r=T_d K_r\).

For \(H\), write \(M=\operatorname{diag}(m_i)\) and \(P=\omega\cdot Md\). We have
\[
 L_iP=(\omega\times Md)_i,\qquad
 L_i^2P=(\omega_i e_i-\omega)\cdot Md.
\]
In \(H_\omega K_r-H_d K_r\), the terms linear in \(ik\) cancel since the second displayed expression is unchanged on swapping \(\omega,d\). Dividing the remaining coefficient by \(k^2/4\), the difference of weighted rotation squares is
\[
 \sum_{(i,j,\ell)\ \mathrm{cyclic}}
  a_i(a_j-a_\ell)(\omega_j^2 d_\ell^2-\omega_\ell^2 d_j^2).
\]
Indeed the mixed product cancels in each squared difference and \(m_\ell^2-m_j^2=a_j-a_\ell\). To compute \(W(\omega)-W(d)\), insert \(\sum d_i^2=\sum\omega_i^2=1\). The coefficient of \(\omega_j^2d_\ell^2\) for \(j\ne\ell\) is \(a_i(a_\ell-a_j)\), with \(i\) the remaining index. This cancels the rotation-square difference. Hence \(H_\omega K_r=H_d K_r\). These equalities persist after differentiating in \(r\). [Confocal angular forms](triaxial-confocal-input-audit.md#metric-separation-and-commutation)

The kernel integral commutes with \(T,H\) by integration by parts. It preserves each of the eight full coordinate-reflection sectors because \(M\) commutes with each coordinate reflection and the kernel is invariant under simultaneous reflection of \(\omega,d\). The scalar angular checker certifies that each retained eigenvalue of \(\mathcal L=T+H/20\) is simple **within its sector**. For a corresponding real unit mode \(Y_j\), the incident coefficients therefore factor exactly as
\[
 \int_{S^2}K_r(\omega,d)Y_j(\omega)\,d\omega=c_j(r)Y_j(d),\qquad
 \int_{S^2}\partial_r K_r(\omega,d)Y_j(\omega)\,d\omega=c_j'(r)Y_j(d).
 \tag{1}
\]
This does not require a joint eigenvalue to be simple across different reflection sectors. [Certified angular count and simplicity](triaxial-core-finite-certificate.md)

## Certified mode values and complex wall coefficients

Use the normalized real Ritz trial \(v_j\) of degree at most \(N=38\) in the same sector as \(Y_j\), with the sign of \(Y_j\) chosen by positive overlap. Let \(\lambda_j^0\) be the proposed \(\mathcal L\) eigenvalue center. Write \(E_j\) for the full-space residual bound and \(s_j\) for the certified bound on the norm of the complement of the true spectral line in \(v_j\). Then \(\|Y_j-v_j\|_2\le \rho_j:=\sqrt2\,s_j\) and \(|\lambda_j-\lambda_j^0|\le E_j\). Split \(\mathcal L=\mathcal K+V_{\mathcal L}\) into degree-preserving kinetic part and potential. On each degree, \(\mathcal K\) is at least \(3/20\) times the round Laplacian with positive sign, and \(\|V_{\mathcal L}\|_\infty\le245/4\). Therefore
\[
 \|(1-\Delta_{S^2})(Y_j-v_j)\|_2
 \le \rho_j+\frac{20}{3}\bigl(2E_j+(|\lambda_j^0|+245/4)\rho_j\bigr).
\]
Here \((\mathcal L-\lambda_j^0)(Y_j-v_j)\) has norm at most \(2E_j\). The kinetic estimate bounds the \(L^2\) norm of \(-\Delta_{S^2}\) applied to the error, because the round cutoffs reduce the kinetic part. The addition theorem gives a uniform point-evaluation bound on the resulting Sobolev norm. Its squared constant is at most \(1/(2\pi)\), since
\[
 \sum_{n\ge0}\frac{2n+1}{(1+n(n+1))^2}
 \le 1+\sum_{n\ge1}\left(\frac1{n^2}-\frac1{(n+1)^2}\right)=2.
\]
Dividing the preceding Sobolev bound by \(\sqrt{2\pi}\) yields the certified \(e_j\ge\sup_{S^2}|Y_j-v_j|\) used by the program. [Spherical addition theorem](https://dlmf.nist.gov/14.30.E9)

The checker uses a fixed finite set of rational stereographic directions and, for each low mode, chooses one with a certified \(|Y_j(d_*)|>1/10\). It evaluates the two incident coefficients at that direction by the plane-wave spherical Bessel expansion and exact coordinate multiplication. The Ritz-to-mode errors in the two incident projections are at most \(\sqrt{4\pi}\rho_j\) and \(5\sqrt{4\pi}\rho_j\). Dividing the physical incident wall slope after subtraction of the outgoing scattered part by the real \(Y_j(d_*)\) encloses the complex number
\[
       b_j=c'_j(1)-\frac{O'_j(1)}{O_j(1)}c_j(1),
\]
where \(O_j\) is the physical outgoing separated mode. By (1), the actual total-field wall derivative coefficient for any \(d\) is \(b_j Y_j(d)\). The computation retains both real and imaginary parts of \(b_j\), including their mixed product in the off-diagonal entry of the matrix. [Plane-wave projection formula](triaxial-core-finite-certificate.md#incident-trace-and-export) · [Outgoing terminal enclosure](triaxial-outgoing-terminal.md)

Let \(S_j\) be the real radial solution with \(S_j(1)=0,S'_j(1)=1\). Let \(R_j\) be the free interior regular solution selected by the angular \(z\)-parity. Set
\[
 b_j^{\rm vec}=(\Re b_j,\Im b_j)^\top,\qquad
 h_j=\sqrt{D(r_0)}\,S_j(r_0)\bigl(S'_j(r_0)-S_j(r_0)R'_j(r_0)/R_j(r_0)\bigr).
\]
The actual matrix is bounded above by the exact finite sum
\[
 Q_{\rm low}(d)=\sum_{\tau_j<25} h_j\,b_j^{\rm vec}(b_j^{\rm vec})^\top\,Y_j(d)^2,
 \qquad Q(d)\preceq Q_{\rm low}(d).
 \tag{2}
\]
The omitted terms are negative semidefinite and this property is independent of \(d\). The interval calculation covers the outgoing slope, \(S_j\), and the regular core ratio for all 282 remaining modes. [Signed high-mode tail](triaxial-core-modal-tail.md) · [Validated radial transfer](../experiments/certify_triaxial_radial_transfer.py)

## From the tensor grid to the whole sphere

The four scalar Gershgorin forms of \(Q_{\rm low}\) are \(Q_{{\rm low},00}\pm Q_{{\rm low},01}\) and \(Q_{{\rm low},11}\pm Q_{{\rm low},01}\). For each form replace \(Y_j(d)^2\) in (2) by \(v_j(d)^2\), keeping the same exact interval-enclosed scalar radial and wall coefficient weight. This defines a real polynomial proxy \(F\) on \(S^2\) of degree at most \(2N\). The uniform error in this replacement, after summing the weighted mode bounds, uses
\[
 |Y_j(d)^2-v_j(d)^2|
 \le e_j\bigl(2(N+1)/\sqrt{4\pi}+e_j\bigr).
\]
The bound on \(v_j\) follows directly from its unit angular \(L^2\) norm and the addition theorem. In spherical angles \((\theta,\phi)\) each proxy has real trigonometric degree at most \(2N\) separately in each variable. It is even and \(\pi\)-periodic in each, by the coordinate-reflection parity of each squared trial.

Use the tensor grid \(\theta,\phi=\pi i/(2J)\), \(i=0,\ldots,J\). In one variable a maximum of the absolute value satisfies \(F'=0\), unless the polynomial is identically zero. A nearest grid point is within \(\pi/(4J)\), including at the endpoints by the reflection symmetry. Applying the trigonometric Bernstein inequality twice gives \(\sup|F''|\le(2N)^2\sup|F|\). Hence the one-variable sample maximum of the absolute value captures a fraction at least \(1-\beta\), where \(\beta=(2N\pi/(4J))^2/2\). Applying this estimate in each variable gives
\[
                 \|F\|_\infty\le\frac{\max_{\rm grid}|F|}{(1-\beta)^2}.
\]
For the one-sided maximum, start at a point maximizing \(F\). Move the first variable to its closest grid point, which loses at most \(\beta\|F\|_\infty\) because the derivative at the maximum vanishes. Then maximize over the second variable with the chosen first variable fixed and move that maximum to its closest grid point, with the same loss bound. Thus
\[
     \max_{S^2} F\le\max_{\rm grid}F+
                       2\beta\,\frac{\max_{\rm grid}|F|}{(1-\beta)^2}.
\]
All nodal values are computed in Arb, using the separation of the tesseral harmonic into its polar factor and azimuthal sine or cosine. No interpolation assumptions about the exact nonpolynomial eigenmodes enter the grid estimate. [Trigonometric Bernstein inequality](https://doi.org/10.4213/sm9822e) · [Incidence forms and earlier screening](triaxial-core-incidence.md)

With \(N=38,J=150\), the four outward whole-sphere bounds, including the uniform proxy errors, are respectively less than \(-57.93,-64.76,-41.41,-48.07\). A convenient common certified upper bound is \(-41\). The largest Arb radius for any nodal proxy evaluation is below \(2.61\times10^{-5}\), and the largest uniform proxy error is below \(0.000431\). Combining (2) with Gershgorin proves the displayed physical gap.

## Reproduction and transfer to perturbed walls

Run from the repository root with Python, NumPy, SciPy and python-flint.

    python3 experiments/certify_triaxial_core_directions.py --grid 150

The run used Python 3.12.3, python-flint 0.9.0, NumPy 2.5.5, SciPy 1.18.1 and 128-bit Arb precision with one BLAS thread. It completed in 26.11 seconds wall time on the test machine. The angular Ritz vectors serve as binary64 proposals. Spectral count, residuals, pointwise error, all nodal evaluations, radial data and the final inequalities use interval bounds.

The actual physical Cauchy traces on the fixed core wall converge uniformly in incidence as \(\varepsilon\to0\), by the inward continuation estimate on the confocal shell. The core DtN map is bounded at \(25\), so the negative matrix margin persists uniformly for the perturbed fields. Every distinct comparison is confined strictly inside the same core, and the core quadratic form has a single negative Dirichlet direction. This proves the claimed single-wave uniqueness for each incidence. Joint continuity and the strict core spectral gaps also give a qualitative open frequency interval about \(k=5\) with the same conclusion and a common sufficiently small shape tolerance. This interval does not require recomputing the certificate at other frequencies. [Affine-radial transfer](affine-radial-benchmark-certificate.md) · [Measured index obstruction](confocal-core-index-test.md#the-index-of-a-measured-flux-defect)
