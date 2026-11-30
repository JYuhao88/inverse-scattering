# One plane wave separates nested confocal triaxial ellipsoids

Fix a common center and Cartesian axes, three distinct real parameters \(a_1<a_2<a_3\), and \(a_3<\lambda_i<\lambda_o\). The two sound-soft obstacles are
\[
 D_\lambda=\left\{x:\ \sum_{j=1}^{3}\frac{x_j^2}{\lambda-a_j}<1\right\},
                  \qquad \lambda=\lambda_i,\lambda_o .
\]
They have different full complex far fields for every \(k>0\) and every common plane-wave direction. At fixed \(k\) their scattering operators are diagonal in one common angular basis. There is also a direct shell proof using that basis. The distinct-parameter proof below treats triaxial ellipsoids. The equal-parameter limits include the separately treated [confocal spheroids](confocal-spheroids.md) and [concentric spheres](trace-witness.md#a-closed-form-witness-for-concentric-spheres). Classical separation for scalar Dirichlet scattering by an ellipsoid goes back at least to Sleeman. [Sleeman, 1967](https://doi.org/10.1093/imamat/3.1.4)

## Global angular operators

Use translated coordinates with the common center zero. Put \(A=\operatorname{diag}(a_1,a_2,a_3)\) and \(f(s)=\prod_j(s-a_j)\). At radius coordinate \(\lambda>a_3\) parametrize the confocal surface by
\[
                X_j(\lambda,\omega)=\sqrt{\lambda-a_j}\,\omega_j,
                            \qquad \omega\in S^2.
\]
On each open angular octant let \(z_1,z_2\) be the two roots of \(\sum_j\omega_j^2/(s-a_j)=0\), ordered with \(a_1<z_1<a_2<z_2<a_3\). Then \((z_1,z_2,\lambda)\) are ellipsoidal coordinates, since away from the coordinate planes the roots of \(\sum_j X_j^2/(s-a_j)=1\) are precisely these three coordinates. In fact for \(s\ne a_j\) the latter left side minus one equals \((\lambda-s)\sum_j\omega_j^2/(s-a_j)\). The angular variables are independent of the outer or inner choice of \(\lambda\).

Set \(L_s=f(s)\partial_s^2+\tfrac12 f'(s)\partial_s\) and \(\mathcal D_s=L_s+k^2s^2/4\), with the real expression for \(L_s\) in all three ranges. In the angular chart define
\[
 T=\frac{\mathcal D_{z_2}-\mathcal D_{z_1}}{z_2-z_1},
 \qquad H=\frac{z_1\mathcal D_{z_2}-z_2\mathcal D_{z_1}}{z_2-z_1}.
\]
The Helmholtz equation in these coordinates gives
\[
                    \mathcal D_\lambda u=(\lambda T-H)u .
                    \tag{1}
\]
For the signs, multiply through the standard separated formula by its common denominator. The coefficients of \(L_{z_1},L_{z_2},L_\lambda\) are \(\lambda-z_2,z_1-\lambda,z_2-z_1\). Their sum after multiplication by the respective squared variables is \((z_1-z_2)(z_2-\lambda)(\lambda-z_1)\). Adding the \(k^2s^2/4\) terms therefore gives the Helmholtz potential and leaves (1) after rearrangement. [Fedoryuk, Lamé wave functions, §2 equations (2.1)–(2.4)](https://www.mathnet.ru/links/56b56e9ff10846b5860765bb86cdfe5f/im1207_eng.pdf#page=3)

Both angular operators extend smoothly and symmetrically on the round sphere. Let \(A_T(\omega)\) be the orthogonal compression of \(A\) to \(T_\omega S^2\), and put \(B=(\operatorname{tr}A_T)I-A_T\) on this tangent plane. Then
\[
 T=-\tfrac14\Delta_{S^2}+\tfrac{k^2}{4}\operatorname{tr}A_T,
 \qquad
 H=-\tfrac14\operatorname{div}_{S^2}(B\nabla_{S^2})
                     +\tfrac{k^2}{4}\det A_T .                    \tag{2}
\]
To check this, partial fractions give
\(\sum_j\omega_j^2/(s-a_j)=(s-z_1)(s-z_2)/f(s)\), hence \(\partial_{z_m}\omega_j=\omega_j/(2(z_m-a_j))\). These two coordinate tangent vectors are orthogonal, with squared lengths \((z_{3-m}-z_m)/(4f(z_m))\), by evaluating the rational function and its derivative at the roots. Applying \(A\) to such a tangent vector gives \(z_m\partial_{z_m}\omega-\omega/2\). Thus \(A_T\) has eigenvalue \(z_m\) in that coordinate direction and \(B\) has eigenvalue \(z_{3-m}\). The spherical area factor in the two coordinates is
\((z_2-z_1)/(4\sqrt{f(z_1)(-f(z_2))})\). The divergence formula now gives \(4(L_{z_1}-L_{z_2})/(z_2-z_1)\) for the Laplacian, and \(4(z_2L_{z_1}-z_1L_{z_2})/(z_2-z_1)\) for \(\operatorname{div}(B\nabla)\). The potentials in (2) are the trace and determinant of \(A_T\), respectively. This verifies (2) on the open octants, with a smooth extension across their seams.

The two smooth operators commute. On an octant write \(x=z_1\), \(y=z_2\), \(D_x=\mathcal D_{z_1}\), \(D_y=\mathcal D_{z_2}\) and \(M=(y-x)^{-1}\) as multiplication. Then \(T=M(D_y-D_x)\), \(H=xT-D_x\), and \(D_x,D_y\) commute. Hence
\[
 [T,D_x]=[M,D_x](y-x)T=-M[D_x,x]T=[T,x]T ,
 \qquad [T,H]=0.
\]
The middle identity follows by expanding \([M,D_x](y-x)\) and using \(M(y-x)=1\). The equality extends to the whole sphere by smoothness. The real elliptic selfadjoint operator \(T\) has a complete orthonormal basis with finite-dimensional smooth eigenspaces, by the compact resolvent on the sphere. The symmetric operator \(H\) preserves each such eigenspace by commutation and can be diagonalized on it. Antipodal reflection commutes with both, by (2), so choose a common basis \(Y_n\) also having definite antipodal parity. This constructs the required basis directly from ellipticity and does not need a completeness assumption for an independently prescribed family of products of Lamé functions.

## Scattering diagonalizes in the same basis

For any smooth Herglotz density \(g\), project its physical total field \(u(X(\lambda,\omega))\) onto \(Y_n\). By (1), the coefficient \(w_n(\lambda)\) solves
\[
 L_\lambda w_n+(k^2\lambda^2/4-\lambda t_n+h_n)w_n=0,\qquad
      w_n(\lambda_a)=0                                             \tag{3}
\]
on the exterior of \(D_{\lambda_a}\), where \(t_n,h_n\) are the real joint eigenvalues of \(T,H\). Projection is justified by smoothness and the symmetry of both operators. The ODE conserves the real quantity \(\sqrt{f(\lambda)}\,\operatorname{Im}(\overline{w_n}w_n')\), by dividing by \(\sqrt{f}\) and taking the imaginary part. Its value is zero at the Dirichlet wall.

For the normalization at infinity, write \(r=|X|\) and \(\widehat X=X/r\). Then \(r=\sqrt\lambda+O(\lambda^{-1/2})\), \(\widehat X=\omega+O(\lambda^{-1})\), and \(\partial_\lambda X=\widehat X/(2\sqrt\lambda)+O(\lambda^{-3/2})\), uniformly on the sphere. In ordinary spherical coordinates the total field has outgoing coefficient \(c S_{\lambda_a}g\) and incoming coefficient \(-c\,g(-\cdot)\), where \(c=2\pi/(ik)\) and \(S_{\lambda_a}=\mathbf 1+(ik/(2\pi))F_{\lambda_a}\). The incident contribution follows by integrating the azimuthal average of \(g\) against \(e^{ikr\mu}\) for \(-1\le\mu\le1\) and integrating twice by parts. The average is smooth through both endpoints with bounded derivatives uniformly in the pole direction, by Taylor expansion in transverse coordinates and averaging out odd powers. Applying the same argument to the radial derivative inserts the smooth angular factor \(ik\mu\) and gives the differentiated expansion. The outgoing term and its radial derivative have their usual uniform expansion from the exterior Green formula. In changing to \(\lambda\), the error \(O(\lambda^{-3/2})\) in \(\partial_\lambda X\) may be multiplied by a bounded spatial gradient. The incident gradient is bounded by \(k\|g\|_1\), and the outgoing gradient decays by the separated layer representation. Smooth angular coefficients also make the error from replacing \(\widehat X\) by \(\omega\) smaller than the retained terms. This justifies both coefficient asymptotics in (3).

Now take \(g=Y_m\). At \(n\ne m\) the incoming coefficient vanishes by antipodal parity and orthogonality. With \(r_\lambda=\sqrt{\lambda}\), the projected coefficient and derivative have the form
\[
 w_n=c\,s_n e^{ikr_\lambda}/r_\lambda+O(r_\lambda^{-2}),
 \qquad
 w_n'=\frac{ikc}{2} s_n e^{ikr_\lambda}/r_\lambda^2+O(r_\lambda^{-3}),
 \qquad s_n=(S_{\lambda_a}Y_m,Y_n).
\]
The conserved current thus tends to \((k/2)|c\,s_n|^2\), since \(\sqrt{f(\lambda)}\sim r_\lambda^3\). It vanishes, so \(s_n=0\). This proves that both scattering operators, hence both far-field operators, are diagonal in the same complete basis. A common center translation rephases both angular operators by the same unitary conjugacy and multiplies the outgoing plane-wave pattern by a nonzero direction phase, preserving the comparison. The [corrected traveling-wave obstruction for commuting far-field operators](opposed-atomic-projection.md#a-single-commutator-test-at-an-exact-double-in-both-parities) now excludes a match.

## Direct shell proof

There is an independent way to finish once the angular basis has been constructed. On a hypothetical match the physical inner total field vanishes also on the outer ellipsoid by Rellich and continuation. Thus (3) has zero endpoints at both \(\lambda_i,\lambda_o\). Formula (2) shows that \(h_n\le a_3t_n+C\), with \(C\) independent of \(n\): the eigenvalues of \(B\) are in \([a_1,a_3]\), so the gradient part of \(H-a_3T\) is nonpositive, and its potential is bounded. Consequently \(k^2\lambda^2/4-\lambda t_n+h_n<0\) on the whole shell interval for all sufficiently large \(t_n\), using \(\lambda_i>a_3\). Multiply (3) by \(\overline{w_n}/\sqrt f\), integrate by parts, and take the real part. Both terms are nonpositive and the potential is strictly negative, so \(w_n=0\). The radial initial-value theorem then makes these coefficients zero in the entire outer exterior.

Only finitely many angular modes remain. At infinity the scattered field is uniformly \(O(\lambda^{-1/2})\), and the incident plane wave differs uniformly by \(O(\lambda^{-1/2})\) from \(e^{ik\sqrt\lambda\,d\cdot\omega}\) in the angular coordinate above. The latter has fixed nonzero angular \(L^2\) norm and tends weakly to zero by the spherical Riemann–Lebesgue limit. A sequence contained in the one fixed finite-dimensional angular span cannot have both properties. This contradicts the putative match, with no assumption on the shell multiplicity or incidence direction.
