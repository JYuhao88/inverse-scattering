# Frequency and translation at a hypothetical axial match

Fix smooth bounded sound-soft obstacles \(D_i\Subset D_o\) with connected exteriors. Assume their full complex far fields agree at \(k_0>0\) for incidence in direction \(d\). Write \(\lambda=k^2\), \(\lambda_0=k_0^2\), \(\Omega=D_o\setminus\overline{D_i}\), and \(\Gamma_o=\partial D_o\). Keep the inner obstacle fixed and let the outer translate by \(a\in\mathbb R^3\), with the incident wave kept fixed in ambient coordinates. Let
\[
 D(\lambda,a,\omega)=A_i(\lambda,\omega)-
           e^{i\sqrt\lambda(d-\omega)\cdot a}A_o(\lambda,\omega)
\]
be the resulting far-field difference. Translations below are small enough to preserve strict nesting.

The frequency and axial-translation derivatives cannot cancel to first order unless the physical standing shell modes lie in repeated singular subspaces of the mass-normalized axial wall pressure. In exact real axisymmetric multiplicities \((2,2)\), cancellation requires the pressure block between the parities to be a nonzero scalar times an isometry. There is also a test using just the common far field. For changes of frequency and axial translation of opposite sign, the signed pressure and shell mass give unconditional first-order separation.

## The compressed derivative identity

