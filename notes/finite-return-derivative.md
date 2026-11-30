# A returning fold whose outgoing coordinate has a finite endpoint

Take the axial returning-meridian geometry of [the physical fold construction](returning-schwarz-branches.md), with one change on the outgoing branch. Instead of \(x(h)\to+\infty\), suppose that \(x(h)\) strictly increases to a finite \(\beta>\alpha\), where \(\alpha\) is its simple fold coordinate. Its outgoing graph is \(y=S(x)\), \(\alpha<x<\beta\), with \(S'>0\) and \(S(x)\to\infty\) as \(x\uparrow\beta\). Require the same real-analytic continuation from the equator, nondegenerate fold, noncharacteristic derivative away from the fold, and positive cylindrical radius at each finite point. Neither \(\alpha\) nor \(\beta\) has to be positive.

Let \(W(x,y)\) be the gauged returning total field on the outgoing signed sheet for the axial incident plane wave \(e^{ikz}\), \(k>0\). The field is zero on \(y=S(x)\), and the outgoing Goursat construction gives it above this graph. With \(\lambda=k/2\), one has the endpoint asymptotic
\[
 \frac{W_y(x,y)}{\sqrt{1+y}\,e^{\lambda y}}
  \longrightarrow \frac{\lambda}{\sqrt 2}e^{-\lambda\beta}
  \qquad \text{as }x\uparrow\beta,\quad y\ge S(x).
 \tag{1}
\]
The limit is uniform over the indicated heights. In particular there can be no second zero of the reached field above its own wall for \(x\) near \(\beta\), with no lower bound on the height gap and no growth-rate or higher-derivative assumption on \(S\).

## The seed derivative on a fixed outgoing line

Use
\[
 \rho=(x+y)/2,\qquad z=i(x-y)/2,\qquad
 Q(x,y)=-\lambda^2-\frac{1}{4(x+y)^2},\qquad W_{xy}=QW .
\]
Here and below the square-root radial gauge continues the positive real root at real \(x+y>0\). At every fixed \(x_0\in(\alpha,\beta)\), the outgoing seed satisfies
\[
 \frac{W_y(x_0,y)}{\sqrt{1+y}\,e^{\lambda y}}
 \longrightarrow c(x_0)=\frac{\lambda}{\sqrt 2}e^{-\lambda x_0}.
 \tag{2}
\]
This uses the actual physical branch before the fold. To verify it, take the signed \(p\) coordinate with \(x=\alpha+p^2\), starting at the short incoming equator extension \(p=-p_e\), \(x_e=\alpha+p_e^2>E\). The wall is regular and analytic along the finite \(p\) interval up to \(+\sqrt{x_0-\alpha}\). Cover it by curved-wall Goursat rectangles, or a staircase of rectangles if needed to avoid \(x+y=0\). At a fixed height \(Y_1\) above the whole compact segment, the gauged scattered difference \(W-\sqrt{(x+y)/2}e^{\lambda(y-x)}\) solves the homogeneous lifted equation
\[
 (W^{\rm sc})_{py}=2pQ(\alpha+p^2,y)W^{\rm sc}.
\]
Its bottom values are bounded on the compact segment. Its incoming vertical values and their \(y\) derivatives at \(x_e\) are \(O(e^{C\sqrt y})\) from the principal physical layer. For a compact real wall source the squared distance is affine in \(y\) there, with leading coefficient uniformly nonzero because \(x_e>E\). Its root has modulus \(\asymp\sqrt y\) and derivative \(O(y^{-1/2})\); the gauge cancels the denominator's \(\sqrt y\). [Physical characteristic seed](adiabatic-fold-tail.md#uniform-inward-field-bounds-up-to-the-fold)

On the high rectangle the gauge is analytic and nonzero and the lifted coefficient is bounded. Rectangular Volterra iteration gives \(O(e^{C'\sqrt y})\) for the scattered difference uniformly on this fixed \(p\) segment. The \(j\)-th iterate has factor \(O((C''(y-Y_1))^j/(j!)^2)\), using both ordered integrations. Its \(y\) derivative obeys the integral of the mixed equation from \(-p_e\) to the candidate \(p\), so it has the same type of bound with the seed derivative. The gauged incident value is \(\sqrt{(x_0+y)/2}e^{\lambda(y-x_0)}\), giving (2). This proof remains valid when the returned \(x_0\) lies below \(E\) and the principal layer cannot be used there directly. [Rectangular factorial estimate](../InverseScattering/SchwarzVolterraBound.lean)

## A contraction on every sufficiently narrow terminal band

Choose \(x_0\) close to \(\beta\), put \(Y_0=S(x_0)\), and write \(b=S^{-1}\) on \(y\ge Y_0\). The active band is \(x_0\le x\le b(y)\). Its finite compact pieces lie in the reached outgoing sheet by the Goursat construction. Taking \(x_0\) close enough to \(\beta\) also makes \(x+y>0\) uniformly bounded away from zero here. Write \(B=\sup |Q|\) on this band. One may choose a bound for \(B\) independent of sufficiently late \(x_0\), since \(S(x_0)\to\infty\) and \(x\) stays bounded. In particular
\[
 \varepsilon=B(\beta-x_0)/\lambda
\]
can be made arbitrarily small.

Let \(D=W_y\), \(D_0(y)=W_y(x_0,y)\), and \(A(y)=\sqrt{1+y}e^{\lambda y}\). From the zero wall value and the mixed equation,
\[
 W(x,y)=\int_{S(x)}^y D(x,t)\,dt,\qquad
 D(x,y)=D_0(y)+\int_{x_0}^x Q(s,y)\int_{S(s)}^y D(s,t)\,dt\,ds.            \tag{3}
\]
Every point in the integral remains active. In fact \(S\) is increasing, so \(S(s)\le S(x)\le y\) when \(s\le x\), and the vertical integral begins on its own wall. The quotient \(A(t)/A(y)\) is at most \(e^{-\lambda(y-t)}\) for \(Y_0\le t\le y\). Dividing (3) by \(A(y)\) therefore gives operator norm at most \(\varepsilon\) on each finite truncated band, in the supremum norm for \(D/A\). If \(\varepsilon<1\), the running supremum of \(|D|/A\) is bounded by
\[
 M_0:=\frac{\sup_{y\ge Y_0}|D_0(y)|/A(y)}{1-\varepsilon},
\]
which is finite by (2) and regularity at the finite start.

For a sharper tail estimate, let \(M(Y)=\sup_{y\ge Y,\ x_0\le x\le b(y)}|D(x,y)|/A(y)\) for \(Y\ge Y_0\). In (3) the integral with \(t\le Y\) is bounded after normalization by \(\varepsilon M_0 e^{-\lambda(y-Y)}\), since the kernel is exponential in \(y-t\). The integral with \(t\ge Y\) is bounded by \(\varepsilon M(Y)\). Using (2) and first taking \(y\to\infty\), then \(Y\to\infty\), gives
\[
 M_\infty:=\lim_{Y\to\infty}M(Y)\le c(x_0)+\varepsilon M_\infty,
 \qquad
 \limsup_{y\to\infty}\sup_{x_0\le x\le b(y)}
 \left|\frac{D(x,y)}{A(y)}-c(x_0)\right|
 \le\frac{\varepsilon c(x_0)}{1-\varepsilon}.
\]
This also handles an arbitrarily large finite initial history. Early heights disappear exponentially after normalization.

In particular when \(\varepsilon<1/2\) the real derivative is uniformly positive on the late active band. To obtain (1), let \(x_0\uparrow\beta\), so the displayed error tends to zero and \(c(x_0)\to c(\beta)\). In the resulting end limit \(y\ge S(x)\) itself forces \(y\to\infty\). At any sufficiently late wall point \(x\), integrate the positive real derivative on its entire vertical interval above \(S(x)\). This excludes every second zero there, however small the gap. [Weighted integral and positivity lemmas in Lean](../InverseScattering/FoldEndpointContraction.lean)

## Detection of the fold and comparisons

The nontrivial-monodromy proof also works for a finite returned endpoint. If the single lifted field were even in \(p\) near the fold, the parity identity would extend to each finite outgoing wall point using common higher rectangles and then downward continuation to its zero trace. For \(\beta\le E\), the reflected incoming arguments of all outgoing points on the terminal branch belong to a fixed compact incoming \(p\) interval ending before the short equator seed limit \(x_e>E\). There the preceding rectangular estimate bounds the inward scattered difference by \(O(e^{C\sqrt y})\) uniformly, whereas the gauged incident grows as \(\sqrt y e^{\lambda y}\). For \(\beta>E\), choose \(x_e<\beta\); the outgoing tail after that crossing would be on the principal sheet at \(x\) in a compact subinterval of \((E,\infty)\), with the same physical source estimate. Either case contradicts the zero trace. The first nonzero odd coefficient is again constant in \(y\) by the triangular recurrence, so the first real singular point of a sufficiently high horizontal incoming continuation is \(\alpha\). [Odd fold coefficient and determination](returning-schwarz-branches.md#recovering-the-first-real-singular-coordinate)

Suppose a comparison zero wall reaches the same outgoing sheet, with its graph strictly above the lower graph on their common \(x\) interval. If its endpoint is at least \(\beta\), (1) excludes it by the vertical derivative. If its endpoint is a smaller finite \(\beta_o\) in the open lower interval, its height grows without bound while \(x\) remains in a compact subinterval of the reached lower outgoing branch. The fixed-rectangle scattered estimate on that compact interval gives incident dominance directly. This establishes the comparison under either relative endpoint order. Identifying a comparison's zero trace on the same signed sheet and obtaining the initial graph order are separate geometric and continuation steps.

## A smooth algebraic inner body whose return ends below its equator

Fix \(1/2<C<1\) and take the real solid with disk sections on \(|z|<1\) of squared radius
\[
       (1-z^2)\left(1-\frac{C}{2-z^2}\right)^2 .
\]
The second factor is positive in square root up to both poles, where the squared radius has simple zeros. On \(z=-ih\) the positive radius is \(F=\sqrt{1+h^2}(1-C/(2+h^2))\) and
\[
 F'=\frac{h}{\sqrt{1+h^2}}\left(1+\frac{C h^2}{(2+h^2)^2}\right)>0\quad(h>0).
\]
The sign of \(F'-1\) is the sign of \(C-K(h^{-2})\) with \(K(t)=(1+2t)^2/(1+\sqrt{1+t})\). The latter function starts at \(1/2\), increases strictly to infinity, and has positive derivative: its logarithmic derivative is \(4/(1+2t)-1/[2\sqrt{1+t}(1+\sqrt{1+t})]>0\). Thus there is exactly one nondegenerate fold. On its returning leg \(F-h=(1/2-C)h^{-1}+O(h^{-3})\) increases to \(\beta=0\) from below. In particular \(\alpha<\beta<E\) and none of this outgoing tail reaches the principal physical quadrant. The endpoint theorem applies on the measured returning lift. By the [outer graph barrier](outer-meridian-continuation.md), this inner body excludes every strictly enclosing outer squared-radius germ rational in \(z^2\), including ones with multiple folds or a finite imaginary-axis pole.
