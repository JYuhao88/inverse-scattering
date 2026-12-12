# Capacity of the actual overlap of matching obstacles

[Round twenty-nine](audit-20261212/round-twenty-nine-glue.md) strengthens the dimensionless lower bound to 27/50 for pairwise connected common exteriors and to 12/25 with the bounded pockets included. The earlier proof follows.

Fix \(k>0\) and one real unit incidence direction \(d\). Let \(D_1,\ldots,D_N\) be bounded smooth sound-soft solids in three dimensions with connected exteriors \(X_j=\mathbb R^3\setminus\overline D_j\), and suppose their complete far fields agree for \(p(x)=e^{ikd\cdot x}\). Assume each **full** pairwise common exterior \(X_i\cap X_j\) is connected. With the Newtonian normalization \(\operatorname{cap}(\overline B_a)=a\), put
\[
 K=\bigcap_{j=1}^N\overline D_j .
\]
If at least two solids are distinct, then
\[
                         k\,\operatorname{cap}(K)>\frac14 .
 \tag{1}
\]
In particular, two distinct smooth convex obstacles with intersection capacity at most \(1/(4k)\) have different data for every incidence direction. No bound on either individual capacity, diameter, or the volume of their union is required. For example, the conclusion applies when their actual overlap is contained in a ball of radius \(1/(4k)\), regardless of the extent of the two solids.

For two compact convex solids, the exterior intersection is connected. Indeed, from any point outside both, strictly separate that point from each closed convex solid by a plane. Choose a direction that makes the two signed distances from the corresponding planes nondecreasing, for example a common perpendicular to their normals. The ray in that direction stays outside both solids and reaches the common distant exterior. For general nonconvex pairs, connectedness of the individual exteriors alone does not guarantee the required connectivity.

The [native review](../experiments/danus/single-wave-uniqueness/intersection-capacity-review/receipt.json) checks the passage from a measure on the actual intersection to the capacity estimate, including the endpoint.

## An intersection source from the actual physical fields

By Rellich and continuation, \(u_i=u_j\) on the whole of \(X_i\cap X_j\). Thus the physical total fields glue on \(\bigcup_j X_j=\mathbb R^3\setminus K\). Extend this glued field \(U\) by zero on \(K\). We record its actual distributional source without making a smoothness assumption on the intersection wall.

For every nonempty index set \(S\), write \(X_S=\bigcap_{j\in S}X_j\) and choose \(j(S)\in S\). Extend \(u_{j(S)}\) smoothly across its own wall locally, writing \(v_{j(S)}\) for the extension. It may be taken \(C^2\) on each fixed bounded region, which suffices. On \(\partial X_S\) the extended field has zero trace. In fact that boundary is contained in the union of the walls indexed by \(S\), and equality of the fields on \(X_S\) transfers the zero trace from whichever wall is reached. Inclusion–exclusion then gives
\[
 U=\sum_{\varnothing\ne S\subseteq\{1,\ldots,N\}}
             (-1)^{|S|+1}\mathbf1_{X_S}v_{j(S)} .
 \tag{2}
\]
At any exterior point this just counts a nonempty set of active indices with total coefficient one. On \(K\) every summand is zero.

The distributional derivative \(D\mathbf1_{X_S}\) is a finite vector measure dominated in variation by the sum of the ordinary wall area measures with indices in \(S\). One proof mollifies each indicator and differentiates their product. Each factor is between zero and one, and each differentiated factor has pointwise norm at most the mollification of the area measure of its wall. Convergence in local \(L^1\) passes these bounds to the distributional limit. The support of that derivative lies in \(\partial X_S\). The product rule and the zero trace therefore give
\[
 \nabla(\mathbf1_{X_S}v_{j(S)})=\mathbf1_{X_S}\nabla v_{j(S)},\qquad
 (\Delta+k^2)(\mathbf1_{X_S}v_{j(S)})
       =\nabla v_{j(S)}\cdot D\mathbf1_{X_S}.
 \tag{3}
\]
In the second identity the smooth volume term vanishes on \(X_S\) by Helmholtz. In particular \(U\) is locally Lipschitz and the distribution \(q=(\Delta+k^2)U\) is a finite complex measure dominated by a fixed multiple of the total area measures of the original walls. Since \(U\) solves Helmholtz on \(\mathbb R^3\setminus K\), this measure is supported on \(K\).

