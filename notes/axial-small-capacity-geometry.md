# Small capacity localizes axially monotone obstacles

Let \(D\subset\mathbb R^3\) be a bounded smooth open obstacle invariant under rotations about the \(z\)-axis. Write \(\rho=|(x_1,x_2)|\) and suppose its outward normal satisfies \(z n_z\ge0\) on \(\partial D\). Normalize Newtonian capacity by the kernel \(1/|X-Y|\), so a ball of radius \(r\) has capacity \(r\). Then every \(X\in\overline D\) satisfies
\[
      \operatorname{dist}(X,\{z=0\}\cup\{\rho=0\})
       =\min(\rho(X),|z(X)|)
       \le 2\pi\sqrt5\,\operatorname{cap}(\overline D).          \tag{1}
\]
This requires neither reflection symmetry nor a quantitative boundary regularity or reach bound.

## Vertical monotonicity on every line

In the positive open half-space, the distributional derivative of the indicator is
\[
          \partial_z\mathbf1_D=-n_z\,\mathcal H^2|_{\partial D}\le0.
\]
For any fixed \(h>0\), test the translated difference \(\mathbf1_D(x_T,z+h)-\mathbf1_D(x_T,z)\) against a nonnegative smooth test supported in \(z>0\). It equals the integral, over \(0\le t\le h\), of the distributional derivative paired with the test translated up by \(t\). Each pairing is nonpositive. Thus the translated indicator is at most \(\mathbf1_D\) almost everywhere in the positive half-space.

To upgrade this to a statement for every vertical line, use the open set
\[
              A_h=\{(x_T,z):z>0,\ (x_T,z+h)\in D\}.
\]
If a point of \(A_h\) were outside \(\overline D\), the open difference would have positive measure, contradicting the indicator inequality. Therefore \(A_h\subset\overline D\). A smooth obstacle is regular open, so openness of \(A_h\) strengthens this to \(A_h\subset D\). This avoids discarding any exceptional vertical line at tangencies. Reflecting the argument gives the reverse vertical monotonicity in the negative half-space. Approximating a point of \(\overline D\) with \(z\ne0\) from within \(D\) now gives the entire closed segment on its vertical line between it and the equator, including the equatorial endpoint by continuity of closure.

## A circular band has capacity at least a constant times its scale

Fix \(X\in\overline D\) with \(\delta=\min(\rho(X),|z(X)|)>0\) and let \(r=\rho(X)\). Rotation and the vertical segment conclusion put the radius-\(r\) circular cylindrical band of height \(\delta\), from the equator toward \(X\), in \(\overline D\). Use reflection of the height coordinate if necessary. Its positive \(x_1\) part includes the graph
\[
       (y,z)\longmapsto(\sqrt{r^2-y^2},y,z),
       \qquad (y,z)\in Q=[-\delta/4,\delta/4]\times[0,\delta].
\]
Distances between graph points are at least the distances in \(Q\). Push the uniform planar probability measure on \(Q\) onto this graph to obtain a probability \(\mu\) supported on \(\overline D\). For each \(P\in Q\), translate \(Q-P\) into the disk about zero of radius \(\operatorname{diam}Q\) to bound the integral of \(1/|P-Q'|\). Planar polar integration gives
\[
 \iint\frac{d\mu(U)\,d\mu(V)}{|U-V|}
 \le \frac{2\pi\,\operatorname{diam}Q}{|Q|}
 =\frac{2\pi\sqrt5}{\delta}.
\]
In this normalization Newtonian capacity is the reciprocal of the minimum energy over probability measures supported on the compact set. Taking this trial measure proves (1). The case \(\delta=0\) is immediate. The argument works with rectangular patches that are wider than the displayed one as well. [Capacity via probability energy, §2.1](https://www.math.utah.edu/~davar/PPT/DKNWX/DKNWX12.pdf#page=6) · [Normalization](capacity-obstruction.md)

In particular any sequence satisfying these geometric hypotheses with capacity tending to zero has its whole closure in a shrinking neighborhood of the union of the plane and axis. The localization is independent of any outer obstacle or its clearance from the sequence of inner obstacles.

The [Newtonian-energy pushforward in Lean](../InverseScattering/AxialCapacityCross.lean) checks the energy comparison for the lifted rectangular measure. Combined with physical scattering estimates the geometry gives an [inner capacity threshold independent of wall clearance](axial-capacity-without-clearance.md).
