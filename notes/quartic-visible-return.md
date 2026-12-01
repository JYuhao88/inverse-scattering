# The visible return cap of a star-shaped quartic comparison

Let \(D,I\) be the outer and inner quartic solids at \(c>0\), with walls \(r^2+z-c=r\) and \(r^2+z-c=-r\), respectively, where \(r=|x|\) and \(z=x_3\). Fix \(k>0\), one axial incident direction \(d=\pm e_3\), and assume \(\lambda_2(I)>k^2\) with full Dirichlet multiplicities. Let \(C\) be a bounded connected smooth sound-soft domain with connected exterior and \(\overline C\subset D\). Suppose its full complex far field equals that of \(D\) at this wave, \(\partial C\) avoids the nonnegative axis, and \(\overline C\) has a weak star center. This means a point \(b\in\overline C\) with \([b,x]\subseteq\overline C\) for all \(x\in\overline C\).

By the [toroidal intrusion theorem](quartic-toroidal-intrusion.md), \(C\) is rotational and each weak star center has height \(-h\) with
\[
                       \sqrt c<h<h_D,\qquad h_D=1+\sqrt{1+c}.
\]
Its half-turn average \(b_h=-he_3\) is an axial weak star center at the same height, and the upper bound follows from strict containment in \(D\). Let \(W\) be the component of \(I\setminus\overline C\) adjoining the north pole of \(I\), \(X_C=\mathbb R^3\setminus\overline C\), and \(U\) the physical comparison total. The nonzero return portion is
\[
 F=\{p\in\partial W\cap\partial I\cap X_C: U(p)\ne0\}.
\]
For **each** such center height \(h\), the whole of \(F\) lies in the strictly visible front cap
\[
 \mathcal F_h=\{p\in\partial I:\nu_I(p)\cdot(p-b_h)<0\}.
 \tag{1}
\]
Moreover \(\mathcal F_h\cap C\) contains a nonempty relatively open patch. Thus \(|F|<|\mathcal F_h|\), where these bars denote surface area.

## Ray projection of an intrusion

The inner solid is \(\{r^2+r+z<c\}\), a strictly convex smooth domain. As \(b_h\) lies below \(I\), each ray from \(b_h\) meeting \(I\) does so in an open interval \((t_-,t_+)\) of positive ray parameters. Its first wall point lies in \(\mathcal F_h\): a tangent ray would lie in a support plane and miss the open convex body. Conversely a negative normal product gives entry into \(I\), and convexity makes it the first wall point on that ray. The radial map between this cap and the open set of directions meeting \(I\) is a homeomorphism, with entry time continuous by transversality.

If \(x\in C\), its segment toward a weak center lies in \(C\) except possibly at the center itself. Indeed interpolating a small open ball about \(x\) with \(b_h\) makes each intervening point interior to \(\overline C\), whose interior is \(C\). Thus along any ray the intersection with \(C\cap I\) is empty or one open interval starting at \(t_-\), and is nonempty exactly when the front point is in \(C\). Every component \(J\) of \(C\cap I\) therefore projects onto one connected component of \(\mathcal F_h\cap C\), with the front projection contained in \(\overline J\). To see the component statement, first project onto ray directions. This is an open map on the open \(C\cap I\) by polar coordinates about \(b_h\), and its fibers are connected intervals. Over a connected component of the direction image, a separation of the inverse image would give a separation of the base, since a connected fiber meets at most one side. The cap-to-direction homeomorphism proves the assertion.

## The same chamber forces (1) at every nonzero return

