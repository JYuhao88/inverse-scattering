# A logarithmic comparison at the critical Schwarz tail

Use the [axial Schwarz meridian setup](monotone-schwarz-meridians.md): two smooth sound-soft bodies with connected exteriors, a common axis and equatorial mirror, and regular analytic outermost equatorial wall germs. Order distinct equatorial radii from narrower to wider. Suppose the narrower characteristic branch has endpoint \(x=-\infty\). In the variables \(s=x_0-x\ge0\) of the [incoming-wave comparison](incoming-wave-cone.md), let its height be \(m(s)\) and define
\[
 r_m(s)=x_0+m(s)-s.
\]
Assume that the strictly increasing positive analytic branch has \(r_m(s)>0\) for all \(s\). The wider branch has the same analytic and monotone continuation hypotheses and can have a finite or infinite endpoint.

**The bodies have different full complex far fields at every positive frequency for one axial plane wave** if the narrower wall satisfies one of the following conditions.

- The function \(r_m\) is unbounded.
- The function \(r_m\) is bounded and \(\limsup_{s\to\infty} s\sqrt{r_m(s)}/\log(2+s)=\infty\).
- The function \(r_m\) tends to zero but along a sequence \(s_n\to\infty\) has \(r_m(s_n)\ge e^{-Cs_n}\) for some fixed finite \(C>0\).

In particular these cases apply at the critical slope \(m(s)/s\to1\). A positive finite upper limit of the continued cylindrical radius satisfies the second condition. The result also allows an upper bound with subsequential decay to zero, provided the indicated lower rate holds along a subsequence.

## Two exact comparisons for the physical Goursat field

