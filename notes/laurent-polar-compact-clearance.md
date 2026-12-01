# Compact-frequency clearance of inner tips from a fixed analytic pole

Fix one Laurent outer solid \(O\) and its upper pole \(p=(0,0,a)\). Let \(D\Subset O\) be any smooth sound-soft comparison with connected exterior and the same full complex far field for the same positive frequency and incidence. The [polar axis theorem](polar-axis-abel.md) supplies its upper last axial contact \(h\in(\alpha,a)\). Here are two restrictions on the possible approach \(h\uparrow a\).

1. For a fixed incidence \(d\), only finitely many frequencies in any compact positive band can be accumulation frequencies of such an approach. They are among the zeros of the actual outward normal derivative of the outer total field at \(p\). On every compact band avoiding those zeros, \(a-h\) has a uniformly positive lower bound, without a regularity bound on the comparisons.
2. On any compact positive band, including the exceptional frequencies, and even with varying incidence, \(a-h\) has a uniformly positive lower bound for comparisons with a common \(C^{1,\gamma}\) upper-tip graph bound on a fixed horizontal disk, for any fixed \(0<\gamma\le1\). No bound is needed on the shape away from that patch. In particular, an approaching sequence must either lose the uniform graph radius or lose the uniform graph seminorm.

These are local restrictions independent of shell multiplicity. They also apply at the lower pole after reflection. The argument works for any real-analytic outer wall with a local horizontal pole chart, provided the comparisons have such last axial contacts. For the Laurent wall the existence and strict lower cutoff of those contacts come from its polar fold.

## A common analytic pole collar

