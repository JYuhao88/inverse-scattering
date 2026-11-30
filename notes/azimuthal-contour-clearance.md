# Continuing through a polynomial meridian gap by deforming the source azimuth

Consider the outer sound-soft body of revolution
\[
 D_o=\{(\rho,\varphi,z):-a<z<a,\ \rho^2<P(z)\},
\]
where \(P\) is a real polynomial, positive on \((-a,a)\) with simple roots at \(\pm a\). Suppose \(b>a\) is another simple root, \(P<0\) on \((a,b)\), and \(P>0\) for all \(z>b\). Let \(D_i\) be any smooth bounded sound-soft obstacle with connected exterior and closure strictly inside \(D_o\). Define \(\tau(z)=\sqrt{-P(z)}\) for \(a\le z\le b\). A sufficient condition for different full complex far fields at every \(k>0\) is
\[
 \tau(z)<z-y_z
 \quad\text{for every }z\in[a,b]\text{ and every }y\in\partial D_i
       \text{ on the rotation axis}.
 \tag{1}
\]
This conclusion holds for any incident direction if \(D_i\) is itself a body of revolution about the same axis. For axial incidence it holds without a comparison symmetry hypothesis, because a hypothetical match gives the comparison the reference's rotationally invariant data, and the comparison must inherit that rotation group. In particular (1) is vacuous for a comparison whose wall misses the axis. [Symmetry inheritance from the data](data-symmetry.md#when-the-datas-continuous-rotational-symmetry-is-inherited)

