# How close a matching inner wall must come to the analytic spike tip

Let the outer obstacle have the analytic radial wall
\[
  r=1+\exp[-n(1-\omega_3)],\qquad n>0 .
\]
Its north tip is \(p=2e_3\). Suppose a smooth bounded obstacle \(C\), with connected exterior and \(\overline C\) strictly inside this wall, has exactly the same complex far field at a fixed positive \(k\) and one traveling incidence \(d\). Then its boundary has a point \(y\) satisfying
\[
     y_3>2e^{-1/n},\qquad |y-p|<6/n\quad(n\ge4).
\]
The height bound holds for every \(n>0\). In particular, any fixed positive clearance from the north tip excludes equality for all sufficiently large \(n\). There is no symmetry, curvature, or spectral multiplicity assumption on \(C\). This supplements the [central-hole and flux exclusions at six](analytic-axial-spike-at-six.md) by locating a required boundary point specifically at the north end.

## A circle that the physical sources must hit

Choose any real horizontal unit vector \(h\) for which \(d_3+i d\cdot h\ne0\); at least one such meridian exists. There must be a \(t>0\) for which \(\partial C\) meets the real circle
\[
 y\cdot h=0,\qquad |y-R\cosh(t)e_3|=R\sinh(t),\qquad
 R=1+\exp[n(\cosh t-1)] .
\]
Indeed the physical field of \(C\) vanishes on the outer wall by exterior Rellich uniqueness and continuity. There the incident exponential equals a single layer of its physical inner-wall density, up to a sign absorbed into that density. On this compact smooth wall the density is integrable. Start the complex meridian at
\[
 X(t)=R(\cosh t\,e_3+i\sinh t\,h).
\]
For \(t=i\alpha\) near zero it parametrizes a real arc of the outer wall. Strict separation supplies the physical positive square roots and a holomorphic germ of each kernel at the tip, uniformly over sources. The one-variable identity theorem identifies the layer with the incident exponential on this germ. For real \(t>0\), the bilinear squared distance \(Q_y=(X-y)\cdot(X-y)\) vanishes precisely at the circle displayed above, by its real and imaginary parts.

Suppose every such circle missed the inner wall. On any finite part of the positive real stem, all distance roots then continue from their physical germs. The compact source wall and the compact path give a positive lower bound on \(|Q_y|\), allowing uniform local square-root charts and holomorphic integration. The identity persists on the continued germ. We now turn the path so that one traveling incident exponential outgrows either determination of every single-layer kernel.

Put \(\mu=\cosh t\) and continue \(\sinh t=\sqrt{\mu^2-1}\sim\mu\) on a right half-plane. Write \(R(\mu)=1+\exp[n(\mu-1)]\). Let \(\theta\) be fixed such that \(-\operatorname{Im}(e^{i\theta}(d_3+i d\cdot h))>0\). For each large real \(s\) use the stem to reach \(\mu=s\), then the vertical segment ending at \(s+i\theta/n\). On that segment \(|R|\sim\exp[n(s-1)]\) uniformly, and
\[
 Q_y/R^2
 =1-2(\mu y_3+i\sqrt{\mu^2-1}\, h\cdot y)/R+|y|^2/R^2
 =1+O(s/|R|).
\]
Boundedness of the sources makes the estimate uniform in \(y\). Both roots have modulus between \(|R|/2\) and \(2|R|\) for large \(s\). Thus the continued layer is bounded by \(O(\|g\|_1\exp(2k|R|)/|R|)\), irrespective of signs acquired during continuation. At the segment endpoint, \(d\cdot X/(s\exp[n(s-1)])\to e^{i\theta}(d_3+i d\cdot h)\). There the incident modulus is at least \(\exp(c k s|R|)\) for a fixed \(c>0\). This contradicts equality as \(s\to\infty\) for the fixed physical density. This proof uses the outgoing kernel only along a chosen path. It requires no continuation of the physical field across the inner obstacle. The [polynomial-wall argument](polynomial-outer-small-clusters.md) gives the corresponding compact-stem justification for layer potentials.

The support-height obstruction also applies to nonnested candidates. Suppose the entire comparison wall lies at height \(\le 2e^{-1/n}\). The unique highest point of the outer wall is its north tip at height 2, which has a neighborhood on a smooth upper graph strictly above the source half-space. By compactness and uniqueness of the top, a smaller upper cap can be reached by vertical rays from the unbounded common exterior, so exact data give its real zero germ. The real stem would have to hit a source by the same growth argument. Every characteristic point on the stem has height \(>2e^{-1/n}\) by the calculation below, a contradiction. The stronger distance conclusion additionally uses radial containment of the hit.

## Height and distance

On a circle hit, the point has height at least \(R(\cosh t-\sinh t)=R e^{-t}\). Since \(t>0\), the exponential mean inequality and \(\cosh t>1+t^2/2\) give
\[
 R e^{-t}>2\exp(nt^2/4-t)\ge 2e^{-1/n}.
\]
The last inequality completes the square. For \(n\ge4\), put \(r=|y|\), \(\nu=y_3/r\). Then \(r\le2\) and \(r\ge y_3>2e^{-1/n}\ge2-2/n\). Since \(y\) lies inside the outer radial wall, \(r\le1+e^{-n(1-\nu)}\). Hence
\[
 1-\nu< -\log(1-2/n)/n\le 4/n^2 ,
\]
where \(-\log(1-x)\le x/(1-x)\) for \(0\le x<1\). The exact distance identity gives \(|y-p|^2=(2-r)^2+4r(1-\nu)<36/n^2\). Thus a sequence of hypothetical matches for progressively thinner spikes has inner boundary points tending to the tip, even though the limiting attached segment has zero Newtonian capacity. The estimates permit inner walls with tip separation tending to zero.

The [Lean bounds](../InverseScattering/PolarSpikeTip.lean) verify the strict height and squared-distance inequalities. The [native proof review](../experiments/danus/single-wave-uniqueness/polar-spike-tip-review/receipt.json) covers the physical circle test for integer \(n\ge4\). The limiting [resonant cavity](analytic-spike-limit-cavity.md) is a separate compactness consequence.
