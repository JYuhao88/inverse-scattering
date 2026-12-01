# The second half-space test for the outer quartic

Let \(D\) be the outer quartic of parameter \(c=1\), with positive-radius wall \(r^2+z-1=r\). At every \(k>0\) and for every one real plane-wave direction, a strictly contained bounded smooth sound-soft comparison \(C\) with connected exterior and the same full complex far field must have wall points on **both open sides** of \(z=-1/2\). The [south stem](quartic-halfspace-test.md) gives the point below. The following north stem gives the point above. At \(k=6\) and either axial incidence, the [certified confinement](outer-quartic-confinement-at-six.md) and [nested contact rigidity](touching-nodal-boundaries.md) reduce every distinct comparison in their stated connected smooth class to strict containment. Thus the two-sided condition applies to every remaining candidate there.

## A stem from the north pole

Let \(h\) be a real horizontal unit vector and set
\[
 f(r)=1+r-r^2,\qquad X(r)=f(r)e_3+iB(r)h,\qquad B^2=f^2-r^2 .
\]
The north pole has \(r=f=1\). The derivative of \(B^2\) there is \(-4\), so a square-root parameter at \(r=1\) gives a local holomorphic curve whose real-wall side consists of real \(r>1\). A choice of sign makes \(B=U-iV\), \(U,V>0\), along \(r=1+it\), \(t>0\), because
\[
 B^2=(2+t^2)(t^2-2it),\qquad UV=t(2+t^2),\qquad
 U^2=V^2+t^2(2+t^2).
\]
In particular \(\delta=tV/U<1\).

A match supplies a zero germ on this curve by real exterior equality and strict separation. In the exterior of \(C\), its scattered field is \(-S_k(\partial_{\nu_C}u_C)\), where \(u_C\) is the physical **total** field and \(\nu_C\) points out of the solid. To see the sign, extend \(u_C\) by zero inside \(C\) and subtract the incident wave. Integration by parts gives a distributional Helmholtz source \(+\partial_{\nu_C}u_C\,dS\), while \((\Delta+k^2)\Phi_k=-\delta\). Entire outgoing uniqueness then gives the stated layer formula. Write \(y\) for a real source on \(\partial C\), \(a=h\cdot y\), \(q=|y|^2\), \(Z=1+2y_3\). Its squared complex distance is
\[
 Q_y=(X-y)\cdot(X-y)=(r+1)+q-Zf-2iBa.
\]
Along the vertical stem,
\[
 \operatorname{Re}Q_y-\frac VU\operatorname{Im}Q_y
     =2+q-\delta-Z(1+t^2+\delta).
 \tag{1}
\]
If the source wall lies in \(z\le-1/2\), the right side is at least one. At the starting pole, the real squared distances are strictly positive. All finite stems therefore have uniform nonzero radicands on the compact source wall, so the physical outgoing roots lift continuously and the single-layer integral is locally holomorphic. The same wall-zero identity holds along the stem by analytic continuation. [Holomorphic layer continuation](complex-escape.md)

## A turning segment, including sources on the plane

At any sufficiently large \(t\), leave the stem along \(r=x+it\), \(-t/2\le x\le1\). Uniformly on this segment,
\[
 \operatorname{Re}f=t^2+1+x-x^2\gtrsim t^2,\qquad
 \operatorname{Im}f=(1-2x)t,\qquad B=f+\tfrac12+O(t^{-1}).
\]
The last identity follows from \(B=f\sqrt{1-r^2/f^2}\) with the root near one, since \(r^2/f=-1+O(t^{-1})\) and \(|f|\gtrsim t^2\). It agrees with the stem's \(\operatorname{Re}B>0\) determination at the joint. Put \(w=\operatorname{Im}B/\operatorname{Re}B\). The combination which eliminates the transverse source coordinate is now
\[
 \operatorname{Re}Q_y+w\operatorname{Im}Q_y
   =x+1+q+wt-Z\bigl(\operatorname{Re}f+w\operatorname{Im}f\bigr).
 \tag{2}
\]
Here \(w=O(1)\) and \(\operatorname{Re}f+w\operatorname{Im}f=|f|^2/\operatorname{Re}f+O(1)>0\) uniformly. Also
\[
 x+wt
  =\frac{(1-x)t^2+x(3/2+x-x^2)}
          {t^2+3/2+x-x^2}+O(t^{-2})\ge -O(t^{-2}).
\]
Indeed the first numerator term is nonnegative; the second is nonnegative for \(x\le-1\) and bounded below on \([-1,1]\). Thus for all \(Z\le0\), (2) is bounded below by \(1/2\) at large \(t\). In particular \(1\lesssim|Q_y|\lesssim t^2\) on the segment, uniformly in \(y\). On either distance sheet the outgoing kernel is bounded by \(O(\exp(Ckt))\). Integrating against the fixed finite physical Neumann density retains this bound.

