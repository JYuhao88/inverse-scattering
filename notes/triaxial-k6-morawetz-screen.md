# A certified Morawetz exclusion for all star centers at six

The reference is the ellipsoid with semiaxes \(3,2,1\), unit-amplitude incidence \(d=(1,1,1)/\sqrt3\), and \(k=6\). The measuring core \(B\) has confocal radial parameter \(r_0=9/25\). The Arb calculation below bounds the center-uniform Morawetz residual by \(-310\). For sufficiently small nonzero affine-radial perturbations of the reference, no distinct smooth sound-soft comparator with connected exterior and star-shaped with respect to any center gives the same full single-wave datum. Any putative comparator, without a shape restriction, must have a strictly negative weighted pressure moment for every center in the measuring core.

## Boundary flux and an energy lower bound from the measured trace

For \(X=x-c\) and a Helmholtz field \(u\), put
\[
 J_\alpha=2\operatorname{Re}((X\cdot\nabla\bar u+\alpha\bar u)\nabla u)
                 +X(k^2|u|^2-|\nabla u|^2),\qquad
 M_\alpha(c)=\int_{\partial B}J_\alpha\cdot\nu.
\]
The product rule gives \(\operatorname{div}J_\alpha=(2\alpha-1)|\nabla u|^2+(3-2\alpha)k^2|u|^2\). Let a putative smooth comparison \(C\Subset B\) have a connected exterior and be star-shaped with respect to \(c\). Its inner boundary contribution to the exterior divergence identity is \(-\int_{\partial C}((x-c)\cdot\nu_C)|\partial_{\nu_C}u|^2\). Thus \(M_{3/2}(c)\ge2\int_B|\nabla\widetilde u|^2\), where \(\widetilde u\) is extended by zero through \(C\). The outer quantities are supplied by the measured Cauchy data on the measuring collar. [Confocal continuation and confinement](affine-radial-confocal-depth.md)

Write \(A=\operatorname{diag}(a_1,a_2,a_3)\) for the core semiaxes, \(f(\omega)=u(A\omega)\), and let \(R_i\) reflect the \(i\)-th sphere coordinate. Cauchy–Schwarz on the full Cartesian fibers in the \(i\)-th direction implies
\[
 2\int_B|\partial_i\widetilde u|^2\ge
       \frac{\det A}{2a_i^2}\int_{S^2}|f(\omega)-f(R_i\omega)|^2\,d\omega .
\]
Indeed the fiber length is \(2a_i|\omega_i|\), and the area element in the perpendicular projection is \((\det A/a_i)|\omega_i|\,d\omega\) on one hemisphere. Sum these three lower bounds and call the result \(V(f)\). This argument uses the full complex traveling total field. A star center belongs to \(\overline B\). If \(b\) is the coefficient of \(c\) in \(M_{3/2}(c)\), then
\[
   \max_{c\in\overline B} (M_{3/2}(c)-V(f))=M_{3/2}(0)+|Ab|-V(f).
\]
Any strictly negative upper bound on this maximum excludes the whole comparison class. The translation-stress vector \(b\) is conserved through the reference shell by the divergence-free stress of a constant multiplier vector.

## An outward-wall formula with one-sided shell estimates

Set \(D(r)=(r^2+8)(r^2+3)\), \(X(r,\omega)=A(r)\omega\) with \(a_i(r)^2=r^2+(8,3,0)_i\), and \(W(r,\omega)=\sum_i r^2\omega_i^2/a_i(r)^2\). The volume element is \(\sqrt D\,W\,dr\,d\omega\). The exact Cartesian gradient energy, integrated in angular variables, is
\[
 \sqrt D\,\|U_r\|_2^2
 +\frac{r^2\|\nabla_{S^2}U\|_2^2+8\|L_1U\|_2^2+3\|L_2U\|_2^2}{\sqrt D},
 \qquad U(r,\omega)=u(X(r,\omega)).
\]
For the angular term write \(N=A^{-1}\omega\), \(v=A^{-1}\nabla_{S^2}U\). The tangential physical gradient is the projection of \(v\) orthogonal to \(N\). Its squared norm multiplied by the angular-radial Jacobian is \(r\det A\sum_{i<j}|N_i v_j-N_j v_i|^2\). This is the displayed expression in the rotation generators. The radial and angular terms are orthogonal, since \(X_r=rN\). Every round degree is invariant under the three rotation generators. Discarding whole degrees therefore lowers the angular term. Using finite *joint-mode* information to bound that round projection requires control of leakage from unknown joint coefficients. The next method avoids that step.

