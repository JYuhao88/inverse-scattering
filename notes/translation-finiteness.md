# Finitely many translations and wavenumbers for a fixed template

Fix nonempty bounded smooth sound-soft obstacles \(K,L\) in \(\mathbb R^3\), both with connected exterior, and a unit incident direction \(d\). Vary the translation \(t\in\mathbb R^3\) of \(L\) and the wavenumber \(k>0\). A match requires \(\overline K\subset L+t\) and equality of all complex far-field values at the same \(k\) and \(d\). For any finite \(k_{\max}\), there are at most finitely many matching pairs \((k,t)\) with \(0<k\le k_{\max}\), with at most one translation at each frequency. If \(K\) is strictly convex with positive principal curvatures, there are at most finitely many matching pairs over all \(k>0\).

## The forward frequency test

Use the amplitude normalization \(u_D^s(r\omega)=r^{-1}e^{ikr}A_D(k,\omega)+O(r^{-2})\) for incidence \(d\). Translation gives
\[
 A_{L+t}(k,\omega)=e^{ik(d-\omega)\cdot t}A_L(k,\omega),
\]
so every match has \(f(k)=0\), where \(f(k)=A_K(k,d)-A_L(k,d)\) is independent of the translation. The fixed-boundary combined-field equation gives real analyticity of \(f\) for \(k>0\). [Covariance](data-symmetry.md#a-common-line-for-symmetries-that-preserve-incidence) · [Fixed-boundary frequency analyticity](trace-perturbation.md#fixed-observation-directions-for-a-prescribed-pair)

If there is no strictly enclosing placement, the assertion is vacuous. Otherwise one such placement \(L+t_0\) suffices to prove \(\operatorname{cap}(K)<\operatorname{cap}(L)\), independently of whether that placement matches. In fact the capacitary potential of \(K\) is bounded by a constant \(m<1\) on \(\partial(L+t_0)\) by the strong maximum principle and compactness. Outside \(L+t_0\) the exterior maximum principle bounds it by \(m\) times the capacitary potential of \(L+t_0\). Compare the coefficients of \(1/|x|\) at infinity and use translation invariance of capacity.

In the capacity normalization \(\operatorname{cap}(B_R)=R\), the low-frequency limit is \(A_D(k,d)\to-\operatorname{cap}(D)\) as \(k\downarrow0\). This follows directly from the physical single-layer far-field formula
\[
 A_D(k,\omega)=-\frac1{4\pi}\int_{\partial D}e^{-ik\omega\cdot y}\,
                    \partial_\nu u_D(k,y)\,dS_y
\]
and convergence of the Neumann trace to the static capacitary density. Thus \(f(k)\to\operatorname{cap}(L)-\operatorname{cap}(K)>0\). The analytic scalar cannot vanish identically, and its zero set is discrete with no accumulation at zero. There are only finitely many candidate frequencies in \(0<k\le k_{\max}\). The [fixed-inner upstream exclusion](high-frequency-upstream.md) supplies \(k_{\max}\) for all strict enclosures when \(K\) has positive principal curvatures. [Static layer limit and normalization](capacity-obstruction.md#low-frequency-for-a-fixed-inner-obstacle)

## Recovering the placement at a candidate frequency

The forward amplitudes are nonzero at every positive \(k\). With this normalization the optical theorem gives
\[
 \operatorname{Im}A_D(k,d)=\frac{k}{4\pi}\int_{S^2}|A_D(k,\omega)|^2\,dS_\omega>0.
\]
Strict positivity holds because a zero row would give a vanishing scattered field by Rellich, leaving a nonzero plane wave on the Dirichlet wall. [Colton–Coyle–Monk, Eq. (4.7)](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf)

If a match exists, the quotient \(R(\omega)=A_K(k,\omega)/A_L(k,\omega)\) in a neighborhood of \(d\) equals \(e^{ik(d-\omega)\cdot t}\). Use a local complex logarithm, whose derivatives are independent of its branch. With \(\Delta_{S^2}=\operatorname{div}_{S^2}\nabla_{S^2}\), differentiation gives
\[
 \nabla_{S^2}\log R(d)=-ik\,\Pi_{d^\perp}t,\qquad
 \Delta_{S^2}\log R(d)=2ik\,d\cdot t .
\]
The second identity uses \(\Delta_{S^2}(\omega\cdot t)=-2\omega\cdot t\). These two derivatives determine the unique possible translation. A candidate must still pass the full-data and enclosure tests.

## Rotations preserving the incident direction

Allow also placements \(QL+t\) with \(Q\in SO(3)\) and \(Qd=d\). The same finitely many forward frequency candidates apply, by covariance and the rigid-motion invariance of capacity. At a fixed candidate frequency, define for any amplitude row \(A\) with \(A(d)\ne0\)
\[
 C(A)=-\frac1k\operatorname{Im}\nabla_{S^2}\log A(d)
 +\frac{\operatorname{Im}\Delta_{S^2}\log A(d)}{2k}\,d.
\]
The preceding derivative identities and covariance give \(C(A_{QL+t})=Q C(A_L)+t\). The centered row
\[
 \widetilde A(\omega)=e^{-ik(d-\omega)\cdot C(A)}A(\omega)
\]
therefore transforms by angular rotation alone. All possible rotations at this \(k\) are a coset of the stabilizer of \(\widetilde A_L\) in the circle group \(G=\{Q\in SO(3):Qd=d\}\), if that coset exists. This stabilizer is closed by continuity of the row. A proper closed subgroup of the circle is finite, with the translation then fixed by \(t=C(A_K)-Q C(A_L)\) for each rotation.

If the stabilizer is all of \(G\), then the template \(L-C(A_L)\) itself is invariant under \(G\). To see this, the centered data make the total field invariant under the rotation group outside a large ball by Rellich. Its infinitesimal rotation derivative solves the Helmholtz equation on the connected exterior and thus vanishes throughout by continuation. On the smooth wall the gradient is the normal derivative times the unit normal. The normal derivative is nonzero on a dense subset of the wall by boundary Cauchy uniqueness, so the rotation generator is tangent everywhere. Its flow preserves the wall and the obstacle. Therefore all angles in this case place the very same geometric set \(C(A_K)+(L-C(A_L))\). At each candidate frequency there are finitely many geometrically distinct placements even when rotations about \(d\) are allowed. [Continuous symmetry inheritance](data-symmetry.md#when-the-datas-continuous-rotational-symmetry-is-inherited)
