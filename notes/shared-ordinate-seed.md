# Sharing a low physical ordinate seed across a putative match

Let \(D_i,D_o\) be smooth bounded strictly nested coaxial sound-soft bodies with connected exteriors and a common equatorial reflection. Suppose their regular outermost equatorial germs continue on \(z=-ih\), \(h\ge0\), as positive real analytic radii \(F_j(h)\), where \(j=i,o\). Put
\[
 E_j=F_j(0),\quad x_j(h)=F_j(h)-h,\quad y_j(h)=F_j(h)+h,\quad
 m_j=\inf_{h\ge0} y_j(h),\quad m_*=\min(m_i,m_o)>0 .
\]
The equatorial radii satisfy \(E_i<E_o\), and \(x_j'(0)=-1\). Assume one full complex axial far field matches, at a prescribed \(k>0\). This also identifies the reflected axial data. Write \(W^\pm\) for the positive radial gauge of the common physical fields on their common exterior. They satisfy \(W^+(x,y)=W^-(y,x)\) and \(W_{xy}=QW\), with \(Q=-k^2/4-1/[4(x+y)^2]\).

A shared physical seed reaching below \(m_*\) can be supplied in either of these two ways:

1. \(m_*\ge E_i\).
2. For at least one wall \(j\), there is a compact initial leg \(0\le h\le h_a\) with \(x_j'(h)<0\) throughout and \(x_j(h_a)<m_*\).

The second criterion places no sign restriction on \(y_j'\), even along the donating leg. The donor can have its own minimum \(m_j\) strictly greater than \(m_*\). Under either criterion, both actual fields lift in their respective wall parameters through all finite \(h\), including nonmonotone wall ordinates. On each compact lifted piece they retain the high-strip bound for their scattered part and its first ordinate derivative. The assertion supplies the physical continuation hypotheses of the reduced-itinerary comparison. The existing terminal sign estimates still require the corresponding regular final graphs or speed assumptions. [Low seed transport and staircase](physical-ordinate-seed.md) · [Finite-order comparison](finite-order-meridian.md)

## Sending a single vertical seed to both equators

The principal inner layer gives one common bivariate field for \(x,y>E_i\). In fact equality first follows from Rellich in the unbounded real exterior, then holds on \(x,y>E_o\) by the identity theorem for the two holomorphic principal layers. On the larger quadrant \(x,y>E_i\), use the inner layer as its continuation. This claim includes no use of the outer layer below its own guarantee \(E_o\). Reflection gives the same conclusion for the other traveling direction. [Principal layer and its cut](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

Suppose a vertical line \(x=c>\max(E_i,E_o)\) on this determination has ordinary analytic data for all \(y\ge b\), with \(0<b<m_*\). At any \(x_e>E_i\) with \(x_e<c\), give the mixed equation this vertical data and the common principal horizontal data at \(y=Y>E_o\). The rectangle \([x_e,c]\times[b,Y]\) has \(x+y>0\), and rectangular uniqueness transports the vertical seed to \(x_e\), agreeing with the principal field for \(y>E_i\). One can do this in either direction in \(x\) as needed, on a compact rectangle. For \(x_{e,j}>E_j\) close to \(E_j\), the physical analytic Dirichlet germ at wall \(j\) gives its own short continuation down to the nearby negative-height wall point. It agrees with the transported datum by identity from \(y>E_j\), so the seed satisfies the actual zero at that corner. Apply the future-floor staircase to each wall. In its lifted parameter the floor is \(\inf_{\tau\ge h}y_j(\tau)\), and it stays above \(-x_j(h)\) because it is at least \(h\) for \(h\ge0\). [Rectangular seed transport and future floor](physical-ordinate-seed.md#a-staircase-under-a-nonmonotone-wall)

The inner physical equator already provides such a seed across \(E_i\) on a short height interval at its nearby \(x_{e,i}\). Transporting that interval to \(c\) by the same rectangular procedure gives the common data down to some \(\ell_0<E_i\), with \(\ell_0>0\), for both incidences. In particular the first criterion includes the equality \(m_*=E_i\).

The fixed local holomorphic collar from harmonic lifting and analytic Dirichlet regularity also gives a small geometric extension of this threshold. For the fixed inner equatorial wall patch one can take some \(\delta>0\), independent of frequency, for which \(m_*>E_i-\delta\) suffices. Choose the vertical line \(x_{e,i}\) close to the equator so that the missing interval down to \(E_i-\delta\) fits in that collar, and transport it as above. This supplies a radius of validity, with no explicit numerical estimate for \(\delta\). [Fixed holomorphic collar](near-tangent-analytic-walls.md#a-common-holomorphic-neighborhood-for-every-frequency)

## Bootstrapping from one initial decreasing leg

Assume \(m_*<E_i\), and use the second criterion. Choose \(b>0\) so that
\[
                       x_j(h_a)< b<m_* .
\]
Let \(h_\ell\) be the unique height on the regular donor leg with \(x_j(h_\ell)=\ell\) for \(\ell\in[b,E_j]\). Fix
\(c>\max(E_o,\max_{[0,h_b]} y_j)\), with strict margin. Start with common data at \(x=c\) for both incidences down to \(\ell_0<E_i\) as above. If these already reach \(b\), nothing further is needed. Otherwise choose \(h_1>0\) small enough that \(x_j(h_1)>\ell_0\). For every \(\ell\in[b,\ell_0]\), the entire prefix up to \(h_\ell\) stays a uniform positive distance above ordinate \(\ell\). Indeed for \(0\le h\le h_1\),
\[
 y_j(h)\ge x_j(h)\ge x_j(h_1)>\ell_0 ,
\]
and for \(h_1\le h\le h_\ell\),
\[
 y_j(h)=x_j(h)+2h\ge\ell+2h_1 .
\]
Use any margin smaller than \(\min(x_j(h_1)-\ell_0,2h_1)\).

Suppose the common seeds presently extend to \(\ell\). Choose \(\ell'\in[b,\ell)\) at distance less than half this margin. Transfer both seeds to the donor's nearby \(x_{e,j}\). Along its prefix to \(h_{\ell'}\), all required wall heights exceed \(\ell\), including the short negative-height start if it was taken sufficiently close to the equator. Moreover \(x_j\ge\ell'\ge b>0\). The lifted curved-wall integral therefore solves on a fixed positive-clearance rectangle reaching the high ordinate \(c\). Intermediate wall heights may decrease: every vertical segment nevertheless stays in the active rectangle. The Picard series needs only ordered integrations in the wall parameter for this step. Since \(x_j'<0\), its inverse gives an ordinary holomorphic \(x\)-germ on the entire prefix, at and near \((x,c)\) for \(\ell'\le x\le E_j\). Reflection supplies \(W^\pm(c,y)=W^\mp(y,c)\) down to \(y=\ell'\). These new vertical seeds agree with the previous ones on their overlap by holomorphic identity from the principal quadrant. In particular the iteration proceeds for both signs simultaneously, using the reflected copy of the original measurement.

The height margin permits a finite number of equal-size steps, with a shorter last step if necessary. This yields the common seed to \(b<m_*\), even if \(\ell'\) lies below the donor's own minimum during the iteration. The donor is used only for its attained abscissas on that initial leg. The heights of its wall need not come down with them.

These geometric criteria hold at each \(k>0\). For the bootstrap it suffices to choose the first \(\ell_0\) and the continuation bounds separately at each frequency. The fixed collar gives the optional geometric threshold above without an estimate on the sizes of the continued fields. More abstractly, at a fixed frequency any ordinary vertical continuation of the common field at \(c\) strictly through \(m_*\) is sufficient, regardless of how the continuation was certified. This analytic version can have frequency-dependent reach. [Why an arbitrary low vertical line need not exist](physical-ordinate-seed.md#a-dipping-geometric-example-and-an-obstruction-to-a-general-seed)

If both complete profiles are algebraic, the seed criteria give strict-enclosure exclusion at every positive frequency. The continued \(y_j(h)>h\) is algebraic, so its leading Puiseux term at infinity is an increasing positive power of \(h\), and \(y_j'>0\) on the tail. The nonconstant algebraic \(x_j\) has only finitely many critical points and each has finite order. At each such point \(y_j'=2\), regardless of ordinate reversals elsewhere. Thus the reduced continuation argument applies with the shared seed and compact high-strip bounds. Finite endpoints and decreasing infinite endpoints use the directed comparisons. An increasing infinite endpoint has exactly the algebraic inverse-tail regimes already covered by the no-second-zero estimates. [Finite-order normalization and terminal criteria](finite-order-meridian.md#equality-of-two-measured-routes-and-terminal-comparisons) · [Algebraic inverse-tail classification](characteristic-fold-tail.md#exhausting-the-algebraic-cases)

## An illustrative strictly nested donor geometry

Take the inner real disk-section wall
\[
 r_i(z)=\frac34\sqrt{1-(z/L)^2}
          \left[1+\frac{1/10}{2-(z/L)^2}\right],\qquad
 L=\frac9{10},\quad |z|<L .
\]
Its squared radius has simple polar zeros, and the wall is inside the closed ball of radius \(L\), since its horizontal factor is at most \(33/40<L\). On the imaginary meridian set \(t=h/L\). Its positive continuation is
\((3/4)\sqrt{1+t^2}[1+(1/10)/(2+t^2)]\).
After factoring the positive \(t/\sqrt{1+t^2}\) from its derivative, the remaining bracket is \(1-(1/10)t^2/(2+t^2)^2>0\). Also \(F_i'\le(3/4)(1+1/20)/L=7/8\), by dropping the negative differentiated reciprocal term. Thus \(m_i=E_i=63/80\) and \(x_i\) decreases to \(-\infty\).

For small \(\varepsilon>0\), take the outer real disk-section wall on \(|z|<1\) with radius
\[
 r_o(z)=\sqrt{1-z^2}\left[
 1+\frac1{10} e^{-((z^2+1/100)/\varepsilon)^2}
 -\frac45 e^{-((z^2+1/4)/\varepsilon)^2}\right].
\]
The bracket is positive and tends uniformly to one on real \(z\); this wall encloses the closed ball of radius \(L\) strictly for small \(\varepsilon\). The squared radius is analytic with simple polar zeros. On the imaginary plane \(y_o(1/2)\to 1/2+\sqrt5/10<63/80\), so \(m_* = m_o<m_i\). The outer initial decreasing leg does not reach \(m_*\): up to \(h=3/20\) the negative Gaussian is uniformly small and \(x_o\) stays above \(4/5\) for small \(\varepsilon\), but at \(h=\sqrt{1/100-\varepsilon}\) the derivative of the positive Gaussian tends to \(+\infty\), so \(x_o'\) has already switched sign. The inner wall can supply the common seed at all ordinates needed by either wall, in a putative match, despite its higher own minimum. This example illustrates seed accessibility and the asymmetric geometric criterion.
