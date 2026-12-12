# A positive capacity bound with arbitrary bounded common-exterior components

[Round twenty-nine](audit-20261212/round-twenty-nine-glue.md) strengthens the dimensionless lower bound to 27/50 for pairwise connected common exteriors and to 12/25 with the bounded pockets included. The earlier proof follows.

Fix \(k>0\), \(d\in S^2\), and two distinct bounded connected smooth sound-soft solids \(D_1,D_2\subset\mathbb R^3\) with connected exteriors \(X_i=\mathbb R^3\setminus\overline D_i\). Let \(G\) be the unbounded component of \(X_1\cap X_2\) and \(P=(X_1\cap X_2)\setminus G\), the union of all its bounded components. Set
\[
 K=(\overline D_1\cap\overline D_2)\cup\overline P .
\]
Normalize Newtonian capacity by \(\operatorname{cap}(\overline B_a)=a\). If the two complex far fields coincide in all observation directions for the same traveling wave \(e^{ikd\cdot x}\), then
\[
                 k\,\operatorname{cap}(K)>\frac1{10}.
\]
This is a geometric restriction independent of the sizes of the individual solids, the diameters, the number of pockets, and the values of the fields in the pockets. If \(P=\varnothing\), the [stronger \(1/4\) bound](matched-intersection-capacity.md) applies to the intersection itself. For a disconnected full common exterior the set in this theorem includes the closures of the pockets.

Scale \(x\) by \(k\) and write \(k=1\) below, so \(c=\operatorname{cap}(K)\) in the scaled coordinates is \(k\operatorname{cap}(K)\) in physical units. Suppose \(c\le 1/10\). Write \(u_i=p+s_i\), \(p=e^{id\cdot x}\), and \(H=\mathbb R^3\setminus G\). On the full bounded discrepancy sets \(W_i=(\operatorname{int}H)\setminus\overline D_i\), the \(u_i\) are Dirichlet eigenfunctions at energy one, with \(u_i|_{W_i}\in H^1_0(W_i)\). Write \(w_i\) for the extension of this restriction by zero to \(\mathbb R^3\). An empty discrepancy contributes the zero function. The fields vanish on \(\partial W_i\) by the Dirichlet condition and equality of the fields on \(G\). Value truncation and compactly supported mollification give the Sobolev assertion on these arbitrary open sets. At least one component of some \(W_i\) is nonempty for a distinct pair of smooth regular-open solids. Their intersection \(W_1\cap W_2\) is exactly \(P\). Write \(M=\max_i\|w_i\|_\infty<\infty\); its finiteness at this point uses continuity for the particular pair only.

## The actual source and the weighted layer estimates

