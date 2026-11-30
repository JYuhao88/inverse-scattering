# Complex continuation from a reference sound-soft ball

Let the reference obstacle be \(B_a(c)\) and let \(D\) be a smooth sound-soft obstacle with connected exterior. Use one incident plane wave of any direction \(d\) and any wavenumber \(k>0\). The far fields differ if the wall of \(D\) contains any of the following planar arcs.

- A real arc \(X=p+ze+w f\), \(w^2=P(z)>0\), with orthonormal \(e,f\) and a real polynomial \(P\) of degree at least three, or with \(P>0\) on an unbounded real interval.
- An open arc of any noncircular ellipse.
- An open circular arc whose center differs from the projection of \(c\) onto the circle plane. For a circle centered at that projection, the exclusion holds when the plane has nonzero projection of \(d\) and the circle is on a concentric sphere of radius different from \(a\).

These are conditions on one arc of the comparison wall. They apply under strict nesting, crossing, or any other relative placement. For example, they exclude the quartic and sextic polynomial profiles in the [polynomial-meridian note](polynomial-meridians.md) and ring tori with circular or noncircular elliptic meridians. For a circular ring torus, the planes of its generating meridians all contain its revolution axis, and among the meridians within those planes some circle centers necessarily differ from the projection of \(c\).

## The ball field on the complex radius cover