Let \(v\) be the actual inner total field restricted to \(\Omega\) at the match. It is a nonzero Dirichlet shell mode with outer normal trace equal to the physical outer trace. Let \(w\) be any shell mode at \(\lambda_0\), \(g_w=\partial_\nu w|_{\Gamma_o}\), with \(\nu\) the outward normal of the outer obstacle. For a real direction of variation \((\ell,b)\in\mathbb R\times\mathbb R^3\), let \(W\) be the derivative of the total-field difference on the outer exterior. Then \(W\) is outgoing at \(k_0\), has far field \(D'(\lambda_0,0)[\ell,b]\), and
\[
 \int_{\Gamma_o} W\,\overline{g_w}\,dS
    =\ell\int_\Omega v\overline w\,dx
        +\int_{\Gamma_o}(b\cdot\nu)g_v\overline{g_w}\,dS .
 \tag{1}
\]
For the frequency derivative the original outgoing difference is zero at the match. Differentiating its fixed-surface combined layer representation therefore gives an ordinary outgoing field and the derivative far field. For the translation factor the exact physical covariance is \(u_{o,a}(x)=e^{ik_0d\cdot a}u_o(x-a)\) on the translated exterior. Its derivative has wall value \(-(b\cdot\nu)g_v\), since the matched outer total field is zero on its wall. Its scattered part is outgoing, by the physical far-field expansion and its derivative. In the shell the inner derivative solves \((\Delta+\lambda_0)\dot v=-\ell v\) with zero inner value. Green's identity against \(\overline w\) gives \(\int_{\Gamma_o}\dot v\,\overline{g_w}=\ell\int_\Omega v\overline w\); adding the translated trace proves (1). [Frequency differentiation at a match](trace-perturbation.md#frequency-derivative-at-a-hypothetical-match) · [Rigid covariance](translation-finiteness.md#the-forward-frequency-test)

Use the volume \(L^2(\Omega)\) inner product on the shell eigenspace. Define the real selfadjoint operator \(T_b\), extended complex linearly, by
\[
 \langle T_b f,w\rangle=\int_{\Gamma_o}(b\cdot\nu)g_f\overline{g_w}\,dS.
\]
If the derivative full far field is zero, Rellich makes \(W=0\). Consequently
\[
                     (\ell I+T_b)v=0 .                          \tag{2}
\]
All shell modes can be used as tests here, including modes for which no matched incident wave is known. In particular, for a pure nonzero frequency change the mass term gives a contradiction. For any pure translation the derivative also cannot vanish: by covariance it is \(-ik_0(d-\omega)\cdot b\,A_o(\omega)\), and the nonzero analytic scattering amplitude cannot be supported on the circle or finite set where this real affine multiplier vanishes. Nonzero scattering follows from outer uniqueness and the unit modulus incident field on the wall.

## Axial translations and mirror parity

Suppose the obstacles are coaxial with axial incidence \(d\) and have the common equatorial mirror. Write \(E,O\) for the two physical standing shell fields with real incidents \(\cos(k_0z)\), \(\sin(k_0z)\), so \(v=E+iO\). The real and imaginary components in each parity are independent. Write the mass-normalized cross-parity pressure block \(B\) from the real axisymmetric odd space to the real axisymmetric even space. Since \(\nu\cdot d\) is odd under the mirror,
\[
 T_d=\begin{pmatrix}0&B\\B^*&0\end{pmatrix}.
\]
For a nonzero cancellation \((\ell,sd)\), both \(\ell\) and \(s\) are nonzero, by the pure-parameter tests. Put \(r=\ell/s\). Splitting (2) by parity gives \(BO=irE\) and \(B^*E=-irO\). The strict traveling pressure identity fixes the sign:
\[
 r=\frac{-\int_{\Gamma_o}(\nu\cdot d)|g_v|^2\,dS}{\|v\|^2_{L^2(\Omega)}}
   =\frac{2k_0^2\int_{S^2}(1-d\cdot\omega)|A_o(\omega)|^2d\omega}
          {\|v\|^2_{L^2(\Omega)}}>0 .
 \tag{3}
\]
The pressure is strict because a nonzero continuous far-field pattern cannot be supported at \(d\). [Axial momentum identity](axial-transfer-pressure.md#the-translation-identities) · [Standing quadrature independence](time-reversal.md#the-corrected-incidence-is-an-involution)

Put \(E=e_1+ie_2\), \(O=o_1+io_2\) with real components. Separating real and imaginary parts yields
\[
 Bo_1=-r e_2,\qquad Bo_2=r e_1,\qquad
 B^*e_1=r o_2,\qquad B^*e_2=-r o_1 .                               \tag{4}
\]
Thus \(BB^*=r^2 I\) on the two-dimensional real span of \(e_1,e_2\), and \(B^*B=r^2 I\) on the span of \(o_1,o_2\). At arbitrary multiplicity, a nonzero singular value of the full cross block must have multiplicity at least two. At exact \((2,2)\), the full block is a scalar multiple of an orthogonal identification of the two sectors. The odd mass Gram is the even mass Gram conjugated by a quarter-turn, since \(B/r\) is isometric on the odd physical plane. In particular \(\|E\|=\|O\|\) and \(\int_\Omega(E^2+O^2)=0\). The latter is also the vanishing of the forward-frequency derivative after the bilinear Green identity with the opposite axial incident wave, using the mirror to obtain the other matched field. [Frequency Green pairing](trace-perturbation.md#frequency-derivative-at-a-hypothetical-match)

A single-row necessary condition follows without mass-normalizing the measured Neumann traces. Set
\[
 K_{ij}=\int_{\Gamma_o}(\nu\cdot d)g_{e_i}g_{o_j}\,dS,\qquad
 H=\int_{\Gamma_o}(\nu\cdot d)g_E\overline{g_O}\,dS,\qquad
 Q=\int_{\Gamma_o}(\nu\cdot d)g_Eg_O\,dS .
\]
By (4),
\[
 K=r\,G_E
       \begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
       \operatorname{Re}H=0,\qquad |H|^2-|Q|^2=4\det K>0 ,
 \tag{5}
\]
where \(G_E\) is the positive definite real Gram matrix of \(e_1,e_2\). The identities for \(H,Q\) in terms of a real \(K\) follow by expanding the two complex products. Both values are determined by the opposite-parity decompositions of the one common traveling row, using the axial transfer formulas. Thus \(\operatorname{Re}H\ne0\) or \(|H|\le |Q|\) rules out every first-order cancellation, at any shell multiplicity. [Mixed pressure from one row](axial-transfer-pressure.md#the-translation-identities)

## Local mismatch bounds

If \(B\) has no repeated positive singular value, or if (5) fails, the derivative of \(D\) is injective in \((\lambda,s)\) for axial translation. In fact it is then injective in all four real variables \((\lambda,a)\). For a transverse displacement \(b_\perp\) the derivative is \(ik_0(\omega\cdot b_\perp)A_o(\omega)\), an azimuthal order-one field. The frequency and axial translation derivatives are axisymmetric. The two transverse components are independent over \(\mathbb R\), since \(A_o\) is nonzero on an open set. This gives the direct \(L^2\) separation estimate
\[
 \|D(\lambda,a,\cdot)\|_2\ge c\bigl(|\lambda-\lambda_0|+|a|\bigr)
\]
near the match, by the positive smallest singular value of the finite-dimensional derivative and its differentiability remainder. The same estimate in any fixed nonempty open observation aperture follows by angular analyticity of the derivative functions, which makes restriction injective on their finite-dimensional span. A finite number of directions in the aperture can replace its norm, since evaluations separate that span. [Angular analyticity and finite observation reduction](joint-incidence-frequency-isolation.md#finitely-many-observations-with-the-same-exponent)

For arbitrary walls, the same lower bound holds unconditionally on the cone \((\lambda-\lambda_0)(P\cdot a)\ge0\), with measured pressure vector
\[
 P=\int_{\Gamma_o}\nu |g_v|^2\,dS
    =-2k_0^2\int_{S^2}(d-\omega)|A_o(\omega)|^2d\omega .
\]
Indeed, with \(w=v\) in (1), the mass and pressure terms have the same sign on the cone. If the derivative far field vanished, this would force \(\ell=0\). The pure-translation test then forces \(b=0\). The derivative has a positive lower bound on the compact intersection of the cone with the unit sphere in parameter space, which persists for small variations by differentiability. In the coaxial axial setting \(P\) is a strictly negative multiple of \(d\), so the cone is exactly \((\lambda-\lambda_0)(a\cdot d)\le0\). Angular analyticity again gives the limited-aperture statement. [Traveling pressure vector](axial-transfer-pressure.md#the-translation-identities)

Equations (2), (4) and (5) are necessary conditions for a derivative cancellation. Even when they hold, the parts of the derivative outside the tested shell pairings may give first-order separation. A proof that every smooth exact-double pair obeys one of the exclusion hypotheses, or that the original far fields can never agree at \((\lambda_0,0)\), is still missing.

## A sharp local order even when the first derivative cancels

For any strictly nested pair at a match, without a symmetry or multiplicity hypothesis, the detuning can be written in local coordinates that separate the translation adjustment from a nonzero analytic frequency residual. Select three fixed observations \(\omega_j\) near \(d\) at which the common amplitude \(A_0\) is nonzero and the vectors \(d-\omega_j\) are independent. This is possible because the forward amplitude is nonzero by the optical theorem and every open spherical neighborhood of \(d\) contains such a triple. Let \(M\) be the real matrix with rows \((d-\omega_j)^{\mathsf T}\). For \(\lambda\) near \(\lambda_0\), define the real translation \(\tau(\lambda)\) by
\[
 \sqrt{\lambda}\,M\tau(\lambda)
   =\left(\operatorname{Im}\log
               \frac{A_i(\lambda,\omega_j)}{A_o(\lambda,\omega_j)}
           \right)_{j=1}^3 .
\]
The branches of the logarithm take value zero at the match. These quantities are real analytic in \(\lambda\), with \(\tau(\lambda_0)=0\). They make the observed phases agree exactly at the three chosen directions.

Put \(\widehat D(\lambda,\omega)=D(\lambda,\tau(\lambda),\omega)\). Its forward sample \(\widehat D(\lambda,d)\) is independent of translation. It is a nontrivial analytic function of \(\lambda>0\): strict nesting gives a strict capacity gap, so its limit as \(k\downarrow0\) is nonzero. Hence the order \(m\) of the forward zero is finite. The full corrected pattern has a first nonzero Taylor term \(\widehat D_r(\omega)(\lambda-\lambda_0)^r\) for some \(1\le r\le m\). At each chosen \(\omega_j\),
\[
 \frac{\widehat D(\lambda,\omega_j)}
      {A_o(\lambda,\omega_j)e^{i\sqrt{\lambda}(d-\omega_j)\cdot\tau(\lambda)}}
       =\left|\frac{A_i(\lambda,\omega_j)}{A_o(\lambda,\omega_j)}\right|-1
       \ \in\mathbb R .
\]
The leading coefficient \(\widehat D_r(\omega_j)/A_0(\omega_j)\) is therefore real. The corresponding normalized values of the translation derivative \(\mathcal T(b,\omega)=-ik_0(d-\omega)\cdot b\,A_0(\omega)\) are purely imaginary and furnish an invertible three-component real test by construction of \(M\). Thus \(\widehat D_r\) and the three translation columns are independent over \(\mathbb R\). [Forward analyticity and the strict capacity gap](translation-finiteness.md#the-forward-frequency-test)

Set \(s=\lambda-\lambda_0\), \(b=a-\tau(\lambda)\). The expansion in \(C(S^2)\) is
\[
 D(\lambda,a,\cdot)=s^r \widehat D_r+\mathcal T(b,\cdot)
                   +O\bigl(|s|^{r+1}+(|s|+|b|)|b|\bigr).
\]
On the finite real span of the four displayed angular functions, linear independence gives norm equivalence. Each function is analytic on the observation sphere, so restriction to any fixed open aperture is injective and finitely many point observations there also give a norm. Consequently, on a sufficiently small neighborhood,
\[
 \|D(\lambda,a,\cdot)\|\asymp
      |\lambda-\lambda_0|^r+|a-\tau(\lambda)|
\]
in the full or aperture \(L^2\) norm, or in the maximum of finitely many receiver samples. The constants are pair-dependent. Along \(a=\tau(\lambda)\) the order \(r\) is attained. It equals one exactly when the original derivative in the four parameters is injective. If \(r>1\), (1) with \(w=v\), \(b=\tau'(\lambda_0)\), and \(\ell=1\) gives \(P\cdot\tau'(\lambda_0)=-\|v\|^2\). At an axial mirror match the same cancellation also requires the repeated singular value in (4).
