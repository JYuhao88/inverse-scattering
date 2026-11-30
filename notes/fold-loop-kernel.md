# Comparing the final returning determination with the principal physical field

Assume the high-strip physical continuation through finitely many turns, as in the [visible fold construction](visible-fold-itinerary.md). On the final leg let \(x\to+\infty\). Choose a regular \(c\) strictly greater than the equatorial radius and all earlier critical abscissas. At \(x=c\) the gauged returning and principal fields differ by a bounded function of the ordinate \(y\); all its fixed-order ordinate derivatives are also bounded. This holds for the full complex wave at one fixed positive frequency. The estimate is stronger than the general \(e^{C\sqrt y}\) estimate in the middle of the path, and is used in the [last-leg energy proof](last-return-energy.md).

## Exact path identity

Start at \(x=c\) on the physical principal sheet, decrease \(x\) to the actual regular seed \(x_e>E\) there, then traverse the finite lifted meridian path, through the equatorial start and all turns, back to \(x=c\) on the last determination. Here the short part beyond the equator is included in the physical construction. Write the projected abscissa as \(x(s)\), with \(s_0\le s\le s_1\), piecewise analytic, \(x(s_0)=x(s_1)=c\), and \(m\le x(s)\le c\). Fix a high ordinate \(Y_0\) above these wall segments and with \(m+Y_0>0\). Let \(B(s,y)\) be the continued gauged field and \(b(s)=B(s,Y_0)\). It is continuous around each join of path segments, with integrable piecewise derivative on this finite interval. The measured equation is \(B_{sy}=x'(s)Q(x(s),y)B\), where \(Q=-\lambda^2-v\), \(\lambda=k/2\), \(v=1/[4(x+y)^2]\).

For a source abscissa \(a\) let \(K(a,x;y)\) solve \(K_{xy}=QK\) with value one on \(x=a\) and on \(y=Y_0\). On finite rectangles it is obtained by the two ordered Volterra integrals and is available both to the left and to the right of \(a\). Similarly let \(G(x,y)\) solve the ordinary rectangular problem with vertical data \(B(s_0,y)\) at \(c\) and constant bottom \(b(s_0)\). Then along the path
\[
 B(s,y)=G(x(s),y)+\int_{s_0}^{s} b'(r)K(x(r),x(s);y)\,dr .
\]
Both sides have the same bottom values and initial vertical data. Differentiating the integral first in \(y\), then in \(s\), gives the required lifted equation since \(K_y(x(s),x(s);y)=0\). Uniqueness on finite rectangles proves the identity, also across the finite joins. At \(s=s_1\) the possibly large term \(G(c,y)\) is exactly the principal value. The sheet difference at the return is therefore just the integral of \(b'K\), and **every kernel in it is evaluated to the right of its source**, even when intermediate portions of the meridian ran in the opposite direction.

There is also a rectangular Green identity for this cancellation. Fix a top ordinate \(U\). At the terminal point \((c,U)\), regard the forward Riemann kernel as a function of its **source** \((a,t)\), with target fixed, and set \(R(s,t)=K_{(x(s),t)}(c,U)\). In the ordered Volterra series one may strip off the earliest or the latest integration pair. Stripping off the earliest pair gives the backward integral equation with integrals from \(a\) to \(c\) and from \(t\) to \(U\). Differentiating both lower limits gives \(R_{st}=x'(s)Q(x(s),t)R\). Both end lines have \(R=1\) since their projected abscissa is \(c\), and \(R_s(s,U)=0\). Consequently \(\partial_s(R B_t)=\partial_t(R_s B)\). Integrate on the lifted rectangle and integrate by parts along its bottom to obtain
\[
 B(s_1,U)-B(s_0,U)=\int_{s_0}^{s_1}R(s,Y_0)b'(s)\,ds .
\]
At the finitely many joins one may reparametrize the path with zero speed on both sides of each join, preserving the integral and the continuous first and mixed derivatives used here. Lean proves this last identity from the mixed equations, the edge data and the stated regularity. Identifying the particular adjoint solution with the physical path kernel uses the ordered series above. [Rectangular Green identity in Lean](../InverseScattering/FoldLoopIdentity.lean)

## Bounding the forward kernel

Write \(J(d,t)=J_0(2\lambda\sqrt{dt})\) for \(d,t\ge0\). Its power series solves \(J_{dt}=-\lambda^2J\) with both characteristic values one. The real integral representation of \(J_0\) gives \(|J|\le1\). For \(a\le x\), the exact perturbation formula is
\[
 K(a,x;y)=J(x-a,y-Y_0)-\int_a^x\!\int_{Y_0}^y
   J(x-\xi,y-\eta)\,v(\xi,\eta)K(a,\xi;\eta)\,d\eta\,d\xi .
\]
Differentiation gives the equation and both traces, hence uniqueness gives the formula. [Bessel series](https://dlmf.nist.gov/10.2#E2) · [Bessel integral](https://dlmf.nist.gov/10.9#E1)

For each finite top \(Y\), take the supremum over \(Y_0\le y\le Y\) at each fixed \(x\), and use \(\int_{Y_0}^\infty v(\xi,\eta)d\eta=1/[4(\xi+Y_0)]\). The scalar integral comparison in \(x\) gives, uniformly in that top,
\[
        |K(a,x;y)|\le \left(\frac{x+Y_0}{a+Y_0}\right)^{1/4} .
\]
[Scalar integral comparison in Lean](../InverseScattering/FoldLoopKernel.lean) In particular \(K\) is bounded for \(m\le a\le x\le c\). Also \(K_y(a,x;y)=\int_a^x Q(\xi,y)K(a,\xi;y)d\xi\). Differentiation of this identity gives bounded ordinate derivatives at every fixed order throughout this finite width. Returning to the exact path identity proves the claim for the vertical seed. The same kernel bound at arbitrary \(x\ge c\) will be useful below.

## A free field that removes the entire characteristic boundary contribution

For arbitrarily slow wall growth, polynomially bounded derivatives of a cutoff are too costly. Extend the forward kernel by zero unless \(x\ge a,\ y\ge Y_0\), calling it \(K_{a}^{+}\). In distribution form \((\partial_x\partial_y-Q)K_{a}^{+}=\delta_a(x)\delta_{Y_0}(y)\); the edge derivatives away from the source vanish because both boundary traces are constant. In lab variables \(T=(x+y)/2,\ H=(y-x)/2\), this is the retarded Klein–Gordon solution for mass squared \(k^2+1/(4T^2)\) emitted from the point \(T_a=(a+Y_0)/2,\ H_a=(Y_0-a)/2\), with zero initial displacement and initial velocity \(2\delta_{H_a}\). The factor two follows from the Jacobian of \((T,H)\mapsto(x,y)\). All source times are bounded above and bounded away from zero.

Choose \(Y_0\) sufficiently high to include some interval \([c,c+2\delta]\) of the final graph below it. Let \(M\) be the final total minus the principal total, positive gauge on both. On that bottom interval extend \(M_x(a,Y_0)\) as a smooth density \(f(a)\) on \(a\ge c\), truncated before \(c+2\delta\) and agreeing near \([c,c+\delta]\). Form the whole-line retarded superposition
\[
 q(T,H)=\int_{s_0}^{s_1} b'(r)K^+_{x(r)}(T,H)\,dr
                +\int_c^{c+2\delta} f(a)K^+_a(T,H)\,da .
\]
It is a free homogeneous solution after the last source time. For \(x=c,y>Y_0\), the first integral gives precisely \(M(c,y)\) by the path identity; the second vanishes. At \(y=Y_0+\), \(c\le x\le c+\delta\), the bottom limit is \(M(c,Y_0)+\int_c^x f(a)da=M(x,Y_0)\). Thus on this entire fixed collar for \(y>Y_0\), rectangular uniqueness gives \(q=M\). In particular no derivatives of a jumping seed need to be cut off at \(x=c\). The global Bessel comparison and finite absolute source mass give \(|q|=O((1+T)^{1/4})\) throughout the active strip \(c\le x\le T-l(T)\), \(y\ge Y_0\), including the edge. The bound uses \(x\le T\) there.

For each fixed \(0<b_0<1\), all fixed-order space and time derivatives of \(q\) are \(O_{b_0}(T^{-1/2})\) on \(|H|\le b_0 T\). For detail, apply the [whole-line Fourier calculation](fold-cusp-propagation.md#fourier-estimates-for-the-free-evolution) to each point source above. The time modes are \(\sqrt T H_0^{(1,2)}(T\omega)\) with \(\omega=\sqrt{k^2+\xi^2}\) and constant Wronskian. Initial velocity \(2\delta_{H_a}\) has transform \(2e^{-iH_a\xi}\). Thus the two phases are \((H-H_a)\xi\pm(T-T_a)\omega\) with smooth demodulated amplitudes of Fourier symbol order \(-1\). Source locations range in a fixed compact set with \(T_a>0\), so all symbol estimates are uniform. On bounded frequencies \(\omega''\) is bounded below and the second-derivative oscillatory integral bound is \(O(T^{-1/2})\). At high frequencies \(|\omega'|\) is arbitrarily close to one, giving uniform nonstationarity in the indicated cone. Any fixed number of field derivatives is allowed by repeated frequency integrations by parts, initially with smooth frequency cutoffs. Absolute integration against the finite source densities preserves these bounds.

Possible null singularities of the individual retarded fields require a check before using classical energy estimates. At sufficiently late times their left-moving fronts \(y=Y_0\) are absent from the active region, and fronts with \(a<c\) are below the retained abscissas \(x\ge c\). On the collar the difference \(M-q\) is identically zero. For \(x>c\) the truncated smooth density term is an integral with upper bound \(\min(x,c+2\delta)\); the compact termination is smooth and the forward kernel is smooth through its edge on the retained side. Thus the difference is smooth there and extends by zero through \(x=c\) with no boundary forcing. Near a sublinear wall its new boundary value differs from the gauged incident exponential by \(O(T^{-1/2})\), with the needed fixed partial derivatives, by this Fourier estimate and the principal layer bound. These are the data for [energy on the last leg](last-return-energy.md). The construction does not make an unverified identification of the final and principal determinations at the fold.
