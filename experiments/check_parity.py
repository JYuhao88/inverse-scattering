"""Inspect both Dirichlet eigenvalues nearest k² in each parity sector."""

import argparse
import json
from pathlib import Path

import numpy as np

from optimize_pair import Shell


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("candidate", nargs="?", type=Path,
                        default=Path(__file__).with_name("baseline") / "refined_pair.json")
    args = parser.parse_args()
    shape = np.array(json.loads(args.candidate.read_text())["p"])
    for radial_modes, max_degree in [(12, 23), (18, 33), (21, 39)]:
        shell = Shell(np.arange(0, 9, 2), radial_modes, max_degree)
        even, odd = shell.eigenvalues_near_one(shape, count=2)
        print(f"radial={radial_modes}, angular={max_degree}: even={even}, odd={odd}")


if __name__ == "__main__":
    main()
