# A physical lower bound for local capacity at a triply resonant pocket

Let the reference ball be \(B_b(c)\), and let \(P=B_s(p)\) be a spherical pocket with \(c\notin\overline P\). Write \(\kappa\) for the first positive zero of \(j_1\). Consider smooth sound-soft solids \(D_j,C_j\) with connected exteriors, with \(D_j\) squeezed between \(B_{b-\epsilon_j}(c)\) and \(B_{b+\epsilon_j}(c)\), and \(\overline C_j\) confined to the \(\epsilon_j\)-neighborhood of \(\partial P\), where \(\epsilon_j\to0\). Suppose \(k_j\to k_*=\kappa/s\) and their full complex far fields for the **same** single traveling wave, of any directions \(d_j\), tend to one another in \(L^2(S^2)\). With Newtonian capacity normalized by \(\operatorname{cap}(\overline B_r)=r\), there is a constant \(c_s>0\) such that
\[
 \liminf_{j\to\infty}\ \inf_{y\in\partial P}
     \frac{\operatorname{cap}(\overline C_j\cap\overline B_r(y))}{r}
 \ \ge c_s \qquad(0<r\le s/4).
 \tag{1}
\]
Here \(r\) is fixed before taking the limit. The comparison requires no symmetry. The upper bound for the displayed quotient is one by monotonicity.

## Strong convergence of the two normalized phases

