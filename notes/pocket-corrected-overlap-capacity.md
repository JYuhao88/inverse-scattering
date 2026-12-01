# An overlap-capacity test with bounded common-exterior pockets

Let \(D_1,D_2\) be distinct bounded smooth connected sound-soft solids in \(\mathbb R^3\) with connected exteriors \(X_i=\mathbb R^3\setminus\overline D_i\). Suppose their physical full complex far fields agree for \(p=e^{ikd\cdot x}\), where \(k>0\), \(|d|=1\). Write \(G\) for the unbounded component of \(X_1\cap X_2\), \(P=(X_1\cap X_2)\setminus G\) for the open union of bounded common-exterior components, and
\[
 K=(\overline D_1\cap\overline D_2)\cup\overline P,\qquad
 c=\operatorname{cap}(K),\qquad \beta=kc .
\]
Capacity is normalized by \(\operatorname{cap}(\overline B_a)=a\). The physical fields \(u_1,u_2\) agree on \(G\) by Rellich and continuation. In the pockets define the mixed energy
\[
 E_P=\left(2\operatorname{Re}
       \int_P(\nabla u_1\cdot\nabla\overline{u_2}
                   -k^2 u_1\overline{u_2})\,dx\right)_+ .
\]
Put \(Q=\mathbb R^3\setminus G\). For either \(i\), let \(W\) be any nonempty component of \(\operatorname{int}Q\setminus\overline D_i\), and define \(R_W\) by \(|W|=4\pi R_W^3/3\). At least one such component exists for a distinct pair. If \(\beta\le 1/4\), a necessary condition for equality is
\[
 \boxed{\quad
 \frac{\|u_{3-i}\|_{L^2(W\cap P)}}{\sqrt{|W|}}
 +\frac{a_h(\beta)}{R_W}
       \sqrt{\frac{3c E_P}{4\pi(1-\theta_h(\beta))}}
   >\frac1{500},\qquad h=\frac14 .
 \quad}                                                     \tag{1}
\]
Here
\[
 a_h(\beta)=\sqrt{\frac{-\log h}{1-h}}+\frac{1}{\sqrt{1-h}}
                 +\frac{\beta}{\sqrt{3h}},\qquad
 \theta_h(\beta)=\frac{\beta}{1-h}+
         \left(\frac1{4h}+\frac1{\sqrt{3h(1-h)}}\right)\beta^2 .
\]
The pocket terms use the two actual fields on their respective exteriors. The test does not infer their agreement in a bounded pocket. With \(P=\varnothing\), it reduces to the [actual overlap-capacity obstruction](matched-intersection-capacity.md).

## A continuous glue and its exact energy defect

Let \(\widetilde u_i\) denote zero extension across \(\overline D_i\), and let \(u_G\) be the common field on \(G\) extended by zero off \(G\). Form the global field \(U=\widetilde u_1+\widetilde u_2-u_G\). It equals the common physical field on \(G\) and the only exterior field wherever just one is defined, apart from the walls which have zero volume. It equals \(u_1+u_2\) on \(P\) and is zero in the interior of the overlap.

In particular \(U\) is locally Lipschitz, and \(q=(\Delta+k^2)U\) is a finite complex measure, dominated in total variation by a fixed multiple of the sum of the two smooth wall area measures. To see this for the possibly irregular \(G\), first note that \(\partial G\subset\partial D_1\cup\partial D_2\). Outside the walls, a small ball is either inside one obstacle or in a single component of the common exterior. The indicator of \(G\) has distributional derivative dominated by a constant times these wall measures. One direct proof multiplies it by smooth cutoffs vanishing within distance \(\epsilon\) of each wall and equal to one beyond \(2\epsilon\). The products are locally smooth because the indicator is locally constant off the walls, and their gradients are bounded by \(C/\epsilon\) on the two wall tubes. The tubular-coordinate integral estimate for each smooth wall and passage to the distributional limit give the claimed domination. The derivative is supported on \(\partial G\). The common field is continuous to \(\partial G\) and zero there, by agreement on \(G\) and the original Dirichlet trace on whichever wall is reached. Apply the product rule for the indicator of \(G\) and a locally smooth extension of \(u_1\) through its own wall. The value term kills the boundary measure in the first derivative, leaving a locally bounded gradient and a measure in the Laplacian. The same argument for each \(\widetilde u_i\) proves the assertion for \(U\). Outside \(K\), locally \(U\) equals an actual Helmholtz field: there is at least one exterior \(X_i\) present, and nearby common exterior points belong to \(G\), because \(\overline P\) is excluded. Hence \(q\) is supported on \(K\).

With \(\Phi_k(x)=e^{ik|x|}/(4\pi|x|)\), finite wall area bounds \(|q|(B_r(x))=O(r^2)\) for small \(r\) and all \(x\). Thus \(\Phi_k*q\) is continuous and the source has finite absolute Newtonian energy, by summing dyadic near-source integrals. Whole-space outgoing uniqueness gives
\[
 U=p-\Phi_k*q ,
\]
since \((\Delta+k^2)\Phi_k=-\delta_0\) and \(U-p\) is outgoing outside a ball.

