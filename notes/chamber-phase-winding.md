# Phase winding in a bounded nonzero chamber

Let \(u=e^{ikd\cdot x}+u^s\) be the physical total field of a smooth bounded sound-soft obstacle \(D_i\) with connected exterior \(X_i\). Assume \(k>0\), \(d\) is a unit vector, and \(u^s=O(|x|^{-1})\) uniformly at infinity. A chamber is a connected component \(C\) of \(\{u\ne0\}\cap X_i\). For every bounded chamber there is a piecewise smooth loop \(\gamma\subset C\) with
\[
       \frac1{2\pi}\oint_\gamma
       \frac{\operatorname{Im}(\bar u\nabla u)}{|u|^2}\cdot dx
                \in\mathbb Z\setminus\{0\}.
       \tag{1}
\]
This condition works in three dimensions without meridional symmetry or a regular nodal boundary. It applies to the actual inner field before choosing any candidate outer wall. [Bounded chambers and physical quadratures](nodal-count.md)

## Energy identity with a bounded phase test

Write \(J=\operatorname{Im}(\bar u\nabla u)\). The real Helmholtz coefficient gives \(\nabla\cdot J=0\). If \(u/|u|\) has zero winding on every loop in \(C\), the covering \(\theta\mapsto e^{i\theta}\) gives a continuous real phase lift \(\theta\) on \(C\). The lift is smooth by local smooth branches of the argument and \(J=|u|^2\nabla\theta\) there.

A bounded chamber has continuous zero boundary values, including where it meets \(\partial D_i\), and \(\nabla u\in L^2(C)\). Take a smooth scalar cutoff \(\chi\) with \(0\le\chi\le1\), \(\chi(s)=0\) for \(s\le1\), and \(\chi(s)=1\) for \(s\ge2\). For \(\varepsilon>0\), \(\chi(|u|/\varepsilon)\arctan\theta\) has compact support in \(C\). This follows from boundedness of \(C\) and the continuous zero boundary trace, even with a singular nodal boundary. Testing the divergence equation gives
\[
 \int_C\chi(|u|/\varepsilon)\,
       \frac{|u|^2}{1+\theta^2}|\nabla\theta|^2
 =
 -\int_C (\arctan\theta)\,J\cdot\nabla\bigl(\chi(|u|/\varepsilon)\bigr).
\]
On the derivative support, \(\varepsilon\le |u|\le2\varepsilon\), and
\[
 \left|\int_C (\arctan\theta)\,J\cdot
                 \nabla\bigl(\chi(|u|/\varepsilon)\bigr)\right|
 \le \pi\|\chi'\|_\infty
       \int_{C\cap\{\varepsilon\le|u|\le2\varepsilon\}}|\nabla u|^2
 \longrightarrow0 .
\]
Here we used \(|J|\le|u|\,|\nabla u|\), \(|\nabla|u||\le|\nabla u|\), and dominated convergence. Fatou's lemma on the nonnegative main term gives \(\nabla\theta=0\) on \(C\). Thus a nontrivial real combination of \(\operatorname{Re}u,\operatorname{Im}u\) vanishes on \(C\). Unique continuation extends it to \(X_i\). Evaluating along the incident axis at recurrent phases \(0\) and \(\pi/2\) at infinity makes both real coefficients zero, a contradiction. This proves (1). The cutoff requires no bound on \(\theta\) near \(\partial C\).

## Consequences for escape and for matched walls

An accessible chamber meets an exterior collar with nonzero inner normal derivative. Such a collar has a short initial zero-free normal segment from the inner wall. If the chamber has trivial phase winding, including when it is simply connected or has trivial first integral homology, it must be unbounded by (1). It contains the unique far-zone nonzero region: outside a sufficiently large ball the total field has modulus bounded below by \(1/2\). Thus a path inside the chamber can be joined both to the initial normal segment and to a far-zone ray. This supplies the usual escape certificate against every strictly enclosing comparison. It remains possible that every accessible chamber of a particular inner field has winding. [Physical escape criterion](paired-meridian-escape.md)