Use the [off-center pocket argument](near-ball-off-center-pocket-resonance.md) on any subsequence, extracting further subsequences as needed. The two real normalized phase fields \(v_{i,j}\), extended by zero inside \(C_j\), converge weakly in \(H^1\) and strongly in \(L^2\) on the enclosing ball. Their limits vanish outside \(P\) and are orthonormal real eigenfunctions of the first dipole level inside \(P\). Each normalized sequence converges to zero with its first derivatives on a smaller free enclosing sphere \(S\), by interior Helmholtz regularity. Let \(B'\) be the ball bounded by \(S\) strictly containing \(\overline P\). Green's identity on the actual comparison exterior inside \(S\) gives
\[
 \int_{B'}|\nabla v_{i,j}|^2
    = k_j^2\int_{B'}|v_{i,j}|^2 +\int_S v_{i,j}\,\partial_\nu v_{i,j}
      \longrightarrow k_*^2 = \int_{B'}|\nabla v_i|^2 .
\]
Thus the gradients converge strongly in \(L^2(B')\). The zero extension of each limiting dipole has no jump in value across the pocket wall.

Inside \(P\), write
\[
 v_i(x)=N_s j_1(k_*|x-p|)\,a_i\cdot\widehat{x-p},\qquad i=1,2 ,
\]
where \(N_s>0\) is fixed by normalization and \(a_1,a_2\) are orthonormal real unit vectors. Rotational invariance of the volume integral gives this common normalization. The outward Neumann traces are \(h_s(a_i\cdot\omega)\) at \(p+s\omega\), where \(h_s=N_sk_*j'_1(\kappa)\ne0\) by simplicity of the radial root. Choose \(B'\) large enough to contain all the test balls below.

## Wall flux and the capacity of a local piece of the actual solid

Fix \(y=p+s\omega_0\), \(0<r\le s/4\), and put \(A^2=\sum_i(a_i\cdot\omega_0)^2\), so \(0\le A\le1\). Choose a nonnegative smooth cutoff \(\chi\) supported in \(B_r(y)\), equal to one on \(B_{r/2}(y)\), with \(|\nabla\chi|\le C/r\) and \(0\le\chi\le1\). Define \(\varphi_i(x)=\chi(x)a_i\cdot(x-p)/s\). Their bounds are
\[
 \|\varphi_i\|_\infty+r\|\nabla\varphi_i\|_\infty
      \le C(A+r/s),\qquad
 \|\nabla v_i\|_{L^2(B_r(y))}+k_*^2 r\|v_i\|_{L^2(B_r(y))}
      \le C_s r^{3/2}(A+r/s).
 \tag{2}
\]
For the second bound, the radial factor vanishes at \(s\) and is \(O_s(r)\) on the interior part of this ball. Its derivative is bounded there, the angular linear factor is \(O(A+r/s)\), and the derivative of the unit radial direction is \(O(1/s)\). The gradients of the extensions vanish outside \(P\).

Writing \(B_k(v,\varphi)=\int (\nabla v\cdot\nabla\varphi-k^2v\varphi)\), integration in \(P\) yields
\[
 \left|\sum_i B_{k_*}(v_i,\varphi_i)\right|
  = |h_s|\int_{\partial P}\chi\,\sum_i(a_i\cdot\omega)^2\,dS
  \ge c'_s r^2\big[A^2+(r/s)^2\big].
 \tag{3}
\]
For the last inequality integrate just over the cap of chord radius \(r/2\). Put \(u=r^2/(8s^2)\) and \(t=\omega\cdot\omega_0\). The azimuthal average of the sum of squares is \(A^2 t^2+(2-A^2)(1-t^2)/2\). Integrating it against \(2\pi s^2dt\) from \(1-u\) to \(1\) gives (3), including the case when both traces vanish at the cap center.

The scalar integral lower bound used here is [formalized in Lean](../InverseScattering/PocketDipoleCapMoment.lean). Its two terms control the value at the cap center and the variation across the cap, respectively.

Write \(K_j=\overline C_j\cap\overline B_r(y)\). For each \(j\), choose a compactly supported Sobolev cutoff \(\zeta_j\) equal to one in a neighborhood of \(K_j\) with \(0\le\zeta_j\le1\) and \(\|\nabla\zeta_j\|_2^2\le 4\pi(\operatorname{cap}(K_j)+o(1))\), by the energy definition of capacity and truncation. The whole-space Sobolev inequality and Hölder give \(\|\zeta_j\|_{L^2(B_r(y))}\le C r\|\nabla\zeta_j\|_2\). The test \(\varphi_i(1-\zeta_j)\) vanishes near the comparison solid on its support, so the actual homogeneous Helmholtz equation gives
\[
 B_{k_j}(v_{i,j},\varphi_i)=B_{k_j}(v_{i,j},\varphi_i\zeta_j).
\]
Use Cauchy–Schwarz in \(B_r(y)\), the product rule, the cutoff norm, and the strong convergence of the normalized fields. From (2) the absolute value of the limiting sum is at most
\[
 C_s r^{3/2}(A+r/s)^2
       \liminf_j\operatorname{cap}(K_j)^{1/2},
\]
taking a subsequence attaining the lower limit. With (3) and \(A^2+(r/s)^2\ge(A+r/s)^2/2\), this proves the fixed-center bound \(c_s r\) for capacity. To handle moving centers \(y_j\), choose a convergent subsequence with limit \(y\). Then \(\overline B_{r/2}(y)\subset\overline B_r(y_j)\) eventually. Apply the fixed-center proof at radius \(r/2\); its constants are independent of the dipole vectors, incidence, cap center and radius. This proves (1) with a smaller constant.

## A nonsymmetric crossing class through the first dipole

Take \(s=b/2,\ |p-c|=3b/4\) and fix \(0<r\le s/4\). Restrict to comparisons for which **some** \(y\in\partial P\) satisfies \(\operatorname{cap}(\overline C\cap\overline B_r(y))\le c_s r/2\). Then for a sufficiently small common geometric tolerance the measured \(L^2\) gap is positive and uniform over all directions throughout
\[
                         0<ks\le 23/4 .
\]
A violating sequence has, at positive limiting frequency, either total pocket multiplicity at most one or the first dipole. The former contradicts the off-center pocket theorem, and the latter contradicts (1). The first degree-two root exceeds \(23/4\) and all second radial roots are at least \(2\pi\). At zero the limiting carrier capacity is \(s<b\), giving a static gap. [Certified next-level bound](ball-dipole-collar-gap.md#comparing-a-dipole-with-the-two-physical-quadratures) · [Static and simple-resonance argument](near-ball-off-center-pocket-resonance.md)

The degree-two endpoint also has a short analytic check. For \(x=23/4\), put \(t=2\pi-x\). Then \(53/100<t<\pi/2\), and the formula for \(j_2(x)\) gives \(j_2(x)>0\) exactly when \(\tan t>276/481\). Integrating \(\tan' t=1+\tan^2 t\) twice as inequalities gives \(\tan t\ge t+t^3/3>53/100+(53/100)^3/3>276/481\). The degree-two second radial level is above \(2\pi\) by centrifugal comparison. Since the roots are simple and the function starts positive, \(23/4\) precedes its first root.

The condition measures how much of one fixed neighborhood the actual solid can occupy in capacity. It allows material everywhere along a fine mesh in that neighborhood. Its constant and the resulting measured gap are not evaluated numerically. The argument leaves open comparisons with positive capacity density on all such neighborhoods, and does not bound the density on radii shrinking with the comparison thickness.

Native Danus checked the strong energy convergence, the local flux and capacity estimates, moving cap centers, the frequency endpoint and the static case. [Signed review](../experiments/danus/signed-runs/pocket-dipole-capacity-density/receipt.json)
