# Size of convex enclosures at any positive frequency

Fix a bounded smooth sound-soft obstacle \(D\) with connected exterior. Choose the origin in \(D\). There are constants \(a,C_D>0\) depending on the inner obstacle and origin such that **every matching smooth strictly enclosing convex obstacle** \(O\) satisfies
\[
 R=\max_{x\in\bar O}|x|,\qquad
 H=\max_{x\in\bar O}(|x|-d\cdot x)
       \ \le\ C_D\,[1+\log(2+R/a)] .                                      \tag{1}
\]
The bound holds uniformly over all positive wavenumbers, all incident directions \(d\) and all such convex walls, including for trapping \(D\). Here \(H\) measures excess optical path relative to propagation along the incident direction. In particular, **for axial incidence with a common equatorial reflection, the diameters of all matching convex outer obstacles have one finite upper bound**. This includes arbitrarily eccentric outer shapes and requires no upper curvature bound. The proof uses a plane section of the measured zero wall.

## An arc away from the source

Use the equivalent volume source \(g_{k,d}\) supported in a fixed ball \(B_a\) about the origin, with \(\|g_{k,d}\|_1\le C(1+k)\). Its outgoing free potential represents the physical scattered field outside \(B_a\). Increase \(a>0\) if necessary. The construction uses the two far exterior cutoffs of the Cardoso–Vodev resolvent estimate and works with trapping. [Construction and primary reference](trapping-exterior-support.md)

Put \(F(x)=|x|-d\cdot x\). Take a plane through the origin, \(d\) and a maximizer of \(F\), extending the span to a plane in the collinear case. The maximum is attained on the outer boundary since \(F\) is convex. The planar section is a compact convex body whose interior contains the origin, with a smooth closed boundary curve. Its plane intersects the outer surface transversely, since any outer tangent plane supports the body and cannot contain the origin. At the downstream intersection with the ray in direction \(d\), \(F=0\). Along an oriented section arc from there to a maximizer, choose the portion \(I\) from the **last** crossing of \(H/2\) to the maximizer. For its arclength parametrization \(X(t)\) and tangent \(T=X'\), throughout \(I\) we have \(r=|X|\ge H/4\). Write
\[
      f=(X/r-d)\cdot T,\qquad \int_I f\,dt=H/2 .
\]
It suffices to consider \(H\ge16a\).

The variation of \(T\) is at most \(2\pi\), by convexity, and that of \(U=X/r\) is also at most \(2\pi\), since the polar angle winds once monotonically about an interior point. Consequently \(\operatorname{Var}(f)\le6\pi\). The arclength of the curve inside a disk of radius \(s\) is at most \(2\pi s\): its portions inside the disk contribute to the perimeter of the convex intersection, bounded by the perimeter of the disk by monotonicity. Dividing \([H/4,R]\) into dyadic shells gives absolute constants in
\[
     \int_I dt/r\ \lesssim\ 1+\log(4R/H),
     \qquad
     \int_I dt/r^2\ \lesssim\ H^{-1}.
\]

## A variable weight and one integration by parts

For \(|y|\le a\) let \(r_y=|X-y|\), \(U_y=(X-y)/r_y\), \(F_y=r_y-d\cdot X\) and \(f_y=F_y'=(U_y-d)\cdot T\). We have \(r_y\ge r/2\) and \(|f_y-f|\le 2a/r\). Also \(\operatorname{Var}(f_y)\) is bounded by an absolute constant uniformly in \(y\). To see this, the derivative of \(x\mapsto x/|x|\) is \((1-\hat x\otimes\hat x)/|x|\). Comparing derivatives at \(X\) and \(X-y\) bounds \(|(U_y-U)'|\le C a/r^2\). The second dyadic estimate and the variation bounds above give the assertion.

Take \(b(t)=4a/r(t)\) and the real absolutely continuous weight \(w=(f-b)_+\). Then
\[
     \int_I w\,dt\ge H/2-Ca[1+\log(4R/H)] .                             \tag{2}
\]
Where \(w>0\), \(f_y\ge b/2\), \(w/f_y\le2\), and \(r_y f_y\ge a\). Set \(Q_y=w/(r_y f_y)\) there and zero elsewhere. This extension is absolutely continuous: one may use \(\max(f_y,b/2)\) in the denominator throughout the finite interval. Its supremum is at most \(C/H\). On the positive set the product rule and the preceding inequalities give
\[
   \int_I |Q_y'|\,dt
     \le C\int_I dt/r^2+
        C a^{-1}\bigl(\operatorname{Var}(f)+\operatorname{Var}(b)
                              +\operatorname{Var}(f_y)\bigr)
     \le C(H^{-1}+a^{-1}).
\]
Indeed \(\operatorname{Var}(b)\le4a\int_I dt/r^2\). On the zero set the derivative of the absolutely continuous \(Q_y\) is zero almost everywhere. Now \(w/r_y=Q_y F_y'\) everywhere. Integrate against \(e^{ikF_y}\), using its derivative and retaining both endpoints. This bounds the weighted integral of the outgoing kernel with the incident phase removed by \(C(H^{-1}+a^{-1})/k\), uniformly in the source point. The smooth version of the endpoint inequality is verified in Lean. The positive-part weight here uses the absolutely continuous interval formula. [Endpoint inequality](../InverseScattering/TransverseOscillatoryIntegral.lean)

At a match the physical inner total field is zero on the entire outer arc, and the incident wave has modulus one. Remove its phase and test with \(w\). The left side is \(\int_I w\); the outgoing source estimate gives an upper bound \(C_D(1+k)(H^{-1}+a^{-1})/k\), bounded independently of \(H,R\) for \(k\ge1\). Combining with (2) proves (1) in this range. For \(0<k\le1\), just evaluate at the point attaining \(H\), with \(|x|\ge H/2\); its scattered field has modulus at most \(C_D/(H/2-a)\), whereas a match needs modulus one. This gives a uniform low-frequency bound on \(H\) as well.

## Consequences for candidate shapes

* If \(O\) is invariant under reflection across the plane \(d^\perp\) through the chosen origin, reflect a point of maximum radius so that \(d\cdot x\le0\). Thus \(H\ge R\), and (1) bounds the diameter independently of the wavenumber. A fixed center of inversion works for every incident direction. In particular a coaxial body of revolution with an equatorial mirror has that center at the intersection of its axis and mirror, provided this point lies inside the convex body. For candidates invariant under this fixed symmetry, any choice of that center inside the outer wall suffices for the proof; the equivalent source ball can be centered there even when the inner obstacle avoids the center.
* A uniform diameter bound also holds if \(\operatorname{diam}(O)\le M r_{\rm in}(O)\) for a fixed \(M<\infty\). The largest inscribed ball has transverse reach at least \(R/M\) from the line \(\mathbb R d\). At such a point \(F=|x-(d\cdot x)d|^2/(|x|+d\cdot x)\ge R/(2M^2)\). The inball center is free to move.
* If matching convex enclosures have \(R\to\infty\), then after rotating their incident directions to one axis and scaling by \(1/R\), they converge in Hausdorff distance to the downstream unit segment, at rate \(O_D(\sqrt{[1+\log(2+R/a)]/R})\). Indeed the squared transverse component is at most \(2RH\), and any negative axial component has magnitude at most \(H\). For the reverse inclusion, a point of outer radius \(R\) tends after normalization to the downstream endpoint, and convexity includes the segment from the origin to that point.

The result bounds the size of candidates in the mirror problem. It leaves the trace test for a bounded convex enclosure at a particular multiple shell eigenvalue open.
