# An explicit pairwise neighborhood of the late-maximum meridian

Let \(F(h)=\sqrt{1+h^2}\,J(h^2)\) be the [late-maximum benchmark](late-maximum-profile.md), with the rational function
\[
 J(t)=1+\frac{1}{10(1+(10000t-100)^2)}
        -\frac{4}{5(1+(10000t-2500)^2)}
        +\frac{6}{5(1+(10000t-4900)^2)} .
\]
Take any two profiles \(F_i,F_o\) in the complete positive real analytic algebraic meridian class of the [critical-separation theorem](meridian-critical-separation.md). In particular they describe strictly nested smooth coaxial sound-soft obstacles with connected exteriors, the same equatorial plane of reflection, and regular outermost equatorial germs. Suppose that each \(j=i,o\) satisfies
\[
 \sup_{0\le h\le2}|F_j(h)-F(h)|\le10^{-14},
 \qquad
 \sup_{0\le h\le2}|F_j'(h)-F'(h)|\le10^{-14}.
 \tag{1}
\]
Then the pair has different full complex far fields for a single axial plane wave at every \(k>0\). The radius is in the value and derivative norms of the continued imaginary meridian on the indicated segment.

## The signed enclosures

Put \(x=F-h\), \(y=F+h\), and \(I=[-1/1000,1002/1000]\). The exact rational certificate gives \(1<F(0)<1001/1000\) and the following implications on \(0\le h\le2\):
\[
\begin{aligned}
 |F'(h)-1|\le 1/10,\ x(h)\in I
 &\ \Longrightarrow
 x(h)\in[.521,.524]\cup[.614,.617]\cup[.909,.912],\\
 |F'(h)+1|\le 1/10,\ y(h)\in I
 &\ \Longrightarrow\
 y(h)\in[.722,.725].
\end{aligned}
\tag{2}
\]
The gap between the two value sets exceeds \(1/10\). The decimals are exact rational endpoints.

To verify (2), the checker splits \(t=h^2\in[0,4]\) dyadically. Let \(v_c=10000t-c\), and enclose each term \(w/(1+v_c^2)\) and \(-2(10000)wv_c/(1+v_c^2)^2\) by interval arithmetic. Rational square-root enclosures then bound \(x\), \(y\), and the signed derivative
\[
             F'(h)=\sqrt{\frac{t}{1+t}}\bigl(J(t)+2(1+t)J'(t)\bigr).
\]
For each sign a cell is accepted if its derivative interval misses the target slope band, its value interval misses \(I\), or the value interval is contained in one of the displayed ranges. This covers the closed interval, including all cell endpoints. The square-root bounds use integer square roots with rational outward rounding and the other operations use exact rationals. The checker accepted 71 cells at maximum depth 20. [Exact signed-neighborhood checker](../experiments/certify_late_maximum_neighborhood.py)

A direct global bound suffices to propagate a strict slope gap. Each term of \(J'\) uses \(|v|/(1+v^2)^2\le1\), and each term of \(J''\) uses \(|1-3v^2|/(1+v^2)^3\le1\). The sum of absolute weights is \(21/10\). Thus \(|J'|\le42000\) and \(|J''|\le420000000\), while \(1/5\le J\le23/10\). With \(S=\sqrt{1+h^2}\) one has
\[
 F''=\frac{J}{S^3}+\left(2S+\frac{4h^2}{S}\right)J'+4h^2S J''.
\]
Since \(1\le S\le3\) and \(h^2\le4\), we can use \(M=3\cdot10^{10}\) as a bound on \(|F''|\) throughout \([0,2]\). No bound on the second derivatives of \(F_i,F_o\) enters the comparison.

## Excluding the first-contact order

Suppose the far fields matched. Let \(a>0\) be the common first even obstruction level and \(H\) the earliest first ordinate contact of the two walls with \(a\). The [chronology obstruction](shared-extrema-chronology.md) supplies a minimum at \(s<H\) on that same wall, denoted \(F_d\) in this proof. Specifically,
\[
 0<s<H<a<E_i,\qquad
 F_d'(s)=1,\qquad F_d(s)-s=F_d(H)+H=a,\qquad F_d'(H)+1\le0 .
\]
Put \(\varepsilon=10^{-14}\) and \(\gamma=1/10\). Both \(x(s)\) and \(y(H)\) differ from \(a\) by at most \(\varepsilon\), so they lie in \(I\), using \(a<E_i\le F(0)+\varepsilon\). Also \(|F'(s)-1|\le\varepsilon\). If \(F'(H)+1\ge-\gamma\), then \(|F'(H)+1|\le\gamma\), since \(F_d'(H)+1\le0\) and (1) gives \(F'(H)+1\le\varepsilon\). The two implications (2) would then force \(|x(s)-y(H)|>1/10\), contradicting \(|x(s)-y(H)|\le2\varepsilon\). Hence \(F'(H)+1<-\gamma\).

Take \(L=\gamma/(4M)=1/(1.2\cdot10^{12})\). The interval \([H,H+L]\) lies in \([0,2]\), and the curvature bound gives \(F'(h)+1<-3\gamma/4\) throughout it. Thus both candidate ordinates have derivative below \(-\gamma/2\) there by (1), including the earliest contact, which is transverse. Equal first contact heights would give a common wall germ and contradict nesting by the [first-ordinate reflection theorem](first-ordinate-reflection.md). The other ordinate is therefore above \(a\) at \(H\), with excess at most \(2\varepsilon<\gamma L/2\). By the mean-value theorem it reaches \(a\) for the first time before \(H+L\).

For a transverse earliest contact, the same reflection theorem forces the other wall's abscissa to have an intervening local minimum between the two first contact heights. Its abscissa derivative is its ordinate derivative minus two, strictly negative throughout \([H,H+L]\). This is the contradiction. The continuation and chronology hypotheses are those of the complete algebraic meridian class, even though the numerical neighborhood test itself only uses \(0\le h\le2\). [Geometric contact argument](meridian-critical-separation.md#from-one-first-contact-to-an-intervening-minimum)
