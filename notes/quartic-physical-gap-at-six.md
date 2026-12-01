# A certified physical far-field gap for the quartic at six

For the nested quartic bodies with axis \(e_3\), take the exact radial graphs
\[
 R_o(\mu;c)=\frac{1-\mu+\sqrt{(1-\mu)^2+4c}}{2},\qquad
 R_i(\mu;c)=\frac{-1-\mu+\sqrt{(1+\mu)^2+4c}}{2},
 \qquad \mu=\cos\theta .
\]
They use the same \(c\) and hence are the two physical walls of \((x\cdot x+x_3-c)^2=x\cdot x\). Each certificate below concerns actual outgoing Dirichlet scattering for a unit traveling plane wave with \(d=\pm e_3\) and normalization \(u^s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\).

On the closed box \(|c-1|\le1/2000,\ |k-6|\le1/2000\), the [256-bit Arb checker](../experiments/certify_quartic_farfield.py) gives these outward-rounded strict lower bounds. The cap is centered at the indicated incident direction and has angular radius \(1/50\).

| Incidence | Forward modulus | Modulus throughout cap | Spherical \(L^2\) distance |
|---|---:|---:|---:|
| \(+e_3\) | \(6.2259\) | \(5.8772\) | \(0.2083\) |
| \(-e_3\) | \(5.1100\) | \(4.9454\) | \(0.1753\) |

On the smaller closed box with both half-widths \(10^{-5}\), the cap gap exceeds \(9\) and the spherical distance exceeds \(0.32\) for both incidences. These certificates exclude an exact match throughout those boxes for both axial signs. The [wide run](../experiments/devcloud/20261201T171747Z-6336459f/run.log) and [small run](../experiments/devcloud/20261201T171752Z-931f0793/run.log) completed on DevCloud with exit code zero.

~~~sh
python3 experiments/run_remote.py python experiments/certify_quartic_farfield.py --c-tol 1/2000 --k-tol 1/2000 --threshold 3
python3 experiments/run_remote.py python experiments/certify_quartic_farfield.py
~~~

## From the trial to a uniform physical disk

Use a centered degree-36 outgoing trial \(T=\sum_{\ell=0}^{36}a_\ell h_\ell^{(1)}(kr)P_\ell(\mu)\) separately for each wall and sign. The fit proposes the coefficients in binary64, and validation treats those numbers as exact dyadic inputs. No residual or conditioning assumption is carried over from the fit.

