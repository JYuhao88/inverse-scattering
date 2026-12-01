# Inward continuation depth of an affine-radial triaxial perturbation

Fix semiaxes \(a>b>c>0\), let \(M=\operatorname{diag}(a,b,c)\), and write \(\beta_1=a^2-c^2,\ \beta_2=b^2-c^2,\ \beta_3=0\). Consider the smooth wall
\[
 x=M(1+\varepsilon p(\theta))\theta,\qquad \theta\in S^2,
\]
for a fixed real spherical polynomial \(p\). Fix a compact positive wavenumber band. Define
\[
 r_*=\frac{c(a-b)}{\sqrt{a^2-c^2}}.
\]
For any \(r_0>r_*\), the physical total fields of these walls converge holomorphically to the exact reference field on smaller neighborhoods of every fixed finite real confocal shell \(r\ge r_0\), as \(\varepsilon\to0\) at fixed frequency and incidence. The continuation bounds and comparison with the exact field at the same parameters are uniform on the band and over the unit sphere of incidence directions. Consequently, for sufficiently small \(|\varepsilon|\), every distinct smooth same-data comparison with connected exterior is confined to the open confocal solid of radius \(r_0\). For \(a,b,c=3,2,1\), the limiting bound is \(r_*=1/(2\sqrt2)\). The argument gives a physical interior depth beyond local analytic boundary continuation, but does not reach the focal disk.

## Analytic width of the converted height

Use the fixed confocal chart \(X(r,\omega)=\operatorname{diag}(\sqrt{r^2+\beta_i})\omega\) and put \(h(\omega)=\omega\cdot M^{-2}\omega\). On the complex quadric \(Q=\{\omega\cdot\omega=1\}\) one has
\[
 s(r,\omega)=(M^{-1}X(r,\omega))\cdot(M^{-1}X(r,\omega))
                 =1+(r^2-c^2)h(\omega).
\]
A confocal graph for the perturbed wall satisfies
\[
 \sqrt{s(r,\omega)}-1-
 \varepsilon p\bigl(M^{-1}X(r,\omega)/\sqrt{s(r,\omega)}\bigr)=0.
 \tag{1}
\]
Use the root near one and the confocal coordinate roots near the real wall. Define \(Q_\sigma=\{\omega\in Q:\|\operatorname{Im}\omega\|<\sinh\sigma\}\). For \(\omega=x+iy\in\overline Q_\sigma\), bilinear normalization gives \(|x|^2=1+|y|^2\), and therefore
\[
 \operatorname{Re} h(\omega)\ge
 a^{-2}\cosh^2\sigma-c^{-2}\sinh^2\sigma>0
 \qquad\text{when }\sigma<\sigma_*:=\operatorname{atanh}(c/a).
\]
The derivative in \(r\) of the left side of (1) is \(c h(\omega)\) at \(\varepsilon=0,r=c\). It is bounded away from zero on each closed tube strictly inside \(\sigma_*\). The holomorphic implicit function theorem, or Rouché on one small \(r\)-circle uniformly over the compact tube, gives a unique height \(f_\varepsilon(\omega)=r-c\) with \(\sup_{\overline Q_\sigma}|f_\varepsilon|\le C_\sigma|\varepsilon|\). The real graph gives the actual wall by (1) and uniqueness of the local root.

