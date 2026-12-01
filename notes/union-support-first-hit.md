# Finitely many matching plane waves for a fixed pair of strictly star-shaped obstacles

Let \(D_1,D_2\) be distinct bounded connected \(C^\infty\) domains in \(\mathbb R^3\) with connected exteriors. Write \(K_i=\overline D_i,\ \Gamma_i=\partial D_i\). At \(k>0,\ d\in S^2\) the physical Dirichlet total field is \(u_i=e^{ikd\cdot x}+u_i^s\), with outgoing scattered part. Put
\[
 M(k,d)=\max_{i=1,2}\|\partial_{\nu_i}u_i(k,d)\|_{L^1(\Gamma_i)},\qquad
 E=\{(k,d): A_1(\cdot;k,d)=A_2(\cdot;k,d)\}.
\]
The same direction and wavenumber enter both experiments. \(A_i\) denotes the full complex far field on the observation sphere.

**For a fixed pair, there are \(c,C,k_0>0\) such that \(M(k,d)\ge C e^{ck}/k\) at every \((k,d)\in E\) with \(k\ge k_0\).** In particular \(E\) is finite if \(\log(1+\sup_d M(k,d))=o(k)\). This holds for any two smooth strictly star-shaped obstacles, with possibly different centers and intersecting boundaries. The size of the finite set, and whether it contains a prescribed experiment, still depend on the pair. The proof combines the repository's accessible-tangency theorem with a patch selected on the union of the solids. Its constants have no uniformity over all obstacle pairs. [Accessible tangency and its boundary expansion input](../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md) · [Earlier strictly nested case](transverse-support-exponential.md)

Two independent direct Danus reviews accepted the [polynomial trace argument](../experiments/danus/single-wave-uniqueness/union-support-first-hit-review/polynomial/receipt.json) and [exponential refinement](../experiments/danus/single-wave-uniqueness/union-support-first-hit-review/exponential/receipt.json). These receipts record model review of the mathematical argument. The linked Lean files cover individual estimates.

## A supporting plane and an upstream point

Suppose the fixed pair matches in at least one experiment. Denote the unbounded common exterior component by \(G\). If a support point of \(K_1\cup K_2\) belongs to both walls, the outward support ray reaches infinity in \(G\). Smoothness gives the same outward normal on both walls there. The accessible-tangency theorem, applied at the known match, would identify the obstacles. Thus every point on every supporting plane of the union belongs to at most one of the two solids.

Fix an incidence \(d_0\) and any unit \(n\perp d_0\). In the supporting plane with normal \(n\), take any line parallel to \(d_0\) meeting the union. On its compact intersection with the union choose the point \(p\) minimizing \(d_0\cdot p\). It belongs to one wall \(\Gamma_a\), which has normal \(n\). The closed ray \(T=p-[0,\infty)d_0\) misses the other solid \(K_b\). Consequently \(\delta=\operatorname{dist}(T,K_b)>0\). In a small ball about \(p\) free of \(K_b\), the exterior side of a wall chart is connected and meets \(p+(0,\infty)n\), hence lies in \(G\). At **every** matching experiment, Rellich's lemma and unique continuation give \(u_b=u_a\) on \(G\) and \(u_b=0\) on this fixed patch. Here \(u_b\) is defined on both sides of the patch.

Take coordinates \(X(t,s)\) there with \(X(0,0)=p,\ X_t(0,0)=d_0\). For \(y\in\Gamma_b\), set \(w=(p-y)/|p-y|\), \(L=\max_{y\in\Gamma_b}|p-y|\). Comparing \(y\) to \(p-|p-y|d_0\in T\) gives \(|w-d_0|\ge\delta/L\). The demodulated phase has
\[
 \partial_t\big(|X-y|-d_0\cdot X\big)\big|_{(0,0)}
 =-\tfrac12 |w-d_0|^2\le -\frac{\delta^2}{2L^2}.
\]
Thus \(\partial_t\Phi\le-\gamma<0\) for \(\Phi=|X-y|-d\cdot X\) on a smaller fixed chart, uniformly over \(y\) and over a neighborhood of \(d_0\). This uses clearance of a single backward ray even when the other solid reaches the same supporting plane. [Lean theorem for the actual phase derivative from ray clearance](../InverseScattering/TransverseSupportGap.lean) · [Axiom audit](../experiments/devcloud/20261201T172539Z-b26c4da3/lean-target-axioms.log)

## Testing the physical normal derivative

