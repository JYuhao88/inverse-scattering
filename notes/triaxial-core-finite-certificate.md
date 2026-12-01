# Finite angular enclosures for the triaxial core test

The core index test uses \(k=5\), \(d=(1,1,1)/\sqrt3\), the reference semiaxes \((3,2,1)\), and core confocal radius \(9/25\). The [angular checker](../experiments/certify_triaxial_core_angular.py) rigorously encloses a complete finite set of \(385\) real joint angular modes, along with both incident trace coefficients at the reference wall. Each computed mode comes with outward enclosures of its two angular eigenvalues. The angular enclosures, validated radial integration and signed high-mode estimate together certify a strict negative upper bound for the physical matrix. [Core index test](confocal-core-index-test.md) · [Floating-point screen](triaxial-core-dtn-screening.md)

## A scalar operator selects every potentially positive mode

Use the shifted confocal operators \(T,H\) with \(A=\operatorname{diag}(-8,-3,0)\), and write \((\tau,\eta)\) for their joint eigenvalues. The high-mode sign estimate applies when \(\tau\ge25\). Also \(\eta\le150\), since the kinetic form of \(H\) is nonpositive and its potential is \(150\omega_3^2\). Every remaining mode consequently belongs to
\[
 \mathcal L=T+H/20,\qquad
 \mathcal L<25+150/20<\Lambda=135/4 .
\]
The slightly larger scalar cutoff permits a separate exact count on each sector. Modes outside it, including at equality, can only contribute a negative-semidefinite term. The scalar operator is elliptic and preserves the eight real reflection sectors, so it has compact resolvent in each sector. Within a simple eigenspace of \(\mathcal L\) in one sector, smoothness and commutation give a real joint eigenfunction. Degeneracy of \(\mathcal L\) between distinct reflection sectors causes no ambiguity.

