# Physical meridians with two equal minima of arbitrarily high order

Fix any integer \(N\ge1\), put \(d=2N\), and take
\[
 C(t)=(t-1)(t-4),\qquad \delta=\frac{1}{4N\,6^{2N}},\qquad
 P(t)=t+\delta C(t)^{2N}.
\]
Use the bounded central component of \(\rho^2<P(-z^2)\) as the actual sound-soft body. Take as second candidate its centered dilate by two. Both are globally analytic surfaces of revolution with a common equatorial mirror and connected exteriors. Their two continued minima have the same abscissa zero, and, on both bodies, the abscissa has exact contact order \(2N\) at each of those minima. The [finite-order comparison](finite-order-meridian.md) distinguishes the two candidates with one axial incident plane wave at every fixed \(k>0\).

To see that the central component closes smoothly and has no neck, on \(-1/4\le t\le4\) one has \(|C(t)|<6\) and \(|C'(t)|<6\). Thus \(|2N\delta C^{2N-1}C'|<1/2\) and \(P'>0\). Also \(P(0)>0\) and \(P(-1/4)<-1/4+1/(4N)\le0\). There is exactly one simple root in that interval below zero. On the real body the section radius decreases strictly with \(|z|\) out to this root, and \(\partial_z P(-z^2)\ne0\) at its two poles. The monotone disks imply strict nesting under dilation.

For imaginary axial height \(h\ge0\), the continued cylindrical radius is \(F(h)=\sqrt{P(h^2)}\). The radicand is positive, and for \(t\ge4\) the derivative \(P'(t)\ge1\). In particular \((F+h)'>0\) everywhere on the continued ray. Rationalizing gives
\[
 x(h)=F(h)-h
 =\frac{\delta (h-1)^{2N}(h+1)^{2N}(h-2)^{2N}(h+2)^{2N}}{F(h)+h}.
\]
At both \(h=1\) and \(h=2\) the denominator is positive. After division by the corresponding centered power, the remaining analytic factor is strictly positive there. Hence the minima are global and have precisely the claimed order, including quartic and higher orders. The centered-dilate abscissa is \(x_L(h)=Lx(h/L)\), so its orders are identical. These are geometric contact orders. The measured field's minimal Puiseux denominator may be a proper divisor of a contact order. [Characteristic contact order in Lean](../InverseScattering/MeridianContactOrder.lean)

The terminal abscissa tends to \(+\infty\) and each profile is algebraic. If the two far fields matched, the paper comparison would recover the same equatorial radius for both obstacles, whereas their radii are \(\sqrt{\delta}\,4^N\) and \(2\sqrt{\delta}\,4^N\). The multiplicities in the shell do not enter this exclusion.
