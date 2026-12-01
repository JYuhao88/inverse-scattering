# A forward-anchored count of candidate axial tips

Fix a smooth bounded sound-soft body of revolution with connected exterior, invariant under \(z\mapsto-z\), and fix \(k>0\). Let \(E\) and \(O\) be its outgoing total fields for the real incident waves \(\cos(kz)\) and \(\sin(kz)\). A field evaluated on the axis below means its restriction to \((0,0,z)\). The standing fields are recovered from one axial traveling-wave experiment by reflection. A strictly enclosing smooth coaxial mirror comparison with the same traveling-wave far field has zero traces of both \(E\) and \(O\) on its wall, by [Rellich and continuation](uniqueness.md#axial-incidence-with-a-common-mirror-plane).

A tip above the highest point of the inner body is already subject to a [two-field Wronskian test](axial-tip-reconstruction.md#quantitative-count-above-the-inner-axial-support) and to a [local four-field order-ten test](equatorial-tests.md#a-six-derivative-test-and-an-order-ten-wronskian). The optical identity supplies a nonzero far-axis anchor for a three-field Wronskian with a six-unit cost per tip. A noncollinearity test on two measured standing forward amplitudes also gives an anchor for the four-field Wronskian. Neither count requires a multiplicity bound.

## Wronskians and physical anchors

Write \(F=\Re E\), \(G=\Re O\), \(H=\Im E\) and \(J=\Im O\). Use \(W_m\) for the Wronskian of the first \(m\) entries of \((F,G,H,J)\) in this order, with derivative orders indexing rows. At every smooth axial common-wall tip,
\[
\operatorname{ord} W_3\ge6,\qquad \operatorname{ord} W_4\ge10.
\]
The [local even-coefficient pivot](equatorial-tests.md#a-six-derivative-test-and-an-order-ten-wronskian) applies to any real linear combination of these entries. In the span of \(m\) independent entries, the nested spaces killing the first \(j\) odd Taylor coefficients have codimension at most \(j\), and their members vanish to order at least \(2j+1\). Choosing a basis backwards through these spaces gives orders at least \(1,3,\ldots,2m-1\). Expansion of the determinant then gives vanishing order at least
\[
1+3+\cdots+(2m-1)-m(m-1)/2=m(m+1)/2.
\]
For dependent entries the determinant vanishes identically.

With \(d=(0,0,1)\), denote the outgoing amplitudes by \(A_E\) and \(A_O\), in the normalization \(u^s(r\omega)\sim r^{-1}e^{ikr}A_u(\omega)\). The outgoing layer gives on the upper axial tail
\[
E(t)=\cos(kt)+\frac{e^{ikt}}{t}\,B_E(1/t),\qquad
O(t)=\sin(kt)+\frac{e^{ikt}}{t}\,B_O(1/t),
\]
where \(B_E,B_O\) are holomorphic near zero and their values at zero are \(A_E(d),A_O(d)\). Each source factor after extracting \(e^{ikt}/t\) is
\[
\frac{\exp\big(ik [\sqrt{1-2y_z w+|y|^2w^2}-1]/w\big)}
{\sqrt{1-2y_z w+|y|^2w^2}},\qquad w=1/t.
\]
Uniform holomorphy for small \(|w|\) follows from compactness of the source. The removable value at zero is \(e^{-iky_z}\). All tail expansions can therefore be differentiated to the orders below.

The standing optical identity is \(4\pi\Im A_E(d)=k\|A_E\|_{L^2(S^2)}^2>0\). Use zero total flux on a large sphere for the real incident cosine plus its outgoing correction \(w\). The cross contribution to the imaginary flux is \(\Im\int(\cos(kz)\partial_r w-w\partial_r\cos(kz))\). Green's representation gives this bilinear integral as \(-4\pi(A_E(d)+A_E(-d))/2=-4\pi A_E(d)\), and the outgoing self term tends to \(k\|A_E\|_2^2\). If that norm vanished, Rellich would force the entire wall into the nodal planes of the cosine, which cannot contain a compact embedded wall component. [Standing optical pairing](rational-wall-atomic-escape.md) · [Far-field normalization from Green's formula](axial-transform.md#the-axis-germ-and-its-domain-of-continuation)

Put \(L=\partial_t^2+k^2\). In \(W_3\) replace its third row by \(L\), and for \(W_4\) replace its third and fourth rows by \(L,\partial_t L\). The determinant of the first two rows in the two incident columns tends to \(k\). For a scattered term with amplitude \(A\),
\[
 L\big(e^{ikt}B(1/t)/t\big)=-2ik e^{ikt} A/t^2+O(t^{-3}).
\]
The first two rows of the two purely imaginary columns are \(O(t^{-1})\). Every entry in the third and fourth rows is \(O(t^{-2})\). The leading term consequently comes from the \(L\)-rows of the imaginary columns and the first two rows of the incident columns. In particular,
\[
\begin{split}
W_3(t)&=-2k^2 t^{-2}\Re(e^{ikt}A_E(d))+O(t^{-3}),\\
W_4(t)&=4k^4 t^{-4}\Im(A_E(d)\overline{A_O(d)})+O(t^{-5}).
\end{split}
\]
In the second line the sign follows by differentiating \(\Re(e^{ikt}A)\) to get \(-k\Im(e^{ikt}A)\). Thus evaluating \(W_3\) along the progression \(kt+\arg A_E(d)\in2\pi\mathbb Z\) always eventually yields a nonzero value. If \(\Im(A_E(d)\overline{A_O(d)})\ne0\), every sufficiently large point works for \(W_4\). The optical identity by itself imposes no such noncollinearity.

A tail anchor can be certified by direct enclosure of the derivatives at a progression point. Alternatively, if the inner body is in \(\overline B_R\), take \(|w|\le 1/(8R)\) in the layer factor above. The principal root has modulus at least \(1/\sqrt2\), and the difference between the root and one, divided by \(w\), has modulus at most \(3R\) on this disk, by multiplication by the root plus one. Therefore \(\|B_s\|_\infty\le 2G_s e^{3kR}\), where \(G_s=(4\pi)^{-1}\|\partial_\nu s\|_{L^1}\) for \(s=E,O\). The Taylor coefficient bound \(2G_s e^{3kR}(8R)^j\) gives geometric error bounds for the required differentiated series at any \(t>8R\).

## An explicit count from one certified anchor

Let \(a=\max_{\overline D}y_z\), \(R_\perp=\max_{\overline D}\rho_y\), \(Q=\max(G_E,G_O)\), and \(G_*=(4\pi)^{-1}\|\partial_\nu(E+iO)\|_{L^1}\). Suppose only tips of height \(t\ge a+\delta\) are under consideration, with \(\delta>0\). Any such matching tip is at most \(a+G_*\). The physical traveling incident wave has modulus one and the scattered layer at a real axial point \(t>a\) is bounded by \(G_* /(t-a)\).

Choose a certified anchor \(T>a+\max(\delta,G_*)\) with \(|W_m(T)|\ge\eta>0\). Define
\[
D_T=T-a-\delta/2,\qquad \epsilon=\delta/4,\qquad
C=\big(1+4Qe^{kR_\perp}/\delta\big)e^{k(D_T+\epsilon)}.
\]
The complex axis root with positive real part gives, on \(\Re Z>a\),
\[
 |e^{-ikZ}s^{\mathrm{sc}}(Z)|\le
 G_s e^{kR_\perp}/(\Re Z-a).
\]
Indeed the source distance root differs from \(Z-y_z\) by at most \(\rho_y\), and its modulus is at least \(\Re Z-y_z\). The Schwarz-reflected scattered term has the same bound after replacing \(e^{-ikZ}\) by \(e^{ikZ}\). Therefore each analytically continued quadrature has modulus at most \(C\) on \(|Z-T|\le D_T+\epsilon\), where \(\Re Z\ge a+\delta/4\). Cauchy's formula on disks of radius \(\epsilon\) inside this larger disk bounds each derivative of order \(j\) on \(|Z-T|\le D_T\) by \(C j!\epsilon^{-j}\). The Wronskian determinant there satisfies
\[
 |W_m(Z)|\le M_m=m!\,C^m\epsilon^{-m(m-1)/2}\prod_{j=0}^{m-1}j!.
\]

Each candidate tip corresponds to a zero in the normalized disk coordinate \((Z-T)/D_T\) of modulus at most \(1-\delta/(2D_T)\), since \(a+\delta\le t<T\). Divide the determinant on this disk by the finite Blaschke product for any chosen finite subset of tips, counted with minimum multiplicity \(m(m+1)/2\). The quotient has modulus at most \(M_m\) by the unit-modulus boundary factors and maximum principle. Evaluating the quotient at the center gives
\[
 \#\{ \text{compatible tip heights }t\ge a+\delta\}
 \ \le\
 \frac{\log(M_m/\eta)}
 {\tfrac12m(m+1)\log\big(D_T/(D_T-\delta/2)\big)}.
\]
The number counts distinct heights. Each can support at most one connected smooth matching wall with an accessible upper pole by the [axial-germ reconstruction theorem](axial-tip-reconstruction.md#finite-comparison-reduction-and-scope).

The constants need not improve the two-field bound on every geometry. A retained height still requires checking the full germ and global wall. An outer wall avoiding the axis need not supply a tip.
