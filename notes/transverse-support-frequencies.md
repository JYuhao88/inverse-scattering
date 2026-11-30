# A transverse support patch leaves finitely many frequencies and directions

Let \(D\Subset O\) be two bounded smooth sound-soft obstacles in three dimensions with connected exteriors. Write \(u_{k,d}=e^{ikd\cdot x}+u^s_{k,d}\) for the physical inner total field and \(g_{k,d}=\partial_\nu u_{k,d}|_{\partial D}\). Suppose, uniformly in \(d\in S^2\), its density is polynomially bounded, \(\|g_{k,d}\|_{L^1}\le C(1+k)^P\) for \(k\ge1\). This hypothesis holds, in particular, for every smooth strictly star-shaped inner obstacle. No curvature, symmetry, star shape or high-frequency forward bound for the **outer** obstacle is required.

**Only finitely many pairs \((k,d)\in(0,\infty)\times S^2\) can give equal full complex far fields.** If \(K_*\) is the high-frequency threshold obtained below, their number is at most the number of Dirichlet eigenvalues of the shell below \(K_*^2\), counted with multiplicity. In the axisymmetric mirror problem only the two axial directions can survive rotation and the fixed-frequency dimension bound. The theorem does not remove every exceptional shell eigenvalue.

## The exact test at a transverse support point

First fix \(d\), choose a unit \(n\perp d\), and maximize \(n\cdot p\) on \(\overline O\). Then \(p\in\partial O\), its outward normal is \(n\), and
\[
                 \delta=n\cdot p-\max_{y\in\overline D}n\cdot y>0
\]
by strict enclosure and compactness. The incident direction \(d\) lies in the tangent plane at \(p\). For every source point \(y\in\partial D\) write \(w=(p-y)/|p-y|\). If \(L=\max_{y\in\partial D}|p-y|\), then \(n\cdot w\ge\delta/L\), and hence
\[
       d\cdot(w-d)=-\tfrac12|w-d|^2\le-\tfrac12(\delta/L)^2 .
\]
Choose outer surface coordinates \(X(t,b)\) with \(X(0,0)=p\), \(\partial_tX(0,0)=d\). By compactness, the phase
\[
                 \Phi_y(t,b)=|X(t,b)-y|-d\cdot X(t,b)
\]
has \(\partial_t\Phi_y\le-\gamma<0\) on the entire support of a nonnegative smooth test \(\chi(t,b)\) of compact support and integral one in these coordinates. The same bound, after a small reduction of \(\gamma\), holds for incident directions near \(d\) with the *same* surface chart and test. A smooth area Jacobian can equivalently be included in the test. [Geometric derivative bound in Lean](../InverseScattering/TransverseSupportGap.lean)

