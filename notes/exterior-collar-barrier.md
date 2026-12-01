# An accessible nonzero sphere confines every same-data obstacle

Let \(D\) be a bounded nonempty smooth sound-soft obstacle in three dimensions with connected exterior. Fix \(k>0\), a real unit direction \(d\), one incident wave \(e^{ikd\cdot x}\) and its physical total field \(u_D\). Let \(B\) be an open ball with \(\overline D\subset B\), and write \(A=B\setminus\overline D\). Suppose

1. \(u_D\ne0\) on the whole sphere \(\partial B\), and there is a continuous zero-free path in the exterior of \(D\) from this sphere to arbitrarily large distance.
2. The third Dirichlet eigenvalue of \(A\), counted with multiplicity, satisfies \(\lambda_3(A)\ge k^2\).

Every bounded **connected** smooth sound-soft obstacle \(O\) with connected exterior and the same full complex far field satisfies \(O\subseteq D\). The first condition uses only the reference scattering solution. In applications the stronger, simpler lower bound \(\lambda_1(A)>k^2\) suffices. The comparison can cross the reference wall, touch it or be disjoint. Both obstacles are taken as regular open solids. [Numerically certified reference and quantitative reverse inclusion](refined-inner-maximality.md)

## From the measured exterior to the exposed wall

Let \(G\) be the unbounded component of \(\mathbb R^3\setminus(\overline D\cup\overline O)\). Rellich and unique continuation give \(u_D=u_O\) on \(G\). Each point of \(\partial G\) lies on one of the two walls. Indeed a point of \(\partial G\) outside their closures has a connected open ball in the common exterior meeting \(G\), hence belongs to \(G\). An interior point of either solid cannot approach \(G\). In particular \(u_D=0\) on \(\partial G\setminus\overline D\) by continuity and the sound-soft boundary condition for \(O\). The union of the sphere and its zero-free escape path lies in the exterior of \(D\), avoids \(\partial G\), and meets \(G\) far out. By connectedness it lies wholly in \(G\). Compactness puts a full open collar of the sphere in \(G\). This argument uses only data on the exposed wall. [Common-exterior and barrier lemmas in Lean](../InverseScattering/BarrierEnclosure.lean) · [Exterior Rellich theorem in Lean](../InverseScattering/ExteriorRellich.lean)

Set
\[
 W=(B\setminus\overline G)\setminus\overline D .
\]
The collar puts \(\overline W\) compactly inside \(B\). Its boundary lies in \(\partial D\cup(\partial G\setminus\overline D)\), so \(u_D=0\) there. If \(O\cap B\) protrudes outside \(\overline D\), then \(W\) contains an open ball. On any connected component \(C\) of \(W\), the two real quadratures of \(u_D\) are linearly independent. A real relation would continue throughout the connected exterior of \(D\). Along \(x=td\) it would say that a nonzero sinusoid is \(O(1/t)\), which is impossible.

Both quadratures belong to \(H^1_0(C)\) even when the two walls intersect tangentially. Each quadrature \(v\) has bounded gradient on this bounded portion of the closed reference exterior by smooth boundary regularity. It vanishes on \(\partial C\subset\partial W\). The truncations \(\operatorname{sgn}(v)(|v|-\epsilon)_+\) have compact support in \(C\) and can be approximated there by smooth compact tests. They converge to \(v\) in \(H^1(C)\) by dominated convergence and the almost-everywhere vanishing of the Sobolev gradient on the zero level set. Testing the classical Helmholtz equation first on compact tests then by density proves the weak eigenvalue equation on \(C\). This supplies two independent Dirichlet eigenfunctions at \(k^2\). The positive ground state on the bounded connected open set \(C\) is simple, so its eigenvalue is strictly lower. In the case \(\lambda_1(A)>k^2\), one nonzero quadrature and extension by zero to \(A\) already yield the contradiction.

More generally, choose any \(N\) distinct components of \(W\). Their ground states and the two quadratures give \(3N\) independent real trials after extension by zero into \(A\), all combinations having Rayleigh quotient at most \(k^2\). If the number of eigenvalues of \(A\) strictly below \(k^2\) were smaller than \(3N\), a nonzero combination orthogonal to those eigenspaces would have to be an eigenfunction at \(k^2\), by the spectral expansion. It vanishes on the inner collar of \(\partial B\), which contradicts unique continuation on the connected domain \(A\). For connectedness, join points in the exterior of \(D\) to infinity and truncate their paths on a concentric sphere enclosing \(\overline D\) and both points inside \(B\). Thus any nonempty \(W\) forces \(\lambda_{3N}(A)<k^2\), in particular \(\lambda_3(A)<k^2\). A Danus worker using Codex LB checked this strict-count implication independently and stored fact `01ba1166d950a763`. [Claim, proof and native verification record](../experiments/danus/exterior-collar/strict-count.json)

