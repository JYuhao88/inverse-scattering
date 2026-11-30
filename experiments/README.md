# Numerical searches with the Guo seed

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

## Verified ball interval

[certify_upstream_sphere.py](certify_upstream_sphere.py) checks a strictly positive radial margin on the full rectangle $6\le ka\le12$, $0\le a/r\le1$ using Arb intervals, analytic truncation bounds and Bernstein polynomial coefficients. The [proof and reproducible command](../notes/sphere-upstream-certificate.md) specify the pinned Python dependency.