The degree-\(N\) round compression \(A_N\) of \(\mathcal L\) is an exact finite matrix. Its kinetic part is degree preserving and at degree \(n\) is bounded below by \(3n(n+1)/20\). Its potential equals
\[
 \frac{25}{4}\left(-11+8\omega_1^2+3\omega_2^2+\frac65\omega_3^2\right),
\]
with values in \([-245/4,-75/4]\). Thus the compressed tail \(C_N\) has lower bound \(L_N=3(N+1)(N+2)/20-245/4\). The off-diagonal block \(B_N\) from the finite space to the tail has norm at most \(85/4\), by subtracting the midpoint of the potential before taking this block. It vanishes on the complement of the last two retained degrees, by bandwidth. Let \(P_{\partial N}\) project onto those two degrees in the sector. Completing the square in the tail gives the Schur complement at \(\Lambda<L_N\) and the lower bound
\[
 A_N-\Lambda-B_N^*(C_N-\Lambda)^{-1}B_N
 \ \ge\
 A_N-\Lambda-\frac{(85/4)^2}{L_N-\Lambda}P_{\partial N}.
 \tag{1}
\]
In particular an \(M\)-dimensional complement on which the right side is positive bounds above the number of exact eigenvalues below \(\Lambda\) by \(\dim A_N-M\). The tail reduction uses the lower bound on \(C_N\) and exact bandwidth, without a spectral truncation estimate inferred from numerical convergence. [Global confocal operators](triaxial-confocal-input-audit.md#metric-separation-and-commutation) · [Signed high modes](triaxial-core-modal-tail.md)

## Arb residuals and eigenvalue count

Each exact degree matrix entry is assembled by two successive coordinate or angular-momentum actions on normalized spherical harmonics. These actions have square-root rational coefficients. The code evaluates them in Arb and changes to a real tesseral basis with the cosine and sine combinations
\[
 (Y_{nm}+(-1)^mY_{n,-m})/\sqrt2,\qquad
 (Y_{nm}-(-1)^mY_{n,-m})/(i\sqrt2).
\]
The modes with \(m=0\) are unchanged. The labels of the eight sectors are sine versus cosine, parity of \(m\), and parity of \(n+m\). The last is the reflection parity of \(\omega_3\).

Floating-point diagonalization proposes two sets of vectors. For (1), the complement proposal is checked by evaluating its finite congruence in Arb and testing all diagonal-dominance margins. Positivity of this Gram matrix proves the required complement dimension even if the proposed columns are not exactly orthogonal. Next the low Ritz proposals \(v_j\) of \(A_N\) are normalized as exact binary64 vectors, with the normalization covered by Arb, and each residual \(E_j=\|(\mathcal L-\lambda_j)v_j\|_2\) is enclosed using all rows through degree \(N+2\). There are no further residual rows. The spectral theorem places an exact eigenvalue in each disjoint interval \([\lambda_j-E_j,\lambda_j+E_j]\) below \(\Lambda\). Since the interval count equals the upper bound from (1), these are all the exact eigenvalues below \(\Lambda\) and each is simple within its sector.

Let \(g_j\) be the certified distance of the proposed center \(\lambda_j\) from all unmatching spectral intervals and from \([\Lambda,\infty)\). The spectral theorem also gives
\[
 \|(I-P_j)v_j\|\le E_j/g_j=:s_j,\qquad
 \|Y_j-v_j\|\le\sqrt2\,s_j
\]
for the normalized real exact eigenfunction \(Y_j\) with positive overlap, where \(P_j\) is its line projection. Each true joint eigenvalue is then within
\(\|(T-\widehat\tau_j)v_j\|/\sqrt{1-s_j^2}\) of its proposed \(\widehat\tau_j\), and similarly for \(H\) and \(\widehat\eta_j\). This follows by pairing the appropriate full-space residual with \(Y_j\). No boundedness of \(T\) or \(H\) on the infinite tail is assumed.

## Incident trace and export

At the reference wall \(r=1\), put \(w=M d=(3,2,1)/\sqrt3\). The trace \(I=e^{ik w\cdot\omega}\) has round coefficient
\[
 4\pi i^n j_n(k\|w\|)\overline{Y_{nm}(w/\|w\|)} ,
\]
from the plane-wave expansion. Its radial derivative is exactly \(ik((\omega_1/3+\omega_2/2+\omega_3)/\sqrt3)I\). The same coordinate action computes this derivative's round coefficients from the incident coefficients at adjacent degrees. The checker evaluates the Bessel and Ferrers values in Arb, supplies the tesseral phases, and adds \(\sqrt2\,s_j\|I\|_2\) or \(\sqrt2\,s_j\|I'\|_2\) to cover the difference from the exact joint mode. It uses \(\|I\|_2=\sqrt{4\pi}\) and \(\|I'\|_2\le5\sqrt{4\pi}\). [Plane-wave expansion](https://dlmf.nist.gov/10.60.E7) · [Spherical harmonic normalization](https://dlmf.nist.gov/14.30.E1)

At \(N=38\) the eight certified counts, in sector order \(000,001,010,011,100,101,110,111\), are \(56,51,49,46,45,41,50,47\). The smallest finite complement positivity margin exceeds \(0.037\), and every \(s_j<5.6\times10^{-8}\). To reproduce the checks and export the intervals, run using NumPy, SciPy and python-flint.

    python3 experiments/certify_triaxial_core_angular.py --degree 38 \
      --output /tmp/triaxial-core-angular.json

The JSON gives the cutoff degree, wavenumber, sector, \(z\)-parity, joint eigenvalues, and real and imaginary components of both incident coefficients. The latter are enclosed as Arb decimal interval strings; the exporter checks that parsing each string contains its original ball. The incident coefficients use a common sign choice for \(Y_j,\tau_j,\eta_j\) within every record. Changing the sign of the normalized angular function changes both incident coefficients by the same sign and leaves its matrix contribution invariant. The outgoing radial logarithmic derivative and the signed interior regular ratio can now be evaluated in interval arithmetic for every retained mode.

## End-to-end enclosure

Of the \(385\) exact angular lines below \(135/4\), the interval test retains \(282\) with \(\tau<25\). All other modes have the signed-tail estimate. For each retained line the total-field wall radial derivative is \(I'_j-I_j O'_j(1)/O_j(1)\), where \(O_j\) is the physical outgoing mode. The regular interior solution at the core uses the parity-specific real initial conditions at \(r=0\). The [outgoing terminal enclosure](triaxial-outgoing-terminal.md) and the [Arb radial transfer](../experiments/certify_triaxial_radial_transfer.py) enclose all the ratios, with the denominators separated from zero in the run. The finite physical sum, including the \(\sqrt{D(9/25)}\) surface factor, is enclosed entrywise by
\[
 \begin{aligned}
 Q^{\rm fin}_{00}&\in -379.3929\ \pm 2.35\times10^{-5},\\
 Q^{\rm fin}_{01}&\in -9.47692\ \pm 6.55\times10^{-6},\\
 Q^{\rm fin}_{11}&\in -362.8616\ \pm 6.00\times10^{-5}.
 \end{aligned}
\]
Gershgorin gives \(\lambda_{\max}(Q^{\rm fin})<-353.38\). Since \(Q\preccurlyeq Q^{\rm fin}\), this certifies the negative definiteness needed by the [measured core index test](confocal-core-index-test.md#the-index-of-a-measured-flux-defect). The retained calculation uses the same-energy Helmholtz free DtN map. [End-to-end checker](../experiments/certify_triaxial_core_sign.py)
