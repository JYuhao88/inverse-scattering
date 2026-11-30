# A positive characteristic comparison at an unbounded meridian endpoint

In the [axial meridian determination theorem](monotone-schwarz-meridians.md), the characteristic coordinate of the narrower wall can also have lower endpoint \(-\infty\). Suppose \(\sigma(x)>0\) has the same strictly decreasing analytic continuation from the equator, with \(x+\sigma(x)>0\) for the whole branch. Assume
\[
 \Gamma=\limsup_{x\to-\infty} \frac{\sigma(x)}{-x}>1 .
\]
The limsup may be infinite. There is no lower bound at infinity on the physical continuation radius \((x+\sigma(x))/2\) except strict positivity at each finite point. For any fixed axial incidence and \(k>0\), at arbitrarily late points on the inner branch the continued gauged total field has strictly positive real height derivative all the way above the wall. This excludes a second ordered zero branch. If the ratio has a limit greater than one, positivity holds on every sufficiently high active section. The [two-wall exclusion](monotone-schwarz-meridians.md#exhausting-the-possible-relative-positions) therefore extends to these unbounded branches, including comparison with the finite-endpoint class. With connected globally analytic walls, one wave determines the obstacle within their union. Shell thickness and shell multiplicities are unrestricted.

## Positive and negative parts of the characteristic data

Fix the exterior seed coordinate \(x_0\) and write \(s=x_0-x\ge0\), \(m(s)=\sigma(x_0-s)\), \(\lambda=k/2\). Work on \(y\ge m(s)\). The real part \(U\) of the gauged total field satisfies
\[
 U_{sy}=V(s,y)U,\qquad V=\lambda^2+\frac{1}{4(x_0+y-s)^2},\qquad
 U(s,m(s))=0,\quad U(0,y)=\phi(y).
\]
For the actual seed the derivative satisfies \(\phi'(y)\sim c\sqrt y e^{\lambda y}\), \(c>0\), by the layer estimate for its scattered part. Also \(\phi(m(0))=0\). The finite Goursat rectangles can be chained on every compact subtriangle: partition the \(s\)-interval finely enough that \(x_0+m(s_j)-s_{j+1}>0\) on each strip, using compact clearance on the curve. The previous strip supplies the full finite seed for the next one. This keeps the coefficient and gauge holomorphic away from the axis without requiring one infinite product rectangle.

Split \(\phi'=g_+-g_-\) into its two nonnegative parts and integrate each starting at \(m(0)\) to obtain \(\phi_\pm\). Write \(U=U_+-U_-\) using the real integral equation with those seed functions and the same zero wall value. The split auxiliaries need only the real integral equation. For any such seed \(\psi\) this equation reads
\[
 U_\psi(s,y)=\psi(y)-\psi(m(s))+
      \int_0^s\int_{m(s)}^y V(l,t)U_\psi(l,t)\,dt\,dl .
\]
Because \(m\) is increasing, the integration rectangle stays in the triangular domain, and its kernel is positive. The series of iterates converges on every bounded subtriangle. Each \(U_\pm\ge0\), and
\[
 D_\pm(s,y)=\partial_y U_\pm(s,y)=g_\pm(y)+\int_0^s V(l,y)U_\pm(l,y)\,dl
\]
is nonnegative and nondecreasing in \(s\) on each active horizontal slice.

### An exact radial solution bounds the negative seed

Choose \(\delta>0\), \(A=x_0+\delta\), and write \(\rho=(x_0+y-s)/2>0\). Define
\[
 t=(s+\delta)(y+A),\qquad f(t)=\frac{\sinh(k\sqrt t)}{\sqrt t},\qquad
 H(s,y)=\sqrt\rho\, f(t).
\]
Here \(t>0\), and the power series \(f(t)=\sum_{j\ge0} k^{2j+1}t^j/(2j+1)!\) has positive coefficients. It gives \(t f''+\tfrac32 f'=\lambda^2f\). Direct differentiation gives \(t_s t_y=t\), \(t_{sy}=1\), and
\[
 \frac{(\sqrt\rho)_s t_y+(\sqrt\rho)_y t_s}{\sqrt\rho}
 =\frac{y+A-s-\delta}{4\rho}=\frac12,
 \qquad \frac{(\sqrt\rho)_{sy}}{\sqrt\rho}=\frac{1}{16\rho^2}.
\]
Consequently \(H_{sy}=VH\) exactly. Both \(H\) and
\[
 H_y=H/(4\rho)+\sqrt\rho\,(s+\delta) f'(t)
\]
are strictly positive. The negative seed derivative \(g_-\) has compact support, so \(CH_y(0,y)\ge g_-(y)\) for some constant \(C\). On the wall \(CH\ge0=U_-\). The real integral equation for \(CH-U_-\) has nonnegative edge values, nonnegative seed differences and a positive integral operator. Iteration yields \(U_-\le CH\); the derivative identity and the seed inequality then give \(D_-\le CH_y\). All comparisons take place on finite triangles, where the coefficient is bounded by compact clearance; the bound \(CH_y\) uses the same \(C\) on them all.

Fix \(h>1\). For large \(y\ge hs\), \(\rho\) is bounded above and below by positive multiples of \(y\). The formula for \(H_y\) and the elementary exponential bounds on \(f,f'\) give constants \(C_0,N\) such that
\[
 0\le D_-(s,y)\le C_0(1+s+y)^N\exp\{2\lambda\sqrt{s y}
                       +C_0\sqrt{1+s+y}\}. \tag{1}
\]
Indeed \(\sqrt{(s+\delta)(y+A)}\le\sqrt{s y}+\sqrt{\delta y+As+\delta A}\). On each compact \(s\) interval the right side of the original \(CH_y\) bound is \(O(e^{C\sqrt y})\). This controls negative history even when the wall has excursions arbitrarily close to the axis between two selected sections. [Radial kernel ODE, mixed jet and positive derivative in Lean](../InverseScattering/SchwarzRadialMajorant.lean)

## An explicit subsolution for the positive part

First suppose \(\Gamma<\infty\). Choose numbers \(1<\gamma_l<\Gamma<b\), \(0<\theta<\gamma_l/b\), and \(1<p<\sqrt b\). Set \(q=b/p>p\). Take \(M\ge Y_0\) so large that \(M+bs\ge m(s)\) for every \(s\ge0\) and that \(g_+(y)\ge c_1 e^{\lambda(y-M)/p}\) for all \(y\ge M\), for some \(c_1>0\). On \(y\ge M+bs\) consider
\[
 P(s,y)=e^{\lambda(ps+(y-M)/p)}-e^{\lambda(qs+(y-M)/q)} .
\]
The two exponentials agree on the slanted edge since \(pq=b\). Above the edge \(P\ge0\),
\[
 P_{sy}=\lambda^2P,\qquad
 P_y\ge\lambda(1/p-1/q)e^{\lambda(ps+(y-M)/p)}.
\]
At the seed, \(c_2 P_y(0,y)\le g_+(y)\) for some \(c_2>0\). Comparing the real integral equations on the smaller triangle gives \(U_+\ge c_2P\). In fact the difference has nonnegative values on its slanted edge, a nondecreasing difference of seed data and an additional nonnegative source \(c_2(V-\lambda^2)P\) in the integral. The ordered iterations preserve positivity. Differentiating by the integral identity gives \(D_+\ge c_2P_y\) there.

Pick \(s_n\to\infty\) with \(m(s_n)/s_n\to\Gamma\). Since \(b\theta<\gamma_l<\Gamma\), every \(y\ge m(s_n)\) satisfies \(y\ge M+b\theta s_n\) and \(y\ge\gamma_l s_n\) for all sufficiently large \(n\). Write \(s=s_n\) below. Monotonicity of \(D_+\) along an active horizontal section therefore gives, with a positive constant,
\[
 D_+(s,y)\ge D_+(\theta s,y)\ge c_3\exp\{\lambda(p\theta s+y/p)\}.
 \tag{2}
\]

The parameters can be selected so that (2) dominates (1) throughout these sections. At the limiting parameter values \(p=\theta=1,\ \gamma_l=b=\Gamma\), the strict margins are
\[
 1+\Gamma-2\sqrt\Gamma>0,\qquad 1-1/\sqrt\Gamma>0.
\]
Choose admissible parameters near those limits. The margins persist as \(p\theta+\gamma_l/p-2\sqrt{\gamma_l}>0\) and \(1/p-1/\sqrt{\gamma_l}>0\). Using \(2\sqrt{s y}\le\sqrt{\gamma_l}s+y/\sqrt{\gamma_l}\), one obtains
\[
 p\theta s+y/p-2\sqrt{s y}\ge
 (p\theta+\gamma_l/p-2\sqrt{\gamma_l})s+
 (1/p-1/\sqrt{\gamma_l})(y-\gamma_l s)\ge c_4(s+y)
\]
for some \(c_4>0\). This linear margin absorbs the square-root error and polynomial factor in (1). [Barrier, parameter existence and exponent inequalities in Lean](../InverseScattering/SchwarzConeBarrier.lean)

If \(\Gamma=\infty\), take sections with \(m(s_n)/s_n\to\infty\). On them \(\sqrt{s_n y}/y\le\sqrt{s_n/m(s_n)}\to0\) uniformly. Here (1) is already dominated by \(D_+\ge g_+(y)\sim c\sqrt y e^{\lambda y}\). For a genuine limiting slope, finite or infinite, the same comparisons hold on all large \(s\) and on bounded \(s\) at large heights.

In either case \(D_+-D_->0\) all the way from \(m(s_n)\) upwards on every sufficiently late selected section. Starting at the zero there, the real part cannot vanish again at the larger height of an ordered outer branch. If the outer tail ends at a finite horizontal coordinate after entering the triangle, the compact-\(s\) bound for \(D_-\) and \(D_+\ge g_+\) give a uniform positive exponential derivative lower bound for all large \(y\). Integrating from a fixed height above the inner wall on this compact interval gives uniform divergence of the real part to \(+\infty\). A wider wall ending before entry lies in the exterior seed quadrant. Finite intersections and the other endpoint configurations use the [common continuation and crossing argument](monotone-schwarz-meridians.md#exhausting-the-possible-relative-positions).

For example, the [rational squared-radius meridians](unbounded-schwarz-tail.md) have limiting slope \(\gamma=(1+\sqrt{b_0})/(1-\sqrt{b_0})\), so this proof includes all \(0<b_0<1\) satisfying the real regularity and monotonicity conditions there. It also compares homothetic nonspherical walls whose two terminal graph heights differ by a quantity tending to zero. At \(\Gamma=1\) the strict exponent margin vanishes. The [logarithmic comparison](critical-schwarz-tail.md) and [dyadic strip argument](collapsing-schwarz-tail.md) cover this endpoint as well. No exclusion for an unrestricted smooth shell follows from this argument.
