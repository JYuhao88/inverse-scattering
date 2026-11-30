# Counting traveling and standing scattering channels at a shell resonance

Fix strictly nested smooth bounded sound-soft obstacles with connected exteriors in \(\mathbb R^3\), and fix \(k>0\). Let \(m\) be the complex Dirichlet eigenspace dimension of their shell at \(k^2\). No real radiation rank assumption is needed. If \(J\) is a finite set of distinct unit directions for which the individual traveling plane waves match, write \(N=|J|\), \(P=J\cap(-J)\), and let \(q\) be the dimension of the common non-scattering finite atomic incidences supported on \(P\). Let \(n_0\) be the dimension of the space of common non-scattering **smooth** Herglotz densities. Then
\[
 \boxed{\qquad m\ \ge\ 2N-q+n_0 .\qquad}                                      \tag{1}
\]
In particular \(q=0\) if the paired directions \(P\) lie in a proper linear subspace of \(\mathbb R^3\). For general directions one always has \(q\le\min(|P|,m_i,m_o)\), where \(m_i,m_o\) are the solid Dirichlet multiplicities at \(k^2\). In a fixed mirror standing sector a version of this bound requires two complex shell dimensions for the standing atom and its forced regular correction, in addition to every common smooth non-scattering mode in that sector.

## The matched data inject into the shell

Let \(F_i,F_o\) be the far-field operators with amplitude convention \(u^s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\). Work on the sum of smooth angular densities and finite complex linear combinations of atoms at \(J\cup(-J)\); incidence is their Herglotz transform, including the plane waves of the atoms. Let \(\mathcal K=\ker(F_i-F_o)\) on this space. Smooth kernels make \(F_i,F_o\) smoothing there. Rellich and continuity imply that the inner total field for any \(f\in\mathcal K\) restricts to a Dirichlet shell mode.

