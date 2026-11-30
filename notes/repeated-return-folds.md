# Outer meridians with repeated characteristic folds

Fix one axial plane wave \(e^{ikz}\), \(k>0\), for coaxial sound-soft obstacles with connected exteriors and common equatorial mirror. Suppose the comparison has strictly larger outermost equatorial radius \(E_o>E_i\) and its regular equatorial wall germ continues along
\[
 z=-ih,\qquad \rho=F_o(h)>0,qquad
 x_o(h)=F_o(h)-h,\qquad y_o(h)=F_o(h)+h,qquad h\ge0 .
\]
Assume \(F_o\) is real analytic along this entire path and \(y_o\) is nondecreasing. Its height tends to infinity because \(y_o>h\). No bound on the number, locations or orders of folds of \(x_o\) is imposed. The real walls can be smooth away from their equatorial germs.

**The two full complex far fields differ if the reference is either a monotone infinite-height meridian or a single returning-fold meridian with an eventual no-second-zero estimate on its outgoing determination.** The latter condition holds for the algebraic reference class and the sublinear, subsonic and near-characteristic classes proved in the linked comparisons. In particular only the reference needs one of those estimates. Strict real enclosure implies the required equatorial ordering. The same reasoning applies to crossing real walls with distinct equatorial radii when the smaller equatorial radius belongs to the reference. [Monotone reference theorem](collapsing-schwarz-tail.md) · [Returning references](characteristic-fold-tail.md) · [Slow returning tails](fold-cusp-propagation.md) · [Nonzero subsonic tails](moving-fold-tail.md)

## Access to the common zero trace

Assume the far fields match. Rellich and unique continuation identify the physical fields on the unbounded common exterior. At the larger equator the reference is off its own wall. The outward equatorial ray beyond \(E_o\) lies in the unbounded common exterior, and an outward patch of the larger real wall reaches that same exterior. The reference field therefore has zero trace on the patch by continuity. Analyticity starts the tracked zero on the comparison's imaginary meridian from \(h=0\). The argument below transports these zeros using the **reference** continuation. It makes no assumption about singularities of a separately constructed field of the comparison. [Equatorial seed and principal layer](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

