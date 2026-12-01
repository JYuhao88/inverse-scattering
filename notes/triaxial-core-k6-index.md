# Why the two-quadrature count changes at the next wavenumber

Keep the affine-radial benchmark, the single incident direction \(d=(1,1,1)/\sqrt3\), and the shape model. At \(k=6\), every confocal measuring solid allowed by the [inward continuation bound](affine-radial-confocal-depth.md) has **at least three** Dirichlet eigenvalues below 36. Thus a physical matrix with two negative eigenvalues can be compatible with the available index. Determining its sign with more precision alone cannot repeat the proof at \(k=5\).

Let \(B_*\) be the limiting ellipsoid with squared semiaxes \((65/8,25/8,1/8)\). Use it only as a trial domain for spectral monotonicity. Every admissible confocal measuring core strictly contains it. Pull back to unit ball coordinates \(X\), and take
\[
 v=(1-|X|^2)(1-\tfrac32(X_1^2+X_2^2)-\tfrac15 X_3^2),
       \qquad v,\quad X_1v,\quad X_2v .
\]
These three zero-trace functions have distinct coordinate-reflection characters. Both their mass and their Dirichlet energy matrices on the core are diagonal. The [unit ball moment formula](confocal-core-index-test.md#a-strict-second-level-lower-bound) gives the entries below with the common Jacobian and \(4\pi\) suppressed.

| Trial | Mass | \(X_1\) gradient energy | \(X_2\) gradient energy | \(X_3\) gradient energy | Physical Rayleigh quotient |
|---|---:|---:|---:|---:|---:|
| \(v\) | 9584/259875 | 1424/7875 | 1424/7875 | 2504/23625 | 4898828/194675 |
| \(X_1v\) | 7664/3378375 | 3712/86625 | 3712/259875 | 72/9625 | 367868/11975 |
| \(X_2v\) | 7664/3378375 | 3712/259875 | 3712/86625 | 72/9625 | 397564/11975 |

The physical energy uses reciprocal squared-axis weights \((8/65,8/25,8)\). All three quotients are strictly below 36. Min–max on their span, followed by domain monotonicity, proves the claim without any continuation to the endpoint. Already for \(k^2>367868/11975\), the first two trials give two negative directions on every available confocal core.

## The exact count on the measuring core

At \(r_0=9/25\) the [interval count](../experiments/certify_triaxial_core_k6_count.py) gives exactly six Dirichlet eigenvalues strictly below 36 and none at 36. At this same energy, for the original body-diagonal incidence, the largest eigenvalue of the physical two-quadrature defect is below \(-543\).

To count eigenvalues, increase the core radius from zero to \(r_0\) at fixed energy. The vertical Poincaré bound sends the lowest eigenvalue to infinity as the radius tends to zero. Dirichlet eigenvalues depend continuously on positive radius by pullback to a fixed ball. They decrease strictly with increasing radius by min–max and unique continuation, as in the [capped spectral proof](bounded-dtn-spectral-defect.md). Thus each crossing at energy 36 counts once per dimension of its eigenspace. At a crossing, angular projection of a regular interior solution gives the regular radial branch for each joint mode, even or odd with respect to the short axis. Conversely each vanishing regular radial mode supplies one eigenfunction, by the [signed chart and removable rim](triaxial-focal-disk.md). The angular modes at this fixed physical energy do not depend on the core radius. These facts identify the desired count with zeros of regular radial branches in the interval.

The [tail inequality at six](triaxial-core-k6-mirror.md) ensures that every mode with \(\tau\ge38\) has positive regular radial solution on \(0<r\le1\), in either parity. For the others no branch has two distinct zeros on \([0,r_0]\). With \(dt=dr/\sqrt{D(r)}\), its equation is \(v_{tt}+Pv=0\), where
\[
 P=36r^4-4\tau r^2+4\eta\le36r_0^4+396r_0^2+864<917 .
\]
Here \(4\tau\ge-396\) and \(4\eta\le864\) follow from their angular forms. The transformed interval has length bounded by \(r_0/\sqrt{24}\), and \(917r_0^2/24<9<\pi^2\). Two zeros would contradict the Dirichlet interval Poincaré inequality after integrating the radial equation between them. Odd modes start at zero with positive derivative, so they have no positive zero. For an even mode, initialized at one with derivative zero, the sign at \(r_0\) counts its zeros since every zero is simple.

The checker encloses 561 angular modes below the auxiliary mixed cutoff and retains all 416 with \(\tau<38\). None of the retained regular values at the measuring core contain zero. Six even branches are negative there. With the same angular and physical outgoing enclosures, the finite upper-matrix entries are \(-550.32981\pm0.00000654\), \(-6.59656\pm0.00000743\), and \(-571.4196\pm0.0000369\). Gershgorin and the omitted negative-semidefinite tail give an upper bound below \(-543\). The [run record](../experiments/triaxial-k6-core-count.txt) gives the settings and output.

## What a stronger test can use

For a putative \(C\Subset B\) and nonresonant empty core \(B\), let \(w_i\in H^1_0(B)\) be the two differences from the [core identity](confocal-core-index-test.md#the-index-of-a-measured-flux-defect). They are energy-orthogonal, at the physical frequency, to all zero extensions from both \(H^1_0(C)\) and \(H^1_0(B\setminus\overline C)\): in the obstacle the physical extension vanishes, in the perforated core it is a homogeneous solution, and the empty-core filling is homogeneous everywhere. These two test spaces are also mutually energy-orthogonal. Adding their strict negative spectral subspaces to a strict negative subspace of the measured quadratures gives
\[
 \operatorname{ind}_- Q+N_C(k^2)+N_{B\setminus\overline C}(k^2)\le N_B(k^2),
\]
where \(N\) counts strictly lower Dirichlet eigenvalues including multiplicities. This necessary condition applies at resonances of either cut piece since only their strict negative subspaces were used. Its evaluation for arbitrary unknown inner walls at six remains open. The [bounded DtN inertia identity](bounded-dtn-spectral-defect.md) gives a related formula when full boundary controls and capped nonresonance are available.

The exact count sharpens this to a concrete necessary condition for **every** same-data comparator at this wave. Because the measured matrix stays strictly negative for sufficiently small perturbations, its differences contribute a two-dimensional negative subspace. Add all Dirichlet cut-piece modes at or below 36. Their two zero-extended spaces have disjoint supports and are energy-orthogonal to the differences. Their sum intersects the negative measured subspace only in zero, by that orthogonality. The resulting space is nonpositive. The empty-core energy is nondegenerate at 36, so projection onto its six negative eigenfunctions must be injective on any nonpositive subspace. Consequently
\[
   N_{\le36}(C)+N_{\le36}(B\setminus\overline C)\le4 .
\]
This excludes every placement yielding at least five such modes in the two pieces together, including equality modes. The pieces here are cut from the measuring core; the resonant shell bounded by the deformed physical outer wall is larger.

For example, all comparators of sufficiently small Newtonian capacity fail this condition, with no plane-symmetry assumption on the comparator. Choose five real Dirichlet eigenfunctions of \(B\) with eigenvalues below 36; their finite span has a strictly negative maximum Rayleigh defect. They and their gradients are bounded by boundary regularity. If a sequence of proposed cores \(C_j\) has capacity tending to zero, choose compactly supported truncations \(0\le\chi_j\le1\) equal to one on a neighborhood of \(\overline C_j\) and with Dirichlet energy tending to zero. Sobolev on \(\mathbb R^3\) gives \(\|\chi_j\|_{L^2(B)}\to0\). Multiplication by \(1-\chi_j\) therefore perturbs every vector in the chosen finite-dimensional unit sphere by \(o(1)\) in \(H^1(B)\), uniformly. The resulting five-dimensional space has zero trace both at the obstacle and on the core boundary and strictly negative energy, contradicting the four-mode bound. This argument does not quantify the capacity threshold. For a given trial wall, exhibiting five independent nonpositive modes across the two pieces provides a direct exclusion.

For competitors symmetric about the short-axis midplane the odd part of the physical field provides a different test. A zero-trace odd function on a confocal core of height \(2r\) has vertical energy at least \(\pi^2/r^2\) times its mass by applying the interval Poincaré inequality on each half-fiber. At \(r=9/25\) this exceeds 36. For this subclass, the [certified negative odd quadrature](triaxial-core-k6-mirror.md) therefore excludes a match at six even though the full-core count is too large. The original specified wall is reflection-invariant, so the reflected field is determined from the one incident experiment if the competitor shares the reflection. This assumption on a competitor cannot be imposed in the unrestricted problem.