Let \(B_R\) enclose the solids and pockets. Write
\[
 {\cal B}_S(f,g)=\int_S(\nabla f\cdot\nabla\bar g-k^2f\bar g)\,dx .
\]
The diagonal quadratic forms on \(B_R\) for \(\widetilde u_1,\widetilde u_2,u_G\) all equal the common outer-sphere flux \(J=\int_{\partial B_R}\partial_r u_1\,\overline{u_1}\). For \(u_G\) this uses the weak Green identity on \(G\), tested by its field after subtracting a smooth lift of its outer-sphere values. The remaining zero-trace test belongs to \(H^1_0(G\cap B_R)\): real value truncations have compact interior support and converge in \(H^1\), since the test is continuous to zero on the boundary and has bounded gradient. The same argument establishes the usual Green calculation on the other two exteriors. Also \({\cal B}_{B_R}(\widetilde u_i,u_G)=J\), while \({\cal B}_{B_R}(\widetilde u_1,\widetilde u_2)=J+{\cal B}_P(u_1,u_2)\). Consequently
\[
 {\cal B}_{B_R}(U,U)=J+2\operatorname{Re}{\cal B}_P(u_1,u_2),
 \qquad
 \operatorname{Re}\int\bar U\,dq=-2\operatorname{Re}{\cal B}_P(u_1,u_2).
                                                               \tag{2}
\]
The last identity is distributional integration by parts with outer flux \(J\). Pairing with \(U\) is valid by local mollification, which converges uniformly and in \(H^1\) on compacts for this locally Lipschitz field. Equation (2) is the actual correction to the vanishing support trace used for connected full common exteriors.

## The capacity and pocket budget

Put \(N=\|\nabla(\Phi_0*q)\|_2\), where \(\Phi_0(x)=1/(4\pi|x|)\), and \(b_h=1/(1-h)+\beta^2/(3h)\). Apply the [weighted kernel estimates](weighted-capacity-one-fifth.md#the-two-weighted-layer-estimates) using smooth neighborhoods of \(K\) with capacities converging to \(c\), then pass to the limit. These estimates require a compactly supported source of finite absolute Newtonian energy and a capacity cutoff that equals one near its support. They apply to arbitrary bounded measurable observation regions in the layer estimate because its Schur and Minkowski bounds use only the observation volume. Coercivity of the layer and (2) give
\[
 (1-\theta_h)N^2
   \ \le\ \operatorname{Re}\int(\Phi_k*q)\,d\bar q
   \ \le\ \sqrt{4\pi c b_h}\,N+E_P .
\]
For the plane-wave pairing on the right, insert the capacity cutoff and use the Coulomb energy pairing against its product with \(p\). The linear cross terms vanish in the squared gradient norm because the cutoff is real. We obtain
\[
 N\le \frac{\sqrt{4\pi c b_h}}{1-\theta_h}
           +\sqrt{\frac{E_P}{1-\theta_h}},
 \qquad
 \|U-p\|_{L^2(W)}\le a_h(\beta)N\sqrt{cR_W}.
                                                               \tag{3}
\]
The estimates hold at \(\beta=1/4\) by continuity from smooth neighborhoods in the range where \(1-\theta_h>0\) and the kernel bounds hold. If \(c=0\), interpret (3) by this same limit.

The actual \(i\)-th field on \(W\) has zero boundary values, inherited from \(\partial D_i\) and \(\partial G\). The same real truncation argument gives zero Sobolev trace. Its real quadratures are independent by continuation in \(X_i\) and the traveling incident phases at infinity. Hence \(|W|\ge2|B_{\pi/k}|\), and
\[
 \frac1{\sqrt2}
 <\frac{\|u_i-p\|_{L^2(W)}}{\sqrt{|W|}}
 \le \frac{\|U-p\|_{L^2(W)}+\|u_{3-i}\|_{L^2(W\cap P)}}{\sqrt{|W|}} .
\]
Here the strict first inequality is the [traveling chamber mass estimate](traveling-chamber-scattered-mass.md#half-a-chamber-volume-in-scattered-mass). The second uses the actual correction \(U-u_i=u_{3-i}\) on \(W\cap P\) and zero elsewhere in \(W\), apart from null wall sets. If necessary, \(W\) exists because one of the distinct regular open solids has an interior point outside the closure of the other. Such points lie off the unbounded common exterior.

Since \(kR_W\ge2^{1/3}\pi\), the normalized contribution of the first term in the bound for \(N\) in (3) is at most
\[
 \frac{a_h(\beta)\sqrt{3b_h}\,\beta}
      {(1-\theta_h)2^{1/3}\pi}
 <\frac{141}{200}
 \quad (0\le\beta\le1/4,\ h=1/4).
\]
Indeed its square is at most \(15.46372224/(2\cdot15.578168)<(141/200)^2\) by the [rational constants in the capacity proof](weighted-capacity-one-fifth.md#checking-the-thresholds-against-a-physical-chamber). Since \(1/\sqrt2>707/1000\), the remaining two terms exceed \(1/500\), proving (1).

In particular, a small effective capacity can be used even with pockets if the two indicated physical errors are jointly small. A nonpositive mixed energy removes the energy term from (1), leaving a necessary lower bound on the pocket mass. If a discrepancy component misses \(P\), the same inequality forces positive mixed energy. The carrier includes the pocket closures, and an estimate from bare overlap capacity would require separate control of those closures and of the two pocket terms.

The [heat estimate on the discrepancy sets](arbitrary-pocket-capacity-gap.md) bounds both pocket terms without field measurements and gives a geometry-only exclusion at the threshold \(1/10\).
