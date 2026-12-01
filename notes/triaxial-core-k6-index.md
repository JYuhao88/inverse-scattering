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

## What a stronger test can use

For a putative \(C\Subset B\) and nonresonant empty core \(B\), let \(w_i\in H^1_0(B)\) be the two differences from the [core identity](confocal-core-index-test.md#the-index-of-a-measured-flux-defect). They are energy-orthogonal, at the physical frequency, to all zero extensions from both \(H^1_0(C)\) and \(H^1_0(B\setminus\overline C)\): in the obstacle the physical extension vanishes, in the perforated core it is a homogeneous solution, and the empty-core filling is homogeneous everywhere. These two test spaces are also mutually energy-orthogonal. Adding their strict negative spectral subspaces to a strict negative subspace of the measured quadratures gives
\[
 \operatorname{ind}_- Q+N_C(k^2)+N_{B\setminus\overline C}(k^2)\le N_B(k^2),
\]
where \(N\) counts strictly lower Dirichlet eigenvalues including multiplicities. This necessary condition applies at resonances of either cut piece since only their strict negative subspaces were used. Its evaluation for arbitrary unknown inner walls at six remains open. The [bounded DtN inertia identity](bounded-dtn-spectral-defect.md) gives a related formula when full boundary controls and capped nonresonance are available.

For competitors symmetric about the short-axis midplane the odd part of the physical field provides a different test. A zero-trace odd function on a confocal core of height \(2r\) has vertical energy at least \(\pi^2/r^2\) times its mass by applying the interval Poincaré inequality on each half-fiber. At \(r=9/25\) this exceeds 36. For this subclass, a certified negative odd quadrature would therefore exclude a match at six even though the full-core count is too large. The original specified wall is reflection-invariant, so the reflected field is determined from the one incident experiment if the competitor shares the reflection. This assumption on a competitor cannot be imposed in the unrestricted problem.
