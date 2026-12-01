# A reduced outgoing phase test at an outer support point

Let \(D\) be a smooth bounded sound-soft obstacle with connected exterior in three dimensions. Fix \(k>0\), a unit beam direction \(d\), and the physical traveling total \(u=e^{ik d\cdot x}+u^s\). Suppose \(\overline D\subset\overline B_a\), \(a>0\), and set
\[
 M=\frac{1}{4\pi}\int_{\partial D}|\partial_\nu u(y)|\,dS_y .
\]
All coordinates here use the center of this ball as the origin, with the incident phase normalized there. Define the reduced outgoing field
\[
 S(x)=r e^{-ikr}u^s(x),\qquad r=|x| .
\]
When a strictly enclosing smooth obstacle has the same far field, \(u=0\) on its wall by physical exterior equality and continuity. The following test uses the derivative of that identity on the wall. It does not require a bound on any shell multiplicity. [Physical shell and exterior equality](shell-matching.md)

## The phase forced at a support point

At any smooth outer-wall point with \(r>a\) and a real tangent direction \(\tau\), a match implies
\[
 \partial_\tau S=-e^{ik(d\cdot x-r)}
   \left(\widehat x\cdot\tau+
     ikr\,(d-\widehat x)\cdot\tau\right).
                                                               \tag{1}
\]
Indeed on the wall \(S=-r e^{ik(d\cdot x-r)}\), and both sides are differentiable along any wall curve with the prescribed tangent.

In particular let \(x\) be a support point of the outer solid in a unit transverse direction \(n\perp d\). Then \(d\) is tangent since \(n\cdot x\) has a local maximum on the wall. Write \(\mu=d\cdot x/r\). If this point is upstream or equatorial, meaning \(\mu\le0\), (1) gives
\[
                  |\partial_d S|
                     =\sqrt{\mu^2+k^2r^2(1-\mu)^2}\ \ge kr .      \tag{2}
\]
Mirror symmetry in \(d^\perp\) guarantees an upstream or equatorial support point for **each** transverse \(n\): reflect a chosen point if its axial height is positive. Only the outer symmetry is needed for this choice. The estimate compares a phase derivative to \(kr\) even when the modulus of the scattered field itself could reach one.

For an arbitrary candidate \(x\) with \(d\) tangent and \(\mu\le0\), the same differentiation before assuming a match gives a quantitative test:
\[
    r|\partial_d u|+|\mu|\sqrt{1+k^2r^2}\,|u|
                        \ \ge\ kr-|\partial_d S| .
\]
Here \(\partial_d u\) is the tangential derivative of the actual inner total trace at the proposed outer point. A strictly positive right side excludes its identically zero Dirichlet trace on any smooth wall patch there.

## A layer bound without an asymptotic remainder

On \(r>a\), the physical single layer for \(u^s\) has kernel \(e^{ikR_y}/(4\pi R_y)\) with \(R_y=|x-y|\), \(y\in\partial D\), and density \(-\partial_\nu u\) for the normal pointing out of the solid. For each unit directional derivative at \(x\) the reduced kernel satisfies
\[
  \left|\partial_\tau\left(\frac r{R_y}e^{ik(R_y-r)}\right)\right|
                          \le \frac{a(2+kr)}{(r-a)^2}.            \tag{3}
\]
In fact \(R_y\ge r-a\), \(|R_y-r|\le a\), and
\[
 \left|\frac{x-y}{|x-y|}-\frac x{|x|}\right|\le\frac{a}{r-a}.
\]
For the last estimate integrate the differential of \(v\mapsto v/|v|\) along \(x-sy\), \(0\le s\le1\); its operator norm is \(1/|v|\). Thus \(|\partial_\tau(R_y-r)|\le a/(r-a)\). Using \(r/R_y=1+(r-R_y)/R_y\), the quotient derivative has modulus at most \(2a/(r-a)^2\), since \(|\partial_\tau R_y|\le1\). Multiplying the phase derivative by \(kr/R_y\) proves (3). Compact separated sources justify differentiating under the layer integral. Consequently at a matching upstream support point with \(r>a\),
\[
             kr\ \le\ |\partial_d S|
                \ \le\  \frac{Ma(2+kr)}{(r-a)^2}.                 \tag{4}
\]
This estimate concerns the actual trace density of the physical inner field, rather than arbitrary modal coefficients.

If \(kr\ge2\), (4) gives \(r\le a+\sqrt{2Ma}\). Including \(kr<2\) and \(r\le a\), every transverse support height of a mirror-invariant matching outer must therefore obey
\[
                   h_{\overline D_o}(n)\le
                             \max(2/k,\,a+\sqrt{2Ma}),\qquad n\perp d .
\]
The ordinary modulus estimate would give \(h_{\overline D_o}(n)\le a+M\). The derivative bound improves it whenever \(M>2a\) and \(2/k<a+M\). In particular it supplies a strict exclusion even at some radii where \(M/(r-a)\ge1\). The condition can also be used directly at fixed \(r\) via (4). [Lean phase norm and square-root consequence](../InverseScattering/ReducedPhaseSupport.lean)

## Angular derivative checks from the same measurement

Let \(A(\omega)\) be the actual scattered far field. From the compact-source integral one has \(S(r,\omega)=A(\omega)+O(1/r)\) with a uniform angular \(C^1\) bound on the error, and \(\partial_r S=O(1/r^2)\). For example \(R_y-r\) and \(r/R_y\) have analytic extensions in \(r^{-1}\) through zero, uniformly for bounded real sources and real \(\omega\) with their first angular derivatives. In a meridian write \(\omega=\cos\theta\,d+\sin\theta\,e\) for a real \(e\perp d\). Then \(\partial_d S=\cos\theta\,\partial_r S-(\sin\theta/r)\partial_\theta S\). At an upstream support point,
\[
                      k r^2\le |\sin\theta|\,|\partial_\theta A|+O(1/r)
\]
is necessary for a match. The exact version uses the continued physical \(S\), or (3) for a computable absolute bound.
