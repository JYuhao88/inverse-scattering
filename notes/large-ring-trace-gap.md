# Axial trace separation for nested rings with circular or confocal elliptic sections

Fix two nonempty smooth bounded planar domains \(C_i\Subset C_o\) in coordinates \(p=(x,z)\), with connected exteriors. Revolve \((R+x,z)\) about the vertical axis to form closed-wall solid tori \(D_R\Subset O_R\), with \(R\) large enough that the sections have positive cylindrical radius. Illuminate by the same axial plane wave \(e^{ikz}\). Denote its planar far-field difference by \(F_2(k)\) and the three-dimensional difference by \(F_R(k)\), in the normalizations \(e^{ikr}A_2/\sqrt r\) and \(e^{ikr}A_R/r\). Suppose \(F_2(k)\ne0\) on a compact positive band \(I\). Then there exist \(R_0,b>0\) such that for all \(R\ge R_0\), \(k\in I\),
\[
 \operatorname{dist}_{L^2(\partial O_R)}\left(
 \partial_\nu u_{O_R},\{\partial_\nu v|_{\partial O_R}:v\in E_{O_R\setminus\overline D_R}(k^2)\}\right)
 \ \ge b\sqrt{2\pi R} .                                      \tag{1}
\]
The trace distance here uses physical area and the full complex shell eigenspace. Relation (1) is a gap per square root of the ring circumference. It includes simultaneous resonances of both mirror parities if present. In particular this result applies to nested sections in a fixed confocal elliptic family, or in a concentric circular family, on **any prescribed bounded positive frequency band**. The necessary radius can depend on the band. The statements below also address arbitrarily small positive frequencies.

## The physical inner field gives a trace witness

In either two or three dimensions let \(D\Subset O\) be a fixed smooth pair, use the same incident wave for each, and set \(g=\partial_\nu u_O\), \(h=u_D|_{\partial O}\). Green's identity in the shell against each zero-boundary eigenmode makes \(h\) orthogonal to its outer normal trace. There is an exact identity involving just these physical traces:
\[
     \operatorname{Im}\int_{\partial O}h\,\overline g\,dS
         =k\|A_D-A_O\|^2_{L^2(S^{n-1})},\qquad n=2,3.       \tag{2}
\]
Indeed \(w=u_D-u_O\) is outgoing, with boundary value \(h\). The imaginary part of \(\int\bar w\partial_\nu w\) on \(\partial O\), with the *solid* outward normal, equals its value on large spheres and tends to \(k\|A_D-A_O\|^2\). On the other hand \(\operatorname{Im}\int_{\partial O}\bar h\partial_\nu u_D=0\) by the real-energy identity in the shell and zero inner data. Subtracting gives (2). Therefore
\[
 k\|A_D-A_O\|^2\le \|h\|_{L^2(\partial O)}\operatorname{dist}(g,T),       \tag{3}
\]
where \(T\) is the eigentrace space. At a mismatch this particular witness always has a strictly positive imaginary pairing. At a match both sides vanish and no division by a zero witness norm is needed. [Shell trace characterization](shell-matching.md) · [Orthogonal trace bounds](../InverseScattering/TraceWitness.lean)

## Passing the lower bound to the physical tori

The [azimuthally integrated layer kernels](large-ring-kernel.md) show that the axisymmetric three-dimensional total fields, in translated meridian coordinates, converge to the physical planar ones on any compact subset of the corresponding exterior, uniformly for \(k\in I\). In particular \(\|u_{D_R}\|_{L^2(\partial O_R)}/\sqrt{2\pi R}\) is uniformly bounded by the near-field convergence and the area element \(2\pi(R+x)\,ds\). For the outgoing difference, compute flux on the torus formed by a fixed surrounding meridian curve strictly outside both planar domains. The two fields converge there in \(C^1\) by the interior elliptic estimate after multiplication by \(\sqrt{1+x/R}\), which introduces the bounded potential \(1/(4(R+x)^2)\). Hence
\[
             \frac{\|F_R(k)\|^2_{L^2(S^2)}}{2\pi R}
              \longrightarrow \|F_2(k)\|^2_{L^2(S^1)},              \tag{4}
\]
uniformly in the band. Compactness and continuity give a strictly positive minimum on the right. Equations (3) and (4) prove (1). The [directional asymptotics](large-ring-directional-data.md) also give a positive measured gap on every prescribed nonempty open observation aperture. This argument compares physical solutions and avoids stability assumptions for a Dirichlet inverse at a shell eigenvalue.

## Why the planar ellipses separate one plane wave