Suppose a match gives a simply connected open shell \(\Omega\), as for two strictly nested positive radial graphs about a common center. For a common-center pair the radial-coordinate normalization gives a homeomorphism of the shell with \(S^2\times(0,1)\). Any chamber meeting a nonzero inner collar lies inside \(\Omega\) since the outer boundary is \(u=0\). It is therefore bounded. On \(\Omega\setminus\{u=0\}\) consider the projective phase
\[
                         P=\frac{u^2}{|u|^2}.
\]
At every zero where \(u=f^m A\) with real continuous \(f\), positive integral \(m\), and continuous complex \(A\ne0\), it extends as \(A^2/|A|^2\). In particular a smooth common nodal sheet with a nonzero transverse derivative has such a factorization with \(m=1\), by division along a transverse local coordinate. These local extensions agree on overlaps because the nonzero set is dense by unique continuation. If the projective phase extended continuously across all zeros in \(\Omega\), its winding on every loop would be zero by simple connectivity of \(\Omega\). On a chamber loop this winding is twice that of \(u/|u|\), contradicting (1). So **a matched simply connected shell must contain a zero at which the projective phase fails to extend**. Pure regular common nodal sheets throughout the shell are excluded. This condition concerns interior zeros, separately from the regularity of the two physical walls.

For the same reason, if the whole inner exterior is simply connected and all its zeros have continuously extendible projective phase, every chamber has trivial winding and hence the inner collar supplies an escape path. This includes inner obstacles given by a positive radial graph, subject to the stated condition on their actual zero sets. It imposes no convexity assumption on a proposed outer wall.

## Two standing fields on one chamber

For a mirror-symmetric obstacle and axial incidence, let \(E,O\) be its even and odd standing total fields. Let \(C\) be a bounded chamber of \(\{E\ne0\ \text{or}\ O\ne0\}\). Its boundary has zero values of both fields. If every circle-valued phase on \(C\) lifts, for example if \(C\) is simply connected, then
\[
                         \bigl\{[E(x):O(x)]\mathrel{|} x\in C\bigr\}=\mathbb{CP}^1 .
\]
Indeed a missing projective value makes some nontrivial complex linear combination \(w=\alpha E+\beta O\) zero-free on \(C\). Its real Helmholtz equation, zero boundary values, and lift of its phase give constant phase by the same cutoff test. That would impose a nontrivial real relation on the four standing quadratures, contrary to their exterior independence. Thus both a trivial covering topology and a strict restriction on the observed projective image of a bounded joint chamber cannot coexist. [Four real standing modes](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

## Limits of the winding test

Convexity of both walls cannot substitute for a condition on the phase inside the chamber. This can already be seen in a concentric geometry for a distributed Herglotz illumination. Take angular factor \((x_1+i x_2)/|x|\), an angular mode of degree one. For the inner ball of radius \(a>0\), use incident radial factor \(j_1(kr)\), choosing \(j_1(ka)\ne0\). Its physical Dirichlet total radial factor is proportional over \(\mathbb C\) to the real function
\[
                  y_1(ka)j_1(kr)-j_1(ka)y_1(kr).
\]
Indeed the outgoing correction is a multiple of \(h_1^{(1)}\) with the coefficient determined by canceling the incident trace at \(a\). The real radial function has a further zero \(b>a\) by its oscillatory asymptotic. Take the first such zero. The same total field outside \(b\) gives the physical solution for the ball of radius \(b\), with the same nonzero outgoing correction. In the first shell the zero axis is removed from the nonzero chamber and azimuthal loops have winding one. The shell itself is simply connected and the projective phase fails to extend at the axis. This is an exact example for a smooth angular density with a nonzero scattered field. It demonstrates that conservation and strict convexity of both walls permit the required winding. The single traveling atom adds the physical constraint still needed for an unconditional escape argument. [Spherical Herglotz channels](relative-factorization.md#an-exact-limit-of-the-range-argument)
