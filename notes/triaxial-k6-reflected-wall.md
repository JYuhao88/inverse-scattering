# A reflected-wall flux constraint on arbitrary inner candidates at six

Use the original affine-radial benchmark at \(k=6\), with body-diagonal incidence and the measuring core \(B\) of radius \(r_0=9/25\). Write \(S(x_1,x_2,x_3)=(x_1,x_2,-x_3)\). Every distinct smooth comparator for a sufficiently small perturbation lies compactly inside \(B\). Its own physical field \(u_C\) must satisfy
\[
  \int_{E_C}\partial_{\nu_C}\operatorname{Im}u_C(x)\,
                     \operatorname{Im}u_C(Sx)\,dS_x>740,
  \qquad E_C=\{x\in\partial C:Sx\notin\overline C\} .
\]
The normal points from the solid into its exterior. Unit incident amplitude fixes the normalization. This condition applies without a symmetry, curvature or reach assumption on \(C\). [Confinement](affine-radial-confocal-depth.md) · [Odd physical certificate](triaxial-core-k6-mirror.md)

Extend \(U=\operatorname{Im}u_C\) by zero across \(C\) in \(B\). It is continuous and belongs to \(H^1(B)\) since the inner wall is smooth and the physical trace vanishes there. Set \(W=(U-U\circ S)/2\), \(f=W|_{\partial B}\), and let \(V\) be its regular odd Helmholtz filling in \(B\). Its uniqueness in the odd space follows from the vertical Poincaré bound \(\lambda_{1,\rm odd}(B)\ge\pi^2/r_0^2>36\). With \(g=(\partial_{\nu_B}U-(\partial_{\nu_B}U)\circ S)/2\), put \(Q^-=\langle g-\partial_{\nu_B}V,f\rangle\). Equal data give the true Cauchy data on the whole measuring collar, hence also the stated odd projections there. The [certificate](triaxial-core-k6-mirror.md#validated-bound-for-every-real-odd-quadrature) proves \(Q^-<-373.170\) for the exact reference and \(Q^-<-370\) for sufficiently small deformation. The measured scalar is precisely the imaginary traveling-wave quadrature projected to the odd space, since \(\operatorname{Re}((u-u\circ S)/(2i))=(\operatorname{Im}u-\operatorname{Im}u\circ S)/2\).

Reflection is unitary for \(q_B(z,w)=\int_B(\nabla z\cdot\nabla w-36zw)\) on real fields. Even and odd parts are therefore orthogonal for this form on the symmetric **core**. In particular \(q_B(W,W)=q_B(U,W)\). Green in \(B\setminus\overline C\) gives an outer boundary term \(\langle g,f\rangle\), since \(f\) is odd, and the inner term \(-\int_{\partial C}(\partial_{\nu_C}U)W\). The trace of \(W\) on the inner wall is \(-U(Sx)/2\). The cross term between \(W-V\) and \(V\) vanishes by the free equation, since \(W-V\) has zero boundary trace. Combining the terms gives the identity
\[
 q_B(W-V,W-V)= Q^-+
            \tfrac12\int_{\partial C}(\partial_{\nu_C}U)(x)\,U(Sx)\,dS_x .
\]
In the integrand the unreflected normal derivative is its physical exterior limit. Only \(E_C\) contributes. The odd Poincaré inequality gives the stronger lower bound on that integral
\[
       -2Q^-+2(1-36r_0^2/\pi^2)\,\|\nabla(W-V)\|_2^2 .
\]
The preceding computation uses a single experiment and compares reflected traces only on the fixed measuring core. Consequently it also applies to small nonsymmetric outer deformations whenever their physical continuations converge on this collar and their possible matches are confined to the core, as in the [analytic affine-radial neighborhood](affine-radial-benchmark-certificate.md#an-open-set-of-actual-affine-radial-walls) with the same positive-radius propagation. The perturbation size must preserve the strict measured inequality at six.

Cauchy–Schwarz yields \(\|\partial_{\nu_C}U\|_{L^2(E_C)}\|U\circ S\|_{L^2(E_C)}>740\). When \(C=SC\) the integral is zero, ruling out that case. More generally let \(\delta=d_H(\overline C,S\overline C)\). For \(x\in E_C\) the segment from \(Sx\) to a nearest point in \(\overline C\) has length at most \(\delta\), lies in the convex core, and stays outside \(C\) until its endpoint. Integration from the zero boundary value gives
\[
       \delta\,\|\partial_{\nu_C}U\|_{L^1(E_C)}
                  \,\|\nabla U\|_{L^\infty(B\setminus\overline C)}>740 .
\]
Thus approaching mirror symmetry at fixed matched data requires an unbounded product of physical norms. Arbitrary smooth competitors need not satisfy a common upper bound for that product.

The two-dimensional interval certificate also covers every normalized real phase \(U_a=\operatorname{Re}(a u_C)\) with \(|a|=1\). Its two coordinates are those of the synthetic complex odd field, a fixed orthogonal rotation of the two traveling-wave quadratures. At the reference the maximum eigenvalue of the physical odd matrix is less than \(-344.20\). By continuity \(Q_a^-<-340\) for every such \(a\) throughout one sufficiently small perturbation range. Applying the same identity for \(U_a\) gives the phase-uniform inequality
\[
 \inf_{|a|=1}\int_{E_C}
   \partial_{\nu_C}\operatorname{Re}(a u_C)(x)\,
                       \operatorname{Re}(a u_C(Sx))\,dS_x>680 .
\]
Strictness of the infimum follows from compactness of the phase circle and continuity of the quadratic form at each fixed obstacle. No reflected incident field is added to the measurement.