A bounded holomorphic height \(f\) on \(Q_\sigma\) has the weighted norm \(\mathcal A_\tau(f)\) of the [analytic confocal-height neighborhood](analytic-confocal-height-neighborhood.md) for every \(\tau<\sigma\), with norm bounded by a constant times the tube supremum. To see this, average \(f(\cos z\,\omega+\sin z\,e)\) in the unit tangent \(e\perp\omega\) at real \(\omega\). The arguments stay in \(Q_\sigma\) for \(|\operatorname{Im} z|<\sigma\). At real \(z\) the average acts on degree \(n\) by \(P_n(\cos z)\), by the spherical addition theorem and rotation about the center of the latitude. Projection and holomorphic identity give this formula also at \(z=i\sigma'\), with \(\tau<\sigma'<\sigma\), without presupposing harmonic-series convergence on the complex tube. Hence
\[
 \|\Pi_n f\|_2\le
 \frac{\sqrt{4\pi}\sup_{Q_\sigma}|f|}{P_n(\cosh\sigma')}.
\]
The integral for \(P_n(\cosh\sigma')\) has positive integrand \((\cosh\sigma'+\sinh\sigma'\cos t)^n\) on \(0\le t\le\pi\). Integrating just over \(0\le t\le (1+n)^{-1/2}\) gives a lower bound \(C_{\sigma'}e^{n\sigma'}/\sqrt{1+n}\), using \(1-\cos t\le t^2/2\). Summing with the polynomial factor in \(\mathcal A_\tau\) gives the claim. Apply this on a compactly contained tube to obtain \(\mathcal A_\tau(f_\varepsilon)=O_\tau(|\varepsilon|)\) for every \(\tau<\sigma_*\). [Spherical addition theorem](https://dlmf.nist.gov/14.30.E9) · [Legendre integral](https://dlmf.nist.gov/18.10.E5)

## Radial exponent with no excess angular loss

Let \(\tau_n,\eta_n\) be the joint eigenvalues of the shifted confocal angular operators, with degree label \(n\). From their quadratic forms,
\[
 |4\tau_n-n(n+1)|\le C,\qquad
 -\beta_1\tau_n-C\le\eta_n\le C.
\]
For the latter inequalities the gradient tensor of \(H\) is between \(-\beta_1 I\) and zero, and all multiplication potentials are bounded uniformly on the frequency band. The separated equation can be written as
\[
 v''+b_rv'=a_n(r)v,\qquad
 b_r=\frac{D'}{2D},\quad
 a_n=\frac{4r^2\tau_n-4\eta_n-k^2r^4}{D},\quad
 D=(r^2+\beta_1)(r^2+\beta_2).
\]
The index for multiplicity is suppressed. On a fixed real radial interval, put \(N=1+n\) and \(g(r)=1/\sqrt{r^2+\beta_2}\). The bounds above give \(-C\le a_n\le N^2g^2+C\). The first-order matrix for \(Z=(v,v'/(Ng))\) is
\[
 \begin{pmatrix}
     0 & Ng\\
     a_n/(Ng)&-b_r-g'/g
 \end{pmatrix}.
\]
The norm of its off-diagonal part is the larger modulus of its two entries, at most \(Ng+C/N\). The diagonal part is uniformly bounded. Grönwall therefore costs only \(C\exp(N|\int_{r_s}^{r}g(\xi)\,d\xi|)\) on a bounded real radial interval, where \(r_s\) is the Cauchy slice. A short imaginary segment to an adjacent complex radial point costs at most \(e^{C N|\operatorname{Im} r|}\), since the complex matrix on a fixed thin tube is \(O(N)\). [Confocal angular forms](triaxial-confocal-input-audit.md#metric-separation-and-commutation)

For angular evaluation, when \(\omega\in\overline Q_\gamma\), the Legendre integral also gives \(P_j(\|\omega\|^2)\le e^{2\gamma j}\), since \(\|\omega\|^2\le\cosh(2\gamma)\). The addition theorem thus gives evaluation norm at most \(\sqrt{(2j+1)/(4\pi)}e^{\gamma j}\) on degree \(j\). Combining with the factorial bound for the off-diagonal harmonic projections of each joint mode yields
\[
 |Y_{n,m}(\omega)|\le C_\gamma\sqrt{1+n}\,e^{\gamma n}.
\]
Indeed the remaining sum over \(j-n\) has a factorial denominator. Thus the extra exponential cost of a complex angular neighborhood can be made arbitrarily small. [Factorial angular projections](triaxial-complex-modes.md#the-joint-basis-and-its-exact-factorial-tails)

Now take \(r_0<c\) and suppose
\[
 \int_{r_0}^{c} g(r)\,dr
 =\operatorname{asinh}\!\bigl(c/\sqrt{\beta_2}\bigr)
  -\operatorname{asinh}\!\bigl(r_0/\sqrt{\beta_2}\bigr)<\sigma_*.
 \tag{2}
\]
Choose the unshifted Cauchy slice \(r_s>c\) arbitrarily close to \(c\), the flattening and incident commutator cutoffs below it, and \(\tau<\sigma_*\) strictly larger than \(\int_{r_0}^{r_s}g\). The weighted outgoing inverse applies with this smaller weight by the multiplier proof for \(\mathcal A_\tau\). It gives \(O(|\varepsilon|)\) Cauchy-data differences at \(r_s\), weighted by \(e^{\tau n}\). The two estimates just proved preserve a positive exponential margin for sufficiently small complex radial and angular neighborhoods. The physical continued modal series therefore converges normally to the exact field there. The exterior part of any fixed finite shell above \(r_s\) already has holomorphic convergence on a small fixed neighborhood by the physical Green representation away from the perturbed wall: the source density is bounded and continuous under the smooth wall deformation, and the outgoing root is fixed on that neighborhood. One may also cover the join by the radial-mode estimate. Compactness in \(k,d\) and normal-family identity give convergence to the limiting exact field when the input wave varies along a convergent sequence. [Weighted inversion](confocal-polynomial-height-transfer.md#outgoing-inversion-after-flattening) · [Continuity of the pulled-back density](https://arxiv.org/pdf/2110.05393#page=11)

Since \(\operatorname{asinh}(c/\sqrt{\beta_2})=\operatorname{atanh}(c/b)\), condition (2) is exactly \(r_0>r_*\). For \(r_0\ge c\) the claim follows by first choosing a smaller \(r_0'\) in \((r_*,c)\).

## Comparison confinement and the remaining gap

For an alleged countersequence, one-sided confinement for the squeezed reference makes the comparisons contained, and touching is excluded for distinct pairs as in the polynomial-height proof. On \(r\ge r_0\) the exact reduced common zero germs have complex dimension at most one, including at the poles, and that property persists on every compact real shell under the controlled holomorphic convergence. Accordingly the point of largest confocal radius of a comparison cannot be in this shell. Its outward constant-angular ray is accessible to infinity and gives a full local comparison wall patch of common zeros, strictly off the perturbed wall. A smooth two-dimensional real wall patch cannot lie in the reduced common zero set of complex dimension at most one. For the boundary of the claimed open confocal solid, use the same argument starting from a slightly smaller \(r_0'\in(r_*,r_0)\). This proves the stated confinement, with one deformation tolerance for any fixed \(r_0>r_*\) on the compact frequency band and for all incidences. [Confinement and closest exterior access](confocal-polynomial-height-transfer.md#confinement-and-the-limiting-disk)

For the benchmark \(p(\theta)=\theta_1^2\theta_2^2\), the width \(\sigma_*\) is a genuine obstruction to an isotropic small-height bound beyond this tube. In fact the first confocal-height derivative is \(p(\omega)/(c h(\omega))\), by (1). Take a real unit \(u\in\operatorname{span}(e_1,e_2)\) with both coordinates nonzero and arbitrarily close to \(e_1\). Then \(h(\cosh\sigma\,u+i\sinh\sigma\,e_3)=0\) at \(\tanh\sigma=c\sqrt{u\cdot M^{-2}u}\), where the numerator is nonzero. These simple poles approach \(\sigma_*\) from above. Thus \(\mathcal A_\tau(f_\varepsilon)=O(|\varepsilon|)\) cannot hold for \(\tau>\sigma_*\): otherwise \(f_\varepsilon/\varepsilon\) would be a bounded normal family on every smaller tube, and its limit would extend this derivative across a pole. The strict excess \(\operatorname{atanh}(c/b)-\operatorname{atanh}(c/a)>0\) in the sufficient disk-continuation budget leaves the inner core \(r\le r_*\) untreated. This obstruction concerns the isotropic weighted estimate. It does not give a physical singularity at radius \(r_*\).
