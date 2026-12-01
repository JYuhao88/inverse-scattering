---
fact_id: 1ebe0c47adbffd82
problem_id: single-wave-uniqueness
author: quartic-south-axis-obstruction-independent-review
predecessors: []
glossary_introduces: {}
external_refs: []
---

## statement
Let c>0 and let D be the bounded positive radial outer quartic in R³ whose wall satisfies r²+z−c=r, with r=|x| and z=x₃. Fix any k>0 and either single axial traveling plane wave exp(ikσ z), σ=±1. Let C be any nonempty bounded connected C∞ sound-soft obstacle with connected exterior and closure(C) compactly inside open D. If its full complex outgoing far field equals that of D at this same experiment, then ∂C contains a point on the actual rotation axis at height strictly below −1/2. No initial rotational, convex, analytic or topology hypothesis on C is imposed beyond the stated smooth-domain conditions. In particular a smooth candidate disjoint from the axis, or with only axial wall contacts at heights at least −1/2 and with arbitrary off-axis lobes, cannot match.

## proof
The outer radius in angular direction \(\omega\) is the unique positive simple root of \(r^2+(\omega_3-1)r-c=0\). Thus \(D\) is a real analytic radial solid with connected exterior. At a strict match the two physical total fields agree on the exterior of \(D\) by Rellich and unique continuation; since \(\overline C\subset D\), the total of \(C\) is analytic through the actual outer wall and zero there. The axial incident wave and \(D\) are invariant under all rotations about its axis \(e_3\), so the total of \(C\) has this invariance in the far zone by equal data and Rellich. The infinitesimal rotation derivative continues as zero through \(X_C\) since it solves Helmholtz. On the wall it equals \((X\cdot\nu_C)\partial_{\nu_C}u_C\). The physical normal derivative cannot vanish throughout an open wall patch, since with zero Dirichlet trace this would give a zero Helmholtz continuation by extension by zero and unique continuation, contradicting the incident far field. Hence the rotation vector \(X=e_3\times x\) is tangent everywhere and its flow preserves \(C\). The actual Neumann density \(g\) and the physical field are rotational. In the physical outgoing representation \(s_C=-S_k g\), \(g\) is the normal derivative of the TOTAL field, with obstacle-outward normal. This follows by extending the total by zero in \(C\) and subtracting the entire incident plane wave: integration by parts gives Helmholtz source \(+g\,dS\), whereas the fundamental outgoing kernel has source \(-\delta\), and any entire homogeneous outgoing remainder is zero.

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
At the lower real diagonal the distance product is \(\zeta-Z\), and the exterior Cauchy formula for \(H_-=O(1/Z)\) gives the true outgoing axial value. Off the diagonal the integrand solves the axisymmetric Helmholtz equation, since its distance square is \((\zeta-z)^2+\rho^2\). The regular analytic axisymmetric solution near the diagonal is determined by its axial values by the Taylor recurrence in \(\rho^2\). This identifies (1) with the physical germ. The two roots start with principal choices in \(\zeta-s\) and \(\zeta-t\) and may be lifted along later paths avoiding zeros.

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
