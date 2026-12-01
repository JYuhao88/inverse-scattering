# Pocket capacity can dominate overlap capacity

There is no constant \(C\) bounding the Newtonian capacity of the closures of the bounded common-exterior components by \(C\) times the capacity of the closed overlap. This remains true for two real-analytic, strictly star-shaped solids with connected exteriors, uniformly bounded diameters and smooth limits. Their star centers can be different. This addresses the geometric carrier in the [arbitrary-pocket capacity theorem](arbitrary-pocket-capacity-gap.md) for a pair of potentially matching obstacles.

## Two thick bodies whose overlap shrinks to a circle

For \(0<\epsilon<1/4\), put \(r=|x|\), \(z=x_3\) and define
\[
 F_\pm(x)=(r^2-1)^2\mp 2z,\qquad
 D_\pm(\epsilon)=\{F_\pm<\epsilon\}.
\]
The level sets and solids lie in \(B_{\sqrt3}\). For \(r\ge\sqrt3\), both polynomials are bounded below by \((r^2-1)^2-2r\), an increasing function there with value \(4-2\sqrt3>1/4\) at \(\sqrt3\).

Write \(w=r^2-1\), so \(-1\le w<2\) at the boundary level. On \(F_+=\epsilon\) we have \(2z=w^2-\epsilon\), giving
\[
 \nabla F_+(x)\cdot(x-e_3)
     = 3w^2+4w-2w^3+2+\epsilon(1+2w) > 5/12.
\]
If \(w\ge0\), the first three terms equal \(2w^2(2-w)+w(4-w)\ge0\). If \(w=-t\le0\), then \(3t^2-4t+2=3(t-2/3)^2+2/3\), \(2t^3\ge0\), and \(\epsilon(1-2t)\ge-\epsilon\). The bound makes \(\epsilon\) a regular value. The center \(e_3\) has \(F_+(e_3)=-2\), and each ray from \(e_3\) has a first level hit because the solid is bounded. The radial derivative is positive at every hit, so the ray has exactly one. Thus \(D_+\) is a smooth radial domain about \(e_3\), with boundary a sphere topologically and connected exterior. The same holds for \(D_-\) about \(-e_3\) by reflection. The estimate holds on the zero level as well, and the implicit function theorem on the compact radial graph gives \(C^\infty\) convergence of each graph as \(\epsilon\downarrow0\). The two boundaries meet on \(z=0,\ r^2=1\pm\sqrt\epsilon\). Each intersection is transverse since the horizontal components of the two gradients there are the same nonzero vector and their vertical components are opposite.

The open union contains the unit sphere because \(\min(F_+,F_-)=-2|z|\) there. For \(r\le1/4\), both polynomials are at least \((15/16)^2-1/2=97/256>1/4\). Consequently the common exterior has a bounded component \(P^0_\epsilon\) containing \(\overline B_{1/4}\), and \(\operatorname{cap}(\overline{P^0_\epsilon})\ge1/4\). On the other hand regularity of the levels gives the exact closed overlap
\[
 I_\epsilon=\overline D_+(\epsilon)\cap\overline D_-(\epsilon)
       =\{(r^2-1)^2+2|z|\le\epsilon\}.
\]
It has nonempty interior for \(\epsilon>0\) and shrinks to the unit equatorial circle.

## A logarithmic capacity bound

Normalize \(\operatorname{cap}(\overline B_a)=a\), so the variational Dirichlet energy is divided by \(4\pi\). Put \(\rho=(x_1^2+x_2^2)^{1/2}\) and let \(s=\sqrt{(\rho-1)^2+z^2}\) be the distance to the unit equatorial circle. On \(I_\epsilon\) we have \(|r-1|\le\sqrt\epsilon\), \(|z|\le\epsilon/2\), and \(r-\rho\le|z|\). Hence \(s\le\sqrt\epsilon+\epsilon\le2\sqrt\epsilon\).

For \(0<\epsilon<1/144\), take \(a_\epsilon=3\sqrt\epsilon\), \(b=1/4\), and the test function equal to \(1\) on \(s\le a_\epsilon\), to \(\log(b/s)/\log(b/a_\epsilon)\) on \(a_\epsilon<s<b\), and to \(0\) on \(s\ge b\). It is compactly supported and Lipschitz, equals one in an open neighborhood of \(I_\epsilon\), and can be mollified inside this clearance for the variational upper bound. In the tube, the coordinates \(\rho=1+s\cos\theta,\ z=s\sin\theta\) together with the cylindrical azimuth have volume element \(s(1+s\cos\theta)\,ds\,d\theta\,d\phi\). As \(|\nabla s|=1\) away from the core, its energy is
\[
 \frac{4\pi^2}{\log^2(b/a_\epsilon)}
      \int_{a_\epsilon}^{b}\frac{ds}{s}
        =\frac{4\pi^2}{\log(b/a_\epsilon)} .
\]
It follows that
\[
 0<\operatorname{cap}(I_\epsilon)
     \le \frac{\pi}{\log(1/(12\sqrt\epsilon))},\qquad
 \frac{\operatorname{cap}(\overline{P^0_\epsilon})}
      {\operatorname{cap}(I_\epsilon)}
     \ge\frac{\log(1/(12\sqrt\epsilon))}{4\pi}
       \longrightarrow\infty .
\]
At any fixed \(k>0\), dilating both bodies by \(\sqrt{\log(1/(12\sqrt\epsilon))}\) makes \(k\,\operatorname{cap}(I_\epsilon)\) tend to zero in the dilated geometry while \(k\,\operatorname{cap}(\overline{P^0_\epsilon})\) tends to infinity. The undilated pair already has unbounded ratio with uniformly bounded diameters.

If instead both closed solids are star-shaped about the same point, there are no bounded common-exterior components. From any point outside their union the ray directed away from the common center stays outside the union, by the segment property of each solid. Thus the effective carrier reduces to the closed overlap in that class. [Common-star-center connectivity](finite-compatible-obstacles.md)

## The actual far fields of the rational-square examples differ

For a positive rational square \(\epsilon<1/144\), the outer intersection circle \(r^2=1+\sqrt\epsilon\), \(z=0\) is accessible along each outward equatorial ray: both defining functions exceed \(\epsilon\) beyond the circle. The outward normal cosine there is \((4\epsilon(1+\sqrt\epsilon)-1)/(4\epsilon(1+\sqrt\epsilon)+1)\), a rational number strictly between \(-1\) and \(-1/2\). If its angle were a rational multiple of \(\pi\), twice this cosine would be the sum of a root of unity and its inverse, hence a rational algebraic integer and an integer. No such integer lies in \((-2,-1)\). The accessible-angle condition therefore excludes equality of the full complex far fields in each single-wave experiment, at every \(k>0\) and every direction, for this sequence and for any dilation of these pairs. [Signed accessible-angle condition](../experiments/danus/single-wave-uniqueness/first-results/50cd3dbf01d6f453.md) · [Further contact criteria](bare-overlap-contact-ball.md)

The examples establish the limitation of geometric capacity comparison. A bare-overlap bound for matching pairs in the general class would have to use further constraints forced by equality.

[Lean4 scalar certificate](../InverseScattering/PocketCapacityExample.lean) checks the quartic radial normal margin and the central ball clearance.
