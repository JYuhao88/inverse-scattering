# Finitely many matching frequencies along an outward flow

Fix a unit incident direction \(d\) and bounded \(C^\infty\) sound-soft domains \(K,L\subset\mathbb R^3\) with connected exteriors and \(\overline K\subset L\). The domains can have any genus. There is a bounded real-analytic vector field on \(\mathbb R^3\) with a complete flow \(\Phi_t\) such that \(L_t=\Phi_t(L)\) satisfies
\[
 \overline{L_t}\subset L_{t+h}\quad(h>0),
 \qquad
 \operatorname{cap}(L_t)\longrightarrow\infty\quad(t\to+\infty).
\]
The velocity is strictly outward at every point of every moved wall. With this choice, there are only finitely many pairs \((t,k)\), \(t\ge0\), \(0<k\le k_{\max}\), at which \(K\) and \(L_t\) have the same full complex far field, for each finite \(k_{\max}\). If \(K\) is strictly convex with positive principal curvatures, there are only finitely many such pairs over all \(k>0\). For any fixed \(K\) as above, the set of bad times \(t\) for at least one \(k>0\) is countable. In particular arbitrarily small positive outward moves separate the two data sets at every positive frequency. This is a result for a constructed one-parameter family through the prescribed template.

## Constructing an escaping analytic flow

Choose a vertical coordinate \(z=x\cdot e_z\), let \(H=\max_{\partial L}z\), and denote the outward unit normal by \(\nu\). All maximizers have \(\nu=e_z\) because \(L\) lies on the lower side of the supporting plane there. By compactness, choose \(\varepsilon>0\) so that \(\nu\cdot e_z>1/2\) on the wall where \(z>H-2\varepsilon\). Use smooth nearest-point projection in a tubular neighborhood of \(\partial L\) to extend its normal to a vector field \(N\) in the tube. Choose a smooth compactly supported cutoff \(\chi\) in the tube with \(0\le\chi\le1\), equal to one on the wall below \(H-2\varepsilon\) and zero everywhere in the upper slab \(z\ge H-\varepsilon\). Then
\[
 V_0=e_z+\chi(N-e_z)
\]
is smooth, strictly outward on the wall, and equal to \(e_z\) throughout the upper slab. The correction \(C=\chi(N-e_z)\) extends smoothly by zero off the tube and is compactly supported.

Set \(V=e_z+G_\sigma*C\), with the isotropic Gaussian \(G_\sigma\) of sufficiently small variance. Convolution converges in global \(C^1\) as \(\sigma\downarrow0\). The minimum outward normal component on the compact wall stays positive, and \(V_z\ge1/2\) in the upper slab. The Gaussian convolution has an entire extension to the complex spatial coordinates. The real vector field is bounded with bounded first derivatives, so its flow is complete. Its divergence in the upper slab is bounded in absolute value by a function of \(z\) with Gaussian decay as \(z\to+\infty\), uniformly in horizontal coordinates. This follows directly by differentiating the Gaussian and using the compact support of \(C\).

The flow transports its own velocity, \(V(\Phi_t(x))=D\Phi_t(x)V(x)\). On a moved wall the outward normal is parallel to \(D\Phi_t(x)^{-T}\nu(x)\), so the sign of the outward normal component is preserved. Smoothness and strict positivity on the original compact wall give \(\Phi_{-h}(\overline L)\subset L\) for sufficiently small \(h>0\). For example use the signed distance in a collar, where its derivative under the backward flow is strictly negative, and bounded speed away from the collar. The flow law extends the inclusion to every \(h>0\), and transport by \(\Phi_t\) proves strict nesting. At every finite time the moved domain is bounded and diffeomorphic to \(L\), and its exterior remains connected.

