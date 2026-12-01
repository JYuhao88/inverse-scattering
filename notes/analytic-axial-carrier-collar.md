# Analytic source contours move off the physical meridian

Let a smooth sound-soft body of revolution have real-analytic boundary, connected exterior, and a signed projected meridian \(K\) bounded by a regular analytic Jordan curve. Assume the projection is filled between the lower and upper meridian arcs at each axial height and these arcs meet only at two axial poles. After azimuthal averaging, the normalized scattered axial germ
\[
                       H(Z)=e^{-ikZ}u^{\rm sc}(0,Z)
\]
from the positive real tail has a single-valued holomorphic continuation through an entire collar of \(\partial K\). Thus it has a compact carrier strictly inside \(K\). This conclusion holds for each fixed \(k>0\) and every plane-wave direction. The collar may depend on the physical field at that frequency.

As a result, for the polynomial lemniscate outer walls in the [focal test](lemniscate-focal-test.md), a strictly enclosed analytic inner body of this kind must contain every focus of the relevant component in the **interior** of its projected meridian in a putative match. Contact with the inner projected wall already excludes matching. The example below has two nonspheroidal walls and both foci in contact.

## Local meridian deformation

Azimuthally average the physical solution about the reference axis. Its scattered correction remains outgoing and has the same axis germ as the original field. The outgoing Green representation expresses the correction as a single layer with the rotationally invariant total Neumann density, up to a sign. The total field is analytic up to and through each point of its real-analytic Dirichlet wall by analytic boundary regularity. In particular the Neumann density is real analytic on the meridian. [Morrey–Nirenberg analytic boundary regularity](https://onlinelibrary.wiley.com/doi/abs/10.1002/cpa.3160100204) · [Analytic continuation across a zero boundary, Morrey §5.7](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf#page=88)

In a local real analytic generating coordinate \(s\), write the source radius and height as \((r(s),z(s))\). The axial layer kernel has radicand
\[
 Q(Z,s)=(Z-z(s)-ir(s))(Z-z(s)+ir(s)).
\]
Azimuthal integration on the axis produces a holomorphic density factor locally in \(s\), proportional to
\[
 r(s)g(s)\sqrt{r'(s)^2+z'(s)^2}.
\]
Outside \(K\) use the distance root normalized by \(r_{\rm ax}(Z,s)\sim Z\) at complex infinity. For a fixed source its cut is the vertical interval joining \(z(s)\pm ir(s)\), contained in \(K\). This is the physical outgoing branch on the positive real tail, and \(H(Z)=O(1/Z)\) at infinity. [Physical axis branch and the Cauchy representation](axial-singularity-carrier.md#a-contour-representation-adapted-to-the-path)

At a nonreal point \(Z_*=z(s_*)+ir(s_*)\) on the upper generating arc, the first factor of \(Q\) has a unique simple zero in the real source parameter. Its derivative is nonzero since the real arc is regular and embedded. The other factor is nonzero. All source parameters outside a short interval about \(s_*\) remain separated from zero in a disk about \(Z_*\). The analogous statement holds on the lower arc with the two factors reversed.

Shrink the parameter interval and the disk so the moving zero \(s(Z)\) lies in the middle half of a fixed small complex parameter disk. The local inverse of \(s\mapsto z(s)+ir(s)\) maps the exterior side of the meridian into one side of the real source interval. Replace that real interval by a semicircular detour on the other side, with the same endpoints. The moving zero misses the fixed detour for every \(Z\) in the small field disk. The other factor also misses it. Continuing the root from exterior values along this detour makes the detoured integral holomorphic in \(Z\) throughout that disk. For exterior \(Z\) near \(Z_*\), the homotopy between the interval and the detour misses the zero, so Cauchy's theorem identifies this integral with the original one. The root can be chosen holomorphically on that deformation region for exterior \(Z\), and along a thin simply connected neighborhood of the fixed detour for all \(Z\) in the disk. The rest of the original source integral extends with its original determination. This proves the required local continuation without a global complex continuation of the source density.

At the two real poles the physical outgoing field is analytic across the wall locally by the same regularity theorem. Above the upper pole the exterior axial branch agrees directly with its restriction. Below the lower pole the branch normalized by \(r_{\rm ax}\sim Z\) at complex infinity instead gives the negative incoming Green kernel for the same density: the signed distance on this lower real tail is \(-|Z-y|\) for all sources there. The incoming layer differs from the outgoing layer by an entire sine-kernel layer, because \(\sin(k|X-y|)/|X-y|\) is an entire function of \((X-y)\cdot(X-y)\). Thus the lower exterior carrier branch also extends through its pole.

These local continuations glue to a single-valued collar. Take finitely many field disks centered on \(\partial K\) with local continuations, then take a sufficiently small tubular neighborhood of the embedded Jordan curve. Each point of the tube and its nearest boundary point lie in one of the disks. Whenever two choices contain the nearest boundary point, their intersection contains exterior points near it and is connected, so the two holomorphic values agree by the identity theorem. The tube joins the original exterior through the same germs. Choosing its uniform width \(\epsilon>0\) smaller if needed gives the compact carrier
\[
               K_\epsilon=\{Z\in K:\operatorname{dist}(Z,\partial K)\ge\epsilon\}.
\]

## A focus lying on the inner meridian is excluded

Let the outer wall be the revolution of a regular symmetric Jordan level \(U\) of \(|P(Z)|<L\), with the closed projected inner meridian \(K\Subset U\), as in the [focal test](lemniscate-focal-test.md). Suppose \(P(a)=0\) at a point \(a\in U\cap\partial K\). For each fixed frequency, \(a\notin K_\epsilon\) by the collar argument. Follow a short outward normal segment from \(a\) into the complement of \(K\), staying in \(U\). Continue in \(U\setminus K\) to a first exit through \(\partial U\), using connectedness of the complement of the Jordan region \(K\). The entire path avoids \(K_\epsilon\), even at \(a\).

Start a physical nodal germ at the reverse end of this path under the hypothetical match. The same lift of \(P(s_+)P(s_-)=L^2\) now avoids \(K_\epsilon\): \(s_-\) follows the constructed path to \(a\), and \(s_+\) lies outside the open lemniscate once the path enters \(U\), so it avoids the compact inner carrier. Avoid finitely many critical values by detours before lifting. At the terminal end \(s_+\) has a pole and \(s_-\to a\), with both coordinates separated from the smaller carrier. The axial Cauchy representation integrates over a fixed contour about \(K_\epsilon\) and continues the physical nodal germ to that end. The proof of the focal test then applies with the smaller carrier. Its Green kernel has at most \(e^{C\sqrt{|s_+|}}\) growth, while a suitable final ray gives the bigger incident exponential for axial and nonaxial incidence alike. This contradicts the zero trace. Foci outside \(K\) were already excluded by that test.

For an explicit pair take \(P(Z)=Z^2+1\) and \(L=3\). The inner solid is
\[
                  |z|<1,\qquad \rho^2<(1-z^2)(1+4z^2).
\]
The radius squared is positive between its simple endpoint roots. Hence the revolution has analytic regular poles and connected exterior. It has a nonconvex waist. For \(s=z^2\in[0,1]\) its maximum squared transverse radius is \(1+9/16=25/16\). Throughout its closed projected meridian,
\[
 |(z+it)^2+1|^2=(1+z^2)^2+2(z^2-1)t^2+t^4
                    \le4+(25/16)^2<9.
\]
Thus the enclosing lemniscate wall is strictly separated from the inner one. Its foci \(i,-i\) are exactly the two signed equatorial points of the inner meridian. The outer level is regular and has interval slices as checked in the focal test. Both surfaces are nonspheroidal, since the inner squared radius is quartic in height and the outer squared radius contains a nonpolynomial square root of a quadratic in height. The projected focus contact therefore distinguishes their full complex far fields at every positive \(k\) and for every common plane-wave direction.

## Common carriers also handle crossing walls

Suppose one of two coaxial obstacles is a polynomial lemniscate wall as above, with its closed meridian \(K_1=\overline U\) filled by centered vertical intervals. Let \(K_2\) be the filled projection of an arbitrary smooth comparison about this same axis. A match again forces each focus in \(U\) to lie in \(K_2\), without assuming enclosure. If the comparison itself has the analytic Jordan meridian assumed above, contact with \(\partial K_2\) still excludes a match.

Indeed, the two normalized axial germs agree near infinity by Rellich. Each is single-valued outside its own \(K_j\). The complement of \(K_1\cup K_2\) is connected: each nonempty vertical slice of the union is centered and is an interval, so a point off the union can travel away from the real axis to large imaginary part before joining the unbounded exterior. The axis continuations therefore agree on their whole overlap. They glue on \(\mathbb C\setminus(K_1\cap K_2)\), giving that intersection as a common compact carrier.

If a focus \(a\in U\) lies outside \(K_2\), join it to infinity in \(\mathbb C\setminus K_2\) and take the first exit from \(U\). The exit point \(b\) is on the reference wall projection and outside \(K_2\). If instead \(a\in U\cap\partial K_2\) and the analytic collar result applies, take a small disk about \(a\) inside \(U\) on which the second axis germ extends. It agrees with the common germ off the intersection carrier there, since this part of the disk lies outside \(K_2\). Add that disk to the common continuation domain, removing it from the carrier. An initial short outward segment from \(a\), then a path in \(\mathbb C\setminus K_2\), again reaches an exit \(b\) outside \(K_2\). In both cases the path up to the first exit avoids the common carrier. Nearby exit points can be chosen nonreal and regular.

At \(b\) and \(\overline b\) both endpoint coordinates avoid the common carrier. The physical reference meridian germ can be reached from its exterior, where the radial meridian path avoids \(K_1\); it needs no exterior condition relative to the comparison. The axial recurrence identifies its scattered part with the continuation given by the common contour. Reverse the path from \(b\) to \(a\), use the lift of \(P(s_+)P(s_-)=L^2\), and keep the contour clear of both coordinates. The lifted partner lies outside \(K_1\) once the path enters \(U\). The same outgoing and incident estimates at the terminal branch contradict the continued zero trace.

For example keep the lemniscate \(P(Z)=Z^2+1,L=3\), and take the comparison
\[
                 |z|<2,\qquad \rho^2<(1-z^2/4)(1+4z^2).
\]
The comparison extends farther along the axis than the lemniscate, whose axial poles are at \(\pm\sqrt 2\), while its equatorial radius \(1\) is smaller than the lemniscate radius \(2\). The two analytic walls cross and neither solid encloses the other. Both foci again lie on the projected comparison wall. The common-carrier argument separates their far fields for every common incidence direction and every \(k>0\).