For a confocal family choose focal half-distance \(c>0\) and elliptic coordinates
\[
     x=c\cosh\xi\cos\eta,\qquad z=c\sinh\xi\sin\eta .
\]
Take \(0<\xi_i<\xi_o\). If the planar far fields were equal, the inner ellipse's total field would vanish on both coordinate ellipses. With \(q=(kc)^2/4\), use the real periodic angular operator \(-\partial_\eta^2+2q\cos(2\eta)\). It has a complete orthonormal eigenbasis in \(L^2(0,2\pi)\) with smooth eigenfunctions and eigenvalues \(a_j\to\infty\). Projecting the Helmholtz equation in these coordinates gives
\[
 R_j''+(2q\cosh(2\xi)-a_j)R_j=0 .
\]
Both endpoint values are zero. For \(a_j>2q\cosh(2\xi_o)\), integration by parts between the two walls gives the sum of the squared derivative and a positive weighted squared norm equal to zero. The coefficient therefore vanishes there and throughout \(\xi>\xi_i\) by ordinary differential equation uniqueness. The angular profile of the total field belongs to one fixed finite-dimensional space for every exterior ellipse. This reasoning uses the whole angular eigenspace for each repeated eigenvalue. [Coordinate equations for Mathieu functions](https://dlmf.nist.gov/28.32)

On \(\xi\to\infty\) the outgoing field tends uniformly to zero on each ellipse, since the minimum distance to the origin tends to infinity. The axial incident profiles \(e^{ikc\sinh\xi\sin\eta}\) have constant angular \(L^2\) norm \(\sqrt{2\pi}\) and converge weakly to zero. For a smooth test, remove small intervals about the two stationary points of \(\sin\eta\), integrate by parts on the remaining pieces and then let the lengths of the removed intervals tend to zero. Density gives the weak limit for all \(L^2\) tests. The projections of these incident profiles on a fixed finite-dimensional subspace converge strongly to zero. Their distance from that space consequently tends to \(\sqrt{2\pi}\), contradicting uniform scattered decay. The same proof works after rotating both planar sections by a fixed angle: the incident phase then has the form \(t\cos(\eta-\beta)+O(t^{-1})\), uniformly in angle. For equatorial symmetry one can choose the foci horizontal or vertical. [Finite angular projections in Lean](../InverseScattering/FiniteAngularProjection.lean)

For two concentric circular sections of radii \(0<a<b\), the same argument uses ordinary Fourier modes. For \(n^2>k^2 b^2\), integrating the radial equation on the annulus gives \(\int_a^b r|R'_n|^2+(n^2/r-k^2r)|R_n|^2\,dr=0\) at a putative match. So only finitely many angular coefficients can remain, contradicting the oscillating incident on increasingly large circles. In both cases the planar data differ at every \(k>0\). For instance the circular cross-sections of radii 1 and 2 with the same center line, or the confocal sections \(c=1,\ \xi_i=1/2,\ \xi_o=1\), meet all the hypotheses. This is a large-major-radius existence threshold, without a certified numerical value for that threshold.

## Uniformity down to zero and up to contact

For fixed distinct sections and every finite ceiling \(K>0\), the two tori give **different** far fields for all \(0<k\le K\) once \(R\) is sufficiently large. For small \(k\), if they matched, the nonzero axisymmetric physical shell restriction \(u\) would give \(V=\sqrt{R+x}\,u\in H^1_0(G)\) on the planar shell \(G=C_o\setminus\overline C_i\). Substitution in the meridian Laplacian gives
\[
 k^2\int_G |V|^2=\int_G |\nabla V|^2-\int_G \frac{|V|^2}{4(R+x)^2}
 \ \ge\bigl(\lambda_1(G)-1/[4(R-M)^2]\bigr)\int_G|V|^2,
\]
where \(|x|\le M<R\) on the sections. Thus one small interval adjoining zero is excluded for all large \(R\). Use (1) on the remaining positive band. The same low-frequency exclusion holds for any fixed sections; the conclusion over the full band requires planar separation at the frequencies treated by (1). A lower bound on the *normalized trace distance* was proved only on compact positive bands.

The following two family statements give a uniform threshold for **inequality** of the patterns. The far-field difference itself tends to zero as two radii coalesce at fixed frequency, by continuity of the forward problem. A quantitative far-field lower bound uniform over the radii requires a positive minimum thickness.

For one compact interval of circular tube radii \([a_*,b^*]\subset(0,\infty)\), the same threshold \(R_0\) suffices for **all** distinct concentric radii in the interval at once, including pairs approaching each other. For two radii \(a<b\), the planar annular Rayleigh quotient is bounded below by \((a/b)\pi^2/(b-a)^2\), by the one-dimensional Dirichlet inequality on every radial segment and integration in angle. Thus a sufficiently small thickness is excluded uniformly up to \(K\) by the previous energy identity. For the other pairs the radii lie in a compact separated set. The layer estimates are uniform on these smoothly varying circles (rescale their angular parameter to the unit circle). The inverse operators are uniformly bounded by continuity and compactness, and the separated observation curves have uniform clearance. The positive planar data minimum on this compact set gives the result. Low frequencies are excluded uniformly also by extending all planar shell trials into a single containing disk.

The same uniform statement holds at fixed \(c>0\) for confocal parameters in any compact interval \(0<\xi_*\le\xi_i<\xi_o\le\xi^*\). The planar scale factor satisfies \(h^2=c^2(\sinh^2\xi+\sin^2\eta)\le c^2\cosh^2\xi^*\), so the planar shell's first eigenvalue is at least \(\pi^2/[c^2\cosh^2\xi^*(\xi_o-\xi_i)^2]\) by the one-dimensional Dirichlet inequality in \(\xi\). The parametrized ellipses are smooth and uniformly regular and the preceding compactness argument applies away from contact. This yields a class of uniqueness results with both boundaries free in the given families; neither existence nor absence of a simultaneous double resonance in a specific example is assumed.
