# A first-derivative estimate on sublinear returning fold tails

Use the [physical returning-fold continuation](returning-schwarz-branches.md) for axial incidence \(e^{ikz}\), \(k>0\). Put
\[
 T=\rho=(x+y)/2,\qquad H=(y-x)/2,\qquad z=-iH.
\]
Let the outgoing wall for large \(T\) be the inverse graph \(H=l(T)\). Assume that for some \(0<\gamma<1\) and positive constants,
\[
 l(T)\sim c T^\gamma,\qquad
 |l^{(j)}(T)|\le C_jT^{\gamma-j}\ (1\le j\le4),\qquad
 l'(T)\ge c_1 T^{\gamma-1}
\]
on the tail. Denote the gauged inward and returning fields by \(V_-,V_+\). They are defined on the two lifts of \(x>\alpha\), with \(\alpha\) the first fold coordinate. The returning field is zero on \(H=l(T)\). Then for all sufficiently large \(T\) the physical returning field has no second zero on
\[
 l(T)<H<T-\alpha.
\]
In particular a second wall on the same sheet above this inverse graph is impossible even when its gap tends to zero. The quantitative conclusion near the lower wall is an estimate for the actual first derivative, rather than a sign check at separated heights.

## The returning correction and the characteristic edge

On the region \(l(T)\le H<T-\alpha\) write
\[
 M=V_+-V_-,\qquad
 \mathcal L=\partial_T^2-\partial_H^2+k^2+\frac{1}{4T^2}.
\]
The gauged equation gives \(\mathcal L M=0\). On the lower wall \(M=-V_-\). For \(T\) large, the inward field on that wall is already on the principal physical sheet since \(T-l(T)\to\infty\). The above-wall returning continuation is obtained at \(x\) below the outgoing seed from the single folded lift and, beyond that seed, from zero data on the outgoing wall graph in \(x,y\). This graph has increasing \(y\) as \(x\) increases. For fixed \(T\) and \(H\ge l(T)\), one has \(x\le T-l(T)\), \(y\ge T+l(T)\), so this point is above the outgoing graph wherever that graph is used. The finite Goursat rectangles and their overlaps therefore give the common through-tail field on every compact portion of this region. [Curved-wall continuation](returning-schwarz-branches.md#continuing-the-actual-field-on-a-two-sheeted-cover)

Near the upper characteristic \(X=x-\alpha=T-H-\alpha=0\), the difference of the two sheets is odd in \(\sqrt X\). On \(X>0\) write its first terms as
\[
 M=c_1(y)X^{1/2}+c_3(y)X^{3/2}+c_5(y)X^{5/2}+O(X^{7/2}),
 \qquad y=T+H.
\]
The mixed equation \(M_{xy}=QM\), with \(Q=-k^2/4-1/[4(x+y)^2]\), gives
\[
 c_1'=0,\qquad \frac32 c_3'=Q(\alpha,y)c_1,\qquad
 \frac52 c_5'=Q(\alpha,y)c_3+Q_x(\alpha,y)c_1.
\]
Thus the displayed coefficients and their first few derivatives have polynomial bounds at large \(y\). These recurrences include the cases in which one or more coefficients vanish. [Fold recurrence](returning-schwarz-branches.md#recovering-the-first-real-singular-coordinate)

Take a fixed cutoff in \(X\), equal to one near zero and supported in a strip of fixed width less than \(x_e-\alpha\), and let \(N\) be the cutoff times these three terms. For large \(T\), \(N\) vanishes near the lower wall. The residual \(\mathcal L N\) is \(O(\operatorname{poly}(T)X^{5/2})\) near zero by the recurrences, and is polynomially bounded on the remaining fixed-width cutoff region. Its first derivative has an \(L^2\) bound polynomial in \(T\). Subtract \(N\) from \(M\) and extend the result by zero to \(X<0\). The \(O(X^{7/2})\) remainder is \(C^3\) through the edge, locally in \(T,y\), so this extension creates no boundary source. Its equation is forced by \(-\mathcal L N\) on \(X>0\) and zero on \(X<0\). The same polynomial bounds hold for the extended cutoff forcing and its first derivative in the moving coordinates below. It is important here that \(M\) is the **difference** of the two sheets, so its even part is already absent.

## Exponential lifting and the fixed-coordinate energy

Set \(g(T)=V_-(T,l(T))\), \(s=H-l(T)\), and
\[
 M_{\rm app}(T,H)=-g(T)e^{-k(H-l(T))},\qquad
 D(T)=\sqrt T\,e^{kl(T)}.
\]
The inward physical field has the exact incident gauge \(\sqrt T e^{kH}\) plus the physical scattered layer near \(H=l(T)\). On a fixed-width neighborhood of that wall the source distance squared has real part comparable to \(T^2\) and imaginary part \(O(l(T)+1)\), uniformly for compact real sources. In particular the root's imaginary part is bounded, the scattered layer after gauging is \(O(T^{-1/2})\), and its fixed-order derivatives in this region are polynomially bounded. Differentiating \(g(T)-D(T)\) three times along the graph preserves a polynomial bound.

For the incident part of the lift, at fixed \(H\) the lifting formula is \(-\sqrt T e^{2kl(T)-kH}\). The \(H\) derivative of order two cancels the \(k^2\) term in \(\mathcal L\). The \(T\) derivative of order two combined with \(1/(4T^2)\) gives exactly the remaining relative factor
\[
 4k^2(l')^2+2kl''+2k l'/T .
\]
In fixed \(s\) coordinates the residual and its first \(T\) derivative therefore have \(L^2(0,\infty)\) norms at most \(C T^{2\gamma-2}D(T)\) from the incident part. The factor \(e^{-ks}\) is integrable in \(L^2\) on the full half-line. The scattered lifting residual and cutoff residual contribute only polynomial norms.

Let \(w\) be the zero-extended \(M-N\) minus \(M_{\rm app}\), in \((T,s)\) coordinates. Its Dirichlet trace on \(s=0\) is zero. At large \(s\) it is exactly \(-M_{\rm app}\), so the energy and the needed derivatives there are square integrable. Set \(a=l'\), \(A=1-a^2\) and \(m^2=k^2+1/(4T^2)\). Its equation is
\[
 P w:=w_{TT}-2a w_{Ts}-A w_{ss}-a' w_s+m^2 w=f .
\]
Take the initial tail coordinate \(T_0\) so large that \(A\) has a positive lower bound. All the required initial norms are finite by the edge regularization and the exponential lift. We have
\[
 \|f(T)\|_{L^2_s}+\|f_T(T)\|_{L^2_s}
 \le C\bigl(T^{2\gamma-2}D(T)+\operatorname{poly}(T)\bigr).
\]

Let \(E[w]=\|w_T\|_2^2+A\|w_s\|_2^2+m^2\|w\|_2^2\). Taking the real pairing of \(Pw=f\) with \(w_T\) yields
\[
 E[w]'\le C(|a'|+|(m^2)'|)E[w]+2\|f\|_2\sqrt{E[w]}.
\]
The cross derivative contributes only a boundary evaluation of \(|w_T|^2\), which is zero by the fixed zero Dirichlet trace and the tail in \(s\). The energy is taken after straightening the moving wall.

For \(p=w_T\), which also has zero trace, commute in these fixed coordinates:
\[
 Pp=f_T+2a'w_{Ts}+A'w_{ss}+a''w_s-(m^2)'w .
\]
The original equation bounds
\[
 \|w_{ss}\|_2
 \le C\bigl(\|p_T\|_2+\|p_s\|_2+\|w_s\|_2+\|w\|_2+\|f\|_2\bigr).
\]
Thus the \(A'w_{ss}\) term does not lose a derivative. The derivative energies for \(w,p\) close together with integrable coefficients \(|a'|+|a''|+|(m^2)'|\) (and \(|A'|\le 2|aa'|\)). Grönwall for the square root of their sum gives
\[
 \sqrt{E_T[w]+E_T[p]}
 \le C\left(1+\int_{T_0}^T(\|f(t)\|_2+\|f_T(t)\|_2)\,dt\right).
\]
One-dimensional Sobolev control on \(s\ge0\), including \(\|w_{ss}\|_2\) from the equation, now bounds \(\|w\|_\infty+\|w_s\|_\infty+\|w_T\|_\infty\) by the right side and \(\|f(T)\|_2\).

The incident forcing integrates to \(O(T^{\gamma-1}D(T))\). Indeed the derivative of \(T^{\gamma-1}D(T)\) is at least a positive constant times \(T^{2\gamma-2}D(T)\) for large \(T\), since \(l'\ge c_1T^{\gamma-1}\). All fixed polynomial terms are negligible compared with \(D(T)\). In particular
\[
 \|w(T)\|_{C^1_s}+\|w_T(T)\|_\infty=o(D(T)).
\]

## Uniform inward-field bounds up to the fold

On the inward sheet, subtract the gauged axial incident field and write
\[
 S_-(T,H)=V_-(T,H)-\sqrt T e^{kH}.
\]
For every fixed \(0<\theta<1\), uniformly for large \(T\),
\[
 \begin{split}
 |S_-|+|\partial_H S_-|&=O_\theta(T^{-1/2}) &&(0\le H\le\theta T),\\
 |S_-|&=O_\theta(e^{C_\theta\sqrt T}) &&(\theta T\le H\le T-\alpha).
 \end{split}                                                            \tag{*}
\]
The second line includes the inward limiting value at the fold. Neither bound uses the speed or growth of the outgoing wall.

For the first line, \(x=T-H\) and \(y=T+H\) are both large, so this is the principal physical sheet. Write \(q_{\rm src}\) for the squared distance to a real compact wall source. Its real part is at least \((1-\theta^2)T^2-O(T)\), and its imaginary part is \(O(T)\). Hence \(|\sqrt{q_{\rm src}}|\gtrsim_\theta T\) and \(|\operatorname{Im}\sqrt{q_{\rm src}}|=O_\theta(1)\) on the physical principal root. Also \(\partial_H q_{\rm src}=O(T)\). Differentiating the source kernel once in \(H\) therefore preserves its order \(T^{-1}\), and multiplying by the gauge gives the first line.

For the upper strip first take \(x\ge x_e>E\). On any fixed compact \(x\) interval in this range, \(q_{\rm src}\) is affine in \(y\), with leading coefficient
\[
 x-r_b\cos\varphi+i z_b .
\]
This coefficient is separated from zero uniformly in the source and \(x\) on the compact interval. A zero would require \(z_b=0\) and \(x=r_b\cos\varphi\), whereas \(r_b\le E<x\) at an equatorial source. Thus \(|q_{\rm src}|\asymp y\) there, and even the crude bound \(|\operatorname{Im}\sqrt{q_{\rm src}}|\le C\sqrt y\) is sufficient. For \(x\ge X_1\) beyond twice all real source radii, choose \(X_1>x_e\). The real part is instead bounded below by a positive multiple of \(xy\), because
\[
 \operatorname{Re}q_{\rm src}\ge(x-r_b)(y-r_b)+z_b^2.
\]
Also \(|\operatorname{Im}q_{\rm src}|=O(T)\), so \(|\operatorname{Im}\sqrt{q_{\rm src}}|\lesssim T/\sqrt{xy}\lesssim\sqrt T\). On the whole upper strip \(y\asymp T\); the factor \(\sqrt T/|\sqrt{q_{\rm src}}|\) is bounded in both regions. These estimates give \(O(e^{C\sqrt T})\) for the gauged physical layer. [Principal layer and its cut](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

The part \(\alpha\le x\le x_e\) need not be in the principal layer's domain. Use the incoming lift \(p\in[-\sqrt{x_e-\alpha},0]\) and a fixed horizontal bottom \(y=Y_0\) lying above its full wall segment. Take \(Y_0\) also sufficiently large that \(x+y\) has a positive lower bound on this rectangle. The gauge \(\sqrt{(x+y)/2}\) is analytic and nonzero there on its continued positive-real branch. In particular the gauged incident field \(\sqrt{(x+y)/2}e^{k(y-x)/2}\) solves the same lifted equation. The unknown in the rectangular estimate is the **gauged scattered difference** \(S_-\), obtained by subtracting this solution, so it also solves the lifted equation. Its initial horizontal data are bounded on the compact \(p\) segment. Its vertical data at \(x=x_e\) are \(O(e^{C\sqrt y})\) by the physical affine source-distance estimate above, including the gauge. The lifted coefficient \(2pQ(\alpha+p^2,y)\) is uniformly bounded. The \(j\)-fold rectangular Volterra integral is bounded by the supremum of the inhomogeneous term times \([C'(y-Y_0)]^j/(j!)^2\). Summing gives \(O(e^{C''\sqrt y})\) uniformly through \(p=0\). This proves the remaining part of (*), with no use of the principal layer at \(x\le E\). [Inward continuation and rectangular estimate](returning-schwarz-branches.md#distinguishing-a-returning-wall-from-a-monotone-tail)

In particular \(\operatorname{Re}V_-\ge (1-o(1))\sqrt T e^{kH}\) on the entire upper strip. This lower bound can also be used for a wall with nonzero speed. If a returning correction is estimated on the scale \(\sqrt T e^{kl(T)}\) and \(\limsup l(T)/T<1\), choose \(\theta>\limsup l(T)/T\) to compare the scales there. The small first-derivative error proved above for the frozen lift is specific to the sublinear hypotheses.

## Excluding a second zero

For \(0\le H-l(T)\le1\) the cutoff \(N\) is absent. The real part of the \(H\) derivative of \(V_+=V_-+M_{\rm app}+w\) has the two principal positive contributions
\[
 k\sqrt T\,e^{kH}+kD(T)e^{-k(H-l(T))}.
\]
The derivatives of the physical scatter and scattered lift are polynomially bounded, and \(w_s=o(D(T))\). The derivative is therefore strictly positive throughout that strip for large \(T\). Since the lower wall is a zero, arbitrarily small positive gaps are covered.

For \(H-l(T)\ge1\), the value of the incident term minus the incident lift is at least \(D(T)(e^k-e^{-k})\). The uniform \(o(D(T))\) correction bound still applies, and \(N\) has polynomial size. When \(H\le T/2\), the first line of (*) shows that the inward scattered part is negligible. For \(H\ge T/2\), the second line of (*) applies all the way to the characteristic edge. Here \(\sqrt T e^{kH}\ge\sqrt T e^{kT/2}\) dominates that scattered bound as well as \(D(T)=\sqrt T e^{o(T)}\), which controls the lift and the energy error. The real part of \(V_+\) thus stays positive above the fixed gap and below the characteristic edge.

The estimate concerns the reached returning sheet of the lower wall. A putative second wall can be tested with it once its zero trace is known to continue onto this same sheet. The argument requires the indicated sublinear growth and derivative hypotheses, and does not prescribe the order of two arbitrary folded walls before they reach their tails.

The [dyadic edge estimate](slow-fold-tail.md) extends this conclusion to arbitrarily slow growth under integrable curvature bounds. The [moving exponential](moving-fold-tail.md) and [degenerating energy](characteristic-fold-tail.md) handle positive subsonic speeds and regular speeds tending to one.
