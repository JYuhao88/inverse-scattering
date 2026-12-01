# Factorial angular estimates and complex continuation for a triaxial ellipsoid

Let a sound-soft triaxial ellipsoid have squared semiaxes \(s_b^2+\beta_1,s_b^2+\beta_2,s_b^2\), where \(s_b>0\) and \(\beta_1>\beta_2>0\). Center it at the origin and use its orthonormal principal frame. Fix one wavenumber \(k>0\) and a real unit incident direction \(d\). In the angular sphere write
\[
 X(r,\omega)=(\sqrt{r^2+\beta_1}\,\omega_1,
               \sqrt{r^2+\beta_2}\,\omega_2,r\omega_3),\qquad r>0.
\]
The goal is an outgoing estimate for the *physical* scattered field \(V\) in the complexification. Set
\[
 r(q)=\frac{\sqrt{\beta_1}}2(q-q^{-1}),\quad |q|>1,\qquad
 a_j(q)=r(q)\sqrt{1+\beta_j/r(q)^2}\quad(j=1,2),
\]
where the inner square root is principal, and put \(a_3(q)=r(q)\). The Joukowski map takes \(|q|>1\) biholomorphically to the complement of the closed segment \(i[-\sqrt{\beta_1},\sqrt{\beta_1}]\). In particular \(r\ne0\), and the argument of either square root is off its principal cut. On real \(q>1\) the three factors are the positive physical chart factors. In the following estimate, \(E,G\) can be any holomorphic vectors on \(|q|>1\) with
\[
 E\cdot E=G\cdot G=1,\qquad E\cdot G=0,
 \qquad \sup_{|q|\ge q_0}(\|E(q)\|+\|G(q)\|)<\infty
\]
for every \(q_0>1\). The dots here are complex bilinear, and the norms are Hermitian. For the physical meridian interpretation take \(E,G\) real on the positive real ray, or equivalently compatible with \(q\mapsto\bar q\). For \(t\in\mathbb C^\times\) put
\[
 \omega(q,t)=E(q)\frac{t+t^{-1}}2
                  +G(q)\frac{t-t^{-1}}{2i},
 \qquad T_*=\max(|t|,|t|^{-1}).
\]
The continued field is holomorphic for \(|q|>1,\ t\ne0\), agrees with the actual physical scattered field on real exterior charts, and satisfies
\[
       |V(q,t)|\ \le\ \frac{C}{|q|}
                   \exp\bigl(-k\,\operatorname{Im}r(q)+CT_*\bigr)
             \quad (|q|\ge q_0>1).
       \tag{1}
\]
Here \(C\) can depend on \(q_0\), the fixed geometry, the frequency and the indicated frame bound. In fact the field has a jointly holomorphic extension on \(|q|>1\) times the complex unit quadric, before restriction to a meridian. The proof uses the same outgoing radial normalization as the [spheroidal estimate](spheroidal-oblique-projection.md#complex-meridian-growth-of-the-reference-field).

## The joint basis and its exact factorial tails

Set \(\alpha_3=0,\ \alpha_j=-\beta_j\) for \(j=1,2\) and \(\lambda=r^2\). The [global confocal separation](confocal-scattering-commutation.md#global-angular-operators) gives commuting symmetric operators \(T=-\Delta_{S^2}/4+P\) and \(H\) on \(S^2\). The real multiplication potential \(P\) has degree at most two. The principal quadratic form coefficients of \(H\) and its potential are bounded. Choose a real orthonormal joint basis \(Y_{\ell h}\) by first ordering the eigenvalues of \(T\) and then diagonalizing \(H\) in each \(T\)-eigenspace. Pair the ordered eigenvalues with the ordered round eigenvalues \(\ell(\ell+1)/4\), including their \(2\ell+1\) multiplicities. This labels the basis by \(\ell\ge0,\ 1\le h\le 2\ell+1\), even if a degenerate eigenspace has labels from different round levels. If the joint eigenvalues are \((\tau,\eta)\), min–max gives
\[
 |\tau-\ell(\ell+1)/4|\le\|P\|_\infty,\qquad
 |\eta|\le C(\ell+1)^2 .
\]
The second bound follows by pairing the quadratic form of \(H\) with its normalized eigenfunction and controlling its gradient by the energy identity for \(T\). Each fixed Sobolev norm of the angular modes grows at most polynomially in \(\ell+1\) by elliptic estimates for \(T\).

Use \(P_{\le j},P_{\ge j},P_j\) for the standard round harmonic projections to degrees at most, at least or equal to \(j\), respectively. Multiplication by a degree-two polynomial has band width two. For completeness, it maps degrees at most \(j\) into degrees at most \(j+2\) because restrictions of polynomials of a fixed maximal degree are spanned by the corresponding round degrees. Symmetry of multiplication then gives the other half of the band. Projecting the equation for \(Y=Y_{\ell h}\) and inverting the shifted round Laplacian gives
\[
\begin{aligned}
 \|P_{\le j}Y\|_2
 &\le \frac{\|P\|_\infty}{\tau-j(j+1)/4}\|P_{\le j+2}Y\|_2
        &&\text{if }\tau>j(j+1)/4,\\
 \|P_{\ge j}Y\|_2
 &\le \frac{\|P\|_\infty}{j(j+1)/4-\tau}\|P_{\ge j-2}Y\|_2
        &&\text{if }\tau<j(j+1)/4.
\end{aligned}
\]
On the appropriate side of \(\ell\), the denominator is at least \(|j-\ell|^2/8\) when \(|j-\ell|\) exceeds a fixed threshold, since the unperturbed difference has magnitude \(|j-\ell|(j+\ell+1)/4\). Use either bound repeatedly, in steps of two, stopping below the threshold with projection norm at most one. The product of the squares of every other positive integer from \(m=|j-\ell|\) down to 1 or 2 is at least \(m!\), by pairing consecutive integers. Removing a fixed number of bottom factors changes only a constant. Thus there are fixed \(C,B\ge1\) with
\[
 \|P_jY_{\ell h}\|_2\le C B^{|j-\ell|}/|j-\ell|!,
 \tag{2}
\]
with the same estimate for \(P_{\le j}\) when \(j\le\ell\) and for \(P_{\ge j}\) when \(j\ge\ell\). The constants are uniform in \(h\). The discrete iteration is the same as for [the kernel-checked spheroidal factorial bound](../InverseScattering/SpheroidalAngularTail.lean).

## Complex angular evaluation

Let \(Q=\{\omega\in\mathbb C^3:\omega\cdot\omega=1\}\). Extend each round harmonic to its homogeneous harmonic polynomial and restrict it to \(Q\). In a real orthonormal degree-\(j\) basis \(S_{jm}\), the addition theorem says
\[
 \sum_m S_{jm}(\omega)S_{jm}(\zeta)
      =\frac{2j+1}{4\pi}\mathsf P_j(\omega\cdot\zeta).
\]
The identity extends to \(Q\times Q\) by applying the holomorphic identity theorem successively in real-sphere charts for both variables. The real sphere is a maximally totally real real-analytic submanifold there, and \(Q\) is connected. With \(\zeta=\bar\omega\) the sum is a sum of squared moduli and the scalar argument \(x=\|\omega\|^2\) is real and at least one. Rodrigues' formula and Leibniz give
\[
  |\mathsf P_j(x)|\le 2^{-j}(x+1)^j\sum_{a=0}^j\binom ja^2
                   \le (4x)^j,\qquad x\ge1 .
\]
Hence any degree-\(j\) block \(u_j\) satisfies \(|u_j(\omega)|\le C\sqrt{2j+1}(2\|\omega\|)^j\|u_j\|_2\). The estimate is valid for complex coefficients in the real harmonic basis. Applying (2), letting \(A=C_0\max(1,\|\omega\|)\ge1\), and absorbing the square-root factor in \(C_0^j\), gives
\[
 \sum_{j\ge0} |(P_jY_{\ell h})(\omega)|
       \le C A^\ell\left(\sum_{m\ge0}\frac{(B/A)^m}{m!}
                        +\sum_{m\ge0}\frac{(BA)^m}{m!}\right)
       \le C A^\ell e^{CA}.
 \tag{3}
\]
The angular extension therefore converges normally on \(Q\). In particular \(A\le C T_*\) for the moving meridian on \(|q|\ge q_0\), which gives \(|Y_{\ell h}(\omega(q,t))|\le C(C_1T_*)^\ell e^{C_2 T_*}\). No assumption about a fixed real meridian is needed for this bound. [Spherical harmonic addition theorem, DLMF 14.30.9](https://dlmf.nist.gov/14.30.E9) · [Rodrigues' formula](https://dlmf.nist.gov/18.5.iii)

## Physical boundary data and radial continuation

The actual incident trace is \(\exp(ikd\cdot X(s_b,\omega))\). The degree-\(j\) Taylor term of the exponential is a polynomial of degree at most \(j\) and has \(L^2\) norm at most \(C B_1^j/j!\). For \(j\le\ell\), pair it with the low projection bound in (2). Summing the resulting binomial convolution gives \(C(B+B_1)^\ell/\ell!\). For \(j>\ell\), use \(\|Y_{\ell h}\|_2=1\) and the absolute Taylor tail to get \(C B_1^\ell/\ell!\) after enlarging a constant. Thus the actual scattered Dirichlet coefficient at the wall is bounded by \(C B_2^\ell/\ell!\).

The same factorial order holds for the scattered radial derivative at the wall. To see this in the physical problem, let \(M_b=\operatorname{diag}(\sqrt{s_b^2+\beta_1},\sqrt{s_b^2+\beta_2},s_b)\). The coordinate derivative \(\partial_\lambda X=M_b^{-1}\omega/2\) is normal to the wall. The wall measure divided by its length is \(2\det M_b\,d\omega\). Therefore the outgoing Dirichlet-to-Neumann map reading \(\partial_\lambda\) in the chart is diagonal in \(Y_{\ell h}\), with diagonal entry bounded by \(C\|Y_{\ell h}\|_{H^{1/2}}^2\). For diagonality solve with one basis function as Dirichlet datum and project on any other. The projection is an outgoing separated mode. On real large confocal slices \(|X|=r+O(r^{-1})\), \(X/|X|=\omega+O(r^{-2})\), and the differentiated outgoing far-field expansion gives the outgoing radial asymptotics uniformly in angle before projection. Reconstruction of the fixed mode gives the physical Sommerfeld condition, since along real physical rays the chart angle varies with derivative \(O(r^{-3})\). Zero Dirichlet data then give zero mode by exterior uniqueness. This also applies within repeated joint eigenspaces. The diagonal bound follows from the bounded fixed-frequency \(H^{1/2}\to H^{-1/2}\) Dirichlet-to-Neumann pairing with the same mode. Since angular Sobolev norms have polynomial bounds, applying the diagonal map to the actual scattered datum costs only an enlargement of the base in the factorial estimate. The factor \(2s_b\) passes from the \(\lambda\)- to the \(r\)-derivative. [Exterior Dirichlet-to-Neumann estimate](https://arxiv.org/abs/1504.01037) · [Detailed real-chart pairing](triaxial-focal-disk.md#superexponential-decay-of-the-physical-wall-data)

In \(r\) the projected scattered coefficient solves
\[
 D(r)v''+\tfrac12D'(r)v'
        +(k^2 r^4-4r^2\tau+4\eta)v=0,\quad
 D(r)=(r^2+\beta_1)(r^2+\beta_2).
 \tag{4}
\]
This is the signed-coordinate equation from the confocal identity. The zeros of \(D\) are on the removed imaginary segment. In \(q\), \(r'(q)\ne0\) on \(|q|>1\), so the equation has holomorphic coefficients there. On any compact paths in this domain the first-order system for \((v,v_r/(\ell+1))\) has coefficient norm at most \(C(\ell+1)\) when using \(q\) as path variable. Fix \(q_0>1\), join the physical wall point \(q_b\) to the circle \(|q|=q_0\) and then follow that circle, with bounded path lengths. The growth cost is at most \(e^{C(\ell+1)}\) uniformly there. This yields \(C B_3^\ell/\ell!\) on that circle for the continued coefficient. [Regular radial substitution checked in Lean](../InverseScattering/TriaxialFocalDisk.lean)

For single-valuedness and a bound throughout the exterior of the circle, use the actual compact-wall layer representation. With real unit \(\omega\) and real source \(y\) in the compact wall, complex squared distances at large \(q\) satisfy
\[
 (X(q,\omega)-y)\cdot(X(q,\omega)-y)
        =r(q)^2\bigl(1-2\omega\cdot y/r(q)+O(r(q)^{-2})\bigr)
\]
uniformly in \(\omega,y\). The quotient is holomorphic in \(q^{-1}\) through zero. Its square root near one selects the physical branch after multiplication by \(r(q)\), by agreement on the positive real ray. The distance minus \(r(q)\) and \(q\) divided by the distance both extend holomorphically through \(q^{-1}=0\), uniformly on these real compact integration sets. Consequently \(q e^{-ik r(q)}\) times the *outgoing layer* is holomorphic in \(q^{-1}\) through zero, even after projection against any fixed \(Y_{\ell h}\). The proof uses the outgoing kernel \(e^{ik\sqrt{(\cdot-y)^2}}/(4\pi\sqrt{(\cdot-y)^2})\) only near complex radial infinity for real angular values, and preserves the actual physical wall density.

Thus the radial solution has trivial monodromy around a large circle. Such a circle generates the fundamental group of \(|q|>1\), so analytic ODE continuation gives a single-valued coefficient \(v_{\ell h}\) everywhere on that radial domain. Its normalization \(q e^{-ik r(q)}v_{\ell h}\) is holomorphic at infinity as well. Apply the maximum principle in the reciprocal coordinate to the circle estimate to conclude
\[
 |v_{\ell h}(q)|\le \frac{C B_4^\ell}{\ell!\,|q|}
                      e^{-k\operatorname{Im}r(q)},\qquad |q|\ge q_0.
 \tag{5}
\]
[Physical outgoing Green representation, Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

For general \((q,\omega)\) in the product domain the series \(\sum_{\ell,h} v_{\ell h}(q)Y_{\ell h}(\omega)\) converges normally by (3) and (5), hence is holomorphic there. It agrees with the physical scattered field on real exterior slices by completeness. Inserting the meridian bound after (3), the remaining sum over \(\ell\) is bounded by \(C(1+T_*)e^{C T_*}\), since exactly \(2\ell+1\) labels were assigned to degree \(\ell\). Absorbing \(1+T_*\) into the exponential proves (1). The reflected field in these coordinates is obtained by conjugating both \(q\) and the angular vector. For real-compatible frames it is therefore \(V^\#(q,t)=\overline{V(\bar q,1/\bar t)}\), with the same estimate and the opposite sign of \(\operatorname{Im}r(q)\).
