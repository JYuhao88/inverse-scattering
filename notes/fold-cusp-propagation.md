# Propagating the fold cusp by a free Cauchy evolution

Take the [returning-fold setting](returning-schwarz-branches.md) for one axial incident wave \(e^{ikz}\), \(k>0\). Write \(T=(x+y)/2\), \(H=(y-x)/2\), \(z=-iH\), and \(x=\alpha\) for the fold characteristic. Let the lower returning zero wall be \(H=l(T)\). Assume on its tail that \(l\) is smooth, \(l(T)\to\infty\), and
\[
 a(T)=l'(T)>0,\qquad a(T)\to0,\qquad a',a''\in L^1([T_0,\infty)).
\]
**For all sufficiently large \(T\), the continued returning field has no zero at \(l(T)<H<T-\alpha\).** A matched wall whose trace reaches this same sheet cannot lie above the lower wall at arbitrarily large \(T\). This includes inverse tails such as \(C\log T\) and permits arbitrarily small positive gaps. The conclusion uses the actual growing axial incident wave on this continuation.

The assumptions imply \(l=o(T)\) and \(a'\to0\). For the latter, integrability of \(a''\) gives a finite limit of \(a'\), which must be zero since \(a'\in L^1\). For sufficiently large \(T\), the moving wall is uniformly timelike, with \(a\le b<1\).

## The compact cusp data and exact agreement in a fixed edge strip

Write \(M=V_+-V_-\) for the difference of the two determinations of the gauged physical total field \(\sqrt T\,u(-iH,T)\). The Goursat continuations give this difference in \(l(T)\le H\le T-\alpha\), with
\[
 (\partial_T^2-\partial_H^2+v(T))M=0,qquad
 v(T)=k^2+1/(4T^2),\qquad M(T,l(T))=-V_-(T,l(T)).
\]
Near the null edge \(X=T-H-\alpha=0\) the odd part of the lifted analytic solution has the form
\[
 M=X^{1/2}C(X,y),\qquad y=T+H,
\]
with \(C\) analytic locally on the edge; the compact segment charts agree. The zero extension across \(X=0\) obeys the same equation there in the distributional sense. In characteristic coordinates differentiate first in \(y\) at fixed \(X\). This gives \(X_+^{1/2}C_y\) locally. Its \(x\) derivative is locally integrable and has no delta term, since the undifferentiated expression is continuous and zero at \(X=0\). The coefficient relation on the positive side therefore extends across the edge. In fact the fold recurrence gives \(C_y(0,y)=0\), although continuity and the \(X^{1/2}\) factor suffice for this no-delta argument. [Fold continuation and coefficient recurrence](returning-schwarz-branches.md#recovering-the-first-real-singular-coordinate)

Choose an initial time \(T_0>0\) in the tail and put \(H_0=T_0-\alpha\). At that time take the Cauchy data \((M,M_T)\), after zero extension, multiplied by a cutoff supported in a small neighborhood of \(H_0\) and equal to one for \(0\le H_0-H\le\delta\). These data have the forms
\[
 f_0(H)=(H_0-H)_+^{1/2}A(H_0-H),\qquad
 f_1(H)=(H_0-H)_+^{-1/2}B(H_0-H)
\]
for smooth compactly supported amplitudes on the half-line, with the singular power interpreted as its locally integrable zero extension. Let \(q\) be the homogeneous whole-line evolution of these data with mass \(v(T)\). The finite-speed property applies to these data: the one-dimensional d'Alembert formula with the Volterra term for \(-v(T)q\) gives a continuous solution and local uniqueness on each finite past cone, since \(f_0\) is continuous, \(f_1\) is integrable, and \(v\) is bounded on finite positive time intervals. The zero-extended \(M\), where defined in such a cone, satisfies the same formula by the distributional equation and its local Cauchy traces. This also follows by applying the distributional d'Alembert formula to the difference with zero initial traces; the remaining integral equation on the cone has only the zero solution by iteration.

The smallest height in the past cone at time \(s\) of a point with \(0\le X\le\delta\) is \(s-\alpha-X\). By increasing \(T_0\) if needed, \(s-\alpha-\delta>l(s)\) for every \(s\ge T_0\). The cone lies above the moving wall, and its initial segment is contained in the region of agreement of the data and their zero extensions. Thus
\[
 q=M\quad\text{on }0\le X\le\delta
 \quad\text{for every }T\ge T_0,qquad
 q=0\quad\text{on }X<0 .
\]
The second assertion follows from the initial right support bound \(H\le H_0\). Subtracting \(q\) removes the entire cusp on a strip, with no inhomogeneous null-edge forcing.

## Fourier estimates for the free evolution

Let \(\omega=(k^2+\xi^2)^{1/2}\). The exact Fourier-mode equation is
\[
 \widehat q_{TT}+(\omega^2+1/(4T^2))\widehat q=0.
\]
A fundamental pair is \(h_\pm(T,\xi)=\sqrt T\,H_0^{(1,2)}(\omega T)\). With the convention \(W=h_+h_-'-h_+'h_-\), its time Wronskian is \(-4i/\pi\), so
\[
 \widehat q(T,\xi)=W^{-1}
 \big[
 h_+(T)(h_-'(T_0)\widehat f_0-h_-(T_0)\widehat f_1)
 +h_-(T)(h_+(T_0)\widehat f_1-h_+'(T_0)\widehat f_0)
 \big].
\]
Here the subscript zero on the Hankel functions denotes order. [Bessel equation](https://dlmf.nist.gov/10.2#E1) · [Hankel Wronskian](https://dlmf.nist.gov/10.5#E5)

For \(T\ge T_0\), write
\[
 h_\pm(T,\xi)=\omega^{-1/2}e^{\pm i\omega T}b_\pm(\omega T).
\]
The demodulated functions \(b_\pm(r)=\sqrt r\,e^{\mp ir}H_0^{(1,2)}(r)\) have \(\partial_r^j b_\pm(r)=O_j(r^{-j})\) on \(r\ge kT_0>0\). For large \(r\) this follows from the Hankel asymptotics on a common sector about the positive axis: the demodulated functions are uniformly bounded on disks of radius a fixed small multiple of \(r\), so Cauchy's estimate supplies each derivative. On the remaining compact positive interval the functions are analytic. Consequently \(b_\pm(\omega T)\) have uniform Fourier-symbol bounds of order zero, meaning that each \(\xi\) derivative lowers order by one, and differentiating in \(T\) introduces at most a factor of order \(\omega\) when the oscillation is included. [Hankel asymptotic expansions on sectors](https://dlmf.nist.gov/10.17#E5)

Remove their common translation factor \(e^{-iH_0\xi}\) from the transforms of the data. The resulting Fourier amplitudes of \(f_0,f_1\) have symbol orders \(-3/2,-1/2\), respectively. In detail, differentiating the shifted transform \(j\) times inserts \(s^j\) into the transform of \(s^\beta a(s)\), \(s\ge0\), \(\beta=1/2\) or \(-1/2\). The part \(s\lesssim |\xi|^{-1}\) is bounded by \(C|\xi|^{-\beta-j-1}\). On each dyadic interval above that scale, integrate by parts more than \(\beta+j+1\) times; cutoff derivatives cost the inverse interval scale and the summed bound has the same order. Low frequencies are smooth by compact support and integrability.

It follows that \(q\) is the sum of two oscillatory integrals with phases
\[
 \xi(H-H_0)\pm\omega(T-T_0)
\]
and amplitudes uniformly of order \(-3/2\) in \(\xi\). The terms containing \(\widehat f_1\) gain the extra power \(\omega^{-1}\) shown by the two Hankel factors. In the terms with \(\widehat f_0\), one initial time derivative supplies the compensating power \(\omega\). Absolute integration gives \(\sup_H|q(T,H)|\le C\) for every \(T\ge T_0\).

For every fixed \(b_0<1\) and fixed number of derivatives, all space and time derivatives of that order satisfy \(O(T^{-1/2})\) uniformly on \(|H|\le b_0T\) as \(T\to\infty\). At large frequencies, \(\omega'\to\pm1\) separates the phase from stationarity on this region. After differentiating in \((T,H)\), the amplitude has its order raised by at most the number of derivatives, and arbitrarily many integrations by parts in \(\xi\) give uniform rapid decay on the high-frequency part. This is valid first with a smooth cutoff in \(\xi\) and then in the oscillatory sense: enough integrations by parts make the resulting amplitudes absolutely integrable uniformly as the cutoff is removed. On a fixed compact frequency interval the phase divided by \(T-T_0\) has second derivative of absolute value \(\omega''=k^2/\omega^3\), bounded below by a positive constant. The second-derivative oscillatory integral estimate gives \(O(T^{-1/2})\). The same high-frequency argument without uniformity in \(H/T\) gives smoothness locally away from the two null fronts \(H=H_0\pm(T-T_0)\).

The energy proof can start at a later time \(T_1\). At such times the left-going front is below the wall and the right-going front has been removed exactly in the strip \(X\le\delta\). Thus the unknown has compatible smooth data at the moving-wall corner \(T=T_1, H=l(T_1)\); no smoothness requirement at the earlier cusp initial time is needed for its energy estimates.

## Energy after straightening the lower wall

Extend \(M-q\) by zero above the null edge, so it solves the homogeneous equation on \(H\ge l(T)\), has compact support at each fixed time, and has lower trace \(-g(T)\), where
\[
 g(T)=V_-(T,l(T))+q(T,l(T)),\qquad D(T)=\sqrt T\,e^{k l(T)} .
\]
Use \(s=H-l(T)\) and the lift \(M_{\rm app}=-g(T)e^{-ks}\). The unknown \(w=M-q-M_{\rm app}\) satisfies zero Dirichlet data on \(s=0\) and
\[
 P w=f,\qquad
 P=\partial_T^2-2a\partial_T\partial_s-(1-a^2)\partial_s^2-a'\partial_s+v.
\]
The source is minus the image of the lift under the same operator. The initial values of \(w\) and its needed derivatives have finite energy; above the support of \(M-q\), they are the derivatives of an exponentially decreasing spatial lift.

On a fixed-width neighborhood of the lower wall the principal layer before gauging, and each fixed-order derivative used here, is \(O(T^{-1})\). Indeed the source distance square has real part comparable to \(T^2\), imaginary part \(O(l(T)+1)\), and derivatives of the positive-real-part root of bounded order. The root's imaginary part stays bounded since \(l=o(T)\); differentiation under the compact source integral preserves the \(T^{-1}\) factor. Combine this with the subluminal estimate for \(q\). For \(g-D\), the first two derivatives along the graph, including order zero, are bounded by \(C T^{-1/2}(1+|a'|)\); the third is bounded by \(C T^{-1/2}(1+|a'|+|a''|)\). All other factors there are bounded since \(a,a'\) are bounded on the tail. Thus the lift of \(g-D\) contributes at most \(C T^{-1/2}(1+|a'|)\) to \(\|f(T)\|_2\) and at most \(C T^{-1/2}(1+|a'|+|a''|)\) to \(\|f_T(T)\|_2\), with \(T\) derivatives at fixed \(s\).

For the lift of the incident part \(D\), direct differentiation in \((T,H)\) cancels the \(k^2\) mass with the second spatial derivative. The remaining coefficient multiplying the lift is
\[
 R=4k^2a^2+2ka'+2ka/T .
\]
Thus \(\|f_{\rm inc}\|_2\le C D(|a|^2+|a'|+|a|/T)\). Its time derivative at fixed \(s\) is bounded in \(L^2\) by \(C D(a^2+a/T+|a'|+|a''|)\), using \(D'/D=1/(2T)+ka\) and the derivative of \(R\). In particular
\[
 \|f(T)\|_2=o(D(T)),\qquad
 \int_{T_1}^T(\|f(t)\|_2+\|f_T(t)\|_2)\,dt=o(D(T)).
\]
For the first assertion use \(a,a'\to0\). For the second, the scattered and free-cusp terms integrate to \(O(\sqrt T+1)=o(D(T))\). Given an integrable coefficient \(b\), the monotone weight \(D\to\infty\) satisfies \(\int_{T_1}^T D(t)|b(t)|dt=o(D(T))\) by splitting into an initial compact interval and a tail of small \(L^1\) norm. The remaining incident terms satisfy \(D(a^2+a/T)\le k^{-1}(a+T^{-1})D'\); their integral is \(o(D(T))\) by the same splitting with respect to \(D'\,dt\), since \(a+T^{-1}\to0\).

Take the energy of \(w\) and of \(p=w_T\) on the fixed half-line,
\[
 E[u]=\|u_T\|_2^2+(1-a^2)\|u_s\|_2^2+v\|u\|_2^2 .
\]
The cross term pairs to a boundary value of \(|u_T|^2\), zero by the Dirichlet trace and exponential spatial tail. The coefficient derivatives contribute bounded multiples of \((|a'|+|v'|)E[u]\). Differentiating the equation once in \(T\) gives extra terms \(2a'w_{Ts}+(1-a^2)'w_{ss}+a''w_s-v'w\). The original equation controls \(\|w_{ss}\|_2\) by \(C(\sqrt{E[w]+E[p]}+\|f\|_2)\) because \(1-a^2\) is bounded below. Thus the combined energy again has integrable coefficient \(C(|a'|+|a''|+|v'|)\). The added forcing term \(|a'|\|f\|_2\) is absorbed using the boundedness of \(a'\). The square-root Grönwall estimate and the forcing integral above give \(\sqrt{E[w]+E[p]}=o(D)\). One-dimensional Sobolev bounds, using also the equation for \(w_{ss}\) with the pointwise \(\|f\|_2=o(D)\), now give
\[
 \|w(T)\|_\infty+\|w_s(T)\|_\infty=o(D(T)).
\]
This derivation uses ordinary smooth energy estimates after the exact edge excision. [Fixed half-line energy calculation](adiabatic-fold-tail.md#exponential-lifting-and-the-fixed-coordinate-energy)

## Excluding a second returning zero

For \(0\le s\le1\), the inward principal field and its \(H\) derivative differ from the gauged incident term by \(O(T^{-1/2})\). The free correction and its derivative satisfy the same bound. In \(V_+=V_-+q-g e^{-ks}+w\), the real \(H\) derivative therefore has the positive leading terms
\[
 k D e^{ks}+kD e^{-ks},
\]
and the error is \(o(D)\) uniformly in that strip. Since \(V_+=0\) at \(s=0\), its real part is strictly positive for \(0<s\le1\) at sufficiently large \(T\).

For \(s\ge1\) and \(H\le T/2\) the incident value minus its lift is at least \(D(e^k-e^{-k})\). The principal scattered field is \(O(T^{-1/2})\) on this band, the free correction is globally bounded, and all other errors are \(o(D)\). For \(H\ge T/2\) up to the null edge, the incoming scattered continuation is \(O(\operatorname{poly}(T)e^{C\sqrt T})\) uniformly. In its principal region this follows from the compact physical layer source distances; on the bounded \(x\)-interval adjacent to the fold it follows from the bounded-width lifted Goursat integral with two ordered integrations. The incident term is then at least \(\sqrt T e^{kT/2}\) and dominates because \(l=o(T)\). [Uniform incoming-layer and compact fold bounds](adiabatic-fold-tail.md#excluding-a-second-zero)

Thus all points strictly above the lower wall and below the null edge have nonzero returning field for large \(T\). On a matched second returning wall the continued zero traces are on the same sheet at these points by continuation from their common inward germ and common fold coordinate. The exclusion concerns that common-sheet comparison and axial incidence, and requires the stated control of the lower inverse graph. [Identification of the common returning sheet](fold-wave-energy.md#the-sheet-difference-has-no-incoming-value-on-the-null-line)

If both candidates satisfy the tail assumptions, apply the no-second-zero result separately with each wall as the lower wall. Beyond the larger of their two time thresholds, any inequality between their heights would violate the result for the lower one. They must therefore share a tail segment. The analytic meridian profiles then agree back to the equator, and compact connected globally analytic walls coincide. Together with determination of the first fold abscissa, this gives injectivity for any pair in the specified class, with no requirement that their tails be eventually ordered.
