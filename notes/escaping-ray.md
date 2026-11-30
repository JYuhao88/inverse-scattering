# Counting strictly enclosing obstacles on one escaping ray

Fix a bounded smooth sound-soft obstacle \(D_i\subset\mathbb R^3\) with connected exterior, a wavenumber \(k>0\) and one unit-amplitude incident plane wave. Let \(u\) be its physical total field. Consider bounded obstacles \(D_o\) with connected exterior and compact connected embedded \(C^\infty\) boundary such that \(\overline{D_i}\subset D_o\). The following finite bound uses only the fixed inner solution. No common axis, reflection, star-shapedness or comparison between two outer candidates is needed.

There are a point \(p\in\partial D_i\) and a unit vector \(e\) for which the ray \(\gamma(t)=p+te\), \(t>0\), lies in the inner exterior. If \(Z=\{t>0:u(\gamma(t))=0\}\) and \(m_t\) is the vanishing order of the complex-valued analytic function \(u\circ\gamma\) at \(t\), then
\[
\#\{D_o:\ u_o^\infty(\cdot,d)=u_i^\infty(\cdot,d)\}
\;\le\;\sum_{t\in Z}m_t <\infty .
\]
In particular a zero-free escaping ray is a certificate excluding every such outer obstacle. The integer bound depends on the inner obstacle, frequency, incoming wave and ray.

## Choosing the ray

Choose a point of maximum height on the compact inner boundary, in any fixed direction \(e\). Its outward normal is \(e\). An open patch near it is a smooth graph over \(e^\perp\), with \(\nu\cdot e>0\) and with the obstacle locally below the graph. Shrink the patch so every upward ray from it escapes. To see this, use a graph cylinder around the maximizing point. Points in a smaller projected disk meet this graph at heights arbitrarily close to the maximum. The segment between the graph and the maximum stays in the cylinder, hence in the exterior once above the graph; heights beyond the maximum miss the whole obstacle.

The inner normal derivative cannot vanish on this entire open patch. If it did, both Dirichlet and Neumann data would vanish. Extending the exterior field by zero into the obstacle locally gives a distributional Helmholtz solution across the patch by Green's formula. Interior elliptic regularity and unique continuation make it zero in an exterior neighborhood and then throughout the connected exterior. The unit incident wave and the decaying scattered correction exclude that conclusion. Choose \(p\) in the patch with \(\partial_\nu u(p)\ne0\). Since all tangential derivatives vanish at the boundary,
\[
u(p+te)=t(\nu(p)\cdot e)\,\partial_\nu u(p)+o(t)\qquad(t\downarrow0).
\]
Thus the ray is zero-free near its initial point. At its far end \(|u(p+te)|\to1\). On \(0<t<\infty\) the restriction is real analytic with values in \(\mathbb C\). Its zeros are isolated, stay in a compact subinterval, and have finite order. [Interior analyticity and the total-field limit, Alessandrini–Rondi](https://arxiv.org/abs/math/0307004)

## Counting boundaries at a single zero

Every admissible outer obstacle contains \(p\), so its boundary meets the ray at a positive parameter. Rellich and exterior continuity give \(u=0\) on that entire boundary. The outer boundary is real analytic even at singular points of the nodal set, by the smooth-graph theorem applied to \((\operatorname{Re}u)^2+(\operatorname{Im}u)^2\). [Outer boundary derivation](analytic-boundary.md) · [Lebl, Theorem 2.1](https://arxiv.org/pdf/0710.3801#page=4)

Fix \(t\in Z\) and \(q=p+te\). At least one of \(v=\operatorname{Re}u,\operatorname{Im}u\) has order exactly \(m_t\) along the ray. Consider any finite collection of distinct candidate boundary germs at \(q\), with analytic defining functions \(f_1,\dots,f_N\) having nonzero gradients. In the local ring of real analytic germs each \((f_j)\) is prime. Indeed analytic coordinates with last coordinate \(f_j\) identify the quotient with the integral domain of convergent power series in two real variables. A germ vanishing on the graph is divisible by \(f_j\), as one sees by expanding in this last coordinate. Distinct graph germs give nonassociate prime factors. Since \(v\) vanishes on each graph, \(v=(\prod_{j=1}^N f_j)h\) for an analytic germ \(h\). This follows by successive prime divisibility and does not require factorizing an arbitrary analytic germ.

Restrict the identity to the ray. Each factor vanishes at \(t\), and no restricted factor can vanish identically near \(t\), since the restricted product has finite order. Additivity of orders gives \(N\le m_t\). This argument allows tangencies, singular zeros and several outer boundaries meeting the same ray point.

Two compact connected embedded analytic boundaries that coincide as germs coincide globally. To check closedness of the coincidence locus, take a limit of common patches on either surface. Compactness gives a limit point on both, and the tangent planes agree by continuity. Their local analytic graphs over that plane agree on a nonempty open set in a common chart, hence throughout a smaller connected chart. The locus is also open, so connectedness makes it the entire surface. A compact connected embedded boundary determines its bounded obstacle by separation. Thus there are at most \(m_t\) eligible outer obstacles through this ray point. Taking the union over the finite set \(Z\) proves the bound.

## What is verified

[EscapeRay](../InverseScattering/EscapeRay.lean) checks the path crossing and the necessary zero on every ray from the inner closure for matching physical far fields. It also proves finiteness of positive zeros from the transverse one-sided derivative and an analytic ray trace, deriving nonvanishing at the far end from the physical scattered-wave expansion. [EquatorialCandidates](../InverseScattering/EquatorialCandidates.lean) verifies finite analytic zero sets with nonvanishing at the endpoints. [RayMultiplicity](../InverseScattering/RayMultiplicity.lean) verifies the order bound after restriction of analytic factors to the line. Visible-patch selection, analytic divisibility of the hypersurface germs and their global identification are the geometric parts of the proof above. The bound supplies no universal zero-free ray. Under axial and mirror symmetry the equatorial Green identities give additional tests at the candidate surfaces. [Equatorial tests](equatorial-tests.md)
