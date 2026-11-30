# Excluding a matching trace from the inner equatorial section

Let the outer smooth body of revolution have a real analytic equatorial arc as in the [cylinder theorem](axial-cylinder-escape.md). With equatorial plane \(z=c\), its complex meridian contains \((t(h),c-i\tau(h))\) from the real equator, with \(t>0,\ \tau\ge0,\ \tau(0)=0,\ \tau\to\infty\) and
\[
              \delta=\inf_{h\ge0}(t(h)-\tau(h))>0 .
\]
The path has a locally holomorphic parameter throughout its finite part. Both obstacles have connected exteriors and \(\overline D_i\subset D_o\). If the slice \(\overline D_i\cap\{z=c\}\) lies in the open disk of transverse radius \(\delta\), then the full far fields differ at **every positive real wavenumber for every single incident plane wave**. An empty slice satisfies the condition. There is no bound on the inner radii off the equatorial plane besides strict enclosure. At any shell multiplicity this excludes membership of the actual outer Neumann trace in the shell trace space. If the inner wall is analytic, the closed equatorial disk of radius \(\delta\) suffices.

## Branches on the physical layer

Choose real orthonormal transverse vectors \(e,e'\) and unit axial vector \(d_0\). The complex outer point is
\[
 X=t\cosh\eta\,e + it\sinh\eta\,e'+(c\pm i\tau)d_0 .
\]
For real \(y\in\partial D_i\) write \(q_y=(X-y)\cdot(X-y)\) bilinearly, and let \(R\) bound all inner radii. Compactness gives \(\epsilon>0\) and \(r<\delta\) such that \(|z_y-c|<\epsilon\) implies \(|y_\perp|\le r\). At \(\eta=0\) in this slab,
\[
 \operatorname{Re}q_y\ge(t-r)^2-\tau^2
            \ge(\delta-r)(1-r/\delta)t .
\]
Turning on a small imaginary azimuth changes this real part by at most \(2tR(\cosh\eta-1)\). Thus the slab retains \(\operatorname{Re}q_y\ge c_1t\), for a fixed \(c_1>0\).

At \(|z_y-c|\ge\epsilon\) with \(\tau\ge t/2\), one has
\[
 |\operatorname{Im}q_y|
     \ge 2\tau\epsilon-2tR|\sinh\eta|\ge \tau\epsilon
\]
if \(4R|\sinh\eta|\le\epsilon\). At \(\tau<t/2\) one has \(\operatorname{Re}q_y\ge 3t^2/4-2tR\cosh\eta\), positive and comparable to \(t^2\) for large \(t\). On the finite initial part use compactness. At zero azimuth \(q_y\) is off the negative real slit for every source: away from the slab with \(\tau>0\) its imaginary part is nonzero; at \(\tau=0\) it is strictly positive since an equatorial source would have radius less than \(\delta\le t\). The same holds for all sufficiently small absolute azimuths on the full compact initial part. These estimates provide one small azimuth interval on which the layer with the real physical inner density continues along the entire path. The initial wall identity follows from the real two-parameter patch by the identity theorem, first in azimuth and then in the meridian. [Analytic continuation of a physical layer](complex-escape.md)

On the tail \(|\sqrt{q_y}|\gtrsim\sqrt t\) uniformly by the same cases. When \(\tau\ge t/2\), \(\operatorname{Re}q_y\ge-2tR\cosh\eta\), and \(|\operatorname{Im}q_y|\le Ct\). The square-root identity
\[
 |\operatorname{Im}\sqrt{q}|^2
       \le \max(0,-\operatorname{Re}q)+|\operatorname{Im}q|/2
\]
gives \(O(t)\) for the square, as it does on the positive-real-part tail. At \(\eta=0\) this improves to \(O(\tau)\), since the imaginary part is then at most \(C\tau\) and the negative real part only needs the \(Ct\) bound when \(t\le2\tau\). For axial incidence choose the axial sign so the incident modulus is \(e^{k\tau}\). The inner scattered layer is bounded by \(C t^{-1/2}\exp(Ck\sqrt{\tau})\). For any nonzero transverse component of the incidence, take \(e'\) parallel to that component and choose the signs so the incident modulus is at least \(\exp(kt|d_\perp|\sinh|\eta|)\) at a fixed small nonzero \(\eta\). The layer grows at most as \(C t^{-1/2}\exp(Ck\sqrt{t})\). Matching would require exact cancellation on the tail in either case. No bound on the physical density uniform in \(k\) is used.

For a real analytic inner wall the zero-Dirichlet solution extends through a collar by analytic boundary regularity. Use a sufficiently close smooth inward offset, keeping the total field's analytic continuation between the surfaces. Its compact closure is in \(D_i\); all its equatorial sources have radius strictly below \(\delta\) even if the original closed slice reaches \(\delta\), since an interior point at that radius has nearby equatorial interior points at larger radii. Green representation on the offset now uses both a single and a double layer for the continued scattered field. Derivatives of the kernel have the additional factors bounded by \(C(1+t)(|q_y|^{-1}+|q_y|^{-3/2})\). For \(\tau\ge t/2\) this is bounded on the tail; for \(\tau<t/2\), \(|q_y|\gtrsim t^2\). The same contradiction follows. [Morrey, elliptic analyticity at an analytic boundary, §6.6](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf#page=135) · [Exterior Green representation](https://library.slmath.org/books/Book47/files/colton.pdf#page=5)

## Exact slice threshold for a quadratic outer radial graph

If \(R_o(\mu)=A-B\mu^2,\ 0<B<A,\ \mu=z/|x|\), use \(\mu=-ih\). Then \(t=(A+Bh^2)\sqrt{1+h^2}\) and \(\tau=(A+Bh^2)h\). In \(s=\sqrt{1+h^2}+h\ge1\),
\[
 t-\tau=g(s)=\frac B4(s+(4A/B-2)s^{-1}+s^{-3}).
\]
Put \(v=4A/B-2\) and \(s_*=\sqrt{(v+\sqrt{v^2+12})/2}>1\). The derivative changes from negative to positive at \(s_*\), by the sign of \(s^4-vs^2-3\). The exact threshold for this path is
\[
              \delta=g(s_*)=(B/2)(s_*-s_*^{-3}).
\]
For example \(A=2,\ B=1\) gives \(\delta>6/5\): writing \(u=s_*^2=3+2\sqrt3\), the claim is \((u^2-1)^2>(144/25)u^3\), which reduces using \(u^2=6u+3\) to \(25(240u+112)>144(39u+18)\). Thus any strictly enclosed smooth comparison whose equatorial slice has radius at most \(6/5\) is distinguished at every fixed \(k>0\), even if it bulges farther than \(6/5\) above and below the plane. The [Lean bounds and exact minimum](../InverseScattering/EquatorialSectionEscape.lean) formalize the three source regimes and the optimization. The original [transverse cylinder bound](axial-cylinder-escape.md) also gives a separate impossibility for sources carried on a narrow complex strip. [Perturbing an outer wall while retaining its equatorial jets](equatorial-pole-perturbation.md)
