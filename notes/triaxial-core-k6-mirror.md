# An odd core test at \(k=6\) for mirror-invariant comparisons

Use the triaxial reference \(E\) with semiaxes \(3,2,1\), the affine radial deformation
\[
       \Gamma_\varepsilon
          =\{\operatorname{diag}(3,2,1)(1+\varepsilon\omega_1^2\omega_2^2)
                       \omega:\omega\in S^2\},
\]
and the incident direction \(d=(1,1,1)/\sqrt3\), now at \(k=6\). Let \(B\) be the same confocal core at \(r_0=9/25\). The [affine depth and confinement theorem](affine-radial-confocal-depth.md) applies at this prescribed positive wavenumber. It gives the actual continued core Cauchy data and puts every distinct same-data comparison compactly inside \(B\) for sufficiently small \(|\varepsilon|\). Here we additionally impose \(z\)-reflection invariance on the comparison, the same mirror already obeyed by \(\Gamma_\varepsilon\). This reflection need not preserve the incident direction.

For all sufficiently small \(|\varepsilon|\), the original single traveling-wave datum at \(k=6\) distinguishes \(\Gamma_\varepsilon\) from every distinct smooth sound-soft comparison invariant under \(z\mapsto-z\), subject to the exterior and wall hypotheses of the confinement theorem. The odd core form must be positive semidefinite at a match. The exact high-mode sign and an Arb enclosure give a strict upper bound of \(-340\) on its measured odd quadratic form for every unit real quadrature at the exact ellipsoid. For the real odd quadrature itself the upper bound sharpens to \(-370\). Both bounds persist for small \(\varepsilon\).

## One datum supplies the odd synthetic incidence under the common mirror

Write \(S(x',z)=(x',-z)\). Covariance of the physical scattering problem for either mirror-invariant solid gives
\[
                      A(\omega,Sd)=A(S\omega,d).
\]
Thus if the original single-wave datum agrees, the reflected-wave data agree as well. Subtract and divide by \(2i\). The two physical odd total fields for the input
\[
                    p_-(x)=e^{ikd'\cdot x'}\sin(kd_3 z)
\]
have the same far field. The operation uses the assumed comparator symmetry and the original measured observation function, with no extra illumination of an unknown obstacle. Both total fields are odd under \(S\) by direct uniqueness. The same is true of the core Cauchy data, with the normal pointing outward from \(B\). [Reflection covariance and fixed incidence](data-symmetry.md)

For an odd \(w\in H^1_0(B)\), use its zero at \(z=0\) and the endpoints of almost every vertical fiber. Each half-fiber has length at most \(r_0\). One-dimensional Dirichlet Poincaré, integrated in the two horizontal coordinates, gives
\[
                 \int_B|\nabla w|^2
                      \ge\frac{\pi^2}{r_0^2}\int_B|w|^2
                      >36\int_B|w|^2\qquad (w\ne0).
\]
Therefore the free filling at energy \(36\) is invertible in the odd sector, even if the full empty-core Dirichlet problem has a resonance in its even sector. For odd boundary data this filling solves the full weak equation by reflecting the tests and projecting them onto their odd parts. If the continued real quadrature data are \((f_j,g_j)\), \(j=1,2\), let \(v_j\) be these odd free fillings and let \(u_j\) be the actual odd inner quadratures in the core extended by zero through the comparator. Equality of the synthetic far fields identifies their Cauchy data near \(\partial B\). The same Green calculation as in the [core index test](confocal-core-index-test.md#the-index-of-a-measured-flux-defect) gives
\[
 Q^-_{ij}=\langle g_j-\partial_\nu v_j,f_i\rangle_{\partial B}
    =\int_B\bigl(\nabla(u_i-v_i)\cdot\nabla(u_j-v_j)
                           -36(u_i-v_i)(u_j-v_j)\bigr).
\]
The differences are odd and zero on \(\partial B\). It follows that \(Q^-\) is positive semidefinite for a physical realization in the core. A negative value in just one real combination suffices. No estimate of the smallest plausible comparison's volume, reach or outer trace conditioning is needed.

## Exact tail sign at \(k=6\)

On the angular sphere use \(x=\omega_3\), \(V=-3-5\omega_2^2-8x^2\), and a unit joint mode \(Y\) of \(T,H\) with eigenvalues \(\tau,\eta\). For this \(k\), the confocal formulas are \(4T=-\Delta_{S^2}+36V\) and
\[
                 -4\eta=8\|L_1Y\|_2^2+3\|L_2Y\|_2^2
                                                     -864\|xY\|_2^2.
\]
If \(s=\|xY\|_2^2\), testing the angular eigenvalue equation against \(x^2Y\) and integrating by parts gives
\[
 \int x^2|\nabla Y|^2\ge1+(4\tau+105)s+288s^2 .
\]
Here \(\Delta x^2=2-6x^2\), and the last bound uses \(\int x^4|Y|^2\ge s^2\). Since \(|L_1Y|^2+|L_2Y|^2\ge x^2|\nabla Y|^2\), one gets
\[
                   -4\eta\ge3+(12\tau-549)s+864s^2 .
\]
For \(\tau\ge38\) the right side is at least \(3-93^2/3456=191/384>0\). The ordered round comparison \(4\tau\ge n(n+1)-396\) puts every degree label \(n\ge23\) above this cutoff. Thus
\[
                  4r^2\tau-4\eta-36r^4>0
                         \qquad (0\le r\le1)
\]
on the omitted modes. The positive radial coefficient yields \(S_1(r)<0<S_1'(r)\) for the real branch \(S_1(1)=0,S_1'(1)=1\), and \(R(r)>0,R'(r)>0\) for the odd free branch \(R(0)=0,R'(0)=1\) when \(0<r<1\). This follows by integrating the increasing selfadjoint flux, backwards after changing sign for \(S_1\). The exact scalar multiplying each real amplitude-vector outer product is
\[
  \sqrt{(r_0^2+8)(r_0^2+3)}\,S_1(r_0)
                  \left(S_1'(r_0)-S_1(r_0)\frac{R'(r_0)}{R(r_0)}\right)<0 .
\]
The positive area factor converts derivatives in \(r\) to the physical outward core normal pairing. The signed odd radial branch matches the two focal disk faces into the free solution, with the rim removed by bounded-solution removability. Thus dropping all exact modes with \(\tau\ge38\) gives an upper bound on \(Q^-\). These signs are independent of incidence and of the values of the outgoing coefficients. [Radial sign and pairing at the original frequency](triaxial-core-modal-tail.md)

