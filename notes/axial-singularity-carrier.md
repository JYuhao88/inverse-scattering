# A closed nodal wall can force a continuum in every axial singularity carrier

Take one bounded smooth sound-soft body of revolution with connected exterior and incidence \(e^{ikz}\), \(\cos(kz)\), or \(\sin(kz)\), \(k>0\). Use the axial scattered germ from the positive real tail,
\[
 H(Z)=e^{-ikZ}u^{\rm sc}(0,Z).
\]
Call a compact \(E\subset\mathbb C\) a carrier if the germ is represented by a single-valued holomorphic function on \(\mathbb C\setminus E\) (only its unbounded component matters). The projected body always gives such a carrier. A carrier can include branch cuts as well as singularities; a finite set of branch values of a multivalued function is not automatically a carrier. Near complex infinity \(H=O(1/Z)\), by the outgoing physical layer. [Axis-germ construction and exterior bound](axial-transform.md#the-axis-germ-and-its-domain-of-continuation)

**Theorem.** Suppose a nonempty regular physical meridian arc of a nodal wall has a parametrization by meromorphic coordinates \(t(w),z(w)\) on a connected compact Riemann surface, where \(t\) is signed transverse position. The arc is real for a real parameter arc (for example, an arc of the unit circle). Suppose at a pole \(w_*\) of \(t\) both \(s_\pm=z\pm it\) tend to infinity. Take a terminal branch with \(t\) real and \(t\to+\infty\), on which the normalized incident modulus \(e^{-k|\operatorname{Im}z|}|I(z)|\) has positive limsup. For a traveling wave such a branch exists whenever the parametrization is defined over the real meridian involution: the reflected branch keeps \(t\) real and conjugates \(z\), and at least one of the two normalized moduli is one for each parameter value. The conclusions below for the stated standing-wave examples use branches with \(|\operatorname{Im}z|\to\infty\). Then **every compact carrier of \(H\) contains a nontrivial continuum**, a compact connected set with more than one point. The wall can be the obstacle's own wall, or a strictly enclosing nodal wall of its total field. The conclusion concerns the single measurement at its actual frequency.

In particular, if the outer wall has a positive nonconstant even polynomial radial profile \(R(\mu)\) about an axial center and the inner scattered germ has a compact totally disconnected carrier, the two cannot match. This holds at every frequency for which the inner carrier hypothesis holds, however many even and odd shell modes resonate. It covers finitely many arbitrary isolated singularities, including essential singularities, countable compact carriers and Cantor carriers, even those of positive length. The hypothesis is on the **inner field**, not merely the shape of its real boundary.

## A contour representation adapted to the path

Argue by contradiction using a totally disconnected \(E\). The exterior and the meridian parameter paths used below will avoid \(E\) with positive clearance; the contour is chosen after both paths. Let \(N\) be a bounded neighborhood of \(E\) with piecewise smooth oriented boundary avoiding those paths in the endpoint plane. One may take a finite union of small disks with transverse boundary intersections and \(E\subset\operatorname{int}N\); include any inner boundary loops with the induced orientation. On the real far axis \(Z\), Cauchy's integral formula on the complement and the decay at infinity give
\[
 e^{ikZ}H(Z)=\frac{1}{2\pi i}\int_{\partial N} H(a)e^{ika}
                       \frac{e^{ik(Z-a)}}{Z-a}\,da .
\]
For a far meridian point this continues to the angularly invariant Helmholtz field
\[
 W(t,z)=\frac{1}{2\pi i}\int_{\partial N} H(a)e^{ika}
          \frac{e^{ik r_a(t,z)}}{r_a(t,z)}\,da,\qquad
 r_a^2=(s_+-a)(s_--a).
\]
Start the root at \(Z-a\). The compact contour gives a regular analytic field near a far axial interval. The axial Taylor recurrence for regular rotation-invariant Helmholtz solutions makes \(W\) the actual scattered field there. Along any later path where both endpoints avoid \(\overline N\), lift the roots continuously from the initial ones for **all** \(a\in\partial N\). This is the homotopy lifting property for the double cover of \(\mathbb C^\times\). Locally along the path the lifted roots are holomorphic in the field variable, uniformly away from zero on compact pieces of the contour. Integrating preserves the continued analytic identity. Independent pointwise choices of principal roots at a later stage could change the field.

## Why both paths exist

A compact totally disconnected metric space is zero-dimensional in the topological sense. The inverse image of such a compact set under a nonconstant meromorphic map from the compact parameter surface to the sphere is again compact and totally disconnected: the image of any connected subset must be a point, and every fiber is finite. Finite unions of closed zero-dimensional sets remain zero-dimensional. For instance split one compact set by a clopen partition, then extend its labels on the overlap to a clopen partition of the other compact set; disjoint compact subsets of a zero-dimensional space can be separated by a clopen set. A relatively closed zero-dimensional set cannot disconnect a planar domain. One may use the classical Mazurkiewicz nonseparation theorem in dimension two; the complement here is open, so connectedness gives path connectedness. These statements also apply in a chart of the parameter surface. [Krupski and Valov, introduction and Theorem 2](https://arxiv.org/abs/0901.1329)

Choose the sign of the real meridian half-plane to contain the starting arc. Choose a point on that arc at nonzero transverse radius for which both physical endpoints \(z\pm it\) avoid \(E\). Their inverse images on the real meridian arc form a closed zero-dimensional set, since the coordinate map \((t,z)\mapsto z\pm it\) is a planar isometry there. Reach the arc from a far positive axial interval along a real meridional exterior path that also avoids the two endpoint inverse images. The positive-radius meridional exterior of a body of revolution with connected exterior is path connected: project an exterior path onto radius and height, then move it a small positive distance off the axis within its clearance. For the obstacle's own wall, take the last short segment through its exterior collar, with endpoints continuing to miss \(E\). For an enclosing nodal wall, its arc is already in the open inner exterior.

In the complex parameter surface remove the inverse images of \(E\) under \(s_+,s_-\) and the finitely many poles of the coordinates. Both endpoint maps are nonconstant under the theorem's assumptions. Nonseparation connects the chosen real wall point to a terminal branch near \(w_*\) in the complement. On that branch take \(t\to+\infty\) **real**, by local holomorphic inversion of a root of \(1/t\). Both endpoints eventually leave every bounded set. Their images on the remaining compact portions of both paths avoid the compact \(E\), hence have positive distance from it. Take \(N\) sufficiently close to \(E\) to retain this clearance, and take the far starting interval beyond \(N\). Thus the real zero trace \(I+W=0\) continues as a one-variable analytic identity along the complex wall, all the way to the terminal tail. No holomorphic continuation of the unknown physical surface density through its own singularities was used.

## Uniform growth at the tail

For **real** transverse \(t\) the estimate is independent of the slope of the escape. From \(r_a^2=t^2+(z-a)^2\), the elementary identities \(2(\operatorname{Im}r_a)^2=|r_a^2|-\operatorname{Re}(r_a^2)\) and \(|t^2+(z-a)^2|\le t^2+|z-a|^2\) give
\[
 |\operatorname{Im}r_a|\le|\operatorname{Im}(z-a)|,\qquad
 e^{-k|\operatorname{Im}z|}\left|\frac{e^{ikr_a}}{r_a}\right|
 \le \frac{e^{k|\operatorname{Im}a|}}{|r_a|}.
\]
The product of the two escaping endpoint distances gives \(\inf_{a\in\partial N}|r_a|\to\infty\). The bounded contour density and finite length imply \(e^{-k|\operatorname{Im}z|}|W|\to0\). This contradicts the positive limsup for the prescribed incidence. [Uniform kernel and denominator estimates in Lean](../InverseScattering/ComplexSourceDecay.lean) · [Normalized standing incidence](../InverseScattering/StandingAtomicLimit.lean)

## Wall examples and the remaining case

* For a real polynomial radial profile of degree \(m\ge2\), put \(\mu=(w+w^{-1})/2\). Then \(z=c+R(\mu)(w+w^{-1})/2,\ t=R(\mu)(w-w^{-1})/(2i)\). At \(w=0\), \(z/t\to-i\) and the two endpoints \(c+R(\mu)w^{\pm1}\) both diverge, with pole orders \(m-1,m+1\). In particular the result applies separately to both fitted walls at every \(k>0\).
* For \(z=c+A(w+w^{-1})/2,\ t=t_0+B(w-w^{-1})/(2i)\) with \(A,B>0,\ A\ne B\), both endpoints diverge at zero, and \(z/t\to-iA/B\). This includes noncircular elliptic meridians of spheroids and elliptical tori.
* For a circular meridian one endpoint tends to a finite focus. The same proof works for a totally disconnected carrier **missing** that limit if the other endpoint diverges: the product defining \(|r_a|^2\) still tends uniformly to infinity. More generally the same conditional argument applies when one endpoint map is constant outside \(E\) and the other escapes. For the sphere, the center can and does carry the axial germ, including an essential singularity; the near-field Mie continuation is holomorphic away from that center. [Ball continuation](ball-nodal-rigidity.md)

The continuum conclusion is stronger than nonmeromorphicity for these wall classes. For a [polynomial lemniscate wall](lemniscate-focal-test.md), a different path locates required foci even in the full projected carrier of an arbitrary inner obstacle. The continuum argument alone neither locates the continuum for a general wall nor distinguishes two walls whose common germ could have such a carrier. In particular both fitted walls pass this necessary singularity test and the [actual wall-intersection test](refined-goursat-certificate.md) distinguishes them at all frequencies.
