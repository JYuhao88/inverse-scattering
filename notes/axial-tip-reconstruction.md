# Reconstructing a prescribed-height nodal tip from one axial germ

Fix \(k>0\), a bounded smooth obstacle \(D\) with connected exterior and rotational symmetry about the \(z\)-axis, and incidence \(e^{ikz}\). Write \(u_D\) for its total field and \(f(z)=u_D(0,z)\) wherever the axis lies in the exterior. Any strictly enclosing smooth axisymmetric obstacle with the same far field has a wall on which \(u_D=0\), by Rellich, continuation in the outer exterior, and continuity. The following test needs only one axial germ of this unchanged physical field. Its finite-clearance count applies to all strictly enclosing convex bodies of revolution, without an equatorial mirror or a hypothesis on shell multiplicities.

## Exact local test at a real axis point

Let \(b\) be in the exterior of \(\overline D\) on the axis. By interior analyticity and rotational invariance, \(u_D(\rho,b+t)=U(s,t)\) for \(s=\rho^2\), with \(U\) holomorphic near \((0,0)\). The axis determines its Taylor series:
\[
 U(s,t)=\sum_{n\ge0}s^n g_n(t),\qquad
 g_n(t)=\frac{(-1)^n}{4^n(n!)^2}(\partial_t^2+k^2)^n f(b+t).
 \tag{1}
\]
This follows from \(4(sU_{ss}+U_s)+U_{tt}+k^2U=0\). Every nonzero rotationally invariant analytic Helmholtz germ is nonzero on the axis as a germ, by the same recurrence. A smooth invariant surface through the axis is a graph \(t=s h(s)\), with \(h\) continuous down to \(s=0\): its normal is axial, and the graph has vanishing horizontal first derivative and a rotationally invariant horizontal Hessian. If the point is a zero, let \(m\) be the order of \(f\) at \(b\). [Axis-data determination and physical continuation](axial-transform.md)

