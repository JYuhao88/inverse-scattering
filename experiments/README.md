# Numerical searches and interval certificates

Dispatch the Python and Lake commands below through the [DevCloud launcher](../AGENTS.md). The [validation receipts](devcloud/README.md) record the remote interval certificates, full Lean build and axiom audits.

Run `python experiments/certify_triaxial_core_sign.py` from the repository root with python-flint, NumPy and SciPy to reproduce the [one-wave triaxial certificate](../notes/affine-radial-benchmark-certificate.md). It recomputes the angular modes, the outgoing and interior radial enclosures, and the negative eigenvalue upper bound at \(k=5\). The [run record](triaxial-core-sign.txt) gives the tested versions.

Run `python experiments/certify_triaxial_core_directions.py --grid 150` with the same environment for the [whole incidence sphere](../notes/triaxial-core-all-directions.md). The checker encloses the angular projection at calibration directions, verifies the modal approximation at 22,801 tensor-grid nodes and uses Bernstein bounds between nodes. The sharper body-diagonal certificate above uses the same physical normalization.

At wavenumber six, `python experiments/certify_triaxial_core_k6_count.py` certifies the full [core eigenvalue count and measured defect](../notes/triaxial-core-k6-index.md). The separate `python experiments/certify_triaxial_core_k6_odd.py` verifies a [negative odd component](../notes/triaxial-core-k6-mirror.md) for an oblique incidence, excluding short-axis mirror-invariant comparators.

[Curvature versus amplitude](certify_curvature_vs_amplitude.py) uses python-flint to certify a point on a physical sphere scattering ray where the scattered modulus equals one but the farthest-wall curvature condition fails. [Tail and interval estimates](../notes/curvature-vs-amplitude.md)

