# Coordinate-free audit of the triaxial confocal inputs

Let \(A=\operatorname{diag}(a_1,a_2,a_3)\), with \(a_1<a_2<a_3\), and fix \(k>0\). The confocal chart is
\[
 X(\lambda,\omega)=M_\lambda\omega,\qquad
 M_\lambda=(\lambda I-A)^{1/2},\qquad \lambda>a_3,\quad \omega\in S^2 .
\]
The sphere carries its round area measure \(d\omega\). The separated operators below are defined on this whole sphere, including the points where the usual two angular roots cease to give coordinates. Classical separated forms and matching endpoint exponents appear in [Fedoryuk, *Lamé wave functions*, §§1–2](https://www.mathnet.ru/eng/im/v52/i4/p853). The physical Dirichlet scattering problem for a general ellipsoid is treated in [Sleeman, 1967](https://academic.oup.com/imamat/article-abstract/3/1/4/652145).

## Metric, separation and commutation

Write \(P_\omega=I-\omega\omega^\top\), \(A_T=P_\omega A|_{T_\omega S^2}\), \(K_\lambda=\lambda I-A_T\), \(f(\lambda)=\det(\lambda I-A)\), and \(q_\lambda=\omega^\top(\lambda I-A)^{-1}\omega\). The tangent derivative is \(M_\lambda\), while \(\partial_\lambda X=M_\lambda^{-1}\omega/2\) is orthogonal to every \(M_\lambda v\) for \(v\in T_\omega S^2\). Thus the metric is block diagonal, with radial entry \(q_\lambda/4\) and angular endomorphism \(K_\lambda\). Taking the cofactor in the \(\omega\) direction in an orthonormal frame gives
\[
 \det K_\lambda=f q_\lambda,\qquad
 dV=\tfrac12\sqrt f\,q_\lambda\,d\lambda\,d\omega,\qquad
 \operatorname{adj}K_\lambda=\lambda I-B,\quad B=(\operatorname{tr}A_T)I-A_T.
\]
The divergence formula in this product chart consequently gives
\[
 f q_\lambda\,\Delta_X u
   =4\bigl(f\partial_\lambda^2+\tfrac12 f'\partial_\lambda\bigr)u
       +\operatorname{div}_{S^2}\bigl((\lambda I-B)\nabla_{S^2}u\bigr).
\]
Since \(f q_\lambda=\lambda^2-\lambda V+W\), with \(V=\operatorname{tr} A_T\) and \(W=\det A_T\), the Helmholtz equation becomes
\[
 \bigl(f\partial_\lambda^2+\tfrac12 f'\partial_\lambda
              +\tfrac14 k^2\lambda^2\bigr)u=(\lambda T-H)u,\qquad
 T=\tfrac14(-\Delta_{S^2}+k^2V),\quad
 H=\tfrac14(-\operatorname{div}_{S^2}(B\nabla_{S^2})+k^2W).
\]
In particular these operators and the separation have their stated signs globally. [Confocal scattering and the shell energy proof](confocal-scattering-commutation.md#global-angular-operators)

For commutation, let \(L_i=(e_i\times\omega)\cdot\nabla_{S^2}\) and \(h=\omega^\top A\omega\). Each \(L_i\) is divergence-free and commutes with the round Laplacian by rotational invariance. On the tangent plane \(B\) is the conjugate of \(A_T\) by a quarter-turn, so \(\operatorname{div}(B\nabla)=\sum_i a_i L_i^2\). Now \(V=\operatorname{tr} A-h\), \(W=\omega^\top\operatorname{adj}(A)\omega\), and
\[
 B P_\omega A\omega=(\operatorname{tr} A)P_\omega A\omega-P_\omega A^2\omega
                    =-P_\omega\operatorname{adj}(A)\omega .
\]
The [Lean projection identity](../InverseScattering/TriaxialConfocalProjection.lean) checks the first equality for the displayed ambient representative of \(B\). Thus \(B\nabla V=\nabla W\) and the product rule gives
\[
 [\Delta,W]u=(\Delta W)u+2\nabla W\cdot\nabla u
           =[\operatorname{div}(B\nabla),V]u .
\]
The mixed commutators cancel, proving \([T,H]=0\) on \(C^\infty(S^2)\). The real symmetric elliptic \(T\) has smooth finite-dimensional eigenspaces by elliptic regularity and compact resolvent. The symmetric \(H\) preserves and diagonalizes on each of them, giving the orthonormal joint basis globally. No independent completeness theorem for products of one-dimensional factors enters this argument. At a simple root \(a_i\) of \(f\), the scalar indicial polynomial is \(f'(a_i)\rho(\rho-\tfrac12)\). Analytic and square-root separated solutions require parity and coordinate gluing if used to build global modes. The construction above instead gives smooth modes across all angular seams, including coinciding angular roots. [Fedoryuk, local separated solutions](https://www.mathnet.ru/links/56b56e9ff10846b5860765bb86cdfe5f/im1207_eng.pdf#page=2)

## Physical boundary pairing

On \(\lambda=\lambda_b\), the surface Jacobian is \(\sqrt{\det K_{\lambda_b}}=\det M_{\lambda_b}\sqrt{q_{\lambda_b}}\). Since \(\partial_\lambda X\) is outward and has length \(\sqrt{q_{\lambda_b}}/2\), one has
\[
 \frac{dS}{|\partial_\lambda X|}=2\det M_{\lambda_b}\,d\omega .
\]
The physical exterior Dirichlet-to-Neumann map reads the derivative in the direction outward from the solid. For normalized angular datum \(Y\) from the joint basis, its chart derivative multiplier \(\mu_Y\) therefore satisfies
\[
 2\det M_{\lambda_b}\,\mu_Y=\langle \Lambda_{\mathrm{ext}}Y,Y\rangle_{\partial D_b}.
\]
Indeed, projection of the solution onto each angular mode gives a scalar radial solution. Each reconstructed single mode is outgoing, by projecting the differentiated real far-field expansion and using the fact that the chart angle has derivative \(O(r^{-3})\) along physical rays at infinity. A mode orthogonal to the prescribed datum has zero Dirichlet value and vanishes by exterior radiation uniqueness, also inside a repeated joint eigenspace. The pairing is complex linear in its first argument. Boundedness \(H^{1/2}\to H^{-1/2}\) of the physical map bounds \(|\mu_Y|\) by a constant times \(\|Y\|_{H^{1/2}(S^2)}^2\). Thus the physical derivative costs only polynomial factors in the round degree label, and preserves the factorial bounds on the actual incident boundary datum after increasing the exponential base. [Exterior DtN estimates](https://arxiv.org/abs/1504.01037) · [Factorial wall data and angular evaluation](triaxial-complex-modes.md)

## Outgoing normalization on the radial exterior

Put \(\beta_i=a_3-a_i\) and shift the spectral parameter to \(\lambda-a_3=r^2\). This is only a convention for the following radial formula. For the shifted joint eigenvalues \(\tau,\eta\), with \(|\tau|+|\eta|\le C(\ell+1)^2\), the scalar equation is
\[
 D v_{rr}+\tfrac12 D'v_r+(k^2r^4-4r^2\tau+4\eta)v=0,
 \qquad D=(r^2+\beta_1)(r^2+\beta_2).
\]
Here the angular operators are those computed with \(A-a_3I\). Set \(r(q)=\sqrt{\beta_1}(q-q^{-1})/2\) for \(|q|>1\). The roots of \(D\) are on the removed imaginary segment, and \(r'(q)\ne0\) in the exterior. For \(N=\ell+1\) the system for \(Z=(v,v_r/N)\) is exactly
\[
 \frac{dZ}{dq}
   =r'(q)\begin{pmatrix}
      0 & N\\
      -(k^2r^4-4r^2\tau+4\eta)/(ND) & -D'/(2D)
   \end{pmatrix} Z .
\]
On a compact path in \(|q|>1\) this matrix has norm bounded by \(C N\), with \(C\) independent of the degree and its multiplicity label. Start at the real physical wall. Along a fixed connecting path and a circuit of \(|q|=q_0>1\), Grönwall costs at most \(e^{C N}\). Wall data of size \(C B^\ell/\ell!\) therefore give the same type of bound on that circle, with a larger base.

To identify the monodromy, at infinity first use real angular vectors and real compact wall sources \(y\). The chart has \(X(q,\omega)=r(q)\omega+O(r^{-1})\) there. The squared source distance divided by \(r^2\) is holomorphic in \(q^{-1}\) through zero, uniformly for \(\omega,y\), and equals \(1-2\omega\cdot y/r+O(r^{-2})\). Taking its root near one and multiplying by \(r\) gives the distance \(s\) on the physical branch. Both \(s-r\) and \(q/s\) are holomorphic through \(q^{-1}=0\). The actual outgoing Green layer therefore gives a single-valued holomorphic germ of \(q e^{-ikr}v\) at radial infinity, by uniformly integrating its normalized kernel and then projecting onto \(Y\). This is the same radial solution by agreement on large positive real \(q\). A large circle generates the fundamental group of \(\{|q|>1\}\), so the ODE continuation of this solution is single-valued throughout that domain. The maximum principle for \(q e^{-ikr}v\) in \(|q^{-1}|\le q_0^{-1}\) transfers the circle bound to the full exterior:
\[
 |v(q)|\le \frac{C B_0^\ell}{\ell!\,|q|}
                       e^{-k\operatorname{Im}r(q)} \qquad (|q|\ge q_0).
\]
The outgoing normalization here is fixed by the physical source layer before allowing complex angular vectors. Normal convergence after complex angular evaluation uses the separate angular tail estimate. [Physical Green representation, Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12) · [Detailed complex angular estimate](triaxial-complex-modes.md#complex-angular-evaluation)

## Scope in the uniqueness argument

On real charts these computations give separation away from the focal disk. Substitution \(\lambda-a_3=s^2\) with real signed \(s\) makes the displayed radial equation regular at zero, since \(D(0)=\beta_1\beta_2>0\). At an interior point of the focal disk the two open angular hemispheres then give separate analytic physical face germs. This is a local chart statement. Whether those two germs can be identified across the disk is the separate bilateral continuation question. The complex outgoing estimate has a different role: combined with the moving meridian argument, it constrains complex common-zero curves and therefore actual smooth comparison wall patches. [Signed face germs](triaxial-focal-disk.md#continuation-to-both-faces) · [Moving meridians](triaxial-moving-meridian.md)

The argument starts from one exact quadratic reference and uses the linear diagonal confocal chart, the two-dimensional tangent adjugate identity and its commuting angular operators. Those inputs are available for that reference even when the comparison wall is an arbitrary smooth connected-exterior obstacle. Applying the same estimates with an arbitrary nonquadratic shape as reference would require new control of its radial and angular continuation and the complex zero set.
