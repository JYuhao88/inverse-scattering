# A physical characteristic seed below the equatorial radius

Consider a bounded smooth sound-soft body of revolution with connected exterior and equatorial reflection. Let its outermost real equatorial wall have radius \(E>0\) and a regular analytic germ. Suppose its continuation along \(z=-ih\), \(h\ge0\), has real analytic positive radius \(F(h)\), with \(F(0)=E\) and \(F'(0)=0\). Write
\[
 x(h)=F(h)-h,\qquad y_w(h)=F(h)+h,\qquad
 m=\inf_{h\ge0}y_w(h)>0.
\]
The minimum is positive because \(y_w(h)\ge h\) and \(F\) is positive and continuous on compact intervals.

There is an actual physical seed for all ordinates needed by this nonmonotone wall under the following sufficient condition. On an initial compact interval \(0\le h\le h_a\), assume \(x'<0\), \(y_w'>0\), and
\[
                              x(h_a)<m .
\]
The condition allows \(m<E\) and places no monotonicity requirement on \(y_w\) after \(h_a\). For either axial traveling incidence, the physical field then continues in the wall parameter through every finite \(h\), with a holomorphic neighborhood at each point above its future ordinate floor and on the wall. The high-strip estimates used for fold comparison continue to hold on every compact \(h\)-piece.

## Reflection gives the missing vertical interval

Put \(W^\pm(x,y)=\sqrt{(x+y)/2}\,u^\pm\), where \(u^\pm\) is the total field for \(e^{\pm ikz}\). The gauge is positive on the real slice \(x+y>0\). Reflection and uniqueness of the direct problem give \(W^+(x,y)=W^-(y,x)\) in the common principal quadrant. In particular the reflected experiment requires no independent boundary datum. Both fields satisfy
\[
 W_{xy}=Q(x,y)W,\qquad Q(x,y)=-k^2/4-\frac1{4(x+y)^2}.
\]

Choose \(m_0\) with \(0<m_0<m\) and \(x(h_a)<m_0\). The original compact Goursat construction applies to the reflected field \(W^-\) along the initial wall segment, since its ordinate increases there. At any fixed ordinate \(X>\max_{[0,h_a]} y_w(h)\) and \(X>E\), this gives an ordinary analytic field \(W^-(\xi,X)\) for \(\xi\) from \(m_0\) through \(E\). There are no abscissa folds on this initial segment, so these are ambient holomorphic germs. For \(\xi>E\) use the principal field, with agreement on the equatorial seed overlap. Reflection now supplies one continued physical vertical datum \(W^+(X,y)\) for \(y\ge m_0\), equal to the principal datum for \(y>E\). For the opposite illumination, exchange the two fields. [Physical seed and analytic patch at the equator](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator) · [Finite Goursat construction](returning-schwarz-branches.md#continuing-the-actual-field-on-a-two-sheeted-cover)

This large-\(X\) vertical line need not lie above the reflected wall at a second, smaller abscissa. Instead transport the seed by a rectangular Goursat problem. Choose \(x_e>E\) close to \(E\) and \(Y>E\). Use the continued vertical datum on \(x=X\) and the physical principal horizontal trace \(W^+(x,Y)\) for \(x_e\le x\le X\). They agree at their corner. On \([x_e,X]\times[m_0,Y]\), \(x+y>0\), so the ordinary rectangular mixed equation gives a single holomorphic continuation near the real rectangle. Its ordered integrations converge for either sign of the integration limits. On the overlap \(y>E\) uniqueness identifies it with the principal field. Thus it gives a continued physical seed \(\phi(y)=W^+(x_e,y)\) down to \(m_0\), with the original principal high-ordinate behavior. At \(x_e\) near enough to \(E\), the analytic Dirichlet germ at the equator has a short extension to the wall point \(h_e<0\) where \(x(h_e)=x_e\), \(y_w(h_e)>m_0\). Equality on the physical overlap also identifies this local extension with the transported datum. Hence \(\phi(y_w(h_e))=0\). [Rectangular bound in Lean](../InverseScattering/SchwarzVolterraBound.lean)

## A staircase under a nonmonotone wall

Let
\[
                     M(t)=\inf_{\tau\ge t} y_w(\tau)
\]
be the future floor, starting at \(h_e\) with the short negative-height extension just used. This is continuous and nondecreasing, since the future infimum near any finite \(t\) is achieved on a fixed compact interval. For \(t\ge0\), \(M(t)\ge t\), hence \(x(t)+M(t)\ge F(t)>0\). The short negative-height interval also has positive clearance and \(M(t)>m_0\).

Use \(h\) as the lifted parameter and set \(B(t,\ell)=x'(t)Q(x(t),\ell)\). With this seed the integral equation is
\[
 W(h,y)=\phi(y)-\phi(y_w(h))
      +\int_{h_e}^{h}\int_{y_w(h)}^y B(t,\ell)W(t,\ell)\,d\ell\,dt .
\]
For \(y\ge M(h)\), the inner segment stays in \(\ell\ge M(t)\) for every \(t\le h\), even when it is negatively oriented. Its length is bounded on any finite parameter interval with an upper ordinate chosen above the wall there. Only the horizontal integrations need be ordered to give iterative bounds \(C^j|h-h_e|^j/j!\). On each compact parameter interval there is positive clearance from \(x+\ell=0\); one can lower the floor slightly and take a thin complex neighborhood in \(y\). The same iterations over real \(t\) and straight complex ordinate segments are uniformly convergent and holomorphic in \(y\). At any fixed \(h\), their vertical data and the analytic wall then give joint holomorphy by the ordinary local curved-wall problem on a small complex rectangle. The formulas agree on overlaps by uniqueness. This also shows agreement with the original analytic physical solution at the starting wall patch. On a high rectangle above a compact wall segment, the ordinary double-order estimate for the scattered difference applies as before. [Order estimate for the high strip](visible-fold-itinerary.md#regular-excursions-and-forced-sheet-changes)

## A dipping geometric example and an obstruction to a general seed

For \(0<\varepsilon\ll1\), take the disk-section body with real wall radius
\[
 r(z)=\sqrt{1-z^2}\left[1-\frac35
       \exp\!\left(-\left(\frac{z^2+1/4}{\varepsilon}\right)^2\right)\right],
       \qquad |z|<1 .
\]
The bracket is positive, and the squared radius is analytic with simple zeros at the poles. Thus the wall is smooth and analytic, with connected exterior and equatorial mirror. Its positive imaginary profile is
\[
 F(h)=\sqrt{1+h^2}\left[1-\frac35
       \exp\!\left(-\left(\frac{h^2-1/4}{\varepsilon}\right)^2\right)\right].
\]
Here \(E\to1\), whereas \(y_w(1/2)=1/2+\sqrt5/5<1\). On \(2/5\le h\le3/5\), \(y_w(h)>4/5\) since \(F\ge(2/5)\sqrt{1+h^2}\). Outside that interval the Gaussian is uniformly small, so \(y_w(h)>4/5\) there as well for small \(\varepsilon\). In fact the bounds have fixed positive margins. On \([0,1/4]\) the perturbation tends to zero in \(C^1\), so \(x'<0\), \(y_w'>0\) there, and \(x(1/4)\le(\sqrt{17}-1)/4<4/5\). This analytic geometry therefore satisfies the seed criterion with \(m<E\).

The principal source kernel alone does not provide such a result at an arbitrary lower ordinate. For an outermost equatorial source at the target azimuth its squared distance on the line \(x=X>E\) is \((X-E)(y-E)\), which vanishes at \(y=E\) and lies on the negative real cut below it. This observation concerns the kernel, since the integrated physical field can continue farther. There are also genuine field singularities. In the reference class where the actual even standing field detects a positive fold \(x=\alpha\) on every sufficiently high horizontal line, equatorial symmetry transfers its nonintegral half-power to \(y=\alpha\) on every sufficiently large vertical line \(x=X\). A holomorphic seed through that ordinate is then impossible on the incoming determination. Equivalently, a detected fold of one traveling direction gives the analogous vertical obstruction for the reflected direction. This example obstructs an unconditional all-ordinate continuation claim. It does not establish that a future wall minimum for that same geometry reaches its obstructed ordinate. [Physical fold detection](returning-schwarz-branches.md#recovering-the-first-real-singular-coordinate) · [Millar, axisymmetric Helmholtz singularities](https://doi.org/10.1137/0510063)
