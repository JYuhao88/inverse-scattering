# A single high-order contact excludes matching convex walls

Fix axial unit plane-wave incidence \(e^{ikz}\). Let \(D\) be a smooth bounded inner obstacle with connected exterior and physical outgoing total field \(u_D\). Suppose a real meridian probe
\[
                    X(z)=(r(z),0,z)
\]
extends holomorphically to a horizontal strip and stays uniformly outside the inner source on the whole real axis. The finite-order contact test below applies to an outer wall enclosing \(D\) whenever it contains a graph \((\rho_o(z),0,z)\) near a marked real height. It uses finitely many jets of that graph. The rest of the outer wall can be arbitrary, provided it is smooth and has connected exterior.

## A strip bound at one contact

Here is an explicit choice of probe. Take \(R,\alpha,\beta>0\) and
\[
 r(z)=R-\frac{\alpha z^2}{1+\beta z^2},\qquad
 R-\frac{\alpha}{\beta}-\sup_{y\in\overline D}|y_\perp|=\delta>0 .
\]
On the strip \(|\operatorname{Im}z|<h_0<\beta^{-1/2}\) the rational function and its derivative are bounded. Set \(L=\sup|r'|\) there and choose \(0<h<h_0\) so that \(\delta-Lh>0\) and
\[
                    c_h=(\delta-Lh)^2-(1+L^2)h^2>0 .
\]
For every \(y\in\partial D\), the complex bilinear distance squared \(Q_y=(X(z)-y)^2\) has \(\operatorname{Re}Q_y\ge c_h\) throughout \(|\operatorname{Im}z|<h\). Indeed the real part of the complex transverse coordinate moves from \(r(\operatorname{Re}z)\) by at most \(Lh\), and \(|\operatorname{Im}X|\le h\sqrt{1+L^2}\). Also \(|\operatorname{Im}\sqrt{Q_y}|\le|\operatorname{Im}X|\), using \(|(X-y)^2|\le|\operatorname{Re}X-y|^2+|\operatorname{Im}X|^2\). The separated principal layer is therefore holomorphic there. With \(M=\|\partial_\nu u_D\|_1/(4\pi)\),
\[
  F(z)=e^{-ikz}u_D(X(z)),\qquad
  |F(z)|\le B_h:=1+\frac{M e^{kh(1+\sqrt{1+L^2})}}{\sqrt{c_h}} .
\]
On the real axis both the probe and the layer are physical. Choose \(z_a>0\) above the entire inner source by more than \(2M\), and larger than the marked contact height, taken as zero. The same real-axis layer gives \(|F(z_a)|\ge1/2\). The anchor never leaves the strip. [Physical layer and holomorphic continuation](complex-escape.md) · [Explicit star-shaped estimates for \(M\)](cylindrical-double-resonance-example.md#a-geometry-only-mass-bound-for-strictly-star-shaped-inner-walls)

Map the strip to the disk by \(w=\tanh(\pi z/(4h))\), with the contact at \(w=0\), and set \(a=\tanh(\pi z_a/(4h))\in(0,1)\). If \(F\) has a zero of order at least \(N\) at zero, the Schwarz estimate after division by \(w^N\) gives
\[
                              \tfrac12\le B_h a^N .
\]
In detail the disk function has modulus bounded by \(B_h\), and division by \(w^N\) followed by the maximum principle on circles approaching the unit circle bounds the quotient by \(B_h\). The Lean theorem `stripDisk_unit_norm_le_mul_pow_contact` proves the repeated-contact estimate at any zero in the unit disk, starting from a local holomorphic factorization. Here analyticity and the vanishing Taylor coefficients supply the factorization at zero. [Repeated contact in Lean](../InverseScattering/DiskContactOrder.lean#L89)

Suppose now the far fields match and \(\rho_o-r=O(z^N)\) at the contact. Rellich and continuity make \(u_D(\rho_o(z),0,z)=0\) on the real wall patch. For real \(z\) near zero, the mean-value integral in the transverse coordinate then gives \(F(z)=O(z^N)\), because the whole short segment between the two graphs stays a positive distance from \(D\). Since \(F\) is holomorphic, its zero has order at least \(N\). Thus \(B_h a^N<1/2\) excludes a match at this contact alone. A smooth wall with bounded derivatives suffices for this step. Outer analyticity and a complex path on the wall are unnecessary.

There is a quantitative finite-jet variant. For fixed \(N\), evaluate the first \(N\) Taylor coefficients \(c_j\) of \(F(z(w))\) at \(w=0\). If matching would bound them by \(|c_j|\le\epsilon_j\), a sufficient rejection condition is
\[
                 \sum_{j<N}\epsilon_j a^j+\frac{B_h a^N}{1-a}<\tfrac12 .
\]
It follows from Cauchy's bound \(|c_j|\le B_h\) for the remaining coefficients. The \(\epsilon_j\) can be bounded by the deviations of the first \(N\) outer graph jets from the probe jets, using the preceding transverse mean-value identity and the chain rule, with bounds on finitely many derivatives of the separated inner layer. In particular for fixed \(D,k\) and a bounded set of those graph jets, each such bound is \(C_N\) times the maximal jet deviation. This Lipschitz statement follows by applying the mean-value theorem to the corresponding finite chain-rule polynomials in the graph jets and using the bounded layer derivatives on the positive-clearance interval. Taking \(N\) large before shrinking the jet deviations gives an open finite-jet rejection condition. It does not require high-order contact to persist exactly.

## Strictly convex analytic examples with a single contact

Choose a height \(H>0\), an amplitude \(A>R\), and \(\beta H^2<1/3\). For integer \(m\ge1\), set
\[
 f_m(z)=r(z)^2-A^2(z/H)^{2m}.
\]
Its positive component through zero is \((-H_m,H_m)\) with \(0<H_m<H\), since \(r'>0\) on the negative half-axis, \(r'<0\) on the positive half-axis, and \(A(z/H)^m\) increases from zero to \(A\) on \([0,H]\). The outer solid is \(\rho^2<f_m(z)\) in this component. At each tip \(f_m'\ne0\). The implicit function theorem writes the wall there as an analytic graph \(z=z(\rho^2)\). In particular the tip is regular and its principal curvatures are positive, from the negative derivative of \(f_m\) at the upper tip and reflection at the lower tip.

Away from the tips the meridian graph is \(\rho_m(z)=\sqrt{r(z)^2-g(z)^2}\), with \(g(z)=A(z/H)^m\) on \(z\ge0\). Here \(r''(z)=-2\alpha(1-3\beta z^2)/(1+\beta z^2)^3<0\) for \(|z|\le H\). The Hessian of the function \((r,g)\mapsto\sqrt{r^2-g^2}\) in a direction \((v,w)\) equals \(-(gv-rw)^2/(r^2-g^2)^{3/2}\). Its \(r\)-derivative is positive, its \(g\)-derivative is nonpositive, and \(g''\ge0\) on the upper half. Hence \(\rho_m''<0\) there, at the equator by continuity and \(r''(0)<0\), and on the lower half by symmetry. For the surface of revolution the parallel principal curvature \(1/(\rho_m\sqrt{1+\rho_m'^2})\) is positive. Thus the bodies are strictly convex and have everywhere positive principal curvatures.

For example take \(R=4,\ \alpha=1/8,\ \beta=1/16,\ H=2,\ A=5\). All the walls strictly enclose the closed unit ball: on \(|z|\le1\), \(r(z)\ge31/8\) and \(A(|z|/H)^m\le5/2\). The real probe has transverse radius at least two and a fixed gap from every inner contained in that ball. It meets each outer wall only at \(z=0\), with
\[
                r(z)-\rho_m(z)
                  =\frac{A^2(z/H)^{2m}}{r(z)+\rho_m(z)}
\]
of exact order \(2m\). Thus for every fixed \(k>0\) and every fixed such inner, all sufficiently large \(m\) give separation, including at any multiplicity at that frequency.

## One threshold for all frequencies for a fixed star-shaped inner

Keep one strictly star-shaped inner obstacle in the indicated unit ball. On a fixed small real equatorial cap, the graphs \(\rho_m\) converge in every fixed derivative norm to \(r\) as \(m\to\infty\). On the meridian arc there put \(x_m(z)=(\rho_m(z),0,z)\). The phases
\[
                         \phi_{m,y}(z)=|x_m(z)-y|-z,\qquad y\in\partial D
\]
have \(\phi'_{m,y}\le-\epsilon<0\) on a fixed sufficiently small interval around zero, uniformly in \(m\) large. At zero, \(\rho_m'(0)=0\), and the axial component of the unit vector in the direction \(x_m(0)-y\) is uniformly less than one by the fixed transverse clearance and bounded source heights. Continuity and uniform \(C^2\) bounds on the cap preserve the strict margin. Higher derivatives are bounded there by the same cap convergence and separation.

If \(u_D\) vanished on this cap, demodulation and integration against a fixed nonnegative unit-mass smooth test \(\chi(z)\) supported in the interval would give
\[
        1=\int_{\partial D} \frac{q(y)}{4\pi}
             \int \frac{\chi(z)e^{ik\phi_{m,y}(z)}}{|x_m(z)-y|}\,dz\,dS_y .
\]
Two integrations by parts in \(z\), using \(\partial_z e^{ik\phi}=ik\phi'e^{ik\phi}\), bound the right side by \(C M/k^2\), with \(C\) independent of large \(m\) and \(k\). There are no endpoint terms. The star-combined estimate gives \(M\le C_D(1+k)\) with explicit geometric \(C_D\). Thus there is one high-frequency threshold \(K\) such that no sufficiently large member matches for \(k\ge K\). On \(0<k\le K\) the strip bounds above have a common finite \(B_h\) and a common anchor \(z_a\), by the same mass estimate. Choosing \(m\) with \(B_h a^{2m}<1/2\) excludes the whole remaining band. This is an all-frequency separation result for all sufficiently large members with that fixed inner. The high-frequency calculation uses only the cap, even though the outer tips can have large curvature. [Related transverse support estimate](transverse-support-quantitative.md)

Some rational or algebraic outer families may also have an exact escape along their complex wall. The present proof uses the complex extension of the **probe**, and depends only on finitely many jets of the wall and a real anchor. The [equatorial section escape](equatorial-section-escape.md) uses a continued wall arc and an unbounded imaginary height, and the [equatorial pole deformation](equatorial-pole-perturbation.md) introduces controlled poles of the actual wall. In the examples above one can restrict to large even \(m\). For the numerical parameters, \(f_m(ih)=r(ih)^2-A^2(h/H)^{2m}<0\) at \(h=5/2\) for sufficiently large even \(m\), before the pole at \(h=4\). The initial imaginary-height branch therefore cannot remain real positive transverse all the way to that pole. The finite-order argument does not require ruling out other complex escape routes.

These tests exclude a physical match even if the shell is doubly resonant in both parities. The convex construction by itself does not prove the existence of such a resonance within this family.

## A fixed-strip obstruction to fitting arbitrarily many wall jets

Let \(\rho_o\) be a real-analytic upper or two-sided meridian graph on a connected real interval \(I\), with radius tending to zero at one tip. Suppose \(z_n\) are contact heights in a fixed compact subinterval of \(I\), and \(r_n\) are holomorphic on the same strip \(S_h=\{|\operatorname{Im} z|<h\}\). If \(\rho_o-r_n\) has order at least \(N_n\) at \(z_n\) and \(N_n\to\infty\), any locally uniformly convergent subsequence of \(r_n\) must limit to \(\rho_o\) on \(I\). Indeed, pass to \(z_n\to z_*\in I\). Locally uniform convergence gives locally uniform convergence of each derivative by Cauchy's formula. For each fixed order the derivatives eventually agree at \(z_n\), so the limiting jets agree at \(z_*\). The real-analytic identity theorem then propagates equality throughout \(I\).

A uniform bound on \(|r_n'|\) on \(S_h\) gives the required normal family, since \(r_n(z_n)=\rho_o(z_n)\) is bounded and the strip is convex. Even this derivative bound can be dropped if the principal layer contour stays clear of its cut for just one fixed real source \(y=(y_1,y_2,y_3)\in\partial D\). More precisely, assume
\[
 Q_{y,n}(z)=(r_n(z)-y_1)^2+y_2^2+(z-y_3)^2
       \ \notin (-\infty,0]\qquad(z\in S_h).
\]
Then its principal square root \(q_n\) has positive real part and \(q_n(z_n)>0\) is bounded, since at the contact the probe lies on the real wall. The map \((q_n-q_n(z_n))/(q_n+q_n(z_n))\) sends the strip to the disk and vanishes at \(z_n\). Composing with the strip-to-disk map and applying Schwarz gives a modulus bound by \(|\tanh(\pi(z-z_n)/(4h))|\), uniformly below one on each compact subset of \(S_h\). Inverting the half-plane map bounds \(q_n\) there, hence also \(r_n\) by the equation for \(Q_{y,n}\). Montel's theorem now yields a subsequential limit.

In either case, fitting unbounded orders is impossible if all probes satisfy \(r_n(z_1)\ge r_*>\rho_o(z_1)\) at even one fixed height \(z_1\in I\). The global real clearance used above implies this condition near the tip: one can take \(r_*=\sup_{\overline D}|y_\perp|\), which is positive for a nonempty open inner solid, even if the extra radial clearance tends to zero. For a fixed marked contact there is also a finite quantitative bound. Take a thin rectangle about the segment from the contact to \(z_1\), with closure in the strip and in a holomorphic neighborhood of \(\rho_o\). The estimates above bound \(|r_n-\rho_o|\) on that rectangle by a common \(M\). If its disk map \(\psi\) sends the contact to zero, the order-\(N_n\) Schwarz bound gives
\[
 r_*-\rho_o(z_1)\le M|\psi(z_1)|^{N_n}.
\]
Thus allowing the analytic norm on the full strip to deteriorate cannot circumvent the cut condition for arbitrarily high orders at interior contacts. The argument leaves finite contact tests intact. It gives no uniform obstruction when contacts move to a tip, the strip collapses, or continuation uses sheets that do not satisfy the stated principal-cut condition. Nor does it rule out a different proof of uniqueness for the fixed wall.

For a smooth rotational wall closing at an axial tip, the limiting graph also leads to a contradiction without the uniform *transverse* lower bound. The tangent plane at the tip is horizontal. Writing the wall there as \(z=z_*+H(x,y)\) gives \(H(0)=0\) and \(dH(0)=0\), so \(|z-z_*|=o(\rho_o(z))\) as the tip is approached through the meridian graph. A holomorphic limit on the whole strip is differentiable at \(z_*\) and, by continuity, has value zero there. It would give \(\rho_o(z)=O(|z-z_*|)\). Thus even a probe allowed to pass at smaller radius near the tip cannot fit unbounded orders under either of the normal-family hypotheses.

### A collapsing strip cannot restore the fixed-anchor test

Take contact at \(z=0\). Suppose the actual meridian graph \(\rho_o\) is analytic on a neighborhood of a real segment \([-T_-,T_+]\), with \(T_->0\) and \(0<L<T_+\). Fix a real anchor \(z_a>L\) and a gap \(\delta>0\). Let a probe \(r\) on \(S_h\) satisfy the one-source principal-cut condition above, agree with \(\rho_o\) to order at least \(N\ge1\) at zero, and have \(|r(L)-\rho_o(L)|\ge\delta\). The constants below are independent of the probe. A transverse lower bound beyond the value of \(\rho_o\) at \(L\) gives this gap.

Fix \(0<\sigma<1\) with \(L/\sigma<z_a\). For small \(h>0\) the rectangle \(V_h=(-T_-,T_+)\times(-\sigma h,\sigma h)\) and its closure lie in the holomorphic chart of \(\rho_o\). The normalized principal root \(q=\sqrt{Q_y}\) has fixed \(q(0)>0\) from the zero-order contact. Its Cayley transform has modulus at most \(|\phi_h(z)|\), where \(\phi_h(z)=\tanh(\pi z/(4h))\). On the closed rectangle,
\[
 1-|\phi_h(z)|^2
 =\frac{\cos(\pi\operatorname{Im}z/(2h))}
         {|\cosh(\pi z/(4h))|^2}
 \ \ge\ \cos(\pi\sigma/2)\exp\!\left(-\frac{\pi\max(T_-,T_+)}{2h}\right).
\]
Inverting the Cayley transform bounds \(|q|\), and then the equation for \(Q_y\) bounds \(|r|\). Thus a common upper bound \(M_h\) for \(|r-\rho_o|\) on \(V_h\) satisfies \(\log(M_h/\delta)\le C/h\).

For a disk map \(\psi_h:V_h\to\mathbb D\) with \(\psi_h(0)=0\), use Green's function \(G_{V_h}=-\log|\psi_h|\), with singularity \(-\log|z|\) and zero boundary values. The strip \(S_{\sigma h}\) has Green's function \(G_S(z)=-\log|\phi_{\sigma h}(z)|\) with the same normalization. The reflected poles give the comparison
\[
 G_{V_h}(z)\ \ge\
 G_S(z)-G_S(z+2T_-)-G_S(z-2T_+).
\]
The right side is zero on the horizontal edges and is nonpositive on each vertical edge by reflection of its matching pole. The two singularities at zero cancel in the difference, so the harmonic minimum principle applies on the rectangle. Since \(G_S(x)\sim2e^{-\pi |x|/(2\sigma h)}\) at each fixed nonzero real \(x\) as \(h\to0\), both image terms at \(L\) are exponentially smaller than \(G_S(L)\). Hence \(G_{V_h}(L)\ge c e^{-\pi L/(2\sigma h)}\) for small \(h\).

The order-\(N\) Schwarz bound applied to the graph difference gives \(\delta\le M_h e^{-N G_{V_h}(L)}\). Consequently
\[
 N\le C' h^{-1}e^{\pi L/(2\sigma h)},\qquad
 N\bigl(-\log\tanh(\pi z_a/(4h))\bigr)
 \ \le\ C''h^{-1}\exp\!\left(-\frac{\pi(z_a-L/\sigma)}{2h}\right)\longrightarrow0 .
\]
The convergence is uniform over the probes in these hypotheses. Thus the geometric penalty \(\tanh(\pi z_a/(4h))^N\) tends to one as the strip collapses. Even unbounded contact orders in shrinking strips cannot enforce the sufficient inequality \(B_h\tanh(\pi z_a/(4h))^N<1/2\) at this fixed anchor, since \(B_h\ge1\). This bound concerns the stated principal-cut, real-gap, single-contact method.

## Convex exact double resonance under a full-rank hypothesis

Fix a smooth strictly nested pair of coaxial mirror-symmetric solids with everywhere positive principal curvatures. Assume at one fixed \(k>0\) its axisymmetric shell eigenspace at \(k^2\) has dimension exactly two in each mirror parity, and that the two-wall Hadamard map onto the two real symmetric \(2\times2\) cluster blocks has rank six. Then every \(C^2\) neighborhood of the pair contains a **real-analytic** strictly nested pair of the same symmetry with everywhere positive principal curvatures and the same exact multiplicities at \(k^2\), whose physical axial far fields differ. This is a local construction on the regular part of the exact resonance set. It assumes the existence of a convex starting pair with that rank. [Two-wall rank condition](resonant-trace-constraint-rank.md)

The equatorial radius \(R=\rho_o(0)\) is strictly greater than the maximal transverse radius of the inner solid. Convexity and mirror symmetry put a point of maximum transverse radius on the equator, and strict nesting gives the strict comparison there. Choose \(\alpha=-\rho_o''(0)/2>0\) and then \(\beta>0\) large enough that \(r(z)=R-\alpha z^2/(1+\beta z^2)\) has global transverse clearance from the inner solid. The even graphs \(r,\rho_o\) agree through order three at the equator. Replace \(\rho_o\) near \(0\) by
\[
 \rho_o(z)+\chi(z/e)\bigl(r(z)-\rho_o(z)\bigr),
\]
where \(e>0\) is small and \(\chi\) is a fixed smooth even cutoff equal to one near zero. The change is \(O(e^2)\) in \(C^2\), since the graph difference is \(O(z^4)\) with corresponding differentiated bounds.

Full Hadamard rank permits the choice of six fixed symmetric smooth controls supported away from a small reserved outer equatorial patch. Indeed the joint Hadamard columns are weighted point evaluations of smooth trace products on the two walls. Removing just the equatorial circle does not change their span by continuity. Choose finitely many independent evaluation columns off that circle, then realize approximations to them by narrow symmetric bumps avoiding a fixed smaller patch. Use \(e\) small enough that the graph replacement is inside that reserved patch. The six-control inverse function theorem restores the exact two scalar blocks \(k^2 I_2\) after replacement. For this application it suffices that the pulled-back energy and mass forms and their derivatives in the six controls converge under the small \(C^1\) graph displacement. The rank-two Riesz projections stay isolated and the controls tend to zero with the perturbation, as in the [fixed-energy patch construction](cylindrical-double-resonance-example.md#a-small-slope-change-can-make-a-true-cylindrical-patch). Thus curvature stays positive, strict nesting and probe clearance persist if the inner wall varies, and the resulting smooth outer graph still equals \(r\) on the reserved patch.

To make the walls analytic, first fix this patched and retuned pair. In a smooth family of graphs near it, the outgoing combined-field problem at fixed \(k\) gives a common finite bound on the inner normal-density mass, with a common positive transverse clearance from \(r\). The strip, its bound \(B_h\), and a real observation height \(z_a\) can therefore be chosen common to that neighborhood. Choose a finite \(N\) with \(B_h \tanh(\pi z_a/(4h))^N<1/2\). Both bodies have positive radial graphs about the axis–mirror intersection. In that chart approximate the walls and the six control profiles by even axisymmetric spherical polynomial graphs in any fixed \(C^m\) norm, with \(m\ge \max(2,N)\). At the outer equator, subtract the finite Taylor jet error from each approximation as an even polynomial in the angular variable \(\mu\). This preserves the outer wall's prescribed jet through order \(N-1\) and makes each outer control vanish to that order there. For the fixed \(N\), these corrections tend to zero in \(C^m\). Indeed the equatorial Taylor coefficients are continuous functionals in that norm. The meridian height is \(z=\mu R(\mu)\) with nonzero derivative at zero, so the same contact order holds in the axial-height chart. Retune using the analytic controls. The cluster derivatives remain invertible by continuity, and their corrections preserve the prescribed jet. The resulting analytic pair is exactly resonant, with the finite contact that excludes a physical match by the strip test.

The [near-spherical tuning construction](convex-shell-resonance-tuning.md) now supplies a regular strictly convex starting pair at \(k_* = \pi\sqrt{23}\). Its six outer controls already have full rank at the tuned resonance, so it meets the two-wall rank hypothesis with the inner wall held fixed. It also gives a smooth reference pair with the rational cap reserved and an all-frequency separation neighborhood. Applying the finite-jet approximation and outer retuning there can preserve the contact certificate at \(k_*\) while replacing the inner sphere by a sufficiently close nonround analytic coaxial ellipsoid. The resulting two walls are both nonspherical and retain the all-frequency separation of the reference neighborhood. The prescribed finite equatorial jet has the positive radius and curvature of the rational cap, but its coefficient of \(z^4\) is \(1/(2b^2)\), whereas the corresponding sphere's coefficient is \(-1/(8b^3)\). Thus \(N\ge5\) certifies that the analytic outer wall is nonspherical.

The spherical reference proof applies when either wall is a ball, including a ball on the inner side. The analytic tuning with a nonround inner places the convex example beyond that result. A concentric spherical shell itself has at most two contributing angular degrees at a single energy. The near-spherical construction starts with four *nearly* coincident radial-band levels and makes them exactly equal by deforming the outer wall. [One spherical comparison wall](ball-nodal-rigidity.md) · [Concentric-shell multiplicity restriction](spherical-shell-angular-multiplicity.md)
