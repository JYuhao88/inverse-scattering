---
fact_id: 99289cbc8fafac4b
problem_id: single-wave-uniqueness
author: workspace_coordinator
predecessors: [48f8a880149cba27, 4a1b296b3d0e60b6]
glossary_introduces: {}
external_refs: [{"key": "DPMM", "authors": ["De Philippis", "Marini", "Mukoseeva"], "title": "The sharp quantitative isocapacitary inequality", "arxiv": "1901.11309", "cited_for": "isocapacitary inequality"}]
---

## statement
Fix one physical incident traveling wave p=exp(ikd·x), k>0, unit d, in 3D. Let D,C be nonempty bounded connected smooth sound-soft domains with connected exteriors, homogeneous Dirichlet trace and Sommerfeld outgoing scattered fields. With Newtonian cap(B_a)=a, k cap(cl D)≤1/4 suffices for D to be uniquely identified among all such C by its complex far field on the observation sphere. There is no location, size, shape, or capacity bound on C. Review the weighted paper proof including all analytic norm inequalities and the exact numerical threshold.

## proof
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
are at most \(k^2J_1/(8\pi)\le\beta^2/(4h)\).
This uses the inequality on the comparison balls only.
The source support itself may contain arbitrarily large
pairwise distances.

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


Base notation, wall identity, singular pairing regularization, and chamber argument:
# Single-wave uniqueness when \(k\,\operatorname{cap}(\overline D)\le 1/6\)

Fix \(k>0\), \(d\in S^2\), and the incident field \(p(x)=e^{ikd\cdot x}\). Let \(D,C\) be bounded nonempty connected smooth sound-soft domains in three dimensions with connected exteriors. Capacity is Newtonian with \(\operatorname{cap}(\overline B_a)=a\). If
\[
 k\,\operatorname{cap}(\overline D)\le 1/6
 \quad\text{and}\quad
 u_D^\infty(\hat x;d,k)=u_C^\infty(\hat x;d,k)
 \quad\text{for every }\hat x\in S^2 ,
\]
then \(C=D\). The capacity condition is imposed on \(D\) alone. Both diameters can be arbitrarily large in wavelengths. The constant is sufficient.

## A cutoff adapted to the charge