With tildes denoting zero extension through each solid, form \(U=\widetilde u_1+\widetilde u_2-\mathbf1_G u_1\). The [pocket gluing calculation](pocket-corrected-overlap-capacity.md#a-continuous-glue-and-its-exact-energy-defect) gives a finite complex wall measure \(q=(\Delta+1)U\) supported in \(K\), with finite absolute Newtonian energy. Moreover
\[
 U=p-\Phi_1*q,\qquad
 -\Re\int\bar U\,dq=2\Re\int_P(\nabla u_1\cdot\nabla\bar u_2-u_1\bar u_2).
\]
Here \(\Phi_j(x)=e^{ij|x|}/(4\pi|x|)\) for \(j=0,1\). Denote by \(E_P\) the positive part of the right hand side and set \(N=\|\nabla(\Phi_0*q)\|_2\). In particular \(U=u_i+\mathbf1_P u_{3-i}\) almost everywhere on \(W_i\); equality on \(G\) does not assert equality on \(P\).

Use \(h=1/6\) and the constants
\[
 a=\sqrt{-\log h/(1-h)}+(1-h)^{-1/2}+c/\sqrt{3h},\quad
 b=(1-h)^{-1}+c^2/(3h),\quad
 \theta=c/(1-h)+[1/(4h)+1/\sqrt{3h(1-h)}]c^2 .
\]
For every bounded measurable \(B\) with positive volume \(4\pi R_B^3/3\), the source satisfies
\[
 (1-\theta)N^2\le\sqrt{4\pi c b}\,N+E_P,\qquad
 \|U-p\|_{L^2(B)}\le a N\sqrt{cR_B}.                                    \tag{1}
\]
The first follows by pairing the layer with \(\bar q\), using the displayed pocket identity and the cutoff plane-wave pairing. The second is an all-space layer estimate on \(q\). Both follow from the [weighted energy and layer inequalities](weighted-capacity-one-fifth.md#the-two-weighted-layer-estimates) for arbitrary \(h\) with \(c/h<3/2\). Use smooth compact neighborhoods of \(K\) with capacities decreasing to \(c\): the support and the observation set need no regular boundary. For capacity-zero \(K\), the closed support of a finite absolute-energy measure is polar only if the measure is zero, by the energy characterization of capacity. Then \(q=0\), \(P=\varnothing\) since it is open with zero volume, and \(U=p=u_i\) on any discrepancy chamber, incompatible with its zero Dirichlet trace. Hence assume \(c>0\).

## A local energy and a local heat estimate

On any smooth outer neighborhood of \(K\) with capacity \(c'\), use the cutoff \(\eta=(V-h)_+/(1-h)\) of its equilibrium potential, continuous with compact support, equal to one near \(K\), with
\[
 \int|\nabla\eta|^2=4\pi c'/(1-h),\qquad
 \int\eta^2\le4\pi(c')^3/(3h).
\]
The [cutoff level calculation](weighted-capacity-one-fifth.md#moments-of-a-cutoff-from-its-levels) also gives \(|P|\le4\pi c^3/3\) by isocapacity. Test the weak eigenfunction equation for \(w_i\) with \(\eta^2 w_i\). This yields
\[
 \int|\nabla(\eta w_i)|^2=\int(\eta^2+|\nabla\eta|^2)|w_i|^2 .
\]
The cutoff for a fixed smooth neighborhood is Lipschitz, or can be approximated in this identity by smooth cutoffs flat near \(K\), using boundedness of \(w_i\). Where \(\nabla\eta\ne0\) the two zero-extended fields have disjoint supports up to null sets, since \(W_1\cap W_2=P\). Thus their squared moduli sum to at most \(M^2\) there. For the \(\eta^2\) term the extra overlap costs at most \(M^2|P|\). Use \(2|\nabla u_1||\nabla u_2|\le|\nabla u_1|^2+|\nabla u_2|^2\) on \(P\) and \(2|u_1u_2|\le2M^2\). Taking \(c'\downarrow c\) gives
\[
 E_P\le M^2\left[4\pi c/(1-h)+4\pi c^3/(3h)+3|P|\right]
       \le 4\pi c(b+c^2)M^2 .                                                \tag{2}
\]

To bound \(M\) independently of the discrepancy volumes, apply the Dirichlet heat semigroup on \(W_i\) at time \(s=1/3\). Domination by the free Gaussian heat kernel applies to a complex eigenfunction by positivity. Thus
\[
 |w_i(x)|\le e^s(4\pi s)^{-3/2}\int e^{-|x-y|^2/(4s)}|w_i(y)|\,dy
\]
almost everywhere. This holds on a disconnected or irregular open set as well. [W. Arendt, *Evolution Equations Governed by Elliptic Operators*, Theorem 4.4.7](https://www.uni-ulm.de/fileadmin/website_uni_ulm/mawi.inst.020/arendt/downloads/Evolution_Equations_Governed_by_Elliptic_Operators.pdf#page=69)

On \(W_i\), \(|u_i|\le1+|U-p|+M\mathbf1_P\). For every center \(x\), (1) and Cauchy–Schwarz on balls give \(\int_{B_r(x)}|U-p|\le\sqrt{4\pi/3}\,aN\sqrt c\,r^2\). Integrating in the ball radius with weight \(-\partial_r e^{-r^2/(4s)}\), whose second moment is \(4s\), bounds the normalized Gaussian average of \(|U-p|\) by \(aN\sqrt c/(\pi\sqrt{3s})\). The Gaussian mass of \(P\) is at most \(c^3/(6\sqrt\pi\,s^{3/2})\). With \(Z=N/\sqrt c\), (1)–(2) and the heat bound become
\[
 Z^2\le \frac{\sqrt{4\pi b}}{1-\theta}Z+
              \frac{4\pi(b+c^2)}{1-\theta}M^2,\qquad
 M\le e^s\left(1+\frac{a c Z}{\pi\sqrt{3s}}+
                       \frac{c^3 M}{6\sqrt\pi\,s^{3/2}}\right).               \tag{3}
\]
Using the sup norm on the entire discrepancy was essential; an \(L^2\) heat bound depending on the size of \(W_i\) would leave a diameter or volume scale.

## Numerical constants and contradiction

For \(c\le1/10,\ h=1/6,\ s=1/3\), one has \(b\le1.22,\ a<2.71,\ 1-\theta>0.8495\). These follow using \(\log6<1.8,\sqrt{6/5}<1.096,\sqrt2<1.42,\sqrt{12/5}<1.55\). The exponential series through order six at \(9/5\) already exceeds 6, and \(e^{1/3}\le 1+1/3+(1/18)/(1-1/9)=67/48<7/5\). With \(3.14<\pi<22/7,\ e^{1/3}<1.4\), the first two coefficients in (3) are respectively below \(4.7\) and \(18.3\). The second inequality gives \(M\le1.4+0.122 Z+0.001M\), hence \(M\le1.41+0.123Z\). If \(Z\ge19\), division by \(Z^2\) in the first inequality gives
\[
 1\le 4.7/19+18.3(1.41/19+0.123)^2 <1 .
\]
Hence \(Z<19\) and \(M<15/4\).

Choose a nonempty connected component \(W\) of some \(W_i\). Its two traveling quadratures are independent Dirichlet modes at energy one. A sign-changing real mode gives \(|W|\ge2|B_\pi|\) by Faber–Krahn on its two sign sets. Moreover \(\|u_i-p\|_{L^2(W)}>\sqrt{|W|/2}\). For this last inequality, integration by parts with the multiplier \(d\cdot x\) gives \(u_i\perp\partial_d u_i\) in \(L^2(W)\); the same Dirichlet trace gives \(|\langle\partial_d u_i,p\rangle|=|\langle u_i,p\rangle|\). The directional energy \(\|\partial_d u_i\|_2^2\) is strictly less than \(\|u_i\|_2^2\), since the total energy equals \(\|u_i\|_2^2\) and a boundedly supported nonzero function cannot be constant in all transverse directions. Bessel's inequality gives \(|\langle u_i,p\rangle|<\|u_i\|_2\sqrt{|W|/2}\) when the pairing is nonzero, which by completing the square gives the asserted bound (zero pairing gives it directly). [Chamber calculation](traveling-chamber-scattered-mass.md)

On the other hand, \(R_W\ge2^{1/3}\pi\) and (1) give
\[
 \frac{\|u_i-p\|_{L^2(W)}}{\sqrt{|W|}}
 \le \frac{a Zc}{R_W}\sqrt{\frac3{4\pi}}+M\left(\frac c{R_W}\right)^{3/2}
 < 2.71\,(0.1)\,19\,(0.124)+(15/4)(0.032)(0.128)<0.66 .
\]
Here \(\sqrt{3/(4\pi)}/(2^{1/3}\pi)<0.124\), \((2^{1/3}\pi)^{-3/2}<0.128\), and \(0.1^{3/2}<0.032\). This contradicts \(1/\sqrt2>0.70\). The proof controls the pocket terms using the actual physical fields; the final exclusion uses only \(k\) and the capacity of the indicated compact set.

The Lean module proves the simultaneous scalar bounds in (3) once the displayed rational coefficients are supplied, and the resulting strict mass comparison. The gluing, Gaussian and chamber estimates above have a written proof and an independent Danus review. [Lean statements](../InverseScattering/EffectiveOverlapCapacityBound.lean) · [Danus review](../experiments/danus/single-wave-uniqueness/arbitrary-pocket-capacity-review/receipt.json)

## Smooth crossing examples with a pocket and arbitrarily large individual capacities

Write \(r=|x|\) and \(z=x_3\). For every \(\alpha\ge2\) consider the two quartic solids
\[
 D_\pm(\alpha)=\{(r^2-1)^2\mp\alpha z<1/4\}.
\]
They cross near the equator and their union contains the entire unit sphere, while a neighborhood of the origin is in their common exterior. Hence a bounded common-exterior pocket is present. Their closed overlap is contained in \(r\le\sqrt{3/2}\), since in the intersection \((r^2-1)^2+\alpha |z|\le1/4\). A common-exterior point with \(r>\sqrt{3/2}\) can move at fixed \(r\) to the equator while decreasing \(|z|\), preserving \((r^2-1)^2-\alpha|z|>1/4\). It then escapes by increasing \(r\) in the equatorial plane. Consequently the same radius encloses all bounded pockets and their closures.

Each solid is admissible. For \(D_+\), a path at fixed radius toward larger \(z\) preserves its defining strict inequality, and the permitted north-axis radii form one interval. Indeed the radial profile \((r^2-1)^2-\alpha r\) decreases up to its unique positive critical point and then increases, with value at \(r=1\) below the threshold. Conversely every point of its open exterior can move toward the south pole at fixed radius. The entire nonpositive axis is exterior because \((r^2-1)^2+\alpha r>1/4\) for \(r\ge0\): on \([0,1/4]\) use the first summand and afterwards the second. The defining gradient can vanish only on the axis, where no critical point lies on the level \(1/4\). The level is thus smooth, and the other solid is its reflection.

For a prescribed \(k>0\), dilate both shapes by \(a=1/(10 k\sqrt{3/2})\). Their effective overlap then has capacity at most \(1/(10k)\) and the theorem separates them at **every individual incident direction**. Both individual capacities can be arbitrarily large even after dilation. With \(L=\alpha^{1/3}\), the ball of radius \(L/8\) centered at \(Le_3/2\) lies in \(D_+\) for all sufficiently large \(L\): there \(r>1,\ r\le5L/8,\ z\ge3L/8\) and \((r^2-1)^2\le(5/8)^4 L^4<\alpha z\). Reflect the ball for \(D_-\). Capacity monotonicity gives an individual lower bound \(aL/8\).
