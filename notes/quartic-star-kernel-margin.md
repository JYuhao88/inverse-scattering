# A star-support margin test for the outer quartic

Let \(D_c=\{r^2+z-c<r\}\) and \(I_c=\{r^2+z-c<-r\}\) in \(\mathbb R^3\), \(r=|x|\), \(z=x_3\), and \(c>0\). Fix one axial traveling plane wave at wavenumber \(k>0\), and assume \(\lambda_2(I_c)>k^2\) with full Dirichlet multiplicities. Consider a bounded smooth connected sound-soft comparison \(C\) with connected exterior, \(\overline C\subset D_c\), and wall disjoint from the nonnegative axis. If its full complex far field equals that of \(D_c\), then any positive star support margin
\[
                (q-b)\cdot\nu_C(q)\ge h_0>0
                   \qquad(q\in\partial C)
\]
satisfies the strict bound
\[
                 h_0<\frac{1+\sqrt{1+c}-\sqrt c}{2}.             \tag{1}
\]
In particular, at \(c=1,\ k=6\), a margin \(h_0\ge1/\sqrt2\) excludes the match for either axial sign. The spectral hypothesis at this benchmark follows from the [shifted circumball bound for \(I_1\)](quartic-inner-unrestricted-at-six.md#shifted-balls-and-the-two-spectral-bounds). The separate [signed spectral certificate](../experiments/danus/single-wave-uniqueness/quartic-poisson-trace-constants-review/ea232311c9321ba6.md) gives \(\lambda_2(I_1)>8076257424/223532401>36+13/100\).

## Depth of the entire support ball

The [toroidal intrusion theorem](quartic-toroidal-intrusion.md#location-of-every-weak-star-center) gives rotational invariance of \(C\) and says every weak star center of \(\overline C\) has depth strictly greater than \(\sqrt c\). It applies here by the assumed \(\lambda_2(I_c)>k^2\), strict nesting and the wall's axis avoidance. A weak star center is a point of \(\overline C\) which joins every point of \(\overline C\) by a segment in \(\overline C\).

Half-turn averaging preserves the support inequalities, which are affine in the center and invariant under rotating the wall and its normal together. Thus \(b\) may be replaced by an axial support center \(-H e_3\) with the same margin. Every point less than \(h_0\) away has strictly positive normal support. Such a point lies in \(C\): a wall point violates its own strict support inequality, and a point outside \(\overline C\) violates the inequality at a nearest wall point because the vector from that wall point to the candidate center points along the outward normal. Starting from an interior point with strict support, every boundary crossing on an outward ray is transverse and outward, so that ray cannot re-enter. This proves that the open ball \(B_{h_0}(-H e_3)\) consists of weak star centers. [Support-ball argument](return-free-axial-cone.md#a-uniform-cone-and-an-explicit-ball)

The weak-star-center kernel of the closed solid is closed. For any limit of weak centers, every point of a segment from that limit to any fixed point of \(\overline C\) is the limit of the corresponding points of the old segments. In particular both axial endpoints of the closed support ball are weak centers. The upper endpoint has depth \(H-h_0>\sqrt c\). The lower has depth \(H+h_0<h_D:=1+\sqrt{1+c}\), since it belongs to \(\overline C\subset D_c\) and \(-h_D e_3\) is the south pole of \(D_c\). Subtracting gives (1).

## Sharper restriction from a certified area floor

Suppose a positive lower bound \(A_{\min}(m)\) for the actual nonzero return area is available for the matching class with support margin at least \(m>0\). Let \(\mathcal A(h)\) be the area of the visible cap of \(\partial I_c\) from \(-he_3\). The [visible cap theorem](quartic-visible-return.md#a-fixed-geometric-cap-and-a-quantitative-center-restriction) gives continuous strict increase on \([\sqrt c,h_D]\), and gives \(A_{\min}(m)\le |F|<\mathcal A(h)\) for every weak center depth \(h\). Its hypotheses concern the north discrepancy chamber of a putative match, and its strict inequality already accounts for an open patch occupied by \(C\).

If \(A_{\min}(m)\ge\mathcal A(h_D)\), the class is excluded. Otherwise apply the theorem to the upper endpoint of the closed support ball. Every matching \(C\) with a margin \(h_0\ge m\) then obeys
\[
        H-h_0>\mathcal A^{-1}(A_{\min}(m)),\qquad
        h_0<\frac{h_D-\mathcal A^{-1}(A_{\min}(m))}{2}.          \tag{2}
\]
Since \(A_{\min}(m)>0\), (2) is strictly stronger than (1). This is conditional on a lower area bound for the stated comparison class; no numerical comparison with the exact cap area is asserted here.

## A nonconvex admissible comparison at the benchmark

The geometric class excluded by (1) contains smooth nonconvex examples before imposing data equality. At \(c=1\), take the axial radial graph about \(b=-(4/5)e_3\) with
\[
                  R(\theta)=\frac34-\frac{\cos(32\theta)}{1000}.
\]
Here \(\theta\) is polar angle from \(e_3\). The graph is real analytic since \(\cos(32\theta)=T_{32}(\cos\theta)\) is a polynomial in the third angular coordinate. It bounds a connected solid with connected exterior and entirely negative heights: \(z\le -4/5+751/1000=-49/1000\). Its closure is within distance \(851/1000<17/10\) of \(-7e_3/10\) and hence lies strictly in \(D_1\) by the [outer quartic inball](outer-quartic-confinement-at-six.md#the-shifted-collar).

The support about \(b\) is \(R^2/\sqrt{R^2+(\partial_\theta R)^2}\). Since \(|\partial_\theta R|\le32/1000\) and \(751^2+32^2<752^2\), it is bounded below by
\[
          \frac{749^2}{752000}>\frac{37}{50}>\frac1{\sqrt2}.
\]
At the north axial point of this graph, the second polar derivative of \(R(\theta)\cos\theta\) is \(R''(0)-R(0)=1024/1000-749/1000>0\). Nearby off-axis points just inside the wall therefore have heights above the north axial endpoint. Two such points opposite in azimuth have a midpoint on the axis above that endpoint, outside the solid. Thus the comparison is nonconvex. In particular the class in (1) extends beyond the convex comparisons already excluded by the toroidal test.

Native Danus [fact 1cf553563716b1dd](../experiments/danus/single-wave-uniqueness/quartic-star-kernel-margin-review/1cf553563716b1dd.md) verifies the support-ball bounds and analytic nonconvex example with the separate signed spectral input. [Review receipt](../experiments/danus/single-wave-uniqueness/quartic-star-kernel-margin-review/receipt.json)

## An explicit margin loss without inverting the cap area

Put \(s=-\sqrt c\,e_3\) and \(f(x)=|x|^2+|x|+x_3-c\), so \(f(s)=f(p)=0\) for \(p\in\partial I_c\). The supporting-plane inequality for \(|x|\) at \(p\ne0\), together with the exact quadratic remainder of \(|x|^2\), gives
\[
 \nabla f(p)\cdot(p-s)\ \ge\ |p-s|^2 .
\]
Also \(|p|\le\sqrt c\) because \(|p|+p_3\ge0\), and \(\partial_3 f(p)=2p_3+p_3/|p|+1\ge-2\sqrt c\). A visible point from depth \(h>\sqrt c\) satisfies \(\nabla f(p)\cdot(p+h e_3)<0\). Therefore the whole visible cap lies in the ball about \(s\) of squared radius \(2\sqrt c\,(h-\sqrt c)\). Its area is at most the surface area of that ball. Indeed it is part of the boundary of the convex intersection of \(\overline I_c\) with the closed ball, and surface area in three dimensions is monotone under inclusion of convex bodies by the Cauchy projection formula. Together with the open patch lost from the actual return this gives
\[
 A_{\min}(m)<\mathcal A(H-h_0)\le8\pi\sqrt c\,(H-h_0-\sqrt c),
 \qquad
 h_0<\frac{1+\sqrt{1+c}-\sqrt c}{2}
          -\frac{A_{\min}(m)}{16\pi\sqrt c}.
\]
At \(c=1,\ k=6,\ h_0\ge1/4\), one may insert the previously certified \(A_0>0\) for either one of the two axial traveling waves. This explicitly excludes a strip of margins below \(1/\sqrt2\). The size of the improvement depends on the small physical return-area certificate. [Explicit formula for \(A_0\)](quartic-return-area-benchmark.md#an-explicit-lower-bound-at-support-margin-one-quarter)
