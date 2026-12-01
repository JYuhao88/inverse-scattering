# A complex-disc certificate at the inner quartic north pole

Let \(D_c=\{r^2+z-c<r\}\), \(I_c=\{r^2+z-c<-r\}\), and \(r=|x|\). For every \(c\ge 10^{224}\) at \(k=6/\sqrt c\), and for either specified axial direction, there is no bounded smooth connected sound-soft comparison \(C\) with connected exterior satisfying all of the following:

- \(\overline C\subset D_c\) and its wall misses the nonnegative axis.
- Its wall has a star support margin \(h_0\ge \sqrt c/4\) about some center.
- Its full complex far field equals that of \(D_c\) for that wave.

The threshold is conservative. The proof tests the actual axial value a matching comparison would have, using a unit-ball Mie trial, the residual on the true outer wall, and one three-circle interpolation. The [physical branch transfer](quartic-inner-wall-transfer.md#other-parameters) requires a zero at the inner north pole under the first and third hypotheses, for every positive \(c,k\). The general weighted near-ball theorem independently covers sufficiently small perturbations in an analytic angular norm with implicit neighborhoods. [Complex-rotation neighborhood](near-ball-complex-rotations.md)

## Geometry and a trial on the true wall

Scale lengths by \(\sqrt c\) and set \(\epsilon=c^{-1/2}\). The normalized wavenumber is 6. The outer wall has radial profile
\[
 R^2-1=\epsilon R(1-\mu),\qquad \mu=z/r .
\]
Hence \(1\le R\le1+2\epsilon\) and \(|\nabla_{S^2}R|\le\epsilon\), since \(2R-\epsilon(1-\mu)=R+R^{-1}\). Its north pole is \(e_3\). Its whole solid lies in \(z\le1\): on the wall \(z=(1-r^2)/\epsilon+r\) decreases for \(r\ge1\), and the maximum height is attained on the wall. The inner pole is \(a e_3\) with \(a=\sqrt{1+\epsilon^2}-\epsilon\in[1-\epsilon,1)\). For \(\epsilon\le1/64\), the outer radius is below \(9/8\).

Matching implies that the comparison is axial. Averaging its support center with its half-turn image gives an axial center \(b_C=-d_C e_3\) with the same normalized margin \(h\ge1/4\). Any point \(w\) in the ball \(B_h(b_C)\) has strictly positive wall support, since \((q-w)\cdot\nu_C(q)\ge h-|w-b_C|>0\). Such a point is interior. A wall point violates the strict inequality at itself, and a point outside the closed comparison violates it at a nearest wall point, since the vector from that wall point towards \(w\) is a positive outward normal. Along each ray out of \(w\), the strict support gives positive outward normal derivative at every boundary crossing. All crossings are transverse exits. A ray cannot re-enter. Thus \([w,y]\subset\overline C\) for every \(y\in\overline C\), including a wall endpoint by closure. The nonnegative axis is outside \(\overline C\), since it avoids the wall and connects to arbitrarily far points along the axis. Hence \(0<d_C<9/8\). If \(y=(y_\perp,z)\in\overline C\) had \(z>0\) and \(|y_\perp|<(h/d_C)z\), the point \(w=(-(d_C/z)y_\perp,-d_C)\) would be in \(B_h(b_C)\), and its segment to \(y\) would contain the origin. This contradicts axial avoidance. Consequently the cone \(\rho<(2/9)z,\ z>0\) misses the closed comparison.

In physical units the margin hypothesis is \(h_0\ge\sqrt c/4\), so the uniform cone slope \(\beta=h_0/(1+\sqrt{1+c})\) is bounded below by \(2/9\) throughout \(\epsilon\le1/64\). This lower bound holds without the stronger smallness condition \(\epsilon\le10^{-112}\) used in error interpolation. The uniform physical Neumann mass estimate is
\[
 \|g_C\|_1\le 8\pi(9/8)^3(1+24(9/8))\,16=5103\pi<20000
\]
using volume at most \((4\pi/3)(9/8)^3\) and star-centered radius at most \(2(9/8)\). [Common cone and physical pressure](return-free-axial-cone.md)

Write \(B_\sigma\) for the exact unit-ball traveling total, \(\sigma=\pm1\). Its Mie expansion at a fixed real angle \(\mu\) continues in the radial variable \(\zeta\ne0\). It has \(|B_\sigma|\le M_B=10^9\) for \(15/16\le|\zeta|\le19/16,\ |\operatorname{Im}\zeta|\le1/8\), uniformly in real \(|\mu|\le1\). In fact the scattered term of degree \(\ell\) is
\[
 -(2\ell+1)(i\sigma)^\ell j_\ell(6)\,
     \frac{h_\ell(6\zeta)}{h_\ell(6)}P_\ell(\mu).
\]
Here \(h_\ell=h_\ell^{(1)}\). The positive square sum at real argument gives \(|h_\ell(6)|\ge (2\ell-1)!!/6^{\ell+1}\). In the finite Hankel polynomial the coefficients \(c_{\ell,m}=(\ell+m)!/[m!(\ell-m)!2^m]\) obey \(c_{\ell,m-1}/c_{\ell,m}\le 1/(\ell-m+1)\). Summing backwards from its top coefficient bounds the radial quotient by \(e^{6(|\zeta|+|\operatorname{Im}\zeta|)}|\zeta|^{-\ell-1}\). Also \(|j_\ell(6)|\le6^\ell/(2\ell+1)!!\le6^\ell/\ell!\) by the integral representation. Thus the continued total is normally convergent and bounded by
\[
 e^{6|\operatorname{Im}\zeta|}
 +\frac{1+12/|\zeta|}{|\zeta|}
       e^{6(|\zeta|+|\operatorname{Im}\zeta|+1/|\zeta|)} < M_B.
\]
Use \(|P_\ell(\mu)|\le1\); the second prefactor is below 16, its exponent is below 15, and \(e<3\). Radial Cauchy at radius \(1/32\) along \(1\le r\le1+2\epsilon\) gives \(|\partial_r B_\sigma|\le32M_B\). Because \(B_\sigma(1,\mu)=0\), its residual \(f\) on the normalized outer wall satisfies \(\|f\|_\infty\le64 M_B\epsilon\). [Hankel polynomials and positive square sum](https://dlmf.nist.gov/10.49) · [Bessel integral](https://dlmf.nist.gov/10.54.E1)

## A complex reciprocal seed

Set \(b=17/16\) as an axial observation coordinate. On \(|z-b|\le1/64\), the real height is at least \(3/64\) above the support plane and the imaginary height has modulus at most \(1/64\). For any real source \(y\), write \(d_y=|(\operatorname{Re}z)e_3-y|\) and \(Q_y=(ze_3-y)\cdot(ze_3-y)\) using the bilinear dot product. If \(d_y>|\operatorname{Im}z|\), the principal square root satisfies
\[
 |\sqrt{Q_y}|\ge\sqrt{d_y^2-|\operatorname{Im}z|^2},\qquad
 |\operatorname{Im}\sqrt{Q_y}|\le|\operatorname{Im}z|.
\]
For the second inequality, square \(|Q_y|\le d_y^2+|\operatorname{Im}z|^2\) using \(|\operatorname{Re}z-y_3|\le d_y\), then use \(2(\operatorname{Im}\sqrt{Q_y})^2=|Q_y|-\operatorname{Re}Q_y\). For sources on or inside the normalized outer wall, \(|\sqrt{Q_y}|>1/32\) throughout the seed disk. The kernel \(\Phi_z(y)=e^{6i\sqrt{Q_y}}/(4\pi\sqrt{Q_y})\) is therefore jointly smooth in the real source and holomorphic in observation \(z\) near the disk. It solves Helmholtz in the source variable inside the outer wall, by the real identity and continuation in \(z\).

The weighted reciprocal error estimate extends to this disk. Solve the outgoing correction with datum \(-\Phi_z\) on the normalized outer wall. The correction and its Neumann trace depend holomorphically on \(z\) by bounded linearity of the fixed Dirichlet solution operator for smooth data and its trace. The inside/outside single-layer gluing and the Morawetz–Ludwig inequality apply at each complex \(z\), since they use the incident kernel only inside the real solid and on its boundary. The bilinear point representation extends from the real interval by holomorphy, giving \(|U_D(ze_3)-B_\sigma(z,1)|\le2\|f/\sqrt w\|_2\|M\Phi_z/\sqrt w\|_2\) with \(w=y\cdot\nu\), \(M=y\cdot\nabla+1-6i|y|\). Here the physical total \(U_D\) in the disk means its locally continued axial layer. [Weighted reciprocity and multiplier](reciprocal-point-error.md#weighted-reciprocity-and-a-scalar-point-source-bound)

The boundary weight has total mass \(\int_{\partial D_c}dS/w=\int_{S^2}(R+|\nabla R|^2/R)d\omega<8\pi\) in the normalized variables. Moreover \(|\Phi_z|<64/(4\pi)\), \(\|ze_3-y\|<3\), and \(|\nabla_y\Phi_z|\le(6+32)96|\Phi_z|\). Therefore
\[
 |M\Phi_z|<5000\cdot64/(4\pi),\qquad
 |U_D(ze_3)-B_\sigma(z,1)|<10^8\|f\|_\infty<10^{20}\epsilon .
\]
A hypothetical comparison's physical total equals \(U_D\) on the real seed interval by Rellich and continuation in the exterior of the strictly enclosing reference. The equality extends throughout the seed disk.

## Derivative interpolation

The candidate and trial are holomorphic near \(|z-b|\le1/8\). Its real heights are at least \(15/16\), at distance at least \((15/16)(2/\sqrt{85})>1/5\) from the complement of the cone. Imaginary heights have modulus at most \(1/8\). The square-root bounds give \(|\sqrt{Q_y}|>3/20\) for the candidate sources and \(|\operatorname{Im}\sqrt{Q_y}|\le1/8\). The candidate's physical single layer gives
\[
 |U_C(ze_3)|\le e^{6/8}\left(1+\frac{20000}{4\pi(3/20)}\right)<10^9.
\]
For \(E(z)=U_C(ze_3)-B_\sigma(z,1)\), interpolate between the radii \(1/64,1/8\) at radius \(3/32\). Hadamard's inequality gives seed exponent \(\alpha=\log(4/3)/\log8>1/8\) by \(4^8>8\cdot3^8\). For \(\epsilon\le10^{-112}\),
\[
 \sup_{|z-b|\le3/32}|E(z)|\le
 2\cdot10^9\left(\frac{10^{20}\epsilon}{2\cdot10^9}\right)^{1/8}.
\]
Every point of \([a,1]\) is within \(5/64\) of \(b\). Cauchy at radius \(1/64\) gives \(\sup_{[a,1]}|E'|<1/20\). Its second-derivative formula also gives \(\sup_{[a,1]}|B_\sigma'(t,1)-B_\sigma'(1,1)|\le2M_B64^2\epsilon<1/20\).

At the unit-ball north pole,
\[
 B_\sigma'(1,1)=-\frac i6\sum_{\ell\ge0}
                   \frac{(2\ell+1)(i\sigma)^\ell}{h_\ell(6)}
\]
This follows by differentiation and \(j_\ell h_\ell'-j_\ell' h_\ell=i/6^2\) at argument 6. Both derivative moduli exceed \(1/2\), as shown by the integer certificate below. The [Arb checker](../experiments/certify_quartic_axial_derivative.py) independently confirms the bound with a longer truncation. [Wronskian identity](https://dlmf.nist.gov/10.50.E1)

### Exact rational enclosure of the two derivatives

Normalize by \(Z_\ell=6^\ell h_\ell(6)/h_0(6)=A_\ell+iB_\ell\). The Hankel recurrence gives \(Z_0=1,\ Z_1=1-6i\) and
\[
 Z_{\ell+1}=(2\ell+1)Z_\ell-36Z_{\ell-1}.
\]
After multiplication by the unit scalar \(e^{6i}\), the partial derivative for the plus sign at cutoff 18 is
\[
 S_+=\sum_{\ell=0}^{18} \frac{(2\ell+1)6^\ell i^\ell\overline{Z_\ell}}
                                      {A_\ell^2+B_\ell^2}.
\]
For \(S_-\) multiply each term by \((-1)^\ell\). In the following table, \(F_\ell,G_\ell\) are the lower integer endpoints of the real and imaginary parts of each term of \(10^6 S_+\); each upper endpoint is obtained by adding one. To verify the entries, set \(N=A_\ell^2+B_\ell^2\) and \(L=10^6(2\ell+1)6^\ell\). In succession modulo four, take \((u,v)=(A,-B),(B,A),(-A,B),(-B,-A)\), with \(A=A_\ell,B=B_\ell\). The integer checks in each row are
\[
              0\le Lu-NF_\ell<N,\qquad 0\le Lv-NG_\ell<N .
\]
For instance at \(\ell=1\), \(N=37\), and the two remainders are \(3,18\). This provides bounds solely by recurrence, products, and integer comparisons.

| \(\ell\) | \(A_\ell\) | \(B_\ell\) | \(F_\ell\) | \(G_\ell\) |
|---:|---:|---:|---:|---:|
| 0 | 1 | 0 | 1000000 | 0 |
| 1 | 1 | -6 | -2918919 | 486486 |
| 2 | -33 | -18 | 4203821 | -2292994 |
| 3 | -201 | 126 | -3385256 | 5400287 |
| 4 | -219 | 1530 | -1069303 | -7470473 |
| 5 | 5265 | 9234 | 6990534 | 3985831 |
| 6 | 65799 | 46494 | -6148160 | 4344329 |
| 7 | 665847 | 271998 | -2207719 | -5404463 |
| 8 | 7618941 | 2406186 | 3407801 | -1076240 |
| 9 | 105551505 | 31113234 | 491978 | 1669035 |
| 10 | 1731196719 | 504528750 | -676056 | 197025 |
| 11 | 32555276919 | 9475027326 | -68773 | -236297 |
| 12 | 686448287253 | 199762593498 | 73087 | -21270 |
| 13 | 15989217212241 | 4652963853714 | 5917 | 20332 |
| 14 | 406996726389399 | 118438570684350 | -5148 | 1498 |
| 15 | 11227293245651895 | 3267211851112446 | -349 | -1197 |
| 16 | 333394208465190381 | 97019778839849226 | 257 | -75 |
| 17 | 10597826322507814353 | 3084033075074976402 | 14 | 51 |
| 18 | 358921729783026648639 | 104448445589389601934 | -10 | 2 |

The lower-endpoint sums for \(10^6 S_+\) are \(-306284,-398133\). Adding 19 gives upper endpoints \(-306265,-398114\), so \(\operatorname{Re}S_+<-306/1000,\ \operatorname{Im}S_+<-398/1000\). In particular \(10^6|S_+|^2>306^2+398^2=252040>501^2\). For \(10^6\operatorname{Re}S_-\), the sum of even row floors is \(786289\), and the sum of the nine odd row floors is \(-1092573\), giving the lower bound \(786289-(-1092573+9)=1878853\).

The positive Hankel square sum bounds the omitted modulus in either derivative by the sum of \(a_\ell=(2\ell+1)6^\ell/(2\ell-1)!!\), \(\ell\ge19\). Its ratios \(6(2\ell+3)/(2\ell+1)^2\) decrease and are below \(1/2\) there. The full tail is thus at most
\[
  2a_{19}=\frac{47530059720818688}{8200794532637891559375}
                         <\frac1{1000}.
\]
Combining with \(|S_\sigma|>501/1000\) for both signs proves the asserted strict \(1/2\) bound. [Hankel recurrence](https://dlmf.nist.gov/10.51.E1)

The independent Lean module checks both finite complex sums in \`quarticPoleSum_pos_bound\` and \`quarticPoleSum_neg_bound\`, and the infinite scalar majorant in \`quarticPoleFactorialTail_tsum_lt_one_thousandth\`. The Hankel identification and the scattering/continuation steps are the paper argument above. [Lean certificate](../InverseScattering/QuarticPoleRational.lean) · [DevCloud axiom audit](../experiments/devcloud/20261201T210814Z-8a5e9a2f/lean-target-axioms.log)

Rotate the phase by \(\overline{B_\sigma'(1,1)}/|B_\sigma'(1,1)|\). The real part of the resulting axial derivative of \(U_C\) exceeds \(1/4\) along \([a,1]\). The exact outer-pole matching identity is \(U_C(e_3)=0\). Integration thus gives \(|U_C(ae_3)|>(1-a)/4>0\), contrary to physical transfer. Using the exact outer-pole value allows the interpolated derivative error to be compared with a fixed margin despite \(1-a\to0\). The normalized outer body contains the unit ball, whose \(\lambda_2<36\) by the \(\ell=1\) solution of \(\tan t=t\) in \((\pi,3\pi/2)\). Thus the test based solely on \(\lambda_2(D_c)>k^2\) does not supply this exclusion.

For a finite outgoing MFS trial \(T\), use its true-wall residual in the complex reciprocal bound. Suppose this gives an upper seed-disk error \(e_0\) and that the trial envelope and candidate physical layer give an upper outer-disk error \(M\ge e_0>0\). For concentric radii \(r_0<r_1<r_2\), put \(\alpha=\log(r_2/r_1)/\log(r_2/r_0)\). If every point of the pole interval has a disk of radius \(s>0\) inside the radius-\(r_1\) disk, then it suffices to certify
\[
 \inf_{t\in[a,1]}\operatorname{Re}(\xi T'(t))>
             s^{-1}M^{1-\alpha}e_0^\alpha
 \qquad (|\xi|=1).
\]
Here \(T\) is the trial total, so its derivative includes the known incident term. This condition proves strict signed derivative control as above. A chain of overlapping discs in the source-free cone can replace the one disc, with exponent loss at each step. The existing \(c=1,\ k=6\) outer-sphere certificate bounds a real separated error; it does not enclose the derivative on the longer pole interval. This result provides no \(c=1\) exclusion. [Existing outer barrier certificate](outer-quartic-confinement-at-six.md)

The exact checker ran on DevCloud with 192-bit Arb arithmetic. [Run log](../experiments/devcloud/20261201T204012Z-f47c25b2/run.log) · [Exit status](../experiments/devcloud/20261201T204012Z-f47c25b2/exit-code) · [Checker source hash](../experiments/devcloud/20261201T204012Z-f47c25b2/source-sha256)

## Why the existing six-wavenumber seed is insufficient

At \(c=1\) and \(h_0=1/4\), the common cone and the principal-root bound alone certify axial holomorphy in the wedge \(|\arg z|<A\), with \(A=\arctan(\beta/\sqrt{1+\beta^2})\), \(\beta=1/[4(1+\sqrt2)]\). In logarithmic coordinates this is a strip. An optimistic model for residual propagation places a full complex seed at \(\operatorname{Re}\log z=0\), i.e. at axial radius one, with an outer error envelope on the lateral edges of the left half-strip. At the test point \(a=\sqrt2-1\), the harmonic measure of the seed edge in that model is
\[
 \omega=\frac4\pi\arctan\exp\left(-\frac{\pi\log(1/a)}{2A}\right).
\]
Indeed this is the alternating sine-series expansion for the constant vertical-edge datum one, evaluated at the strip centerline and summed using the arctangent series. Thus even this ideal bounded-strip model places an exponent of order \(10^{-6}\) on the seed/outer-envelope ratio. A ratio of order \(10^{-10}\) propagated with that exponent is close to one. The real physical seed from the certified shifted sphere begins at axial height \(3/2\), giving still less leverage in this cone-based model. This measures the loss in that particular continuation scheme; it does not restrict approaches that can certify continuation on a larger domain.

One alternative for \(c=1\) would be a **weighted** angular error certificate for shifted multipoles, sufficient to sum their radial amplification all the way to the target shifted radius \(\sqrt2-1+7/10\). From the existing receiver radius \(11/5\), as the angular degree tends to infinity the amplification has exponential rate \(\log[(11/5)/(\sqrt2-1+7/10)]\). A compatible angular analyticity estimate on the true error, or an independent validated representation within that radius, is needed. The existing real-sphere residual bound alone does not supply such an estimate.

The native Danus [review](../experiments/danus/signed-runs/quartic-north-point-certificate/d47993303c019506.md) accepted the complete large-parameter argument using the written rational enclosure and source-free cone proof. Its text-only validation did not execute the Arb program. [Signed receipt and archived attempts](../experiments/danus/signed-runs/quartic-north-point-certificate/receipt.json)