A local fact used at first contact is the following. For a nonzero holomorphic solution of \(U_{uv}=qU\), with \(q\) holomorphic, the first nonzero Taylor term about a zero has the form \(A u^m+B v^m\) in centered characteristic coordinates. A characteristic tangent and a noncharacteristic tangent cannot both be zero tangents there. Two noncharacteristic zero curves of the same real slope sign coincide as germs. Indeed their tangent slopes have a common \(m\)-th power, and taking the slope in one specified sign makes the real root unique. The root is simple since \(AB\ne0\); dividing \(U(u,tu)\) by \(u^m\) and using the implicit function theorem gives uniqueness of the analytic zero graph with that tangent. This applies also when \(q\) vanishes at the contact. [Local zero-curve obstruction](complex-wall-intersections.md#the-local-obstruction)

## Ordering on a single-fold reference lift

Let the reference have first fold abscissa \(\alpha\) and fold ordinate \(b\). On its signed lift
\[
 x=\alpha+p^2,qquad
 p=\operatorname{sgn}(h-h_i)\sqrt{x(h)-\alpha},
\]
its wall is a regular graph \(y=S_i(p)\) with \(S_i'>0\), through the fold as well as on either side. Write \(p_i(y)=S_i^{-1}(y)\) for \(y\ge E_i\); this inverse has strictly positive derivative. The gauged continued field \(W(p,y)\) is holomorphic in neighborhoods of the wall and above it. The finite Goursat construction supplies this domain on every compact segment, first in the signed fold chart and then from the outgoing wall for large positive \(p\). At negative \(p\) with \(x\) larger than the seed, and \(y\ge E_o\), use the principal layer. These descriptions glue on the continued physical branch. [Fold lift from physical data](returning-schwarz-branches.md#continuing-the-actual-field-on-a-two-sheeted-cover) · [Continuation over the outgoing wall](fold-wave-energy.md#the-sheet-difference-has-no-incoming-value-on-the-null-line)

Start the comparison with \(p_o(0)=-\sqrt{E_o-\alpha}\), on the inward determination. This satisfies
\[
 p_o(0)<p_i(E_o).
\]
If the reference at ordinate \(E_o\) is still inward, its \(x\) is smaller than \(E_i<E_o\), which gives the stated inequality on the negative branch. If it has folded, \(p_i(E_o)\ge0\) and the inequality is immediate. Track \(p_o\) by analytic continuation where \(x_o>\alpha\). In particular a fold of \(x_o\) at a value strictly above \(\alpha\) causes no change of sheet. The lifted point is in the reached domain as long as
\[
 p_o(h)<p_i(y_o(h)).
\]
Any first equality at a point where the lift is real analytic implies \(p_o'\ge p_i'(y_o)y_o'\). If \(y_o'>0\), both zero curves then have positive noncharacteristic slope and the local obstruction forces them to be the same germ. This contradicts the strict inequality on the approaching segment. If \(y_o'=0\), then \(y_o'-2p_op_o'=2\) by \(y_o-x_o=2h\), so \(p_o'>0\) by the first-contact inequality and regularity. The comparison tangent is characteristic, which is incompatible with the reference's noncharacteristic tangent.

To examine \(x_o=\alpha\), use the analytic function \(x_o-\alpha\), which is not identically zero because \(E_o>E_i>\alpha\). At an even-order isolated zero \(h_0\) reached from \(x_o>\alpha\), the local positive factorization is
\[
 x_o(h)-\alpha=(h-h_0)^{2m}B(h),\qquad B(h_0)>0.
\]
A signed analytic lift continues through the contact via \(p_o=\pm(h-h_0)^m\sqrt{B(h)}\), with sign chosen by the preceding determination. It changes real sheet precisely when \(m\) is odd. The same first-contact argument excludes equality with the reference wall at such a point.

If \(x_o-\alpha\) instead first crosses to negative values, its zero has odd order \(m\). Set \(h=h_0-\zeta^2\) and write the local lift as \(p_o(\zeta)=\pm\zeta^m\sqrt{B(\zeta^2)}\), \(B(0)>0\), with the preceding sign for real \(\zeta>0\). The inequality before crossing implies \(y_o(h_0)\ge b\). The reference construction supplies an open holomorphic germ about \((0,y_o(h_0))\), including when \(y_o(h_0)=b\). Indeed the Volterra problem includes its own folded wall and has a nonsingular coefficient there since \(\alpha+b=2F_i(h_i)>0\). The holomorphic neighborhoods along \(p=0\) connect it to the high-height region. The first nonzero odd coefficient of \(W\) in \(p\) is the same nonzero constant \(c\) throughout this interval, by the mixed-equation recurrence and analytic identity. Thus, for its first odd degree \(j\),
\[
 W(p,y)-W(-p,y)=2p^j(c+O(p^2))
\]
near the crossing. But the comparison zero at \((p_o(\zeta),y_o(h_0-\zeta^2))\) for \(\zeta>0\) continues analytically to negative \(\zeta\). The second coordinate is unchanged and the first reverses sign. This contradicts the displayed nonzero odd difference at small nonzero \(\zeta\). The value of the even coefficient \(W(0,b)\) plays no role. [Nonvanishing and persistence of the first odd term](returning-schwarz-branches.md#recovering-the-first-real-singular-coordinate)

There is consequently no crossing below \(\alpha\), and the strict lifted ordering persists through all contacts. Isolated zeros of the analytic function \(x_o-\alpha\) are finite on each compact interval, so the successive local continuations give the tracked zero for every finite \(h\), without requiring a finite total number of contacts.

## Contradiction at infinite comparison height

On the inward determination there is no zero at sufficiently large \(h=(y-x)/2\), uniformly over the reached points with \(x\ge\alpha\). For \(x\in[\alpha,x_e]\) this follows from the inward scattered estimate \(O(e^{C\sqrt y})\) after gauging on a fixed compact lifted interval, whereas the incident gauge is \(\sqrt{(x+y)/2}\,e^{kh}\). The former estimate uses a fixed high horizontal bottom and the two ordered integrations for the mixed equation, with the physical scattered value on the characteristic seed. For \(x\) above the seed, compact bounded \(x\)-ranges in the principal quadrant have uniform nonzero leading source coefficient in the squared distance as a function of \(y\), and the same subexponential comparison applies. For arbitrarily large \(x\), the source distance square has real part \(\gtrsim xy\) and imaginary part \(O(h)\), uniformly on the compact source wall. Hence the ungauged layer is bounded by \(C(xy)^{-1/2}\exp(C h/\sqrt{xy})\), which is negligible compared with \(e^{kh}\) as \(h\to\infty\). These bounds also exclude a zero exactly at \(p=0\) and large \(y\). [Compact-fold scattered estimate](returning-schwarz-branches.md#distinguishing-a-returning-wall-from-a-monotone-tail) · [Principal source-distance bounds](adiabatic-fold-tail.md#uniform-inward-field-bounds-up-to-the-fold)

On the outgoing determination the strict inequality \(p_o<p_i(y_o)\) means the point is above the reference graph \(y=S_i(p)\). For sufficiently large \(T=(x+y)/2\) this is equivalent to \(H=(y-x)/2>l_i(T)\): at fixed \(T\), increasing \(H\) increases \(y\) and decreases \(x\), and the returning graph is strictly increasing in \(x\). Also \(H<T-\alpha\) because \(p_o>0\). The comparison has \(h\to\infty\) and \(T=x+h\ge\alpha+h\to\infty\), so any sufficiently late point on this determination is excluded by the reference's no-second-zero estimate. This excludes the tracked zero regardless of how often it has changed sheets earlier.

## A monotone infinite-height reference

Now suppose the reference remains a decreasing graph \(y=\sigma(x)\), with lower endpoint \(a\) finite or \(-\infty\). Compare at common height using the decreasing inverse \(x_i(y)=\sigma^{-1}(y)\). Initially \(x_o(0)=E_o>x_i(E_o)\). A first equality of \(x_o(h)>x_i(y_o(h))\) implies \(x_o'\le x_i'(y_o)y_o'\). If \(y_o'>0\), the two tangents have the same negative sign and the local obstruction forces identical germs, a contradiction. If \(y_o'=0\), then \(x_o'=-2\) and the characteristic tangent is impossible. The comparison stays above the reference graph, wherever that graph is used, and the ordinary physical Goursat construction supplies one shared zero trace without lifting. [Monotone continuation](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

If \(a\) is finite, the reference has strictly positive \(\partial_y\operatorname{Re}v\) on all sufficiently late points above its graph for \(a<x\le x_e\), where \(x_e\) is its fixed seed. For \(x\) close to \(a\) the wall value occurs already after this threshold, so the integral of the positive derivative from the wall to the comparison excludes its zero. Away from \(a\), the uniform incident dominance on compact horizontal intervals of the reference continuation and in the principal quadrant gives the contradiction as \(h\to\infty\). [Finite-endpoint derivative comparison](monotone-schwarz-meridians.md#why-even-an-arbitrarily-small-positive-gap-between-the-two-tails-is-impossible)

If \(a=-\infty\) and \(x_o\) is bounded below, the same compact-horizontal-interval and principal-layer estimates apply. If \(x_o\) is unbounded below, continuity and its initial value ensure that it reaches every sufficiently small \(x\), even if the path doubles back. It would therefore produce a second zero on every late vertical section above the reference graph. This is the only property of the comparison tail used by either the selected-section derivative comparison or the final dyadic strip argument; neither requires the second zeros to be selected as a single monotone graph. The two estimates together exclude the second zeros at every positive frequency, including for arbitrary collapse of the reference radius. [Selected sections](critical-schwarz-tail.md#vertical-lines-that-separate-the-two-wall-heights) · [Exhaustion in a collapsing strip](collapsing-schwarz-tail.md#uniform-data-for-restarting-a-narrow-strip)

## A strictly enclosing wall with at least three folds

Take the reference \(\rho^2=(1-z^2)(1+z^4/4)\), \(|z|<1\), whose single fold and sublinear outgoing height are already established. Fix \(L=3/2\), let
\[
 P_L(h)=(L^2+h^2)(1+h^4/(4L^4)),\qquad F_L(h)=\sqrt{P_L(h)},
\]
and set \(H=5/4>L\sqrt{2/3}\). Evaluating at the normalized height \(H/L=5/6\) gives \(F_L'(H)^2=218005225/204105024\), so \(1<F_L'(H)<11/10\). Fix
\[
 C=\frac{e^{1/2}F_L(H)}{2\sqrt2\,H},\qquad
 F_\delta(h)^2=P_L(h)+C\delta
     \exp\!\left[-\left(\frac{h^2-H^2}{\delta}\right)^2\right],\quad \delta>0 .
\]
All profiles are even and positive. Write \(u=(h^2-H^2)/\delta\) and differentiate:
\[
 F_\delta'(h)
 =F_L'(h)\frac{F_L(h)}{F_\delta(h)}
       -\frac{2Ch}{F_\delta(h)}\,u e^{-u^2}.
\]
Uniformly for \(h\ge0\), the negative term has size at most \(3/5\) for small \(\delta\). To verify this, note that \(h/F_\delta(h)\le h/F_L(h)\le1\). Outside any fixed neighborhood of \(H\), the factor \(|u|e^{-u^2}\) tends uniformly to zero. In that neighborhood \(h/F_L(h)\) can be taken arbitrarily close to \(H/F_L(H)\). The limiting upper bound for the term is therefore \(2CH/F_L(H)\) times the maximum \(1/\sqrt{2e}\) of \(|u|e^{-u^2}\), which is \(1/2\) by the chosen \(C\). Since the first term in \(F_\delta'\) is nonnegative, \(y_\delta'=1+F_\delta'>0\).

On intervals separated from \(H\), the Gaussian perturbation and each fixed derivative tend to zero uniformly on compact intervals. The original scaled fold hence remains nondegenerate. With \(u\) fixed and \(h=\sqrt{H^2+\delta u}\), the displayed expression for \(F_\delta'(h)-1\) converges in \(C^1\) on compact \(u\)-intervals to
\[
 F_L'(H)-1-\frac{2CH}{F_L(H)}u e^{-u^2}.
\]
It is positive at \(u=0\) and as \(u\to+\infty\), and negative at \(u=1/\sqrt2\). It has a simple sign-changing root on each side of \(1/\sqrt2\) in \(u>0\), so there are two corresponding additional simple folds for sufficiently small \(\delta\). Their types are a maximum followed by a minimum. The first minimum remains close to \(L\alpha=(3/2)(2\sqrt6/9)<1\), so this comparison cannot be followed entirely in the reference's exterior principal quadrant. All its folds are nevertheless above the reference's branch coordinate \(\alpha\), since \(F_\delta-h\ge F_L-h\ge L\alpha>\alpha\). In particular this example illustrates folds of the comparison that have no associated singularity on the reached physical determination under a putative match.

On real \(z\) the squared radius becomes
\[
 G_\delta(z)=(L^2-z^2)(1+z^4/(4L^4))
        +C\delta\exp\!\left[-\left(\frac{z^2+H^2}{\delta}\right)^2\right].
\]
It is positive for \(|z|\le L\), and its first positive zero is a simple root just above \(L\) for small \(\delta\). This follows by uniform \(C^1\) convergence on a fixed real neighborhood of \(L\), where the unperturbed simple root has negative derivative. The central bounded component with these two poles is a smooth analytic sound-soft body. Its disk sections and simple poles give a connected boundary and exterior. On \(|z|\le1\) its squared radius is at least \(L^2-z^2\), whereas the reference's is at most \(1+1/4-z^2\). The central body thus strictly encloses the reference. Its holomorphic equatorial wall germ continues with the positive \(F_\delta\) square root along the entire imaginary branch, by local square-root charts and positivity. The preceding theorem excludes equal axial far fields for this pair at every \(k>0\).

The example specifies a sufficiently small positive \(\delta\) by strict analytic inequalities. The general comparison assumes a complete analytic imaginary-axis continuation with nondecreasing ordinate. It does not address a comparison whose continued meridian ends at a finite height, or one whose ordinate reverses, and it uses the stated whole-region zero exclusion for a single-fold reference.