The retained modes can also use a fixed outgoing terminal disk. With \(\tau<38\) the angular form gives \(0\le396+4\tau\le548\), \(\|\nabla Y\|_2^2\le548\), and \(-4384\le4\eta\le864\). Put \(D=(z^2+8)(z^2+3)\) and \(y=D^{1/4}v\), so
\[
    y''+(36-U)y=0,\qquad
    U=\frac{(396+4\tau)z^2+864-4\eta}{D}
                          +\frac{D''}{4D}-\frac{3(D')^2}{16D^2}.
\]
On \(z=1+it\), \(t\ge9\), the same pole-distance bounds as for \(k=5\) give
\[
 |U|
 \le \frac54\left(\frac{548}{81}+\frac{5248}{6561}\right)
    +\frac{(25/2)5}{16\cdot81}
    +\frac{3(35/8)^2\,25}{256\cdot81}<10 .
\]
The Riccati equation for \(p=y'/y-6i\) has the upper-ray kernel \(e^{-12(s-t)}\). It therefore maps the closed unit disk of sup norm into itself and is a contraction there. The resulting slope is the actual outgoing one by the same upper-ray asymptotic and Wronskian argument used at \(k=5\). Thus the existing Arb radial solver can use the certified input \(|p|\le1\) at height \(9\) or higher with its frequency parameter set to \(6\). [Outgoing terminal construction and physical identification](triaxial-outgoing-terminal.md) · [Validated radial transfer](../experiments/certify_triaxial_radial_transfer.py)

## Numerical screen of the actual odd incident field

The [screening script](../experiments/screen_triaxial_core_k6_odd.py) projects the actual \(p_-\) and its reference-wall radial derivative into the \(z\)-odd angular sector before radial evolution. It uses the odd free filling from \(r=0\). With degree cutoff 30 and upper-ray start at height 8, the full odd screen gives
\[
 Q^-\simeq
 \begin{pmatrix}
 -373.58393850 &11.81503355\\
 11.81503355 &-356.13124383
 \end{pmatrix},
 \qquad \lambda(Q^-)\simeq(-379.54582305,-350.16935928).
\]
A second run at degree 28, height 12, and a different angular mixture, retaining only the 198 approximate modes with \(\tau<38\), gives
\[
 Q^-_{\rm low}\simeq
 \begin{pmatrix}
 -373.17083130 &11.81491322\\
 11.81491322 &-356.01759640
 \end{pmatrix},
 \qquad \lambda(Q^-_{\rm low})\simeq(-379.19388992,-349.99453778).
\]
The following enclosures certify both the real odd quadrature and a uniform upper bound on the full matrix.

    python experiments/screen_triaxial_core_k6_odd.py
    python experiments/screen_triaxial_core_k6_odd.py \
      --degree 28 --height 12 --mix 0.071 --low-only

## Validated bound for every real odd quadrature

Use \(L=T+H/20\) to isolate the joint eigenmodes in each of the four
real \(z\)-odd harmonic sectors. For \(\tau<38\) the angular energy identity
gives \(\eta\le216\), so the corresponding \(L\)-eigenvalue is \(<50\).
The kinetic part of \(L\) preserves round degree and is bounded below by
\((3/20)(-\Delta_{S^2})\). Its multiplication potential is
\[
       \frac{36}{20}(-49+34\omega_1^2+9\omega_2^2).
\]
This has operator norm at most \(441/5\), half oscillation \(153/5\), and
round degree two. Hence the degree-\(44\) truncation couples to its tail only
through its last two degrees. The tail block is bounded below by
\((3/20)(45)(46)-441/5>50\). The inertia test subtracts the squared half
oscillation divided by this excess over \(50\) on those last two degrees.
Its verified positive complement bounds the exact spectral count from
above. Disjoint enclosed residual intervals give the reverse count and
isolate the exact vectors. The joint \(T,H\) residuals against these same
vectors enclose \(\tau,\eta\), and the spectral-angle estimate encloses the
incident value and radial-derivative projections. The plane wave has sphere
norm \(\sqrt{4\pi}\), and its wall radial derivative has norm at most
\(6\sqrt{4\pi}\), giving the coefficient error factors without relying on a
numerical quadrature. [Angular enclosure method](triaxial-core-finite-certificate.md)

For a real unit odd angular mode \(Y\), the coefficient of \(p_-\) is
\(-i\) times that of the original traveling wave. The same relation holds
for the radial derivative, since the signed radial charts commute with
short-axis reflection. Thus the complex odd wall derivative is \(-i a_Y\)
with
\[
                  a_Y=I_Y'(1)-\frac{v_Y'(1)}{v_Y(1)}I_Y(1).
\]
Its real and imaginary parts are \(\Im a_Y\) and \(-\Re a_Y\), respectively.
The [Arb driver](../experiments/certify_triaxial_core_k6_odd.py) includes
every exact odd mode with \(\tau<38\), starts the outgoing enclosure at
\(1+9i\) from the unit terminal disk, and uses validated local steps of
length at most \(1/20\) on the outgoing contour. It also checks the odd free
filling denominator on each low mode. The counted dimensions of the
four \(L<50\) sectors are \(74,67,62,68\). In total it retains 198 exact
low modes. It sums the real symmetric rank-one contributions to all
three entries of the finite matrix \(Q^-_{\rm low}\), which satisfies
\(Q^-\preceq Q^-_{\rm low}\) by the high-mode sign. The diagonal enclosure
for the real quadrature remains
\[
                    (Q^-_{\rm low})_{11}\in(-373.171,-373.170).
\]
The program also checks the rational threshold
\[
 \lambda_{\max}(Q^-)
 \le \lambda_{\max}(Q^-_{\rm low})
 \le \max\{(Q^-_{\rm low})_{11},(Q^-_{\rm low})_{22}\}
                    +|(Q^-_{\rm low})_{12}|<-340 .
\]
The run gives a Gershgorin upper bound less than \(-344.2028\). Consequently \(Q^-_{11}<-370\) and \(c^\mathsf{T}Q^-c<-340\) for every
real unit vector \(c\). The core Cauchy data converge as
\(\varepsilon\to0\) by the affine continuation theorem. The free odd
Dirichlet filling on the fixed core is bounded by its vertical Poincaré
gap, so all entries of \(Q^-\) are continuous in the continued Cauchy
data. Continuity of the largest eigenvalue preserves the strict
phase-uniform bound for small \(|\varepsilon|\). The negative form gives
the claimed uniqueness within the reflection-invariant comparison class.

    python experiments/certify_triaxial_core_k6_odd.py

The numerical enclosure is at the prescribed \(k,d\). Continuity of the
reference Cauchy data in \(k,d\), the strict odd vertical gap, and the
uniform confinement on compact positive bands also give this conclusion
in a sufficiently small neighborhood of that incident pair, with a common
smallness tolerance for \(\varepsilon\). The size of that neighborhood is
implicit. Comparisons without the short-axis reflection symmetry remain
open at \(k=6\).

The [reflected-wall identity](triaxial-k6-reflected-wall.md) gives a quantitative necessary condition for competitors which do not share the short-axis reflection.