This excludes \(O\cap B\) outside \(\overline D\), even without connectedness of \(O\). As \(O\) is open and \(D\) regular open, \(O\cap B\subseteq D\). When \(O\) is connected its closure avoids the sphere and lies entirely on one side. If it lies outside, glue the scattered field of \(O\) on the inside of \(B\) to the scattered field of \(D\) on the outside. They agree on a full collar. The resulting entire outgoing Helmholtz field is zero by free-space uniqueness. Unique continuation in the exterior of \(D\) would then give \(u_D=e^{ikd\cdot x}\) at its sound-soft wall, an impossibility. It follows that \(O\subseteq D\).

## How far a smaller same-data obstacle would have to retreat

Suppose in addition that \(D\) is star-shaped with smooth positive radial function \(R(\omega)\) about the origin, and \(\min R>\pi/k\). Define the core
\[
                  K=\{r\omega:0\le r<R(\omega)-\pi/k\}.
\]
If \(K\subseteq O\) as well as \(O\subseteq D\), equality of the far fields forces \(O=D\). This step permits an arbitrary connected smooth comparison containing the core. In particular it allows coincident patches and tangencies. A smaller regular open solid with \(O\ne D\) leaves \(V=D\setminus\overline O\) nonempty. On \(\partial D\) the field \(u_O\) is zero by continuity from the common exterior; where the walls meet the same conclusion follows from the boundary condition on \(O\). Both quadratures of \(u_O\) therefore give independent Dirichlet modes on any component of \(V\), by the same truncation and continuation argument as above.

Extend the two modes by zero into the **connected** annulus \(A_-=D\setminus\overline K\). For a compactly supported smooth test \(v\) there, write \(w(r,\omega)=r v(r\omega)\). For each fixed \(\omega\), integration by parts gives
\[
 \int_{a}^{b}r^2|\partial_r v|^2\,dr
 =\int_a^b|\partial_r w|^2\,dr
 \ge \frac{\pi^2}{(b-a)^2}\int_a^b|w|^2\,dr ,
 \qquad a=R(\omega)-\pi/k,\quad b=R(\omega).
\]
The missing angular energy is nonnegative. Integrate over \(S^2\) and pass to the energy closure to get \(\lambda_1(A_-)\ge k^2\). Two independent zero-extended modes at Rayleigh quotient \(k^2\) would both have to lie in the ground eigenspace. This contradicts simplicity. The same argument works for any positive radial core whose pointwise inward thickness is at most \(\pi/k\).

Consequently, for two star-shaped graphs with the same data, if the first satisfies the accessible-sphere and spectral hypotheses then either the graphs coincide or
\[
      R_O(\omega)\le R_D(\omega)\ \text{everywhere},\qquad
      \max_\omega (R_D(\omega)-R_O(\omega))>\pi/k .
\]
There is no bound on the angular derivatives of the comparison in this implication. For comparisons of arbitrary shape it suffices to know that they contain a ball of radius \(\max_\omega R_D(\omega)-\pi/k\) about the same center. For two references satisfying the accessible-sphere hypotheses one can also apply the inclusion theorem in both orders; their data then identify them within that class.

## Consequence for the normal trace

For a fixed smooth strictly nested pair, let \(T\) be the space of outer normal traces of all Dirichlet shell modes at \(k^2\). The shell gluing theorem equates a far-field match with membership of the physical outer Neumann datum \(g\) in \(T\), with the same normal on both sides. The barrier criterion therefore gives \(g\notin T\) for every strict enclosure of the certified reference. As \(T\) is finite dimensional and closed, \(\operatorname{dist}(g,T)>0\) for each such pair, including when both parity sectors have dimension at least two. Its value may depend on the outer wall. The abstract nested exclusion and common-exterior confinement are formalized in Lean; the crossing-domain spectral count, passage through polar coordinates and pointwise numerical certificate have the proof boundaries described in the [Lean roadmap](lean-roadmap.md). [Cauchy gluing and the trace criterion](shell-matching.md)

For an arbitrary star-shaped inner reference with minimum and maximum radii \(a_{\min},a_{\max}\), this gives a falsifiable necessary condition on any putative strictly enclosing match. For each \(a_{\max}<s<a_{\min}+\pi/k\), either the sphere of radius \(s\) contains a zero of \(u_D\), or its zero-free component in the physical exterior fails to reach the unbounded zero-free region. Indeed all of its radial gaps have length \(<\pi/k\), so an accessible zero-free sphere there would give the preceding contradiction. The interval may be empty for large radial variation. The fitted reference satisfies both tests at one chosen radius. Obtaining such accessibility or a different exclusion for a general prescribed pair remains the missing step.