Each compact smooth wall has area at most \(C r^2\) in every ball of small radius \(r\), by a finite cover of local graphs. Consequently the absolute Newtonian energy of \(q\) is finite. More explicitly, the integral of \(|x-y|^{-1}\) against \(|q|\) over a radius-\(r\) ball about any \(x\) is \(O(r)\) by dyadic annuli. This also gives continuity of \(\Phi_k*q\) throughout real space, where \(\Phi_k(x)=e^{ik|x|}/(4\pi|x|)\). Since \((\Delta+k^2)\Phi_k=-\delta_0\), the field \(U-p+\Phi_k*q\) is entire and outgoing, and hence zero. Thus
\[
 U=p-\Phi_k*q,\qquad (\Phi_k*q)|_K=p|_K .
 \tag{4}
\]
This is the physical layer of the glued field, with its original measured radiation.

## Applying the one-sided capacity estimate

The [weighted layer estimates](weighted-capacity-one-fifth.md#the-two-weighted-layer-estimates) apply to any finite measure of finite absolute Newtonian energy whose support lies where the equilibrium cutoff equals one. Use smooth bounded supersets of \(K\) with capacities \(c_\ell\to\operatorname{cap}(K)\). Such supersets follow from the variational definition of outer capacity: choose smooth compactly supported admissible potentials at nearly minimal energy, and take regular sublevels of their complements, equivalently regular superlevels with cutoff values just below one, to get smooth open neighborhoods with the same limiting capacity. The supersets need not be treated as scattering obstacles. Their equilibrium cutoffs equal one near \(K\). Equation (4) gives the actual support trace identity needed to pair \(\Phi_k*q\) against \(\overline q\). All cutoff, Schur, coercivity and observation-set bounds (1)–(5) of that proof therefore apply with \(c=c_\ell\), to \(s=U-p\) on every bounded observation set outside \(K\). This argument also covers zero capacity by taking \(c_\ell\downarrow0\).

If the original solids are distinct, some \(D_j\setminus K\) contains a nonempty open component \(W\). Its boundary is in \(K\cup\partial D_j\), where \(U\) is zero. On \(K\) this is by definition. At a point of \(\partial D_j\setminus K\) it follows from continuity and agreement with the \(j\)-th field on \(X_j\). Field-value truncation gives \(U|_W\in H^1_0(W)\) because \(U\) is locally Lipschitz and continuous to zero at the boundary. The union of the connected \(X_j\)'s is connected, since they all contain the distant exterior. Hence continuation to the traveling incident tail proves that both real quadratures are independent on \(W\). Their span supplies a sign-changing eigenfunction, giving \(|W|\ge2|B_{\pi/k}|\). The [traveling chamber calculation](traveling-chamber-scattered-mass.md#half-a-chamber-volume-in-scattered-mass) also gives \(\|U-p\|_{L^2(W)}^2>|W|/2\). That calculation needs only the weak chamber equation and the zero Sobolev trace.

Apply the two lower bounds to the weighted observation estimate with \(h=1/4\). As in its equation (6), they would require
\[
 2^{2/3}\pi^2
 <
 \frac{6a_h(\beta_\ell)^2\beta_\ell^2}{(1-\theta_h(\beta_\ell))^2}
 \left(\frac1{1-h}+\frac{\beta_\ell^2}{3h}\right),
 \qquad\beta_\ell=k c_\ell .
\]
The formula is valid for all sufficiently large \(\ell\) if \(k\operatorname{cap}(K)\le1/4\), since then \(\beta_\ell/h<3/2\) and \(\theta_h<1\). The right side is continuous and increasing near this range. Its value at \(1/4\) is bounded by \(15.46372224\), whereas \(2^{2/3}\pi^2>15.578168\), by the [written rational comparison](weighted-capacity-one-fifth.md#checking-the-thresholds-against-a-physical-chamber). Passing to the limit contradicts the required inequality. This proves (1).

For a finite matching family, pairwise full common-exterior connectivity suffices even if the intersection of all exteriors has bounded components. The proof glues over the union of the physical exteriors and uses pairwise equalities there. If only the unbounded component of a pairwise common exterior is known to share the field, this gluing step has no justification on the other components.