The [fixed-source distance tube](polynomial-meridians.md#leaving-the-real-wall-and-returning-on-an-unbounded-branch) applies when all real kernel sources remain separated. Here sources off the axis are handled by deforming the azimuth contour, including when individual real azimuth kernel arguments vanish.

## A single common source contour

Assume that \(D_i\) is rotational and write \(g_d\) for the physical total Neumann trace. The outgoing exterior field admits the physical single-layer formula with density \(-g_d\). At a real meridian point \((\rho,0,z)\), rotation invariance of the source surface measure permits averaging the layer integrand over each source orbit. For a real source \(y\) put \(r_y=\sqrt{y_1^2+y_2^2}\), \(h=z-y_z\), and \(y_*=(r_y,0,y_z)\) on that orbit. The ring average in \(u=e^{i\varphi}\) uses the squared distance
\[
 Q(z,\rho,u;y)=h^2+\rho^2+r_y^2-\rho r_y(u+u^{-1})
\]
and the density \(g_d(R_\varphi y_*)\). For axial incidence that density is independent of \(u\). For arbitrary incidence it is holomorphic in \(u\in\mathbb C^\times\). Indeed for real rotations it equals \(g_{R_{-\varphi}d}(y_*)\) by covariance and forward uniqueness. For complex azimuth coordinate \(u\), define \(R(u)\) by \(\cos\varphi=(u+u^{-1})/2\) and \(\sin\varphi=(u-u^{-1})/(2i)\). The incident wave with complex direction \(R(u)^{-1}d\), its Dirichlet trace and its normal derivative are holomorphic in \(u\) in every fixed smooth norm on the compact wall. The formula \(g=\partial_\nu u^{\rm inc}-\Lambda_{\rm ext}(u^{\rm inc}|_{\partial D_i})\) gives the analytic extension of the density. Smooth-boundary elliptic regularity of the fixed outgoing Dirichlet problem makes this extension continuous in \(y_*\), uniformly for compact \(u\)-sets. [Physical Green formula](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12) · [Garritano–Kluger–Rokhlin–Serkh, azimuthal Green kernel](https://pmc.ncbi.nlm.nih.gov/articles/PMC9512147/)

On the meridian homotopy \((z,\rho)=(z,iv)\), \(a\le z\le b,\ 0\le v\le\tau(z)\), one has \(h\ge h_0>0\) by strict nesting. For \(r_y v>0\) the two zeros of \(Q\) in \(u\) are \(u=i s_\pm\), where
\[
 m=\frac{h^2+r_y^2-v^2}{r_yv},\qquad
 s_\pm=\frac{-m\pm\sqrt{m^2+4}}2 .
\]
Thus \(s_+>0\), \(s_-=-1/s_+<0\). Over the compact homotopy and wall the quantity \(m\) is bounded below on \(r_yv>0\). Otherwise a sequence with \(m\to-\infty\) must have \(r_yv\to0\) and a nonpositive limiting numerator. When \(v\to0\) this contradicts \(h\ge h_0\). When \(r_y\to0\) it contradicts (1) at the limiting axial source. Hence \(s_+\) is bounded above and \(s_-\) stays a uniformly positive distance below zero. When \(v=0\), \(Q=h^2+r_y^2>0\), and when \(r_y=0\), \(Q=h^2-v^2>0\) by (1).

Choose one positively oriented rectangular contour \(\mathcal L\) in the \(u\)-plane whose interior contains zero and the entire bounded positive imaginary interval containing the possible \(i s_+\), and whose lower horizontal side lies strictly between zero and all possible \(i s_-\). No point of \(\mathcal L\) is a zero or pole of \(Q\) on the compact homotopy. The root on the contour is defined by continuing from the positive root at \(v=0\):
\[
 W(z,v,u;y)=\sqrt{h^2+r_y^2}\,
  \exp\left(\tfrac12\int_0^v
        \frac{\partial_\sigma Q(z,i\sigma,u;y)}{Q(z,i\sigma,u;y)}\,d\sigma\right).
\]
It squares to \(Q(z,iv,u;y)\). At any homotopy point the root extends to a holomorphic germ in \((z,\rho)\) uniformly in the wall and contour variables. Indeed \(Q\) has a positive minimum modulus on the compact parameter set times the contour and wall. Locally use the analytic root near \(1\) of the ratio to \(Q\) at the germ center. The signs along the homotopy agree by continuity of \(W\). Integration of \(g_{R(u)^{-1}d}(y_*)e^{ikW}/(4\pi W)\) with \(du/(2\pi i u)\), then over the real wall, thus supplies a coherent holomorphic continuation of the scattered layer along the path. All integration variables have compact domains and the local integrands and derivatives are bounded uniformly there.

At \(v=0\) this is the physical germ. In fact, for sufficiently small \(|\rho|\), on a compact annulus containing \(|u|=1\) and all of \(\mathcal L\) the squared distance is uniformly close to \(h^2+r_y^2>0\). It has the branch that is positive at \(\rho=0\) throughout the annulus. The density is holomorphic there. Both contours wind once about zero, so Cauchy's theorem gives equality of their integrals near the axis. In particular the path returns to the physical branch at its second real endpoint. It is this return, rather than just the pointwise location of the two azimuth zeros, that allows the next step.

## Exclusion and an example

If the far fields agreed, Rellich and unique continuation would make the inner total field vanish on the outer meridian near its upper pole. At \(z=a\), \(P'(a)\ne0\) gives a regular complex chart on \(\rho^2=P(z)\) with coordinate \(\rho\). The identity theorem continues the zero from the real meridian arc to \((\rho,z)=(i\tau(z),z)\) near \(a\). The ring continuation then extends the zero along the entire gap. At \(b\) the same regular pole chart and the physical branch recovery continue the zero to the real meridian branch \(z>b,\rho=\sqrt{P(z)}\). This branch is connected, unbounded and lies outside \(D_i\). Its zero trace contradicts the real far-zone estimate \(u_i=e^{ikd\cdot x}+O(|x|^{-1})\).

For example \(P(z)=(1-z^2)(4-z^2)\) has \(a=1,b=2\). The circular inner torus with major radius \(1/5\), tube radius \(1/10\), and central plane \(z=1/2\) is strictly inside the outer quartic body and misses the axis. It is excluded for every direction and every positive frequency by (1). At \(z=3/2\) the required imaginary radius is \(\sqrt{35}/4\), but the distance from the axis point to the inner closure is at most \(\sqrt{85}/10\), by considering the torus point \((1/5,0,3/5)\). The fixed-source distance tube does not cover this example.

The proof uses rotation of the physical source surface. If (1) fails at an axial wall point, its individual azimuth kernel can have \(Q=0\) independently of the contour. Removing that obstruction would require continuation after integrating in the meridional source variable as well.
