# All-frequency separation by polynomial perturbations of ring sections

Let \(C\) be a bounded planar domain of positive boundary curvature, symmetric about \(z=0\), in meridian coordinates \((x,z)\). Assume \(C\) is strictly convex. Translate it by a major radius \(R\), with \(R+x>0\) on \(\overline C\), and revolve it about the \(z\)-axis. Call the resulting ring \(O\). Write \(b_o=\max_{\overline C}x\). There are algebraic meridian sections \(C_j\) converging to \(C\) in \(C^\infty\), preserving the mirror symmetry and positive curvature, with the following property.

For each \(\eta>0\) the sequence can be chosen so that, for all sufficiently large \(j\), the ring obtained from \(C_j\) is distinguished at **every** \(k>0\) and for **every** plane-wave direction from each strictly enclosed smooth sound-soft \(D\) with connected exterior and \(\max_{\overline D}\rho\le R+b_o-\eta\). In particular the construction applies to any fixed strictly enclosed inner obstacle. An arbitrary compact family strictly enclosed by the original \(O\) gives a common \(\eta\) and stays strictly enclosed for large \(j\). No symmetry or trapping estimate on \(D\) is needed. The major radius can also vary. One common sequence works on any range where the reference meridian stays a fixed positive distance from the axis and the same radial support margin holds.

## Polynomial approximation including the tips

