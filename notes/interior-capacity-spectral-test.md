# How much of an inner obstacle must reach the interior at a prescribed resonance?

In all physical scattering assertions the inner and outer obstacles have connected exteriors. A symmetry sector below is a real invariant sector for common Euclidean isometries of the two solids and test domain. Fix one positive wavenumber \(k\), put \(\lambda=k^2\), and fix a smooth bounded connected outer solid \(O\). For a nonempty smooth inner solid \(C\Subset O\) let \(G=O\setminus\overline C\) be its Dirichlet shell. The eigenvalue counts below include real multiplicities. The following test permits an arbitrarily extensive part of \(C\) in the boundary layer. Only the part inside a smaller observation domain is charged.

## Strict comparison and a test domain

Write \(N=N_O^{<}(\lambda)\) for the number of Dirichlet eigenvalues strictly below \(\lambda\) in the **solid** \(O\). If a part of the argument requires at least \(m\ge1\) shell modes at \(\lambda\), necessarily \(N\ge m\). Set \(s=N-m+1\) when \(N\ge m\). For **every** smooth \(U\Subset O\) with \(\lambda_s(U)<\lambda\), the inner solid must occupy a positive amount of Newtonian capacity in \(\overline U\), with the explicit lower bound below.

Indeed, \(\lambda_j(O)<\lambda_j(G)\) for every index, starting at one. If they were equal, the span of the first \(j\) zero-extended shell eigenfunctions would contain a nonzero vector orthogonal to the first \(j-1\) solid eigenfunctions. Its Rayleigh quotient would attain the common value by the spectral expansion in \(O\), making it a solid eigenfunction. It vanishes throughout the nonempty open \(C\), contradicting unique continuation in the connected \(O\). Thus \(N_G^{\le}(\lambda)\le N\), including when \(\lambda\) is an eigenvalue of the solid. If one exhibits an \(s\)-dimensional strictly negative subspace for \(Q_\lambda(v)=\int_G(|\nabla v|^2-\lambda|v|^2)\), the multiplicity at \(\lambda\) is at most \(N-s=m-1\). For a hole disjoint from \(U\) the first \(s\) test eigenfunctions of \(U\) immediately give this exclusion.

