# Joint fold heights from one axial far field

Use the axial coaxial and equatorially symmetric setting. Suppose the physical two-sign continuation has reached a first common even horizontal obstruction \(x=a>0\), with the ordinary or odd incoming atlas on \(x>a\) and the compact-chart bounds of the [odd-ordinate construction](odd-ordinate-continuation.md). The two traveling signs come from one far field by equatorial reflection. Write \(\mathbf H=(H^+,H^-)\) for the gauged field pair, and use the common primitive horizontal root
\[
                         x=a+p^d,\qquad p>0\text{ incoming},
\]
where \(d>1\) is even. The degree is for the pair, so the actual geometric critical order may be higher. This note gives finite height bounds and joint coefficient filters. The simple single-return scalar version was established in [the fold-ring fiber](real-fold-ring.md#a-finite-inverse-fiber-within-the-returning-fold-class).

## One vertical trace and a finite height set

Choose \(Y\) above the finite physical prefix used to obtain the incoming chart and above the equatorial thresholds of the comparison. At height \(Y\), the gauged field pair is measured as analytic germs along the full incoming horizontal atlas from \(a\) to \(Y\). Reflect and exchange the signs to supply the other edge, \(x=Y\), of a characteristic rectangle. At \((Y,Y)\) the signs agree by physical equatorial reflection. Between \(a\) and \(Y\), use the signed odd normalized charts at any earlier singular abscissas and the incoming \(d\)-th root at \(a\), in each variable. Throughout this real product \(x+y\ge2a>0\). The mixed equation in any local product has coefficient \(X'(p)Y'(q)Q(X(p),Y(q))\), which is analytic even at two chart centers. Here \(Q=-k^2/4-1/[4(x+y)^2]\). The signed rectangular Volterra equation gives a unique bivariate field throughout the atlas product, with holomorphic germs through its edges. One can integrate successively across its finite ordinary and normalized coordinate rectangles. Near \((a,a)\) both variables can be taken in their \(d\)-th root coordinates. The solution obeys
\[
                     H^-(p,q)=H^+(q,p)
\]
with the same choice of incoming charts in the exchanged variables, by the swapped edge data. Identity from the high open overlap identifies it with the physical incoming field and with every first-hit wall chart reached by the same data. Larger high choices of \(Y\) agree by uniqueness on their overlap. [Rectangular iteration](thick-lemniscate-goursat.md#a-goursat-continuation-with-data-on-a-curved-wall) · [Scalar double-cover construction](real-fold-ring.md#passing-to-the-diagonal)

Define the vector vertical trace \(\mathbf K(y)=\mathbf H(0,y)\), using the appropriate ordinate chart at a singular value. It is analytic all the way down to \(y=a\) on the normalized real interval. Every physical first-hit height \(b=y_w(h_b)=a+2h_b>a\) at this obstruction is a simultaneous zero \(\mathbf K(b)=0\). Indeed the compact prefix through that first hit has wall ordinates strictly above \(a\), so it has the physical chart there from the atlas seed. It shares the high horizontal germs, and their equality descends to the fold ordinate in the continued rectangle. No continuation of the candidate wall below its reachable ordinate is used.

At high \(y\), the compact donor chart satisfies
\[
 K^+(y)=\sqrt{(a+y)/2}\,e^{k(y-a)/2}+O(e^{C\sqrt y}),\qquad
 K^-(y)=O(e^{C\sqrt y}).
\]
Thus there are no candidate heights beyond some finite \(Y_*\). On the remaining compact ordered atlas, analyticity and \(K^+\not\equiv0\) bound the number of simultaneous zeros by the number of real zeros of \(K^+\) there. This count is finite even at \(a\) and all earlier odd levels, because each has an open normalized chart. Each height gives at most one real incoming wall germ, as follows from the joint local test below. For globally analytic connected walls this also bounds the number of obstacles carrying that fixed first obstruction and datum.

## A vector test at any proposed height

At a zero \(b>a\) let \(s\) be the increasing local ordinate coordinate centered at \(b\), with \(y=b+s^D\) and \(D=1\) at ordinary heights. The already passed ramified heights have odd \(D\). Write
\[
      \mathbf H(p,s)=\sum_{j\ge0}\mathbf A_j(s)p^j,\quad
      \mathbf K(s)=\mathbf A_0(s).
\]
Let \(r\) be the first nonmultiple of \(d\) with nonzero Taylor coefficient in the horizontal normalized field. Then \(\mathbf A_r=\mathbf C\ne0\) is constant on the connected ordinate atlas. In fact in each chart the coefficient of the mixed equation is \(d p^{d-1}\) times a series in \(p^d\), so the first active coefficient within its residue class has zero ordinate derivative. The zero coefficients of smaller nonmultiple index also persist.

A physical wall first reaching \(x=a\) has \(y_w'(h_b)=2\). If its original geometric critical order is \(n\), its lifted wall in the ordinate coordinate is \(p=c s^m+\cdots\), where \(m=nD/d\) is a positive integer. Since \(p>0\) along the incoming part with \(s<0\), the real coefficient \(c\) has sign \((-1)^m\). Let
\[
 u=\operatorname{ord}_p\mathbf H(p,0),\qquad
 v=\operatorname{ord}_s\mathbf K(s).
\]
The order of a vector here is the least order of a nonzero component. Give \(p,s\) weights \(m,1\). The vector first weighted term has zero mixed derivative, since the analytic coefficient times the field has no lower weight. Hence the leading term has only pure \(p\) and pure \(s\) powers. Substitution of the wall forces both to appear, with the same weight. Therefore the necessary test is
\[
 \begin{gathered}
      1\le u\le r,\qquad u<r\ \Longrightarrow\ d\mid u,\qquad v=mu,\\
      [s^v]\mathbf K=-c^u[p^u]\mathbf H(p,0),\qquad n=dm/D .
 \end{gathered}
\]
The vector relation requires simultaneous phase and magnitude compatibility of the two traveling signs with one real \(c\). The order ratio determines \(m\); the sign and the vector magnitude determine \(c\) uniquely when admissible. A component with nonzero coefficient of \(p^u\) has a simple root at \(c\) after substituting \(p=s^m\xi\) and dividing by \(s^{mu}\). Its scalar implicit function theorem supplies at most one possible analytic incoming wall graph. The full pair can then be tested on that graph. This also proves uniqueness of the germ at a fixed height, including when either ordinate or geometric fold is ramified. [Weighted jet argument](characteristic-fold-jets.md#two-folds-of-one-holomorphic-germ)

## Simple minima with a nonzero first horizontal coefficient

Suppose \(d=2\), \(r=1\), and consider geometrically simple minima, so \(n=2\) and \(m=D\). At an ordinary ordinate the leading-coefficient relation becomes
\[
                \mathbf K'(b)
                  =\mathbf C\sqrt{F''(h_b)/8}.
\]
Indeed the derivative of the incoming normalized wall \(p(y)\) is negative, and \(x-a=p^2\), \(y_w'(h_b)=2\). At an odd ordinate of order \(D\), the coefficient at \(s^D\) replaces \(\mathbf K'(b)\) with the same positive scalar on the right. Thus the orientation and the curvature follow from one fixed vector \(\mathbf C\), independently of which height is being tested.

In the physical height parameter, the local equality \(F(h)-h=a+p(h)^2\) gives \(F'(h_b)=1\) and \(y_w'(h_b)=2\). For \(p'(h_b)=-2\gamma_b\), differentiating twice gives \(F''(h_b)=8\gamma_b^2\). The derivative of the actual zero wall is \(-2\gamma_b\mathbf H_p+2\mathbf H_y=0\). These two chain rules at an ordinary ordinate are [verified together in Lean](../InverseScattering/FoldHeightCurvature.lean). The signed normalization and the physical wall germ are the inputs to that theorem.

Define the complex scalar residual
\[
                  Z(y)=\det(\mathbf C,\mathbf K(y)).
\]
At such a candidate, put \(\gamma_b=\sqrt{F''(h_b)/8}\). The determinant of the full wall expansion factors as
\[
 Z(s)=-p(s)^2\det\!\bigl(\mathbf C,\mathbf A_2(s)+p(s)\mathbf R(p(s),s)\bigr)
\]
for a holomorphic \(\mathbf R\). Since \(p(s)=-\gamma_b s^D+\cdots\), this gives
\[
       \operatorname{ord}_s Z\ge2D,\qquad
       [s^{2D}]Z=-\gamma_b^2\det(\mathbf C,\mathbf A_2(0)).
\]
The second identity makes the order exactly \(2D\) when \(\det(\mathbf C,\mathbf A_2(0))\ne0\). At an ordinary height it gives \(Z''(b)=-2\gamma_b^2\det(\mathbf C,\mathbf A_2(b))\).

The residual \(Z\) is not identically zero. If \(C_-\ne0\), the growing \(K^+\) term makes \(-C_-K^+\) dominate at high \(y\). If \(C_-=0\), then \(C_+\ne0\) and reflection at the lower double chart gives \(K^-(q)=H^+(q,0)\), whose \(q^1\) coefficient is \(C_+\). Hence \(Z\) has nonzero coefficient \(C_+^2\) there. On any compact normalized height interval containing all candidate heights, let \(M_Z\) be the sum of the multiplicities of its real zeros. It is finite and bounds the candidates by
\[
                 2\sum_{\text{candidate }b}D_b\le M_Z .
\]
In particular a measured residual with at most one multiple zero there permits at most one such first-hit height.

There is also a real orientation count. Choose a real linear row \(L\) on \(\mathbb C^2\) with \(L(\mathbf C)>0\) and \(L(1,0)\ne0\), which is possible by avoiding the two proper real hyperplanes. Then \(L\mathbf K\) has finitely many real zeros on the entire incoming interval, including its lower normalized endpoint, by analyticity and growing incident dominance. At every candidate height it crosses from negative to positive, since \(D_b\) is odd and the first nonzero coefficient is a positive multiple of \(L(\mathbf C)\). Between consecutive candidate heights there must therefore be an additional zero of \(L\mathbf K\). If its total real zero count is \(N_L\), the number of simple candidate heights is at most \(\lfloor(N_L+1)/2\rfloor\).

## Why the leading vector alone allows distinct heights

Even the exact local gauged mixed equation admits two independent analytic solutions with the same constant leading horizontal vector and two same-orientation simple minima at different heights and curvatures. This construction concerns local analytic solutions with compatible Dirichlet data.

Choose \(y_*>a>0\), set \(p=\varepsilon^2 q,\ y=y_*+\varepsilon t\) and \(W=\varepsilon^2 V\). The exact equation is
\[
 V_{qt}=2\varepsilon^5 qQ(a+\varepsilon^4q^2,y_*+\varepsilon t)V .
\]
Prescribe the common nodal graph \(q=P(t)=-t(t^2-1)(2+t)\), and give the seed data \(V_1(q,0)=q\), \(V_2(q,0)=q+q^3\). Since \(P(0)=0\), each is compatible with the wall zero. On a fixed complex neighborhood of \(t\in[-1,1]\) and the compact range of \(P\), the analytic curved-wall Volterra equation integrates from \(P(t)\) to \(q\) and from \(0\) to \(t\). Its coefficient is bounded for small \(\varepsilon\), and ordering in the \(t\) integrals gives local existence and uniqueness across both heights. The seeds are independent, and \((V_{1,q}(0,t),V_{2,q}(0,t))=(1,1)\) by the equation.

At \(t=-1,1\) the wall crosses \(p=0\) from positive to negative, with \(p_y=-2\varepsilon,-6\varepsilon\), respectively. Both \(x=a+p^2\) minima are simple, and \(h=(y-x)/2\) is strictly increasing throughout the compact portion for small \(\varepsilon\). The geometric curvatures \(F''=8p_y^2\) differ by a factor of nine. These local solutions do not impose equatorial reflection, physical radiation or the two actual incident waves. They show that the common local mixed equation and the persistence of one coefficient vector permit different curvatures at different heights. Further physical information or a measured zero-count test is needed to eliminate the second height.
