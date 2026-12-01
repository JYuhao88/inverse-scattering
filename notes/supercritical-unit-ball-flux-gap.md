# A far-field gap for a probe with one low Dirichlet mode

At \(k=6\), in units where the reference ball has radius one, there exists \(\delta>0\) such that
\[
 \|u^\infty_C(\cdot;d)-u^\infty_{B_1}(\cdot;d)\|_{L^2(S^2)}
 \ge\delta
\]
for every incident direction \(d\) and every bounded smooth sound-soft competitor with connected exterior and \(\overline C\subseteq\overline B_{11/15}(0)\). The size of \(\delta\) is implicit. In particular, for sufficiently thin [analytic polar spikes](analytic-axial-spike-at-six.md) at axial incidence, a same-data comparison must extend beyond radius \(11/15\) while missing some part of the central \(1/3\)-ball. These conditions still allow a strictly contained competitor.

The probe at \(r=11/15\) has \(t=kr=22/5>\pi\). One interior eigenmode lies below the test energy, so a single negative real quadratic value can be compatible with an exact match. The two real phases supplied by the one incident traveling wave give a two-dimensional test with two strictly negative directions.

## The matrix for the unit ball

Use \(b=6\), \(h_l=j_l+i y_l\), and the \(e^{ikr}A/r\) convention. With axis \(d\), the total field of the unit ball has coefficient
\[
 (2l+1)i^l\frac{i}{h_l(b)}
 \big[y_l(b) j_l(kr)-j_l(b)y_l(kr)\big]
\]
in front of \(P_l(d\cdot\omega)\) on the outgoing continuation for \(r>0\). The two real quadratures of each coefficient thus have a common real radial factor. Using the spherical Wronskian and the free interior DtN multiplier \(k j_l'(t)/j_l(t)\), the contribution to the two-phase matrix of the true normal flux minus that of the regular filling, scaled by \(k/(4\pi)>0\), is
\[
 D_l\,v_lv_l^\mathsf T,\quad
 D_l=(2l+1)\frac{j_l(b)^2\,y_l(t)/j_l(t)-j_l(b)y_l(b)}
                         {j_l(b)^2+y_l(b)^2},\qquad
 v_l=\frac{(\Re,\Im)\{i^{l+1}[j_l(b)-i y_l(b)]\}}
                {\sqrt{j_l(b)^2+y_l(b)^2}} .
\]
The factor \(4\pi/(2l+1)\) in the underlying surface integral is the squared angular norm of \(P_l\). The phase vector sign can be reversed without changing the matrix. At even and odd \(l\), respectively, it is proportional up to sign to \((y_l(b),j_l(b))\) and \((-j_l(b),y_l(b))\). [Scalar Wronskian calculation](physical-core-flux-at-six.md)

Summing through \(l=6\) gives
\[
 -21<M_{11}<-20,\qquad 6<M_{12}<7,\qquad -38<M_{22}<-37 .
\]
The largest eigenvalue is therefore less than \(-13\). The [exact rational certificate](../experiments/certify_unit_ball_core_flux.py) evaluates the degree-60 sine and cosine Taylor polynomials at \(6,22/5\), adds an absolute remainder \(x^{61}/61!\) to both sides, and propagates the intervals through the elementary spherical recurrence. The seed formulas are \(j_0=\sin(x)/x,\ j_1=\sin(x)/x^2-\cos(x)/x,\ y_0=-\cos(x)/x,\ y_1=-\cos(x)/x^2-\sin(x)/x\). For either sequence \(z_{l+1}=((2l+1)/x)z_l-z_{l-1}\). The certificate also gives \(j_1(22/5)>0\). Every \(D_l\) with \(l\ge7\) is negative: the first unit-ball Dirichlet eigenvalue in that sector is at least \(\pi^2+l(l+1)>36\) by the transformed radial form. Hence \(j_l\) has no positive zero through 6, and \((y_l/j_l)'=1/(x^2j_l(x)^2)>0\). All later partial sums obey the same negative matrix bound.

There is just one Dirichlet eigenvalue below \(t^2\) in the unit ball and none equal to \(t^2\). In degree zero the positive roots are \(n\pi\). In degree one, \(\sin x-x\cos x\) increases on \((0,\pi)\), decreases on \((\pi,t)\), and is still positive at \(t\). Higher degrees have at least the first degree-one radial eigenvalue. All inequalities involved here are strict. Enlarge the probing radius slightly from \(r\) to \(r'\) so that \(6r'<6\), the first degree-one root still exceeds \(6r'\), and the partial matrix through degree six is still negative definite by continuity. This places every closed comparison in the open probing ball, including those initially touching radius \(r\).

## Why the sign survives convergence of far fields

For an actual comparison strictly inside the probe, take the real and imaginary total fields, extend them by zero through its solid, and subtract the regular free interior solutions with their respective Dirichlet data at the probe sphere. The differences have zero trace there. Orthogonality to the free lifts for the shifted energy identifies the two-phase defect matrix with the shifted-energy Gram matrix of those two differences. Its negative index is at most one by min–max on the probe ball.

Suppose a sequence of such comparisons had far fields tending to the ball datum in \(L^2(S^2)\). After rotating one may fix \(d\), since the balls are centered. For a fixed finite harmonic cutoff all entries of the matrix tend to the target entries. To pass the inequality through infinitely many degrees, use the sign of the singular radial branch. For a unit real phase of the field and a real orthonormal harmonic, write its radial coefficient as \(a j_l+b' y_l\), with \(a,b'\) real. Its unscaled defect equals
\[
 k^{-1}\big(a b'+b'^2\,y_l(kr')/j_l(kr')\big).
\]
Here \(|a|\) is bounded by the sum of the moduli of the incident regular coefficient and the outgoing coefficient. The latter is \(k\) times the modulus of the corresponding measured far-field coefficient. For large \(l\), \(\mu_l=-y_l(kr')/j_l(kr')>0\) grows faster than any power of \(l\). Completing the square bounds that harmonic's positive contribution by \(|a|^2/(4k\mu_l)\). The sum of squared regular incident coefficients at degree \(l\) is \(4\pi(2l+1)\) for one normalized plane wave. The outgoing coefficients have uniformly bounded squared sum since the far fields converge in \(L^2\). Consequently the full tail has a uniform *upper* bound tending to zero as the cutoff grows, simultaneously in every unit real phase. For each actual competitor the sphere lies a positive distance beyond its support, justifying the modal flux expansion. [General far-field index criterion](far-field-spectral-index-upper-limit.md) · [Fixed-argument Bessel asymptotics](https://dlmf.nist.gov/10.19.i)

Choose a finite cutoff large enough for this upper tail to be smaller than the strict limiting negative margin. Every target partial matrix beyond degree six has both eigenvalues negative with that margin, since the omitted target terms have nonpositive sign. Finite-mode convergence now forces two negative directions for every sufficiently late comparison, contrary to the index bound of one. This proves the uniform gap. The argument requires neither a uniform forward resolvent bound on the comparison class nor continuation of their varying Cauchy data into the core. The [separate scalar test](physical-core-flux-at-six.md) operates in a probe below its first eigenvalue and gives a positive gap for radius \(0.52\).


The [native mathematical review](../experiments/danus/single-wave-uniqueness/benchmark-results/e56a7f350fe2c893.md) includes the full rational interval tables for the finite matrix. The [DevCloud receipt](../experiments/devcloud/20261201T164014Z-23ceecc8/run.log) records execution of the separate exact Python certificate.
