# Exponential shape instability in sound-soft scattering through a thin neck

**Yuhao Jiang · 2 January 2027 · Discussion draft 0.1**

[English manuscript, 10 pages](main.pdf) · [中文导读，2 页](guide.pdf) · [Release and downloads](https://github.com/JYuhao88/inverse-scattering/releases/tag/shape-instability-v0.1)

A wave can enter a cavity through an arbitrarily narrow passage. How much does the shape of its far end affect the full complex far field? The paper compares two connected smooth three-dimensional sound-soft solids with connected exteriors. They share a cylindrical passage. One passage ends in a small cap while the other opens into a chamber of fixed volume.

## Claims to check

* **Pages 1–8.** For a fixed compact positive frequency band, choose the common size sufficiently small before decreasing the radius $\varepsilon$. Opening a hole has a leading effect of order $\varepsilon^3$. Changing its termination has a much smaller effect of order $\varepsilon^3\exp(-2\alpha L/\varepsilon)$, with $\alpha$ the first positive zero of $J_0$. The leading coefficient is expressed in terms of two static junction problems and derivatives of the background field.
* **Page 8.** The permitted class has no uniform lower bound on the neck radius. A ball-size restriction ensures single-wave uniqueness. The chamber sequence nevertheless gives discontinuity at a fixed target in the Hausdorff metric. Both walls share a patch.
* **Pages 9–10.** A separate conditional result addresses walls a fixed distance apart. The passage from estimates (12)–(14) to (15) does not certify that a resonant family satisfying them has been built. In particular the index in the appendix need not be an aspect ratio.

## Questions for a reader

1. In Lemma 2 and Section 3, does the fixed-ball coercive estimate give the required trace convergence after scaling at the aperture?
2. In Lemma 3, check the limit of the terminal response on an expanding chamber, particularly the zero extension at the cap, the entrance trace space and the strict inequality.
3. In (11), check the sign, the two factors of the off-diagonal cylinder map, the choice of the reciprocal direction and the absence of complex conjugation.
4. Is the same real-frequency two-termination coefficient available in the literature on scattering through thin handles or narrow passages? References and counterexamples are welcome.

## Files and scope

The two TeX files are standalone. The English manuscript includes the vector figure, mathematics and bibliography. With a suitable TeX distribution, run `tectonic main.tex` and `tectonic guide.tex`. The Chinese guide uses XeTeX and the macOS fonts Songti SC and Heiti SC. On other platforms substitute installed Chinese fonts in its four font declarations. Both PDFs were built with Tectonic 0.17.0. Check the distributed copies with `shasum -a 256 -c SHA256SUMS`. Recompiling can change PDF metadata.

OpenAI Codex contributed substantially to the mathematical reasoning, writing and typesetting. The draft awaits independent human review. No complete formal verification, peer review or exhaustive novelty check is claimed. The unrestricted single-wave uniqueness question remains open. The project’s earlier Lean and Arb files do not certify this manuscript.

本稿供讨论。建议先看中文导读和英文第 7 页的精确恒等式。附录中的三个前提仍需对具体的多孔共振构造逐项独立核验。
