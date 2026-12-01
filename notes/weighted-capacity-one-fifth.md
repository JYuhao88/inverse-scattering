# A weighted equilibrium cutoff for the diameter-free estimate

Let \(D\) be a bounded nonempty smooth connected sound-soft
domain in \(\mathbb R^3\) with connected exterior. Use Newtonian
capacity normalized by \(\operatorname{cap}(\overline B_a)=a\),
put \(c=\operatorname{cap}(\overline D)\), and let
\(\beta=kc\). We use the acoustic kernel
\(\Phi_k(x)=e^{ik|x|}/(4\pi|x|)\).
The weighted calculation below gives a diameter-free
one-wave uniqueness bound at \(\beta\le1/5\) and, with a
different cutoff level, at \(\beta\le1/4\).
The comparison has no prescribed location, diameter or
capacity. It is a bounded nonempty smooth connected sound-soft
domain with connected exterior.

## Moments of a cutoff from its levels

Write \(V\) for the equilibrium potential of \(\overline D\)
with kernel \(1/|x-y|\), extended by one on the solid. For
\(0<h<1\) set
\[
 \eta=\frac{(V-h)_+}{1-h},\qquad
 A=\|\nabla\eta\|_2,\qquad B=\|\eta\|_2.
\]
It is real, takes values in \([0,1]\), is one on
\(\overline D\), and has compact support. Since the
equilibrium charge has mass \(c\), the equation
\(-\Delta V=4\pi\mu_{\rm eq}\) tested against \(\eta\)
gives
\[
                       A^2=\frac{4\pi c}{1-h}.
\]
For \(0<t\le1\) the superlevel \(\{V\ge t\}\) has capacity
\(c/t\), since its equilibrium potential is \(\min(V/t,1)\).
That truncation is continuous, one on the level set and
harmonic off it, with decaying coefficient \(c/t\) at infinity.
Its energy follows also by testing the equation against the
truncation. [Exact superlevel capacity](filled-capacity-envelope.md#layer-bound-and-the-exact-envelope-capacity)

Thus each positive superlevel \(\{\eta>s\}\), \(0<s<1\),
has volume at most that of a ball of radius
\(\rho(s)=c/[h+(1-h)s]\). Use the isocapacitary inequality
and then layer cake. For a decreasing radial kernel the
integral on each such level is at most the integral on the
corresponding ball centered at the evaluation point. This
does not assume the level set is connected or localized near
that point. Direct integration gives
\[
 \begin{split}
 B^2&\le \frac{4\pi c^3}{3}
     \int_0^1\frac{2s\,ds}{[h+(1-h)s]^3}
          =\frac{4\pi c^3}{3h},\\
 J_1&:=\sup_x\int\frac{\eta(y)}{|x-y|}\,dy
        \ \le\int_0^1 2\pi\rho(s)^2\,ds
          =\frac{2\pi c^2}{h},\\
 J_2&:=\sup_x\int\frac{\eta(y)}{|x-y|^2}\,dy
        \ \le\int_0^1 4\pi\rho(s)\,ds
          =4\pi c\frac{-\log h}{1-h}.
 \end{split}                                                \tag{1}
\]
At \(h=1/2\), for example, replacing \(\eta\) by its support
indicator would give the weaker bounds \(B^2\le |B_{2c}|\),
\(J_1\le8\pi c^2\), and \(J_2\le8\pi c\). Formula (1)
instead gives \(B^2\le |B_{2c}|/4\), \(J_1\le4\pi c^2\)
and \(J_2\le8\pi c\log2\).

## The two weighted layer estimates

Let \(\mu\) be a finite complex measure of finite absolute
Newtonian energy supported on \(\overline D\), and write
\(v=\Phi_0*\mu\), \(N=\|\nabla v\|_2\).
The equality \(\eta=1\) on the source gives the distributional
decomposition
\[
 \mu=-\operatorname{div}F+q,\qquad
 F=\eta\nabla v,\qquad q=\nabla\eta\cdot\nabla v,\qquad
 \|q\|_1\le AN,\quad\|F\|_1\le BN .
 \tag{2}
\]
For example apply \(-\Delta v=\mu\) to \(\eta\) times a
smooth test. Products are in the homogeneous energy space.
Since \(\eta\) is continuous, a mollified product converges
both in the energy norm and uniformly on the finite measure
support, giving the stated identity.

Let \(Q_k=\Phi_k-\Phi_0\). Its radial identity
\(Q_k(r)=ik(4\pi)^{-1}\int_0^1 e^{iktr}\,dt\) gives
\[
 |Q_k|\le k/(4\pi),\qquad |Q_k'|\le k^2/(8\pi),
 \qquad |Q_k''|\le k^3/(12\pi).
\]
The *operator* norm of its spatial Hessian is bounded by
\[
                 L(r)=\max\{k^3/(12\pi),k^2/(8\pi r)\}.
\]
Indeed the radial and two tangential singular values are
\(|Q_k''|\) and \(|Q_k'|/r\) in an orthonormal radial frame.
The formula also gives the weak Hessian, with no atom at the
origin since the first derivatives are bounded near zero.
Another bound, useful without weights, follows by integrating
\(\int_0^1 t^2 e^{ikrt}\,dt\) by parts in \(t\):
\(\|\nabla^2 Q_k\|_{\rm op}\le2k^2/(4\pi r)\).
At \(h=1/2\) the unweighted support indicator in each variable
and Schur's estimate for \(1/r\) give the bound \(4\beta^2\)
on the Hessian contribution to the energy pairing.
It is the operator norm that enters this argument.

For the sharper bound keep the two factors \(\eta\). In
each Schur row of
\(\eta(x)\eta(y)L(|x-y|)\), discard the output factor
\(\eta(x)\le1\). The remaining integral is at most the
layer-cake integral over balls of radii \(\rho(s)\),
since \(L\) is decreasing. If \(\beta/h\le3/2\),
each comparison ball has \(kr\le3/2\), so there
\(L(r)=k^2/(8\pi r)\). Thus both row and column bounds
are at most \((k^2/(8\pi))\int_0^1 2\pi\rho(s)^2\,ds=\beta^2/(4h)\).
This uses the inequality on the comparison balls only.
The source support itself may contain arbitrarily large
pairwise distances. The [separate Schur proof](../experiments/danus/single-wave-uniqueness/benchmark-results/aa1c5703dc5c23a3.md) records the precise rearranged upper bound for this step.

For the full bilinear pairing use (2) in both variables,
with the second source conjugated. The two \(q\) terms
use \(|Q_k|\), and the crossed \(q,F\) terms use
\(|Q_k'|\). In the \(F,F\) term apply the preceding
weighted Schur bound to the two unweighted gradients.
These integrations by parts can also be obtained by
mollifying the compact continuous kernel
\(\eta(x)\eta(y)Q_k(x-y)\). Its mixed derivatives
are in \(L^2(dx\,dy)\), giving convergence of the energy
pairings, while the original measure pairings converge
uniformly on the supports. [Justification of the mixed
integration by parts](diameter-free-layer-energy.md#two-integrations-by-parts-in-the-layer-difference)
The bound on the bilinear layer difference in the
electrostatic norm is therefore
\[
 \theta_h(\beta)
     =\frac{\beta}{1-h}+
             \left(\frac1{4h}
                   +\frac1{\sqrt{3h(1-h)}}\right)\beta^2 .
 \tag{3}
\]

For the observed physical field, put
\(d\mu=\partial_{\nu_D}u_D\,dS\) on the wall, with the
normal into the exterior. The total field is
\(u_D=p-\Phi_k*\mu\) outside \(D\) for the incident
wave \(p=e^{ikd\cdot x}\), so the layer trace is \(p\)
and \(s_D=-\Phi_k*\mu\). Pair this trace with
\(\overline\mu\) and use (3) and the electrostatic
energy identity. As \(\eta\) is real, the crossed
terms in \(|\nabla(\eta p)|^2\) vanish pointwise.
Hence if \(\theta_h<1\),
\[
 N^2\le \frac{4\pi c}{(1-\theta_h)^2}
            \left(\frac1{1-h}+\frac{\beta^2}{3h}\right).
 \tag{4}
\]
This uses the actual outgoing normal trace and its
boundary identity. It does not assume a bound on its
total variation or a prior resolvent estimate.

Now take any measurable observation region \(E\) in the
reference exterior, with \(0<|E|=4\pi R_E^3/3<\infty\).
In (2) the outgoing \(\Phi_k*q\) term has \(L^2(E)\)
norm at most \(\sqrt{4\pi R_E}AN/(4\pi)\), by
Minkowski and \(\sup_y\int_E |x-y|^{-2}\,dx\le4\pi R_E\).
The \(k/r\) part of \(\nabla\Phi_k*F\) has the same
bound with \(A\) replaced by \(kB\). For the
\(1/r^2\) part use the kernel
\(\mathbf 1_E(x)\eta(y)|x-y|^{-2}/(4\pi)\),
acting on \(\nabla v\). Its row bound is \(J_2/(4\pi)\)
and its column bound is \(R_E\), without any geometry
restriction on the target region. Schur and (1) now give
\[
 \|s_D\|_{L^2(E)}
       \le a_h(\beta)N\sqrt{cR_E},\qquad
 a_h(\beta)=\sqrt{\frac{-\log h}{1-h}}
                 +\frac1{\sqrt{1-h}}
                 +\frac{\beta}{\sqrt{3h}} .                 \tag{5}
\]
The singular gradient kernel is locally integrable,
and the Schur bounds give the distributional convolution
as an \(L^2(E)\) function. This justifies use of (2)
with the outgoing fundamental solution.
At \(h=1/2\) replacing \(\eta\) by its support and
taking the two-variable Hessian estimate without weights
would instead give
\(\theta=2\beta+(4+4/\sqrt3)\beta^2\)
and \(a=2\sqrt2+\sqrt{8/3}\beta\).

## Checking the thresholds against a physical chamber

A protruding match gives a discrepancy chamber \(\Omega\)
in the reference exterior. Its two independent real
Dirichlet quadratures imply \(\lvert\Omega\rvert\ge
2|B_{\pi/k}|\), and the complex traveling-wave
orthogonality estimate gives
\(\|s_D\|_{L^2(\Omega)}^2>|\Omega|/2\).
Thus \(kR_\Omega\ge 2^{1/3}\pi\).
Combining the mass bound with (4) and (5) yields the
necessary strict inequality
\[
 2^{2/3}\pi^2<
   \frac{6a_h(\beta)^2\beta^2}{(1-\theta_h(\beta))^2}
           \left(\frac1{1-h}+\frac{\beta^2}{3h}\right).
 \tag{6}
\]
The right side is increasing in \(\beta\) on the range
where these estimates apply and \(\theta_h<1\).
[Physical scattering mass on a discrepancy chamber](traveling-chamber-scattered-mass.md#half-a-chamber-volume-in-scattered-mass)

For \(h=1/2\) and \(\beta=1/5\), use
\[
 \sqrt{2\log2}<\frac65,\quad\sqrt2<\frac{10}{7},\quad
 \sqrt{2/3}<\frac56,\quad \sqrt3>\frac{17}{10}.
\]
Then \(\theta_h\le397/850\) and \(a_h<587/210\).
The right side of (6) is less than
\(30272454064/2262429225<13.381\).
The left side exceeds
\((79/50)(157/50)^2=15.578168\), using
\((79/50)^3<4\) and \(157/50<\pi\).

For the stronger threshold take \(h=1/4\).
Then \(\theta_h=(4/3)\beta+(7/3)\beta^2\) and
\(a_h=\sqrt{(4/3)\log4}+2(1+\beta)/\sqrt3\).
At \(\beta=1/4\), the rearrangement condition
\(\beta/h\le3/2\) holds, and
\[
 \theta_h=\frac{23}{48},\qquad
 \frac1{1-h}+\frac{\beta^2}{3h}=\frac{17}{12},
 \qquad a_h<\frac{281}{100}.
\]
For the last estimate use \(\log4<139/100\) and
\(\sqrt3>19/11\), giving \(a_h<681/500+55/38<281/100\).
The exponential series through degree five at
\(139/100\) already exceeds \(4\), verifying the
logarithm bound. The right side of (6) is thus less than
\[
               \frac{12081033}{781250}=15.46372224,
\]
again strictly below \(15.578168\). Both certificates
use one incident plane wave.

Finally, if a proper smaller obstacle gave the same
datum, a discrepancy chamber inside \(D\) would
also cost at least \(2|B_{\pi/k}|\). But
\(|D|\le4\pi c^3/3\) by isocapacitance, which is
strictly below that volume when \(kc\le1/4\).
This excludes smaller comparisons, including touching
containment. Together with (6) it gives uniqueness
within the stated arbitrary smooth comparison class.
[Filled discrepancy construction and zero extension](filled-capacity-envelope.md#dirichlet-and-volume-costs-of-the-discrepancy-chamber)
