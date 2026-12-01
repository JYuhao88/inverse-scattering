# Ball data distinguish a half-radius core with thin protrusions up to \(ka=91/20\)

Scale lengths by the reference radius \(a\), so the ball has radius one and its dimensionless wavenumber is \(k\). Fix a compact set \(\Gamma\) of three-dimensional Lebesgue measure zero such that \(H=\overline B_{1/2}\cup\Gamma\) has connected complement. Fix a compact interval \(I\subset(0,91/20]\). There are \(\epsilon,\sigma>0\) such that
\[
  \|A_D(\cdot;k,d)-A_C(\cdot;k,d)\|_{L^2(S^2)}\ge\sigma
  \qquad (k\in I,\ d\in S^2)
\]
whenever \(B_{1-\epsilon}\subset D\subset B_{1+\epsilon}\) and \(\overline C\subset\{x:\operatorname{dist}(x,H)<\epsilon\}\). Both solids are bounded, connected and smooth, sound-soft, with connected exteriors. The constants may depend on \(I,\Gamma\). If the Newtonian capacity normalized by \(\operatorname{cap}(\overline B_r)=r\) satisfies \(\operatorname{cap}(H)<1\), the conclusion holds on the **entire** interval \(0<k\le91/20\). No derivative or forward resolvent bound on the comparison is used.

For example one can attach to the core finitely many smooth arcs that cross the reference sphere, provided the complement stays connected. Such arcs have zero Newtonian capacity (a logarithmic cutoff around a finite smooth arc has vanishing Dirichlet energy). This permits arbitrarily placed smooth thin protrusions along any such fixed arcs all the way down to zero frequency. On positive compact bands the result even allows a plate of positive capacity, such as a planar disk of radius two centered at the origin and attached to the core. The complement of the core and disk is connected: move radially away in either open half-space and go around the common bounding sphere. Taking a smooth solid approximating a thickened plate gives crossing examples. The wave direction is unrestricted.

## A trial space observed on a whole radial collar

