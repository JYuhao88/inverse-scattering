# Connected analytic references with arbitrarily large capacity and diameter

Fix \(k>0\). For every \(M>0\) there is a bounded connected real-analytic sound-soft domain \(D\subset\mathbb R^3\) with connected exterior, \(k\operatorname{cap}(\overline D)>M\), and \(k\,\operatorname{diam}(D)>M\), such that **each single plane wave at \(k\) identifies \(D\) among all bounded smooth connected sound-soft competitors with connected exterior**. The family consists of many separated spherical lobes joined by thin straight necks. It is axisymmetric, and the illumination and the competitor can be arbitrary. Normalize capacity by \(\operatorname{cap}(\overline B_a)=a\).

## An exterior field test that confines the comparison

Let \(S=\{|x_3|<H\}\), where \(0<2kH<\pi\). Suppose \(\overline D\subset S\) and \(|s_D|<1\) on \(\mathbb R^3\setminus S\) for the given unit plane wave \(p\). Then \(u_D=p+s_D\ne0\) there. If an equal-data competitor \(C\) meets or extends across the upper bounding plane in its closure, take a point of maximum third coordinate on \(\overline C\). Its upwards ray, with the endpoint removed, lies in the unbounded common exterior. Rellich uniqueness and continuity force \(u_D=0\) at the endpoint. The minimum-coordinate argument works on the other side. Therefore \(\overline C\subset S\).

