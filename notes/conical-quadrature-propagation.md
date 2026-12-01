# Propagating a measured traveling quadrature into the common north cone

Consider the [axial star-shaped quartic comparison class](return-free-axial-cone.md). Fix \(c,k,h_0>0\) with \(\lambda_2(I)>k^2\). Each candidate is strictly inside the outer quartic, avoids the nonnegative axis, matches the fixed axial plane-wave datum, and has support margin at least \(h_0\) about some center. Put \(h_D=1+\sqrt{1+c}\), \(a=\sqrt{1+c}-1\), \(z_0=a/2\), \(\delta=a h_0/(8h_D)\) and \(V=B_\delta(z_0e_3)\). Let \(G>0\) bound the candidate's physical total Neumann \(L^1\) mass; one choice is \(8\pi h_D^3(1+4kh_D)/h_0^2\). The full cone of half-angle \(\theta=\arctan(h_0/h_D)\) about the positive axis misses every closed candidate, and \(V\) is in its north chamber. Write \(U\) for its physical total.

For every complex unit phase \(\xi\), put \(v=\operatorname{Re}(\xi U)\). Suppose there is an axial point \(y e_3\), \(z_0\le y\le Y\), at which \(|v(y e_3)|\ge m>0\), with \(Y,m\) independent of phase and candidate. The point itself can depend on the phase. Such a witness always exists. For instance take \(Z=h_D+z_0+G/\pi\), \(Y=Z+2\pi/k\). On the real axis above \(Z\) the distance to the sources is at least \(G/\pi\), so the absolute scattered field is at most \(1/4\) by its outgoing single layer. Choose \(y\in[Z,Y]\) with real incident quadrature one, giving \(m=3/4\). A verified pair of exterior field values with independent phases can furnish much smaller \(Y\).

## A lower bound from the actual scattered field

Set
\[
 \alpha=\sin\theta/8,\quad q=(1+2\alpha)/(1+\alpha),\quad
 R_0=\alpha z_0,\quad R_*=\alpha Y,\quad
 N=\left\lceil\frac{\log(Y/z_0)}{\log q}\right\rceil,\quad
 M=1+\frac{G}{2\pi z_0\sin\theta},\quad D_0=16M e^{4kR_*}.
\]
At axial height \(z\ge z_0\), the distance to the complement of the open north cone is \(z\sin\theta\). The three-dimensional ball of radius \(4\alpha z\) there stays at distance at least \(z\sin\theta/2\) from the candidate, giving \(|U|\le M\) on it. This estimates the *total* of the original plane-wave experiment by the physical single layer at real points.

Use the four-dimensional harmonic function \(w(x,t)=e^{kt}v(x)\). Let \(H_r(z)\) be the square root of its mean square over the four-ball of radius \(r\) centered at \((ze_3,0)\). For \(r=\alpha z\) and the heights used below,
\[
      |v(ze_3)|\le H_r(z),\qquad
      H_{2r}(z)^2\le H_r(z)H_{4r}(z),\qquad H_{4r}(z)\le M e^{4kR_*}.
\]
The first inequality is the harmonic mean-value property and Cauchy–Schwarz. To see the middle one, expand the harmonic function in homogeneous harmonic polynomials about the common center. On the unit sphere the different degrees are orthogonal by the spherical Laplacian eigenvalues; radial integration yields \(H_t^2=\sum_{j\ge0} b_j t^{2j}\), \(b_j\ge0\). The balls are strictly interior to the source-free region, so the expansion converges on a slightly larger ball. Cauchy–Schwarz at the geometric midpoint gives the inequality.

Starting at \(z_0\), multiply each height by \(q\) until the next would exceed \(y\), using \(y\) as the last center. There are at most \(N\) steps. For consecutive heights \(z\le z'\le qz\), put \(r=\alpha z,\ r'=\alpha z'\). Then \((z'-z)+r'\le 2r\), giving inclusion of the four-ball of radius \(r'\) at \(z'\) in that of radius \(2r\) at \(z\). Since \(r'\ge r\), the normalized mean-square roots give \(H_{2r}(z)\ge H_{r'}(z')/4\). Consequently \(H_r(z)\ge H_{r'}(z')^2/D_0\). Iterating from the exterior witness down to \(z_0\) gives
\[
                    H_{R_0}(z_0)\ge D_0\,(m/D_0)^{2^N}=:H_{\min}>0 .
\]
Here \(m\le M\) since the witness center is inside the cone. The number of steps grows logarithmically with \(Y/z_0\). At fixed aperture \(2^N\le 2(Y/z_0)^{\log 2/\log q}\).

Because \(R_0<\delta\), integrating \(e^{2kt}v(x)^2\) over the last four-ball and using its volume \(\pi^2R_0^4/2\) gives
\[
        \|v\|_{L^2(V)}^2\ge \frac{\pi^2 R_0^3}{4}e^{-2kR_0} H_{\min}^2.
\]
Choose a phase with \(\int_V v=0\); the same phase works for all matching candidates as their fields agree throughout the cone. With \(|v|\le M\) also on \(V\), the two signed \(L^1\) masses each equal \(\|v\|_1/2\ge\|v\|_2^2/(2M)\). For the bound on the larger ball \(V\), use \(\delta/(z_0\sin\theta)=1/(4\cos\theta)\le\sqrt2/4\) since \(h_0\le h_D\). Thus
\[
  \min(\|v_+\|_{L^2(V)},\|v_-\|_{L^2(V)})
       \ \ge\ \frac{\pi^2 R_0^3 e^{-2kR_0} H_{\min}^2}{8M\sqrt{|V|}}>0 .
\]
This replaces the unknown amplitude in the [return-trace estimate](return-boundary-trace.md) by a quantity determined by the prescribed experiment, the test solid and the support margin. The geometric chain also works for any straight source-free cone with a known pressure bound and a phase witness on its real axis, without using the quartic meridian identities in the propagation itself.

The independent native review verified the universal tail witness, the four-dimensional ball-chain estimate, and the two signed norms on the common observation ball. [Danus receipt](../experiments/danus/signed-runs/conical-quadrature-propagation/receipt.json)

The [Lean estimates](../InverseScattering/HarmonicBallChain.lean) include the power-series three-radius inequality and finite-chain iteration.
