# An ordinate-reflection example with all six critical jets fixed

There are strictly nested algebraic walls of revolution whose imaginary meridians have identical abscissa critical heights, values, and jets to any prescribed finite order. The walls meet the shared minimum–maximum chronology test. Their first ordinate contacts nevertheless meet the stronger obstruction from [reflection at the first ordinate contact](first-ordinate-reflection.md). The resulting all-frequency exclusion uses that paper continuation lemma and the [odd-ordinate seed construction](odd-ordinate-continuation.md). The calculations below certify the geometric hypotheses.

## Constructing the two walls

Take the [late-maximum base](late-maximum-profile.md) with squared radius \(P(t)=(1+t)J(t)^2\), \(t=h^2\). Its six abscissa critical points are simple. Write \(t_1,\ldots,t_6\) for their squared heights in increasing order, each real algebraic and between zero and one. For any integer \(n\ge1\) put
\[
 R_n(t)=\frac{\prod_{j=1}^6(t-t_j)^{2n}}{(1+t^2)^{6n+1}},\qquad
 P_\delta=P+\delta R_n,\qquad
 0<\delta\le \frac{10^{-230}}{\big[2^{6n}(24n+4)^2\big]^2}.
\]
The base and outer profiles are \(F_i(h)=\sqrt{P(h^2)}\) and \(F_o(h)=\sqrt{P_\delta(h^2)}\), respectively. Both are positive and real analytic on the whole imaginary ray. Use \(\rho^2=P_j(-z^2)\) on the bounded real component to define each physical wall.

The product numerator has \(12n\) linear factors counted with multiplicity, all with anchors in \((0,1)\). The bounds on \(R,R',R''\) in the [two-extrema perturbation certificate](finite-jet-late-maximum.md#an-explicit-rational-bound) use only the number of factors and this anchor range. They apply with \(n\) replaced by \(3n\), which gives the displayed explicit \(\delta\)-range. In that range \(P_\delta'>0\) on \([-2,0]\), \(P_\delta<0\) on \(t\le-2\), and \(P_\delta>P\) on \([-1,0]\) because \(R_n(t)>0\) there. Therefore the outer wall is smooth and strictly star-shaped, and has enlarged simple poles. Its open solid contains the entire closed inner solid.

The same compactified eliminant and rational Bernstein margins give exactly twelve simple roots of the squared derivative equation along the perturbation, with six roots on the abscissa branch. In this example each of those six is fixed at \(t_j\), because \(R_n(t_j)=R_n'(t_j)=0\). There are no other abscissa critical points. The formula for the difference of the square roots shows exact vanishing order \(2n\) at every \(h_j=\sqrt{t_j}\). Thus at all six points the two \(F\), \(x=F-h\), and \(y=F+h\) jets coincide through order \(2n-1\). [Exact polynomial margins and contact checks](../experiments/certify_finite_jet_late_maximum.py)

The shared first minimum is \(a\in(0.910,0.911)\), and the shared first maximum is \(c\in(1.005,1.006)\). The first maximum height is below \(1/4\). The only other positive minimum is in \((0.522,0.523)\); both profiles have \(y>0.7\) everywhere since \(R_n\ge0\). Consequently the necessary first even obstruction at or above the minimum ordinate must be \(a\). The pair \(a,c\) satisfies the chronological test because both are reached in that order before the first ordinate contact at \(a\). This differs from the [earlier example with only a late shared maximum](shared-extrema-chronology.md).

## First ordinate contacts

Both first heights \(H_j\) with \(y_j(H_j)=a\) satisfy the strict rational brackets
\[
                     0.4999 < H_j < 0.49995.
\]
For the lower bound use \(y_i(h)\ge h+J(h^2)\) and \(y_o\ge y_i\). On each of \([0,0.49]\) and \([0.49,0.4999]\), drop the positive terms of \(J\), use the left endpoint to bound \(h\) and the right endpoint to bound the negative term's denominator from below. The exact two bounds so obtained exceed \(0.911\). At \(h=0.49995\) rational radical bounds put \(y_i\) between \(0.902\) and \(0.903\). The uniform radius increase is at most \(5\delta\,2^{6n}(24n+4)^2\), so \(y_o(0.49995)<0.910<a\) as well.

The square of this contact interval is disjoint from **all twelve** padded root intervals of \(t(P_\delta')^2-P_\delta\). These intervals isolate every candidate for \(y_j'(h)=0\) as well as for \(x_j'(h)=0\), since either derivative equality implies \(t(P_j')^2=P_j\). Thus both contacts are transverse and both ordinates are decreasing throughout the contact interval. Neither contact occurs at a critical height of \(x_i\). At \(H_i\), the perturbation is strictly positive, so \(y_o(H_i)>a\) and \(H_o>H_i\). The rational checks of the lower envelope, upper endpoint, and disjoint padded intervals all run in the linked script. [Exact contact certificate](../experiments/certify_finite_jet_late_maximum.py)

## Applying the reflection obstruction

Under a putative axial far-field match, the first even ordinate obstruction has degree \(d>1\) even at \(a\), with the common incoming atlas supplied by the odd-ordinate construction. Each first contact has order one. The first-contact reflection lemma therefore transfers the full even degree \(d\) to high-strip horizontal abscissa
\[
                  x_j^*=a-2H_j\in(-0.090,-0.088).
\]
The two projected abscissas differ since \(H_o>H_i\). By the comparison of transverse contacts in that lemma, one wall must reach the other contact's normalized endpoint earlier, while its own ordinate stays above \(a\). This earlier passage requires a genuine geometric critical point at that endpoint's projected abscissa. Neither wall has even a stationary point of \(x\) with value in \((-0.090,-0.088)\): its six fixed critical values lie in the six disjoint base brackets, all outside that interval.

This contradicts matching for every \(k>0\) for which the cited continuation hypotheses hold. All critical data and location inequalities used in the contradiction hold for the displayed explicit perturbation range, with no numerical approximation to the roots \(t_j\). The analytic transfer of the measured branch and comparison of its real normalized histories are the paper steps.
