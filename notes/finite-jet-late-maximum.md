# Strictly nested meridians with matching finite jets at both shared extrema

Use the [certified late-maximum base](late-maximum-profile.md). Set \(P(t)=(1+t)J(t)^2\), so the base imaginary radius is \(\sqrt{P(h^2)}\). Let \(t_A,t_B\) denote the squared heights of its first local minimum \(a\) and its final local maximum \(b\) of \(x=\sqrt{P(h^2)}-h\). These are distinct positive real algebraic numbers. For an integer \(n\ge1\) set
\[
 R(t)=\frac{(t-t_A)^{2n}(t-t_B)^{2n}}{(1+t^2)^{2n+1}},
 \qquad P_\delta(t)=P(t)+\delta R(t).
\]
For the explicit positive rational range in the last section, \(P_\delta(-z^2)\) gives a strictly enclosing, smooth, strictly star-shaped equatorially symmetric wall of revolution. The two complete positive imaginary meridians have the same critical values \(a,b\) at the same two heights. Their meridians agree through derivative order \(2n-1\) at both heights. Yet **their full complex axial far fields differ at every \(k>0\)**. This follows from the chronology of the two even crossings in the [minimum–maximum obstruction](double-critical-obstruction.md).

## Nesting and the prescribed jets

On the imaginary axis both squared radii are positive by \(J\ge1/5\) and \(R\ge0\). On the real wall's interval \(t\in[-1,0]\), one has \(R>0\); hence \(P_\delta(-z^2)>P(-z^2)\) up to and including the base poles. The simple root of \(P\) at \(t=-1\) continues to a simple root \(t_\delta<-1\), because \(P'(-1)>0\) and \(P_\delta(-1)>0\). A compact interval \([-1-\eta,0]\) has \(P'>0\) for some \(\eta>0\) by the base profile estimate, and the inequality persists for small \(\delta\). The real radial sections on \(|z|<\sqrt{-t_\delta}\) therefore close smoothly at the new poles and strictly contain the base closed body. Their regular boundary defining function has positive radial derivative, as in the base example. In fact \(P_\delta<0\) for all \(t\le-1-\eta\) if \(\delta\) is sufficiently small, since \(P(t)\le(1+t)/25\) there and \(R\) is bounded on \(\mathbb R\).

For either \(h_*=\sqrt{t_A}\) or \(\sqrt{t_B}\) the difference of the radii is
\[
       \sqrt{P_\delta(h^2)}-\sqrt{P(h^2)}
       =\frac{\delta R(h^2)}{\sqrt{P_\delta(h^2)}+\sqrt{P(h^2)}} .
\]
It vanishes to exact order \(2n\) at each \(h_*\). Thus the radius and both characteristic coordinates have identical jets of orders \(0,\ldots,2n-1\) at the two points. The critical heights and their values \(a,b\) are fixed. Their second derivatives remain nonzero with the original signs by continuity, also when \(n=1\).

## No other common extremum and no change in chronology

The other four simple critical points persist with their original types. There are no new critical points on any fixed compact \(h\)-interval for sufficiently small \(\delta\): use local monotonicity of the derivative at each simple root and its positive absolute lower bound outside these neighborhoods. At infinity, uniformly for \(|\delta|\le1\),
\[
  P_\delta(h^2)=h^2+1+O(h^{-2}),\qquad
  P_\delta'(h^2)=1+O(h^{-4}),\qquad
  \frac{d}{dh}\big(\sqrt{P_\delta(h^2)}-h\big)=-\frac{1}{2h^2}+O(h^{-4}).
\]
Here \(P'_\delta\) is the \(t\)-derivative. These expansions follow from the rational formulas and \(R(t)=O(t^{-2})\). Thus the compact argument accounts for all critical points. At any continued critical point \(h_j(\delta)\) besides the fixed two, its critical value has \(\delta\)-derivative
\[
        \frac{R(h_j(\delta)^2)}{2\sqrt{P_\delta(h_j(\delta)^2)}}>0 .
\]
The derivative term from \(h_j'(\delta)\) vanishes by criticality. As all six base critical values are distinct, the respective small disjoint value neighborhoods contain only their corresponding base value. Each of the four moving critical values is strictly larger than that value. Consequently \(a\) and \(b\) are the sole shared minimum and maximum values, respectively.

The base has \(7/10<\min y_i<724/1000<a< E_i\), and \(y_o(1/2)<a\) also persists by continuity. The larger radius at other heights gives \(\min y_o\ge\min y_i\). For each profile the first contact with \(y=a\) occurs before \(h=1/2\), while its only critical point at the common maximum \(b\) remains at \(h=\sqrt{t_B}>1/2\). Under a putative match the geometric minimum–maximum test forces the only possible first even obstruction and next forward even obstruction to be \(a,b\). Its chronological form forces **each** wall that reaches \(y=a\) to cross \(b\) at a local maximum before that first contact. Here either wall contradicts the required order. The proof therefore excludes matching shell Neumann data despite identical prescribed finite jets at the shared extrema. The equality of jets is for these complex-meridian parametrizations, at \(z=-i\sqrt{t_A}\) and \(z=-i\sqrt{t_B}\).

## An explicit rational bound

For every \(n\ge1\) the claims above hold with
\[
        C_n=2^{2n}(8n+4)^2,\qquad
        0<\delta\le \frac{10^{-230}}{C_n^2}.
\]
This is a conservative bound to make the construction reproducible. Its proof uses only the original profile's rational coefficients in the checker, without rounding the algebraic numbers \(t_A,t_B\). [Exact polynomial margin checker](../experiments/certify_finite_jet_late_maximum.py)

Write \(J=N/D\) with the base note's \(N,D\), here both scaled by ten to integer polynomials. Write \(B=ND+2(1+t)(N'D-ND')\) and \(K=tB^2-(1+t)D^4\). The unperturbed squared equation for critical points can be expressed directly in \(P\):
\[
           f(t)=t(P'(t))^2-P(t)=\frac{N(t)^2 K(t)}{D(t)^6}.
\]
Let \(s=t/(1+t)\) and put bars over polynomials compactified by multiplying their substitution \(t=s/(1-s)\) by \((1-s)^{\deg}\). The degrees of \(N,D,K\) are \(6,6,24\). Thus \(K_\delta(s)=A(s)f_\delta(t(s))\), with
\[
 A=\bar D^6/\bar N^2,\qquad
 f_\delta=t(P_\delta')^2-P_\delta,
\]
has \(K_0=\bar K\). All these functions extend differentiably to \(s=1\) by the rational formulas and the decay of \(R\) and its derivatives. The checker pads each of the original twelve root brackets by \(10^{-12}\) on each side in \(t\), then compactifies their endpoints. Rational Bernstein coefficients certify \(|\bar K'|>1\) of fixed sign on each padded interval and \(|\bar K|>1\) on each closed complementary interval. The same check bounds \(\bar D\) above by \(10^{28}\) and its derivative and \(\bar N'\) in absolute value by \(10^{29}\). A direct lower bound is \(\bar D\ge10/27>1/4\). Indeed each quadratic factor is \(a^2+b^2\) with \(a=1-s\), \(b=10000s-ca\), and \(1=(1+c/10000)a+b/10000\), whose coefficient vector has squared norm less than \(3\). Also \(\bar N\ge\bar D/5\). These inequalities give \(|A|<10^{171}\) and \(|A'|<10^{203}\).

To bound the perturbation, the product rule and \(|t-t_A|,|t-t_B|\le \sqrt{2}\sqrt{1+t^2}\) give, for \(j=0,1,2\),
\[
      |R^{(j)}(t)|\le C_n(1+t^2)^{-1-j/2}.
\]
For example, denoting the numerator by \(U\) and \(r=2n+1\), its derivatives through order two are bounded by \(2^{2n}(4n)^j(1+t^2)^{2n-j/2}\). The first two denominator-inverse derivatives contribute constants \(2r\) and \(2r+4r(r+1)\) on top of their decay powers, so the second-derivative coefficient is at most \(2^{2n}[(4n+2r)^2+6r]\le C_n\). For \(t\ge0\), the base satisfies
\[
   |P'|\le10^6,\qquad (1+t)|P''|\le10^{12}.
\]
For these bounds use \(|J|\le23/10\), \(1+t\le3\sqrt{D_c(t)}\) for every base factor, \((1+t)|J'|\le126000\), and \((1+t)^2|J''|\le 18900000000\), obtained by differentiating each term of \(J\).

Now \(f_\delta-f=\delta(2tP'R'-R)+\delta^2 t(R')^2\) and \(\partial_s=(1+t)^2\partial_t\). Substitution of the derivative bounds and \((1+t)^2\le2(1+t^2)\) gives
\[
           |f_\delta-f|+|\partial_s(f_\delta-f)|
                  \le 10^{14}\delta C_n^2 \qquad (0\le\delta\le1).
\]
Multiplication by \(A\) yields \(|K_\delta-\bar K|+|K_\delta'-\bar K'|<10^{218}\delta C_n^2<1\) in the stated range. All complementary signs and all interval monotonicity signs therefore persist. Opposite endpoint signs give one simple root inside every padded bracket. There are no others. Along the entire homotopy in \(\delta\) the sign of \(P_\delta'\) at each root cannot change, because there \(t(P_\delta')^2=P_\delta>0\). Thus precisely the original six brackets contain physical critical points. The checker places each of their padded brackets inside the original squared-height intervals and the base abscissa image inside the original value interval with distance \(>10^{-6}\) from its edges. Since \(|\sqrt{P_\delta}-\sqrt P|\le5\delta C_n\) for \(t\ge0\), all asserted height brackets, disjoint critical value intervals and the strict ordinate dip persist throughout the homotopy. The strict increase of the four unpinned values follows by differentiating along their simple-root branches as above.

For the real contour, on \([-2,0]\) the formula for \(J\) gives \(|J'|\le 2\cdot 10000(21/10)/100^3=0.042\). Hence \(P'=J[J+2(1+t)J']\ge (1/5)(1/5-0.084)>1/50\). The same explicit \(\delta\) gives \(P_\delta'>0\) on that interval. On \(t\le-2\), use \(P\le-1/25\) and \(\delta R\le\delta C_n<1/25\). This verifies the promised physical geometry for the full explicit range.