The extreme heights of \(C\) are \(z=\pm b\), with \(b>0\). Each intermediate horizontal line meets the wall at the left and right graphs
\[
        x_\pm(z)=c(z)\pm \sqrt{1-z^2/b^2}\,a(z),\qquad -b<z<b,
        \tag{1}
\]
with \(c,a\) smooth even functions on \([-b,b]\) and \(a>0\), including at both endpoints. Indeed positive curvature makes each tip a nondegenerate extremum of \(z\) in a local coordinate \(x\). At the top write \(b-z=p^2\) with \(p\) a smooth signed local coordinate increasing in \(x\), and solve \(x=X(p)\) smoothly. The mean of \(X(p)\) and \(X(-p)\) is a smooth function of \(p^2\). Their half-difference divided by \(p\) is also even and smooth in \(p^2\), with positive value \(X'(0)\). An even smooth function of \(p\) is smooth as a function of \(p^2\) on the closed half-interval, by Taylor expansion with differentiated remainders to any finite order. Dividing the half-width by \(\sqrt{1-z^2/b^2}\) removes exactly the factor \(p\) at the top. The lower endpoint follows by reflection. Mirror symmetry makes the right equatorial intercept equal to \(b_o\), since averaging any maximizing point and its reflection stays in the closed convex section.

Approximate each of \(a,c\) with even real polynomials in \(C^m([-b,b])\) for any fixed \(m\). Polynomial approximation of the \(m\)-th derivative followed by \(m\) integrations with the original initial jets gives \(C^m\) control. Averaging the approximant at \(z\) and \(-z\) preserves this control. The full boundary is parametrized smoothly by
\[
       \theta\longmapsto \big(c(b\cos\theta)+a(b\cos\theta)\sin\theta,\ b\cos\theta\big),
       \qquad 0\le\theta\le 2\pi .
\]
Thus approximation in \(C^m\) of the coefficients controls the embedded wall through the two tips as well. Uniformly small \(C^2\) perturbations preserve embedding and positive curvature. Uniformly small changes of these section walls also preserve strict enclosing of each compact subset of the original ring. The same construction below works for section graphs of form (1) with smooth nondegenerate tips and a right equatorial intercept exceeding the prescribed radial support, even without convexity.

## Forcing the physical wall branch to escape

Fix even polynomial approximants \(a,c\) with \(a>0\) on \([-b,b]\) and \(c(0)+a(0)>b_o-\eta/4\). Its right branch along \(z=\pm it\) is
\[
     B(t)=c(it)+\sqrt{1+t^2/b^2}\,a(it),\qquad t\ge0 .
\]
It is real. Set \(s_*=b_o-\eta\) and choose \(t_0>0\) small enough so \(B(t)-t\ge s_*+\eta/2\) for \(0\le t\le t_0\). Let \(w_0=\operatorname{arsinh}(t_0/b)>0\), and replace \(a\) by
\[
      a_n(z)=a(z)+e^{-nw_0}(-1)^n T_{2n}(z/b).
      \tag{2}
\]
In the full real boundary parametrization the correction is \(e^{-nw_0}(-1)^n\sin\theta\cos(2n\theta)\) in the horizontal coordinate, giving a \(C^m\) error of order \(n^m e^{-nw_0}\). At \(z=\pm it\) the correction to \(a\) is \(e^{-nw_0}\cosh(2n w)\), where \(w=\operatorname{arsinh}(t/b)\). This follows from the complex identity \(T_{2n}(\cos\zeta)=\cos(2n\zeta)\) at \(\zeta=\pi/2-iw\). [Chebyshev identity DLMF 18.5.1](https://dlmf.nist.gov/18.5.E1)

The added term in the right graph is \(\cosh(w)e^{-nw_0}\cosh(2nw)\), which is positive. For \(w\ge w_0\) it is at least \(\tfrac12\exp(2nw-nw_0)\), while \(|B(t)|+t+|s_*|+\eta\le M e^{Lw}\) for constants \(M,L\) depending on the fixed polynomials. Their ratio is at least \(e^{(n-L)w_0}/(2M)\) once \(2n>L\). Hence for all sufficiently large \(n\) the new graph \(B_n(t)\) satisfies
\[
       B_n(t)-t\ge s_*+\eta/2 \quad(t\ge0),
       \qquad  B_n(t)/t\longrightarrow\infty .
       \tag{3}
\]
The first part follows on the small initial interval from the original gap and positive correction. The second follows from dominance of the added high degree term. Given each successive polynomial approximation at increasing \(C^m\) order, choose a new \(n\) large enough for (3) and with real \(C^m\) error as small as desired. The resulting diagonal sequence converges in \(C^\infty\). Its boundaries are regular analytic by the displayed parametrization and algebraic from \((x-c(z))^2=(1-z^2/b^2)a_n(z)^2\).

## Exact far-field exclusion

Suppose there is a match for a constructed ring and an inner \(D\) as above. Rellich and exterior continuation give zero total trace of the physical inner field on the outer wall. The outgoing single layer with the physical total normal derivative on \(\partial D\) represents its scattered part. In particular it continues holomorphically wherever the squared complex distance \(Q_y(X)=(X-y)\cdot(X-y)\) stays in the right half-plane for each real \(y\in\partial D\), using the positive real branch. Here the dot product is bilinear. [Physical single-layer representation, Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12) · [Holomorphy of the layer integral](../InverseScattering/HolomorphicLayer.lean)

For \(d\in S^2\), choose \(\sigma\in\{-1,1\}\) so that \(\sigma d_z\ge0\). Along the complexified right wall take \(X(t)=(R+B_n(t),0,-i\sigma t)\). Equation (3) and the cylindrical support of \(D\) give
\[
 \operatorname{Re} Q_y(X(t))
 \ge (R+B_n(t)-\rho(y))^2-t^2
 \ge (t+\eta/2)^2-t^2>0.
\]
Starting at the right equatorial arc, the analytic square root in (1) reaches \(\sqrt{1+t^2/b^2}>0\) along this path. The identity theorem in overlapping local charts continues the total wall zero to every finite \(t\). The principal distance root satisfies \(\operatorname{Re}\sqrt{Q_y}\gtrsim B_n(t)\) and \(|\operatorname{Im}\sqrt{Q_y}|=O(t/B_n(t))\) uniformly on the source as \(t\to\infty\), because \(\operatorname{Im}Q_y=2\sigma t y_z\). For each fixed \(k>0\) the full layer therefore tends to zero. The modulus of the incident wave is \(\exp(k\sigma d_z t)\ge1\), a contradiction.

The complex escape argument for individual polynomial meridians already appears for obstacles meeting the axis. The angular Chebyshev perturbations of general radial graphs use either an analytic regularity comparison on a fixed frequency band or a fractional power that creates a short monodromy loop. Here the real perturbation remains polynomial and forces an unbounded wall branch for a ring. The proof gives exact inequality of far fields. It requires a strict radial support margin for the chosen approximants and supplies no uniform lower bound for the far-field difference. [Polynomial meridian escape](polynomial-meridians.md#escaping-in-the-complex-equatorial-chart) · [Oscillatory bounded-band test](oscillating-outer-trace.md) · [Fractional-power outer perturbations](irrational-outer-meridian.md)
