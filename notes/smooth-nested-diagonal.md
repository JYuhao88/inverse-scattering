# An all-frequency neighborhood on the real shape diagonal

Let \(K\) be a bounded smooth obstacle in \(\mathbb R^3\) with connected exterior and strictly star-shaped about a point \(c\), in the quantitative sense \(\min_{\partial K}(p-c)\cdot\nu(p)>0\). Give smooth walls their usual \(C^\infty\) topology of normal graphs over \(\partial K\).

**There is one neighborhood of \(K\) in which every strictly nested pair of sound-soft obstacles has different full complex far fields for every positive wavenumber and every individual plane-wave direction.** The same neighborhood works when both walls move. In the axial mirror-symmetric setting this excludes the outer physical Neumann trace from the shell Dirichlet eigenspace trace, including when both parity multiplicities are at least two. The theorem uses the real surfaces and requires neither convexity nor analytic continuation of either wall. Strict nesting supplies the positive local gap. The proof does not produce a numerical radius for this real shape neighborhood. [Rellich and shell equivalence](shell-matching.md)

## Reduction to a high-frequency sequence

If the theorem fails, metrizability of the smooth chart supplies matching strictly nested pairs \(D_n\Subset O_n\) both tending to \(K\), wavenumbers \(k_n>0\) and directions \(d_n\). Pass to a subsequence with \(d_n\to d\). The shell volume tends to zero since the two boundaries tend uniformly to the same embedded surface. The nonzero shell Dirichlet mode at \(k_n^2\) gives
\[
 k_n^2\ge\lambda_1(O_n\setminus\overline D_n)
 \ge \pi^2\left(\frac{4\pi}{3|O_n\setminus\overline D_n|}\right)^{2/3}.
\]
The second inequality is Faber–Krahn. Thus \(h_n=1/k_n\to0\). Only the inner direct problem is used in the high-frequency argument. Equality of far fields forces its total field \(u_n\) to vanish on the outer wall as well. The small discrepancy-volume argument is also used in [Stefanov–Uhlmann, fixed-energy local uniqueness](https://www.math.purdue.edu/~stefanop/publications/obst.pdf).

## A spreading illuminated cap on any smooth reference

Take \(c_T=T d\), in coordinates with bounded \(K\), and maximize \(|p-c_T|\) on \(\overline K\). At a maximizer \(p\), the containing sphere of radius \(R_T=|p-c_T|\) touches the wall with outward normal \(n=(p-c_T)/R_T\). The entire obstacle lies in its inward supporting half-space. The second derivative test on the wall for \(|p-c_T|^2\) gives
\[
         \langle D_v\nu,v\rangle\ge |v|^2/R_T\qquad(v\in T_p\partial K).
\]
Indeed the quadratic term along a surface curve has sign given by \(|v|^2-R_T\langle D_v\nu,v\rangle\). The vector \(n\) is arbitrarily close to \(-d\) for sufficiently large fixed \(T\). This gives a positive-curvature, nearly normally illuminated cap even if the first *axial* pole is concave. The incident ray run backwards from the cap stays in the exterior up to a plane upstream of the whole obstacle. At the anchor this follows from strict separation from the supporting plane for positive backwards times; the initial segment is transverse. Shrinking the cap and cones preserves the finite ray clearance for all the nearby walls and directions.

Write \(X_n(q,r)=p_n(q)+r\nu_n(q)\) in a normal chart on the inner wall carried from this cap. The outer patch is \(r=g_n(q)>0\) with \(g_n\to0\) smoothly on the cap. This follows by the tubular projection and local inverse function theorem for the two smoothly convergent embeddings. There is no restriction on how much smaller \(\min g_n\) can be than \(h_n\) or \(\max g_n\).

The reflected phase \(\phi_n\) equals \(d_n\cdot p_n\) at the inner wall. Its ray direction at a foot \(p'\) is \(\theta=d_n-2(d_n\cdot\nu_n)\nu_n\). This ray family has a regular projection in a uniform short collar. Its principal reflected amplitude is \(-A_n\) with \(A_n(q,0)=1\). In a possibly smaller chart, for fixed \(c_0,r_0>0\) independent of \(n\),
\[
                      0<A_n(q,r)\le 1-c_0 r,\qquad 0\le r\le r_0 .
\]
For the ray map \((p',s)\mapsto p'+s\theta(p')\) the relative Jacobian is \(\det(I+sB)\), and the amplitude is its inverse square root. If \(S=D\nu\), \(\alpha=-d_n\cdot\nu_n>0\) and \(\tau=d_n+\alpha\nu_n\), then \(\operatorname{tr}B=2\alpha\operatorname{tr} S+2\langle S\tau,\tau\rangle/\alpha\). On our cap it has a uniform positive lower bound. The actual foot differs from the normal foot in general, and the ray distance there is \(r/\alpha(q)+O(r^2)\). These give the displayed inequality. [Spreading at oblique feet](local-upstream-spreading.md)

## Identifying the physical wave in the two tested cones

The h-polynomial bound needed here is uniform for smooth inner walls in this sequence. In the star-combined equation for the physical Neumann density the coercivity constant has a positive lower bound in terms of the star support. The plane-wave right hand side has polynomial norm on the moving compact surfaces. The single-layer formula then gives an h-polynomial local volume \(L^2\) bound, including up to the wall: the squared kernel magnitude is bounded by a constant times \(|x-y|^{-2}\), integrable in bounded three-dimensional observation sets uniformly in the source point. The same density bound controls the outgoing layer on any fixed upstream plane. [Spence–Chandler-Wilde–Graham–Smyshlyaev, star-combined equation and coercivity](https://people.bath.ac.uk/eas25/papers/scom.pdf)

Choose a local reflected geometric-optics expansion through any needed finite order, writing the exact field on the collar as
\[
 u_n=e^{i d_n\cdot X_n/h_n}
       +e^{i\phi_n/h_n}\big[-A_n+ h_n a_{1,n}+\cdots+h_n^M a_{M,n}\big]+E_n .
\]
The transport corrections have zero boundary data individually and uniformly bounded first derivatives, so their total modulus is \(O(h_n r)\). The trace of \(E_n\) at \(r=0\) is exactly zero, and \((h_n^2\Delta+1)E_n\) is arbitrarily small in powers of \(h_n\) by taking sufficiently many transports. Coefficients and ray-map inverses have uniform seminorms of every fixed required order by smooth convergence and strict transversality.

In a narrow slab at a fixed strictly positive normal distance, \(E_n\) is negligible to any prescribed order **microlocally in the incoming and reflected cones** used by the test below. To verify this, take a cutoff first on a plane upstream of the whole scattering configuration, in a neighborhood of the incoming momentum. One can use a bulk cutoff in a thin slab about that plane to distinguish the two normal lifts. The physical layer has no incoming momentum there: for every source point its observation phase gradient points downstream-to-upstream, uniformly separated from the chosen incoming direction. Integration by parts in the observation variable, followed by the polynomial density bound, gives arbitrary inverse powers of \(k_n\). Free transport identifies the incident field on the clear incoming tube. On the returning tube the backwards ray makes a single transverse impact in our cap and retraces an incoming tube to the same upstream region. The Dirichlet trace of the sum of the incoming and returning branches is zero. The outgoing transport is therefore the reflected expansion written above, to the chosen order, throughout a smaller tube. This is the ordinary microlocal Cauchy construction in the hyperbolic boundary region: the two normal roots stay distinct, the incoming trace fixes the outgoing trace with opposite sign, and the interior transports with those data have unique principal and successive symbols. Applying this finite-order construction with nested cutoffs loses only finitely many powers for each prescribed output norm; the full solution has a common polynomial bound. The local factorizations divide only by separated roots, the transfers use finite regular ray charts, and each finite-order remainder estimate uses finitely many bounded derivatives. These estimates thus apply along our convergent sequence. The shrinking cap and short fixed slab can be chosen to include open cones around both directions needed at the slab, with every such backwards history regular. This construction imposes no uniform estimate on glancing components of the full near-wall field. [Scalar geometric optics and transverse boundary construction, Stefanov–Uhlmann–Vasy, §3](https://www.math.purdue.edu/~stefanop/publications/DN_earth_layers.pdf#page=8) · [Incoming localization for the physical problem](normal-ray-gap.md#isolating-the-physical-ray-of-the-given-plane-wave)

## A positive average that survives an arbitrarily thin gap

Choose a nonnegative smooth cap test \(\chi\) of compact support and integral one in chart coordinates. Put \(\psi_n(q)=d_n\cdot X_n(q,g_n(q))\). Since the incident and reflected phases are real, pointwise the dephased real part of the sum of the two principal waves on the outer graph, divided by \(g_n\), is at least
\[
     \frac{1-A_n(q,g_n)\cos((\phi_n(q,g_n)-\psi_n)/h_n)}{g_n(q)}
       \ \ge\ \frac{1-A_n(q,g_n)}{g_n(q)}\ \ge c_0 .
\]
Higher transports change this by at most \(O(h_n)\). Derivatives of \(1/g_n\) never enter the averaged remainder. Indeed
\[
 \int\chi e^{-i\psi_n/h_n}\frac{E_n(q,g_n(q))}{g_n(q)}\,dq
 =\int_0^1\!\int\chi e^{-i\psi_n/h_n}\partial_r E_n(q,tg_n(q))\,dq\,dt=o(1).
\]
The last estimate is the [variable-graph Green test](variable-graph-green-test.md). Its dual wave starts on each intermediate graph with tangential phase \(-\psi_n\), has two transverse normal roots and is cut off in the fixed interior slab. With the bilinear Green pairing, their opposite momenta lie in the two cones where the physical remainder is negligible. At \(g_n=0\) in the limiting geometry these target momenta at the wall are precisely the two lifts of the tangential component of \(d\). Small charts and short propagation keep the supports inside the open controlled cones. The test uses the normal derivative after the fundamental theorem of calculus, rather than a restriction estimate multiplied by the inverse of the smallest gap. The [Lean average and interval identities](../InverseScattering/CollarAveragedGap.lean) prove the positive-average contradiction and this change of variables in the normal integral.

The exact outer Dirichlet condition would make the tested average zero. Its real part is at least \(c_0-O(h_n)-o(1)\), a contradiction. The argument also applies to any sequence of smooth nested pairs with such a collapsing cap, a common polynomial bound on the inner fields and densities, and shrinking shell volume. Away from the cap the latter hypothesis is enough for the low-frequency step.

## Consequences and scope

* Every positive-curvature reference and every smooth strictly star-shaped reference with indentations has this real pairwise neighborhood. For example, on the unit sphere of directions \(e\), the radial function \(r(e)=1-(e\cdot e_z)^2/2\) gives a smooth strictly star-shaped mirror-symmetric body. The axial front pole is concave: its signed pole curvature in the convention above is \((r(1)+r'(1))/r(1)^2=-2\). The containing-sphere construction still supplies a spreading cap. The [six-critical-point benchmark](late-maximum-real-curvature.md) has both real principal curvatures between \(19/20\) and \(21/20\); it also falls under this theorem even for smooth perturbations without a complete imaginary meridian.
* The exclusion is uniform over all positive wavenumbers and all single directions in this shape neighborhood. The argument proves existence in the smooth topology. It gives no particular finite derivative order, radius or quantitative lower bound for the far-field difference as the walls approach each other.
* A distant enclosing wall need not form this thin cap. For a general trapping inner family the uniform polynomial field bound may also fail. The unrestricted nested uniqueness assertion remains open in this work.

For a fixed inner operator, propagation through the strictly diffractive tangencies of the global support cap gives a pointwise zero-free collar. This yields an all-frequency positive lower bound on shell volume even when the enclosing walls have no common graph or curvature estimates. [Fixed-inner volume bound](fixed-inner-shell-volume.md)
