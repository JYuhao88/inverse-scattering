# Finitely many matching scales and wavenumbers

Fix a unit incident direction $d$, a bounded smooth sound-soft inner domain $K$ in three dimensions, and a bounded smooth outer template $L$ strictly star-shaped about $c$, with $(x-c)\cdot\nu_L(x)>0$ on its wall. Assume the obstacles have connected boundaries and connected exteriors. Vary both $s$ and $k$, keeping $K,c,L,d$ fixed, and write $L_s=c+s(L-c)$. A match means equality of the complex far fields in every observation direction for the same plane wave at the same positive wavenumber, with $\overline K\subset L_s$.

**For every finite $k_{\max}>0$, there are at most finitely many matching pairs $(s,k)$ with $0<k\le k_{\max}$.** If $K$ is strictly convex with positive principal curvatures, the set is finite over all $k>0$. Both statements allow multiple eigenvalues of either parity. The choice of template and center matters. Changing them can change the exceptional pairs, and finiteness allows isolated matches.

The [outward-flow extension](outward-flow-finiteness.md) constructs deformations through templates of arbitrary genus and also treats simultaneous motion of both walls.

## An accumulating match would give a descending frequency branch

Translate the whole configuration to $c=0$. Translation gives the same nonzero phase factor on both far fields. Let $s_*>0$ be the maximum over $\bar K$ of the Minkowski gauge of $L$, so strict containment holds exactly for $s>s_*$. For the normalization $u^s(x)=e^{ik|x|}A(\hat x)/|x|+O(|x|^{-2})$, change of spatial variables in the direct problem gives
\[
 F(k,s,\omega)=A_K(k,\omega,d)-s A_L(sk,\omega,d).
\]
For each $\omega$ the real and imaginary parts are real analytic on $k,s>0$. This uses the fixed-boundary combined-field formulation at each positive real wavenumber and local analytic inversion of its invertible boundary operator. The shapes themselves need only be smooth. [Fixed-domain frequency argument](trace-perturbation.md) · [Dalla Riva–Luzzini–Musolino, Theorem 4.5](https://arxiv.org/abs/2110.05393)

At a strict match, $\partial_kF(k,s,\cdot)\ne0$ by the shell mass identity. Some real or imaginary component at some observation direction therefore has nonzero $k$-derivative. By the real-analytic implicit function theorem, all nearby full matches lie on its single analytic graph $k=\kappa(s)$. If full matches accumulate at the base point, the corresponding scale values on the graph are distinct and accumulate at its base scale. For every fixed observation direction, both real components vanish along the very same sequence. The one-variable identity theorem implies they vanish identically on the graph interval. Thus an accumulation point lies on a local curve consisting entirely of full matches. Every interior point of that curve is itself an accumulation point. No assumption on the multiplicity or differentiability of individual shell eigenvalue branches enters here. [Frequency derivative at a match](trace-perturbation.md#frequency-derivative-at-a-hypothetical-match)

On the curve let $v=u_K(\kappa(s),d)|_{L_s\setminus\bar K}$, the **actual** inner total field restricted to the shell. It solves the Dirichlet eigenproblem. Put $\lambda=\kappa^2$ and let $\dot v$ mean differentiation at a fixed spatial point. Its inner trace is zero and its equation is $(\Delta+\lambda)\dot v=-\lambda'v$. The moving outer Dirichlet condition gives $\dot v=-V_n\partial_\nu v$ on the outer wall, where $V_n=(x-c)\cdot\nu/s>0$. Green's identity against $\bar v$ gives
\[
  2\kappa\kappa'\int_{L_s\setminus\bar K}|v|^2\,dx
    =-\int_{\partial L_s}V_n |\partial_\nu v|^2\,dS<0.
\]
The field has positive mass. If its entire outer Neumann trace vanished, the zero Cauchy data and continuation into the connected inner exterior would contradict the incident plane wave at infinity. In particular the branch strictly descends in $k$ as $s$ grows. [Physical normal-trace identity](shape-matching.md)

## Why the branch cannot exist

Write $Z$ for the set of strict matches and $Z'$ for its set of accumulation points in the parameter plane. Suppose $p=(k_0,s_0)\in Z'$ is admissible. The part
\[
 H=Z'\cap\{s\ge s_0,\ k\le k_0\}
\]
is compact. Indeed a fixed smooth $K$ excludes all enclosing matches at $0<k<\epsilon_K$ by the static capacity and shell volume estimates. Also every match satisfies
\[
 s\,\mathrm{cap}(L)=\mathrm{cap}(L_s)
 \le M_K(k,d)=\|\partial_\nu u_K(k,d)\|_{L^1(\partial K)}/(4\pi).
\]
The right side is bounded for $k$ in any compact positive interval by continuity of the direct solution on the fixed wall. Both bounds pass to accumulation points, using $k\le k_0+1$ for the approximating sequence. The derived set is closed, and $s\ge s_0>s_*$ keeps $H$ strictly away from contact. Every member of $H$ is thus an admissible full match by continuity of $F$. [Capacity and low-frequency estimates](capacity-obstruction.md)

Choose a member of $H$ with maximal $s$. Its analytic branch produces arbitrarily close accumulation points with strictly larger $s$ and smaller $k$. These still belong to $H$, contradicting maximality. Hence there is no admissible accumulation point. The argument needs no high-frequency estimate. In particular, if one searched a fixed positive-frequency window and truncated the graph at the window boundary before using its slope, that truncation could hide the necessary continuation.

## The contact endpoint and all positive frequencies

Take a putative infinite sequence of distinct pairs with $k\le k_{\max}$. The preceding uniform bounds force a subsequence to converge with positive limiting $k$, bounded $s$, and $s\ge s_*$. An interior accumulation point was just excluded. At $s=s_*$ the limiting bodies touch and the far fields still agree by continuity. If the bodies differ, this contradicts the smooth nested contact theorem. If $K=L_{s_*}$, the shell volumes tend to zero, whereas every nontrivial shell eigenmode requires volume at least $|B_{\pi/k_{\max}}|$ by Faber–Krahn. This proves finite-band finiteness. In particular the unrestricted set of matching parameter pairs is at most countable. [Touching nested bodies](touching-nodal-boundaries.md) · [Spectral volume bound](capacity-obstruction.md)

For a fixed strictly convex inner body of positive principal curvatures, the upstream ray excludes every enclosing body for $k\ge k_H(K,d)$. Applying finite-band finiteness below this bound proves the all-frequency statement. It also gives a template-independent consequence. For *any* smooth strictly enclosing competitor, a match requires shell volume at least $2|B_{\pi/k_H}|$ using the two independent real shell modes. The corresponding mirror-symmetric axial estimate is $4|B_{\pi/k_H}|$. Every smaller-volume enlargement is excluded for all $k>0$. The frequency threshold here depends on the fixed inner geometry. [Fixed-inner high-frequency exclusion](high-frequency-upstream.md) · [Two- and four-mode bounds](capacity-obstruction.md)

[ScaleFiniteness.lean](../InverseScattering/ScaleFiniteness.lean) proves propagation of the common zeros of an arbitrary family of analytic observations along a local graph, the accumulation property of a continuous graph, and the compact-set maximum argument, including the descending-graph quadrant. The scattering identities, existence of the analytic implicit graph from the physical derivative, and the compactness bounds above are paper derivations.

## Two local observations and the order of an exceptional match

At an admissible match \(p=(k_0,s_0)\), choose a scalar observation \(f_1\) (a real or imaginary component at one direction) with \(\partial_k f_1(p)\ne0\). Its zero set is locally \(k=\kappa(s)\). Some second scalar observation \(f_2\) has nonzero analytic germ on that graph. Otherwise every restriction vanishes on the same connected interval by the one-variable identity theorem, giving a graph of matches through the isolated point. There is consequently an integer \(n\ge1\) and an analytic \(g\) with \(g(s_0)\ne0\) such that
\[
 f_2(\kappa(s),s)=(s-s_0)^n g(s).
\]
These two observations isolate the full match locally. They may be different components of the same direction. At every nearby parameter, the mean value theorem and a uniform lower bound for \(|\partial_k f_1|\) control \(|k-\kappa(s)|\) by \(|f_1(k,s)|\). A uniform \(k\)-Lipschitz bound for \(f_2\) and the displayed factorization then give a constant \(C>0\) with
\[
 |f_1(k,s)|+|f_2(k,s)|\ge
 C\bigl(|k-\kappa(s)|+|s-s_0|^n\bigr).
\]
This measures the finite order to which the second observation can fail to separate nearby scales. The order and the observations depend on the hypothetical matching pair. The [Lean theorem](../InverseScattering/ScaleFiniteness.lean) checks the local two-observation equivalence and the positive finite order given the local implicit graph. For a single choice of observations over the whole family see [finite angular sampling](finite-angular-sampling.md).

For an arbitrary smooth fixed inner obstacle, even with trapping, all sufficiently large dilations of any fixed smooth enclosing template are excluded over all positive frequencies. With a strictly star-shaped inner body, an unbounded sequence of exceptional scale–frequency pairs would have to approach first contact with identical transverse convex projections and unequal walls. [Distant exterior source](trapping-exterior-support.md) · [First-contact endpoint](matching-scale-contact.md)

The [fixed-inner shell-volume bound](fixed-inner-shell-volume.md) extends the positive volume threshold to every smooth strictly star-shaped inner body using a local cap. It also applies to enclosing walls outside the scale family.
