"""Fetch and verify the upstream coefficients used in the experiments."""

import hashlib
from pathlib import Path
from urllib.request import urlopen


BASE = "https://raw.githubusercontent.com/aster2024/schiffer-pompeiu-counterexamples"
REVISION = "8a12cc8bdbb8a0e2d57953ac8821337b0ec9b6e9"
SOURCE = f"{BASE}/{REVISION}/verification/r3_convex/candidate.json"
SHA256 = "547dd683610fbe00753ee1af34ed19f6ff5d1bde76b5b7dacdba2031131bcb3b"


def main():
    with urlopen(SOURCE, timeout=30) as response:
        seed = response.read()
    if hashlib.sha256(seed).hexdigest() != SHA256:
        raise ValueError("Guo seed checksum mismatch")
    output = Path(__file__).with_name("candidate.json")
    output.write_bytes(seed)
    print(output)


if __name__ == "__main__":
    main()
