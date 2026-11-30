# An exterior source for a trapping inner obstacle

Let \(D\) be a fixed bounded smooth sound-soft obstacle in \(\mathbb R^3\) with connected exterior. Trapping is allowed. There exists a radius \(R_D\) with the following property. A fixed smooth enclosing obstacle \(O\) with connected exterior admits only finitely many matching pairs \((k,d)\) if, for every \(d\), its support in some direction \(n\perp d\) exceeds \(R_D\). This holds, for example, if \(O\) contains \(\overline B_{R_D+\epsilon}\) for some \(\epsilon>0\). For any fixed bounded smooth outer template \(O_0\) with connected exterior and \(0\in O_0\), all sufficiently large dilations \(O=sO_0\) have **no match at any positive frequency or incidence direction**.

## A compact exterior source of size \(O(1+k)\)

Let \(P=-\Delta\) and \(R_D^+(k)=(P_D-(k+i0)^2)^{-1}\) be the outgoing Dirichlet resolvent on \(\mathbb R^3\setminus\overline D\). The exterior weighted estimate (1.5) of Cardoso–Vodev and its real-axis limit imply that there is a radius \(a_D\) such that for any two fixed compact annuli \(A_1,A_2\subset\{|x|>a_D\}\),
\[
 \|\mathbf 1_{A_2}R_D^+(k)\mathbf 1_{A_1}\|_{L^2\to L^2}
 \le C(A_1,A_2,D)/k \qquad (k\ge k_0(D)).
\]
Indeed, the common weight and cutoff in (1.5) are bounded below on both annuli after increasing \(a_D\). The Euclidean exterior satisfies the end hypotheses (1.2)–(1.3). The constants here depend on the fixed obstacle and locations of the cutoffs. [Cardoso–Vodev, equations (1.4)–(1.5), Theorem 1.1 and the Euclidean application after Remark 4](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/42F531A472A9FA4D3DD0D531CE5C61FA/S0008439500021937a.pdf/high-frequency-resolvent-estimates-and-energy-decay-of-solutions-to-the-wave-equation.pdf#page=2)

For the incident wave \(p=e^{ikd\cdot x}\), choose a smooth radial cutoff \(\eta=1\) near \(\overline D\) and zero at infinity, with its transition in \(A_1\). Choose \(A_2\) strictly farther out. The function \(w=u^s_{k,d}+\eta p\) is outgoing with zero Dirichlet data, solves \((P-k^2)w=[P,\eta]p\), and equals \(u^s\) on \(A_2\). Its right-hand side is supported in \(A_1\) and has \(L^2\) norm \(O(1+k)\), uniformly in \(d\). The estimate above gives \(\|u^s\|_{L^2(A_2)}=O(1)\) for high \(k\). Caccioppoli for the homogeneous Helmholtz equation on the interior of \(A_2\) gives \(\|\nabla u^s\|_{L^2}=O(1+k)\) on a strictly smaller annulus.

Take a second radial cutoff \(\chi=0\) at small radii and one at large radii, with its transition in the smaller annulus. Extend \(\chi u^s\) to the whole space by zero. It solves the outgoing free equation with compact source
\[
 f_{k,d}=[P,\chi]u^s,\qquad
 \operatorname{supp} f_{k,d}\subset B_{R_D},\qquad
 \|f_{k,d}\|_{L^1}\le C_D(1+k),
\]
where \(R_D\) is chosen so that \(\chi=1\) at and beyond \(R_D\). The last estimate follows from the previous bounds and the finite volume of the source annulus. The outgoing free fundamental solution and uniqueness yield the exact formula for \(|X|>R_D\),
\[
 u^s_{k,d}(X)=\frac{1}{4\pi}\int_{B_{R_D}}
       \frac{e^{ik|X-z|}}{|X-z|}f_{k,d}(z)\,dz.
\]
The same construction could use the two Cauchy traces on a sphere in the annulus, with one extra derivative of the kernel. [Colton–Kress, free fundamental solution and Green representation](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

The fixed source construction also gives \(\sup_{0<k\le k_0,d}\|f_{k,d}\|_{L^1}<\infty\). For the endpoint \(k=0\), use the combined double and single layers with a **fixed nonzero real coupling** on \(\partial D\). The Laplace combined Dirichlet operator is injective. Exterior uniqueness makes the decaying exterior layer zero, and the jump relations make the interior layer solve homogeneous imaginary Robin data. The imaginary part of its energy identity forces zero trace, and interior harmonic Dirichlet uniqueness then makes the interior layer zero, hence the density is zero by the trace jump. Fredholm index zero and operator-norm continuity give a uniform inverse near zero. The combined operator is invertible at each positive real \(k\), and continuity gives a uniform inverse on the remainder of the compact band. The boundary datum \(-e^{ikd\cdot x}\) is uniformly bounded, and differentiation of the separated kernels on the source annulus yields the needed local \(C^1\) bound. [Colton–Kress, combined-field operator and jump relations](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

## Transverse support and large dilations

Take a support point \(p_o\) of \(O\) normal to \(n\perp d\), with \(n\cdot p_o>R_D\). On a small wall patch about this point the source lies strictly to the inner side of the support plane, and the patch is outside \(B_{R_D}\). The [transverse phase estimate](transverse-support-frequencies.md) applies to the volume source integral. It requires a positive uniform \(n\)-component of \((X-z)/|X-z|\) and a polynomial source norm. The nonstationarity persists for nearby incident directions on the same chart. Under the hypothesis for every \(d\), a finite direction cover yields a common high-frequency cutoff by two partial integrations. The [shell spectrum and fixed-frequency incident-direction dimension bound](transverse-support-frequencies.md#from-the-high-frequency-cutoff-to-finite-single-wave-data) then give the finite count over all \(k,d\).

For the dilation assertion choose \(\overline B_r\subset O_0\) for \(r>0\). On \(O_0\) take transverse support charts \(v\mapsto X(v)\) and nonnegative compactly supported coordinate tests of integral one, from a finite direction cover. The first coordinate derivative at each central support point is its chosen incident direction. Shrink the charts so that each support height on its test patch is at least \(r/2\). On \(sO_0\) use \(X_s(v)=sX(v)\). The phase and amplitude on each chart have the forms
\[
 \Phi=s\bigl(|X(v)-z/s|-d\cdot X(v)\bigr),\qquad
 |sX(v)-z|^{-1}=s^{-1}|X(v)-z/s|^{-1}.
\]
For all sufficiently large \(s\), the phase in parentheses has a fixed nonstationarity margin and uniform derivatives of every fixed order. The same uniform derivative control holds for the amplitude after removing \(s^{-1}\). These facts follow from the transverse support gap for the normalized chart and \(z/s\to0\) uniformly. Testing in the fixed coordinates introduces no dilated surface-area factor.

At a match the inner total field is zero on the patch. Demodulating, testing, and integrating by parts \(N\) times gives
\[
 1\le C_N s^{-1}(ks)^{-N}\,\|f_{k,d}\|_{L^1}.
\]
The constants work for every direction and every sufficiently large dilation of this fixed template. For \(k\ge1\), take \(N=1\) and bound the right side by \(C/s^2\). For \(0<k\le1\), take \(N=0\) and bound it by \(C'/s\). Both are below one at sufficiently large \(s\).

## Limits of the estimate

Both cutoff locations used to generate the compact source are in the far exterior. The quoted estimate does not supply a polynomial bound with arbitrary input near the obstacle or a bound for the physical normal density on the inner wall. Datchev–Vasy's estimate with cutoffs away from the trapped set assumes a polynomial full weighted estimate. Neither result as stated gives polynomial control on arbitrary compact subsets outside the convex hull of a strongly trapping obstacle. A sphere separating a particular point from the convex hull can be fitted geometrically, but the known exterior estimate allows a larger threshold radius about that center than the fitted sphere. The support size condition above uses the actual available threshold. [Datchev–Vasy, Theorem 0.1 and discussion of the exterior Burq and Cardoso–Vodev estimates](https://www.math.purdue.edu/~kdatchev/datchev-report.pdf#page=1)