For a wall residual \(f=(e^{ikd\cdot x}+T)|_\Gamma\), the [physical reciprocity and star-combined estimates](refined-farfield-certificate.md#converting-a-trial-residual-into-a-physical-observation) bound \(|A_T(\omega)-A(\omega)|\) uniformly over all \(\omega\) by
\[
 E=\sqrt{2\pi}\,(J/h)\sqrt{1+4k_{\max}^2R_{\max}^2}\ m .
\]
Here \(m\) bounds the full periodic angular RMS of \(f\), \(L=(R_{\max}^2+T_1^2)^{1/2}\), \(J=R_{\max}L\), \(h=R_{\min}^2/L\) and \(T_1\) bounds \(|\partial_\theta R|\). The radial extrema for the inner wall are \(\sqrt{1+c}-1,\sqrt c\), and for the outer wall \(\sqrt c,1+\sqrt{1+c}\). For \(c\) in the box, one can take \(T_{1,i}=1/2\), \(T_{1,o}=(1+(1+c_{\min})^{-1/2})/2\). Indeed \(t=1\pm\mu\) runs through \([0,2]\), and the absolute \(\mu\)-derivatives are bounded by the corresponding \(t\)-derivatives. These bounds apply to both reciprocal incidences and every positive frequency, also at interior Dirichlet resonance.

## One periodic quadrature for a parameter box

Put \(s=kR\) and \(F(s,\mu)=e^{\pm is\mu}+\sum_\ell a_\ell h_\ell^{(1)}(s)P_\ell(\mu)\). At \(c=1,k=6\), for \(|\operatorname{Im}\theta|\le\tau=1/8\), the square root of \(4+t^2\) can be chosen in the right half-plane, since \(|\operatorname{Im}t|\le\sinh\tau\). The denominator \(W=t+\sqrt{4+t^2}\) satisfies
\[
 \sqrt{4-\sinh^2\tau}+1-\cosh\tau\ \le |W|
 \le 1+\cosh\tau+\sqrt{4+(1+\cosh\tau)^2}.
\]
The lower estimate uses the real part; both bounds are positive. At the center \(s=3W\) on the outer wall and \(s=12/W\) on the inner wall. The checker therefore has explicit strip bounds for \(|s|\) above and below on each wall. Together with the Hankel recurrence and \(|P_\ell(\cos\theta)|\le e^{\ell\tau}\), these bound the normalized argument derivatives \(w_j=(\partial_s^j F)/j!\) on the central complex wall.

For clarity the normalized Hankel Taylor coefficients \(H_j=h_\ell^{(j)}(s)/j!\) obey
\[
 H_{j+2}=-\frac{2(j+1)^2 H_{j+1}/s
 +[1+(j(j+1)-\ell(\ell+1))/s^2]H_j
 +2H_{j-1}/s+H_{j-2}/s^2}{(j+2)(j+1)},
 \qquad H_{-1}=H_{-2}=0.
\]
This follows by equating Taylor coefficients in \(s^2h''+2sh'+(s^2-\ell(\ell+1))h=0\) and starts with \(h_\ell'=\ell h_\ell/s-h_{\ell+1}\). It gives both the exact node evaluation and an absolute strip majorant. With 1,024 equispaced nodes, the central RMS squared is bounded above by the discrete mean of \(|w_j|^2\) plus \(2M_j^2/(e^{1024\tau}-1)\) if \(M_j\) bounds its strip modulus. This is Fourier aliasing applied to \(w_j(\theta)\overline{w_j(\bar\theta)}\). Reflection \(\theta\mapsto-\theta\) folds the grid even though the walls are asymmetric in \(x_3\). [Periodic quadrature proof](refined-farfield-certificate.md#checking-the-entire-boundary-and-parameter-box)

Both graphs have \(|\partial_cR|=1/\sqrt{t^2+4c}\le1/(2\sqrt{c_{\min}})\) on the real wall. For box half-widths \(\delta_c,\delta_k\), the shift in \(s\) is bounded by
\[
 D_s=k_{\max}\delta_c/(2\sqrt{c_{\min}})+R_{\max}\delta_k.
\]
The finite positive polynomial for \(\lvert s h_\ell^{(1)}(s)\rvert^2\) bounds each \(|h_\ell(s)|\) for real \(s\ge k_{\min}R_{\min}\) by its value at that lower endpoint. The absolute Taylor recurrence then bounds the sixth argument coefficient uniformly at all intermediate arguments. Taylor's formula and the \(L^2\) triangle inequality give \(m\le\sum_{j=0}^{5}D_s^j\operatorname{rms}(w_j)+D_s^6\sup|w_6|\). The sixth-order remainder is useful because a global absolute bound at the lowest radius is much wider than the sampled derivative norms.

Finally, let \(\Delta a_\ell\) be the trial coefficient differences. The forward trial difference is \(k^{-1}\sum_\ell\Delta a_\ell(-i)^{\ell+1}(\pm1)^\ell\). In a forward observation cap of radius \(\alpha=1/50\), the change is bounded by \(\alpha^2(2k_{\min})^{-1}\sum_\ell \ell^2|\Delta a_\ell|\). This follows from the nonnegative angular Fourier weights of \(P_\ell(\cos\theta)\) and the cosine difference bound. Subtract this cap loss and both physical error radii from the forward trial lower bound. The resulting cap lower bound multiplied by \(\sqrt{2\pi(1-\cos\alpha)}\) bounds the full spherical \(L^2\) distance. This is a direct far-field certificate for every listed parameter, independent of the shell multiplicity.