Write \(c=\operatorname{cap}(\overline D)>0\), \(b=kc\). The equilibrium potential \(V\) equals one on \(\overline D\), vanishes at infinity, and satisfies \(-\Delta V=4\pi\mu\) for a positive measure of mass \(c\) on the wall. Set \(\eta=(2V-1)_+\) and \(E=\{V\ge1/2\}\). The equilibrium potential of \(E\) is \(\min(2V,1)\), by the exterior Dirichlet characterization, and its leading coefficient at infinity is \(2c\). Isocapacitance and testing the equation for \(V\) against \(\eta\) give
\[
 |E|\le (32\pi/3)c^3,\qquad 0\le\eta\le1,\qquad
 \|\nabla\eta\|_2^2=8\pi c.
 \tag{1}
\]
This cutoff equals one on the original wall. Smoothness there ensures its Sobolev trace agrees with the pointwise value. [Equilibrium cutoff and normalization](diameter-free-layer-energy.md#the-equilibrium-cutoff) · [De Philippis, Marini and Mukoseeva, §1](https://arxiv.org/abs/1901.11309)

Write \(\Phi_k=e^{ik|x|}/(4\pi |x|)\) and \(S_k q=\Phi_k*q\). With \(\nu_D\) pointing out of the solid, the actual smooth complex wall density \(q=(\partial_{\nu_D}u_D)dS\) satisfies \(u_D=p-S_kq\) in the exterior and \(S_kq=p\) on the wall. Indeed the zero extension of \(u_D\) satisfies \((-\Delta-k^2)\widetilde u_D=-q\), and \(\widetilde u_D-p\) is outgoing. Set \(h=S_0q\), \(N=\|\nabla h\|_2\). The continuous static single layer satisfies \(-\Delta h=q\), so \(\int h\,d\bar q=N^2\) by the Dirichlet energy identity. [Physical representation](capacity-obstruction.md#the-necessary-capacity-inequality)

For each compactly supported smooth test \(\phi\), \(q\) pairs equally with \(\phi\) and \(\eta\phi\). Integration against the gradient of \(h\) gives the distributional identity
\[
 q=f-\operatorname{div}F,\qquad F=\eta\nabla h,\quad f=\nabla\eta\cdot\nabla h.
\]
Both functions are supported on \(E\), and
\[
 \|F\|_2\le N,\quad \|F\|_1\le (32\pi c^3/3)^{1/2}N,\quad
 \|f\|_1\le (8\pi c)^{1/2}N.                                  \tag{2}
\]

## Coercivity for the actual charge

Let \(H=\Phi_k-\Phi_0\). Its radial representation is \(H(r)=(ik/4\pi)\int_0^1e^{ikrt}\,dt\), hence \(|H|\le k/(4\pi)\), \(|H'|\le k^2/(8\pi)\). Differentiating \(H'\) and integrating by parts in \(t\) gives
\[
 r H''(r)=-\frac{k^2}{4\pi}\left(e^{ikr}-2\int_0^1 t e^{ikrt}\,dt\right).
\]
Thus \(\|\nabla^2 H(x)\|_{\rm op}\le2k^2/(4\pi |x|)\): the radial and tangential eigenvalues are \(H''\) and \(H'/r\) in a real orthonormal basis. The same weak Hessian is valid through the origin since the gradient is bounded.

For any measurable set of volume \(4\pi a^3/3\), layer cake gives \(\sup_y\int_A |x-y|^{-1}dx\le 2\pi a^2\) and \(\sup_y\int_A |x-y|^{-2}dx\le 4\pi a\). Schur's test therefore bounds the \(1/|x-y|\) operator from \(L^2(E)\) to itself by \(8\pi c^2\). Expand \(q=f-\operatorname{div}F\) in both variables of the pairing with \(H\). In order, the \(ff\), two mixed, and \(FF\) terms are bounded by \((k/4\pi)\|f\|_1^2\), \((k^2/4\pi)\|f\|_1\|F\|_1\), and \((2k^2/4\pi)8\pi c^2\|F\|_2^2\). Consequently
\[
 \left|\int (H*q)\,d\bar q\right|\le \theta N^2,\qquad
 \theta=2b+(4+4/\sqrt3)b^2 .                                    \tag{3}
\]
To justify integration by parts, convolve \(H\) with a smooth radial nonnegative approximate identity. Its value and gradient obey the same uniform bounds. The averaged \(1/r\) majorant of its Hessian is at most \(1/r\) by the spherical mean formula for the Newtonian kernel. Schur bounds the double integral of \(|F(x)||F(y)|/|x-y|\), so dominated convergence applies off the measure-zero diagonal for the \(FF\) term. Bounded convergence handles the other volume terms and local uniform convergence handles the original finite wall measures. Compact source supports allow a test cutoff equal to one in their neighborhood.

Since \(|\nabla(\eta p)|^2=|\nabla\eta|^2+k^2\eta^2\), the trace equality and (3) imply
\[
 (1-\theta)N^2
 \le \left|\int (S_kq)\,d\bar q\right|
 =\left|\int \eta p\,d\bar q\right|
 \le N\sqrt{8\pi c(1+4b^2/3)}.                                  \tag{4}
\]
Everything here applies directly to the physical density, at its given frequency.

## An upper bound on any observation set

Let \(A\) be a bounded measurable set of positive volume \(|A|=4\pi a^3/3\). For the \(f\) term, the \(L^2(A)\) norm of each kernel translate is at most \(\sqrt{a/(4\pi)}\). For the \(F\) term use \(|\nabla\Phi_k|\le (k/r+1/r^2)/(4\pi)\). Its \(k/r\) part has the same translate estimate times \(k\). Its \(1/r^2\) part as an integral operator from \(L^2(E)\) to \(L^2(A)\) has Schur norm at most \(\sqrt{2ca}\), since the two integrals of \(1/(4\pi r^2)\) are bounded by \(a\) and \(2c\). Equations (2) give
\[
 \|S_kq\|_{L^2(A)}
 \le (2\sqrt2+\sqrt{8/3}\,b)\,N\sqrt{ca}.                       \tag{5}
\]
All kernels used for (5) are locally integrable and the indicated absolute-value bounds give finite norms. Thus convolution of the compactly supported distribution \(q=f-\operatorname{div}F\) yields the stated functions almost everywhere.

Divide (5) by \(\sqrt{|A|}\) and use (4). For \(\theta<1\) this gives
\[
 \frac{\|S_kq\|_{L^2(A)}}{\sqrt{|A|}}
 \le \frac{c}{a}\,
 \frac{\sqrt6\,\sqrt{1+4b^2/3}\,(2\sqrt2+\sqrt{8/3}\,b)}{1-\theta}.
 \tag{6}
\]

## Why the two solids must agree

If \(C\not\subseteq D\), Rellich uniqueness gives equality of the total fields on the unbounded common exterior \(G\). Let \(K=\mathbb R^3\setminus G\). A component of \(\operatorname{int} K\setminus\overline D\) meeting \(C\setminus\overline D\) gives a bounded nonempty open \(\Omega\) on whose boundary \(u_D=0\). The portion outside \(\overline D\) of its boundary lies on the exposed comparison wall, reached from \(G\). Truncation of \(u_D\) in its modulus gives \(u_D|_\Omega\in H_0^1(\Omega)\) even when the walls touch. Its real and imaginary parts are independent by unique continuation and the incident phases at infinity. A sign-changing real eigenfunction in their span gives, by Faber–Krahn on its positive and negative sets, \(ka\ge 2^{1/3}\pi\) for the equal-volume radius \(a\) of \(\Omega\). The Dirichlet commutator with \(d\cdot x\) gives \(u_D\perp\partial_du_D\) there. Bessel's inequality with the incident plane wave then gives \(\|u_D-p\|_{L^2(\Omega)}^2>|\Omega|/2\). [Chamber, sign domains and the half-mass proof](traveling-chamber-scattered-mass.md)

For \(b\le1/6\), \(4/\sqrt3<7/3\) gives \(\theta\le55/108\). The three bounds \(\sqrt6<49/20\), \(\sqrt{28/27}<51/50\), and \(2\sqrt2+\sqrt{8/3}/6<17/6+11/40=373/120\) imply that the coefficient of \(c/a\) in (6) is less than \(16\). Indeed \((49/20)(51/50)(373/120)(108/53)<16\). Since \(2^{1/3}>5/4\) and \(\pi>31/10\), \(ka>31/8\). Hence
\[
 \|u_D-p\|_{L^2(\Omega)}/\sqrt{|\Omega|}
 < 16(1/6)(8/31)=64/93<1/\sqrt2 .
\]
This contradicts the chamber estimate. We conclude \(C\subseteq D\). By monotonicity \(k\operatorname{cap}(\overline C)\le1/6\) too. Interchanging the two domains proves \(D\subseteq C\), including the case of nested touching walls.

## Scope at fixed frequency

The earlier [locating-ball estimate](small-capacity-single-wave-uniqueness.md) had the parameter \(c(1+kR)^2/R\le10^{-4}\), which implies \(4kc\le10^{-4}\). The present proof imposes only \(kc\le1/6\). For example, a tube of radius \(w\) around a smooth closed embedded space curve of length \(L\) has capacity at most \(L/(2\log(h/w))\) for \(w<h\) below its tubular reach, by the logarithmic cutoff in each normal disk. Thus \(w\le h e^{-3kL}\) suffices irrespective of the knot type or the diameter. When \(kc>1/6\), (6) remains a conditional estimate if \(\theta<1\), but the comparison just proved does not settle general single-wave uniqueness. The physical and potential-theoretic steps above are paper arguments. [Lean checks of the scalar estimates](../InverseScattering/RadiusFreeCapacityChecks.lean)


# A scattered-mass budget for a physical plane wave

Fix a bounded smooth sound-soft obstacle \(D\subset\mathbb R^3\) with connected exterior \(X_D\), a wavenumber \(k>0\), and a unit direction \(d\). Write its actual total field \(U=P+s\) with \(P(x)=e^{ikd\cdot x}\) and \(s\) outgoing. The estimates below use the complex traveling wave. They do not apply as stated to a freely chosen standing or Herglotz incidence.

## Half a chamber volume in scattered mass

Suppose a bounded nonempty open set \(\Omega\subset X_D\) has \(U|_\Omega\in H^1_0(\Omega)\). The weak Helmholtz equation then makes \(U|_\Omega\) a Dirichlet eigenfunction at \(k^2\). No smoothness of \(\partial\Omega\) is required. In particular this applies to each bounded component of the nonzero set of the physical total field, by truncation in the field value. [Sobolev zero extension for these components](nodal-count.md)

Use the complex \(L^2(\Omega)\) product linear in its first entry. The eigenspace \(E=\ker(-\Delta^{\rm Dir}_\Omega-k^2)\) is orthogonal to \(\partial_d E\). In fact multiplication by \(\ell(x)=d\cdot x\) preserves \(H^1_0(\Omega)\). Test the equations for \(u,v\in E\) using \(\ell v,\ell u\) respectively, conjugating the second weak identity, and subtract. The result is
\[
 0=\int_\Omega(\overline v\,\partial_d u-u\,\partial_d\overline v)
   =2\langle\partial_d u,v\rangle .
\]
The last integration by parts follows by approximating in \(H^1_0\). The same approximation with the smooth plane wave gives \(\langle\partial_d U,P\rangle=ik\langle U,P\rangle\). Thus \(U\) and \(\partial_d U\) are orthogonal, and they probe the same plane-wave coefficient. Bessel's inequality gives
\[
 |\langle U,P\rangle|^2
       \left(\|U\|^{-2}+\frac{k^2}{\|\partial_d U\|^2}\right)\le|\Omega|.
\]
Here \(U\) cannot vanish identically on \(\Omega\) by exterior unique continuation and the nonzero incident limit. No nonzero \(H^1_0\) function on a bounded set has zero derivative in a fixed direction: its zero extension is an \(L^2(\mathbb R^3)\) function constant on almost all lines in that direction. In particular the transverse energy of \(U\) is strictly positive and
\[
 t=\frac{\|\partial_d U\|^2}{k^2\|U\|^2}\in(0,1),
\]
using \(\|\nabla U\|^2=k^2\|U\|^2\). With \(s=U-P\), completion of the square yields
\[
 \begin{split}
 \|s\|^2
   &\ge |\Omega|+\|U\|^2
             -2\|U\|\sqrt{|\Omega|\,t/(1+t)}\\
   &\ge \frac{|\Omega|}{1+t}>\frac{|\Omega|}{2}.
 \end{split}
\]
A positive transverse Dirichlet bound \(\lambda_\perp\|U\|^2\le\|\nabla_{d^\perp}U\|^2\) improves the coefficient to \(1/(2-\lambda_\perp/k^2)\). For example if the shell lies in a strip of width \(W\) in a direction perpendicular to \(d\), integrate the Dirichlet interval inequality along that direction and take \(\lambda_\perp=\pi^2/W^2\). All norms in this calculation are over \(\Omega\).

## An intrinsic test for protruding competitors

Let \(v_k=4\pi^4/(3k^3)\), the volume of the three-dimensional ball with first Dirichlet eigenvalue \(k^2\). On every such chamber the real and imaginary parts of \(U\) are independent: a real relation extends to \(X_D\) by unique continuation and is contradicted along rays with two recurrent incident phases. A linear combination changes sign on the chamber, and the two sign sets have Rayleigh quotient \(k^2\). Faber–Krahn gives \(|\Omega|\ge 2v_k\). [The two-sign argument](nodal-count.md#explicit-volume-estimate)

Suppose another bounded smooth connected sound-soft solid \(C\) with connected exterior gives the same complete complex far field and \(C\not\subset D\). Since smooth solids are regular open, \(C\setminus\overline D\) contains an open set. Let \(G\) be the unbounded common exterior and \(K=\mathbb R^3\setminus G\). A component of \(\operatorname{int}K\setminus\overline D\) meeting \(C\setminus\overline D\) is a bounded nonempty open \(\Omega\). Its boundary lies on the reference wall or on the filled frontier \(\partial K=\partial G\). On that frontier outside \(\overline D\), the comparison wall is reached from \(G\) and Rellich and continuity give \(U=0\). The field also vanishes on the reference wall. Smoothness up to the fixed reference wall gives finite \(H^1\) norm, and field-value truncation gives the required zero trace even for an irregular chamber. [Common-exterior discrepancy construction](single-wave-finite-fiber.md)