The [fitted-inner certificate](../notes/refined-inner-maximality.md#reproduction-and-proof-scope) gives the replay commands for the accessible sphere and ray, the interior core, complex clearance and centered scalings. All use the first five coefficients of the fitted geometry.

The [annular double-resonance certificate](certify_annulus_double_crossing.py) encloses the planar radius ratio and wavenumber that start the [exact three-dimensional construction](../notes/double-ring-physical-traces.md). Run `python experiments/certify_annulus_double_crossing.py` from the repository root in an environment with `python-flint`. The script checks the Bessel determinant signs and mode indices, and bounds the least singular values of the two physical disk probe matrices.

[The forward disk checker](certify_disk_forward_monotonicity.py) uses python-flint to bound both the extinction and the derivative of squared forward intensity on every point of \([1/2,32]\), and bounds the low-argument interval separately. Run it with the same interpreter from the repository root. Its [transfer to a shell resonance](../notes/disk-forward-monotonicity.md) uses a nonzero planar angular order and requires the specified meridian convergence for a three-dimensional ring.

## Numerical searches with the Guo seed

The shape coefficients come from [Guo's public three-dimensional convex candidate](https://github.com/aster2024/schiffer-pompeiu-counterexamples/blob/8a12cc8bdbb8a0e2d57953ac8821337b0ec9b6e9/verification/r3_convex/candidate.json). The downloader pins the revision and SHA-256. We work with the published numerical centre and set \(k=1\). Radial functions are axisymmetric and even under reflection in the equatorial plane. The incident field is \(e^{iz}\), of amplitude \(1\).

Run from this directory with Python, NumPy, and SciPy. The baseline used NumPy 2.5.1 and SciPy 1.18.0.

~~~sh
python -m pip install numpy scipy
python fetch_seed.py
OPENBLAS_NUM_THREADS=1 python scan.py
OPENBLAS_NUM_THREADS=1 python optimize_pair.py
OPENBLAS_NUM_THREADS=1 python refine_pair.py
OPENBLAS_NUM_THREADS=1 python full_seed.py
OPENBLAS_NUM_THREADS=1 python check_parity.py
~~~

- **Sphere baseline.** With the Guo geometry fixed as the outer obstacle and a centred ball inside, the minimum sampled boundary RMS was about 0.081. The angular grid here is uniform in the meridian parameter.
- **Two free boundaries.** The main search used 20 initial radius and gap combinations. Seven additional starts retained more of the Guo geometry, including three starts at its original scale. The best exterior trace RMS across the 27 starts was about 0.786. Here the RMS uses Gauss weights in the cosine of the polar angle. The optimizer represents the inner scattered field with outgoing spherical modes and evaluates its total field on the outer boundary.
- **Refined spectral candidate.** The solver driving one eigenvalue per parity towards 1 stopped short of its requested tolerance. Higher-resolution recomputation put those eigenvalues within roughly \(10^{-6}\) of 1, but the next nearest eigenvalue in each sector was about 0.95958. The outer trace RMS was 0.828 with either outgoing spherical modes or independent ring potentials. The proof in [the mathematical notes](../notes/uniqueness.md) requires two modes in each parity, as well as actual Cauchy matching.

The JSON files in [baseline](baseline/) record the earlier runs. The parity check can use the frozen candidate without downloading anything. All eigenspectra and boundary residuals here are numerical estimates. The searches cover the indicated truncations, starting points, and symmetry class.

## Certified two-wall comparisons

Run these commands from the repository root. The amplitude checks use NumPy, SciPy and python-flint. The complex-path clearance uses SymPy with rational coefficients.

~~~sh
OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 python experiments/certify_refined_farfield.py
OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 python experiments/certify_refined_band.py
python experiments/certify_refined_escape.py
OPENBLAS_NUM_THREADS=1 python experiments/certify_refined_radiation_rank.py
~~~

The fourth compares [signed two-angle far-field data for traveling and standing waves](../notes/polynomial-wall-trace-rank.md#a-two-angle-certificate-near-the-fitted-wavenumber) on the same eleven-parameter box. The first program gives a lower bound on the distance of the outer Neumann trace from every shell-mode trace. It covers independent perturbations of all ten shape coefficients and the wavenumber near one. The second covers a continuous frequency interval down to zero using scaled trials and a radial Dirichlet bound. The third certifies both a neighborhood of the fitted outer wall and all-frequency separation for inner obstacles in a centered ball of radius 15.83. The near-one calculation was tested with python-flint 0.9.0, NumPy 2.5.5 and SciPy 1.18.1, and the rational calculation with SymPy 1.14.0. [Physical bounds, units and verification method](../notes/refined-farfield-certificate.md) · [Frequency partition](../notes/refined-frequency-band.md)

Run `python -B experiments/certify_fitted_quadrature_flux.py` for the [all-phase physical Neumann distances](../notes/standing-quadrature-flux-gap.md) on the fitted box. For the independent [tuned three-dimensional rings with actual parity doublets](../notes/double-ring-quadrature-flux.md), `python -B experiments/certify_double_ring_quadrature_flux.py` checks the limiting Bessel sums in the full crossing box using python-flint.

Run `python3 -B experiments/certify_refined_shell_count.py` to reproduce the fifth even shell eigenvalue bound using only the standard library. Neumann cuts in latitude give at most four even modes up to \(k^2\) throughout the same ten-coefficient box for \(0<k\le1.050271\). [Comparison and exact cutoffs](../notes/refined-shell-bracketing.md)

Run `python3 -B experiments/certify_refined_schwarz_crossing.py` for the all-frequency result. Using only the standard library, it certifies real nesting and a complex meridian crossing throughout two independent ten-coefficient boxes of half-width \(10^{-5}\) and \(0.03\). The crossing concerns the actual full radial graphs. The [physical continuation proof](../notes/refined-goursat-certificate.md) turns it into far-field separation at all positive frequencies.

## Rigorous ball certificates

Run `python3 -B experiments/certify_sphere_path_action.py` for an exact rational comparison at \(ka=1\), \(kb=11/2\). The odd measured effective action is below \(23/4\), the odd operator action exceeds \(77/10\), and the full operator action equals \(9\). The checker requires only the standard library. [Action bounds and exclusion test](../notes/scattering-path-spheres.md#exact-example-beyond-both-operator-thresholds)

For strictly nested convex pairs with a common axis and equatorial mirror, the fifth even ball mode gives a lower bound on the dimensionless frequency of a possible axial match. Run the following from the repository root with standard-library Python. The first program verifies a four-dimensional trial space in each of two clipped balls by exact matrix inequalities. The second certifies the scalar cap and disk bounds. Together with the variational argument they give \(kR>a_{2,2}+9\times10^{-9}\), where \(a_{2,2}\) is the second positive zero of \(j_2\). A zero-trace equatorial disk of radius \(R/3\) gives \(kR>9.10\). [Trial spaces](../notes/convex-shell-trials.md) · [Mode normalization and estimates](../notes/fifth-mode-localization.md)

~~~sh
python3 -B experiments/certify_convex_shell_trials.py
python3 -B experiments/certify_convex_shell_gap.py
~~~

These checks use outward-rounded Arb arithmetic, exact rational partitions and analytic mode bounds. The stated inequalities cover the full parameter intervals. The scripts fail if a required lower bound cannot be certified. The [ball proof](../notes/sphere-inside-equator.md) combines their outputs with continuation and geometric arguments to obtain uniqueness through \(ka=20\). The interval computations are independent of the Lean build.

| Checker | Verified inequality and range |
|---|---|
| [First upstream band](certify_upstream_sphere.py) | \(1-\lvert u^s\rvert^2\ge [1-(a/r)^2]/10{,}000\) on the upstream ray for \(6\le ka\le12\) and \(r>a\). [Derivation](../notes/sphere-upstream-certificate.md) |
| [Upstream extension](certify_sphere_upstream_extension.py) | \(1-\lvert u^s\rvert^2\ge [1-(a/r)^2]/64\) on the upstream ray for \(12\le ka\le20\) and \(r>a\), using 1,024 frequency cells. [Derivation](../notes/sphere-upstream-extension.md) |
| [Spherical wall trace](certify_sphere_wall.py) | The complex normal trace of the total field is nonzero at every polar angle for \(1/4\le ka\le20\). An analytic estimate covers \(0<ka\le1/4\). [Derivation](../notes/crossing-ball.md) |
| [Inward equatorial ray](certify_sphere_interior.py) | A positive lower bound on the scaled finite derivative for \(5\le ka\le20\) and \(0\le r/a\le1\). The omitted-mode sign then gives a strictly negative real total field on the inward equatorial ray for \(0<r<a\). [Derivation](../notes/sphere-inside-equator.md) |

Run from the repository root in a separate Python environment.

~~~sh
python3 -m venv /tmp/scattering-arb
/tmp/scattering-arb/bin/python -m pip install python-flint==0.6.0
/tmp/scattering-arb/bin/python experiments/certify_upstream_sphere.py
/tmp/scattering-arb/bin/python experiments/certify_sphere_upstream_extension.py
/tmp/scattering-arb/bin/python experiments/certify_sphere_wall.py
/tmp/scattering-arb/bin/python experiments/certify_sphere_interior.py
~~~

The [complex meridian checker](certify_meridian_barrier.py) certifies opposite signed radial margins at the two meridian endpoints over every phase and tilt of the frozen pair. Its [geometric statement](../notes/meridian-continuation-radius.md) concerns the real-source integral.

The [late-maximum base](late_maximum_profile.py) isolates all critical values of both characteristic projections. The [perturbation checker](certify_finite_jet_late_maximum.py) verifies the bounds behind the [all-six-critical-points example](../notes/all-critical-reflection-example.md), including the contact interval. The [neighborhood checker](certify_late_maximum_neighborhood.py) bounds the paired radius and slope tests for an entire class around the benchmark. Run each with Python and SymPy from this directory.

Run `python3 experiments/certify_late_maximum_real_curvature.py` from the repository root for an exact rational check of both real principal curvatures, including their pole limits, on that same folded reference. The bounds put each curvature strictly between 19/20 and 21/20. [Derivation and relation to the all-frequency smooth neighborhood](../notes/late-maximum-real-curvature.md)

The [two-channel standing-wave certificate](certify_standing_path_sphere.py) verifies the [larger sphere example and its strict margins](../notes/standing-path-sphere-certificate.md) using only Python’s standard library. Run `python3 -B experiments/certify_standing_path_sphere.py` from the repository root.

The [double-ring polar amplitude certificate](certify_double_ring_poles.py) encloses the two disk samples throughout the annulus crossing box with Arb. Run `python -B experiments/certify_double_ring_poles.py` with python-flint installed. The [polar receiver proof](../notes/double-ring-polar-receivers.md) transfers the strict power differences to the finite tuned three-dimensional obstacles.


[Translated ellipsoid crossings](certify_translated_ellipsoid_crossing.py) uses exact SymPy arithmetic over the rationals to test projective smoothness, eight simple normal-form zeros and two real boundary signs. [Geometry and limitations](../notes/translated-ellipsoid-crossings.md)

[High-frequency upstream certificate](certify_sphere_upstream_high_band.py) checks a nonround inner obstacle's field at one prescribed point with python-flint. The flag `--point-only` runs this part alone. The full calculation also checks 5,120 closed cells for the reference sphere. [Physical point estimate](../notes/high-frequency-nonround-axial-point.md)