At a match, \(u_{k,d}=0\) on this patch by Rellich and continuation. The sound-soft layer formula gives, after removing the incident phase and integrating,
\[
 1=\frac{1}{4\pi}\int_{\partial D}g_{k,d}(y)
           \int \frac{\chi(t,b)}{|X(t,b)-y|}e^{ik\Phi_y(t,b)}\,dt\,db\,dS_y .
\]
The density convention here uses the outward normal of \(D\) and \(u^s=-S_k g\). All kernels are smooth on the product of this compact patch with the inner wall. Integrate by parts in \(t\) inside the inner integral, using \(\partial_t e^{ik\Phi_y}=ik\partial_t\Phi_y e^{ik\Phi_y}\). At each step the new amplitude is minus the \(t\)-derivative of the old amplitude divided by \(\partial_t\Phi_y\), i.e. \(-\partial_t(a/\partial_t\Phi_y)\). Its support remains in the same compact patch. For every fixed integer \(N\ge0\) the resulting amplitude has a uniform \(L^1(dt\,db)\) bound, independently of \(y\) and of the direction in the chosen neighborhood. There is no derivative of \(g_{k,d}\). Finitely many direction neighborhoods cover \(S^2\). Thus for constants \(C_N(D,O)>0\), a match at any direction requires
\[
              1\le C_N(D,O)\, k^{-N}\,\|g_{k,d}\|_{L^1(\partial D)}.
\]
One can use a single meridian at a transverse support point to obtain a [first-order test with explicit constants](transverse-support-quantitative.md). Lean verifies the interval integration by parts for a nonstationary phase, including its iteration to arbitrary order. [Oscillatory integral proof](../InverseScattering/TransverseOscillatoryIntegral.lean) [Colton–Kress, sound-soft representation (2.20)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

Choosing \(N>P\) excludes all \(k\ge K_*\) simultaneously in direction. The physical density bound for a strictly star-shaped \(D\) follows from the coercive star-combined equation. Its right-hand side on a plane wave is polynomial in \(k\), and its coercivity constant is bounded below by the positive star-support constant. Cauchy–Schwarz gives the required \(L^1\) bound. In fact the explicit right-hand side is \(O(1+k)\) for fixed geometry. [Spence–Chandler-Wilde–Graham–Smyshlyaev, star-combined equation](https://people.bath.ac.uk/eas25/papers/scom.pdf)

## From the high-frequency cutoff to finite single-wave data

At every match, \(u_{k,d}\) restricts to a nonzero Dirichlet eigenfunction at \(k^2\) on the shell. Its Dirichlet Laplacian has compact resolvent, so only finitely many eigenvalues lie below the threshold. At fixed \(k\) distinct matching unit directions give complex linearly independent restrictions. Indeed a dependence extends by unique continuation to the entire connected inner exterior. The corresponding sum of incident plane waves would be \(O(1/|x|)\) at infinity. Choose a ray \(x=r v\) for which all \(d_j\cdot v\) are distinct. The mean squared modulus of the incident sum on \([R,2R]\) tends to the sum of the squared coefficient moduli by direct integration of the off-diagonal exponentials. The radiating bound forces that limit to be zero. This gives the asserted count. Lean also proves the independence of distinct phases by translated differences and the dimension bound summed over the finite spectrum. [Exceptional measurements](../InverseScattering/ExceptionalMeasurements.lean) Rotation of any nonaxial direction about a common symmetry axis would yield infinitely many matching incidences at the same frequency. [Shell reduction](shell-matching.md) · [Schiffer's fixed-frequency independence argument](history.md)

## Stability and limits

At a fixed *separated* reference pair the same charts, amplitude bounds and finite direction cover work on a neighborhood of the smooth pair. The star support has a fixed positive lower bound for nearby inner obstacles, and the uniformly bounded surface areas and chart seminorms control their polynomial density bounds. Their high-frequency cutoff is consequently common. A lower cutoff follows by containment in a fixed ball and the first Dirichlet eigenvalue of that ball. Joint shape, direction and frequency continuity now shows that a convergent sequence of matching pairs and directions with strictly nested limit and strictly star-shaped limiting inner wall has a subsequence with a positive finite limiting frequency and a matching limit. In particular the set of strict pairs admitting any match is relatively closed in this shape class. This assertion uses a positive separation at the limiting pair. When the two limiting walls coincide, the transverse support margin can collapse. The [smooth diagonal argument](smooth-nested-diagonal.md) uses a different near-wall estimate there. [Far-field shape continuity, Dalla Riva–Luzzini–Musolino, Theorem 4.5](https://arxiv.org/pdf/2110.05393#page=12)

For any fixed smooth inner obstacle, even with trapping, an unbounded sequence of matching frequencies for this fixed outer wall would require physical normal densities growing faster than every fixed power along that sequence. Bounds on the cutoff resolvent away from a set of arbitrarily small measure likewise give a polynomial density bound there: remove the incident field by a spatial cutoff, apply the compact resolvent estimate to the resulting compact commutator source, then use local Dirichlet regularity and the normal trace estimate. This is an obstruction in terms of the *inner* resolvent; these estimates need not cover the individual eigenfrequencies of the shell. [Lafontaine–Spence–Wunsch, Theorem 1.1](https://sites.math.northwestern.edu/~jwunsch/lsw1.pdf)

With an analytic subpatch obtained from any one match, a Gaussian rectangle test improves the required growth to at least \(C e^{ck}/k\) for every sufficiently high match, uniformly in direction. The same finite count follows whenever the physical inner trace is uniformly subexponential. [Proof of the exponential obstruction](transverse-support-exponential.md)

Even for a trapping inner body there is a polynomially bounded equivalent volume source in a distant fixed annulus. An outer support patch beyond that source gives high-frequency exclusion. Testing convex enclosures without fixed shape charts also gives an all-frequency size bound in the mirror problem. [Distant-source argument](trapping-exterior-support.md) · [Convex section estimate](convex-enclosure-diameter.md)
