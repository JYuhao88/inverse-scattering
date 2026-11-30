# Positive real curvature of the folded benchmark

The physical wall of the [late-maximum benchmark](late-maximum-profile.md) is strictly convex. For the outward normal with the unit sphere assigned positive curvature, **both principal curvatures lie strictly between \(19/20\) and \(21/20\)** on the entire real wall, including the poles. This estimate concerns the wall on the real axis. Its imaginary-axis meridian can still have the certified folds and ordinate dip.

## A weighted real-axis derivative estimate

Write \(N=10000\), \(g(z)=J(-z^2)\) for \(-1\le z\le1\), and let the terms in \(J-1\) have centers and coefficients \((c,w)=(100,1/10),(2500,-4/5),(4900,6/5)\). For \(t=-z^2\) put \(q=c+Nz^2\ge c>0\). Direct differentiation of \(D_c(t)^{-1}=(1+(Nt-c)^2)^{-1}\) yields the respective absolute bounds
\[
   \frac1{q^2},\qquad \frac{2N}{q^3},\qquad \frac{6N^2}{q^4}
\]
through order two in \(t\). For the last bound use \(|3q^2-1|\le3q^2\) since \(q\ge100\). The chain rule gives \(g'=-2zJ'(-z^2)\) and \(g''=-2J'(-z^2)+4z^2J''(-z^2)\). In the second term \(Nz^2\le q\) absorbs one denominator power. Thus these bounds are uniform in \(z\):
\[
 \begin{aligned}
   |g-1|&\le\sum |w|/c^2<0.00002,\\
   |g'|&\le4N\sum |w|/c^3<0.0041,\\
   |g''|&\le28N\sum |w|/c^3<0.0281 .
 \end{aligned}
\]
The weight \(z^2\) in the second derivative matters. Bounding \(J''\) independently of \(z\) would not give this margin. In particular \(g''(0)=-2J'(0)\) is included in the estimate.

## Principal curvatures and the poles

For \(-1<z<1\), the profile radius is \(r(z)=\sqrt{1-z^2}\,g(z)\). Set
\[
 \begin{aligned}
    p&=-zg+(1-z^2)g', & T&=1-z^2+p^2,\\
    A&=g+2z(1-z^2)g'-(1-z^2)^2g'' .
 \end{aligned}
\]
Differentiation gives \(r'=p/\sqrt{1-z^2}\), \(r''=-A/(1-z^2)^{3/2}\). The principal curvatures of the surface of revolution are
\[
    \kappa_{\rm mer}=\frac{-r''}{(1+(r')^2)^{3/2}}=\frac A{T^{3/2}},
    \qquad
    \kappa_{\rm azi}=\frac1{r\sqrt{1+(r')^2}}=\frac1{g\sqrt T}.
\]
These signs follow from the outward unit normal \((\cos\theta,\sin\theta,-r')/\sqrt{1+(r')^2}\) in the parametrization \((r\cos\theta,r\sin\theta,z)\).

Since \(|p+z|<0.00412\), comparison with \(1-z^2+z^2=1\) gives \(|T-1|<0.0083\). Also \(|A-1|<0.03632\). Exact comparisons after squaring positive sides give
\[
 \begin{aligned}
 (19/20)^2(1+0.0083)^3&<(1-0.03632)^2,\qquad
 (1+0.03632)^2<(21/20)^2(1-0.0083)^3,\\
 (19/20)^2(1+0.00002)^2(1+0.0083)&<1,\qquad
 1<(21/20)^2(1-0.00002)^2(1-0.0083).
 \end{aligned}
\]
These bound both curvatures. The rational script checks the coefficient sums and these scalar comparisons with exact fractions. [Curvature certificate](../experiments/certify_late_maximum_real_curvature.py)

At \(z=\pm1\) use the defining surface function \(\rho^2-(1-z^2)J(-z^2)^2\), whose \(z\)-derivative is nonzero at both poles since \(J(-1)>0\). This gives a smooth wall and smooth outward normal across the poles. The displayed \(A,T\) extend there with \(A=g\), \(T=g^2\), so the two continuous principal curvatures have the common value \(1/J(-1)^2\), subject to the same strict bounds. In the open meridian the positivity \(A>0\) also gives strict concavity of \(r(z)\). The disk-section body is convex by the triangle inequality and concavity, and strictness follows from the strict concavity for distinct heights and the strict convexity of each interior disk at a fixed height.

## Applicability to the real-space argument

The physical benchmark satisfies the positive-curvature hypothesis of the [upstream estimate uniform in the incident direction](uniform-incidence-upstream.md). Its complex folds therefore do not obstruct application of that real-space positive-curvature input. At any fixed \(n\), sufficiently small members of the [six-critical-height perturbation family](all-critical-reflection-example.md) are also strictly positively curved. One can see continuity up to their moving poles by writing \(z=\ell_\delta u\), \(\ell_\delta=\sqrt{-t_\delta}\), where \(t_\delta\) is the simple negative pole root. Their radius squared in \(u\) is
\[
 (1-u^2)\ell_\delta^2
 \int_0^1 P_\delta'\big(t_\delta+s\ell_\delta^2(1-u^2)\big)\,ds .
\]
The factor multiplying \(1-u^2\) is positive and converges in \(C^2([-1,1])\) to \(J(-u^2)^2\), since the perturbation is rational and smooth near the physical interval. The resulting embeddings of the unit sphere converge in \(C^2\), so their positive principal curvature persists. The quantitative interval above is verified for the base. This continuity argument supplies no explicit bound on the perturbation size for the same numerical interval.