The filled union \(K\) of the two solids also lies in \(S\), because every point of either exterior half-space has an escape ray. If the solids differ, choose the reference of the pair for which the other protrudes. The [filled discrepancy chamber](traveling-chamber-scattered-mass.md#an-intrinsic-test-for-protruding-competitors) in \(S\) carries a nonzero total field \(U\in H_0^1(\Omega)\) with \(\|\nabla U\|_2^2=k^2\|U\|_2^2\). Zero extension and the interval Dirichlet inequality on each vertical line give \(\|\partial_3 U\|_2^2\ge(\pi/(2H))^2\|U\|_2^2\), a contradiction. Only the reference field was tested outside the slab. The classical spectral argument for an a priori common containing set is discussed by [Ikehata](https://arxiv.org/abs/1912.05139).

## Uniform scattering away from a row of balls

Take, for example, \(H=\pi/(4k)\). Place \(N\ge2\) disjoint radius-\(a\) balls centered at \(z_j=jL e_1\), \(1\le j\le N\). First consider their disconnected union \(B\). On the unit sphere, the single-layer trace with kernel \(\exp(i\kappa r)/(4\pi r)\) maps \(L^2\) to \(H^1\). At \(\kappa=0\) its harmonic eigenvalues are \(1/(2l+1)\), so it is an isomorphism. The trace perturbation tends to zero in this operator norm as \(\kappa\to0\): its kernel difference is \(O(\kappa)\) and its angular gradient is \(O(\kappa^2)\) by the radial integral formula. Thus the inverse norm stays bounded for small positive \(ka\). [Static spherical single layer](capacity-obstruction.md#the-necessary-capacity-inequality)

Let \(q_j(\omega)=a\,\partial_\nu u_B(z_j+a\omega)\) denote the scaled physical charges. The equations for their traces have these diagonal blocks and off-diagonal kernels \(a\,\Phi_k(z_i-z_j+a(\omega-\omega'))\). For \(L>4a\) each off-diagonal operator from \(L^2\) to \(H^1\) has norm at most a universal constant times \(a/L+a^2(k/L+1/L^2)\), by bounding its kernel and first observation derivative on the fixed spheres. The data \(p(z_i+a\omega)\) have uniformly bounded \(H^1\) norm for small \(ka\), independently of \(d\) and the translations. On the maximum over the \(N\) component norms the off-diagonal perturbation becomes as small as desired by increasing \(L\) for fixed \(N,a,k\). Neumann inversion then gives a uniform component bound, so the unscaled charge on each physical sphere has total variation at most \(C a\). Here \(C\) can be fixed before \(a,N,L\) after imposing small \(ka\) and the indicated row-sum bound.

At any point outside \(S\) the distance to every center is at least \(H\). At most one center can be closer than \(L/2\). The physical outgoing layer representation therefore gives
\[
 \sup_{|x_3|\ge H}|s_B(x)|
 \le \frac{Ca}{4\pi(H-a)}+\frac{NCa}{4\pi(L/2-a)} < 1/2 .
 \tag{1}
\]
First choose \(a\) small compared to \(H\), then choose \(N\) as large as needed, finally increase \(L\). The choices work for every \(d\).

Give each sphere its normalized uniform probability and average those \(N\) measures. Its Newtonian energy for \(1/r\) is at most \(1/(Na)+1/(L-2a)\) by the spherical self energy and the minimal mutual distance. When \(L-2a\ge Na\), the variational probability characterization gives \(\operatorname{cap}(\overline B)\ge Na/2\). In particular we can arrange \(kNa/2>M\).

## Connecting the balls without losing the exterior field bound

Fix such \(a,N,L\). Let \(K_0=\overline B\cup[z_1,z_N]\). There are connected smooth, even analytic, domains \(D_\epsilon\) containing \(K_0\) and eventually lying in every neighborhood of \(K_0\). Here is an explicit choice. Use \(t=x_1\), \(r^2=x_2^2+x_3^2\), ball profiles \(p_j(t)=a^2-(t-jL)^2\), and
\[
 p_0(t)=\epsilon^2(1-(t-t_*)^2/b_*^2),
 \qquad t_*=(N+1)L/2,\quad b_*=(N-1)L/2+a/2 .
\]
With \(\tau=\epsilon^4\) in fixed Euclidean coordinates, define
\[
 m_\epsilon(t)=\tau\log\Big(\sum_{j=0}^N e^{p_j(t)/\tau}\Big),
 \qquad D_\epsilon=\{r^2<m_\epsilon(t)\}.
\]
The maximum is strictly below \(m_\epsilon\) and the excess is at most \(\tau\log(N+1)\). The connector stays positive between the extreme centers, and both end balls extend past its ends. To the left of the first center every profile is strictly increasing, and to the right of the last center every profile is strictly decreasing. The two zeroes of \(m_\epsilon\) are simple. This gives a bounded connected solid with smooth analytic wall and connected exterior, since each exterior point can move radially out in its slice and then to infinity. The maximum bound gives eventual containment in any neighborhood of \(K_0\): the transverse excess away from balls is \(O(\epsilon)\), and beyond any fixed axial overshoot of the two end balls all profiles are negative by at least a fixed multiple of \(\epsilon^2\) for small \(\epsilon\). In particular \(\overline D_\epsilon\subset S\) eventually, and capacity monotonicity gives \(\operatorname{cap}(\overline D_\epsilon)\ge Na/2\).

For completeness, the fields for these connected domains converge to the field for \(B\) uniformly on the **entire complement of \(S\)**. Work first on a fixed large ball \(T\) containing \(K_0\) and all small-\(\epsilon\) solids in its interior. In \(T\) the zero-extended total field satisfies the variational Helmholtz equation on the subspace of \(H^1(T)\) vanishing a.e. on \(D_\epsilon\), with the free outgoing spherical Dirichlet-to-Neumann operator on \(\partial T\). The right side is the fixed boundary functional of \(p\), uniformly bounded for all \(d\). The form has the Gårding estimate \(\|v\|_{H^1}^2\le\operatorname{Re}B(v,v)+(2+k^2)\|v\|_2^2\) in the usual unweighted norm, since the real part of the outgoing DtN quadratic form is nonpositive. [Spherical DtN sign, Theorem 3.4](https://arxiv.org/abs/2503.18837)

Tests vanishing on the balls can be approximated in \(H^1(T)\) by smooth tests vanishing on a neighborhood of their closures, leaving outer sphere traces free. This follows from density with homogeneous trace on the smooth interior walls, using a partition near those walls. Next cut out the axial segment, which has zero Newtonian capacity in three dimensions: use a logarithmic transverse cutoff equal to one near the segment, with compact axial support and \(H^1\) norm tending to zero. Multiplying the smooth tests by one minus this cutoff costs arbitrarily little in \(H^1\), and the resulting tests are zero on a neighborhood of \(K_0\). Each fixed such test is admissible for all small \(\epsilon\).

If the total-field \(H^1(T)\) norms were unbounded, normalize and extract a weak \(H^1\), strong \(L^2\) limit. It is zero on the balls, and the test approximation passes the homogeneous limit equation including the sphere DtN term. Outgoing Dirichlet uniqueness in the connected exterior of \(B\) gives zero. Testing the normalized equation on its solution and using the Gårding estimate now forces strong convergence to zero, contradicting normalization. For bounded solutions the same argument identifies each weak limit as the physical solution for \(B\), allowing \(d\) to vary along a convergent subsequence. Away from \(K_0\), interior elliptic estimates upgrade \(L^2\) convergence to local uniform convergence of the fields and their first derivatives. One can take \(T\) larger at will. On a sphere enclosing \(K_0\) the scattered Cauchy data thus converge uniformly. Its outgoing representation gives uniform convergence outside a larger sphere as well: the kernels and their source derivatives are bounded there by \(C/(1+|x|)\) for this fixed geometry and frequency. Within that larger ball the closed slab complement has positive distance from \(K_0\). Compactness of the direction sphere, and the same argument with varying incidence, give
\[
 \sup_{d\in S^2}\ \sup_{|x_3|\ge H}
 |s_{D_\epsilon}(x;d,k)-s_B(x;d,k)|\longrightarrow0 .
\]
The constants for this limit may depend on \(N,L\). One selects the neck width after selecting the balls and their spacing. Equation (1) now gives the strict exterior test for the connected domain at all directions. The size choices and the slab argument prove the assertion.

The test uses two opposing parallel support planes and a spectral gap in the intervening slab. Large-capacity references whose physical field has zeros beyond every such subcritical slab are outside this argument. The [capacity theorem](weighted-capacity-one-fifth.md) provides a separate test without geometric confinement.
