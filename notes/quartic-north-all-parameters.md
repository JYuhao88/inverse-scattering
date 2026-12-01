# The north half-space test for every outer quartic

Fix \(c>0\), \(k>0\), and a real incident unit direction \(d\). Let \(O_c\) be the solid whose outer quartic wall has equation \(r^2+z-c=r\), where \(r=|x|\) and \(z=x_3\). If a bounded smooth sound-soft obstacle \(C\) with connected exterior has the same full complex far field as \(O_c\) at \(e^{ikd\cdot x}\), then its wall has a point with \(z>-1/2\). Together with the [south half-space test](quartic-halfspace-test.md#physical-boundary-values-continue-along-a-meridian), it must have wall points on both open sides of \(z=-1/2\). The height test permits crossing, strictly nested, and nonnested comparisons. The [case \(c=1\)](quartic-north-stem.md) has a prior independent review.

## A real seed and the stem

Suppose \(\partial C\subset\{z\le-1/2\}\). Maximizing height on the closed solid gives \(\overline C\subset\{z\le-1/2\}\). Put \(a=\sqrt c\) and \(p=a e_3\), the north pole. The real outer quartic is a smooth radial graph, with \(r=a\) on the positive axis. In a small chart at \(p\) the outward height derivative of the defining function \(r^2+z-c-r\) equals \(2a>0\) at \(p\), so the local exterior is a connected upper cap. It meets the ray \(p+\mathbb R_{>0}e_3\), which stays outside both solids and reaches infinity. By reducing the chart to avoid \(C\), the whole local cap lies in the unbounded common exterior. Rellich's lemma and unique continuation give equality there so the physical comparison total vanishes on the real quartic patch. This local access also works when \(p\) does not maximize height.

For any real horizontal unit vector \(h\), continue the meridian as
\[
 f=c+r-r^2,\qquad B^2=f^2-r^2,\qquad X=f e_3+iBh .
\]
At \(r=a\) the function \(B^2\) has a simple zero with derivative \(-4a^2\). A square-root coordinate around \(r=a\) therefore gives a holomorphic curve containing a real-wall germ (real \(r>a\) close to \(a\), for which \(B\) is imaginary). The scattered field of \(C\) is the single layer with kernel \(-e^{ik|x-y|}/(4\pi|x-y|)\) and smooth physical density \(\partial_{\nu_C}u_C\), with \(\nu_C\) pointing out of the solid. At the real germ the positive distance is the outgoing distance root. We will continue the identity \(e^{ikd\cdot X}=S_k(\partial_{\nu_C}u_C)(X)\), where \(S_k\) uses the kernel with positive sign. [Physical layer and sign](quartic-north-stem.md#a-stem-from-the-north-pole)

Put \(r=a+it\), \(t>0\), \(T=t^2\), and \(b=2a-1\). Then \(f=a+T-i b t\) and
\[
 \Re B^2=T(T+6a-4a^2),\qquad
 \Im B^2=-2t(bT+2a^2).
\]
There is a unique root \(B=U-iV\) with \(U>0\); \(V\) is real and may be negative. Indeed \(\Re B^2>0\) for \(0<a\le1\), whereas \(\Im B^2<0\) for \(a>1\). Define \(\delta=tV/U\). For a real source \(y\), write \(q=|y|^2\), \(Z=1+2y_3\) and \(\alpha=h\cdot y\). The bilinear squared complex distance \(Q_y=(X-y)\cdot(X-y)\) satisfies
\[
 \begin{split}
 Q_y&=c+r+q-Zf-2iB\alpha,\\
 \Re Q_y-(V/U)\Im Q_y
   &=c+a+q-\delta-Z(a+T+b\delta).
 \end{split}                                                   \tag{1}
\]

Both \(c+a-\delta\) and \(a+T+b\delta\) are positive on this stem. For \(0<a\le1\) and \(\delta\ge0\), use \(UV=t(bT+2a^2)\) and \(U^2\ge\Re B^2\) to give
\[
 \delta\le\frac{bT+2a^2}{T+6a-4a^2}
         \le\max\{b,a/(3-2a)\}\le a .
\]
If \(b<0\) this sharper maximum is \(a/(3-2a)\), and \(a+b\delta\ge 2a/(3-2a)>0\). If instead \(\delta<0\), then \(b<0\) from the formula for \(UV\), and \(b\delta>0\).

For \(a>1\) put \(L=bT+2a^2>0\). Then \(\delta>0\), and \(U^2-V^2=\Re B^2\) gives
\[
 L\delta^2+T(T+6a-4a^2)\delta-LT=0.
\]
This polynomial has exactly one positive root because the leading and constant coefficients have opposite signs. At the test value \(\delta=b\) its value is \((2a^2-1)T+2a^2b^2>0\). Hence \(0<\delta<b<c+a\), and \(a+T+b\delta>0\). This proves the two claimed signs in every case. Thus (1) is strictly positive for \(Z\le0\) on every finite stem.

At \(p\) the source distances are strictly positive. On any compact path on which the \(Q_y\) do not vanish, compactness of \(\partial C\) gives a source-uniform minimum modulus. The initially outgoing roots can be followed continuously across successive small complex disks, with branches varying continuously in \(y\) and holomorphically in the disk coordinate. For example use the local binomial series for the ratio of the new \(Q_y\) to its previous value with uniform modulus difference less than \(1/2\). Compactness and the finite density permit integration to give a holomorphic germ on each disk. The one-variable identity theorem propagates the physical wall identity to the end of every such stem. [Holomorphic layer continuation](complex-escape.md)

## The horizontal turn and growth

At large \(t\), turn along \(r=x+it\) with \(-t/2\le x\le a\). Here
\[
 \Re f=T+c+x-x^2\gtrsim T,\qquad
 \Im f=(1-2x)t,\qquad B=f+\tfrac12+O(t^{-1})
\]
uniformly. For the last expression expand \(B=f\sqrt{1-r^2/f^2}\) with the root near one, using \(r^2/f=-1+(c+r)/f\). This branch has \(\Re B>0\) and agrees with the stem root at the joint. Set \(w=\Im B/\Re B\). Eliminating the transverse source term gives
\[
 \Re Q_y+w\Im Q_y=c+x+q+wt-Z(\Re f+w\Im f).
\]
Uniformly \(w=O(1)\) and \(\Re f+w\Im f>0\) at large \(t\). The latter follows directly by expanding \(w=(\Im f)/(\Re f+1/2)+O(t^{-3})\), using \(|\Im f|=O(T)\). The same expansion gives
\[
 x+wt=
 \frac{(1-x)T+x(c+1/2+x-x^2)}{T+c+1/2+x-x^2}+O(t^{-2}).
\]
For \(x\le1\), the first numerator term is nonnegative and the second is bounded below, since it is nonnegative for sufficiently negative \(x\). For \(1\le x\le a\), when that interval is present, the quotient is \(1-x+o(1)\) uniformly. Consequently \(c+x+wt\ge\min(c,c+1-a)-o(1)>0\) at large \(t\), as \(c=a^2>0\). If \(Z\le0\), this proves \(|Q_y|\gtrsim1\); also \(|Q_y|=O(T)\) for the fixed compact source wall. The continued integral is thus bounded by \(O(e^{Ckt})\) on either sheet of each root.

If the horizontal part of \(d\) is nonzero, at \(x=0\) choose \(h\) opposite to that part. Then \(\Im(d\cdot X)=(d\cdot h)T+O(t)\) is strictly negative of order \(T\). For axial \(d\), use \(x=-t/2\), where \(\Im(d\cdot X)=d_3t(t+1)\), and use the complex-conjugate path if \(d_3>0\). Both paths start at the real-wall germ and their distance nonvanishing is equivalent by reality of the sources. The outgoing roots are continued from the real germ separately on each path. In both cases the incident modulus grows at least as \(e^{\eta kt^2}\) for fixed \(\eta>0\), contradicting the layer identity. This proves the north half-space assertion.

## A directional obstruction for strict enclosures

Suppose now \(\overline C\subset O_c\), with no half-space assumption. The same real seed exists. For each horizontal unit \(h\), a matching wall must meet the line \(\{y_3=-1/2,\ h\cdot y=0\}\) or a finite north-stem characteristic circle \(Q_y(a+it)=0\), \(t>0\). Indeed on the turn, including its joint with the stem,
\[
 Q_y=(r^2-r)(Z+2i\alpha)+r+O(1)
\]
uniformly on the compact source wall. Missing that line gives \(|Z+2i\alpha|\) a positive lower bound. The whole large turn and the large-parameter stem then clear. Missing every finite characteristic circle gives clearance on each compact initial stem. If needed, perturb \(h\) slightly to make \(d\cdot h\ne0\) when the horizontal part of \(d\) is nonzero. The clearances persist by compactness on the initial stem and the uniform leading coefficient on the tail. For this use of a prescribed \(h\), take either the given or conjugate path to get incident growth of the desired sign. This gives the same contradiction.

Every such finite contact satisfies the more explicit necessary identities
\[
 Z=\frac{c+a+q-\delta}{a+T+b\delta}>0,\qquad
 2U\alpha=t(1+bZ).
\]
These follow from (1) and the imaginary part of \(Q_y=0\). In particular every finite north-stem source is strictly above the height plane; for \(a\ge1/2\) it also has \(h\cdot y>0\). For \(t>0\) the condition \(Q_y=0\) is a real circle in the plane through \(\Re X\) perpendicular to \(\Im X\), of radius \(|\Im X|\), by equating real and imaginary parts of the bilinear square.

For \(c\ge1/4\) in the strictly contained class, this implies that the origin of the transverse plane belongs to the convex hull of the transverse projection of \(\partial C\cap\{z\ge-1/2\}\). Otherwise a strict separating horizontal linear form would give \(h\cdot y<0\) everywhere on that compact portion, contrary to the directional test. The [south directional test](quartic-halfspace-test.md) gives the same convex-hull conclusion for \(\partial C\cap\{z\le-1/2\}\), since every horizontal form vanishes at some point of that portion. If the closed comparison is convex, take the corresponding convex combinations on each side and then the axis segment between them. It follows that \(-e_3/2\in\overline C\).

A standalone native Danus review verified the unrestricted north half-space test and its strictly contained directional version. The two-sided and convex-closure consequences also use the separate south test. [Native fact](../experiments/danus/single-wave-uniqueness/quartic-north-all-parameters-review/d7906129381fca56.md) · [Review receipt](../experiments/danus/single-wave-uniqueness/quartic-north-all-parameters-review/receipt.json)
