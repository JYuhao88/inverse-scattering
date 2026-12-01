# A weighted reciprocal bound for the pointwise error of an outgoing trial

Let \(D\subset\mathbb R^3\) be smooth and strictly star-shaped about \(c\), with outward normal \(\nu\) and \(w(y)=(y-c)\cdot\nu(y)>0\) on \(\Gamma=\partial D\). Fix \(k>0\). Let \(I+T\) be a trial total field with the same incident plane wave \(I\) as the physical field \(u\), where \(T\) solves Helmholtz in the exterior and is outgoing. Write \(f=(I+T)|_\Gamma\) and \(e=u-(I+T)\). The result estimates the actual point error at any exterior \(x\). The trial coefficients need no special normalization.

## Weighted reciprocity and a scalar point-source bound

Use \(\Phi_x(y)=e^{ik|x-y|}/(4\pi|x-y|)\). Let \(v_x\) be the outgoing scattered correction for this incident source, with exterior Dirichlet value \(-\Phi_x\). Put \(G_x=\Phi_x+v_x\) and \(q_x=\partial_\nu G_x|_\Gamma\). The bilinear Green identity for \(e,G_x\), with the outgoing terms at infinity cancelling and \((\Delta+k^2)G_x=-\delta_x\), gives
\[
 e(x)=-\int_\Gamma f(y)q_x(y)\,dS_y,\qquad
 |e(x)|\le \|f/\sqrt w\|_2\,\|\sqrt w\,q_x\|_2.                 \tag{1}
\]
The normal of the truncated exterior on \(\Gamma\) is \(-\nu\). In particular the sign in (1) uses \(e|_\Gamma=-f\).