Write \(g_b=\partial_{\nu_b}u_b\) with the obstacle's outward normal. The sound-soft representation \(u_b^s=-S_k g_b\) gives, for a smooth nonnegative chart cutoff \(\chi\) of integral one,
\[
 1=\int_{\Gamma_b}g_b(y)\int
   \frac{e^{ik\Phi(t,s;y,d)}\chi(t,s)}{4\pi|X(t,s)-y|}\,dt\,ds\,dS_y .
\]
After each integration by parts in \(t\) the next amplitude is \(-\partial_t(a/\partial_t\Phi)\), with a factor \(1/(ik)\) outside. Separation from the sources, compact support and the phase margin give \(1\le C_{N,d_0} k^{-N}\|g_b\|_1\) for every positive integer \(N\), uniformly in that incidence neighborhood. A finite subcover of the sphere gives \(M(k,d)\ge c_N k^N\) at every match. The source wall may switch between charts. [Sound-soft representation, equation (1.4)](https://people.bath.ac.uk/eas25/papers/scom.pdf) · [Lean interval integration by parts](../InverseScattering/TransverseOscillatoryIntegral.lean)

The first known match supplies an analytic subpatch of each selected smooth chart. Its field \(u_b\) is analytic across the patch and vanishes there. If its normal derivative vanished throughout an open patch, zero extension from one side and unique continuation would force zero total field in the connected exterior of \(K_b\), contrary to the incident plane wave at infinity. At a point of nonzero normal derivative a real or imaginary part of \(u_b\) has a regular analytic zero surface, locally coinciding with the smooth wall. In a smaller analytic chart choose the first coordinate tangent to the previous nonstationary vector at its center. Shrink the chart and direction neighborhood to preserve a uniform strict margin.

On a square \([-r,r]^2\) in that chart test the same identity against \(e^{-k(t^2+s^2)}\) in place of \(\chi\). Its incident integral is at least \(c_r/k\) for \(k\ge r^{-2}\). Extend \(t\) to a fixed strip, with the positive real branch of the complex distance at real arguments. Compact separation from \(\Gamma_b\) and continuity preserve that branch and \(\Re \partial_t\Phi\le-\gamma/2\) there. On shifting to \(t-i\epsilon\), the phase supplies \(e^{-k\gamma\epsilon/2}\) against Gaussian growth \(e^{k\epsilon^2}\). The two vertical edges each cost at most a constant times \(e^{-k(r^2-\epsilon^2)}\). Choose \(0<\epsilon<\min(r/2,\gamma/4)\) inside the strip. The whole source kernel is then \(O(e^{-c_{d_0}k})\), uniformly in \(y,d\). The finite cover gives the stated exponential lower bound on \(M\). The same first match supplies the subpatches for every subsequent experiment. [Full rectangle estimate, including vertical edges](transverse-support-exponential.md#a-gaussian-test-and-its-shifted-contour)

For a strictly star-shaped obstacle about a point \(z\), smoothness and compactness give \(\min_{\Gamma}(x-z)\cdot\nu>0\). The star-combined equation for its physical Neumann trace has a uniform coercivity lower bound, with plane-wave right-hand side \(O(1+k)\) uniformly in \(d\). Cauchy–Schwarz bounds the \(L^1\) trace by the \(L^2\) norm times the square root of surface area. Translating the center contributes only a unit phase. If this holds for each obstacle, both traces are polynomially bounded and the matches have bounded wavenumber. Smooth boundaries alone do not give such a bound by this argument. [Spence, Chandler-Wilde, Graham and Smyshlyaev, Theorem 1.1 and (1.16)–(1.18)](https://people.bath.ac.uk/eas25/papers/scom.pdf) · [Limitation of exterior cutoff estimates for trapping](trapping-exterior-support.md)

## Counting all bounded-frequency exceptions on one fixed chamber

There is an index \(i\) for which \(D_{3-i}\setminus K_i\) contains an open ball, since smooth domains are the interiors of their closures. Fix one nonempty component \(V\) of \(\operatorname{int}(\mathbb R^3\setminus G)\setminus K_i\). It is bounded and lies in the connected exterior of \(K_i\). Its boundary is contained in \(\Gamma_i\cup\partial G\). On \(\partial G\setminus K_i\) the other wall carries zero data, and equality of the fields in \(G\) gives \(u_i=0\) there by continuity. On \(\Gamma_i\) this follows from the physical boundary condition.

At a match \(u_i|_V\in H^1_0(V)\). For completeness, \(u_i\) is continuous up to the boundary and has bounded first derivatives on this bounded region by regularity on its own smooth exterior. For each real and imaginary component \(v\), the truncations \(\operatorname{sgn}(v)(|v|-\epsilon)_+\) have compact support in \(V\), and converge in \(H^1(V)\) by the Sobolev chain rule and the vanishing of the weak gradient almost everywhere on \(\{v=0\}\). Interior mollification gives the claimed membership. Unique continuation and the nondecaying incident wave at infinity show that \(u_i|_V\ne0\); hence \(k^2\) is a Dirichlet eigenvalue of \(V\). The bounded-domain Dirichlet Laplacian has compact resolvent by zero extension into a fixed ball. This also covers any geometric irregularity of the selected chamber. [Filled discrepancy chambers](../experiments/danus/single-wave-uniqueness/first-results/c595d892f496fc9c.md)

At fixed \(k\), a complex linear dependence of the restrictions for distinct matching directions extends to the whole exterior of \(K_i\). Along a ray \(x=tv\) where all direction projections \(d_j\cdot v\) are different, the corresponding sum of incident waves would be \(O(t^{-1})\). Its averaged squared modulus on \([R,2R]\) tends to the sum of the squared coefficient moduli by integration of the distinct frequencies. Thus all coefficients vanish. For any upper bound \(k_+\) for matching wavenumbers this proves
\[
 |E|\ \le\ \sum_{\lambda\le k_+^2}\dim_{\mathbb C}\ker(-\Delta_V-\lambda)<\infty .
\]
The spectrum and multiplicities are those of one fixed chamber of this fixed pair. Certifying emptiness at an individual prescribed wave still requires using its physical boundary traces. Counting real quadratures gives a stronger multiplicity requirement when several different or antipodal directions match. [Chamber quadrature count](resonant-scattering-channel.md) · [Finite-experiment dimension argument in Lean](../InverseScattering/ExceptionalMeasurements.lean)
