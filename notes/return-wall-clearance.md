# A return-area bound at positive distance from the comparison wall

Let \(C\) be a bounded smooth sound-soft obstacle in \(\mathbb R^3\) with connected exterior \(X_C\). Write \(U=e^{ikd\cdot x}+s_C\) for its physical total field at \(k>0\), with unit incident direction \(d\), and let \(g=\partial_{\nu_C}U\) for the obstacle-outward normal. Suppose \(G\ge\|g\|_{L^1(\partial C)}\). No shape assumption is needed for the following real-space bound:
\[
 |U(x)|\le M_0:=e^{kR}\left(\frac{16}{3\pi}+\frac{2G}{\pi^2R}\right)\quad(x\in X_C),
             \qquad R=1/k .
 \tag{1}
\]
One may instead use the smaller \(M^\sharp=e^{kR}(1+4G/(3\pi^2R))\).

Assume further that \(B_{h_0}(b)\subset C\) is a ball of weak star centers: each of its points joins every point of \(\overline C\) by a segment in \(\overline C\). Let \(H>0\) satisfy \(|q-b|\le2H\) on \(\partial C\), and put
\[
 R_*=\min(2H,1/k),\qquad \eta=\frac{h_0}{16H},\qquad
 \mu=-\frac{\log(1-5\eta^2)}{\log4}.
\]
For every exterior point with \(s=\operatorname{dist}(x,\partial C)\le R_*\),
\[
                        |U(x)|\le
 e^{kR_*}M_0(4s/R_*)^\mu .                                                \tag{2}
\]
This uses no curvature or higher derivative bound for the comparison. A stronger exponent results on replacing \(1-5\eta^2\) by \(1-(80/9)\eta^2\).

## Subharmonic zero extension and the global bound

Extend \(U\) continuously by zero through the obstacle, writing \(U^0\) for this function. On \(X_C\times\mathbb R\) the real and imaginary parts of \(e^{kt}U\) are harmonic because \((\Delta_x+k^2)U=0\). Its modulus is subharmonic there. Thus
\[
                          W(x,t)=e^{kt}|U^0(x)|
\]
is subharmonic on all four-dimensional real space. One direct pasting proof tests on a ball: the harmonic extension of the nonnegative boundary values of \(W\) on the ball is nonnegative inside. On each exterior part of the ball its boundary values dominate \(W\), including at the physical wall where \(W=0\). The maximum principle applies there, and on the zero-extended part the domination is immediate. At the center this is the submean inequality.

The physical sound-soft representation is \(U=e^{ikd\cdot x}-S_k g\) on \(X_C\). In this convention the radiating kernel is \(e^{ik|x-y|}/(4\pi|x-y|)\). Extending the total by zero and subtracting the entire incident wave gives distributional Helmholtz source \(g\,dS\); the outgoing kernel has source \(-\delta\). The representation follows by uniqueness for an entire outgoing homogeneous solution. In particular the pointwise upper bound \(1+\int_{\partial C}|g(y)|/(4\pi|x-y|)\,dS_y\) also dominates the zero extension inside \(C\). For every real \(y,x\) and \(s>0\),
\[
 \int_{B_s^3(x)} |z-y|^{-1}\,dz\le 2\pi s^2.
\]
To see this, use layer cake: the intersection of the integration ball with any distance sublevel ball around \(y\) has volume at most the smaller of the two volumes, attained for concentric balls. The resulting radial integral in the centered case is \(4\pi\int_0^s r\,dr\).

At \((x,0)\), bound the integral over the four-ball of radius \(R\) by that over \([-R,R]\times B_R^3(x)\), with \(e^{kt}\le e^{kR}\). Divide by its actual volume \(\pi^2R^4/2\). The incident term yields \(e^{kR}16/(3\pi)\) and the scattered majorant yields \(e^{kR}2G/(\pi^2R)\), giving (1). Alternatively use the actual three-ball slices of radii \(\sqrt{R^2-t^2}\) in the four-ball. The incident term now integrates to at most \(e^{kR}\) times the four-ball volume, and the integration of the scattered term uses \(\int_{-R}^R(R^2-t^2)\,dt=4R^3/3\). This gives \(M^\sharp\).

## Uniform decay toward the wall

The bounds on the wall and boundedness of \(C\) imply \(\overline C\subseteq\overline B_{2H}(b)\), so \(h_0\le2H\) and \(0<\eta\le1/8\). For \(q\in\partial C\) and \(0<r\le R_*\), set
\[
       q'=(1-\alpha)q+\alpha b,\qquad \alpha=\frac{r}{16H}.
\]
Convex combinations of \(q\) with the ball of star centers give the open ball \(B_{\eta r}^3(q')\subset\overline C\). This open ball lies in \(C=\operatorname{int}\overline C\). Thus the four-ball \(B_{\eta r}^4((q',0))\) is a zero ball for \(W\), including its boundary by continuity. The center displacement is at most \(r/8\). The outer four-ball about \((q',0)\) of radius \(7r/8\) is contained in the ball of radius \(r\) about \((q,0)\), and \(B_{r/4}^4((q,0))\) lies within distance \(3r/8\) of \((q',0)\).

