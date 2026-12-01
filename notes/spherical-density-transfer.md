# Incoming and outgoing density transfer on concentric spheres

Fix \(k>0\) and \(0<a<b\). Write \(\Gamma_r=\partial B_r\), \(s=ka\), \(t=kb\). Use physical surface area on each sphere. For the normal pointing out of the ball and kernels \(\Phi^\pm(x,y)=e^{\pm ik|x-y|}/(4\pi|x-y|)\), let \(P_r^\pm\) be minus the single-layer potential restricted to the interior of \(B_r\). Changing both layer signs leaves the transfer unchanged. Define \(K^\pm=(P_a^\pm)^{-1}\operatorname{res}_{B_a}P_b^\pm\) on the images below, and \(J=K^+-K^-\).

## Exact transfer and conditioning

For orthonormal unit-sphere harmonics \(Y_{lm}\), use \(Y_{lm}/r\) as the orthonormal basis on \(\Gamma_r\). In that convention the outgoing single layer of \(Y_{lm}/r\) at a point with \(|x|<r\) is
\[
 ikr\,h_l^{(1)}(kr)j_l(k|x|)Y_{lm}(\widehat x).
\]
The incoming formula has \(-ik\) and \(h_l^{(2)}\), by conjugating the kernel. These formulas follow from the addition theorem. Each interior coefficient is nonzero as a multiplier of the regular radial mode, since \(h_l^{(1)}(x)\ne0\) on \(x>0\) by the Wronskian. Thus the inverse required in \(K^\pm\) is well defined for finite harmonic sums. The diagonal multipliers below give its bounded transfer extension to \(L^2\), and the defining identity follows by continuity of the interior layers on compact subsets. [NIST DLMF, spherical addition theorem](https://dlmf.nist.gov/10.60.E3) · [NIST DLMF, spherical Wronskians](https://dlmf.nist.gov/10.50.E1)

Set \(h_l=h_l^{(1)}\), \(F_l(x)=x^2|h_l(x)|^2\), and \(\Theta_l=\int_s^tF_l(x)^{-1}\,dx\). The Wronskian gives \((\arg h_l)'=1/F_l\). In each degree and each \(m\), the diagonal multipliers and the singular value are
\[
 K_l^+=\frac ba\frac{h_l(t)}{h_l(s)},\qquad
 K_l^-=\overline{K_l^+},\qquad
 J_l=2i\sqrt{\frac{F_l(t)}{F_l(s)}}\sin\Theta_l,\qquad
 \sigma_l=|J_l|.
\]
Degree \(l\) contributes \(2l+1\) copies of its singular value. In particular \(F_l\) is nonincreasing by the positive expansion below, so \(\|K^\pm\|\le1\). The kernel of \(J\) consists exactly of the degrees with \(\Theta_l\in\pi\mathbb Z\). This is also the entire outer trace space of shell Dirichlet modes at \(k^2\). The \(j_l,y_l\) boundary determinant is zero exactly when \(h_l(t)/h_l(s)\) is real, and radial ODE uniqueness gives a nonzero derivative at \(b\) for a nonzero two-wall mode.

At fixed \(s,t\), the large-degree singular values decay faster than exponentially:
\[
 \sigma_l=\frac{2t(st)^l}{(2l+1)((2l-1)!!)^2}
               \bigl(1+O_{s,t}(l^{-1})\bigr).
\]
For a direct bound, write \(F_l(x)=\sum_{m=0}^l c_{lm}x^{-2m}\), where
\[
 c_{lm}=\frac{(2m)!(l+m)!}{2^{2m}(m!)^2(l-m)!},\qquad
 c_{ll}=((2l-1)!!)^2=:d_l^2 .
\]
In the reversed sequence \(c_{l,l-j}/c_{l,l-j+1}\le 2/((l+1)j)\) for \(1\le j\le l\), since the exact forward ratio is \((2m-1)(l+m)(l-m+1)/(2m)\). Hence
\[
 1\le \frac{F_l(x)}{d_l^2 x^{-2l}}\le e^{2x^2/(l+1)}.
\]
With \(U_l=(t^{2l+1}-s^{2l+1})/((2l+1)d_l^2)\), this gives \(e^{-2t^2/(l+1)}U_l\le\Theta_l\le U_l\), and the modulus ratio in \(J_l\) is \((s/t)^l(1+O_t(l^{-1}))\). The small-angle sine expansion and \((s/t)^{2l+1}\to0\) give the displayed asymptotic. The expansion also provides a computable sufficient test for an individual degree to lie outside the kernel, namely \(U_l<\pi\). [NIST DLMF, positive squared-modulus coefficients](https://dlmf.nist.gov/10.49.E18)

Consequently \(J\) is compact, has finite-dimensional kernel and infinite rank, and its range is nonclosed. Unit harmonics in sufficiently high degrees have distance one from \(\ker J\) and \(J\)-norm tending to zero at the displayed rate. Thus a tolerance on the unweighted transfer residual cannot uniformly bound the distance to the shell trace space for arbitrary densities.

## A quantitative plane-wave test with one complex observation

Let \(g_b\) be the physical outgoing Neumann density for a unit incident plane wave in direction \(d\). On each sphere use the zonal harmonics \(\phi_l=\sqrt{(2l+1)/(4\pi)}\,P_l(d\cdot\omega)\) and physical unit vectors \(\phi_l/r\). The incident radial coefficient in that basis on the unit sphere is \(c_l j_l(kr)\), where \(c_l=i^l\sqrt{4\pi(2l+1)}\). The physical outer Neumann coefficient is \(-ic_l/(t h_l(t))\), obtained by differentiating the outgoing Dirichlet combination and using the Wronskian. Multiplication by \(J_l\) gives
\[
  \left|\left\langle Jg_b,\frac{\phi_l}{a}\right\rangle_{\Gamma_a}\right|
     =2\sqrt{\frac{4\pi(2l+1)}{F_l(s)}}\,|\sin\Theta_l|.
\]
This is \(2k/\sqrt{F_l(s)}\) times the magnitude of the degree \(l\) coefficient of the far-field difference between the two balls, by the outgoing normalization. These residuals use the transfer to \(\Gamma_a\) and the physical density on \(\Gamma_b\). [NIST DLMF, plane-wave expansion](https://dlmf.nist.gov/10.60.E7) · [Physical Neumann and far-field coefficients](spherical-two-channel.md)

Write \(D=t-s\), \(\Delta=\arctan t-\arctan s\in(0,\pi/2)\), and \(w=3s^2/(1+s^2)>0\). Since \(F_0=1\) and \(F_1=1+x^{-2}\), the Euclidean norm of the first two residual rows satisfies
\[
 \begin{aligned}
 \|(\langle Jg_b,\phi_l/a\rangle)_{l=0,1}\|_{\mathbb C^2}
 &=4\sqrt{\pi}\bigl(\sin^2 D+w\sin^2(D-\Delta)\bigr)^{1/2}\\
 &\ge 4\sqrt{\pi}\sqrt{\frac{w}{1+w}}\,
             \frac{t-s}{\sqrt{(1+s^2)(1+t^2)}}>0 .
 \end{aligned}
\]
Here \(\sin\Delta\le|\sin D|+|\sin(D-\Delta)|\) by the sine subtraction formula, so weighted Cauchy–Schwarz yields the bound. The two fixed degrees work simultaneously for all \(k>0\), including every shell resonance. On \(0<k_-\le k\le k_+\), a uniform explicit bound is obtained by evaluating the factor \(\sqrt{w/(1+w)}\) and the numerator \(t-s\) at \(k_-\), and both denominator factors at \(k_+\).

At one known pair and known frequency, either \(l=0\) or \(l=1\) supplies a single nonzero row, selected using \(\Theta_l\). One fixed pure-degree row cannot work at all frequencies even with the radii fixed. For each \(l\), \(\Theta_l(k)=k\int_a^b F_l(kr)^{-1}\,dr\) is continuous and strictly increasing from zero to infinity, by monotonicity of the positive polynomial and \(F_l(x)\to1\) as \(x\to\infty\). It therefore hits every positive integer multiple of \(\pi\). This proves minimality among fixed collections of pure-degree rows. One fixed mixed-degree complex observation does suffice. Write \(r_l=\langle Jg_b,\phi_l/a\rangle\), taking the observation linear in the density. The exact complex formula is
\[
 r_l=\frac{2c_l}{\sqrt{F_l(s)}}e^{-i\arg h_l(t)}\sin\Theta_l .
\]
The ratio of the degree-one and degree-zero unit factors is \(i e^{i\arctan t}\), since \(c_1/c_0=i\sqrt{3}\) and \(h_1(t)/h_0(t)=1/t-i\). The sine factors are real. Therefore after weighting \(r_1\) by \(e^{-i\pi/4}\), the relative phase modulo \(\pi\) lies in \((\pi/4,3\pi/4)\). The expansion of the squared modulus and \(2|r_0r_1|\le |r_0|^2+|r_1|^2\) give the uniform estimate
\[
 \left|r_0+e^{-i\pi/4}r_1\right|
 \ge \sqrt{1-1/\sqrt{2}}\;\|(r_0,r_1)\|_{\mathbb C^2}.
\]
The observation uses the same two zonal harmonics at each known incident direction and the same weights for all positive frequencies and concentric radii. For a unit-norm test vector on \(\Gamma_a\), divide the observation and its lower bound by \(\sqrt2\).

The [high-frequency resolution calculation](spherical-transfer-resolution.md) studies how many degrees retain a quantitative scaled signal as \(k\) increases.