Shift the vertical coordinate by \(a\), writing real points as \((x',z)\) and the reference boundary near \(p\) as \(z=\psi(x')\), with \(\psi(0)=0\) and \(D\psi(0)=0\). Let \(U_{k,d}\) be the physical outer total field analytically extended over this chart. For \(k\) and \(d\) in a compact parameter set, these extensions exist on one common smaller complex neighborhood and converge uniformly there on compact subsets when \((k,d)\) converges. As in the [uniform polar-collar argument](laurent-static-axis-gap.md#the-seed-and-its-continuation-under-perturbation), analytic boundary estimates apply to the homogeneous Dirichlet equation in a fixed analytic chart. The physical solutions have common local norm bounds by continuity of the direct problem. The flattened coefficients have common analytic bounds, so the local factorial estimates give a common extension neighborhood and common complex bounds. Montel compactness and agreement on a real exterior open set identify the limit uniquely. Here only the frequency and incident direction vary, so the chart and its ellipticity are fixed. [Analytic boundary regularity, Morrey §5.7](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf#page=88) · [Direct problem and its Dirichlet-to-Neumann map, Dalla Riva–Luzzini–Musolino](https://arxiv.org/abs/2110.05393)

In a smaller product chart the homogeneous Dirichlet data give the holomorphic factorization
\[
 U_{k,d}(x',z)=(z-\psi(x'))\,G_{k,d}(x',z),\qquad
 G_{k,d}(x',z)=\int_0^1
   \partial_z U_{k,d}\bigl(x',\psi(x')+t(z-\psi(x'))\bigr)\,dt .
\]
Indeed the restriction to the complexified wall vanishes by holomorphic identity from the real wall, and the integral divides out its graph equation. The \(G_{k,d}\) have the same local continuity in parameters, with derivatives on smaller charts. Their value at the origin is the physical outward normal derivative \(q(k,d)\) at \(p\).

If \(D\) matches, the comparison field equals this reference extension in the component of the chart's exterior of \(D\) reached from above the axial tip. To see this, Rellich gives equality in the outer physical exterior. The entire real upper ray beyond the comparison's last axial contact is in the comparison exterior. Its portion in the chart reaches the reference exterior, and ordinary unique continuation gives equality in its local component. Thus the real point \((0,h-a)\) is a zero of \(U_{k,d}\) by the Dirichlet condition. Since \(h<a\), it is a zero of \(G_{k,d}\) whenever this point is in the chart.

## Exceptional frequencies for a fixed incidence

At each fixed \(d\), \(q(k,d)\) is real analytic in \(k\) down to zero. This follows by applying the analytic exterior Dirichlet-to-Neumann map on the fixed smooth wall to \(-e^{ikd\cdot x}\), adding the incident derivative, and evaluating that smooth trace at \(p\). At zero frequency the total field is one minus the capacitary potential. Its outward derivative is strictly positive by the maximum principle and Hopf's boundary lemma. Thus \(q(\,\cdot\,,d)\) is nontrivial, and its zeros in a compact positive band are finite. [Analytic Dirichlet-to-Neumann dependence, Dalla Riva–Luzzini–Musolino](https://arxiv.org/abs/2110.05393)

If \(h_j\uparrow a\) for a sequence of matched comparisons with \(k_j\to k_*\), the zeros \(G_{k_j,d}(0,h_j-a)=0\) imply \(q(k_*,d)=0\) by the joint collar continuity. Conversely, on a compact set with \(\min_k|q(k,d)|>0\), the same continuity gives a common zero-free collar for \(G_{k,d}\) along the axis. This proves the first restriction, with no assumption of symmetry or a shape bound on \(D_j\).

## A fixed graph patch excludes approach even at a degenerate pole

Suppose to the contrary that \(h_j\to a\) through matches with \(k_j\to k_*>0\), \(d_j\to d_*\), and a common \(C^{1,\gamma}\) bound \(M\) for the real upper-tip graphs \(z=b_j(x')\) on a fixed disk about \(x'=0\). Write \(b_j(0)=h_j-a\). Shrink the disk if needed to lie in the above chart. This is possible uniformly on a sufficiently small disk, by the bound and convergence of the tips. Strict enclosure gives \(b_j(x')<\psi(x')\) there. The gradients \(Db_j(0)\) tend to zero, without assuming axial symmetry: for either sign of a unit direction \(e\), compare at \(x'=r e\) and use
\[
 b_j(r e)=b_j(0)+r Db_j(0)e+O(Mr^{1+\gamma}),\qquad \psi(r e)=O(r^2).
\]
Take \(j\to\infty\) at fixed \(r>0\), then \(r\downarrow0\). The estimates are uniform in \(e\).

Each graph point in the smaller chart is a zero of the same \(U_{k_j,d_j}\). For this, its upward side is the comparison exterior at the tip, since that is a last axial contact and the boundary there is a graph. The upward side is consequently exterior on the connected graph patch. Follow a compact path on the patch from the tip to the graph point. A thin exterior collar of this path stays in the reference chart and connects to the upper axial ray. The collar can depend on \(j\), since local regularity of each embedded boundary suffices. Unique continuation in the comparison exterior along this path, followed by continuity to the wall, then gives the claimed zero. The presence of another comparison wall piece elsewhere in the chart does not change this argument. Strict enclosure now gives \(G_{k_j,d_j}(x',b_j(x'))=0\) on the smaller patch.

At the limiting frequency and incidence write \(P_m\) for the first nonzero homogeneous Taylor term of \(U_{k_*,d_*}\) about the pole. The germ is nonzero by the exterior Helmholtz equation and nonzero incident tail. Also \(m\ge1\), \(\Delta P_m=0\), and \(P_m(x',0)=0\), by the equation and the exact boundary condition with \(\psi(x')=O(|x'|^2)\). The polynomial \(\partial_z P_m(x',0)\) is not identically zero: otherwise the plane Cauchy data vanish, and \(\partial_z^{n+2}P_m=-\Delta_{x'}\partial_z^n P_m\) makes all Taylor coefficients in \(z\) vanish. The first homogeneous term of \(G_{k_*,d_*}\) is consequently \(Q_{m-1}=P_m/z\). Choose a real unit horizontal direction \(e\) with \(Q_{m-1}(e,0)\ne0\).

For sufficiently small \(\eta>0\), \(Q_{m-1}(e,\zeta)\) is bounded away from zero when \(|\zeta|\le\eta\). Taylor's formula and homogeneity show that, for all sufficiently small real \(r>0\),
\[
 \inf_{|z|\le\eta r}|G_{k_*,d_*}(r e,z)|\ \ge\ c r^{m-1}>0 .
\]
Fix such an \(r\) with \(M r^\gamma<\eta/3\), inside the common graph disk. For large \(j\), the axial height defect and the slope at zero give \(|b_j(r e)|<\eta r\). Uniform convergence of \(G_{k_j,d_j}\) on this fixed short vertical segment then excludes their zero at \((r e,b_j(r e))\). This contradiction proves the second restriction. The proof still works with any common \(C^1\) modulus of continuity for the graph gradients.

The argument excludes accumulation of compatible nodal tips at the physical pole under the indicated conditions. It does not exclude a compatible tip at a fixed intermediate height between the fold and the pole. The [rotated-tail uniqueness argument](laurent-rotated-tail.md) decides that case for a second Laurent wall using its particular global analytic continuation. A local analytic graph at an arbitrary compatible tip does not supply such a return tail.
