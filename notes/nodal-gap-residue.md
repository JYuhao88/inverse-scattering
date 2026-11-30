# A contour test on the actual gap between two analytic walls

Fix a smooth inner obstacle with connected exterior, analytic in a patch. Use real orthonormal coordinates \((z,t,y)\) with the inner patch \(y=f(z,t)\) and its exterior above. Take a holomorphic neighborhood of a real patch across this wall on which **every** classical zero-Dirichlet exterior Helmholtz field extends for every positive frequency. The [harmonic lift and Baire argument](near-tangent-analytic-walls.md#a-common-holomorphic-neighborhood-for-every-frequency) gives such a neighborhood around a chosen inner point. Consider an outer patch \(y=g(z,t)\), belonging to a smooth strictly enclosing obstacle with connected exterior; require both holomorphic graph patches used below to lie in this common neighborhood, connected to their real patches. All dot products of complex normals below are bilinear.

Suppose first the two walls are symmetric locally across \(t=0\), so both transverse first derivatives vanish on that complex slice. On a closed upper half-disk \(D_r^+\) in the complex \(z\) plane set
\[
 H(z)=g(z,0)-f(z,0),\qquad V(z)=1+f_z(z,0)g_z(z,0).
\]
The real graphs are ordered so \(H>0\) on \([-r,r]\). Require the graphs holomorphic slightly beyond the closed disk, and \(H\ne0\) on its upper semicircle \(C_r\). Use a chart sufficiently close to the common horizontal tangent of the reference walls that both complex normals have nonzero squared length. If a plane wave had the same full complex far fields for both obstacles, then
\[
 \int_{-r}^{r}\frac{V(x)}{H(x)}\,dx
    =-\operatorname{Re}\int_{C_r}\frac{V(z)}{H(z)}\,dz
    \ \le\ \pi r\sup_{C_r}|V/H| .                                      \tag{1}
\]
The semicircle runs from \(r\) to \(-r\). Violation gives an all-frequency exclusion for this pair whenever the common holomorphic neighborhood is certified independently of the frequency. The test uses only the two wall graphs once such a neighborhood is known.

## The residues at a matched pair of walls

Rellich makes the actual inner total field vanish on the real outer patch. Its analytic continuation has zero trace on both complex patches, by the identity theorem. At a simple zero of \(H\), put \(p=f_z, q=g_z, W=(1+pq)/(q-p)\). This \(W\) is the residue of \(V/H\). The bilinear determinant of the two normals is \((q-p)^2\). Thus their squared angle invariant is
\[
 J=\frac{(1+pq)^2}{(1+p^2)(1+q^2)}
   =\frac{W^2}{1+W^2}.
\]
The [transverse jet argument](near-tangent-analytic-walls.md#a-complex-angle-forced-by-the-helmholtz-equation) gives real \(J\in[0,1]\). Here \(J\ne1\), so \(W^2=J/(1-J)\) is a nonnegative real number. The residue \(W\) must be real. [Lean residue calculation](../InverseScattering/WallResidue.lean)

At a multiple zero, the full holomorphic graphs have the same tangent hyperplane with nonisotropic normal. The field factors by both defining functions. Indeed divide first by \(y-f\) using the graph coordinate and the zero trace. On \(y=g\), the remaining holomorphic factor vanishes on the open set where \(g-f\ne0\), hence on the whole graph germ. Dividing again is therefore legitimate. The graphs are distinct germs since their real gap is positive on the diameter. The first nonzero homogeneous Taylor polynomial of the field would be harmonic and divisible by the square of the common tangent form \(L\). If \(L^q P\) is its factorization with maximal \(q\ge2\), the coefficient of \(L^{q-2}\) in its Laplacian, restricted to \(L=0\), is \(q(q-1)(\nabla L\cdot\nabla L)P|_{L=0}\), nonzero. This contradiction excludes every multiple zero. Lean proves the corresponding polynomial uniqueness for an arbitrary constant principal matrix with nonzero normal entry, including all mixed derivatives. [Polynomial Cauchy uniqueness](../InverseScattering/TangentWallJet.lean) The physical field germ itself is nonzero by exterior continuation and the incident plane wave at real infinity.

All interior poles are consequently simple and have real residues. The residue theorem makes the real part of the whole boundary integral zero, proving (1). No count or localization of the complex roots inside the contour is necessary.

## A neighborhood of each isolated analytic meridian contact

Let \(g_0\) be a limiting outer graph, with \(g_0-f\ge0\) on the real patch. On \(t=0\), suppose \(H_0=g_0(\cdot,0)-f(\cdot,0)\) has an isolated zero at \(0\). The two limiting real graphs are tangent there, and coordinates in their common mirror plane may be rotated to make the tangent plane horizontal. Shrink the complex graph domain around this point so it lies in the common physical neighborhood. Choose \(r>0\) so \(H_0\) has no other zero on the closed disk and \(V_0\) is positive on the real diameter.

All sufficiently close holomorphic outer graphs in this mirror class, strictly enclosing the fixed inner obstacle, give different far fields at every \(k>0\) and every incident direction. Here closeness is uniform on a fixed slightly larger complex graph polydisk; Cauchy's bounds then control the derivatives on the smaller one. No analytic deformation parameter or rate of opening is required. To see this, consider any sequence of such outer graphs tending to \(g_0\). The arc terms in (1) stay bounded by uniform convergence and clearance of \(H_0\). The real integrals diverge to \(+\infty\) by Fatou's lemma: their nonnegative integrands tend off the origin to \(V_0/H_0\), whose integral is infinite at the zero. Quantitatively, if the real zero has order \(m\ge2\) and \(\delta=\|g-g_0\|_\infty>0\), then near zero \(0<H(x)\le\delta+C|x|^m\), while \(V\ge c>0\). Integrating over \(|x|\le\delta^{1/m}\) gives a lower bound proportional to \(\delta^{-(m-1)/m}\). Both estimates hold independently of the frequency and of the incident field. [Moving-wall integral divergence and contour domination in Lean](../InverseScattering/GapIntegral.lean)

This covers strictly nested coaxial bodies near a limiting meridian contact of any finite order, including a contact on the axis. Any common meridian plane through the contact point is a mirror plane (at an off-axis point use the plane through that point and the axis). The argument uses the full three-dimensional equation and applies at axial poles. Elsewhere on the obstacles neither analytic geometry nor mirror symmetry is needed if the two local mirror patches and strict nesting hold. The conclusion concerns a neighborhood in the specified holomorphic topology and does not supply a universal physical gap threshold.

## A moving section for walls without a common mirror

The same test works on a holomorphic curve \(t=T(z)\), real on the diameter, along which \(g_t=f_t=s\). Now write \(p=f_z, q=g_z\) on this curve, and take
\[
 H=(g-f)(z,T(z)),\qquad V=(1+s^2+pq)/\sqrt{1+s^2}.
\]
The square root uses its positive real branch near the horizontal tangent. Then \(H'=q-p\), and the Gram determinant is \((1+s^2)(q-p)^2\). At a simple root one has the same relation \(J=W^2/(1+W^2)\) for the residue \(W=V/H'\); at a multiple root the two tangent hyperplanes coincide. The previous proof gives (1) with these \(H,V\).

For example suppose \((g_0-f)_{tt}(0,0)>0\). The critical equation \((g-f)_t(z,T_g(z))=0\) supplies such curves for all holomorphic perturbations sufficiently close to \(g_0\) on the fixed polydisk. Take a small circle in the \(t\) plane about zero isolating the simple critical root at \(z=0\). After shrinking the \(z\) disk, Rouché's theorem gives exactly one root inside for each \(z\) and all close perturbations. Its contour formula as the first moment of the logarithmic derivative gives holomorphy and convergence to \(T_0\). Conjugation and uniqueness give real values for real \(z\). If \((g_0-f)(z,T_0(z))\) has an isolated zero, the arc terms are again bounded while the real integrals diverge by Fatou. An isolated contact in the real two-dimensional tangent plane suffices for this last condition. This excludes nearby arbitrary, possibly asymmetric outer walls in the same analytic topology. The case of arbitrary separated walls still lacks a common reachable contour with a verified inequality.

## Both real walls can vary

The same local exclusion holds when the inner and outer graphs both vary near fixed limiting analytic graphs \(f_0,g_0\). Use a fixed real chart in which each actual inner exterior lies above its graph, and assume holomorphic uniform convergence on a fixed complex neighborhood (it suffices to work on smaller compact polydisks). In the mirror case both graphs satisfy the slice condition. In the moving-section case use the critical equation for their gap. A common complex neighborhood for all the *varying* inner fields follows from quantitative analytic boundary regularity, as follows.

For an inner graph \(y=f(z,t)\), first take the harmonic lift in a fourth real variable \(b\). Flatten by \(Y=y-f(z,t)\). On a fixed half-ball \(Y>0\) the operator on the flattened field is
\[
 \partial_{zz}+\partial_{tt}+\partial_{bb}
 +(1+f_z^2+f_t^2)\partial_{YY}
 -2 f_z\partial_{zY}-2 f_t\partial_{tY}-(f_{zz}+f_{tt})\partial_Y .
\]
The Dirichlet condition is on the fixed flat face. On smaller polydisks Cauchy estimates give uniform analytic coefficient bounds, and on the real chart the reciprocal of its normal coefficient is at most one. The local \(H^2\) estimate for the limiting flattened operator holds uniformly for nearby ones: apply it with the limiting operator and absorb the operator difference, whose norm from \(H^2\) to \(L^2\) tends to zero. The localized test functions and the boundary operator are the same for all these estimates. In the proof of the analytic boundary estimate, the constants depend continuously on this second-order estimate, the chart radius, the inverse normal coefficient and the analytic coefficient bounds. Thus on a smaller fixed half-ball the lifted solutions satisfy \(\|D^j u\|_{L^2}\le M_u C^{j+1}j!\) with a common \(C\). Sobolev embedding on a smaller half-ball, using a fixed number of extra derivatives, gives the same factorial estimate pointwise with a possibly larger common \(C\). Taylor expansion from the flattened origin gives a complex polydisk of fixed radius \(R\). Shrink the physical polydisk about the limiting contact so that \(|y-f(z,t)|<R\) for all nearby inner graphs, using \(f\to f_0\) and \(f_0(0)=0\). Restrict to \(b=0\) and shrink the tangential chart so both varying graph patches lie in this physical polydisk and their real exterior values agree with the physical solutions. Only \(M_u\) depends on the field or frequency. [Costabel–Dauge–Nicaise, Chapter 2, Proposition 2.6.7, Remark 2.6.8 and the proof of Theorem 2.7.1](https://costabel.perso.math.cnrs.fr/publis/CoDaNi_Analytic_Part_I.pdf)

With this domain in hand, apply (1) to the moving pair. The gaps and the derivatives on the smaller polydisk converge to those of the limiting pair. The positive real integral diverges and the arc term stays bounded. Consequently **a pair of distinct coaxial analytic wall germs with isolated, ordered meridian contact has a neighborhood in the two-wall analytic topology in which no strictly nested pair matches**, simultaneously for all frequencies and directions. This also applies to the moving-section class above without a common mirror. Neither the exterior shapes away from the chart nor the multiplicities at the tested frequencies enter the estimate.