After the physical continuation and finite staircase construction as above, put
\[
 r=x_0+y-s=2\rho,qquad \lambda=k/2,qquad V=\lambda^2+\frac1{4r^2}.
\]
On the triangle \(s\ge0,\ y\ge m(s)\), the real part \(U\) of the gauged total field satisfies \(U_{sy}=VU\), with zero wall data and physical characteristic data \(\phi\) on \(s=0\). For incidence \(e^{ikz}\), \(\phi'(y)\sim c\sqrt y e^{\lambda y}\) with \(c>0\). The opposite axial direction follows by the mirror. Write \(U=U_+-U_-\) by splitting \(\phi'=g_+-g_-\) into nonnegative parts and integrating each from the initial zero at \(y=m(0)\). The split solutions are real Volterra solutions with zero wall data. They satisfy \(U_\pm\ge0\) because the seed integrals and kernel are nonnegative. Their derivatives \(D_\pm=\partial_y U_\pm\) satisfy
\[
 D_\pm(s,y)=g_\pm(y)+\int_0^s V(l,y)U_\pm(l,y)\,dl .
\]
In particular \(D_+\) is nondecreasing in \(s\) at each fixed height while the slice is active. Only the physical field needs holomorphic continuation. The two artificial solutions use the real integral equations on each compact subtriangle. [Physical seed, staircase continuation, and positive kernel](incoming-wave-cone.md#positive-and-negative-parts-of-the-characteristic-data)

For the negative seed, choose a fixed \(d_0>0\), put \(S=s+d_0\), \(T=y+x_0+d_0\), and \(J=\sqrt{ST}\), so \(T-S=r>0\). The function
\[
 H(s,y)=\sqrt r\,\frac{\sinh(kJ)}{J}
\]
is positive and solves \(H_{sy}=VH\). In fact, for \(f(J)=\sinh(kJ)/J\),
\[
 (\sqrt r f(J))_{ST}
 =\sqrt r\left(\frac{f''}4+\frac{f'}{2J}+\frac{f}{4r^2}\right),
 \qquad f''+2f'/J=k^2 f.
\]
Also \(H_y>0\) since \(f,f'>0\) for \(J>0\). The negative seed derivative \(g_-\) is compactly supported. A fixed multiple \(C H_y(0,y)\) dominates it there. Comparison of the Volterra equations for \(C H\) and \(U_-\), with nonnegative wall difference and seed derivative difference, gives \(U_-\le CH\) and \(D_-\le C H_y\). The derivative estimate is
\[
 e^{-\lambda(s+y)}D_-(s,y)
 \le C\frac{\sqrt r}{J}\left(1+\frac1r\right)
            e^{-\lambda(\sqrt T-\sqrt S)^2}.                             \tag{1}
\]
Here \(J_y=J/(2T)\le1/2\) and \(kJ=\lambda(S+T)-\lambda(\sqrt T-\sqrt S)^2\). This comparison remains valid up to each finite part of the singular line's complement. It uses no common upper bound for \(V\) on the full triangle.

For the positive seed take a radius \(R>0\) with \(r_m(l)\le R\) on a horizontal parameter interval \([0,L]\). Enlarge a fixed lower bound for \(R\) so that \(g_+(y)\ge c\sqrt y e^{\lambda y}\) for every \(y\ge R-x_0\). On \(r\ge R\) the function
\[
 P_R(s,y)= e^{\lambda(s+y)}\sqrt r\log(r/R)
\]
solves the same equation. Indeed \(\psi(r)=\sqrt r\log(r/R)\) satisfies \(\psi''+\psi/(4r^2)=0\), and the two first derivative terms cancel in \(\partial_s\partial_y(e^{\lambda(s+y)}\psi(r))\). The function vanishes on the line \(r=R\), is positive above it, and has positive \(y\) derivative there. For \(y\ge R-x_0\) its seed derivative is bounded by
\[
 (P_R)_y(0,y)\le C\sqrt{1+y}\log(2+y)e^{\lambda y}
\]
with a constant uniform for these \(R\). This follows by differentiating \(\sqrt r\log(r/R)\) and using \(r=x_0+y\) at the seed, \(r\ge R\) and the fixed lower bound on \(R\). On the truncated region \(y\le Y\), choose a comparison multiplier \(c_Y=c_0/\log(2+Y)\), with \(c_0>0\) independent of \(R,Y\). The function \(U_+-c_Y P_R\) has nonnegative data on \(r=R\) and nonnegative seed derivative. The positive kernel yields \(U_+\ge c_Y P_R\) and \(D_+\ge c_Y(P_R)_y\) in this comparison region. Its lower edge is above the physical inner graph because \(R\ge r_m(l)\) on the interval being used.

When \(r\ge R+1\),
\[
 \sqrt r\log(r/R)\ge \sqrt{R+1}\log(1+1/R)\ge (R+1)^{-1/2}.
\]
For a specified point we can take \(Y=y\). The comparison and this bound give the following estimate. [The radial equation and the lower bound in Lean](../InverseScattering/SchwarzLogBarrier.lean)
\[
 D_+(s,y)\ge
 \frac{c e^{\lambda(s+y)}}{\sqrt{1+R}\log(2+y)}
 \qquad (s\le L,\ r\ge R+1).                                            \tag{2}
\]

## Vertical lines that separate the two wall heights

When \(r_m\) is bounded, fix a comparison radius \(R\) above its supremum and the seed lower bound. Fix \(\Delta>R+1\). At any point \((s,y)\) above the inner wall with \(s>\Delta\), the radius at \((s-\Delta,y)\) is \(r+\Delta>R+1\). Both points lie in the active section. Apply (2) at the shifted point and use horizontal monotonicity of \(D_+\). This gives \(D_+(s,y)\ge c_R e^{\lambda(s+y)}/\log(2+y)\).

For \(y\le4S\), we have \(J\ge S\), \(r\le C S\), and \(r\ge r_m(s)\). Dividing (1) by this positive lower bound makes the ratio at most
\[
 C_R\log(2+s)\left(\frac1{s\sqrt{r_m(s)}}+\frac1{\sqrt s}\right).
\]
It tends to zero along the subsequence in the theorem. For \(y>4S\) one has \(T>4S\), \(r>3T/4\), \(\sqrt r/J\le S^{-1/2}\) and \((\sqrt T-\sqrt S)^2\ge T/4\). This gives convergence to zero uniformly there as well.

If \(r_m\) is unbounded, take record times \(s_n\to\infty\) with
\[
 R_n=r_m(s_n)=\max_{0\le l\le s_n}r_m(l)\to\infty .
\]
Such times exist by continuity and local boundedness. On any vertical line \(s=s_n\) we have \(r\ge R_n\) at active heights, so the shifted point \((s_n-1,y)\) has radius at least \(R_n+1\). Use (2) there with \(R=R_n\) and compare by monotonicity to get the same lower bound at \((s_n,y)\), up to the fixed factor \(e^{-\lambda}\). The record property ensures that the straight comparison edge stays above the inner wall throughout the preceding horizontal interval.

In the region \(y\le4S\), (1) and (2) now bound the ratio by
\[
 C\frac{\sqrt{1+R_n}\log(2+s_n)}{\sqrt S}
             \exp(-cR_n^2/S),\qquad S=s_n+d_0 .
\]
Indeed \((\sqrt T-\sqrt S)^2=r^2/(\sqrt T+\sqrt S)^2\ge c'R_n^2/S\). When \(R_n\le S^{2/3}\), the prefactor tends to zero. When \(R_n>S^{2/3}\), the exponential wins since \(R_n\le T-S\le C S\) in this region. For \(y>4S\), use \(R_n\le T\) and the same exponential defect as in the bounded-radius case. There is no need to bound how fast the record radii grow.

In either case, for all sufficiently late lines of the selected subsequence,
\[
 \partial_y U(s_n,y)=D_+(s_n,y)-D_-(s_n,y)>0
 \qquad\text{for all }y\ge m(s_n).
\]
If the two walls matched, the wider branch would have to remain strictly above the narrower one after entering the common continuation. A first finite intersection is forbidden by the characteristic tangent obstruction, including equal noncharacteristic tangents of distinct analytic wall germs. A wider branch with infinite endpoint now gives a second zero on the selected vertical line, impossible. If the wider endpoint is finite, its terminal vertical parameter \(s\) stays in a compact interval, where the earlier bounded-strip incident dominance applies. A finite wider endpoint before the seed is handled by exterior-layer dominance. The equal-equator case and the ordering with a finite narrower branch use the earlier finite-endpoint argument. [Complex tangent obstruction](complex-wall-intersections.md#the-local-obstruction) · [Endpoint comparisons](unbounded-schwarz-tail.md#comparing-the-two-wall-traces)

## A pair with the same finite asymptotic radius

Let \(A>0\), \(D>1\), \(0<\eta<D^2\), and set
\[
 \rho_{\mathrm{wall}}^2=A^2\eta\frac{1-z^2/A^2}{D^2-z^2/A^2}
 \qquad (|z|<A).
\]
This is the \(b_0=0\) case of the [rational squared-radius family](unbounded-schwarz-tail.md#a-rational-family-with-thick-asymptotically-close-levels). It has smooth regular analytic poles, connected exterior, and its maximum real radius is at the equator. On \(z=-iA t\) continue the positive radius
\[
 \rho=A f(t),\qquad f(t)=\sqrt{\eta\frac{1+t^2}{D^2+t^2}} .
\]
Here \(0\le f'(t)<1\) for \(t\ge0\), by the derivative formula in the rational family and \(\eta/(D^2+t^2)<1\). Hence \(x=A(f(t)-t)\) decreases to \(-\infty\) and \(y=A(f(t)+t)\) increases, with \(x+y=2A f(t)>0\) tending to \(2A\sqrt\eta\). This is a bounded positive-radius critical tail.

For a strictly nested example take \((A,D,\eta)=(1,3,1)\) and \((2,2,1/4)\). Both have \(A^2\eta=1\), but the second has the larger polar and equatorial radii. More precisely, \((1-q)/(D^2-q)\) decreases in \(q\) and in \(D\) for \(0\le q<1\), so its radius is strictly larger at every height of the closed inner body, including the inner poles. Both continued radii tend to the same value \(1\), so the corresponding characteristic heights have difference tending to zero. The critical derivative comparison separates the two walls at all positive frequencies for axial incidence.

## A narrow strip for a collapsing radius

Now suppose \(r_m(s)\to0\). Write \(D=\partial_yU\) for the real physical derivative. Since \(r_m\) is bounded, the logarithmic comparison with a fixed radius above its supremum still gives \(D_+\ge c e^{\lambda(s+y)}/\log(2+y)\) on the active domain for all large \(s\). For any fixed \(R>0\), (1) shows that \(D_-\) is smaller uniformly where \(r\ge R\). Use the previous estimates for \(y\le4S\) with \(R\) in place of \(r_m(s)\), and the exponential defect when \(y>4S\). In particular for all large \(s\),
\[
 D(s,y)\ge c_R e^{\lambda(s+y)}/\log(2+y)
 \qquad\text{on }r\ge R.
\]
The constants may depend on the fixed frequency, geometry, and \(R\).

Fix \(N>\lambda\) and choose \(0<R<1/(4N)\). Take \(s_*>0\) sufficiently large that \(r_m(s)<R/2\) for \(s\ge s_*\), and that the preceding derivative bound holds along the upper edge \(r=R\) of this strip for all \(s\ge s_*\). Work on \(s\ge s_*\), \(m(s)\le y\), \(r=x_0+y-s\le R\). The horizontal segment through \((s,y)\) begins at
\[
 s_b(y)=\max(s_*,x_0+y-R).
\]
This segment stays on the active side of the wall by monotonicity of \(m\). Integrate \(U_{sy}=VU\) horizontally and the zero wall condition vertically to obtain
\[
 \begin{aligned}
 U(s,y)&=\int_{m(s)}^y D(s,t)\,dt,\\
 D(s,y)&=D(s_b(y),y)
   +\int_{s_b(y)}^s V(l,y)\int_{m(l)}^y D(l,t)\,dt\,dl .
 \end{aligned}                                                         \tag{3}
\]
The positive integral operator in (3) stays within the strip. In the inner integral \(t\le y\) gives \(s_b(t)\le s_b(y)\le l\), and \(m(l)\le t\) gives \(r(l,t)>0\). The upper strip constraint follows because \(r(l,t)\le r(l,y)\le R\). Ordered horizontal integrations prove convergence of its iterates on compact subdomains, where \(V\) is bounded. The left and upper-edge data in (3) have compatible values at their shared point.

Split the boundary derivative in (3) into its nonnegative parts, with strip solutions denoted \(D^{\rm strip}_+\) and \(D^{\rm strip}_-\). These solve the derivative integral equation and are nonnegative by iteration. The negative input occurs only on the compact initial vertical slice \(s=s_*\), because the incoming data from \(r=R\) are positive. Define
\[
 H_N(s,y)=e^{-N(s+y)}\sqrt r .
\]
It is a positive supersolution,
\[
 (H_N)_{sy}=(N^2+1/(4r^2))H_N\ge V H_N,\qquad
 (H_N)_y=e^{-N(s+y)}\left(\frac1{2\sqrt r}-N\sqrt r\right)>0
\]
in the strip. Its derivative has a positive minimum on the compact initial slice, whose smallest radius is \(r_m(s_*)>0\). A sufficiently large fixed multiple dominates the negative initial data there, and also dominates the zero negative input on \(r=R\). Integrating the supersolution inequality horizontally gives the derivative version of (3) with a lower bound on the integral term, since vertically \(H_N(l,y)\ge\int_{m(l)}^y (H_N)_y(l,t)\,dt\) by its positive wall value. Comparison by iteration therefore yields
\[
 D^{\rm strip}_-(s,y)\le C_N(H_N)_y(s,y)
                  \le C_N r^{-1/2} e^{-N(s+y)}.
\]

For all sufficiently large \(s\) in the strip the horizontal segment begins on \(r=R\), with \(s_b(y)=s+r-R\) and \(0\le s-s_b(y)\le R\). Positivity of the strip operator and the known upper-edge data yield
\[
 D^{\rm strip}_+(s,y)\ge D(s_b(y),y)
                \ge c_R e^{\lambda(s+y)}/\log(2+y).
\]
Here the shift \(s-s_b(y)\) costs only a fixed factor. Along any sequence with \(r_m(s_n)\ge e^{-Cs_n}\), the ratio of the negative to the positive bound, uniformly on the strip at \(s_n\), is at most a constant times
\[
 \log(2+s_n)\exp\!\left(-\big[2(N+\lambda)-C/2\big]s_n\right),
\]
since \(y=s_n-x_0+r\) and \(r\ge r_m(s_n)\). Choose \(N>\lambda\) so that the bracket is positive, then choose its strip radius \(R\). The ratio tends to zero. For \(r\ge R\) the original logarithmic comparison already gives positivity on the same vertical lines. Hence the derivative is positive on each whole selected late section, and the second-zero argument applies.

This covers polynomial collapse and all slower rates, as well as at-most-exponential collapse along a subsequence. In particular a positive algebraic branch tending to zero with a Puiseux expansion at infinity has a first nonzero term \(a s^{-q}\), \(a,q>0\), and meets the condition. On the normalized algebraic curve, the exponent is the ratio of the vanishing orders of \(r_m\) and \(1/s\) at the terminal point. A [dyadic strip comparison](collapsing-schwarz-tail.md) removes the residual rate condition, including super-exponential collapse.
