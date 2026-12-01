# A matching wall must meet the real axis below the quartic characteristic endpoint

Let \(c>0\) and let \(D\) be the outer quartic with real wall \(r^2+z-c=r\), where \(r=|x|\) and \(z=x_3\). Fix \(k>0\) and one of the two axial traveling plane waves. If \(C\) is a bounded connected smooth sound-soft obstacle with connected exterior, \(\overline C\subset D\), and its full complex far field equals that of \(D\), then
\[
                    \partial C\cap\{z e_3:z<-1/2\}\ne\varnothing .
\]
In particular an axis-free toroidal candidate is impossible even if it extends far below the plane away from the axis. Smoothness at a possible pole on that plane suffices. The older fixed-source south stem distinguishes candidates wholly supported above the plane. The present statement allows arbitrary transverse parts of \(C\) below it. [South half-space test](quartic-halfspace-test.md)

For axial incidence, equality of the data forces \(C\) to inherit rotations about the same axis, so its physical total and scattered fields are rotationally invariant. Strict containment gives a nodal germ of the physical comparison total on the real outer quartic by Rellich and continuity. [Rotation inheritance](data-symmetry.md#when-the-datas-continuous-rotational-symmetry-is-inherited)

## The lower-axis field with a movable cut

Suppose there is no axial wall point below \(-1/2\). For each real physical source \(y\in\partial C\), write \(a=|y_\perp|\) and \(b=y_3\). At axial complex height \(Z\) its squared distance factors as
\[
                         (Z-b-ia)(Z-b+ia).
\]
The outgoing distance on the far **lower** real axis is the square root normalized by \(R_y(Z)\sim -Z\) at complex infinity. The physical scattered field there is the negative single layer of the total outward Neumann derivative \(g=\partial_{\nu_C}u_C\).

For each sufficiently large real \(L\), put
\[
 \gamma_L=-\tfrac12-\frac{1}{10L},\qquad
 \gamma'_L=-\tfrac12-\frac{1}{5L}.
\]
There is a constant \(\alpha>0\), for the fixed source wall, such that every source with \(b\le\gamma_L\) has \(a\ge4a_L\), where \(a_L=\alpha L^{-1/2}\). In fact, the only possible limiting point on the lower axis of such sources is \(-e_3/2\). If it is not on the wall, compactness gives a fixed transverse separation for all source points with \(b\le-1/2\). If it is on the wall, smoothness and rotation symmetry give a local height graph with horizontal tangent plane there. Its points satisfy \(|b+1/2|\le K a^2\). Sources away from this local graph with \(b\le-1/2\) again have a positive minimum transverse radius by compactness. These facts give the claimed \(L^{-1/2}\) bound. No real-analytic wall regularity is used here.

Choose a fixed large square \([-T,T]^2\) in the \(Z\) plane, with all \((b,\pm a)\) at least unit distance from its edges, and with \(T\) also larger than the polar heights. Take \(K_L\) to be the concentric square of side \(2(T-1/2)\) with the open left notch \(\{\operatorname{Re}Z<\gamma_L,\ |\operatorname{Im}Z|<2a_L\}\) removed. Each pair \(b\pm ia\) can be joined in \(K_L\): use the vertical segment for \(b\ge\gamma_L\), and otherwise move horizontally to \(\gamma_L\) at imaginary heights \(\pm a\), then vertically on that ordinate. Include the coincident branch point when \(a=0\).

The two endpoints of each cut have the same winding number about any loop in \(\mathbb C\setminus K_L\), because the loop misses the path joining them. Thus that squared distance has an even winding number around zero there and admits a single-valued holomorphic square root, with the prescribed sign at infinity. The complement is connected since the removed notch opens to the left exterior. For sources varying on the compact wall, the roots are continuous in \(y\) on every compact subset of the complement. One can start with the uniform choice of root at large \(Z\) and continue by uniform local square-root charts along finite paths, using compactness of the sources. The exterior axial germ
\[
 H_-(Z)= e^{ikZ}\widetilde s_C(0,Z),\qquad
 \widetilde s_C(0,Z)=-\int_{\partial C}
                       \frac{e^{ik R_y(Z)}}{4\pi R_y(Z)}\,g(y)\,dS_y
\]
is therefore holomorphic there, is the physical outgoing lower-axis germ after multiplication by \(e^{-ikZ}\), and is \(O(1/Z)\) at complex infinity. The last estimate follows from \(R_y(Z)=-Z+b+O(1/Z)\) uniformly for the compact sources.

Let \(N_L\) be the interior of the large square with the left notch to \(\gamma'_L\) of half-width \(a_L\); more precisely
\[
 N_L=(-T,T)^2\ \cap\
   \{\operatorname{Re}Z>\gamma_L'\text{ or }|\operatorname{Im}Z|>a_L\}.
\]
It is a bounded simple polygon with \(K_L\Subset N_L\). Along its positively oriented boundary the distances to both \(b\pm ia\) are \(\gtrsim L^{-1}\). At the fixed outside edges the bound is constant. At the notch sides, sources with \(b\ge\gamma_L\) give the horizontal clearance \(\gamma_L-\gamma'_L=1/(10L)\), and the remaining sources have \(a\ge4a_L\) and thus vertical clearance at least \(3a_L\). The boundary length is uniformly bounded, and \(H_-=O(L)\) on it by the displayed layer formula, since \(|R_y|\gtrsim L^{-1}\), \(|R_y|=O(1)\), and the density is fixed and integrable.

## Cauchy representation along the south meridian

For complex meridian height \(z\) and radius \(\rho\), put \(s=z-i\rho\), \(t=z+i\rho\). In a neighborhood of the far lower diagonal \(s=t=Z\), the physical scattered field has representation
\[
 -\frac1{2\pi i}\int_{\partial N_L}
 H_-(\zeta)e^{-ik\zeta}
 \frac{e^{ik\sqrt{\zeta-s}\sqrt{\zeta-t}}}
      {\sqrt{\zeta-s}\sqrt{\zeta-t}}\,d\zeta .                    \tag{1}
\]
At the lower real diagonal the distance product is \(\zeta-Z\), and the exterior Cauchy formula for \(H_-=O(1/Z)\) gives the true outgoing axial value. Off the diagonal the integrand solves the axisymmetric Helmholtz equation, since its distance square is \((\zeta-z)^2+\rho^2\). The regular analytic axisymmetric solution near the diagonal is determined by its axial values by the Taylor recurrence in \(\rho^2\). This identifies (1) with the physical germ. The two roots start with principal choices in \(\zeta-s\) and \(\zeta-t\) and may be lifted along later paths avoiding zeros. [Axial Cauchy representation and radial recurrence](axial-singularity-carrier.md#a-contour-representation-adapted-to-the-path)

Now set
\[
 f(r)=c+r-r^2,\qquad B(r)^2=f(r)^2-r^2,\qquad
 (\rho,z)=(iB(r),f(r)).
\]
Start at the real south pole \(r_S=1+\sqrt{1+c}\) and follow real \(r\) up to \(L\) with \(B>0\) after the pole. The characteristic parameters are \(s=f+B\), \(t=f-B\). For real \(r\ge r_S\), using \(B<-f\) gives
\[
 s=-\frac{r^2}{-f+B}
   <-\frac{1}{2(1-1/r-c/r^2)}
   <-\frac12-\frac{1}{2r}.
\]
Thus both real parameters stay to the left of the contour lip \(\gamma_L'\) all the way from the pole to \(r=L\), in the notch of \(N_L\). Along this real path the contour differences have principal roots because the contour has no real point to the left of the lip. The same applies on the lower real diagonal from infinity up to the pole, where the assumed absent lower axial contacts also put the real axis in the physical exterior. Analytic identity identifies the contour germ with the physical one at that pole. There a square-root parameter for the simple zero of \(B^2\) connects the real quartic arc to the complex meridian. The actual nodal wall germ therefore supplies zero total field along the contour continuation.

Turn now on \(r=L e^{i\theta}\), \(|\theta|\le\pi/4\), carrying the same contour \(N_L\) chosen for this \(L\). Expand the root near one in
\[
 B=(r^2-r-c)\sqrt{1-r^2/(r^2-r-c)^2}.
\]
Uniformly on the turn one has
\[
                  s=-\tfrac12-\frac1{2r}+O(L^{-2}),\qquad
                  t=-2r^2+O(L).
\]
Consequently \(\operatorname{Re}s\le-1/2-1/(3L)\) and \(|\operatorname{Im}s|=O(L^{-1})\). This stays strictly in the left notch, whose half-width is \(\alpha L^{-1/2}\). On the contour \(|\zeta-s|\gtrsim L^{-1}\) and is bounded above, while \(|\zeta-t|\asymp L^2\) uniformly. Thus (1) continues over the turn and has magnitude \(O(L^{1/2}e^{CkL})\). Indeed its distance product has modulus between a constant times \(L^{1/2}\) and a constant times \(L\), and \(H_-=O(L)\). The estimates allow either sheet sign on the continued roots.

For \(d=\sigma e_3\), \(\sigma=\pm1\), take \(\theta=\sigma\pi/4\). Then the incident modulus at \(z=f(r)\) is \(\exp(kL^2+O(kL))\). It cannot be canceled by the continued scattered field. This proves the strict south axial conclusion even if the comparison has a smooth axial wall point exactly at \(-1/2\). The contour can depend on \(L\), since for every \(L\) its continued field starts from the same physical nodal germ and the polynomial and exponential bounds are uniform as \(L\to\infty\).

## Removing the containment assumption

The same south-axis conclusion applies to an arbitrarily placed smooth connected same-data comparison with connected exterior. Indeed rotational inheritance depends only on the measured data. If its wall had no axial point below \(-1/2\), the whole real axis below this height would lie in its exterior: every such point is connected to the far lower axis by a ray missing the wall. The quartic south pole \(p=-r_S e_3\) lies on this ray and is the unique point of minimum height on the quartic wall, since \(r\le r_S\) with equality only in the south direction. Hence a small lower exterior chart at \(p\) lies outside the closed comparison, has connected lower side, and connects to infinity along the lower axial ray in the common exterior. Equality on the unbounded common component transfers the Dirichlet zero to this real quartic chart. The carrier and meridian arguments above use only that real nodal germ and the supposed absence of lower axial source points. They give exactly the same contradiction, including for crossing comparisons. This removal of the containment assumption is a separate corollary of the local seed argument.

## What this says about the axial interval

Under the connected-wall assumption, a smooth rotational wall that meets the axis has exactly two axial points. Its rotation quotient is a compact connected one-dimensional manifold, with a half-interval chart at a regular axial pole and an interval chart elsewhere. The two endpoints are the only axis crossings. The open solid contains the axial interval between them, since each pole has an axial normal and there is no further crossing. Connectedness of the wall follows from connectedness of the smooth solid and its exterior. Thus whenever the comparison also has a nonnegative axial wall point, \([-1/2,0]e_3\subset\overline C\), with \([-1/2,0)e_3\subset C\), **without convexity**. At \(c=1,k=6\) the disk-slice result already supplies the other axial point for that comparison class. [Axis quotient and topology](polar-axis-abel.md#recovering-a-logarithmic-derivative-on-the-axis) · [Disk-slice north test](quartic-disk-slice-axis.md)

This also determines the topology of *every* smooth connected realization of the axial outer-quartic datum, at every \(c,k>0\). Its wall is a two-sphere and its closed solid is homeomorphic to a three-ball. Indeed the meridian image of its wall is the embedded quotient arc joining the two distinct poles in the closed half-plane \(\rho\ge0\), with its interior in \(\rho>0\). Its union with the straight axial segment is a Jordan curve. The bounded meridian region is its filled disk: the axis segment between poles is on the inside of the solid, the remaining axis rays are outside, and interior membership cannot change away from the wall arc. By planar Schoenflies choose a homeomorphism of the closed meridian half-disk to that filled disk taking the straight diameter to the axial segment (a homeomorphism of the disk boundary extends radially). Rotating the map gives a continuous bijection from a closed three-ball onto the solid because precisely the diameter points have collapsed angular orbits. Compactness gives the homeomorphism. The same polar quotient on the wall is a sphere. For a candidate avoiding the **nonnegative** axis, the [required winding component](quartic-toroidal-intrusion.md) belongs to the intersection with the auxiliary solid; this argument describes the whole candidate.

The argument is an exact lower-axis obstruction and leaves the numerical upper pole height of a convex candidate unresolved. On the real north stem for \(c=1\), put \(x=f-B\) on \(0<r<1\). Then \(0<x=r^2/(f+B)\le r\) and
\[
                       x'=\frac{r-(1-2r)x}{B}>0 .
\]
For \(r\le1/2\) the numerator is at least \(2r^2\), and for \(r>1/2\) it is positive directly. Thus the north stem has no positive interior fold to which the existing Laurent fold obstruction could be applied.

The strictly contained version received a standalone native Danus review. The removal of strict containment above is a separate local-accessibility corollary. [Native fact](../experiments/danus/single-wave-uniqueness/quartic-south-axis-obstruction-review/1ebe0c47adbffd82.md) · [Review receipt](../experiments/danus/single-wave-uniqueness/quartic-south-axis-obstruction-review/receipt.json)