Choose an open ball \(B\Subset L\) in the upper slab, which exists by moving a top wall point slightly inward. Every trajectory starting in \(B\) stays in the slab and satisfies \(z(\Phi_t x)\ge z(x)+t/2\). Integrating the absolute divergence bound along these trajectories gives
\[
 \sup_{x\in B,\,t\ge0}\int_0^t|\operatorname{div} V(\Phi_\tau x)|\,d\tau<\infty.
\]
The Jacobian equation \(\partial_t\log\det D\Phi_t(x)=\operatorname{div}V(\Phi_t x)\) therefore bounds \(|\Phi_t(B)|\) below by a fixed positive number. Also \(z(\Phi_t x)\le z(x)+\|V\|_\infty t\), so one can successively choose increasing times \(t_j\) whose image balls are in disjoint height slabs. The domains are nested, so the first \(j\) image balls all lie in \(L_{t_j}\). Their uniformly positive volumes give \(|L_t|\to\infty\), and the isocapacitary inequality gives \(\operatorname{cap}(L_t)\to\infty\). [Isocapacitary inequality and capacity normalization](capacity-obstruction.md#combining-the-capacity-and-spectral-inequalities)

## Analytic dependence and exclusion of accumulating matches

The flow restricts to a real-analytic curve \(t\mapsto\Phi_t|_{\partial L}\) in \(C^{1,\alpha}(\partial L;\mathbb R^3)\) for any \(0<\alpha<1\). In this construction the holomorphic extension of \(V\) is bounded on a fixed-width complex tube around the real space, as are its derivatives on smaller tubes. On a compact real flow segment, the holomorphic ODE in complex time and initial conditions has a uniform local existence radius. Cauchy estimates in the spatial variables give analyticity in \(t\) locally in the spatial \(C^2\) norm on a compact neighborhood of \(\partial L\), hence in the required boundary Hölder norm. This argument does not require an analytic original wall. The pulled-back boundary data \(-\exp(ikd\cdot\Phi_t(\cdot))\) are jointly real analytic in \((t,k)\) in the same norm. The analytic dependence theorem for outgoing Dirichlet scattering therefore makes the two far fields and their difference jointly real analytic in \((t,k)\), with values in \(C^2(S^2)\). Strict containment stays valid for a small negative interval in \(t\), so \(t=0\) is an interior parameter for local analysis. [Dalla Riva–Luzzini–Musolino, Theorem 4.5](https://arxiv.org/pdf/2110.05393#page=12)

At a full match the fixed-obstacle frequency derivative of the far-field difference is nonzero by the shell mass identity, applied at the fixed time. An accumulating match therefore lies on the local analytic implicit graph \(k=\kappa(t)\) of one real observation with nonzero \(k\)-derivative. The remaining observations vanish along an accumulating sequence on that graph, so each is zero on the graph interval by its one-variable identity theorem. Every point of this local graph is a full match and an accumulation point. This uses the same argument as for dilations and allows multiple shell eigenvalues. [Frequency derivative and local-graph argument](scale-finiteness.md#an-accumulating-match-would-give-a-descending-frequency-branch)

Put \(\lambda=\kappa^2\) and \(v=u_K(\kappa(t),d)\) on \(\Omega_t=L_t\setminus\overline K\) along the graph. The derivative at fixed spatial points satisfies \((\Delta+\lambda)\dot v=-\lambda'v\). It is zero on the fixed inner wall, and on the outer wall \(\dot v=-V_n\partial_\nu v\), where \(V_n=V\cdot\nu_{L_t}>0\). Green's identity gives
\[
 2\kappa\kappa'\int_{\Omega_t}|v|^2
 =-\int_{\partial L_t}V_n|\partial_\nu v|^2<0.
\]
Here \(v\) is nonzero by unique continuation, and its outer normal trace cannot vanish identically by boundary Cauchy uniqueness. Thus every local graph of matches descends in \(k\) as \(t\) increases.

For every match, the capacity and shell volume inequalities give
\[
 \operatorname{cap}(L_t)\le M_K(k,d),\qquad
 |L_t\setminus\overline K|\ge |B_{\pi/k}|,
 \qquad
 M_K(k,d)=\frac{\|\partial_\nu u_K(k,d)\|_{L^1(\partial K)}}{4\pi}.
\]
In three dimensions the static Dirichlet limit makes \(M_K\) bounded at \(k=0\), and the outgoing solution on a fixed smooth wall gives continuous dependence for positive \(k\). Combined with \(|L_t|\le(4\pi/3)\operatorname{cap}(L_t)^3\), these inequalities exclude all matches below a fixed positive \(k\), uniformly in \(t\). They also bound \(t\) uniformly whenever \(k\) is bounded above, by the growth of \(\operatorname{cap}(L_t)\). [Capacity, normal mass and low frequency](capacity-obstruction.md) · [Dalla Riva–Luzzini–Musolino, Corollary 4.4](https://arxiv.org/pdf/2110.05393#page=12)

More precisely, take the derived set of strict matches in the open parameter region admitting also a small interval of negative times. If an accumulation occurs at \((t_0,k_0)\), \(t_0\ge0\), intersect the derived set with \(t\ge t_0\) and \(k\le k_0\). This intersection is compact by the preceding bounds, passing them to limits of matches using \(k\le k_0+1\) for the approximating sequence. Closedness of the zero set on the admissible region ensures all these accumulation points are matches. A point with maximal \(t\) in this intersection admits a local graph moving to larger \(t\) and smaller \(k\), contradicting maximality. Every bounded frequency band has a compact set of matches for \(t\ge0\), so the absence of accumulation makes each such set finite. Exhaust \(k>0\) by countably many bands to get countably many bad times. The fixed positive-curvature inner high-frequency theorem yields the claimed global finiteness when applicable. [Checked compactness argument](../InverseScattering/ScaleFiniteness.lean) · [Fixed-inner high-frequency exclusion](high-frequency-upstream.md)

## Preserving rotation and mirror symmetry

If \(L\) is invariant under rotation about \(z\) and reflection \(z\mapsto-z\), one can choose an equivariant flow. Here \(H>0\). Use the real-analytic background field \(\tanh(z)e_z\) in place of \(e_z\). On the upper and lower caps it points in the appropriate outward direction, provided \(\varepsilon\) is small with \(H-2\varepsilon>0\). Use a cutoff even in \(z\), equal to one on the middle wall and zero in both outer slabs, with compact support in the tubular neighborhood. The normal extension by nearest-point projection is equivariant, as is the cutoff chosen using the distance to the wall and \(|z|\). Convolve the compact correction with an isotropic Gaussian. The resulting field is equivariant and remains strictly outward. It has positive vertical speed bounded below in the upper slab. There its divergence has the previous Gaussian-decaying correction and the background term \(\operatorname{sech}^2 z\), which is integrable along the upward trajectories. The same volume, capacity and analyticity arguments apply. The proof uses no symmetry of the incidence.

## Both walls can move

Choose a second analytic outward flow \(\Psi_\tau\) through \(K\) using the same construction, fix \(\delta>0\), and set
\[
 K_t=\Psi_{-\delta(1-e^{-t})}(K),\qquad L_t=\Phi_t(L),\qquad t\ge0.
\]
The outer domain expands and the inner domain shrinks, preserving strict separation. For \(t\ge0\), the inner wall remains in a compact smooth family parametrized by the closed interval \([-\delta,0]\), including its limiting wall. Both parameter curves admit a small extension to negative \(t\) retaining strict containment. Enlarge the compact inner family to \([-\delta,\tau_*]\) for some small \(\tau_*>0\) to include those negative times. Joint analyticity of the data holds as above. Pull back the normal traces by \(\Psi_\tau\). The joint continuity of the exterior Dirichlet-to-Neumann map, including the static problem at \(k=0\), bounds \(M_{K_t}(k,d)\) uniformly on every \(0\le k\le k_{\max}\). The surface Jacobians of the embeddings are uniformly bounded on the compact parameter interval. These facts give the same uniform lower bound on matching \(k\) and the same upper bound on matching times within a frequency band. [Dalla Riva–Luzzini–Musolino, Corollary 4.4](https://arxiv.org/pdf/2110.05393#page=12)

Along a local curve of matches, let \(V_i,V_o\) be the normal speeds measured with the outward normals of the two domains. Then \(V_i<0<V_o\). The Eulerian derivative of the inner total field has Dirichlet trace \(-V_i g_i\) on the inner wall, where \(g_i\) is its outward domain normal trace. This is the sound-soft domain derivative. On the outer wall the trace of the derivative is \(-V_o g_o\) by differentiating the zero trace of the same field, which is regular there by strict nesting. The outward shell normal equals the outer domain normal on the outer wall and its negative on the inner wall. Thus Green's identity gives
\[
 \lambda'\int_{L_t\setminus\overline{K_t}}|v|^2
 =-\int_{\partial L_t}V_o|g_o|^2
  +\int_{\partial K_t}V_i|g_i|^2<0.
\]
At a fixed time the partial \(k\)-derivative still comes from the fixed-pair mass identity. The compact quadrant proof therefore applies with both walls moving, yielding finite pairs per bounded band and all-frequency separation outside a countable set of times. This argument does not supply a uniform high-frequency cutoff for the moving family. [Kirsch, domain derivative, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf#page=4)


For either constructed path and any prescribed finite \(k_{\max}\), there is an \(\eta>0\) such that **every** \(0<t<\eta\) separates the far fields simultaneously for all \(0<k\le k_{\max}\). Indeed the positive bad times in that band are finite, so if they exist they have a positive minimum. The starting pair itself can be exceptional. For the fixed strictly convex positive-curvature inner body the same assertion holds for the entire positive frequency axis.

## A perturbed path free of matches at every positive time

There is a finite-dimensional refinement of the construction that removes every positive-time match, even when both walls move. Let \(h_1,\ldots,h_m\in C^\infty(\partial L;\mathbb R)\) be real-linearly independent and write \(h_a=\sum_{j=1}^m a_j h_j\), \(a\in\mathbb R^m\). For a small normal height \(h\), let \(\Lambda_h\) be the domain bounded by the graph \(x+h(x)\nu_L(x)\) over \(\partial L\). Put
\[
 \sigma(t)=1-e^{-t},\qquad
 L_{t,a}=\Phi_t(\Lambda_{\sigma(t)h_a})\quad(t\ge0).
\]
Keep \(K\) fixed or use the shrinking \(K_t\) above, independently of \(a\). For all sufficiently small \(a\) the outer wall moves strictly outward, \(\overline K_t\subset L_{t,a}\) and \(L_{0,a}=L\). For almost every such \(a\), there is no match for any \(t>0\) or \(k>0\) at a prescribed \(d\) if \(m\ge3\). If \(m\ge5\), almost every \(a\) gives the same conclusion simultaneously for every \(d\in S^2\). This assertion concerns positive times. The starting pair is prescribed and can itself be a match.

### The deformation and its velocity

Parametrize the graph before flow by \(q_{t,a}(x)=x+\sigma(t)h_a(x)\nu_L(x)\). Write \(\nu_{t,a}^0\) for its outward unit normal at \(q_{t,a}(x)\). For \(t\ge0\), \(|\sigma|\) and \(|\sigma'|\) are bounded by one. Uniform smallness of \(\|h_a\|_{C^1}\) makes \(q_{t,a}\) close to the original wall, \(\nu_{t,a}^0\) close to \(\nu_L\), and \(\partial_t q_{t,a}\) small, uniformly on the wall and in \(t\). The strictly positive original minimum of \(V\cdot\nu_L\) therefore gives
\[
 (V(q_{t,a})+\partial_t q_{t,a})\cdot\nu_{t,a}^0>0.
\]
The transported velocity of \(\Phi_t(q_{t,a})\) is \(D\Phi_t(q_{t,a})(V(q_{t,a})+\partial_t q_{t,a})\). Its moving outward normal is the normalized inverse transpose applied to \(\nu_{t,a}^0\), so the sign of its normal speed is the sign in this display. Positive normal speed gives strict nesting by the signed-distance argument locally in time and then on every compact time interval. Consequently \(K_t\) stays strictly enclosed. The initial top-slab ball may also be chosen in every small graph domain, so the same escaping-volume argument applies to these paths.

For \(t>0\), the normal velocities generated at \((t,a)\) by varying \(a\) are independent. Before the ambient diffeomorphism, a coefficient variation \(b\in\mathbb R^m\) gives the vector \(\sigma(t)h_b(x)\nu_L(x)\). Its normal component is \(\sigma(t)h_b(x)\nu_L(x)\cdot\nu_{t,a}^0\), which vanishes identically only if \(b=0\). Here \(\sigma(t)>0\) and \(\nu_L\cdot\nu_{t,a}^0>0\) by the graph collar. The inverse-transpose normal formula preserves this injectivity after application of \(D\Phi_t\).

The embedding \(\Phi_t\circ q_{t,a}\) is real analytic locally in \((t,a)\) into \(C^{1,\alpha}\), by the same holomorphic-flow estimates and the linear dependence of the smooth graph height on \(a\). The direct far fields are therefore jointly real analytic in the finite parameters and \(k\), and also in local analytic charts for \(d\) when the direction varies. Local \(C^1\) dependence is sufficient for the argument below. At \(a\to0\) the new embeddings converge to the original path in \(C^{1,\alpha}\) uniformly on compact time intervals. [Joint dependence of the far field, Theorem 4.5](https://arxiv.org/pdf/2110.05393#page=12)

### Why the bad coefficients form a null set

Let \(F(a,t,k,d)\in C^2(S^2;\mathbb C)\) be the far-field difference. At each \(t>0\), \(D_aF\) is injective over \(\mathbb R\). In fact \(K_t\) is independent of \(a\). If a coefficient derivative of the outer far field vanishes, the corresponding outgoing domain derivative vanishes by Rellich and continuation. Its Dirichlet trace is \(-b_n\partial_\nu u\), where \(b_n\) is the normal velocity of this coefficient variation and \(u\) is the outer total field. A nonzero smooth \(b_n\) is nonzero on an open wall patch. The trace identity would then force both Cauchy traces of \(u\) to be zero there, contradicting Cauchy uniqueness and the incident wave at infinity. This forces \(b_n=0\), hence the coefficient variation is zero. [Kirsch, domain derivative, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf#page=4) · [Injectivity on real normal velocities](shape-matching.md)

At any full match, the \(m\)-dimensional real image of \(D_aF\) is separated by real and imaginary parts of point evaluations on \(S^2\). Some \(m\) such real scalar evaluations are independent on this image. Apply the implicit function theorem to these \(m\) equations, using \(a\) as the solved variable. Every full match in the resulting neighborhood lies on their local \(C^1\) graph \(a=\alpha(t,k)\) for fixed \(d\), or \(a=\alpha(t,k,d)\) when \(d\) varies. In the latter case take a local two-dimensional chart for \(d\). The nuisance dimensions are respectively two and four. The ambient parameter space is second countable, so countably many of these neighborhoods cover the full matching set. Exhaust each graph domain by compact subsets in its coordinate chart. Their images under \(\alpha\) are compact Lebesgue-null sets in \(\mathbb R^m\) when \(m\) exceeds the nuisance dimension, by the dimension bound for locally Lipschitz maps. Therefore the entire bad coefficient set lies in a countable union of null sets. This proves the choice for all positive times and frequencies at once, without uniform estimates at \(t=0\), \(k=0\), or \(k=\infty\). The underlying dimension step is formalized using a single edge in [ShapePathAvoidance.lean](../InverseScattering/ShapePathAvoidance.lean).

If the starting pair is axial and mirror-symmetric and these symmetries are to be preserved, use the equivariant flows and invariant \(h_j\). Pick \(m\) distinct orbits of the rotation and reflection group on the outer wall, choose smooth nonnegative bumps with disjoint invariant neighborhoods of support, and average each bump over the compact group. The resulting bumps are nonzero, invariant and still independent. Arbitrarily large finite \(m\) is possible because each orbit has dimension at most one on the two-dimensional wall. The rank argument uses the full observation sphere and applies even if the direction \(d\) is oblique to the symmetry axis.