The outgoing free single layer of \(q_x\) equals \(\Phi_x\) in \(D\) and \(-v_x\) in the exterior. Indeed these pieces have equal boundary values, their inside-minus-outside normal jump is \(q_x\), and the pasted field is outgoing. Free-space uniqueness identifies it with the layer. Apply the two-sided Morawetz–Ludwig identity to this layer with center \(c\). The boundary sum is
\[
 2\operatorname{Re}\int_\Gamma
     ((y-c)\cdot\nabla+1-ik|y-c|)\Phi_x\,\overline{q_x}\,dS
       -\int_\Gamma w |q_x|^2\,dS.
\]
The nonnegative volume integral dominates its contribution \(E_x\) from \(D\). If \(B_x=\|((y-c)\cdot\nabla+1-ik|y-c|)\Phi_x/\sqrt w\|_2\), weighted Cauchy–Schwarz gives
\[
 |e(x)|\le \|f/\sqrt w\|_2
       \left(B_x+\sqrt{B_x^2-E_x}\right)
       \le 2\|f/\sqrt w\|_2 B_x.                                 \tag{2}
\]
In particular \(B_x^2\ge E_x\). The weighted bound follows from the identity before replacing \(w\) by a minimum. [Spence–Chandler-Wilde–Graham–Smyshlyaev, equations (2.14)–(2.15), (4.12)](https://people.bath.ac.uk/eas25/papers/scom.pdf#page=15)

Set \(s=|x-c|\), \(r=|y-c|\), \(\ell=|x-y|\) and \(\mu=(y-c)\cdot(y-x)/\ell\). Direct differentiation gives the exact real integrands
\[
\begin{aligned}
 B_x^2 &= \frac1{16\pi^2}\int_\Gamma
 \frac{(1-\mu/\ell)^2+k^2(r-\mu)^2}{w\ell^2}\,dS,\\
 E_x &= \frac1{16\pi^2}\int_D
 \left(\ell^{-4}+2k^2(1-\mu/r)\ell^{-2}\right)dy .
\end{aligned}                                                     \tag{3}
\]
In the volume integrand the center \(r=0\) can be discarded. The real part of the boundary multiplier obeys
\[
 1-\frac{\mu}{\ell}
 =\frac{(x-c)\cdot(x-y)}{\ell^2},\qquad
 \left|1-\frac{\mu}{\ell}\right|\le\frac{s}{\ell},
 \qquad |r-\mu|\le2r .
\]
Thus \(16\pi^2 B_x^2\le\int_\Gamma (s^2\ell^{-4}+4k^2r^2\ell^{-2})\,dS/w\).

## Explicit angular bounds

Write \(y=c+R(\eta)\eta\), \(x=c+s\xi\), with \(\xi,\eta\in S^2\). Use known constants \(0<m\le R\le R_{\max}\) and \(|\nabla_{S^2}R|\le T\). The exact angular weight is
\[
 \frac{dS}{w}=\left(R+\frac{|\nabla_{S^2}R|^2}{R}\right)d\eta ,
 \qquad W:=R_{\max}+T^2/m .
\]
Let \(g=s-R(\xi)>0\), \(A=sm\), \(C=\pi T/2\), and \(t=|\xi-\eta|^2\). The chord-angle comparison gives \(g\le |s-R(\eta)|+C\sqrt t\). For any \(0<\beta<1\) define
\[
 D_\beta=\frac{g^2}{1+C^2/((1-\beta)A)} .
\]
The identity \(\ell^2=(s-R(\eta))^2+sR(\eta)t\), followed by weighted Cauchy–Schwarz on the first term and \((1-\beta)At\), gives \(\ell^2\ge D_\beta+\beta At\). The angular measure is \(\pi\,dt\) after integrating azimuth. Thus the following bounds are explicit:
\[
 I_2=\frac{\pi}{\beta A}\log\!\left(1+\frac{4\beta A}{D_\beta}\right),
 \qquad
 I_4=\frac{4\pi}{D_\beta(D_\beta+4\beta A)},\qquad
 B_x^2\le \frac{W}{16\pi^2}\left(s^2 I_4+4k^2R_{\max}^2 I_2\right).   \tag{4}
\]
Each \(I_j\) bounds \(\int_{S^2}\ell^{-j}d\eta\), so \(\beta\) may be chosen separately for the two integrals. One may also use the exact \(\ell\) bound \(\ell^2\ge(s-R_{\max})^2+At\) when \(s>R_{\max}\), or \(g^2/(1+C^2/A)\) together with \(At\) as separate lower bounds and integrate their maximum. Uniform versions of (4) use a positive common lower bound on \(g\) and bounds on \(s,k\) over the prescribed separated collar. For a true sphere of radius \(R\), take \(\beta=1,D_\beta=(s-R)^2,A=sR,W=R\); then both angular integrals are exact. The error norm in (2) can use the same angular weight \(W\) with a certified spherical \(L^2\) bound for the trial residual. [Lean verification of the affine splitting, the two integrals and the real multiplier bound](../InverseScattering/PointSourceTrialError.lean)

If a separate certified distance bound \(d\le\inf_\Gamma\ell\) is available, the maximum bound \(\ell^2\ge\max(d^2,At)\) gives \(I_2\le(\pi/A)(1+\log(4A/d^2))\) and \(I_4\le(\pi/A)(2/d^2-1/(4A))\) when \(d^2\le4A\). These follow by splitting at \(t=d^2/A\). For \(d^2>4A\) the corresponding bounds are \(4\pi/d^2,4\pi/d^4\). Either estimate can be used separately in the two terms of (4).

For an exact sphere one can also keep the boundary integrands in (3). With \(K=s^2-R^2\), the boundary square \(B_x^2\) is
\[
 \frac1{8\pi s}\int_{s-R}^{s+R}
   \left(\frac{(1+K/\ell^2)^2}{4}
          +k^2\left(R-\frac{\ell}{2}+\frac{K}{2\ell}\right)^2\right)
   \frac{d\ell}{\ell}.
\]
This follows from \(\mu=(\ell^2-K)/(2\ell)\) and \(d\eta=2\pi\ell\,d\ell/(sR)\). The integrand is a finite Laurent polynomial.

Finally the nonnegative interior term improves (2) without any additional direct solve. The inball \(B_m(c)\) gives the certified lower bound
\[
 E_x\ge E_{\mathrm{ball}}
 =\frac1{4\pi}\left(
       \frac{m}{2(s^2-m^2)}-\frac{L}{4s}
       +\frac{k^2}{s}\left(sm+\frac{m^2-s^2}{2}L\right)\right),
 \qquad L=\log\frac{s+m}{s-m}.
\]
For radius \(r<m\), the angular integral of \((\mu/r)\ell^{-2}\) is zero: using \(\ell\in[s-r,s+r]\) and \(d\eta=2\pi\ell\,d\ell/(sr)\), its two terms cancel since \((s^2-r^2)((s-r)^{-1}-(s+r)^{-1})=2r\). The remaining radial integrals are \(\int_0^m r^2(s^2-r^2)^{-2}dr\) and \(\int_0^m r\log((s+r)/(s-r))dr\), which give the formula. An upper enclosure for \(B_x\) and a lower enclosure for \(E_x\) can be substituted monotonically in (2).

The bound can deteriorate as an observation point approaches the wall. Its uniform use here is on a positively separated observation region and does not provide the zero-distance Taylor control of the physical field.