For \(d\cdot h\ne0\), stop the horizontal segment at \(x=0\). Then \(\operatorname{Im}f=t\), \(\operatorname{Re}B=t^2+O(1)\), and \(\operatorname{Im}(d\cdot X)=(d\cdot h)t^2+O(t)\). For \(d\cdot h=0\) and \(d_3\ne0\), instead stop at \(x=-t/2\), where \(\operatorname{Im}(d\cdot X)=d_3t(t+1)\). In each case use the original path or its complex conjugate to make the incident modulus grow at least as \(e^{c_dkt^2}\) for some \(c_d>0\). Both paths are available from the real wall germ, and conjugating the observation coordinates preserves all nonzero-distance estimates for real sources. The physical outgoing integral on the conjugate path is obtained by lifting its own outgoing distance roots. For purely horizontal incidence one can choose \(h=-d\) to ensure growth. The kernel bound contradicts the wall identity. This proves the strict point-above conclusion, including the case where the comparison has sources on the plane.

Strict containment is unnecessary for this height-only test. If the comparison wall lies in \(z\le-1/2\) then the entire closed comparison lies there. The quartic's north pole is its unique highest point, since \(f(r)\) decreases for \(r\ge1\). A small cap around it is a regular height graph, approached from above by vertical rays that avoid both bodies. Thus equality on the unbounded common exterior gives the same nodal germ. Combined with the corresponding unrestricted south test, a match anywhere must straddle \(z=-1/2\).

## A directional localization of north obstructions

The directional north test applies for any incidence and **every** horizontal unit \(h\) under strict containment. Define the limiting line \(\Lambda_h=\{y:y_3=-1/2,\ h\cdot y=0\}\). On the turning segments one has
\[
 Q_y=(r^2-r)(Z+2ia)+r+O(1)
\]
uniformly for sources on a fixed compact wall. If the wall misses \(\Lambda_h\), then \(|Z+2ia|\) has a positive minimum there and the whole large segment clears. For the exceptional choice \(d_3=d\cdot h=0\), simultaneous avoidance of both the limiting line and all stem circles persists for nearby horizontal directions. Indeed it is uniform on a compact initial stem by compactness and at large parameters by the leading nonzero coefficient above, with the stem as the \(x=1\) endpoint. Choose a nearby direction with nonzero \(d\cdot h\) and apply the same growth argument. Consequently a match must either have a source on \(\Lambda_h\) or meet a north-stem characteristic circle \(Q_y(1+it)=0\) for some \(t>0\). Each such finite contact satisfies
\[
 Z=\frac{2+q-\delta}{1+t^2+\delta}>0,\qquad
 a=\frac{t(1+Z)}{2U}>0,\qquad
 4a^2(1+q)\le Z(1+Z)^2 .
\]
The last bound uses \(U^2\ge t^2(t^2+2)\) and \(Z(t^2+2)\ge 1+q\). This gives a necessary geometric source-location test in addition to the two strict height requirements. It uses the actual radiating layer with its physical wall density. The conclusions restrict a strictly smaller smooth candidate but do not rule out every wall that crosses the specified plane and meets the directional test.

The persistent Danus verifier accepted the standalone two-sided exclusion and the directional north test. The numerical \(k=6\) confinement is a separate certificate. [Native fact](../experiments/danus/single-wave-uniqueness/quartic-north-stem-review/1606d7f68637f44c.md) · [Review receipt](../experiments/danus/single-wave-uniqueness/quartic-north-stem-review/receipt.json)
