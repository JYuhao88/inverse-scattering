# Traveling-wave layer trace rank and sign monodromy

Let \(k>0\), \(d\in S^2\), and \(p(x)=e^{ikd\cdot x}\). For a compactly supported complex source \(q\), use the conventions
\[
S^\pm q(x)=\int \frac{e^{\pm ik|x-y|}}{4\pi|x-y|}\,dq(y),
\qquad S^\pm q=Cq\pm iJq,
\qquad \widehat q(\omega)=\int e^{-ik\omega\cdot y}\,dq(y).
\]
A smooth wall density includes its surface measure in \(dq\). The outgoing amplitude of \(S^+q\) is \(\widehat q/(4\pi)\) for the convention \(u^s=e^{ikr}A/r+O(r^{-2})\). The sine kernel is entire, and the spherical plane-wave integral gives
\[
Jq(x)=\frac{k}{16\pi^2}\int_{S^2}e^{ik\omega\cdot x}\widehat q(\omega)\,dS(\omega).
\tag{1}
\]
Use complex densities throughout. The incoming kernel changes the sign of \(iJ\) and retains the density \(q\).

## Rank on a matched wall

Let \(D_i,D_o\) be bounded smooth sound-soft solids with connected exteriors, \(\overline D_i\subset D_o\), and assume that their complex far fields for \(p\) agree. Write their physical totals as \(u_j=p-S^+q_j\) for their Neumann densities with the obstacle-outward normal. Rellich and boundary continuity give \(S^+q_i=p\) on \(\Gamma_o=\partial D_o\). Suppose \(\Gamma_o\) is connected. It is analytic by the smooth analytic-nodal-wall theorem, since the nontrivial inner total is analytic across it. [Outer-wall analyticity](analytic-boundary.md#the-outer-boundary-must-be-real-analytic)

On any nonempty open patch \(\Sigma\subset\Gamma_o\), let \(\mathcal H_\Sigma\) denote the complex vector space of restrictions of entire \(L^1(S^2,dS)\) Herglotz waves. Equation (1) and the boundary value give
\[
[Cq_i|_\Sigma]=[p|_\Sigma]\ne0
\quad\text{in }C(\Sigma;\mathbb C)/\mathcal H_\Sigma.
\tag{2}
\]
Indeed, if \(p|_\Sigma\) were in \(\mathcal H_\Sigma\), the difference between the plane wave and an entire Herglotz wave would vanish on a smooth open surface. The archived entire-field theorem rules this out. The quotient in (2) is algebraic. The assertion does not give a positive distance to the Herglotz trace space or require its range to be closed. [Native entire-field theorem](../experiments/danus/single-wave-uniqueness/traveling-layer-trace-rank-review/4e105891243f43ce.md)

The two physical densities satisfy \(\widehat q_i=\widehat q_o=-4\pi A\), so (1) identifies their sine waves everywhere. Pairing the common sine wave with the outer density gives
\[
\int_{\Gamma_o}\overline{q_o}\,Jq_i\,dS
=\frac{k}{16\pi^2}\|\widehat q_o\|_{L^2(S^2)}^2>0.
\]
Here \(A\ne0\), since a zero far field would force \(u_o=p\) by Rellich, contradicting the Dirichlet condition. The trace of \(Jq_i\) is analytic on the connected wall, so it cannot vanish identically on any open patch. Together with (2), this proves that the two traces \(Cq_i,Jq_i\) are complex-linearly independent on every open patch. The invertible sum and difference transformation gives the same rank for \(S^+q_i,S^-q_i\). Equivalently, some two point evaluations in each patch have a nonzero two-by-two determinant. The same proof applies on the inner wall when it is connected analytic. On a smooth inner wall the global rank conclusion still follows from the positive pairing, while the patchwise nonvanishing argument uses analyticity.

## A scattering eigenphase for each radiating sign block

Let \(O\) be a bounded smooth sound-soft solid with connected exterior and connected analytic boundary \(\Gamma\). Suppose its traveling-wave exterior field is represented by \(p-S^+q\), with \(q=\sum_{j=1}^{N}q_j\) and \(\operatorname{supp}q_j\subset K_j\) for compact connected blocks \(K_j\) strictly inside \(O\). The \(q_j\) may be finite complex measures. Compactly supported distributions also work by differentiation of the kernel and (1) on separated charts. Use a connected complexification of a real wall germ with basepoint on \(\Gamma\). Consider only based loops there along which every
\[
Q_y(X)=(X-y)\cdot(X-y),\qquad y\in\bigcup_jK_j,
\]
is nonzero, with the bilinear complex dot product. Roots start from the physical positive distance at the basepoint. The uniform separation on each compact loop permits holomorphic continuation of the layer integrals, including their differentiated versions. The endpoint sign is continuous in \(y\) and hence constant on each connected block. One may also partition sources whenever the signs are known to be constant on the resulting compact blocks.

The image of the based loop group in \(\{1,-1\}^N\) is a finite group \(G\). Write \(\chi_j:G\to\{1,-1\}\) for the sign on block \(j\). Changing the sign of the root of \(Q_y\) replaces \(G^+\) by \(-G^-\). Thus the sine part stays fixed and the cosine part changes sign. The continued wall identities at the basepoint are
\[
p-iJq-\sum_j\chi_j(g)Cq_j=0,\qquad g\in G.
\tag{3}
\]
These are identities of holomorphic germs on the complex wall, by continuation of the initial real zero identity. If one loop flips all roots, averaging its identity with the physical identity gives \(p-iJq=0\) on the base patch, which the entire-field theorem excludes. In particular a connected actual source wall admits only trivial root signs for such a loop. Average over all of \(G\) to obtain \(p-iJq=Cq_1\) on the patch, where \(q_1\) is the sum of blocks with trivial character. This block must radiate. If its amplitude were zero, Rellich and (1) would give \(S^+q_1=Jq_1=0\) in the unbounded exterior, so \(Cq_1=0\) on the wall as well. The entire-field theorem again excludes the resulting patch identity.

For each nontrivial character \(\chi\), define \(q_\chi=\sum_{j:\chi_j=\chi}q_j\). Multiply (3) by \(\chi(g)\) and average over \(G\). Character orthogonality gives \(Cq_\chi=0\) on the base patch. The blocks lie strictly inside \(O\), so their cosine layers are analytic near the whole wall. The identity extends to all of \(\Gamma\) by connectedness and analyticity. Consequently the outgoing scattering solution for the smooth incident field \(iJq_\chi=Hh_\chi\), where \(H\) denotes the Herglotz operator and \(h_\chi=ik\widehat q_\chi/(16\pi^2)\), is
\[
u_\chi=iJq_\chi-S^+q_\chi.
\]
The far-field operator \(F_\Gamma\) for Herglotz incidences therefore satisfies \(F_\Gamma h_\chi=-\widehat q_\chi/(4\pi)\), giving the exact identity
\[
\left(I+\frac{ik}{2\pi}F_\Gamma\right)h_\chi=-h_\chi .
\tag{4}
\]
Thus every radiating nontrivial block supplies a scattering eigenvector at \(-1\). The span of their radiation patterns has dimension at most that eigenphase multiplicity. If this eigenphase is absent, each nontrivial block is nonradiating. In a finite-point representation with disjoint centers and genuine singularities, Rellich and unique continuation on the punctured space would then remove every sign-changing block. Finite-order real point multipoles are already excluded outright. The block test applies to more general compact layer representations with admissible loops, without a point-multipole assumption. [Scattering matrix normalization, Colton, Coyle and Monk](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf#page=24) · [Finite point multipoles](finite-point-sources.md)

If the same nontrivial block is supported strictly inside the inner obstacle and has vanishing cosine trace on both walls of a strict match, its radiating \(h_\chi\) is a smooth common scattering incidence. At full shell multiplicity two this already excludes a traveling match by the corrected time-reversal dimension bound. Equations (3)–(4) require an actual loop or some other way of obtaining those two wall identities. Neither the rank result nor the block test supplies such a loop for an arbitrary pair. [Common-channel dimension bound](resonant-scattering-channel.md#fixed-frequency-exclusions-including-exact-double)
