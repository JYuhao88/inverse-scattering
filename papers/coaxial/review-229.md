# Round 229 · Axial approach from above

The [separate review copy](../../output/pdf/coaxial-axial-contact.pdf#page=65) includes [Corollary 7.8 and Lemma 7.9](axial-contact.tex). The [earlier copy](../../output/pdf/coaxial-contact.pdf#page=63) and its [coefficient review](review-202.md) remain available. The addition is selected by [a new entry point](coaxial-axial-contact.tex).

## What changes

In the first-minimum geometry with equal virtual heights and arrival from above, the axial case of the reflected-graph conclusion now allows two globally asymmetric solids. If only one solid is symmetric, its axial field has only mode zero by direct uniqueness, so the finite-support lemma alone excludes equality with an asymmetric one. For two globally symmetric solids the axial question remains outside this extension. The geometric alternatives after reflection are still required to infer inequality by this test. No example is claimed that separates the corollary from the union of all earlier tests.

## Checks of the proof

1. The sign comparison uses a fixed mode at a time. Failure of reflection kills the full two-variable germs for all large orders. Vanishing at a single point or solely on one equator would be insufficient. Pull back in a small nonsingular patch, then travel through the charts of [the first-minimum proof](angle.tex) in reverse. Restriction to physical meridian coordinates gives an open set. Large-ball projection and analytic continuation then suffice.
2. The [project's finite-mode argument](../../notes/finite-azimuth-symmetry.md) is reproduced for one axial traveling wave. No Fourier integral crosses material. Rotation polynomials agree with Fourier projections outside a ball and work on each local exterior arc. A common root of the two reversed polynomials at infinity need not be on the unit circle. Reciprocal pairing, eventual full degree, and the two extreme asymptotics suffice. The phase comparison requires all sufficiently large radii.
3. Once reflection holds, the odd part vanishes for each mode including identically zero germs. This recovers all the zeros needed in the high-ordinate proof. For the axial case alone averaging the large-abscissa pointwise estimate would also suffice.
4. The cited [Borges–Lai Theorem 3.1](https://arxiv.org/pdf/2005.01541#page=6) assumes a common global symmetry axis and excludes axial illumination. It does not decide the new asymmetric case. This is a scope comparison, with no claim of publication priority.

## Review status

Codex drafted the addition. A separate AI review checked the return to physical coordinates, the resultant estimates and the last step. Tectonic rebuilt both entry points at 71 and 70 pages respectively, with no unresolved labels or overfull boxes. The new file has SHA-256 `f57b4a5b6e1a6327bccf173d2a1b43c684f59bd4dcfc520cd71141123d27f505`. This is internal review only. Neither the analytic proof nor the composition with every earlier result has external peer review or full Lean verification. No submission has been made.
