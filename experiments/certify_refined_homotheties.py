"""Certify the forward gap between the frozen D and its homothetic copies.

The first five exact decimal coefficients center two independent five-coefficient
boxes of half-width 1e-6. One of the resulting solids is contracted by a scale
0.768 <= scale <= 0.813. The wavenumber satisfies |k - 1| <= 1e-6.
For incidences within chord 1e-6 of +e_z, compare at the receiver +e_z.
Reflection gives the corresponding statement at the negative axial pole.
SciPy proposes the trials. Arb verifies their errors and separation.
"""

import json
import os
from fractions import Fraction
from pathlib import Path

os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("VECLIB_MAXIMUM_THREADS", "1")

from certify_refined_farfield import amplitude_disk, ctx, exact_real
from flint import arb, fmpq

FIRST_SCALE = Fraction(768, 1000)
LAST_SCALE = Fraction(813, 1000)
FREQUENCY_TOL = Fraction(1, 10**6)
COEFFICIENT_TOL = Fraction(1, 10**6)
INCIDENCE_CHORD_TOL = Fraction(1, 10**6)
CELLS = 64
NODES = 1024


def rational(value):
    return fmpq(value.numerator, value.denominator)


def numerator_radius(disk, relative_frequency_tol):
    """Enclose k times the amplitude error, with the fixed axial receiver."""
    upper_k = 1 + exact_real(relative_frequency_tol)
    wall = disk.wall
    # The incident change on the physical wall in these coordinates is
    # at most K |X| times the direction chord. Add it to the wall RMS
    # bound using the same weighted reciprocal estimate.
    tilt_rms = upper_k * wall.upper * exact_real(INCIDENCE_CHORD_TOL)
    tilt_error = (
        (2 * arb.pi()).sqrt()
        * wall.jacobian
        / wall.support
        * (1 + 4 * upper_k**2 * wall.upper**2).sqrt()
        * tilt_rms
    )
    return upper_k * (disk.error + tilt_error)


def cell_margin(reference_trial, reference_radius, shape, left, right):
    center = (left + right) / 2
    # In coordinates X = center*x/scale the obstacle is center*D and
    # the effective frequency is K = k*scale/center. Outgoing amplitudes
    # obey K*A_in_X = k*A_in_x, so no different scale factors enter the
    # comparison of the two trial numerators.
    tolerance = max(
        1 - (1 - FREQUENCY_TOL) * left / center,
        (1 + FREQUENCY_TOL) * right / center - 1,
    )
    trial = amplitude_disk(
        [center * coefficient for coefficient in shape],
        rational(center * COEFFICIENT_TOL),
        rational(tolerance),
        nodes=NODES,
    )
    margin = (
        (reference_trial.forward_numerator - trial.forward_numerator).imag
        - reference_radius
        - numerator_radius(trial, tolerance)
    )
    if not margin > 0:
        raise ArithmeticError(
            f"forward gap not certified on scale interval [{left}, {right}]: {margin}"
        )
    return margin.lower()


def main():
    ctx.prec = 192
    path = Path(__file__).with_name("baseline") / "refined_pair.json"
    values = json.loads(path.read_text(), parse_float=Fraction, parse_int=Fraction)["p"]
    if len(values) < 5:
        raise ValueError("expected at least the five inner radius coefficients")
    shape = values[:5]
    reference = amplitude_disk(
        shape,
        rational(COEFFICIENT_TOL),
        rational(FREQUENCY_TOL),
        nodes=NODES,
    )
    reference_radius = numerator_radius(reference, FREQUENCY_TOL)

    step = (LAST_SCALE - FIRST_SCALE) / CELLS
    margins = [
        cell_margin(
            reference,
            reference_radius,
            shape,
            FIRST_SCALE + j * step,
            FIRST_SCALE + (j + 1) * step,
        )
        for j in range(CELLS)
    ]
    minimum_cell = min(range(CELLS), key=margins.__getitem__)
    physical_margin = margins[minimum_cell] / exact_real(1 + FREQUENCY_TOL)
    if not physical_margin > arb(fmpq(3047, 100)):
        raise ArithmeticError(
            f"the guaranteed physical margin did not exceed 30.47: {physical_margin}"
        )
    print(
        f"Certified {CELLS} closed scale cells covering [{FIRST_SCALE}, {LAST_SCALE}]"
    )
    print(f"Reference k-amplitude disk radius < {reference_radius.upper().str(12)}")
    print(f"Physical axial-receiver imaginary gap > {physical_margin.lower().str(12)}")
    print(f"Minimum-margin cell index: {minimum_cell}")


if __name__ == "__main__":
    main()
