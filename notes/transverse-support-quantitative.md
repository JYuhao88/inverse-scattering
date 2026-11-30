# A one-frequency test on a transverse support strip

Let \(D_i\Subset D_o\) be bounded smooth sound-soft obstacles with connected exteriors and let \(d\) be the incident unit direction. For the known inner body write \(g_i=\partial_{\nu_i}u_i\) for its total-field Neumann density at wavenumber \(k>0\). Fix a transverse unit vector \(n\perp d\) and a point \(p\in\partial D_o\) attaining the outer support height \(h_o(n)=\max_{\overline D_o} n\cdot x\). Strict enclosure gives \(h_o(n)>h_i(n)\). The smooth wall is tangent to the support plane at \(p\).

Consider a portion of the real outer wall in the two-dimensional plane through \(p\) spanned by \(d,n\), parametrized as
\[
                  X(s)=p+s d+f(s)n .
\]
This is a smooth graph near \(s=0\), with \(f(0)=f'(0)=0\). For this strip choose certified constants \(a,D\) such that
\[
        n\cdot(X(s)-y)\ge a>0,\qquad |X(s)-y|\le D
        \qquad (y\in\partial D_i).
\]
One can use \(a=h_o(n)-h_i(n)+\min f\) and \(D=\operatorname{diam}\overline D_o\). Put
\[
         \gamma=a/D,\qquad \mu_0=1-\sqrt{1-\gamma^2}\ge \gamma^2/2.
\]
The test below uses a line integral of the pointwise outer trace. There is no surface area Jacobian, and no two-dimensional cap quadrature is required. [Rellich and shell matching](shell-matching.md)

## A curvature-free bound on a convex silhouette

Assume the available graph on \(0\le s\le L\) is concave. This holds on the upper silhouette of any smooth convex outer body wherever the chosen portion is a graph. It also holds for an individually concave strip of a nonconvex body, provided the support and clearance conditions above hold. If the far fields match, necessarily
\[
\boxed{\quad
  1\ \le\ \frac{\|g_i\|_{L^1(\partial D_i)}}{4\pi k}
       \left[
       \frac{2}{La\mu_0}
       +\frac{1}{a^2\mu_0}
       +\frac{1}{a^2\mu_0^2}
       +\frac{1}{La\gamma\mu_0}
       \right].
       \quad}                                                        \tag{1}
\]
Thus a certified upper bound on the inner density making the right side strictly below one excludes the pair at that frequency. The only outer-strip inputs in (1) are its length parameter \(L\), the support clearance, the distance bound and concavity. There is no bound on its maximum slope or curvature.

Indeed, Rellich makes the inner total field zero on this strip at a match. Demodulate the outgoing single layer by the incident plane wave. Up to the sign of the density convention the pointwise identity is
\[
      1=\frac1{4\pi}\int_{\partial D_i}
           g_i(y)\frac{e^{ik\phi(s,y)}}{R(s,y)}\,dS_y,\qquad
      R=|X(s)-y|,\quad \phi=R-d\cdot X .
\]
Averaging over \(s\) leaves the constant on the left. With \(v=(X-y)/R\) and \(w=-f'\ge0\), we have \(v\cdot n\ge\gamma\) and \(v\cdot d\le\sqrt{1-\gamma^2}\). Along the one-sided concave strip,
\[
  -\phi_s=1-v\cdot d+w(v\cdot n)\ge\mu_0+\gamma w,\qquad
  w'\ge0 .
\]
The distance derivative is \(R_s=v\cdot X_s\), and
\[
  \phi_{ss}=\frac{|X_s|^2-(v\cdot X_s)^2}{R}-w'(v\cdot n).
\]
In the integration by parts of \(\int_0^L e^{ik\phi}/R\,ds\), bound the two endpoint terms by \(2/(ka\mu_0)\). The terms from differentiating \(1/(R\phi_s)\) are bounded, after removing \(1/k\), by the integrals of
\[
  \frac{|R_s|}{R^2|\phi_s|},
  \qquad
  \frac{|X_s|^2}{R^2|\phi_s|^2},
  \qquad
  \frac{w'}{R|\phi_s|^2}.
\]
Because \(\gamma\ge\mu_0>0\), the first two terms are pointwise at most \(1/(a^2\mu_0)\) and \(1/(a^2\mu_0^2)\), using \(|X_s|=\sqrt{1+w^2}\le 1+w\). For the last one use monotonicity:
\[
    \int_0^L \frac{w'(s)}{a(\mu_0+\gamma w(s))^2}\,ds
       \le \frac1{a\gamma\mu_0}.
\]
Divide by \(L\), integrate against \(|g_i|\), and apply the triangle inequality to obtain (1).

## A short strip of any smooth wall

On a symmetric interval \([-L,L]\) suppose \(|f'|\le\ell<\mu_0\), and put \(\mu=\mu_0-\ell>0\) and \(V=\int_{-L}^L |f''(s)|\,ds\). Such a positive clearance and slope margin exist after shrinking the strip at a support point. Then the same necessary inequality holds with the bracket in (1) replaced by
\[
 \frac{1}{La\mu}+\frac{\sqrt{1+\ell^2}}{a^2\mu}
       +\frac{1+\ell^2}{a^2\mu^2}+\frac{V}{2La\mu^2}.              \tag{2}
\]
For this estimate \(-\phi_s=1-v\cdot d-f'(v\cdot n)\ge\mu\). The same distance derivative formulas give (2) with the total variation of \(f'\) in its last term. The endpoint term changes because the averaging interval now has length \(2L\). The integral variation can be substantially smaller than an upper bound on curvature times the strip length. Formula (1) uses the one-sided sign in the direction of the given incident wave; a negative slope on an interval traced against \(d\) would not supply the stated sign after demodulation.

## Consequence for all incident directions at high frequency

For a fixed strictly nested pair the support gaps have a uniform lower bound \(\Delta>0\) over all \(n\). In fact \(\overline D_i+\Delta\overline B_1\subset D_o\) for sufficiently small \(\Delta\). The triples \((n,d,p)\) with \(n\perp d\) and \(p\) a support maximizer form a compact set. Smoothness and compactness of the outer wall give uniformly sized tangent graph charts and bounded graph derivatives through every specified finite order. We may therefore select a common short symmetric strip size with both a positive uniform clearance and a positive phase derivative margin as in (2).

For this conclusion average against a fixed smooth test with compact interior support on that strip and integral one. Applying integration by parts \(N\) times removes all boundary terms and gives, at a match,
\[
                       1\le C_N k^{-N}\|g_i(k,d)\|_{L^1(\partial D_i)} .
\]
All constants for the fixed pair are independent of \(d\), as the phase, amplitude and their required derivatives have uniform bounds on the compact strips and the phase derivative is uniformly bounded away from zero. Thus a polynomial bound \(\|g_i(k,d)\|_1\le C(1+k)^M\), uniform in \(d\), excludes all matches above a common finite frequency by choosing \(N>M\). A smooth positive radial graph about an interior center is quantitatively strictly star-shaped and supplies such a density bound. For other inner bodies the polynomial bound is an input. No convexity or nontrapping assumption is needed on the outer wall.

Every matching \(k^2\) is also a Dirichlet eigenvalue on the fixed bounded shell, because the nonzero inner total field on that shell has zero traces on both walls. The fixed shell spectrum is discrete and has only finitely many eigenvalues below the common cutoff. Hence even the union of matching frequencies over all incident directions is finite. The explicit single-frequency tests (1) and (2) use one integration by parts. When the available density bound grows at least as fast as \(k\), the high-frequency conclusion uses the higher orders just described. [Polynomial density estimate for strict star-shapedness](normal-ray-gap.md) · [Shell spectral necessity](shell-matching.md)
