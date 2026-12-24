"""Shifted Rayleigh estimates at four exact finite Laurent maps.

All assertion-based subroutines are used only when __debug__ is true.
The radial comparison potential is increased by scaling the entire map.
"""
import sys
import platform
import hashlib
import flint
from flint import arb
import certify_joint_spectrum as s


def verify(suffix, idx, eps):
    f, ell = s.example(suffix, idx)
    s.geometry(f, ell)
    factor = arb(201)/200
    assert (factor**2-1)*f[1].real**2 > arb("0.08")
    assert s.envelope(f, arb(0), ell)[1] < 8
    assert f[0].real-s.envelope(f, arb(0), ell)[0] > 10
    assert 0 < ell < 1
    print("input", suffix, idx, "shift", eps)
    s.lower_four({j: a*factor for j,a in f.items()}, ell)
    orig = s.trials
    def checked(*args):
        x = orig(*args)
        # Upper bound on the trace of the trial Gram matrix.
        assert sum(int(a)**2 for mat in x for a in mat.flat)*10 < 21*2**(2*s.BITS)
        return x
    try:
        s.trials = checked
        s.upper_two(f, ell)
    finally:
        s.trials = orig
    # The two diagonal and off-diagonal interval bounds printed by upper_two
    # are compared to 2.1*eps separately in the accompanying proof.
    print("input checks passed")


if __name__ == "__main__":
    if not __debug__ or sys.flags.optimize != 0:
        raise RuntimeError("This certificate requires active assertions")
    print(platform.python_version(), flint.__version__, "__debug__", __debug__, "prec", s.ctx.prec)
    for path in [s.Path(__file__), s.Path(s.__file__),
                 *[next(s.ROOT.glob("*-"+k+".txt")) for k in ("718767b2", "4832c34a")]]:
        print(hashlib.sha256(path.read_bytes()).hexdigest(), path.name)
    verify("718767b2", 0, "1e-5")
    verify("4832c34a", 0, "1e-4")
    verify("4832c34a", 1, "2e-7")
    verify("4832c34a", 4, "2e-7")