Write \(S_q(r)=\sup_{\overline B_r^4((q,0))}W\). In the concentric annulus with interior radius \(\eta r\) and exterior radius \(7r/8\), the harmonic radial barrier with boundary values zero and one is
\[
 H_r(\ell)=\frac{\eta^{-2}-(r/\ell)^2}{\eta^{-2}-64/49},
 \qquad \ell=|(x,t)-(q',0)|.
\]
The radial harmonic function of degree \(-2\) in four dimensions gives this formula. Comparing with \(S_q(r)H_r\) on the annulus yields
\[
 S_q(r/4)\le
 \left(1-\frac{64/9-64/49}{\eta^{-2}-64/49}\right)S_q(r)
 \le(1-5\eta^2)S_q(r).
\]
The first comparison also holds on the interior zero ball. The stronger version uses \(\alpha=r/(8H)\), so the center displacement is at most \(r/4\), the zero radius is \(2\eta r\), the outer radius is \(3r/4\) and the upper bound on the target distance is \(r/2\). The ratio for the same radial barrier is \(1-(4-16/9)/((2\eta)^{-2}-16/9)\le1-(80/9)\eta^2\).

At the starting radius \(R_*\) equation (1) bounds \(S_q(R_*)\le e^{kR_*}M_0\). Take a nearest physical wall point \(q\) to \(x\), and choose the integer \(j\ge0\) so \(R_*/4^{j+1}<s\le R_*/4^j\). The point \((x,0)\) lies in the latter closed ball. Iterating the contraction \(j\) times gives (2) since \(4^{-j}\le4s/R_*\). Zero wall values extend the result to \(s=0\).

## The portion of the return at positive clearance

Let \(F\subset X_C\) be any measurable subset of a smooth observation surface with \(\mathcal H^2(F)\le A_*\), \(A_*>0\). Suppose one real phase \(v=\operatorname{Re}(\xi U)\), \(|\xi|=1\), obeys \(\int_F |v|\,dS\ge c_{\rm tr}>0\). Set
\[
 d_*=\frac{R_*}{4}
       \min\left(1,\frac{c_{\rm tr}}{2A_*e^{kR_*}M_0}\right)^{1/\mu}.
\]
Then \(d_*>0\) and
\[
 \mathcal H^2\{x\in F:\operatorname{dist}(x,\partial C)\ge d_*\}
               \ \ge\ \frac{c_{\rm tr}}{2M_0}.                           \tag{3}
\]
In fact (2) bounds \(|v|\) by \(c_{\rm tr}/(2A_*)\) on the nearer portion. Its integral is at most \(c_{\rm tr}/2\). The remaining portion has integral at least that amount, and (1) gives (3). In particular at least one point of \(F\) has an open ball of radius \(d_*\) disjoint from \(\overline C\). This is a necessary clearance for the actual return set, not only a bound on its total area.

For the axis-avoiding strictly star-shaped outer-quartic comparisons at \(c=1,k=6\), the [fixed visible cap](quartic-visible-return.md#a-numerical-geometric-threshold-at-c1) gives \(A_*=23\pi/36\), and \(H=1+\sqrt2\) suffices for the star-centered radii by \(\overline C\subset D\subset B_H(0)\). A uniform positive support margin \(h_0\) around a center supplies a ball of weak star centers of radius \(h_0\). Indeed replacing the center by a point at distance less than \(h_0\) preserves positivity of every wall support product, so the new point is interior (by a nearest-wall test if it were exterior) and every radial wall crossing is outward. The [physical trace bound with explicit constants](quartic-poisson-trace-constants.md) supplies \(c_{\rm tr}\) from its observation inputs, and the [physical Neumann-mass estimate](return-free-axial-cone.md) supplies \(G\) under the support margin. Substituting these in (3) puts a positive area of the actual nonzero return on the prescribed south cap at positive clearance from the unknown comparison wall. The estimate does not require a prior lower bound on that clearance. For small \(h_0/H\), the resulting scale is small because \(\mu\) is of order \((h_0/H)^2\).

Native Danus [fact 3675cc36ca19f660](../experiments/danus/single-wave-uniqueness/return-wall-clearance-review/3675cc36ca19f660.md) verifies the general amplitude, wall-decay and positive-clearance area estimates. The [receipt](../experiments/danus/single-wave-uniqueness/return-wall-clearance-review/receipt.json) records the signed review.