For a single incident plane wave an exact far-field match requires \(m=2\). The real and imaginary parts of the physical inner total are independent on any open shell component: continuation of a putative real linear relation to infinity contradicts the rotating incident phase and the decaying scattered wave. If the walls have a common axis of rotation and an equatorial mirror and the beam is axial, \(m=2\) is needed separately in both real axisymmetric parity sectors, by the standing-field decomposition. In a symmetry sector take invariant \(U\), cutoffs averaged over the compact symmetry group, and the counts and eigenfunctions in that sector. Sector eigenfunctions satisfy the full interior equation by averaging the weak tests. At a match, the entire physical Neumann trace belongs to the complexified shell trace space, with the same normal convention. [Physical shell criterion](shell-matching.md) · [Physical independence in each parity](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

## An explicit interior capacity bound

Use the energy normalization \(\mathcal C(F)=\inf\int_{\mathbb R^3}|\nabla h|^2\), with compactly supported cutoffs \(h\) equal to one near the compact set \(F=\overline C\cap\overline U\). This is \(4\pi\) times the radius-normalized capacity used elsewhere in the repository. Truncation allows Lipschitz or Sobolev cutoffs \(0\le h\le1\) arbitrarily close to that infimum. Write \(S_3\) for any valid homogeneous Sobolev constant \(\|h\|_6\le S_3\|\nabla h\|_2\). With \(\phi_i\) a real orthonormal eigenbasis for the first \(s\) indices of \(U\), put
\[
 B=\sup_{x\in U}\left(\sum_{i=1}^s|\phi_i(x)|^2\right)^{1/2},
 \quad g=\lambda-\lambda_s(U)>0,\qquad
 D=(\lambda-\lambda_1(U))\,|U|^{1/3}S_3.
\]
Here \(\lambda_1\) may also be the lowest eigenvalue in the chosen sector. \(B\) is finite by regularity and positive by normalization. Having at least \(m\) shell modes requires
\[
 \boxed{\quad
   \mathcal C(\overline C\cap\overline U)\ \ge\
   \left[\frac{g}{B(\sqrt{D^2+g}+D)}\right]^2 .
 \quad} \tag{1}
\]
In particular a large ordinary capacity concentrated arbitrarily close to the outer wall cannot supply this lower bound.

For a unit vector \(u\) in the trial span, \(\|u\|_\infty\le B\), \(\|(A_U-\lambda)u\|_2\le\lambda-\lambda_1(U)\), where \(A_U\) denotes the Dirichlet Laplacian, and \(Q_\lambda(u)\le-g\). The zero extension of \((1-h)u\) belongs to \(H^1_0(G)\): the factor vanishes in a neighborhood of every point of the hole in \(\overline U\), and \(u\) has zero Dirichlet trace on \(\partial U\). Testing with \((1-h)^2u\) gives the exact real form identity
\[
 Q_\lambda((1-h)u)=
 \Re\!\int_U(1-h)^2\overline u(A_U-\lambda)u+
 \int_U|u|^2|\nabla h|^2.
\]
With \(c_h=\int|\nabla h|^2\), the right side is at most
\(-g+2BD\sqrt{c_h}+B^2c_h\), since \(1-(1-h)^2\le2h\) and
\(\|h\|_{L^2(U)}\le |U|^{1/3}S_3\sqrt{c_h}\). A strictly negative upper bound for all unit trial vectors makes the cutoff map injective and provides \(s\) strictly negative directions. Passing to the cutoff infimum and solving the scalar quadratic gives (1). The same argument applies to a trial subspace inside a fixed symmetry sector; the invariant averaged cutoff is one in a neighborhood of \(F\) by compactness and invariance, with no larger energy. [Background on spectral stability under removal of small-capacity sets](https://arxiv.org/abs/1611.06750)

For \(m=1\) the test eliminates every mode at the given frequency. A usable \(U\) always exists when \(N\ge1\): inward parallel smooth subdomains exhaust \(O\) and their first \(N\) eigenvalues converge from above to those of \(O\) by compact approximation of finite-dimensional trial spaces. If \(N=0\), strict comparison alone excludes a mode. Consequently at **every fixed** \(O,k\), even when \(k^2\) is a multiple eigenvalue of \(O\), every sufficiently thin internal coating misses exact resonance. This covers arbitrary holes or windows, and also coatings with additional interior material of sufficiently small capacity in the chosen core. For instance finitely many fixed smooth wire segments have zero Newtonian capacity by a logarithmic tubular cutoff, and arbitrarily thin tubes about them have capacity tending to zero. This explains how the [shrinking-window inner fields](perforated-inner-approximation.md) can approach both physical Cauchy data without an exact shell mode. Bounds here concern the exact spectrum, not a uniform spectral gap as geometry varies.

For \(m=2\), a smaller test domain supporting only \(N-1\) negative directions already suffices if \(N\ge2\). It can leave an actual simple shell resonance. In that case the physical trace separation has a positive lower bound using the outer field alone. If \(g_o=\partial_\nu u_O\) and \(P\) is any nonempty open outer wall patch, then
\[
 \operatorname{dist}_{L^2(\partial O)}(g_o,T_G)^2\ \ge\
 \tfrac12\left(\int_P |g_o|^2-\left|\int_P g_o^2\right|\right)>0 ,
 \tag{2}
\]
where \(T_G\) is the complexified full shell mode trace space, of real-mode dimension at most one. Indeed projection onto any one real unit vector removes at most the larger eigenvalue of the \(2\times2\) Gram matrix of \(\Re g_o,\Im g_o\) on \(P\). The smaller eigenvalue is the displayed quantity. A zero eigenvalue would give a real linear combination of the physical total quadratures with vanishing Cauchy data on the open patch, hence vanishing everywhere in the exterior by continuation through the patch. Testing at infinity contradicts the incident plane wave. The same formula applies to the appropriate standing field in a deficient mirror sector.

## Moving outer walls and a frequency band

For a fixed smooth connected reference \(E\), suppose every eigenspace of the reference solid with eigenvalue in a compact positive interval \(J\) has multiplicity less than \(m\). Then there are a fixed compact core \(K\Subset E\), a positive number \(c_0\), and inner and outer parallel offsets squeezing \(O\) about \(E\), such that every nested shell with at least \(m\) modes at **any** \(\lambda\in J\) has \(\mathcal C(\overline C\cap K)\ge c_0\). \(O,C\) can have highly curved walls; the outer solid is connected. The sector version permits a different deficient sector at different energy values when both sectors must have multiplicity at least two.

For each target energy pick \(a<\lambda<b\) so that neither endpoint is a reference eigenvalue and the spectral count in \([a,b]\) is less than \(m\). For sufficiently small fixed offsets \(U\Subset E\Subset V\), the counts \(N_U^<(a)\) and \(N_V^<(b)\) equal the respective reference counts. Inward convergence follows by test-function approximation. For outward convergence use zero extension on a fixed ball, compactness of bounded Dirichlet energies and zero trace on the smooth limiting boundary, or use the smooth collar isotopy for both offsets. Put \(N'=N_V^<(b)\). If \(N'<m\) comparison with \(V\) suffices. Otherwise take \(s=N'-m+1\). Then \(s\le N_U^<(a)\) and \(\lambda_s(U)<a\). For \(U\subset O\subset V\) and \(\tilde\lambda\) in a smaller closed interval inside \((a,b)\), the preceding cutoff construction uniformly provides \(s\) negative directions unless the core capacity is bounded below, while \(N_G^\le(\tilde\lambda)\le N'\). Cover \(J\) by finitely many such smaller neighborhoods, take the union of their closed test domains as the compact core, shrink the common squeeze, and take the smallest of the relevant positive bounds. If a count comparison alone excludes every candidate, the asserted lower bound is vacuous. For \(m=2\) this applies in particular to a reference whose solid spectrum is simple throughout the band. If \(\lambda\) is allowed to approach a reference level of multiplicity at least \(m\), the moving-wall conclusion requires additional information. The [exact multiplet example](icosahedral-shell-trace-gap.md) treats a different regime.