By (1), the coefficient of \(s^nt^j\) is zero for \(2n+j<m\). Thus after substituting \(t=sH\), the first possible power of \(s\) is \(r\) for \(m=2r\), attained only at \((n,j)=(r,0)\), and \(r+1\) for \(m=2r+1\), attained only at \((r,1),(r+1,0)\). In the even case the leading constant is nonzero and independent of \(H\), so there is no smooth nodal wall tip. In the odd case the holomorphic function
\[
 V(s,H)=s^{-r-1}U(s,sH)
\]
extends across \(s=0\) for \(H\) near any fixed finite value, and there has value
\[
 V(0,H)=\frac{(-1)^r}{4^r(r!)^2}
 \left(f^{(m)}(b)H-\frac{f^{(m+1)}(b)}{4(r+1)^2}\right).
 \tag{2}
\]
The constant term is affine with nonzero slope. The implicit function theorem therefore gives one holomorphic solution \(H=h_b(s)\), with
\[
 h_b(0)=\frac{f^{(m+1)}(b)}{4(r+1)^2 f^{(m)}(b)}.
 \tag{3}
\]
Any smooth real nodal tip must use this graph, including at multiple axial zeros. Indeed its continuous \(h(s)\) must converge to (3) and satisfy \(V(s,h(s))=0\) in the uniqueness neighborhood of the implicit function. Conversely this complex graph gives a smooth real nodal germ exactly when \(h_b^\#=h_b\), where \(h_b^\#(s)=\overline{h_b(\bar s)}\). The realness condition is equivalent to all the Taylor coefficients being real. An upper tip of positive curvature also requires \(h_b(0)<0\). The Taylor coefficients of \(h_b\) are recovered recursively from (1) and (2), with the same nonzero coefficient \(V_H(0,h_b(0))\) at each step. This extends the [first-order pole test](equatorial-tests.md#a-separate-pole-test) into a unique germ and an exact all-orders compatibility test.

One may instead compare real Helmholtz germs. For fixed axial traveling incidence, \(\operatorname{Re}u_D\) and \(\operatorname{Im}u_D\) are real-linearly independent in the exterior: continuation of a constant real relation to the positive axial tail and the two free incident phases \(1\) and \(i\) makes both coefficients zero. Their axis germs are then independent by (1). A constant phase normalizes \(f^{(m)}(b)\) to be positive real; the imaginary axial profile has finite order \(n>m\). A common smooth nodal tip requires both \(m,n\) odd and the two reconstructed real graphs equal. In particular an even \(n\), unequal values of (3), or any unequal higher graph coefficient rejects the tip. Equivalently the holomorphic axial Wronskian
\[
 \mathcal W(z)= f^\#(z) f'(z)- f(z)(f^\#)'(z)
\]
has order \(m+n-1\ge3\) at every smooth nodal tip, and its leading coefficient is nonzero because the two phase pivots have distinct orders. A matching mirror-symmetric pair also obeys the stronger four-field jet tests in the [equatorial analysis](equatorial-tests.md#a-six-derivative-test-and-an-order-ten-wronskian).

## Quantitative count above the inner axial support

Write
\[
 a=\max_{\overline D}y_z,\qquad R=\max_{\overline D}\rho_y,\qquad
 G=\frac1{4\pi}\int_{\partial D}|\partial_\nu u_D|\,dS .
\]
Here \(G>0\) since the physical layer formula with zero density would leave the incident plane wave on the wall. If \(Z\) is in \(\operatorname{Re}Z>a\), write \(w=Z-y_z\) and take the square root \(r_y=\sqrt{w^2+\rho_y^2}\) with positive real part. This root is holomorphic there, since \(w^2+\rho_y^2\) never meets the nonpositive real axis there. Its imaginary part has the sign of \(\operatorname{Im}w\), by \(2\operatorname{Re}r_y\operatorname{Im}r_y=2\operatorname{Re}w\operatorname{Im}w\). Hence
\[
 |r_y-w|\le \rho_y,\qquad |r_y|\ge \operatorname{Re}w.
 \tag{4}
\]
For the first inequality compare \(|r_y-w|\le |r_y+w|\) by the nonnegative real Hermitian pairing, and multiply using \((r_y-w)(r_y+w)=\rho_y^2\). For the second use \(|r_y|^2=|w-i\rho_y|\,|w+i\rho_y|\). The direct physical layer for the demodulated axial total \(F(Z)=e^{-ikZ}f(Z)\) consequently gives
\[
 |F(Z)-1|\le\frac{G e^{kR}}{\operatorname{Re}Z-a},
 \qquad |F(t)-1|\le\frac{G}{t-a}\quad(t>a,\ t\text{ real}).
 \tag{5}
\]
The exponential loss in the first bound is independent of the imaginary height. [Physical axial layer](axial-transform.md#the-axis-germ-and-its-domain-of-continuation)

Fix \(\delta>0\). All real axial zeros at distance at least \(\delta\) above the inner support are in \([a+\delta,a+G]\). Put \(L=a+\delta+2G\), and take the half-plane boundary \(c=a+\delta/2\). The Möbius map \((Z-L)/(Z+L-2c)\) takes this half-plane to the disk and \(L\) to zero. Each real candidate maps into modulus at most \(\theta=2G/(2G+\delta)<1\). The transformed function is bounded by \(M=1+2Ge^{kR}/\delta\), and its value at zero has modulus at least \(1/2\). Divide by a finite Blaschke product for the candidate zeros, including their multiplicity. The quotient is holomorphic and bounded by \(M\), by the maximum principle on disks tending to the unit disk and unit boundary moduli of the factors. Evaluating at zero gives the explicit bound
\[
 \sum_{\substack{t\ge a+\delta\\ f(t)=0}}\operatorname{ord}_t(f)
 \le \frac{\log(2M)}{\log(1+\delta/(2G))}.
 \tag{6}
\]
This controls every finite selection and hence the full set. One can use any certified upper bound for \(G,R\) in the right side. A simple axial zero contributes one unit in (6).

There is an independent bound using the three-unit cost of \(\mathcal W\). Set \(E=G e^{kR}\), \(M_1=1+4E/\delta\), \(M_{\mathcal W}=(2k+8/\delta)M_1^2\), and now take
\[
 L=a+\delta+\max(4G,\,4\sqrt{E/k}).
\]
The entire exponential factors cancel from the Wronskian:
\[
 \mathcal W=2ik F^\# F+F^\# F'-F(F^\#)' .
\]
On \(\operatorname{Re}Z>c\), (5) and Cauchy on radius \(\delta/4\) give \(|\mathcal W|\le M_{\mathcal W}\). At \(L\), \(|F(L)|\in[3/4,5/4]\) by (5), and Cauchy for \(F-1\) on radius \((L-a)/2\) gives \(|F'(L)|\le4E/(L-a)^2\). Thus \(|\mathcal W(L)|\ge 2k(3/4)^2-10E/(L-a)^2\ge k/2\). The same disk argument bounds the number \(N_\delta\) of heights of compatible smooth tips by
\[
 N_\delta\le
 \frac{\log(2M_{\mathcal W}/k)}
 {3\log((L-a)/(L-a-\delta))}.
 \tag{7}
\]
The two budgets and all local phase filters can be used independently.

## Finite comparison reduction and scope

For a smooth strictly convex body of revolution the upper support point is unique and lies on the axis. Strict enclosure places its height strictly above \(a\). The same holds for a smooth axisymmetric convex comparison with a unique highest support point. Every such matched wall determines a surviving height and its unique local germ. Two connected smooth candidates of the same height share the reconstructed wall germ, with the same exterior side and a common upper ray. The [accessible-germ rigidity theorem](single-wave-finite-fiber.md) makes the candidates identical. In particular (6) and (7) count comparison bodies whose upper support exceeds \(a\) by at least \(\delta\).

The real roots above \(a\) are finite even without uniform positive clearance. If \((0,a)\notin\overline D\), the axial germ extends to a neighborhood of that point and cannot have accumulating zeros. Otherwise \((0,a)\) is a smooth highest boundary point and the outward normal of the obstacle is the positive axial direction. Apply the boundary expansion theorem to the harmonic lift \(e^{kb_1}\operatorname{Re}u_D(x)\) with auxiliary variable \(b_1\). It gives finite spatial vanishing order and a nonzero homogeneous harmonic leading polynomial, independent of \(b_1\) by scaling the factor \(e^{kb_1}\). Rotational symmetry forces a zonal harmonic leading polynomial. Its value on the positive axis is nonzero. Thus the real quadrature of \(f\) is nonzero for all real \(t>a\) sufficiently close to \(a\). Interior analyticity and (5) now exclude all other accumulation. [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

The germ test does not ensure that a surviving graph extends to a closed enclosing wall. An axially avoiding outer wall, such as a torus, supplies no upper-axis tip for this procedure. The proof uses neither a complex meridian continuation through off-axis folds nor a lower bound from eigenvalue multiplicities. Lean checks the [first weighted Taylor indices, exact affine odd-order boundary coefficient, right-half-plane kernel bounds, and disk-node estimate](../InverseScattering/AxialTipJets.lean). The [finite Blaschke estimate](../InverseScattering/StripSampleBudget.lean) covers distinct nodes. The physical analytic reconstruction, implicit function theorem application and boundary expansion are used in the argument above.