On the reference shell \(r_0<r<1\), the outer reference wall has zero Dirichlet value. Write \(R=\operatorname{Re}\int_{\partial B}\bar f\,g\) for the physical Green flux, with \(g=\partial_{\nu_B}u\), and \(m=\int_{r_0<r<1}|u|^2\). Green's identity gives shell gradient energy \(-R+k^2m\). The Morawetz identity then writes the maximum as
\[
       P(0)+|Ab|+2R-2k^2m-V(f),
\]
where \(P(c)=\int_{\partial E}((x-c)\cdot\nu)|\partial_\nu u|^2\) and \(b\) is also the coefficient of \(c\) in \(P(c)\). Thus only \(P(0)+|Ab|\) needs an upper estimate at the physical outer wall. A finite diagonal sum gives an upper estimate of \(R\): each omitted term for \(\tau\ge38\) has \(S(r_0)<0<S'(r_0)\). A finite diagonal sum gives a lower estimate of \(V\): on an angular mode of odd \(i\)-parity its contribution is \((2\det A/a_i^2)|U_Y(r_0)|^2\). [High-mode sign](triaxial-core-k6-mirror.md#exact-tail-sign-at-k6)

For the remaining lower bound let \(P_0\) project onto finitely many exact joint angular modes \(Y_j\). At each \(r\), set \(c_j(r)=\langle Y_j,U(r)\rangle\) and \(G_{ij}(r)=\langle Y_i,W(r)^{-1}Y_j\rangle\), with the complex inner product linear in its second variable. Completing the square against any \(b_0\) in the range of \(P_0\) gives
\[
 \int W|U|^2\ge 2\operatorname{Re}\langle b_0,U\rangle-\langle b_0,W^{-1}b_0\rangle.
\]
Optimizing over \(b_0\) gives \(c(r)^*G(r)^{-1}c(r)\). Integration against \(\sqrt D\,dr\) bounds \(m\) below. For interval implementation one can use predetermined dual vectors constant on each radial panel, eliminating any need to invert interval matrices. The first term in the trial bound is a finite modal sum with validated radial data. The second is a positive angular integral with a known denominator. Since \(W(r,\omega)\) is nondecreasing in \(r\), the left endpoint of a radial panel bounds \(W^{-1}\) above throughout that panel. A finite geometric polynomial in \(1-W\), with its explicit remainder bound, can then be integrated using finite round polynomial products. No estimate of the high-mode continued field in the shell enters this lower bound.

## Floating-point screen and partial interval checks

The [driver](../experiments/screen_triaxial_k6_morawetz.py) uses the existing round-harmonic and radial proposals. Degree 28 and 24 radial Gauss nodes give \(P(0)\approx2276.03\), \(|Ab|\approx1056.47\), and \(m\approx26.05429\). The finite \(\tau<38\) sums give \(R_{\rm up}\approx-563.86602\) and \(V_{\rm low}\approx809.92803\). Only \(m>19.38\) is needed at these screened values. Using those same 416 modes for the angular mass dual gives approximately \(26.04967\) and a maximum residual of \(-480.73\). Restricting the dual further to the 264 modes with \(\tau<0\) still gives approximately \(25.66650\) and residual \(-453.14\). These maximum residuals are numerical screens. The radial quadrature and the finite outer-wall moment calculation have no interval enclosure in this driver.

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 uv run --offline --python 3.12 \
      --with numpy --with scipy python experiments/screen_triaxial_k6_morawetz.py

With `--arb-core` and python-flint, the driver instead encloses the finite diagonal sums for \(R_{\rm up}\) and \(V_{\rm low}\) using degree 44 and the same radial data as the focal-slit test. The printed enclosures are \(-563.8660\pm1.23\cdot10^{-5}\) and \(809.92801\pm6.77\cdot10^{-6}\). The rational bounds checked are \(R<-563\) and \(V>809\).

The independent [Arb shell-mass calculation](../experiments/certify_triaxial_k6_morawetz_mass.py) implements the radial-panel dual estimate with exact angular multiplication and verifies \(m>25.67\). Its correction to the penalty uses the residual of a finite-section solve for \(W\), with \(W\) bounded below. This supplies the mass term in the test.

## Controlling the omitted physical wall stress

Use all 561 exact modes with \(T+H/20<50\) at round truncation 44 for the **wall** projection \(P\). This is a larger set than the 416 modes with \(\tau<38\) used in the one-sided core expressions. Write \(I\) for the incident wall trace and \(I_r\) for its radial derivative there. Parseval and the known plane wave moments give
\[
 \|I\|_2^2=4\pi,\qquad \langle I,(4T+397)I\rangle=980\pi,
 \qquad \|I_r\|_2^2=196\pi/9.
\]
Indeed \(I=e^{6i a\cdot\omega}\) with \(|a|^2=14/3\), so its angular gradient energy is \(448\pi\). The angular average of the multiplication term of \(4T\) is \(-264\). For \(I_r\), the vector of coefficients in the plane-wave derivative is \((1/3,1/2,1)/\sqrt3\) with squared norm \(49/108\). Subtract the corresponding finite weighted coefficient squares to bound the omitted \(L^2\) norm, angular gradient norm and radial-derivative norm. The potential term of \(4T+397\) is at least one pointwise, so the remaining graph form bounds the omitted gradient energy.

For a smooth outgoing field \(v\) exterior to the reference wall with Dirichlet value \(f\), set \(h=x\cdot\nu\), \(Y=\|\sqrt h\nabla_{\partial E}f\|_2\) and
\[
 Z=\|[x_T\cdot\nabla_{\partial E} f+(1-ik|x|)f]/\sqrt h\|_2.
\]
The exterior multiplier \(x\cdot\nabla v+(1-ik|x|)v\) has divergence \(|\partial_{|x|}v-ikv|^2+|\nabla_{\tan,\mathrm{sphere}}v|^2\). Its integral outer flux tends to zero for the outgoing solution by its differentiated far-zone expansion. Taking the wall trace in the identity gives \(X^2\le Y^2+2ZX\), where \(X=\|\sqrt h\partial_\nu v\|_2\). Hence \(X\le Z+\sqrt{Z^2+Y^2}\).

On the wall with semiaxes \(3,2,1\), let \(N=\operatorname{diag}(1/3,1/2,1)\omega\), \(h=|N|^{-1}\) and \(R=|x|\). The scalar inequality \(s+9/s\le10\) for \(1\le s\le9\), averaged over the three axis squares with weights \(\omega_i^2\), gives \(R^2+9|N|^2\le10\). Thus \(R^2|N|^2\le25/9\), \(|x_T|/h\le4/3\), and \(\sqrt{1+36R^2}/h\le\sqrt{101}\). The wall surface element is \(6|N|\,d\omega\) and the physical tangent gradient is bounded by the round gradient. For the scattered field of the omitted modes, with \(f=-(1-P)I\), take
\[
 Y\le\sqrt6\|\nabla_{S^2}(1-P)I\|_2,\qquad
 Z\le(4/3)Y+\sqrt{606}\|(1-P)I\|_2,
\]
where the same right-hand upper bound for \(Y\) can be substituted in both places. Including the incident contribution, the omitted total weighted conormal is bounded by
\[
 \|\sqrt h\,g_{\perp}\|_2\le
      \sqrt{54}\|(1-P)I_r\|_2+Z+\sqrt{Z^2+Y^2}.
\]
The factor \(\sqrt{54}\) comes from the conversion \(\partial_\nu I=I_r/|N|\) and \(|N|\ge1/3\). The scattered angular projection at the wall is the true outgoing solution for these omitted boundary data by separation.

The `--arb-wall-tail` command computes these Parseval tails and checks \(\|\sqrt h\,g_{\perp}\|_2<0.84\). The computed upper bound is below \(0.833478\). To use this bound for every center, write \(h_c=(x-c)\cdot\nu\). For \(c\in\overline B\), \(0\le h_c\le2h\), since \(c\) belongs to the reference ellipsoid. If \(P_P(c)=\|\sqrt{h_c}\,g_P\|_2^2\) is the finite-wall pressure, then
\[
                    P(c)\le\left(\sqrt{P_P(c)}+0.84\sqrt2\right)^2.
\]
The finite-wall Arb calculation gives \(\sup_cP_P(c)<3333.438\). It integrates a polynomial enclosure for the reciprocal squared wall normal factor against the finite harmonic field and its three coordinate moments. The angular projection errors, radial outgoing slope enclosures, and ellipsoidal center support are included. [Finite-wall driver](../experiments/certify_triaxial_k6_wall_stress.py) · [Finite-wall run](../experiments/triaxial-k6-wall-stress.txt)

Since \(\sqrt{3333.438}<57.74\) and \(0.84\sqrt2<1.19\), it follows that \(\sup_cP(c)<(58.93)^2<3473\). Combining the verified rational bounds gives
\[
       \sup_{c\in\overline B} (M_{3/2}(c)-V(f))
          <3473-2\cdot563-72\cdot25.67-809
          =-310.24<-310.
\]

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 uv run --offline --python 3.12 \
      --with python-flint --with numpy --with scipy \
      python experiments/screen_triaxial_k6_morawetz.py --arb-wall-tail

## Consequences for the perturbed walls

Fix the affine-radial benchmark whose radial factor is \(1+\varepsilon\omega_1^2\omega_2^2\). For sufficiently small \(|\varepsilon|\), a distinct matching comparator is confined to \(B\), and the measured total field and its first derivatives on the core boundary converge to those of the exact reference. Both the core flux and the fiber bound depend continuously on these data, uniformly over \(c\in\overline B\). The residual therefore stays below \(-300\). For any putative smooth comparator with connected exterior, its own physical normal trace satisfies
\[
    \int_{\partial C} (x-c)\cdot\nu_C\,|\partial_{\nu_C}u_C|^2\,dS
       = M_{3/2}(c)-2\int_B |\nabla\widetilde u_C|^2
       \le M_{3/2}(c)-V(f)<-300
\]
for every \(c\in\overline B\). This gives the weighted pressure condition without assuming the comparator is star-shaped. For a star-shaped comparator its star center lies in \(\overline B\), and its pointwise nonnegative normal weight contradicts the same inequality. [Confocal continuation and confinement](affine-radial-confocal-depth.md)

## A positive measured gap in a fixed smaller core

Let \(B_*\) have confocal radius \(357/1000\). There is a constant \(\gamma>0\) such that \(\|A_C-A_E\|_{L^2(S^2)}\ge\gamma\) for every smooth star-shaped comparator with connected exterior and \(\overline C\subseteq\overline B_*\). Its star center can vary, with no common inradius or curvature bound.

Indeed, apply the uniform local \(H^1\) exterior estimate to the scattered field plus a cutoff incident wave. The cutoff is one near \(\overline B_*\), so the sum has homogeneous Dirichlet data, is outgoing, and has a fixed smooth compact volume forcing. Translating to a star center puts the problem under the star-shaped hypothesis of the exterior estimate. One fixed centered radius contains all the translated obstacles, forcing supports, and the desired observation and measuring collars, since the centers lie in \(\overline B_*\). With the constant coefficient matrix and refractive index both equal to the identity values, the estimate depends only on that radius and \(k\). Extend the fields by zero through the individual obstacles and restore the incident wave outside the lift. [Graham–Pembery–Spence, Theorem 2.5](https://arxiv.org/pdf/1801.08095#page=6) · [Uniform lift and comparison argument](stable-nonanalytic-wall-exposure.md)

If the asserted distance were zero, a sequence with \(A_{C_j}\to A_E\) would thus have a weak \(H^1\), strong local \(L^2\) subsequential limit. On an enclosing free sphere, elliptic estimates improve this to Cauchy convergence, so the outgoing Green formula and Rellich identify the limit with the exact reference in the far zone. Unique continuation in the connected exterior of \(\overline B_*\) identifies it with the continued reference on the full free measuring collar. The actual candidate traces and gradients converge uniformly there by interior elliptic estimates. A subsequence of centers converges in the compact smaller core. Passing the inequality \(M_{3/2}(c_j)\ge V(f_j)\) to the limit contradicts the certified bound at the limiting center. Direct far-field continuity transfers at least half the gap to sufficiently small perturbations of the reference. This measured statement uses the smaller core to keep a fixed free collar even for sequences of data that approach, but never exactly equal, the reference datum.

The [affine multiplier](affine-flow-comparisons-at-six.md) uses the same gap to exclude further reentrant walls. The [core and tail intervals](../experiments/triaxial-k6-morawetz-inputs.txt) and [Linux checks](../experiments/devcloud/README.md) record the numerical inputs.
