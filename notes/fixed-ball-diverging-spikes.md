# Near data for one fixed ball with diverging Hausdorff error

Fix a wavenumber \(k_0>0\) and choose one radius \(a>0\) with \(k_0a<1/4\). Let \(D_0=B_a(0)\). Given any strictly increasing sequence \(L_j\to\infty\), there are real-analytic, strictly star-shaped sound-soft obstacles \(C_j\) with \(\overline D_0\subset C_j\) such that
\[
 d_H(\overline C_j,\overline D_0)=L_j,\qquad
 \operatorname{cap}(\overline C_j)\longrightarrow a,
 \qquad A_{C_j}\longrightarrow A_{D_0}.
\]
The far fields converge in the uniform observation norm, uniformly on each compact positive-frequency band and over all incident directions. At \(k_0\), every datum in the sequence is nonzero, pairwise distinct, and uniquely identifies its obstacle among all bounded smooth connected sound-soft obstacles with connected exterior. In particular the inverse map at this one nonzero ball datum can have unbounded Hausdorff error in every data neighborhood, even on the class of uniquely identifying analytic references.

## Convergence while the spike length is fixed

For each fixed \(L>0\) set \(D_{L,n}=\{r\omega:0\le r<a+L e^{-n(1-\omega_3)}\}\), with \(\omega\in S^2\). The radial graph is analytic and positive. It strictly encloses \(\overline D_0\), and the Hausdorff distance of the closed solids is exactly \(L\), attained at the north tip. As \(n\to\infty\), their closures decrease to \(K_L=\overline D_0\cup[a,a+L]e_3\). A compact line segment has zero Newtonian capacity, as follows by taking the logarithmic cutoff in the transverse distance and multiplying by a compact axial cutoff. Its \(H^1\) norm tends to zero as the transverse plateau shrinks. Thus \(\operatorname{cap}(K_L)=a\) in the convention \(\operatorname{cap}(\overline B_a)=a\). Every open neighborhood of the intersection contains all sufficiently late members of the decreasing compact family. Applied to the neighborhoods in the variational capacity tests, this proves \(\operatorname{cap}(\overline D_{L,n})\downarrow a\). [The fixed-length cutoff and geometry](analytic-spike-near-data.md)

For the direct convergence, fix an observation band \([k_-,k_+]\subset(0,\infty)\) and a ball containing the entire fixed-length family. Use one smooth cutoff \(\eta\) that is zero on a neighborhood of that ball and one outside a larger ball. If \(p=e^{ikd\cdot x}\) and \(u_{L,n}\) is the physical total field, then \(w_{L,n}=u_{L,n}-\eta p\) is outgoing, has homogeneous wall trace, and solves \((\Delta+k^2)w_{L,n}=-(\Delta+k^2)(\eta p)\). Its smooth volume force is supported on one fixed annulus and is uniformly bounded on the parameter band. All the obstacles are star-shaped about the origin. The homogeneous-wall exterior estimate in dimension three with constant coefficients gives a uniform \(H^1\) bound on each fixed truncating ball after zero extension through the obstacles. The constant may depend on \(L\), the truncation radius and the frequency band. [Graham–Pembery–Spence, Theorem 2.5](https://arxiv.org/pdf/1801.08095#page=6)

Along any subsequence, take weak \(H^1\) and strong \(L^2\) limits on a fixed sufficiently large ball, and restore \(\eta p\) to the limiting total field. Its value is zero in \(D_0\), so its exterior trace on \(\partial D_0\) is zero. It solves Helmholtz off \(K_L\) because each compact test there eventually misses all the obstacles. Multiplying exterior tests by one minus the segment cutoff removes that segment from the weak equation, since the cutoff tends to zero in \(H^1\). On an enclosing free sphere where \(\eta=1\), local elliptic estimates give Cauchy convergence for the scattered fields. Their outgoing Green representation passes to the limit and gives uniform far-field convergence to the ball datum by direct uniqueness. The same subsequence proof works with varying \((k,d)\) in the compact band, by passing to their limiting values. This proves uniformity over the band and over all incident directions.

One can likewise get strong \(H^1\) convergence of the zero-extended total fields on each fixed ball. On a larger free truncating sphere, Green's identity for each corrected field \(w_{L,n}\) expresses its squared gradient norm over the enclosed ball as \(k^2\|w_{L,n}\|_2^2\) plus the real sphere flux minus the real source pairing. The interior wall terms vanish. Each quantity converges by the strong \(L^2\) and free-sphere Cauchy convergence, including for parameters converging within the compact band. The limiting corrected ball field satisfies the same identity. Equality of the limiting gradient norms and weak \(H^1\) convergence then give the strong convergence.

## Choosing a sequence with diverging lengths

Take any positive errors \(\epsilon_j\downarrow0\). For the fixed length \(L_j\), choose \(n_j\) so large that
\[
 0\le\operatorname{cap}(\overline D_{L_j,n_j})-a<\epsilon_j,
 \qquad \sup_{1/j\le k\le j,\ d\in S^2}\!
 \|A_{D_{L_j,n_j}}(\cdot;k,d)-A_{D_0}(\cdot;k,d)\|_{C(S^2)}<\epsilon_j .
\]
If desired, also impose an \(H^1(B_j)\) error below \(\epsilon_j\) for the two zero-extended total fields over that same parameter set. These choices use only fixed-length convergence, once at each \(j\). Setting \(C_j=D_{L_j,n_j}\) gives the claimed diagonal and leaves the base ball unchanged. No containing ball or forward estimate common to the divergent family is required.

For each \(j\) one can also require \(k_0\operatorname{cap}(\overline C_j)<1/4\), using the strict inequality at the fixed limiting capacity \(a\). The [weighted capacity theorem](weighted-capacity-one-fifth.md) at that threshold proves exact single-wave uniqueness against every smooth competitor for each spike and for the base ball. Their data are nonzero because zero far field would make the scattered field vanish by Rellich, leaving a unit-modulus incident wave with zero wall trace. The differing Hausdorff distances show the solids are distinct, so uniqueness makes their data pairwise distinct. The same exact-data conclusion holds for any given band with \(k_+a<1/4\) by imposing the strict capacity threshold at \(k_+\). [Discrepancy-chamber bound](traveling-chamber-scattered-mass.md#an-intrinsic-test-for-protruding-competitors) · [Containment and volume argument](small-capacity-single-wave-uniqueness.md#excluding-every-competing-shape)


The [large-core argument](arbitrary-ball-core-and-thin-branches.md#analytic-spikes-beyond-the-small-capacity-threshold) expands the analytic-spike conclusion at the prescribed frequency to \(k_0a<4.493409\ldots\), the first positive zero of \(j_1\). It gives the smooth-spike conclusion at every ball radius.