Translate \(c\) to zero and absorb a constant phase into the fields. For \(X\in\mathbb C^3\) take the bilinear square \(X\cdot X\) and allow both sheets \(r^2=X\cdot X,\ r\ne0\). Write \(b=ka\) and \(\zeta=d\cdot X/r\). The ball total field has the holomorphic representation
\[
 U(X,r)=e^{ikd\cdot X}
 -\sum_{\ell=0}^\infty(2\ell+1)i^\ell j_\ell(b)
    \frac{h_\ell^{(1)}(kr)}{h_\ell^{(1)}(b)}P_\ell(\zeta).
 \tag{1}
\]
This is the usual separated exterior solution on real \(X\) with \(r=|X|>a\). Its restriction to the positive sheet gives the established [real punctured continuation](sphere-all-frequency.md#an-all-frequency-spherical-continuation-obstruction). If the far fields match, Rellich and unique continuation identify that real continuation with the total field of \(D\) on its connected exterior off the center. Removing a point from a connected open subset of \(\mathbb R^3\) keeps it connected. The positive sheet of (1) therefore vanishes on every comparison wall arc away from zero, by continuity.

Here are estimates that justify (1) and the escape arguments on either sheet. Define
\[
 c_{\ell,p}=\frac{(\ell+p)!}{2^p p!(\ell-p)!},\qquad
 h_\ell^{(1)}(t)=\frac{(-i)^{\ell+1}e^{it}}{t}
                    \sum_{p=0}^{\ell}c_{\ell,p}(i/t)^p .
\]
The leading coefficient \(c_{\ell,\ell}\) is \((2\ell-1)!!\), with the usual value \(1\) at \(\ell=0\). For \(0\le j\le\ell\),
\[
 \frac{c_{\ell,\ell-j}}{c_{\ell,\ell}}
  =\frac1{j!}\prod_{q=0}^{j-1}\frac{2(\ell-q)}{2\ell-q}
  \le\frac1{j!}.
\]
Thus
\[
 |h_\ell^{(1)}(t)|
 \le e^{|\operatorname{Im}t|+|t|}(2\ell-1)!!\,|t|^{-\ell-1}.
\]
The positive sum of powers in \(|h_\ell^{(1)}(b)|^2\) gives
\(|h_\ell^{(1)}(b)|\ge(2\ell-1)!!\,b^{-\ell-1}\). In addition the power series for \(j_\ell\) gives
\[
 |j_\ell(b)|\le e^{b^2/6}\,\frac{b^\ell}{(2\ell+1)!!}
            \le e^{b^2/6}\,\frac{b^\ell}{\ell!}.
\]
The Legendre recurrence gives \(|P_\ell(\zeta)|\le (1+2|\zeta|)^\ell\) by induction. The factorial bound makes (1) locally uniformly convergent on the complex radius cover and holomorphic there. [Spherical Hankel formulas and positive square sum](https://dlmf.nist.gov/10.49) · [Spherical Bessel power series](https://dlmf.nist.gov/10.53.E1) · [Legendre recurrence](https://dlmf.nist.gov/18.9.i)

For an unbounded path we use a different Hankel estimate. If \(|t|\ge b\), first bound the polynomial at modulus \(b\), then use the coefficient-ratio bound above. This gives, uniformly in \(\ell\),
\[
 \left|\frac{h_\ell^{(1)}(t)}{h_\ell^{(1)}(b)}\right|
 \le \frac{b}{|t|}\exp\!\bigl(b-\operatorname{Im}t\bigr).
\]
Writing \(U^s=U-e^{ikd\cdot X}\), summation using the factorial bound gives
\[
 |U^s(X,r)|
 \le \frac{a}{|r|}\exp\!\bigl(b+b^2/6-k\operatorname{Im}r\bigr)
       (1+2bM)e^{bM},\qquad M=1+2|\zeta|,\quad |r|\ge a.
 \tag{2}
\]
In particular the bound is valid with either sign of \(r\). It tends to zero on real unbounded paths, where \(\operatorname{Im}r=0\) and \(|\zeta|\le1\).

## Moving the nodal arc to a tail

In the polynomial graph \(X=p+ze+w f,\ w^2=P(z)\), the radius square has the form
\[
 X\cdot X=A(z)+B w,\quad
 A(z)=|p|^2+z^2+P(z)+2z\,p\cdot e,\quad B=2p\cdot f .
\]
Away from the finitely many zeros of \(P(z)(A(z)^2-B^2P(z))\), both square roots can be continued along any path in the punctured \(z\)-plane. This polynomial is nonzero. There is a real interval with \(P>0\), and both real points \(p+ze\pm\sqrt{P(z)}\,f\) have positive squared norm on that interval away from any individual point equal to the origin. Start with the real nodal arc at such a regular parameter. On the initial chart, zero values on the real arc force the holomorphic restriction of (1) to vanish by the identity theorem. Continuation along overlapping charts preserves zero on the entire lifted path. Each tail below lies past all the finite excluded parameters, so it can be reached by a path in the punctured plane.

If \(P\) is positive on an unbounded real interval, take that real end. The lifted \(w\) is real with either sign and \(r=\pm|X|\). The observation \(X\) goes to real infinity because \(X\cdot e=p\cdot e+z\). The incident modulus stays one while (2) tends to zero. This contradicts the propagated zero. In particular every polynomial of odd degree satisfies this test.

For even degree \(n\ge4\), let \(R\to+\infty\) and choose a continuous inverse branch \(z_R\) with \(P(z_R)=R^2\). Such branches have \(z_R/R^{2/n}\to\lambda\), one for each simple root of \(\operatorname{lc}(P)\lambda^n=1\). To see this, put \(\tau=R^{-2/n}\) and solve \(\tau^n P(\xi/\tau)=1\) for \(\xi\) by the holomorphic implicit function theorem near a root at \(\tau=0\). There are nonreal conjugate choices. Choose one with \(-(d\cdot e)\operatorname{Im}z_R\ge0\) for all large \(R\). Along the lifted tail \(w=\pm R\) is real. Hence the incident modulus is at least one and
\[
 r^2=R^2+O(R+R^{4/n}),\qquad
 \operatorname{Im}(r^2)=O(R^{4/n}),\qquad
 |\operatorname{Im}r|=O(R^{4/n-1}).
\]
The final estimate follows from \(2\operatorname{Re}r\,\operatorname{Im}r=\operatorname{Im}(r^2)\) and \(|\operatorname{Re}r|\sim R\) on either sheet. Since \(|\zeta|=O(1)\), (2) is \(O(R^{-1})\), again a contradiction.

For a noncircular ellipse assign the shorter semiaxis \(B_0\) to \(e\) and the longer \(A_0>B_0\) to \(f\), and use \(P(z)=A_0^2(1-z^2/B_0^2)\). With \(w=\pm R\) real, choose \(z_R=\pm iB_0\sqrt{R^2/A_0^2-1}\) to make the incident modulus at least one. Now \(r^2=(1-B_0^2/A_0^2)R^2+O(R)\) and \(|\operatorname{Im}r|=O(1)\). Estimate (2) again tends to zero.

## Circular arcs

Let the circle have center \(p\), radius \(A_0>0\), and directions \(e,f\) spanning its plane, so \(P(z)=A_0^2-z^2\). Suppose first the in-plane component of \(p\) is nonzero. On \(w=\pm R\), \(z_R=\pm i\sqrt{R^2-A_0^2}\),
\[
 r^2=|p|^2+A_0^2+2(p\cdot f)w+2(p\cdot e)z_R .
\]
The nonzero in-plane component makes \(|r|\) comparable to \(\sqrt R\), for any choices of signs. If \(d\) has nonzero projection in the plane, choose \(e\) with \(d\cdot e\ne0\) and the imaginary sign giving incident modulus \(\exp(k|d\cdot e|\sqrt{R^2-A_0^2})\). Here \(|\operatorname{Im}r|=O(\sqrt R)\) and \(|\zeta|=O(\sqrt R)\), so (2) grows at most as \(C\exp(C\sqrt R)\) for a constant \(C\) independent of \(R\). The incident field dominates.

If \(d\) is perpendicular to the circle plane, choose \(f\) along the in-plane component of \(p\). Then \(p\cdot f>0\) and \(p\cdot e=0\). Take the lift \(w=+R\), using a loop around a simple root of \(P\) in the connecting path to change its sign if necessary. Any accompanying change of the \(r\) sheet is allowed. Now \(r^2\) is positive, the incident modulus is one, and \(|\zeta|=|d\cdot p/r|=O(R^{-1/2})\). Thus (2) tends to zero.

Finally suppose \(p\) is perpendicular to the circle plane, and \(d\) has nonzero projection into that plane. This real arc lies on the concentric sphere at fixed radius \(r_0=\sqrt{|p|^2+A_0^2}\ne a\). The variable \(\zeta\) is nonconstant on every open arc. At fixed \(r_0\), (1) is an entire function of \(\zeta\). Zero on the interval of values of \(\zeta\) makes the whole concentric sphere nodal. For an angular order \(\ell\) sufficiently large that \(\ell(\ell+1)/\max(r_0,a)^2>k^2\), the corresponding mode multiplied by \(r\) solves the radial Dirichlet equation between \(r_0\) and \(a\) with strictly positive potential \(\ell(\ell+1)/r^2-k^2\). Both boundary values would be zero, so the energy identity would force this mode to vanish identically. This is impossible because its incident coefficient is nonzero and the regular and outgoing radial solutions are linearly independent. A centered circular arc in a plane perpendicular to \(d\) has constant \(r\) and \(\zeta\), so this test leaves such an arc open. [Concentric sphere modal exclusion](sphere-all-frequency.md#an-all-frequency-spherical-continuation-obstruction)

## Radial profiles regular on the whole real angular interval

For axial incidence there is a further all-frequency exclusion that applies to centered radial graphs without requiring a planar polynomial arc. With center at the origin and \(z=\omega\cdot d\), let the comparison wall be the radial graph \(r=R(z)>0\) for \(-1\le z\le1\). Suppose its profile is the restriction of a meromorphic function on \(\mathbb C\) that is regular on this interval. If \(R\) is nonconstant, the far fields differ for every \(k>0\). In particular this excludes every nonconstant finite Legendre ansatz and every nonconstant real rational radial profile with no poles on the physical interval.

On the wall, the incidence phase is \(kzR(z)\), and the angular argument of the separated formula is \(z\). Insert \(r=R(z)\) and \(\zeta=z\) into (1) using these two scalar arguments. The result is holomorphic on the plane with the zeros and poles of \(R\) removed. The removed set is discrete, so this plane domain is connected. Matching would give zero on the real angular interval and hence everywhere on that domain. The ratio of the scattered modulus to the incident modulus, by the signed estimate (2), is bounded by
\[
 \frac{a}{|R(z)|}e^{b+b^2/6}(1+2bM)e^{bM}
 \exp\!\bigl(-k\operatorname{Im}((1-z)R(z))\bigr),
 \qquad M=1+2|z|,\quad |R(z)|\ge a.
 \tag{3}
\]
We find parameters on which this bound tends to zero.

If \(R\) has a finite pole \(z_0\), then \(z_0\ne1\) by regularity on the physical interval. The function \(G(z)=(1-z)R(z)\) has a pole there of the same order. Choose a ray approaching \(z_0\) on which the leading Laurent term of \(G\) is positive imaginary. Then \(\operatorname{Im}G(z)\to+\infty\), \(|R(z)|\to\infty\), and \(M\) stays bounded. This gives the contradiction through (3).

If \(R\) has no finite pole it is entire. The function \(G\) is nonaffine, because \(G(1)=0\) and an affine such \(G\) would give constant \(R\). Choose a nonzero Taylor coefficient \(a_m\) of \(G\) at zero with \(m\ge2\). For \(T>0\), put
\[
 H_T(\theta)=\operatorname{Im}G(Te^{i\theta})-\operatorname{Im}G(0),
 \qquad H_T^*=\max_\theta H_T(\theta).
\]
The mean of \(H_T\) is zero. Its \(m\)-th Fourier coefficient has modulus \(|a_m|T^m/2\), by expanding \(G\) and its conjugate. Its absolute mean is at most \(2H_T^*\), since its positive and negative parts have equal means and the positive part is bounded by \(H_T^*\). Hence \(H_T^*\ge |a_m|T^m/4\). At a maximizing point \(z_T\) we have \(\operatorname{Im}G(z_T)\ge cT^m\) for large \(T\), and \(|R(z_T)|\ge cT^m/(1+T)\to\infty\). Since the angular factor in (3) grows only as a linear factor times \(e^{O(T)}\), the bound tends to zero. The incident field and the scattered continuation cannot cancel there. Lean verifies the scalar phase comparison with a linear angular prefactor. The Mie series estimates and continuation arguments are proved here on paper. [Lean phase estimate](../InverseScattering/OuterSphereContinuation.lean)

## Polynomial radial graphs about an arbitrary center

The ball also differs at every frequency and incidence from any comparison wall
\[
 X=p+R(\omega)\omega,\qquad \omega\in S^2 ,
\]
where \(p\in\mathbb R^3\) is arbitrary (relative to the reference ball center), and \(R>0\) is a nonconstant restriction of a real polynomial to the sphere. This includes finite spherical-harmonic expansions with any orientations or translations.

Choose a great-circle plane on which \(R\) is nonconstant and onto which \(d\) projects nontrivially. For the first property, take two nonantipodal directions with different values of \(R\). If their plane is perpendicular to \(d\), perturb the plane and directions slightly, preserving the difference by continuity. With an orthonormal basis \(e,f\) of this plane and complex parameter \(t\ne0\), set
\[
 z(t)=\frac{t+t^{-1}}2,\qquad s(t)=\frac{t-t^{-1}}{2i},
 \qquad \omega(t)=z(t)e+s(t)f.
\]
Then \(\omega(t)\cdot\omega(t)=1\) and \(t=e^{i\theta}\) parametrizes the real circle. The function \(R(\omega(t))\) is a nonconstant Laurent polynomial, real on \(|t|=1\). Its coefficients at degrees \(\pm j\) are conjugate, so it has a highest positive degree \(n\ge1\) with coefficient \(c_n\ne0\). The continued position \(X(t)=p+R(\omega(t))\omega(t)\) satisfies
\[
 d\cdot X(t)=\frac{c_n}{2}(d\cdot e-i\,d\cdot f)t^{n+1}+O(|t|^n).
\]
The leading coefficient is nonzero because \(d\) has nontrivial projection into the plane. Choose a ray \(t=T e^{i\phi}\), \(T\to+\infty\), so the incident modulus grows at least as \(\exp(c_1 T^{n+1})\), \(c_1>0\).

The radius square is also a Laurent polynomial,
\[
 r(t)^2=|p|^2+R(\omega(t))^2+2R(\omega(t))\,p\cdot\omega(t).
\]
If \(n\ge2\), its degree is \(2n>n+1\) with coefficient \(c_n^2\). Thus \(|r|\asymp T^n\) and \(|\zeta|=O(T)\) on the ray. For \(n=1\), rotate the basis in the plane so \(R(\omega(t))=\beta+\alpha z(t)\) with real \(\alpha\ne0\) and \(\beta>0\). Either \(r^2\) has nonzero coefficient of \(t^2\), giving \(|r|\asymp T\) and \(|\zeta|=O(T)\), or cancellation forces \(p\cdot e=-\alpha/2\), \(p\cdot f=0\). In the latter case \(r^2=|p|^2+\beta^2+\alpha\beta z(t)\), hence \(|r|\asymp T^{1/2}\) and \(|\zeta|=O(T^{3/2})\).

In each case \(r^2\) has only finitely many zeros in \(\mathbb C^\times\). An initial real nodal arc of this meridian continues to the selected ray in the complement of these zeros by lifting the square root. Estimate (2) bounds the scattered field on either sheet by a polynomial factor times \(\exp(O(T^n+T))\) for \(n\ge2\), and by a polynomial factor times \(\exp(O(T^{3/2}))\) for \(n=1\). Each bound grows more slowly than the incident modulus, contradicting a propagated zero. Constant radial profiles are covered by the [two-ball comparison](sphere-all-frequency.md#an-all-frequency-spherical-continuation-obstruction).

## Why continuation of the inner layer can still be blocked

Return to a strictly nested comparison \(\overline D\subset B_a(0)\) containing a concentric open ball \(B_b(0)\) with \(0<b<a\), and use \(b\) in this paragraph for that core radius. On the complex outer sphere, write \(X=x+i v\). Then \(x\perp v\) and \(|x|^2-|v|^2=a^2\). For \(v\ne0\), the real characteristic circle
\[
 |y-x|=|v|,\qquad y\cdot v=0
\]
consists of real sources with \((X-y)\cdot(X-y)=0\). With \(e_0=x/|x|\), its points \((|x|\pm|v|)e_0\) have distances \(|x|\pm|v|\) from the origin. The outer endpoint is outside the inner obstacle. The inner endpoint belongs to the closed core ball once
\[
 |v|\ge\frac{a^2-b^2}{2b},
\]
since this is equivalent to \(\sqrt{a^2+|v|^2}-|v|\le b\). It then lies in the inner closure. If it is on the wall, it is itself a characteristic source. Otherwise a circular arc joining the two endpoints crosses the wall. So some actual inner source has squared distance zero at every point of the complex outer sphere beyond this bound. The cutoff is sharp for the concentric inner ball \(D=B_b(0)\), since below it the minimum radius on the characteristic circle is greater than \(b\).

This is a restriction on keeping every individual kernel holomorphic along an escape. The argument above instead continues the already identified ball field on its radius cover, and applies the identity principle on the comparison nodal arc. [General nearby-wall characteristic obstruction](elliptic-wall-sections.md#how-a-nearby-inner-wall-can-obstruct-the-kernel-path)
