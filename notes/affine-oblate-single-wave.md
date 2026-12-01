# One-wave uniqueness for affine-radial perturbations near an oblate spheroid

Fix \(A>c>0\), \(M_0=\operatorname{diag}(A,A,c)\), a compact positive frequency interval \(J\), and \(0<d_0\le1\). Put \(\sigma_*=\operatorname{atanh}(c/A)\). Take any \(s>\sigma_*\) and write \(Q_s=\{\omega\in\mathbb C^3:\omega\cdot\omega=1,\ |\operatorname{Im}\omega|<\sinh s\}\). There is a \(\delta>0\) such that the following holds.

Let \(M\) be real with \(\|M-M_0\|<\delta\), and let \(h\) be holomorphic on \(Q_s\), real on \(S^2\), with \(\sup_{Q_s}|h|<\delta\). The bounded solid with wall
\[
                  x=M(1+h(\theta))\theta,\qquad \theta\in S^2,
\]
is uniquely determined among bounded smooth sound-soft domains with connected exterior by its full complex far field for **each individual** \(k\in J,\ d\in S^2\) with \(|d_3|\ge d_0\). Neither wall needs a rotational or mirror symmetry. The matrix neighborhood includes genuinely triaxial references, with two large semiaxes close to one another; the ratio \(A/c\) can be arbitrarily large. Smallness in the stated norm guarantees an embedded strictly convex reference wall by real \(C^2\) closeness. The proof gives no numerical \(\delta\).

## Continuation on every fixed shell

