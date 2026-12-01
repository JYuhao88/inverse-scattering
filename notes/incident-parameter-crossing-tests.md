# Incidence parameters and critical contact on a fixed sound-soft wall

Let \(D\) be a fixed bounded smooth connected solid in three dimensions with connected exterior, and let \(\Gamma=\partial D\). For the physical total field of \(e^{ikd\cdot x}\), let
\[
                         q(x;k,d)=\partial_\nu u_D(x;k,d),\qquad x\in\Gamma,
\]
with the normal pointing out of the solid. A distinct, mutually noncontained smooth connected comparison with connected exterior and equal full complex far field forces a separator on \(\Gamma\) in the zero set of this trace. In particular that zero set must contain a nonconstant arc. The same separator depends only on which side of the two walls is in the unbounded common exterior. If several incidences match, **the same separator** is a zero set for all their corresponding traces. [Exposed contact and the critical separator](common-critical-separator.md) · [Transverse-angle restriction](exposed-crossing-angle.md)

## A fixed-point physical nondegeneracy

For every \(x_0\in\Gamma\) and \(k>0\), the function \(d\mapsto q(x_0;k,d)\) is real analytic on \(S^2\) and is nonzero somewhere in every nonempty open incidence aperture. Analyticity follows from the analytic incident Dirichlet data and the bounded fixed-frequency exterior Dirichlet-to-Neumann map. The trace, including its derivatives of any fixed finite order in the wall variable, is smooth jointly in \((x,k,d)\) by smooth-boundary regularity and regular dependence of the direct problem. One can obtain the higher wall regularity from the corresponding boundary estimates on smooth data on a fixed domain. [Dalla Riva, Luzzini and Musolino, Theorem 4.3 and Corollary 4.4](https://arxiv.org/pdf/2110.05393#page=11)

To prove nontriviality at \(x_0\), let \(G_D(z,y)\) be the outgoing Dirichlet Green function for \(-\Delta-k^2\), and put \(P_{x_0}(z)=\partial_{\nu_y}G_D(z,y)|_{y=x_0}\), with the source derivative taken from the physical exterior. In the \(e^{ik|z|}/|z|\) normalization, mixed reciprocity gives
\[
  G_D^\infty(\omega,y)=(4\pi)^{-1}u_D(y;k,-\omega),\qquad
  P_{x_0}^\infty(\omega)=(4\pi)^{-1}q(x_0;k,-\omega).
\]
For the first formula add the free point-source term to the scattered mixed reciprocity identity. Differentiation in the second formula is legitimate since near a fixed boundary source point \(y\) the Green function with observation \(z\) in the far zone is a smooth homogeneous Dirichlet solution in \(y\). More explicitly, cut off the observation variable inside a fixed sphere containing \(y\). In the resulting compact-commutator far-field representation, the source-variable boundary derivative passes inside the integral, taken away from the Green pole. [Mixed reciprocity with the free term and its normalization](https://sites.math.rutgers.edu/~fc292/Cakoni-Colton-Haddar-Ed2.pdf#page=35)

If \(q(x_0;k,\cdot)\) vanished identically, Rellich and unique continuation would give \(P_{x_0}=0\) in the exterior. For any smooth forcing \(F\) compactly supported strictly in the exterior, its outgoing zero-Dirichlet solution \(v_F\) then has \(\partial_\nu v_F(x_0)=\int P_{x_0}(z)F(z)\,dz=0\), by the Green resolvent formula and source symmetry. This cannot hold for all forcings. Take a smooth compactly supported function \(v\) on the exterior closure, zero on \(\Gamma\), with \(\partial_\nu v(x_0)=1\) (a wall collar cutoff times the signed normal coordinate). Approximate \((-\Delta-k^2)v\) by smooth strictly interior compact forcings with support in a common bounding ball and convergence in \(L^p\), \(p>3\). For their outgoing differences, the local \(L^2\to H^2\) estimate on a thin bounded collar gives convergence in \(L^p\) there by bounded-domain Sobolev embedding in dimension three. The local smooth-wall Dirichlet \(W^{2,p}\) estimate on a smaller collar and \(p>3\) give convergence in \(C^1\). The limit of the allegedly zero derivatives is \(\partial_\nu v(x_0)=1\). This contradiction proves the claim. It works also when \(k^2\) is an interior Dirichlet eigenvalue, since all the Dirichlet resolvents here are exterior and outgoing. [Outgoing Green resolvent](https://math.mit.edu/~dyatlov/res/res_final.pdf)

## A single-wave criterion on the physical parameter space

Let \(J\subset(0,\infty)\) be an open frequency interval and \(A\subset S^2\) an open incidence aperture. Suppose that at each zero in \(\Gamma\times J\times A\), the differential of \((\Re q,\Im q)\) in the joint wall, frequency and incidence variables has real rank two. Then for an open dense, full-measure set of \((k,d)\in J\times A\), the actual trace has only finitely many zeros on \(\Gamma\). Indeed, the zero locus in the product is a smooth codimension-two manifold. By Sard, almost every parameter is a regular value of its projection to parameter space. At such a value the trace restricted to the wall is transverse to zero, which in dimension two means its zeros are discrete. They are finite by compactness. Transversality on the compact wall is open in the \(C^1\) topology. This excludes all incomparable comparisons for each one of these experiments, including comparisons that may depend on the parameters. Rank two only in wall and direction variables gives the same statement at a fixed \(k\); rank two in wall and frequency variables gives it for a fixed \(d\). [Parametric transversality, Guillemin–Pollack, §2.3](https://web.math.ucsb.edu/~bigelow/books/guillemin_pollack.pdf#page=82)

The rank condition is extra information about the reference. Pointwise analytic nontriviality and positivity at the static endpoint do not suffice for it or for an unconditional parameter measure-zero assertion. For example the analytic family on \(S^2\)
\[
                      e^{ikd\cdot x}(1+x_3^2-k^2)
\]
has positive static trace, the equality \(q(-k,d,x)=\overline{q(k,d,x)}\), and discrete zero frequencies at each fixed \(x\), but has separating zero circles for every \(1<k<\sqrt2\) and every \(d\). This family illustrates the analytic and topological limitation. It is a model of a trace, with no assertion of physical scattering realization.

## Several separate single-wave experiments

An unconditional parameter result holds if more than one wave is measured, without superposing them. At fixed \(k>0\), for a full-measure residual set of pairs \((d_1,d_2)\in A^2\), the simultaneous zero set on \(\Gamma\) of their two physical traces is at most countable. Hence no smooth comparison incomparable with \(D\) can match both waves. For a full-measure residual set of triples in \(A^3\), that ordering assertion holds simultaneously at **every** \(k>0\). For almost every triple at a prescribed \(k\), or almost every quadruple for all \(k>0\), there are no joint zeros at all.

Here is the incidence-counting argument. Work in a countable atlas including incidence coordinates. At a simultaneous zero, for each \(i\) choose a real component \(f_i(x;k,d_i)\) with a nonzero angular derivative of least order \(m_i\ge1\). Such a component and derivative exist by the fixed-point nontriviality and analyticity. Removing one coordinate derivative from the chosen derivative gives a function \(\partial_{d_i}^{\alpha_i} f_i\) which vanishes at that point and has nonzero \(d_i\)-gradient there. The \(m\) equations
\[
                       \partial_{d_i}^{\alpha_i} f_i=0,\qquad 1\le i\le m
\]
are independent on the open locus where these respective gradients are nonzero, since their gradients in the \(m\) disjoint angle variables form a diagonal system of nonzero functionals. This realizes the joint zero locus as a **subset** of a countable union of smooth codimension-\(m\) covering manifolds. One need not assume a constant least derivative order or that any covering manifold consists of actual joint zeros. At fixed \(k\), the covering manifolds have dimension \(2+m\) and project to the \(2m\) angular parameters. Allowing \(k\) to vary adds one dimension to the source.

For \(m=2\) at fixed \(k\), or \(m=3\) with variable \(k\), these are equal-dimensional projections. Sard implies that outside a null set, their fibers are zero-dimensional manifolds, thus countable by second countability. The exceptional critical values are also meagre, since the closed critical locus in each manifold can be exhausted by compact subsets whose images are closed null sets. For \(m=3\) at fixed \(k\) or \(m=4\) with variable \(k\), the dimensions imply instead that the entire projected image of each covering manifold is null and meagre. Countable unions preserve these conclusions. The joint zero set therefore cannot contain the common nonconstant contact arc, and the asserted ordering follows. The two possible strict nestings remain separate problems under these conclusions.

## An explicit static margin for one traveling wave

The outgoing single layer \(S_k\) on \(\Gamma\), with kernel \(e^{ik|x-y|}/(4\pi|x-y|)\), satisfies \(S_kq=e^{ikd\cdot x}\) by the physical Green representation and the zero Dirichlet value. Take \(X=C^{0,\alpha}(\Gamma)\) and \(Y=C^{1,\alpha}(\Gamma)\), with \(0<\alpha<1\). The static single layer is an isomorphism \(S_0:X\to Y\), and \(q_0=S_0^{-1}1\) is the normal derivative of one minus the capacitary potential. The static Hopf lemma gives \(m_0=\min_\Gamma q_0>0\). The layer has an operator Taylor expansion at zero, with
\[
 S_k=S_0+ikJ_0+O(k^2),\qquad
                 J_0 f=\frac1{4\pi}\int_\Gamma f\,dS.
\]
The error is in \(X\to Y\); after the constant term the leading kernel is \(O(k^2|x-y|)\), whose tangential first derivative has a weak singularity with integrable Hölder differences. Equivalently this follows by analytic dependence of the single layer in these smooth fixed-wall mapping spaces. In the normalization \(\operatorname{cap}(B_R)=R\), \(J_0 q_0=\operatorname{cap}(\overline D)\). Thus the first physical correction is purely imaginary and is given by
\[
                    q_1(d)=S_0^{-1}\bigl(d\cdot x-\operatorname{cap}(\overline D)\bigr),
              \qquad q=q_0+ik q_1(d)+O(k^2)
\]
uniformly for unit \(d\). [Physical single-layer representation and static normalization](capacity-obstruction.md#low-frequency-for-a-fixed-inner-obstacle) · [Analytic layer operators, Dalla Riva–Luzzini–Musolino, §2](https://arxiv.org/pdf/2110.05393#page=5)

A norm certificate can use the following three exact residuals. Put \(B_k=S_0^{-1}(S_k-S_0)\), \(B_1=S_0^{-1}J_0\), and \(E_{k,d}=S_0^{-1}(e^{ikd\cdot x}-1-ikd\cdot x)\). If \(\|B_k\|_{X\to X}<1\), then
\[
 \|q-q_0-ikq_1(d)\|_X
 \le
 \frac{\|E_{k,d}\|_X+\|B_k-ikB_1\|_{X\to X}\|q_0\|_X+
                     k\|B_k\|_{X\to X}\|q_1(d)\|_X}{1-\|B_k\|_{X\to X}} .
\]
To obtain it, apply \(I+B_k\) to \(q-q_0-ikq_1(d)\), use \(S_kq=e^{ikd\cdot x}\), and invert by the Neumann-series bound. With the usual Hölder norm dominating the supremum, if the right side is less than \(m_0\), the real part of the physical trace is strictly positive everywhere, which rules out all incomparable matches for the chosen single wave. All three terms in the numerator are \(O(k^2)\). This gives a computable, reference-dependent positive interval, with a finite-frequency test wherever the displayed bounds can be certified. The general small-obstacle criterion in the repository already gives actual uniqueness at sufficiently small \(k\), by a different comparison-volume argument. The static calculation here concerns the stronger pointwise information about the reference flux. [Small-obstacle uniqueness](one-small-obstacle.md)