Suppose there is a sequence of paired patterns with discrepancy tending to zero and \(\epsilon_j\to0\). Choose limits of \(k_j,d_j\) with \(k_*>0\) first. Apply the normalized real-quadrature argument of the [missing-cap proof](near-ball-missing-cap-gap.md#real-phases-of-the-physical-fields). The same proof gives a real two-dimensional space \(V\subset H^1_0(B_1)\) with Rayleigh quotients at most \(k_*^2\). Here is the change of geometry. The two normalized limits are orthonormal on a common enclosing ball \(B_L\). Their individual restrictions equal a real quadrature of the outgoing ball total \(U\) on \(B_L\setminus H\), since compact tests eventually miss the obstacles there, the far expansion identifies each phase on the outer annulus, and unique continuation applies. Paths can be kept in \(B_L\) by replacing excursions beyond a sphere containing \(H\) by paths along that sphere. Since \(\Gamma\) has measure zero, the identification holds almost everywhere on the **whole** shell \(1/2<r<L\), with equality of weak gradients there. In particular the limits have zero trace on the unit sphere. Subtracting the energy of the known exterior of \(B_1\) from the physical flux on a fixed free sphere gives the claimed Rayleigh bound for every real combination. A combination vanishing on \(B_1\) has zero ball quadrature on the inner collar, hence zero phase coefficient by continuation out to the nondecaying incident wave. It then vanishes on \(B_L\), proving independence of the two restrictions. This uses the full \(L^2\) far field and makes no assumption about the topology of a sequence of comparison exteriors beyond their individual admissibility.

When \(k_*=0\), uniform static asymptotics in a fixed box give the comparison pattern \(-\operatorname{cap}(\overline C_j)+O(k_j)\). Continuity of Newtonian capacity from above for compact sets gives \(\limsup_j\operatorname{cap}(\overline C_j)\le\operatorname{cap}(H)\), whereas the squeezed reference capacities tend to one. This proves the separate low-frequency claim under its stated capacity assumption. [Fixed-box static estimate](near-ball-missing-cap-gap.md#static-limit-and-scope)

## Comparing a dipole with the two physical quadratures

Let \(\kappa\) be the first positive root of \(j_1\), \(P\) the real three-dimensional dipole eigenspace of the unit Dirichlet ball at \(\kappa^2=\lambda_2\), and \(\lambda_5\) the next level, counting multiplicity. Select \(v\in V\) of norm one perpendicular to the ground state. All norms in this calculation use angular probability measure \(d\omega/(4\pi)\) and volume \(r^2\,dr\,d\omega/(4\pi)\). Set \(p=\Pi_Pv,\ w=v-p\). On the collar \(J=(1/2,19/20)\), \(v\) equals a function in the real span \(S\) of \(\operatorname{Re}U,\operatorname{Im}U\). If every unit dipole has distance at least \(\beta\) from \(S\) in the collar norm, contraction of restriction gives \(\|w\|\ge\beta\|p\|\). Orthogonality and the spectral theorem therefore imply
\[
 k_*^2\ \ge\ \|\nabla v\|^2\ \ge\
       \frac{\kappa^2+\lambda_5\beta^2}{1+\beta^2}.
 \tag{1}
\]
The [Lean projection and energy lemmas](../InverseScattering/CapDipoleAngle.lean) verify this Hilbert-space step with the restriction and the spectral energy bound as inputs.

The dipole root belongs to \((4.493409,4.493410)\). The endpoint signs are checked below. The numerator \(\sin x-x\cos x\) of \(j_1\) increases on \((0,\pi)\) and decreases on \((\pi,3\pi/2)\), which identifies the first positive root. Separation in spherical harmonics gives \(\lambda_5>(23/4)^2\). Indeed the second radial index in every angular degree has wavenumber at least \(2\pi\) by centrifugal comparison to degree zero; the first index in degrees two and higher is minimized at degree two. The sign \(j_2(23/4)>0\), \(23/4<2\pi\), simplicity of the positive radial roots and \(j_2>0\) near zero put \(23/4\) before the first degree-two root. [NIST spherical Bessel definitions](https://dlmf.nist.gov/10.47) · [Explicit formulas](https://dlmf.nist.gov/10.49)

## Five bounded measurements of the interior restrictions

Rotate the coordinates so that the incident direction is the third axis. Write \(M=\int_J r^2\,dr\). Integrate in \(r\) against \(r^2\,dr\) and take angular coefficients against the orthonormal list consisting of \(1,\sqrt5 P_2(d\cdot\omega)\) and the three Cartesian dipoles \(\sqrt3\,\omega_i\). The resulting map has operator norm at most \(\sqrt M\) by Bessel and Cauchy–Schwarz. Its dipole-coordinate readings on a unit element of \(P\) form \(m z\) for some real unit vector \(z\), and its first two readings vanish, where
\[
 m=\frac{\int_J r^2 j_1(\kappa r)\,dr}{\bigl(\int_0^1 r^2j_1(\kappa r)^2\,dr\bigr)^{1/2}}.
\]
The squared denominator is \(j_0(\kappa)^2/2\). Differentiate \(r^3(j_1^2-j_0j_2)(\kappa r)/2\) and use \(j_2(\kappa)=-j_0(\kappa)\).

For the physical ball total the complex reading in angular degree \(\ell=0,1,2\) is
\[
 F_\ell=\frac{i^{\ell+1}\sqrt{2\ell+1}}{h_\ell^{(1)}(k_*)}
 \int_J r^2\big[j_\ell(k_*r)y_\ell(k_*)-y_\ell(k_*r)j_\ell(k_*)\big]\,dr .
\]
This follows by subtracting the outgoing multiple that gives zero Dirichlet data at \(r=1\) from the incident plane wave coefficient. On the dipole channels only the one parallel to \(d\) contributes. The two rows \((\operatorname{Re}F_\ell,-\operatorname{Im}F_\ell)\) for \(\ell=0,2\) form a real matrix \(H_2\); write \(\Delta=|\det H_2|\) and \(N^2=|F_0|^2+|F_2|^2\). For phase coefficients \(t\in\mathbb R^2\), \(|H_2t|\ge\Delta |t|/N\). The norm of the degree-one reading of the quadrature is at most \(|F_1|\,|t|\). The triangle inequality in the dipole coordinates and Cauchy–Schwarz with the two other readings give the valid lower bound
\[
 \beta^2=\frac{m^2\Delta^2}{M(\Delta^2+|F_1|^2 N^2)}
\]
when \(\Delta>0\). This estimate uses bounded volume tests; no pointwise control on a candidate's wall is assumed.

The [interval checker](../experiments/certify_ball_dipole_collar.py) uses 114 closed frequency boxes covering \([4.493,4.55]\) and 512 closed radial boxes covering \(J\). It encloses each integral by interval range times cell width, using spherical sine/cosine recurrences through degree two. The positive radial norms and nonzero determinant make the variational bound increasing in \(\beta^2\). The final computation substitutes its lower endpoint to control repeated occurrences of the same quantity. On every frequency box it certifies \(\beta^2>0.04834\) and a right-hand side in (1) exceeding \(20.7843>(91/20)^2\). Below \(4.493\), \(k_*^2<\lambda_2\) already contradicts the two-dimensional trial space. This proves the measured gap; its size \(\sigma\) has not been computed. [Final Arb output](../experiments/devcloud/20261201T214137Z-f78c71c3/run.log) · [Lean axiom audit](../experiments/devcloud/20261201T214000Z-ce45eba6/lean-target-axioms.log)

The measured collar gap also holds at finitely many fixed receivers in any prescribed nonempty open observation aperture (with its own uniform positive constant). On compact positive subbands the uniform-direct-bound argument applies because the half-radius core has first Dirichlet wavenumber \(2\pi>91/20\) and the union with the measure-zero carrier has connected complement. Under the additional capacity assumption the shape-uniform static expansion extends the finite-receiver conclusion down to zero. The number, locations and margin of the receivers are existential. [Finite-aperture transfer](near-ball-null-carrier-gap.md)

The native verifier accepted the analytic implication with the Bessel signs and numerical angle bound stated as premises. Its first text-only review declined to certify those numbers from the script. The source-matched Arb run supplies the numerical premises. [Accepted conditional review](../experiments/danus/signed-runs/ball-dipole-collar-gap/receipt.json) · [First verdict](../experiments/danus/signed-runs/ball-dipole-collar-gap/original/verification.json) · [Raw numerical output](../experiments/devcloud/20261201T214137Z-f78c71c3/run.log)
