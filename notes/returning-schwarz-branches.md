# The far field detects a returning meridian's first fold

Consider a bounded smooth sound-soft body of revolution with connected exterior, common coordinates \((\rho,z)\), and equatorial mirror \(z=0\). Its outermost equatorial circle has radius \(E>0\) and a regular analytic wall germ with the exterior on the increasing-radius side. On the complex continuation of the physical germ set
\[
 z=-ih,\quad \rho=F(h)>0,\qquad x=F(h)-h,\quad y=F(h)+h .
\]
Assume that \(F\) is real analytic from a neighborhood of zero to all \(h\ge0\), with \(F(0)=E\), \(F'(0)=0\). Assume \(y'(h)>0\). Up to \(h=h_*\), let \(x'<0\), at \(h_*\) let \(x'=0, x''>0\), and after it let \(x'>0\) and \(x(h)\to+\infty\). Write \(\alpha=x(h_*)\) for the minimum and \(b=y(h_*)\) for its height. The minimum may have either sign.

**The complete complex far field of one axial plane wave at any prescribed positive wavenumber determines \(\alpha\) in this class.** At every sufficiently high fixed characteristic height \(Y\), start the continued physical total field from large real \(x\) and decrease \(x\) at \(y=Y\). Its first singular point on that path is \(x=\alpha\), where an odd power of \(\sqrt{x-\alpha}\) has a nonzero coefficient. This assertion also holds for the even standing incidence \(\cos(kz)\) obtained by reflection from that same axial measurement. It is a statement about exact data and analytic continuation. No stability under measurement error is asserted. For \(\alpha>0\) the singularity is also visible on the [continued real equatorial trace](real-fold-ring.md).

Millar studied how complex boundary Cauchy singularities of axisymmetric exterior Helmholtz problems lead to real singularities, including Green-function examples for spheres and spheroids. Here the outgoing plane-wave layer on the returning branch forces a nonzero singular coefficient, which is needed for the comparison of two obstacles. [Millar, SIAM Journal on Mathematical Analysis 10 (1979), 682–694](https://doi.org/10.1137/0510063)

## Continuing the actual field on a two-sheeted cover

Write \(v=\sqrt\rho\,u\) for the gauged total field. In the coordinates \(z=i(x-y)/2\), \(\rho=(x+y)/2\), put
\[
    Q(x,y)=-k^2/4-1/[4(x+y)^2],\qquad v_{xy}=Qv .
\]
For \(x,y>E\) the physical layer of the scattered field, added to the entire incident field, gives a holomorphic germ in a neighborhood of that real quadrant. The cut check uses only the outermost equatorial radius. At \(x_e>E\) sufficiently close to \(E\), the analytic extension across the real Dirichlet wall supplies the remaining short piece of the characteristic seed below \(E\). These agree near the physical equator. [Principal layer and physical seed](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

Put \(p=\operatorname{sgn}(h-h_*)\sqrt{x(h)-\alpha}\) and write \(p_e=\sqrt{x_e-\alpha}\). This is a regular real analytic parameter at the fold: factor \(x(h)-\alpha=(h-h_*)^2 B(h)\) with \(B(h_*)>0\). Away from it the derivative sign assumptions make the inverse regular. Use a short extension past \(h=0\) on the inward sheet to start at \(p=-p_e\). On the whole compact interval to \(+p_e\) the wall is one analytic graph \(y=S(p)\) with \(S'>0\). The gauged physical germ lifts to the equation
\[
 W_{py}=2p Q(\alpha+p^2,y)W,\qquad W(p,S(p))=0.
\]
On the left leg prescribe the actual physical value \(W(-p_e,y)=\phi(y)\). The curved-wall Goursat construction applies **through** \(p=0\), since its coefficient is analytic there. The explicit formula on a single step starting at \(p_j\), with seed \(\phi_j\), is
\[
 W(p,y)=\phi_j(y)-\phi_j(S(p))+
 \int_{p_j}^p\int_{S(p)}^y 2tQ(\alpha+t^2,l)W(t,l)\,dl\,dt .
\]
Straight segments in small complex rectangles and the ordered factorial estimate give a unique holomorphic solution. Given a finite upper height, partition the \(p\) interval finely enough that \(\alpha+t^2+S(p_j)>0\) on each step. This follows from compact positive clearance on the wall itself, and also works if \(\alpha<0\). Grow the next leg with the preceding solution. Local uniqueness identifies the first solution with the analytic Dirichlet germ, and over the connected seed overlap with the actual exterior layer. At the right leg, the zero is the continuation on the outgoing wall sheet. Increasing the upper height gives compatible germs. [Goursat construction](thick-lemniscate-goursat.md#a-goursat-continuation-with-data-on-a-curved-wall)

## Why the two sheets must differ

If \(W(p,y)=W(-p,y)\) on a neighborhood of the fold at some high height, analytic continuation yields equality in a thin symmetric neighborhood of the whole \(p\) segment at that high height. Enlarge the height above the entire wall segment if needed. Both solutions are available down to \(y=\max(S(p),S(-p))\) wherever the two heights are compared. The identity therefore continues down a connected vertical neighborhood near the right leg to its wall. Near \(+p_e\), equality as germs would place the returning zero curve on the principal physical sheet from \(-p_e\). From this point on, the actual outgoing wall path has both \(x\) and \(y\) greater than \(E\) and increasing. The identity theorem along the analytic wall would give zero **in the principal layer** on the full returning tail.

On that tail every physical source has squared distance \(q\) satisfying
\[
 \Re q\ge(x-r_b)(y-r_b)+z_b^2,\qquad |\Im q|\le 2h\sup_{\partial D}|z_b|.
\]
Here \(r_b\) and \(z_b\) are bounded real source coordinates. For large \(h\) the real part is bounded below by a positive multiple of \(xy\to\infty\). Thus \(|\Im\sqrt q|\le C h/\sqrt{xy}=o(h)\) on the principal branch, uniformly in the sources. Its outgoing layer is \(O((xy)^{-1/2}\exp(o(h)))\), while the incident value is \(e^{kh}\) or \(\cosh(kh)\). The total field cannot vanish there. This proves **nontrivial monodromy of the actual scattering solution**. Reflection in the equator covers the other axial direction.

For any one nonaxial direction the same proof works with the rotational average if \(y/x\) is bounded at infinity. Reflection chooses the growing sign of its axial component. The averaged incident value is \(e^{k|d_z|h}J_0(k|d_\perp|F(h))\). With bounded \(y/x\), \(|\Im\sqrt q|\) is bounded and the layer is \(O(1/F)\). If \(d_\perp\ne0\), one can follow a sequence of large \(F\) at which \(|J_0|\) is bounded below by a constant times \(F^{-1/2}\), using its real positive-argument asymptotic and the continuous, unbounded range of \(F\). [Bessel asymptotic](https://dlmf.nist.gov/10.17#E3)

## Recovering the first real singular coordinate

Near \(p=0\) at high \(y\), expand \(W=\sum_{m\ge0}a_m(y)p^m\). Evenness of \(Q(\alpha+p^2,y)=\sum_{r\ge0}q_r(y)p^{2r}\) and the lifted equation give
\[
 (2n+1)a'_{2n+1}=2\sum_{r=0}^{n-1} q_r a_{2n-1-2r}.
\]
At least one odd coefficient is a nonzero holomorphic germ by the previous contradiction. The first such coefficient is constant and nonzero along the connected height interval. Equivalently, starting at one height, vanishing of all the lower odd coefficients propagates by induction in this recurrence. Thus at every sufficiently high fixed \(Y\) the inward solution has a nonintegral half-power at \(x=\alpha\). It is regular at all \(x>\alpha\) along that horizontal path: for \(x\ge x_e\) use the principal quadrant, and for \(\alpha<x\le x_e\) use the inward Goursat branch. [Lean recurrence and propagation](../InverseScattering/FoldMonodromy.lean)

For two far-field matches, Rellich and unique continuation give equal fields in the unbounded common exterior. Their principal layers coincide throughout the common quadrant by the identity theorem from a real exterior meridian patch. At the same sufficiently high \(Y\), the analytic continuations along decreasing real \(x\) therefore agree up to the first of their fold coordinates. If the coordinates differed, one would provide a regular continuation across the other's established branch singularity. This proves the claimed determination even when one body does not enclose the other. For a strict enclosure the [shell gluing equivalence](shell-matching.md) excludes the prescribed normal trace at every eigenspace multiplicity.

For two returning walls sharing the measurement, if the two folds have both \(\alpha\) and \(b\) in common, equality on the inward sheet identifies the two lifted solutions at large heights. The identification reaches the point \((p,y)=(0,b)\) by the common connected vertical overlap, with an open neighborhood supplied by the two Goursat constructions. Their lifted zero curves have finite strictly positive slopes \(S_j'(0)\). The principal part of the lifted equation is still \(\partial_p\partial_y\). A ratio of two different positive slopes is incompatible with the local harmonic jet, and two distinct regular holomorphic zero germs cannot have the same noncharacteristic tangent. Hence the two folded wall germs coincide, and so do the real equatorial germs by continuation back along their inward branches. Connected globally real analytic walls then coincide throughout. [Angle and tangency proof](complex-wall-intersections.md#the-local-obstruction)

There is also a constructive local test at a proposed height \(b\). Compute the first nonzero total-degree term of the *lifted measured solution* about \((0,b)\). If the value there is nonzero the height fails immediately. Otherwise the term must have the form \(A p^m+B(y-b)^m\). For a regular candidate both coefficients must be nonzero and \(-A/B\) must be positive real. There is exactly one permitted positive slope \(s=(-A/B)^{1/m}\). Divide \(W(p,b+p t)\) by \(p^m\); the resulting holomorphic function at \(p=0\) has simple root \(t=s\). The implicit function theorem recovers the unique candidate wall germ \(y=b+p t(p)\), whose reality and global geometric conditions still have to be checked. Since \(h=(y-x)/2\) and \(x=\alpha+p^2\), this also recovers the imaginary-axis profile curvature \(F''(h_*)=8/s^2\). For positive \(\alpha\), the [symmetric two-variable continuation](real-fold-ring.md) produces only finitely many candidate heights \(b\) from one far field; together with this jet test it gives a finite local reconstruction even for candidate bodies that cross.

## Distinguishing a returning wall from a monotone tail

A returning fold as above also cannot share one axial far field with any wall in the [monotone infinite-height class](collapsing-schwarz-tail.md). Let \(a\) be the lower endpoint of its graph \(y=\sigma(x)\), possibly \(-\infty\). If \(a<\alpha\), this graph has finite height at \(\alpha\). The field of the monotone wall is holomorphic in \(x\) around \(\alpha\) at every sufficiently high fixed \(y\), by its physical Goursat continuation, contrary to the detected fold.

If \(a\ge\alpha\), keep \(x\) near \(a\) on the inward sheet of the returning wall. On its finite segment with \(x\le x_e\), the scattered gauged field is \(O(e^{C\sqrt y})\) uniformly up to and including the fold. To see this in \(p\), put a horizontal edge \(Y_0\) above all its wall heights and with \(x+Y_0>0\) on the segment. Integrate the mixed equation for the scattered part on the rectangle with bottom \(Y_0\) and left seed at \(-p_e\). The bottom values are bounded on this compact segment, the exterior scattered seed is \(O(e^{C\sqrt y})\), and the kernel is bounded. The ordered integrals in both variables at level \(j\) cost at most \([C'(y-Y_0)]^j/(j!)^2\), giving the claimed bound after summing. The same seed estimate is uniform on compact \(x\)-intervals above \(E\) in the principal quadrant. [Rectangular iteration bound](../InverseScattering/SchwarzVolterraBound.lean)

Along \(x\downarrow a\), \(y=\sigma(x)\to\infty\). At these bounded \(x\) the axial incident field multiplied by \(\sqrt{(x+y)/2}\) grows as a positive multiple of \(\sqrt y e^{ky/2}\). Equality with the monotone wall's zero trace is impossible. For each finite point on its tail, horizontal continuation from the common exterior reaches this comparison on the physical inward sheet: the whole segment up to its seed stays above the decreasing wall graph. This includes \(a=\alpha\) without crossing the returning fold.

The argument requires the real analytic continuations and derivative conditions stated above. At equal fold coordinates, a [comparison on the returning sheet](fold-wave-energy.md) bounds the separation of two candidate tails. It gives [uniqueness for algebraic profiles in this single-return class](characteristic-fold-tail.md) and for several nonalgebraic tail classes. More general smooth walls need not have either type of reachable branch.
