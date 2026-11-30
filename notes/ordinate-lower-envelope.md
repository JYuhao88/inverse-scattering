# A future-minimum ordinate for the characteristic continuation

Take the axial, mirror-symmetric sound-soft setting and the regular outermost equatorial wall germ. Let its analytic continuation on \(z=-ih\), \(h\ge0\), have positive radius \(F(h)\). Put
\[
 x(h)=F(h)-h,\qquad y_w(h)=F(h)+h,\qquad
 m(h)=\min_{t\ge h}y_w(t),\qquad m_0=m(0).
\]
The minimum exists because \(y_w(t)>t\) and is positive because \(F>0\). We do not assume that \(y_w\) increases over the finite parameter history.

The following sufficient condition supplies a physical seed for the entire continuation: **the initial regular decreasing leg of \(x\) reaches strictly below \(m_0\).** Thus there is a finite \(H_*\) with \(x'<0\) on \([0,H_*]\) and \(x(H_*)<m_0\). This includes a regular no-fold branch and a branch whose first minimum is its global minimum. In the latter case \(m_0\) is strictly greater than that minimum: at a minimizing ordinate with \(h>0\) one has \(y_w(h)>x(h)\); if the ordinate minimum is at the equator then \(y_w(0)=E>x_{\min}\).

Under this seed condition the actual gauged field continues holomorphically on finite neighborhoods of the region \(y\ge m(h)\), including its wall zero. The [finite-order itinerary argument](finite-order-meridian.md) and terminal comparisons then apply for finitely many finite-order \(x\) criticals whenever \(y_w\) is eventually increasing. For complete algebraic profiles, eventual increase and finite critical count are automatic. The hypotheses on the increasing infinite tail are supplied by its algebraic inverse branch. In particular, one axial far field distinguishes different strictly nested members of this enlarged algebraic class.

## Signed Volterra continuation above the envelope

Start on a regular line \(x=x_e>E\) at a slightly negative wall parameter \(h_e\), in the analytic equator chart. Extend \(F\) and \(y_w\) to that short interval and define \(m(h)\) by the same future-minimum formula there. With vertical data \(\phi(y)=W(h_e,y)\), the mixed equation \(W_{hy}=x'(h)Q(x(h),y)W\) and the zero graph give the exact relation
\[
 W(h,y)=\phi(y)-\phi(y_w(h))
       +\int_{h_e}^{h}\int_{y_w(h)}^{y}
          x'(s)Q(x(s),t)W(s,t)\,dt\,ds .
\]
The inner integral is signed. If \(y\ge m(h)\), then both its endpoints are at least \(m(h)\), which is at least \(m(s)\) for every \(s\le h\). Thus the iterates remain in the specified region even when the ordinate falls or the integral is reversed. Moreover
\[
 x(s)+m(s)\ge F(s)>0\qquad(s\ge0),
\]
because \(y_w(t)>t\ge s\) for every \(t\ge s\). Positivity is also clear on the short negative parameter extension. There is uniform clearance from \(x+y=0\) on each finite parameter interval.

Here the assumed seed must be analytic near the whole real interval \(y\ge m(h_e)\), with local neighborhoods of compact intervals sufficient. To obtain holomorphic continuation from it, subdivide any finite \(h\) interval at points \(h_j\) so that \(x(s)+m(h_j)>0\) uniformly on each step \([h_j,h_{j+1}]\). Continuity of \(x\) and the positive minimum of \(F\) on the finite piece allow such a partition. Use a thin complex rectangle around this step and a finite ordinate interval with bottom just below \(m(h_j)\). All real wall ordinates in this step are at least \(m(h_j)\). The rectangle can be enlarged slightly around its real edges to accommodate the analytic curved trace while staying off the coefficient pole. Volterra iteration with one ordered horizontal variable converges there, for signed integrals as well. The step supplies the next vertical data near all \(y\ge m(h_{j+1})\), since \(m\) is nondecreasing. The subdivisions and top cutoffs agree by uniqueness of the analytic Goursat problem near shared data. This construction uses no complex extension of the envelope function itself. [Curved-wall Volterra construction](thick-lemniscate-goursat.md#a-goursat-continuation-with-data-on-a-curved-wall)

## Lowering the physical seed by reflection

At first the physical layer gives the vertical line \(x=x_e\) for \(y>E\), and analytic Dirichlet regularity at the equator supplies a short continuation below \(E\). Choose a common seed for both axial incidences \(e^{ikz}\) and \(e^{-ikz}\) down to some \(\ell_0<E\) with \(\ell_0>0\), taking \(h_e<0\) so close to zero that \(x_e=x(h_e)>E\) and \(y_w>\ell_0\) on \([h_e,0]\). The two fields are interchanged by the equatorial reflection, so both physical seeds are available from the same geometry and, for a far-field equality, the same equality after reflection. If \(\ell_0<m_0\), this seed already suffices. [Physical layer and the equator seed](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

Otherwise fix \(h_c>0\) small enough that \(y_w>\ell_0\) on \([0,h_c]\). Suppose that both seeds at \(x_e\) have been obtained near \(y\ge\ell\), with \(m_0\le\ell\le\ell_0\). Let \(h_\ell\) be the first nonnegative parameter where \(y_w=\ell\). It exists by the definition of \(m_0\), satisfies \(h_\ell>h_c\), and gives
\[
 \ell=F(h_\ell)+h_\ell>h_\ell,qquad
 x(h_\ell)=\ell-2h_\ell<\ell-2h_c .
\]
On the whole prefix \([h_e,h_\ell]\) the wall ordinate is at least \(\ell\), and \(x(s)+\ell=F(s)+\ell-s>0\). The preceding Volterra construction therefore works on this prefix with **constant** bottom \(\ell\), even if some intermediate ordinates fall. It yields an ordinary bivariate high-ordinate strip on the initial regular decreasing leg down to any \(\ell'\) there with \(x(h_\ell)<\ell'<\ell\). Indeed the first passage through \(x=\ell'\) must precede \(h_\ell\); existence and regularity on that initial leg follow from the inward-reach condition.

For example, to lower the positive-incidence seed, take this strip for the negative-incidence field and exchange \(x,y\). The reflection preserves the gauge \(\sqrt{(x+y)/2}\). At a sufficiently large fixed abscissa \(X>x_e\) this supplies positive-incidence vertical data on \(y\in[\ell',x_e]\), holomorphic on a neighborhood. It glues to the principal layer for \(y>x_e\) by the ordinary initial inverse near the old seed. To transfer it back to \(x_e\), take the finite rectangle \([x_e,X]\times[\ell',Y]\) with \(Y>x_e\), prescribe this vertical data at \(x=X\), and prescribe principal-layer data on \(y=Y\). The ordinary two-characteristic problem applies, integrating from the right and top. Its coefficient is analytic on a neighborhood because \(x_e,\ell'>0\). Uniqueness gives the principal germ near the top, so the new vertical datum at \(x_e\) agrees with the old one on their overlap. It is a continuation of the same physical seed. The same procedure with the two signs interchanged lowers the negative-incidence seed.

Choose a target \(L_*\) with \(\max(0,x(H_*))<L_*<m_0\), and a fixed positive \(\delta<h_c\). At each step take \(\ell'=\max(L_*,\ell-\delta)\). This satisfies the required regular-inward and first-passage inequalities. If the first landing reaches \(m_0\) exactly, its first hit still exists and one more step goes below it. Thus there are finitely many steps before the seed reaches some \(\ell'<m_0\). It also lies below the entire short negative-parameter part of the curve, so the envelope construction now applies on the full positive path. Only finite horizontal rectangles and reflection of a regular **inward** interval were used. No independent analytic choice of a lower seed in the complex layer is assumed.

## What transfers, and where the seed condition enters

Once the envelope construction is available, every finite \(h\) segment has the actual analytic field near its wall and on arbitrarily high common strips. On a fixed high rectangular segment the bottom data are bounded and the original vertical physical seed is bounded, with its first ordinate derivative, by \(O(e^{C\sqrt y})\) after subtracting the exact incident term. The two ordered integrations give the same compact high-strip estimate used in the itinerary proof. The normalization at finite-order \(x\) critical points, the real-sheet reversals, and the comparison of terminal endpoints therefore apply without changing their branch argument. When comparing a late zero with an earlier compact chart, both are reached on vertical intervals extending upward from their own wall neighborhoods. Agreement high above them descends through these common intervals. [High strips and compact terminal dominance](finite-order-meridian.md#the-terminal-route-is-the-deepest-reached-one)

It remains necessary for the actual terminal directed wall to have increasing ordinate where the terminal vertical tests are used. This holds automatically on an increasing \(x\) leg, since \(y_w=x+2h\). For an algebraic analytic profile it also holds eventually on a decreasing leg: (y_w	o\infty) and its leading positive-power Puiseux term at infinity has a positive derivative on the tail. The same Puiseux argument and compact analytic isolation give finitely many criticals of the nonconstant \(x\), each of finite order. The finite, decreasing infinite, and increasing algebraic infinite terminal proofs then apply in their stated regimes. [Terminal comparison](finite-order-meridian.md#equality-of-two-measured-routes-and-terminal-comparisons)

Positivity and the envelope identity on their own do not guarantee the missing equatorial seed. As a physical warning, the even standing component for a positive simple returning fold has a genuine singularity on \(x=\alpha>0\) for every sufficiently high ordinate. Its equatorial symmetry gives the same obstruction on \(y=\alpha\) at sufficiently large fixed abscissa. Thus a principal physical vertical line need not continue regularly to all positive ordinates. In the seed proof the reflected strip was ordinary precisely because the first inward leg reached below \(m_0\). When a genuine incoming singularity occurs before that level, reflection need not give an ordinary vertical datum across it. A two-variable ramified continuation would require additional analysis. Even the elementary mixed equation \(W_{hy}=0\) illustrates why one cannot ignore the datum: with seed \(\sqrt{y-v}\) and zero wall \(y_w(h)\) approaching \(v\) transversely from above, the high-ordinate solution is \(\sqrt{y-v}-\sqrt{y_w(h)-v}\) and ceases to be analytic in \(h\) there. This toy equation makes no claim of a physical counterexample. [Physical reflected fold singularity](real-fold-ring.md#a-nonzero-odd-coefficient-at-the-single-fold)

## A smooth algebraic example with an ordinate reversal

For small \(\varepsilon>0\), take
\[
 P_0(h)=(1+h^2)(1+h^4/4),\qquad
 F_\varepsilon(h)^2=P_0(h)+\frac{3\varepsilon}{1+(h/\varepsilon)^4}.
\]
This is a positive analytic algebraic branch. The perturbation of the square is positive, and its derivative is negative for \(h>0\). Consequently \(F_\varepsilon'\le F_0'\), where \(F_0=\sqrt{P_0}\), and \(F_\varepsilon'-1<0\) before the base fold. On any fixed half-line \(h\ge h_*/2>0\), where \(h_*=\sqrt{2/3}\), the difference of the radii tends uniformly to zero with its first two derivatives. This follows by differentiating the rational perturbation, which is \(O(\varepsilon^5/h^4)\) there and has correspondingly decaying derivatives. The base \(F_0''\) has a positive lower bound on this half-line, so \(F_\varepsilon''>0\) there for small \(\varepsilon\). As \(F_\varepsilon'\to\infty\), the continued abscissa has exactly one simple global minimum. At \(h=\varepsilon\) the derivative of the added squared-radius term equals \(-3\), giving \(F_\varepsilon'(\varepsilon)\to-3/2\) as \(\varepsilon\downarrow0\). Thus the ordinate derivative is negative at this point. It is positive at \(h=0\) and eventually positive, so this profile does leave the increasing-ordinate class.

The real squared radius is
\[
 G_\varepsilon(z)=(1-z^2)(1+z^4/4)+\frac{3\varepsilon}{1+(z/\varepsilon)^4}.
\]
The added term has this same sign on the physical meridian because \((-i)^4=1\). For positive \(z\), both summands are strictly decreasing: the derivative of the first is \(-z(2-z^2+3z^4/2)<0\). There is one positive zero above \(1\) and it is simple. Its negative reflection is the other pole. The disk sections for \(|z|\) below the positive zero define a bounded smooth analytic star-shaped body with connected exterior. Star-shapedness follows because reducing the radius on any ray reduces the squared transverse radius and increases the available disk radius at the smaller axial height. Its real equatorial germ follows the positive analytic branch \(F_\varepsilon\) along the imaginary axis.

Distinct centered dilations give strictly nested obstacles of this kind. They meet the inward-reach condition by their single global folds and have an algebraic increasing infinite terminal leg. Their axial far fields therefore differ at every \(k>0\). The smallness of \(\varepsilon\) here follows from the indicated strict inequalities and uniform derivative convergence.

A simpler complete rational-squared example has
\[
 F(h)=\sqrt{1+h^2}\left(1+\frac{2}{1+256h^4}\right).
\]
Its real disk sections have radius \(\sqrt{1-z^2}(1+2/(1+256z^4))\) on \(|z|<1\), decreasing radially from the equator to simple poles of the squared radius. Centered dilates are therefore strictly nested. Lean verifies \(x'<0\) throughout the positive ray, \(y(0)=3\), \(y(1/4)=\sqrt{17}/2+1/4<3\), \(y(h)\ge1\), and \(x(1/2)<1\). Thus the initial decreasing leg provides the missing data below the ordinate minimum even though the ordinate dips below the real equatorial radius. The single-wave far fields distinguish all these dilates at each positive frequency. [Verified wall calculation](../InverseScattering/DescendingOrdinateExample.lean)

[Future-floor inequalities in Lean](../InverseScattering/FutureMeridianFloor.lean) give the radius clearance throughout every signed integration segment and bound the floor's rise on an interval by the wall's oscillation. The [signed iteration](../InverseScattering/NonmonotoneGoursat.lean) verifies the factorial bound and uniform convergence on a compact real rectangle; constructing the physical analytic continuation on the staircase uses the paper argument above.
