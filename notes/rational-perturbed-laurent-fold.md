# A rational perturbation of the cubic returning meridian

Fix \(A>B>0\), \(C>0\), \(A-B>9C\) and \(R>1\). Let
\[
 f(w)=\frac{w}{1+w^4/R^4},\qquad
 L(w)=Aw+B/w+Cw^3+\varepsilon f(w),\qquad M(w)=L(1/w).
\]
For all sufficiently small real \(\varepsilon\) this gives a smooth, real-analytic, strictly convex nonspheroidal wall of revolution on \(|w|=1\), with \(z=(L+M)/2\) and signed transverse radius \(\rho=(L-M)/(2i)\). The poles introduced off the unit circle preserve the geometry and the cubic rotated-tail hypotheses of the [Laurent argument](laurent-rotated-tail.md). The conclusion here is the verification of that geometry, an explicit equal-fold nested family, and reconstruction from a common tail. The physical no-second-zero step is the rotated-tail continuation and energy argument in the linked note.

## Physical wall and one returning fold

Set \(a=A+B\) and \(b=A-B\). For \(\varepsilon=0\), the real meridian is
\[
 z=a\cos\theta+C\cos3\theta,\qquad
 \rho=b\sin\theta+C\sin3\theta .
\]
For \(0<\theta<\pi\), the ratio \(\rho/\sin\theta\) is at least \(b-C>0\), and \(-z'/\sin\theta\) is at least \(a-3C>0\). The signed curvature numerator is
\[
 z'\rho''-\rho'z''
 = ab+27C^2+C\left[(9a+3b)\sin\theta\sin3\theta
                     +(9b+3a)\cos\theta\cos3\theta\right].
\]
The bracket is bounded below by \(-(9a+3b)\), using the two unit trigonometric vectors and \(a>b\). The numerator is therefore at least \((a-3C)(b-9C)>0\). The perturbation is analytic on a fixed neighborhood of the unit circle. Its real part is even and its imaginary part is odd in the signed polar parameter at either pole, by reality of the coefficients and oddness of \(f\). Thus the perturbation of \(\rho/\sin\theta\) and of \(z'/\sin\theta\) stays uniformly bounded after division by \(\varepsilon\), including at the two endpoints. Strict monotonicity, positive radius on the open half-meridian, and the curvature bound all persist for small \(|\varepsilon|\). The transverse derivative remains nonzero at each pole; expressing height there as an even analytic function of signed transverse radius gives smooth analytic poles after rotation. The graph \(\rho(z)\) is strictly concave, giving positive hoop curvature away from the poles and strict convexity of the resulting filled solid. Oddness and reality also give equatorial reflection symmetry.

The meridian is algebraic because \(L,M\) are rational. It cannot be the meridian of a spheroid. By symmetry an axial spheroid with this wall would have to be centered at zero, and its axis and transverse semiaxes \(h,r>0\) would give the rational identity
\[
 \frac{(L+M)^2}{4h^2}-\frac{(L-M)^2}{4r^2}=1 .
\]
At infinity \(L\sim Cw^3\) and \(M\sim Bw\). The coefficient of \(w^6\) then forces \(h=r\), but the remaining identity \(LM/h^2=1\) diverges as \(w^4\).

On the real path \(w=s\ge1\), the unperturbed \(L'(s)>0\), \(M''(s)=2A/s^3+12C/s^5>0\), \(M'(1)<0\), and \(M'(s)\to B\). The first derivatives of \(f(s)\) and \(f(1/s)\) are bounded there, and the second derivative of \(f(1/s)\) multiplied by \(s^3\) is bounded there. Thus small \(|\varepsilon|\) preserves the strict derivative conditions and the positive limit of \(M'\). The difference of the unperturbed first derivatives satisfies \(L'-M'\ge A-B>0\), so that property also persists. Hence \(x=M(s)\) has exactly one nondegenerate minimum \(\alpha\) at \(s_*>1\), while \(y=L(s)\) is strictly increasing and \(y>x\) for \(s>1\). Both coordinates stay positive for sufficiently small \(|\varepsilon|\). The common initial value \(L(1)=M(1)\) is the unique maximum height of the physical wall. This gives the local real-pole, incoming, and returning charts of the [polar construction](laurent-polar-fold.md#from-the-real-pole-to-a-characteristic-seed).

## The rotated tail and recovery without a global parameter inverse

At infinity the perturbation in \(L\) is \(O(w^{-3})\) and that in \(M\) is \(O(w^{-1})\). Both Laurent series are real and odd. The outgoing inverse of \(x=M(w)\) is holomorphic at infinity in reciprocal coordinates, since \(M\) has a simple pole there with nonzero leading coefficient \(B\). On this branch
\[
 S(x)=L(w(x))=(C/B^3)x^3+O(x),
\]
with a convergent real odd Laurent series. The quarter-circle \(x=X_0 e^{i\theta}\), \(0\le\theta\le\pi/2\), can therefore be taken sufficiently far beyond the finite poles, with \(S(x)\) in the same enlarged ordinate sector as in the [rotated-tail domains](laurent-rotated-tail.md#rotating-the-common-post-fold-determination). For sufficiently large real \(X\), write \(S(iX)=-iY(X)\), where \(Y(X)=(C/B^3)X^3+O(X)\) is real and increasing. Its derivative bounds follow termwise from the convergent series. In \(T=(Y+X)/2,H=(Y-X)/2\) the same inversion gives \(1-dH/dT\asymp T^{-2/3}\), with its first three derivatives bounded by that quantity times the respective inverse powers of \(T\). The finite complex poles do not enter this tail or the positive real fold path.

Suppose two members have the same returned rotated graph on an open tail. Analyticity gives equality of their outgoing functions \(S_j(x)\) for large positive real \(x\), and then for every \(x>\max(\alpha_1,\alpha_2)\). If the minima differed, the outgoing derivative at the larger one would grow as a nonzero multiple of \((x-\alpha_j)^{-1/2}\), since \(L'_j(s_{*,j})>0\) and the fold is simple. The other outgoing graph is regular there. This is impossible. With common \(\alpha\), use for each meridian the analytic increasing coordinate
\[
 p=\operatorname{sgn}(s-s_{*,j})\sqrt{M_j(s)-\alpha}.
\]
Its derivative is nonzero through the minimum and on the physical-to-returning segment. In this coordinate each graph gives an analytic height \(y_j(p)\) with \(x=\alpha+p^2\). The two heights agree for positive \(p\), hence on their whole common interval including negative \(p\). If their first diagonal parameters at \(s=1\) differed, at the larger of those parameters one graph would have \(y=x\) and the other \(y>x\), a contradiction. They therefore have the same first diagonal and the same analytic curve germ there. At the initial diagonal the derivative of \(y-x\) with respect to \(p\) is nonzero, since \(y' >0\) and \(x'<0\) there. The common complex curve is therefore a graph \(z=z(\rho)\) near that point. Each real physical meridian is this graph for small real signed \(\rho\), since its unit-circle parametrization has nonzero transverse derivative at the pole. The two embedded connected real-analytic meridians then coincide everywhere. Only local inverses on the selected physical, fold, and returning charts are used.

## Strict nesting with the same first fold

Take \(A=2\), \(B=1\), \(C=1/100\), \(R=2\), and \(\varepsilon=0\) as the inner reference. Its fold parameter obeys \(s_*^2>2\), by the equation \(Bs_*^4-As_*^2-3C=0\). Set \(A(t)=2+t\), \(C(t)=1/100\) and \(\varepsilon(t)=t^2\), and vary \(B(t)\) with \(B(0)=1\) to keep \(\alpha=\min_{s\ge1}M(s)\) exactly fixed. This is possible by the implicit function theorem: the simple minimizer depends smoothly on the parameters and, at the base, \(\partial_B\alpha=s_*>0\), \(\partial_A\alpha=1/s_*\). Thus \(B'(0)=-s_*^{-2}\).

The initial wall velocity in the \((z,\rho)\) plane is \((\dot a\cos\theta,\dot b\sin\theta)\), where \(\dot a=1-s_*^{-2}>1/2\) and \(\dot b=1+s_*^{-2}>1\). Its dot product with the outward normal vector before normalization, \((\rho',-z')\), is
\[
 b\dot a\cos^2\theta+a\dot b\sin^2\theta
 +3C(\dot a\cos\theta\cos3\theta+\dot b\sin\theta\sin3\theta).
\]
The first two terms sum to more than \(1/2\); the absolute correction is at most \(3C(\dot a+\dot b)=3/50\). Thus the normal variation is uniformly strictly outward, including at the poles. The nearby walls are normal graphs with strictly positive displacement for all sufficiently small \(t>0\), giving strict nesting. Both walls are nonspheroidal by the rational identity above. They are not homothetic. Their ratio of polar height to equatorial radius has strictly negative first derivative at the base: the base heights are \(a+C=3+C\) and \(b-C=1-C\), with derivatives \(0<\dot a<1\) and \(\dot b>1\), since \(\varepsilon'(0)=0\). The first fold invariant is identical, so the rotated-tail comparison supplies the additional distinction for this family.
