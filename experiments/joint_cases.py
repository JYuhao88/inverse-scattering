"""Reproducible truncation and latitude tests. Floating point only."""
import sys
import joint_torus

for d, m, r, count, band in [
        (5, 13, 23, 64, (-1., 1.)),
        (9, 13, 23, 64, (-1., 1.)),
        (12, 17, 23, 80, (-1., 1.)),
        (15, 19, 23, 80, (-1., 1.)),
        (9, 13, 35, 80, (.01, .99)),
        (7, 11, 23, 80, (.01, .99)),
        (9, 13, 35, 80, (-1., 1.)),
]:
    sys.argv = ["joint_torus.py", "--d", str(d), "--M", str(m),
                "--R", str(r), "--n", "80", "--steps", "112",
                "--tol", "2e-8", "--limit", "12", "--count", str(count),
                "--band", str(band[0]), str(band[1])]
    joint_torus.main()
