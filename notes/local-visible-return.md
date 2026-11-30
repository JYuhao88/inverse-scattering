# A visible return to the same simple fold

The local analytic Helmholtz equation permits a positive moving wall to pass through the same characteristic fold abscissa twice. The two folds can both be visible, with one hidden extremum between them. The second crossing restores the original local determination. This example concerns a local analytic solution of the actual gauged equation. It does not prescribe an incident wave, a global obstacle or an outgoing exterior solution.

Use characteristic coordinates \(x=\rho-h,\ y=\rho+h\) on \(z=-ih\), and the gauged equation
\[
 U_{xy}=Q(x,y)U,\qquad Q(x,y)=-k^2/4-\frac{1}{4(x+y)^2},
 \qquad k>0 .
\]
Fix a real \(v\) and \(y_*>|v|+1\), so that both the radius and the imaginary height at \((x,y)=(v,y_*)\) are positive. On the signed fold cover \(x=v+p^2\), write \(W(p,y)\) for the solution, satisfying \(W_{py}=2pQ(v+p^2,y)W\). Rescale by \(p=\varepsilon^2 q,\ y=y_*+\varepsilon t,\ W=\varepsilon^2 V\). The exact lifted equation becomes
\[
 V_{qt}=A_\varepsilon(q,t)V,\qquad
 A_\varepsilon(q,t)=2\varepsilon^5 q\,Q(v+\varepsilon^4q^2,y_*+\varepsilon t).
\]
Choose characteristic data \(V(0,t)=t^2-1,\ V(q,0)=q-1\). Their shared value at the origin is \(-1\).

For small \(\varepsilon>0\), \(A_\varepsilon\) is holomorphic with supremum \(O(\varepsilon^5)\) on the fixed complex box \(|q|\le4,\ |t|\le2\), since \(x+y\) is separated from zero. The rectangular equation is
\[
 V(q,t)=q+t^2-1+\int_0^q\!\int_0^t A_\varepsilon(\xi,\tau)V(\xi,\tau)\,d\tau\,d\xi .
\]
Along straight complex segments the \(j\)-th iterate is bounded by \((8\|A_\varepsilon\|_\infty)^j/(j!)^2\). Thus the Picard series converges uniformly and gives \(V=q+t^2-1+O(\varepsilon^5)\). Cauchy's estimates give the same bound for any fixed finite number of derivatives on a smaller box. The solution is real on real arguments by real data and uniqueness. [Rectangular iteration bound in Lean](../InverseScattering/SchwarzVolterraBound.lean)

For each real \(|t|\le3/2\), \(V(\cdot,t)\) has a unique real zero \(q=q_\varepsilon(t)\) in \((-3,3)\). The opposite endpoint signs and \(V_q=1+O(\varepsilon^5)>0\) give existence and uniqueness, and the analytic implicit function theorem gives a single analytic curve. Differentiating the zero equation twice gives \(q_\varepsilon=1-t^2+O(\varepsilon^5)\) in \(C^2\) on that interval. The two zeros \(q_\varepsilon(-1)=q_\varepsilon(1)=0\) are exact from the characteristic data. Moreover \(V_{qt}(0,t)=0\), so \(V_q(0,t)=1\) and \(q_\varepsilon'(\pm1)=\mp2\). Strict concavity gives \(q_\varepsilon>0\) between these points, \(q_\varepsilon<0\) on both adjacent sides, and one critical point \(t_*\in(-1,1)\), a strict maximum.

The physical meridian of this local zero has
\[
 x(t)=v+\varepsilon^4q_\varepsilon(t)^2,\qquad
 y(t)=y_*+\varepsilon t,\qquad h(t)=\frac{y(t)-x(t)}2 .
\]
Here \(y'>0\), \(x'=O(\varepsilon^4)\) and \(h'>0\) for small \(\varepsilon\), with positive \(\rho=(x+y)/2\) throughout. Therefore it is a regular analytic wall graph over \(h\). The two simple minima of \(x\) occur at \(t=\pm1\) and have the same value \(v\), since \(x''(\pm1)=2\varepsilon^4 q_\varepsilon'(\pm1)^2>0\). At \(t_*\), \(x''=2\varepsilon^4 q_\varepsilon q_\varepsilon''<0\), so the intervening maximum is also simple. It is hidden on the reached sheet, since \(p=\varepsilon^2q_\varepsilon(t_*)>0\) and \(p\mapsto v+p^2\) is locally invertible there.

Both minima are visible: \(W_p(0,y)=V_q(0,t)=1\), so the first odd coefficient of the continued field never vanishes. The path traverses \(p=0\) from negative to positive at \(t=-1\), then from positive to negative at \(t=1\). Thus the two crossings undo one another on the normalized real continuation path. This shows why the local PDE and an increasing ordinate alone cannot recover the full list of actual traversals at a repeated abscissa. The excursion reduces by backtracking and so is consistent with an argument using only the reduced continuation path. [Visible fold and persistent odd coefficient](visible-fold-itinerary.md#regular-excursions-and-forced-sheet-changes)
