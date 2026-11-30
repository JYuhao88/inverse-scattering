# An enclosing radial profile can reverse its imaginary axial height

Use the hypotheses and sheet domains of the [strict enclosure barrier](outer-meridian-continuation.md). Assume also that the inner imaginary radius satisfies \(F(h)F'(h)\ge h\) along the reference graph. Equivalently, \(F(h)^2-h^2\) is nondecreasing. It starts at \(E^2>0\), so \(F(h)>h\), its attained fold coordinate \(\alpha\) is positive, and \(u=F'(h)>0\) at all positive finite heights. With one axial plane wave at any positive wavenumber, this reference excludes even an outer wall with a meromorphic **angular radial profile**. This condition on an enclosing equatorial germ is different from meromorphic squared cylindrical radius as a function of axial height.

Write the spherical radial profile near the outer equator as \(r_o(\mu)\), with direction cosine \(\mu=z/r\). Continue to \(\mu=-it\), \(t\ge0\), with \(R(t)=r_o(-it)\) real meromorphic along the ray and \(R(0)>E\). In particular this covers any even rational radial profile regular and positive on the real body. Along its initial positive regular segment the cylindrical radius and imaginary height are
\[
 T=R(t)\sqrt{1+t^2},\qquad h=t R(t),\qquad x=T-h,\quad y=T+h.
\]
The map need not be a graph over \(h\). Its orientation is fixed by
\[
 T\dot h-h\dot T=\frac{R(t)^2}{\sqrt{1+t^2}}>0 ,
\]
where dots denote derivatives with respect to \(t\). The candidate is thus regular at every finite positive point, including where \(\dot h=0\).

Suppose the far fields match. Prior to contact with the inner wall, continue the outer zero in the lifted domain as in the axial-height parameter proof. At a hypothetical first contact with \(p\ne0\), the equal-slope option would give a common germ by the mixed-equation jet test. In the other option the characteristic tangents have opposite slopes, hence \(u\dot T=\dot h\), by cross-multiplying their two direction vectors. The cone identity then says \((Tu-h)\dot T>0\), where \(T=F(h)\). Our extra inner hypothesis implies \(Tu-h\ge0\), so both \(\dot T\) and \(\dot h\) are strictly positive. At that intersection
\[
 \frac{d}{dt}(y-S(p))=\dot T+\dot h-
             \frac{u+1}{u-1}(\dot T-\dot h)=2(1+u)\dot T>0 .
\]
This rules out a first contact from positive gap even when axial height decreased earlier. At an even-order touch of \(x=\alpha\) we have \(\dot T=\dot h\); the same orientation identity now yields \(\alpha\dot h>0\). Hence \(\dot y=2\dot h>0\) there, and a first contact with the reference at the fold would again require a positive lifted slope and equality of germs. An odd-order touch would force both sheet values to vanish by substituting \(t=t_0-\zeta^2\), contrary to the nonvanishing odd fold coefficient. All other domain and continuation checks follow on each compact path exactly as in the [axial-height argument](outer-meridian-continuation.md#the-first-contact-has-the-wrong-orientation). In particular \(x\ge\alpha>0\) on every reached positive segment.

A finite zero of \(R\) contradicts this last lower bound. A first pole at \(t_0>0\) has \(R\to+\infty\), \(h\to\infty\), \(T\to\infty\). If the positive segment is infinite, then \(R=x(\sqrt{1+t^2}+t)\ge\alpha(\sqrt{1+t^2}+t)\), so again \(h,T\to\infty\). On the inward sheet the incident-wave and scattered-layer comparison rules out these zeros; on the outward sheet they contradict the reference no-second-zero bounds. This proves the strict enclosure exclusion for both finite and infinite returns of the inner characteristic coordinate. As throughout the reference proof, the physical zero on the wider equator comes from the full complex far field and the shell matching equivalence. No information from a second experiment is used.

## A coefficient test for the inner radial profile

Take a real polynomial \(P(s)=c_0+\sum_{j=1}^m c_j s^j\), \(c_0>0\), \(c_j\ge0\), \(c_m>0\), \(m\ge1\), such that the physical radius \(r_i(\mu)=P(-\mu^2)\) is positive on \([-1,1]\). Define the solid by this radial function on the sphere. It is bounded, smooth, real analytic, mirror symmetric and has connected exterior. Then **every** strictly enclosing body with an even rational radial germ, or with a rational squared-radius germ in Cartesian axial height, has a different far field at every positive wavenumber for one axial incidence.

Indeed put \(R=P(t^2)\), \(h=tR\), \(F=R\sqrt{1+t^2}\). On \(t>0\), \(R'>0\), \(h'>0\), and \(h\) increases to infinity. Thus \(F(h)\) is one regular positive analytic graph, and \(F^2-h^2=R^2\) increases. Its first characteristic coordinate is \(x=R/(\sqrt{1+t^2}+t)\). The sign of \(x'\) is the sign of \(B(t)=\sqrt{1+t^2}\,R'-R\). Each nonconstant even monomial contributes \(tR''\ge R'\), so for \(t>0\),
\[
 B'=\sqrt{1+t^2}\,R''-(1-t/\sqrt{1+t^2})R'>0 .
\]
Since \(B(0)=-c_0\) and \(B(t)\sim(2m-1)c_m t^{2m}\), it has exactly one simple zero. The fold in \(h\) is nondegenerate and \(x\sim c_m t^{2m-1}/2\to\infty\). The inner graph is algebraic, by the parametric equations for \(F,h\) (both are algebraic over \(\mathbb R(t)\), and \(h=tP(t^2)\) has a polynomial inverse relation). It therefore satisfies the [near-characteristic estimate](characteristic-fold-tail.md#exhausting-the-algebraic-cases). This proves the claim without an input check on the number of turns of either wall. [Polynomial derivatives and strict monotonicity in Lean](../InverseScattering/AngularMeridianPolynomial.lean)

For a concrete pair take \(r_i(\mu)=1-\mu^2/4\) and \(r_o(\mu)=2[1+2(1+\mu^2)^2]\). Their physical radii are positive and strictly ordered in all directions. For the outer wall \(R(t)=2[1+2(1-t^2)^2]\), and \(h'=2(3-12t^2+10t^4)\) changes sign twice on \(t>0\). The equatorial analytic zero can still be followed by its angular parameter across both turns. The two physical obstacles cannot match even if the shell is resonant in both parities.