This restriction is injective. A zero shell mode forces the total field to vanish throughout the connected inner exterior by unique continuation. The smooth Herglotz contribution and the scattered field are \(O(r^{-1})\). Evaluate the finite sum of atomic plane waves along a ray separating all their projected directions, and average its squared modulus over \([R,2R]\). This limit is the sum of the squared coefficients, so every atomic coefficient vanishes. The remaining entire Herglotz field is outgoing and therefore zero. Fourier injectivity then gives zero smooth density. In particular the dimension of \(\mathcal K\) is at most \(m\). [Shell restriction](shell-matching.md) · [Time-reversal expansion for regular and atomic data](time-reversal.md#the-corrected-incidence-is-an-involution)

## Time reversal and the non-scattering overlap

Set \(\kappa=k/(2\pi)\), \(S_j=\mathbf 1+i\kappa F_j\), and \((\mathcal C f)(\omega)=\overline{f(-\omega)}\). Unitarity and reciprocity give \(\mathcal C S_j\mathcal C=S_j^*\); consequently \(T=\mathcal C S_i\) is an anti-linear involution and \(T\mathcal K=\mathcal K\). These identities hold on the expanded data space as well. All terms other than identity and conjugation are compositions of smooth kernels, so a smooth-kernel identity established on \(L^2(S^2)\) still acts identically on point masses. [Colton–Coyle–Monk, Theorems 4.3–4.4 and the ensuing normalization](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf#page=24) · [Colton–Kress, reciprocity (3.4)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=20)

Write \(U=\operatorname{span}_{\mathbb C}\{\delta_d:d\in J\}\). By hypothesis \(U+TU\subset\mathcal K\). The atomic part of \(T v\) is \(\mathcal C v\) for \(v\in U\). An element of \(U\cap TU\) has no smooth part. Hence if it equals \(T v\) for \(v\in U\), one must have \(F_i v=0\) and \(T v=\mathcal C v\). Since \(S_i T v=\mathcal C v\), this common element is itself non-scattering. Conversely if \(u\in U\cap\mathcal C U\) is non-scattering, then \(T u=\mathcal C u\in U\) and \(T^2u=u\). Therefore
\[
 U\cap TU=(U\cap\mathcal C U)\cap\ker F_i,\qquad
 \dim_{\mathbb C}(U+TU)=2N-q .
\]
The finite atomic kernel injects into each solid Dirichlet eigenspace via its entire incident wave. Indeed, Rellich and exterior uniqueness give the equivalence between zero far field and zero Dirichlet trace for the incident wave. The restriction to a nonempty solid is injective by analyticity and Fourier injectivity. If \(P\) is contained in a proper subspace, the incident sums are constant on lines in a common nonzero perpendicular direction. A nonzero incident sum is nonzero at some point inside either solid. Its value along the line through that point remains nonzero at the first boundary hit, since the solid is bounded. So no such nonzero atomic datum can be non-scattering. [Non-scattering Herglotz characterization, Colton–Kress, Theorem 5.1](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=39)

## Regular corrections carry nonzero radiation

Write \(F=F_i\). For \(v\in U\cap\mathcal C U\), its time-reversal correction
\[
 h_v=T v-\mathcal C v=-i\kappa\,\mathcal C(Fv)
\]
is a smooth common incidence. The identities \(S_iTv=\mathcal C v\), \(F^*=\mathcal C F\mathcal C\) and \(F-F^*=i\kappa F^*F\) give
\[
 Fh_v=\mathcal C Fv-F\mathcal C v=-i\kappa\,\mathcal C(F^*Fv).
\]
In particular \(Fh_v=0\) implies \(h_v=0\), even for atomic \(v\). If \(F^*Fv=0\), the norm of the smooth function \(Fv\) is zero by pairing \(v\) with the smooth \(F^*Fv\) using the kernel formula. This use of the optical identity never takes an \(L^2\) norm of the atomic input.

The smooth part of \(U+TU\), meaning its intersection with smooth densities, is exactly the space of these corrections. In fact \(u+Tv\) is smooth if and only if \(u+\mathcal C v=0\) as an atomic combination. It then equals \(h_v\), with \(v\in U\cap\mathcal C U\). The correction map is anti-linear and has precisely the same kernel as \(F\) on the paired atomic space. Its complex image thus has dimension \(|P|-q\) and intersects the common smooth non-scattering space only at zero. Adjoining that non-scattering space to \(U+TU\) proves (1).

More generally, any known regular common incidence subspace \(W\) yields
\[
 m\ \ge\ |J\cup(-J)|+\dim_{\mathbb C}\bigl(W+\operatorname{span}_{\mathbb C}\{h_v:v\in U\cap\mathcal C U\}\bigr).
\]
The atomic projection has rank \(|J\cup(-J)|\) on \(U+TU\), since it contains both coordinate subspaces.

## Fixed-frequency exclusions, including exact double

* Without symmetry, a single matching traveling direction contributes two independent atomic classes \(d,-d\) by corrected time reversal. If the full shell multiplicity is two, a known nonzero smooth common Herglotz incidence therefore excludes every traveling plane-wave match. The known channel may itself scatter. If both diametrically opposed traveling directions match, then \(m\ge4+n_0\).
* In a mirror sector, write \(f\) for the real cosine or sine standing atom, so \(\mathcal C f=f\), and suppose it matches. Its amplitude \(A=Ff\) is nonzero. Otherwise the standing wave itself would have to vanish on an entire wall, which is impossible by a horizontal line through an interior point at a height where the standing wave is nonzero. The same correction computation in the sector gives a smooth common incoming density \(h_f=-i\kappa\mathcal C A\) and its outgoing far field \(Fh_f=\mathcal C A-A\ne0\). A common non-scattering smooth incidence gives another independent direction, so any such standing match requires sector multiplicity at least three. This assertion does not require the two actual radiation quadratures to be collinear.
* More generally at exact double in this sector, any independently known nonzero smooth common channel, together with its outgoing amplitude, must be proportional as an input-output pair to \((-i\kappa\mathcal C A,\mathcal C A-A)\). If it is not, the regular space has dimension at least two, in addition to the standing atomic class. This is a consistency test when an independent matching smooth channel is available. A smooth common channel can be certified, for example, by the relative boundary factorization. [Relative factorization and range criterion](relative-factorization.md#an-incident-independent-range-test-at-a-fixed-resonant-shell)

The resulting exclusions apply when a regular channel or its availability from spectral data is known. The Lean module verifies the atomic intersection, the dimension bound including any regular channel subspace disjoint from the corrected radiation, and the extra dimension spent by a radiating standing correction. The shell restriction, atom decomposition, and kernel optical identity are the analytic inputs above. [ResonantScatteringChannel.lean](../InverseScattering/ResonantScatteringChannel.lean)
