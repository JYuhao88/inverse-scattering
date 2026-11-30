# A monotone meridian can approach the axis at any rate

Consider the [axial sound-soft problem](monotone-schwarz-meridians.md) with a common axis and equatorial symmetry plane. Suppose each outermost equatorial wall germ continues as a regular graph \(y=\sigma(x)>0\) with \(\sigma'<0\), \(x+\sigma(x)>0\), whose height tends to infinity at its lower endpoint. That endpoint may be any finite real number or \(-\infty\).

**One axial plane wave at any prescribed \(k>0\) determines the equatorial wall germ within this class. It determines the whole body if its wall is connected and real analytic throughout.** In particular, two strictly nested walls in the class cannot have matching physical outer normal derivatives, even if both shell parity eigenspaces have dimension at least two. The measurements here are full complex far fields. The proof also handles bodies whose real walls cross. The hypotheses require a single monotone analytic continuation from each physical equator. A general smooth axisymmetric wall need not supply it.

The [finite-endpoint proof](monotone-schwarz-meridians.md) treats finite endpoints and common equators. The [logarithmic comparison](critical-schwarz-tail.md#vertical-lines-that-separate-the-two-wall-heights) handles an unbounded continued radius or one with positive finite limsup. Below we close the remaining case, in which the inner continued radius tends to zero. No rate is imposed.

## Uniform data for restarting a narrow strip

Use \(s=x_0-x\), \(r=x_0+y-s=2\rho\), \(m(s)=\sigma(x_0-s)\), and \(r_m(s)=x_0+m(s)-s\). The inner branch is the one with the smaller equatorial radius. Its relevant tail has \(s\ge0\), \(m\) increasing, \(0<r_m(s)\to0\). Write \(U\) for the real part of the gauged physical total field and \(D=\partial_y U\). On \(y\ge m(s)\),
\[
 U_{sy}=V U,\qquad V=\lambda^2+1/(4r^2),\qquad U(s,m(s))=0,\qquad \lambda=k/2 .
\]
Both branches carry zeros of the same continued field under a far-field match. A distinct wider branch cannot meet the inner branch at any finite point by the characteristic tangent test. A wider branch with a finite endpoint is already excluded by divergence on bounded horizontal intervals. Thus a putative match in the outstanding case gives a second zero **strictly above** \(m(s)\) on every sufficiently late vertical section. [Physical continuation and endpoint comparisons](unbounded-schwarz-tail.md#comparing-the-two-wall-traces)

Set \(T=s+y\) and \(E(T)=e^{\lambda T}/(1+T)\). Fix \(R_0>0\) small enough that \(1/(4R_0)\ge\max(1,\lambda)\). Increase \(S_0\) until \(E\) is positive and increasing at all heights used for \(s\ge S_0\). The [physical seed comparisons](critical-schwarz-tail.md) give constants \(K>0\), \(\delta_0>0\) with
\[
 \begin{aligned}
  D(s,y)&\ge \delta_0 E(T) && (r\ge R_0),\\
  D(s,y)&\ge -K E(T)/\sqrt r &&(0<r\le R_0)
 \end{aligned} \qquad (s\ge S_0,\quad y\ge m(s)).                 \tag{1}
\]
Indeed the logarithmic lower comparison dominates the negative radial solution uniformly on \(r\ge R_0\), and bounds \(D\) below by a positive multiple of \(e^{\lambda T}/\log(2+y)\). On the narrow strip, the negative radial comparison has \(J=\sqrt{(s+d)(s+d+r)}\) comparable to \(1+T\), and \(\sqrt r(1+1/r)\le(1+R_0)/\sqrt r\). Dropping its exponential decay factor gives the second inequality. The same \(K\) works on every smaller strip.

## Passing from a radius to its half

Put \(R_j=2^{-j}R_0\), \(a=e^{-\lambda R_0}/2\), and \(\delta_j=a^j\delta_0\). We will prove
\[
   D(s,y)\ge\delta_j E(s+y)\quad
     (s\ge S_j,\ y\ge m(s),\ r\ge R_j) .                           \tag{2}
\]
Assume (2). If \(r_m(s)\ge R_j\) for any \(s\ge S_j\), the entire vertical section has positive derivative. Starting at the inner zero, it cannot reach the claimed outer zero. Therefore a match forces \(r_m(s)<R_j\) at every \(s\ge S_j\). In particular the strip edge \(r=R_j\) is available as an incoming characteristic datum throughout the next step.

Abbreviate \(R=R_j\), \(S=S_j\), \(N=1/(4R)\), and \(T_0=2S-x_0\). Restart the [derivative integral equation](critical-schwarz-tail.md#a-narrow-strip-for-a-collapsing-radius) inside \(m(s)\le y\le s-x_0+R\) at \(s=S\). At height \(y\) its incoming boundary is at \(s_b=\max(S,x_0+y-R)\). The integral operator is positive. Its iterates converge on compact substrips by the ordering of the horizontal integration variables and the positive minimum of \(r_m\) on each compact interval. The positive part of the incoming data produces at least \(D(s_b,y)\) whenever those data are positive. The negative part is confined to the initial vertical slice.

For an upper bound on this negative contribution use
\[
 Z(s,y)=C_j e^{-N(s+y)}\sqrt r,\qquad
 C_j=4K E(T_0+R)e^{N(T_0+R)}.
\]
It satisfies \(Z_{sy}=(N^2+1/(4r^2))Z\ge VZ\), with positive wall value. Its derivative is
\[
 Z_y=C_j e^{-NT}(1/2-Nr)/\sqrt r .
\]
On the initial slice \(T=T_0+r\le T_0+R\), \(1/2-Nr\ge1/4\). Hence \(Z_y\) dominates the negative data in (1). It also dominates the zero negative input at \(r=R\). Integrating the mixed inequality horizontally and using \(Z(l,y)\ge\int_{m(l)}^y Z_y(l,t)\,dt\) gives a supersolution of the positive derivative integral equation. Thus \(Z_y\) bounds the propagated negative contribution.

For \(s\ge S+R\), \(R/2\le r\le R\), the positive incoming boundary is at \(s_b=s+r-R\), with \(0\le s-s_b\le R\). The inductive edge value is at least \(\delta_j e^{-\lambda R_0}E(T)\), since \(E(s_b+y)/E(T)\ge e^{-\lambda R_0}\). In the same region \(T-(T_0+R)=2(s-S)+r-R\ge s-S\), so monotonicity of \(E\) gives
\[
 \frac{Z_y(s,y)}{E(T)}\le 2\sqrt2\,K R^{-1/2} e^{-(s-S)/(4R)} .
\]
Set
\[
 S_{j+1}=S_j+R_j\left[1+4\log^+\!
  \left(\frac{4\sqrt2 K e^{\lambda R_0}}{\delta_j\sqrt{R_j}}\right)\right],
 \qquad \log^+ t=\max(0,\log t).
\]
For \(s\ge S_{j+1}\) the negative contribution is at most half the positive lower bound. This proves (2) above \(R_j/2\) on the new strip. The previous bound already covers \(r\ge R_j\).

## A finite section with only one zero

The logarithm in the waiting time grows at most linearly in \(j\). Therefore \(S_{j+1}-S_j\le C(1+j)2^{-j}\), so all \(S_j\) lie below one finite \(S_*\). Under a match (2) would imply \(r_m(S_*)<R_j\) for every \(j\), contradicting strict positivity of this radius at the finite point \(S_*\). The argument uses only points with \(r>0\). [Summable restart times and radius contradiction in Lean](../InverseScattering/SchwarzStripExhaustion.lean)

For a concrete pair beyond every exponential lower bound, fix \(b=1/4\) and take solids with meridian
\[
 \rho^2 < b(A^2-z^2)e^{z^2/A^2},\qquad |z|<A,\qquad A=1,2 .
\]
The real squared radius decreases strictly away from the equator and has simple zeros at the two poles, so these are connected smooth analytic walls. Increasing \(A\) gives strictly nested homothetic solids. Along \(z=-iAt\) the continued radius is \(A f(t)\), where \(f(t)=\sqrt b\sqrt{1+t^2}e^{-t^2/2}\). Its derivative is \(-\sqrt b\, t^3e^{-t^2/2}/\sqrt{1+t^2}\), of modulus at most \(2\sqrt b/e<1\) for \(t\ge0\). Thus \(x=A(f(t)-t)\) decreases strictly and \(y=A(f(t)+t)\) increases strictly, with positive \(x+y\) at every finite point. At axial imaginary height \(\tau=At\) the radius is \(\sqrt b\sqrt{A^2+\tau^2}\,e^{-\tau^2/(2A^2)}\); it is strictly larger for the outer solid at every common \(\tau\). There is no intersection of these two continued real-parameter tails. Since \(s/\tau\to1\), both radii decay faster than every exponential in \(s\). The two obstacles have different axial far fields for every \(k>0\).

## A regular analytic wall where the graph stops

For example take \(\rho^2=(1-z^2)(1+z^4/4)\) for \(|z|\le1\). The meridian has regular axial poles. Its real squared radius has second derivative \(-2+3z^2-(15/2)z^4<0\), so the positive real radius is strictly concave. On \(z=-i\tau\), however, the continued radius is \(\rho(\tau)=\sqrt{(1+\tau^2)(1+\tau^4/4)}\sim\tau^3/2\). The coordinate \(x=\rho(\tau)-\tau\) starts with derivative \(-1\) and eventually increases. At the first point where \(x'=0\), the other coordinate \(y=\rho(\tau)+\tau\) has \(y'=2\). Thus the equatorial branch ceases to be a regular graph over \(x\) at finite height. Even strict convexity and global real analyticity do not guarantee the graph hypothesis. The [returning-fold proof](returning-schwarz-branches.md) detects this fold in the actual scattering data. It distinguishes [every pair of different scales of this example](folded-polynomial-meridian.md). The [fitted-pair argument](refined-goursat-certificate.md) instead uses a reachable finite complex intersection.