Suppose a sequence of different competitors gives identical data with \(M_j\to M_0\), \(h_j\to0\) in the indicated norm and \(k_j,d_j\) converging to \(k\in J,\ |d_3|\ge d_0\). Use the **fixed oblate chart**
\[
 X(r,\omega)=(\sqrt{r^2+\beta}\,\omega_1,\sqrt{r^2+\beta}\,\omega_2,r\omega_3),
 \qquad\beta=A^2-c^2 .
\]
It parametrizes the physical complement of \(K=\{x_3=0,\ |x'|\le\sqrt\beta\}\) for \(r>0\). For \(W=M_j^{-1}X(r,\omega)\) the equation for the actual wall reads
\[
              \sqrt{W\cdot W}-1-h_j(W/\sqrt{W\cdot W})=0 .
\]
At \(M=M_0,h=0,r=c\), the square root equals one, the normalized argument is \(\omega\), and the radial derivative is \(c\,\omega\cdot M_0^{-2}\omega\). On every closed tube of width \(\sigma<\sigma_*\), its real part is bounded below by \(c(A^{-2}\cosh^2\sigma-c^{-2}\sinh^2\sigma)>0\). On a small common complex radial neighborhood the normalized arguments stay in \(Q_s\), the square root takes the branch near one, and the function is uniformly close to the limiting one. The implicit function theorem on this compact tube gives a single small \(f_j\), with \(\sup|f_j|=O_\sigma(\|M_j-M_0\|+\|h_j\|_\infty)\), whose real graph \(r=c+f_j(\omega)\) is the wall. Local roots agree by uniqueness. For any \(\tau<\sigma\) the complex latitude estimate gives \(f_j\to0\) in the round harmonic norm \(\mathcal A_\tau\). [Latitude estimate and physical graph conversion](affine-radial-confocal-depth.md#analytic-width-of-the-converted-height)

For every fixed \(0<r_0<c\),
\[
   \int_{r_0}^{c}\frac{dr}{\sqrt{r^2+\beta}}
     =\sigma_*-\operatorname{arsinh}(r_0/\sqrt\beta)<\sigma_* .
\]
Choose an unshifted outer Cauchy slice close enough to \(c\) and \(\tau<\sigma<\sigma_*\) so that propagation from that slice down to \(r_0\) costs strictly less than \(\tau\) per angular degree. The [weighted outgoing inverse](confocal-polynomial-height-transfer.md#outgoing-inversion-after-flattening) and [radial and angular estimates](affine-radial-confocal-depth.md#radial-exponent-with-no-excess-angular-loss) identify the continuation of the actual total fields on the shell and give holomorphic convergence on a small neighborhood of each compact part of it. Equality of the two \(\beta_i\)'s preserves the separation: the compressed angular tensor, its bounded quadratic potential, and the smooth commuting angular operators have the same formulas for \(A_{\rm sep}=\operatorname{diag}(-\beta,-\beta,0)\). The joint block estimates use just the degree-two potential and the ordered round eigenvalues. The radial coefficient is \(D(r)=(r^2+\beta)^2\) and the sharp real exponent is \(1/\sqrt{r^2+\beta}\). There is positive spare weight on each fixed \(r_0>0\). This argument asserts convergence on fixed shells of positive radius and requires no control of the perturbed fields at \(r=0\). [Oblate separated field](spheroidal-oblique-projection.md)

For the limiting oblate field the common complex zero germ with its Schwarz reflection has dimension at most one off its wall and disk. At the wall the analogous statement holds after removing \(r-c\). Indeed, take the real meridian planes through the axis. Their common axial value is a holomorphic function of radial position, nonzero in the far zone, whose zeros are discrete. In every nonexceptional such plane a common complex curve of the original fields has a single radial value and its whole angular fiber is nodal. Here \(d_3\ne0\) makes every meridian nonexceptional. A common reduced hypersurface at an off-axis wall point would meet a real open interval of meridians in curves (use a local defining equation and a complex line with an isolated zero). At an axis point intersect it with each meridian through the point. On a small radial disk the only possible axial zero is the wall radius. Thus the reduced field would vanish on an open patch of that wall. This would force both Dirichlet and normal data to vanish there, contrary to the incident field at infinity. The same argument at tangential incidence simply discards at most one exceptional meridian. [Spheroidal meridian germ argument](spheroidal-complex-hypersurfaces.md) · [Division at the wall and persistence under convergence](triaxial-reduced-wall-germs.md)

In a chart near the perturbed wall, make the shift \(r\mapsto r+f_j(\omega)\), divide by the fixed simple wall factor, and use the integral formula for the quotient. The two reduced holomorphic functions then converge on smaller charts. The transverse complex slice argument in the preceding reference excludes a smooth real common-zero wall patch anywhere off the moving wall in each fixed compact shell \(r\ge r_0>0\), including patches of arbitrarily small size. The exclusion is local and applies for all sufficiently large \(j\) once the compact shell is fixed.

## Confining an arbitrary competitor

The direct fields have a common far zone where they do not vanish, by uniform bounds for their outgoing layer densities on these smoothly converging reference walls. Any matching competitor \(C_j\) is in a common ball: its farthest Euclidean point, if in that zone, is exposed to infinity along its outward ray, contradicting the zero Dirichlet value there. [Direct field and far-field continuity](https://arxiv.org/abs/2110.05393)

If a competitor protrudes outside the reference, maximize \(r-c-f_j(\omega)\) on its closure where \(r\ge c/2\). The maximum is strictly positive and occurs on the wall away from the inner cutoff because \(f_j\to0\). Along the constant-angular outward ray this quantity increases strictly. The ray therefore misses both solids beyond its starting point. Rellich equality and continuity give a nodal patch on the exposed side of the comparison wall, contradicting the compact-shell exclusion. Thus \(C_j\subseteq D_j\) for all large \(j\). If a contained comparator touches the outer wall, the [nested contact theorem](touching-nodal-boundaries.md) gives equality. For distinct domains the two walls are disjoint.

For a strictly contained competitor reaching \(r\ge r_0\), take its outermost confocal radius. The constant-angular outward ray there misses the competitor. Beyond the reference the fields agree, and continuation along the ray through the reference wall identifies the extended field with the physical comparator field on its connected exterior flank at first contact. This again gives a forbidden smooth wall patch. Use the shell bound starting at \(r_0/2\) to include the endpoint. For each \(r_0>0\), eventually \(C_j\) lies in \(\{|x'|\le\sqrt{\beta+r_0^2},\ |x_3|\le r_0\}\). In particular the obstacles collapse into shrinking neighborhoods of a fixed planar disk. The argument uses only the geometry of the **reference** for isolating positive-radius shells.

## The measured odd part rules out collapse

Let \(S(x',x_3)=(x',-x_3)\). For a sound-soft obstacle contained in a thickness-\(\eta\) neighborhood of a fixed planar disk, the odd observation part of its far field is bounded in supremum norm by \(C_J\sqrt\eta\). The estimate permits arbitrary smooth, trapping, nonsymmetric comparisons and uses one fixed incidence. It follows from a uniform fixed-ball energy bound for collapsing obstacles and an \(H^1\) lifting of the odd observation test, which vanishes on the disk plane. [Thin-disk far-field estimate, equation (1)](flattening-screen-data.md)

For the limiting oblate spheroid the far field has a nonzero odd observation part at the limiting \(k,d\). If it were even, the scattered field and its reflection would agree in the entire symmetric exterior by Rellich and continuation. On the wall their Dirichlet data would give
\[
                e^{ikd'\cdot x'}\sin(kd_3x_3)=0
                       \qquad\text{for every wall point}.
\]
The wall realizes every height in \([-c,c]\), which is impossible for \(kd_3\ne0\). The actual perturbed patterns converge to this reference pattern. Their odd observation parts therefore cannot be the odd parts of the collapsing competitors. This contradiction proves the theorem uniformly on \(J\) and \(|d_3|\ge d_0\).

For instance take \(A=3,c=1\), \(M=\operatorname{diag}(3+\alpha,3,1)\), \(h=\varepsilon\omega_1^2\omega_2^2\), \(d=(1,1,1)/\sqrt3\), and \(k=5\). For all sufficiently small positive \(\alpha,\varepsilon\), these actual affine-radial nonquadrics are determined against every smooth competitor with connected exterior. The three coordinate reflections and unchanged principal intercepts rule out a quadric wall. The solid contains the unit ball, whose third Dirichlet eigenvalue is less than \(25\), so the squared wavenumber exceeds that of the third solid level. The specific triple \((3,2,1)\) lies outside any **established numerical** neighborhood in this argument. Its current bound is the [positive confocal core radius](affine-radial-confocal-depth.md).

At \(d_3=0\) the limiting odd observation part vanishes by symmetry. Passing to the tangent direction by density cannot preserve the positive lower bound. The existing [tangential spectral test](flattening-screen-data.md) or a bound for [cyclically symmetric comparisons](oblate-cyclic-slab-gap.md) can replace it when their hypotheses hold.
