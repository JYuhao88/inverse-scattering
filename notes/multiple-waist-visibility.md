# One plane wave and the number of star-shaped pieces of an inner obstacle

For each integer \(N\ge2\) there is a smooth real analytic sound-soft body of revolution \(O_N\), symmetric about the equator, with the following property. If a smooth \(D\Subset O_N\) with connected exterior has the same complex far field as \(O_N\) for one incident plane wave at one positive wavenumber, it takes **at least \(N\) points** of \(\overline O_N\) to see all of \(\overline D\) by line segments in \(\overline O_N\). Here a guard at \(c\) sees \(y\) when \([c,y]\subseteq\overline O_N\). Consequently no strictly nested obstacle that is a union of fewer than \(N\) star-shaped pieces can match, including non-star-shaped obstacles. The pieces can overlap, their star centers are arbitrary and \(D\) need have no symmetry. The construction depends on \(N\).

## An analytic meridian with separated marked heights

Put \(h=1/N\), \(s=-(N-1)h/2\), and \(z_j=s+jh\), \(0\le j<N\). For a small positive \(\epsilon<1/10\), take
\[
\begin{split}
 B(z)&=1+\epsilon^2-\cos(2\pi(z-s)/h),\\
 F(z)&=\sqrt{1-z^2}\left[\frac1{100}
       +2\cos^{200}(\pi(z-s)/h)+10^{-4} B(z)^{\sqrt2}\right].
\end{split}
\]
Use the positive real branch on \((-1,1)\) and revolve \(0\le\rho<F(z)\) there. Periodicity and \(2s/h\in\mathbb Z\) make \(F\) even. The factor in brackets is positive and real analytic through the two poles. Its square times \(1-z^2\) has simple zeros at the poles, giving a smooth real analytic boundary and a body with connected exterior. All marked heights have \(|z_j|<1/2\), and \(F(z_j)>\sqrt3\).

At all four heights \(z_j\pm h/8,z_j\pm h/4\) the section radius is less than \(1/50\). In fact \(\cos^2(\pi/8)=(2+\sqrt2)/4<7/8\), so the contribution from the cosine power is at most \(2(7/8)^{100}<1/1000\). The branched contribution is less than \(9/10^4\) since \(0<B<3\). These heights lie strictly between the poles.

Fix a horizontal unit vector \(e\) and the \(N\) real marks \(p_j=(F(z_j)e,z_j)\). Choose \(\epsilon\) small enough, depending on \(N\) alone. At a match each \(p_j\) has distance at most \(h/64\) from \(\overline D\). Here are details of the uniform choice before \(D,k,d\) are specified. Above \(z_j\), \(B\) has a simple zero a distance \(t=h\operatorname{arcosh}(1+\epsilon^2)/(2\pi)\) up the imaginary axis. Approach it from below, circle it once at radius \(t/4\), and return. The loop is in \(|z-z_j|<2t\), away from the lower zero and all other zeros. As \(\epsilon\downarrow0\), the analytic unbranched radius on this disk converges uniformly to its real marked value in the sense of vanishing displacement, and \(\sup |B|\to0\). The modulus of the branched power on every sheet is \(|B|^{\sqrt2}\). There are finitely many marks, so take one positive \(\epsilon\) for which every spatial image of every repeated traversal stays within \(h/300\) of the corresponding mark. If the clearance were greater than \(h/64\), the physical inner total field would extend holomorphically to a complex ball of radius greater than \(h/192\). The zero identity on the outer meridian therefore continues all around the loop. At the initial real height the nonzero correction multiplied by \(\exp(2\pi i\ell\sqrt2)\) gives infinitely many distinct zeros in a compact subdisk of the complex horizontal line. The whole outward horizontal ray must be zero, contradicting the unit incident wave and outgoing decay. [Physical layer and irrational-orbit proof](irrational-outer-meridian.md#a-loop-that-produces-infinitely-many-zeros-on-a-horizontal-line)

## Two narrow sections constrain each guard

Choose nearest points \(y_j\in\overline D\) to the marks. Each has \(|(y_j)_z-z_j|\le h/64\) and \(y_j\cdot(e,0)>1\). Suppose a guard \(c\) sees \(y_j\) and \(c_z\ge z_j+h/3\). Its line segment to \(y_j\) crosses the two sections at \(w_1=z_j+h/8\) and \(w_2=z_j+h/4\), where the absolute horizontal projection on \(e\) is less than \(1/50\). The projection \(a(z)\) along the line is affine, hence
\[
     a((y_j)_z)=(1+t')a(w_1)-t'a(w_2),\qquad
     0\le t'=\frac{w_1-(y_j)_z}{w_2-w_1}
                   \le\frac{h/8+h/64}{h/8}=9/8 .
\]
This gives \(|a((y_j)_z)|<(1+2\cdot9/8)/50<1\), a contradiction. The same two-section argument in decreasing height excludes \(c_z\le z_j-h/3\). Thus every guard who sees \(y_j\) has height in \((z_j-h/3,z_j+h/3)\). These \(N\) intervals are pairwise disjoint. Each guard sees at most one of the \(N\) witness points. In particular a cover of \(D\) by finitely many star-shaped subsets of \(D\) supplies a guard cover of \(\overline D\) by taking closures and passing to limits along segments. This proves the claimed obstruction. [Affine extrapolation and guard counting in Lean](../InverseScattering/MeridianVisibility.lean)

This is an exact trace exclusion at every positive wavenumber via the [shell matching equivalence](shell-matching.md). The argument compares the number of visible pieces with a chosen integer. It does not supply a common bound on that number for all smooth inner obstacles of one fixed outer wall.