The signed [north transfer](../experiments/danus/single-wave-uniqueness/quartic-inner-wall-transfer-review/44da4a40bd3ba0e6.md) gives a nodal cap at the north pole and a transverse off-axis first contact with \(\overline C\), if there is contact. The [same-chamber spectral argument and crosscut](quartic-toroidal-intrusion.md#two-exterior-endpoints-and-an-intervening-intrusion) give a nonzero return and show that it lies outside the first exterior interval on the curved half-meridian from north to south. In fact the whole first free interval is nodal by real analyticity and the transferred zero. Choose any off-axis \(p_L\in F\) in the half-meridian, which suffices by rotation. It occurs strictly after the first contact, since it is itself outside \(\overline C\). Transversality enters open \(C\) immediately after that first contact. Choose \(p_M\in\partial I\cap C\) strictly between the first contact and \(p_L\), and an off-axis \(p_N\) strictly before the first contact in the northern free interval. Both \(p_N,p_L\) adjoin the same \(W\).

To construct the crosscut, take short inward segments from the two exterior wall points into \(W\). Join their interior endpoints by a path in \(W\), then project to the closed half-meridian using \((\rho,z)=(|x_\perp|,x_3)\). The projected path lies in \(W\) viewed in the meridian plane by rotation invariance. Its compact image has positive clearance from the complement of \(W\), so a small shift in the positive \(\rho\) direction, with short joining segments at its two off-axis endpoints, gives a path entirely in \(\rho>0\). Replace this path by a polygonal path in the open positive-radius meridian of \(W\). Adjoin the two original inward segments and erase loops in the finite graph obtained by subdividing at intersections. The simple crosscut obtained this way meets the wall only at its ends.

The crosscut and the curved boundary arc through \(p_M\) bound a Jordan lobe inside the right half-meridian of \(I\). Indeed the Jordan curve lies in the closed convex half-meridian, and points outside that closed set can escape to infinity without touching the curve. Both arcs lie a positive distance from the axis, since their endpoints are off-axis and the curved arc lies between rather than beyond them. Near \(p_M\) the lobe lies on the \(I\) side of the wall and contains nearby points of open \(C\). The component \(J\) of \(C\cap I\) adjoining \(p_M\) projects entirely into the lobe: its connected cylindrical projection misses the crosscut in \(W\) and the arc in \(\partial I\). Project an interior point of \(J\) along its ray from \(b_h\) to the entry wall point as above. That point belongs to \(\mathcal F_h\cap C\) and to \(\overline J\), so it lies on the curved arc of the Jordan lobe, strictly between the two endpoints because the endpoints are outside \(\overline C\). In particular some strictly visible wall point occurs strictly before the chosen \(p_L\). This reasoning applies to every off-axis return, with its own crosscut and intrusion component. The southern pole, if a return point, is strictly visible from \(b_h\) directly. The northern pole is nodal.

Along the curved half-meridian \(z=c-r-r^2\) and \(r\) strictly increases from \(\sqrt{1+c}-1\) to \(\sqrt c\). For \(p\in\partial I\) define
\[
 M_h(r)=\nabla(r^2+r+z-c)\cdot(p+h e_3)
        =c+r^2+h(2c+c/r-2r^2-3r).
 \tag{2}
\]
The sign is that of the product in (1). Its derivative along the increasing radius parameter is \(2r-h(c/r^2+4r+3)<0\), since \(r\le\sqrt c<h\). Hence visibility at the earlier entry point implies strict visibility at the chosen later return \(p_L\). Positive area of \(\mathcal F_h\cap C\) follows from openness of \(C\) and the existence of an entry point. This proves (1) and the strict area comparison.

## A fixed geometric cap and a quantitative center restriction

Whenever \(M_h(r)<0\), the coefficient of \(h\) in (2) is negative, so \(M_{h_D}(r)<0\). Therefore both a visible intrusion and the nonzero return must occur in the fixed cap \(\mathcal F_{h_D}\). For instance no such star-shaped match can occur if \(\partial W\cap\partial I\cap X_C\) has empty intersection with that cap, or if \(\partial I\cap C\) misses it. At \(c=1\) the entire fixed cap is strictly below \(z=-1/2\). At the radius with \(z=-1/2\), one has \(r^2+r=3/2\), \(r>4/5\), and \(h_D<5/2\). Formula (2) gives \(2rM_{h_D}=7r-3-h_D>0\); monotonicity then puts the cap strictly below that latitude.

Define \(\mathcal A(h)=|\mathcal F_h|\) for \(\sqrt c<h\le h_D\), and \(\mathcal A(\sqrt c)=0\). The function \(M_h(r)\) is strictly decreasing from positive at the northern pole to negative at the southern pole, the latter value being \(2c-2h\sqrt c\). Thus it has exactly one zero \(r_*(h)\). At this zero the coefficient of \(h\) in (2) is strictly negative. Continuity and strict monotonicity in \(r\) show that \(r_*(h)\) is continuous and strictly decreasing in \(h\); at the lower endpoint it tends to \(\sqrt c\), the unique zero of \(M_{\sqrt c}\). Consequently \(\mathcal A\) is continuous and strictly increasing on \([\sqrt c,h_D]\). For the area assertion the intermediate radius levels are circles of zero surface area, and each open interval of radii has positive surface area.

Suppose the comparison class has a uniform positive lower bound \(A_{\min}\) for \(|F|\). Such a bound is available from the [signed return-trace estimate](return-boundary-trace.md#common-observation-set-for-axis-avoiding-quartic-matches): one can take \(A_{\min}=[2c_V/(\sqrt{B_G^2+4c_V}+B_G)]^2\), with shared \(c_V>0\), \(B_G=\sqrt{L_I}G/(2\pi)\), and \(G\) a common upper bound for the physical Neumann \(L^1\) masses. If \(A_{\min}\ge\mathcal A(h_D)\), the class contains no matching candidate. Otherwise every weak star center has vertical distance from the inner south pole strictly larger than
\[
                         \mathcal A^{-1}(A_{\min})-\sqrt c>0,
\]
since \(A_{\min}\le |F|<\mathcal A(h)\). Also \(|\mathcal F_{h_D}\cap X_C|\ge A_{\min}\) is a necessary area test using the candidate geometry. The estimates here use nonzero comparison Dirichlet return; they do not identify the comparison normal derivative on \(\partial I\).

The native Danus cold review checked the arbitrary-return crosscut, both pole cases, and the inverse-area bound against the three signed predecessors. [Signed fact](../experiments/danus/signed-runs/quartic-visible-return/cb9f734c8dce2b32.md) · [Verification report](../experiments/danus/signed-runs/quartic-visible-return/verification.json) · [Receipt](../experiments/danus/signed-runs/quartic-visible-return/receipt.json)

## A numerical geometric threshold at \(c=1\)

At \(h_D=1+\sqrt2<49/20\), direct substitution gives
\[
 M_{h_D}(5/6)=61/36-(31/45)h_D>1/150 .
\]
The zero \(r_*(h)\) of \(M_h\) is therefore greater than \(5/6\) for every admissible center height \(-h\), including the limiting outer center in this calculation. Since \(z=1-r-r^2\) decreases, **every nonzero return point satisfies \(z<-19/36\)**.

On the returning cap \(r_*(h)<r\le1\), write \(\rho^2=r^2-z^2\). The revolution area is \(2\pi\sqrt{P(r)}\,dr\), where \(P=\rho^2(\rho'^2+z'^2)=4r^2-2r^3+2r\). The identity \((1+r)^2-P(r)=(1-r)^2(1+2r)\) gives
\[
  |F|<\mathcal A(h)\le\pi[4-(1+r_*(h))^2]<23\pi/36 .
\]
Thus a certified return-area lower bound \(A_{\min}\ge23\pi/36\) would exclude that class outright. Otherwise a hypothetical match requires \(q=\sqrt{4-A_{\min}/\pi}-1>r_*(h)>5/6\). Since \(M_h(q)<0\), the height magnitude of each weak center obeys
\[
           h>\frac{1+q^2}{2q^2+3q-2-1/q}.
\]
The denominator is positive since it increases on \(q>5/6\) from \(31/45\). These are explicit consequences of any positive lower bound valid for the chosen family. The physical lower bound has not been evaluated numerically for this benchmark.

The [Lean cap bounds](../InverseScattering/QuarticVisibleCap.lean) verify the visibility margin at five-sixths, the height there, the area-density polynomial, and the strict surface-area integral bound over the larger cap.
