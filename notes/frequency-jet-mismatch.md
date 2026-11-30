# Frequency and incident-direction jets of a fixed nested pair

Let \(D_i,D_o\subset\mathbb R^3\) be bounded smooth sound-soft obstacles with connected exteriors and \(\overline D_i\subset D_o\). Write \(\Omega=D_o\setminus\overline D_i\), \(\Gamma=\partial D_o\), and let \(\nu\) point out of \(D_o\). Use \(\lambda=k^2>0\) and the outgoing convention \(e^{ikr}a(\omega)/r\). For incidence \(e^{ikd\cdot x}\) from \(d\in S^2\), write
\[
 F(\lambda,d)=A_i(\lambda,\cdot,d)-A_o(\lambda,\cdot,d)\in C(S^2).
\]
For these fixed shapes, the positive-frequency combined-field representation gives smooth dependence on \(k\) and the incident direction, both of the fields up to the walls and of their far fields. In particular, \(F\) and its first \(\lambda\) derivative are continuous jointly as \(C(S^2)\)-valued maps. This follows from differentiating the layer kernels and the inverse of the invertible combined-field operator on each fixed boundary. [Fixed-surface representation](relative-factorization.md#a-bounded-interface-operator-at-resonance)

## Frequency detuning cannot be canceled by changing direction

Suppose \(F(\lambda_0,d_0)=0\), set \(k_0=\sqrt{\lambda_0}\), and write \(v_0=u_i(\lambda_0,d_0)|_\Omega\). Rellich gives equality of the total fields on the outer exterior. Thus \(v_0\) is a shell Dirichlet eigenfunction and its normal trace on \(\Gamma\) is \(g_0=\partial_\nu u_o(\lambda_0,d_0)\). If \(v_0\) vanished identically, unique continuation would make the inner total field zero throughout its exterior, forcing the nondecaying incident plane wave to be outgoing.

Freeze the bounded complex linear functional on \(C(S^2)\)
\[
 L(h)=4\pi h(d_0)-2ik_0\int_{S^2}h(\omega)
                 \overline{A_o(\lambda_0,\omega,d_0)}\,d\omega.
\]
For any outgoing homogeneous solution \(w\) in the outer exterior at \(k_0\) with far field \(h\), the second Green identity with \(\overline{u_o(\lambda_0,d_0)}\) gives
\[
 L(h)=\int_\Gamma w\,\overline{g_0}\,dS. \tag{1}
\]
The truncated exterior normal on \(\Gamma\) is \(-\nu\), so its boundary term for \(\overline{u_o}\partial_n w-w\partial_n\overline{u_o}\) is \(+w\overline{g_0}\). The sphere terms are \(-4\pi h(d_0)\) from the conjugated incident plane wave and \(+2ik_0\int h\overline{A_o}\) from the conjugated scattered wave. These follow from the outgoing representation and the incoming and outgoing radial asymptotics, respectively. [Fixed-incidence derivation and conventions](trace-perturbation.md#frequency-derivative-at-a-hypothetical-match)

Apply (1) to the total difference at \((\lambda_0,d)\) for an arbitrary \(d\). Its trace on \(\Gamma\) is \(u_i(\lambda_0,d)\). The shell Green identity for \(u_i(\lambda_0,d)\) and \(\overline{v_0}\) has zero volume term, since both solve the same homogeneous Helmholtz equation. Its inner boundary term vanishes by their Dirichlet conditions and its outer boundary term is \(-u_i(\lambda_0,d)\overline{g_0}\). Hence
\[
 L(F(\lambda_0,d))=0\qquad(d\in S^2). \tag{2}
\]
This also annihilates every directional jet at \(\lambda_0\).

At the reference match, \(\dot w=\partial_\lambda(u_i-u_o)|_{(\lambda_0,d_0)}\) satisfies the homogeneous exterior equation because the undifferentiated difference vanishes there. It is outgoing with far field \(\partial_\lambda F(\lambda_0,d_0)\). Indeed, represent the difference by Green's formula on a fixed exterior sphere. Both its Cauchy traces vanish at the match, so differentiating the kernel contributes nothing and only derivatives of the traces survive. On the shell, \(\partial_\lambda u_i\) has volume source \(-v_0\) and outer trace \(\dot w|_\Gamma\). The differentiated shell Green identity now gives
\[
 L(\partial_\lambda F(\lambda_0,d_0))=\|v_0\|_{L^2(\Omega)}^2=:\mu>0. \tag{3}
\]

By joint continuity, \(\operatorname{Re}L(\partial_\lambda F(\lambda,d))\ge\mu/2\) near \((\lambda_0,d_0)\). Use (2) as the starting value for integration in \(\lambda\). This yields
\[
 \|F(\lambda,d)\|_\infty\ge
 \frac{\mu}{2\|L\|}|\lambda-\lambda_0|.
\]
Uniform boundedness of the frequency derivative gives
\(\|F(\lambda,d)-F(\lambda_0,d)\|_\infty\le C|\lambda-\lambda_0|\).
Combining the bounds and the triangle inequality proves the local comparison
\[
 \|F(\lambda,d)\|_\infty\asymp
 |\lambda-\lambda_0|+\|F(\lambda_0,d)\|_\infty . \tag{4}
\]
The constants are for the fixed shapes and reference match. As \(\lambda_0>0\), the same result holds with \(|k-k_0|\). The direction may vary with frequency without a regularity assumption on that variation.

At several distinct matching directions \(d_1,\ldots,d_N\), apply the same identity using the test field of direction \(d_\ell\) and the differentiated difference for direction \(d_j\). The resulting data matrix is
\[
 L_\ell(\partial_\lambda F(\lambda_0,d_j))
    =\int_\Omega v_j\,\overline{v_\ell}\,dx.
\]
Here \(L_\ell\) is the displayed functional \(L\) with reference direction \(d_\ell\). The matrix with row \(\ell\) and column \(j\) is Hermitian positive definite by the independence proved below. Thus measurements of the derivatives and the reference far fields give the full shell mass Gram matrix of any finitely many matching plane incidences.

## The shell multiplicity bounds vanished incident jets

Fix \(\lambda_0\) and write \(m=\dim_{\mathbb C}\ker(-\Delta_{\Omega,D}-\lambda_0)\), where \(-\Delta_{\Omega,D}\) is the shell Dirichlet Laplacian. In local smooth incident coordinates at finitely many distinct directions \(d_j\), choose finite sets of distinct partial derivative indices \(\alpha\), allowing \(\alpha=0\). If each chosen full far-field derivative \(\partial_d^\alpha F(\lambda_0,d_j)\) is zero, the total number of chosen indices is at most \(m\).

To see this, the functionals \(T_{j,\alpha}(\varphi)=\partial_d^\alpha\varphi(d_j)\) on smooth sphere tests are linearly independent. Use coordinate monomials times cutoffs equal to one near one base point and zero near the others. Each \(T\) gives the entire Helmholtz incidence \(I_T(x)=T(e^{ik_0d\cdot x})\). Differentiating the scattering problem with respect to incidence amounts to scattering \(I_T\), by linearity and the fixed-frequency solution operator. For a chosen \(T\), its zero far-field difference implies equality of total fields on the outer exterior by Rellich. The associated inner total field restricts to a shell eigenfunction.

The correspondence from the span of the chosen functionals to shell eigenfunctions is injective. If a linear combination gives zero shell field, unique continuation makes its inner total field zero on the connected inner exterior. Thus \(I_T\), which is entire, is outgoing outside a ball and vanishes by free-space outgoing uniqueness. Extend \(T\) to a compactly supported ambient distribution by restricting test functions to \(S^2\). Its Fourier transform vanishes since \(I_T=0\), \(k_0\ne0\), and \(x\) ranges over all of \(\mathbb R^3\). Fourier inversion gives zero ambient distribution, hence \(T=0\) by smooth extension of sphere tests. The inversion step here also follows directly by applying the finite-order \(T\) under the Fourier inversion integral for a smooth compactly supported ambient test. Its Fourier transform decays rapidly and derivatives of the plane wave grow at most polynomially in the transform variable.

In particular at fixed \(\lambda_0\) there are at most \(m\) matching directions. If all partial derivatives of orders less than \(r\) vanish at one direction, they use \(r(r+1)/2\) dimensions of the same budget. For a smooth immersed incident curve \(t\mapsto d(t)\) based at a match, the derivatives along the curve through any finite order are also independent as functionals on smooth sphere tests. Use powers of a local coordinate having nonzero first derivative along the curve and cut them off near the base point. The resulting test matrix is triangular with nonzero diagonal. Thus the first nonzero full derivative has order \(1\le q\le m\), and the orders of such curves based at distinct matching directions sum to at most \(m\).

Taylor expansion in \(C(S^2)\) gives \(\|F(\lambda_0,d(t))\|_\infty\asymp |t|^q\). With (4) this yields
\[
 \|F(\lambda,d(t))\|_\infty\asymp|\lambda-\lambda_0|+|t|^q.
\]
Moreover (4) holds uniformly over \(d\in S^2\) for \(\lambda\) in a sufficiently small band about \(\lambda_0\). Take a finite collection of the neighborhoods at matching directions. On the compact remainder, \(\|F(\lambda_0,d)\|_\infty\) has a positive minimum and a uniform frequency Lipschitz estimate suffices. This bounds the vanishing orders and local variation of a match without resolving its existence.

[FrequencyAngleSeparation](../InverseScattering/FrequencyAngleSeparation.lean) checks the signed frequency bound and the combination with angular mismatch. The Green identities producing the signed functional are established above on paper.

## How quickly a small tilt distinguishes coaxial candidates

Assume axial incidence at a hypothetical match and a common axis and equatorial mirror. Let \(R_\rho=\sup_{x\in\Omega}\rho(x)\) be the shell's maximal cylindrical radius. Tilt the beam in one meridian, \(d(t)=e_z\cos t+e_x\sin t\). Write \(q\) for the first order at which the full far-field difference at fixed \(k\) has a nonzero derivative in \(t\) at zero. The following bound is sensitive to sectors that axial incidence by itself does not excite.

If the order-\(j\) derivative vanishes for \(j\ge1\), the azimuthal sector of order \(j\) must contain a real doublet at \(k^2\) in **each** equatorial parity, for a single fixed cosine orientation. Indeed the differentiated incidence is \(e^{ikz}\big((ikx_1)^j+\text{terms of lower degree in }x_1\big)\). Its projection onto azimuthal orders \(\pm j\) is \(2^{1-j}(ik)^j\rho^j\cos(j\varphi)e^{ikz}\). The projection is taken by rotation averaging and so commutes with the two scattering problems and the far-field map for these coaxial walls. Divide out the constant, then use mirror reflection to split into real incidents \(\rho^j\cos(j\varphi)\cos(kz)\) and \(\rho^j\cos(j\varphi)\sin(kz)\). Both associated total fields agree outside the outer obstacle. Their shell restrictions have homogeneous Dirichlet data. Zero data of the derivative refer to the complete complex far field over all observation angles.

For each of the two standing waves the real and imaginary quadratures are independent on any open part of the physical inner exterior. A relation would extend there by continuation. On a horizontal ray at a nonnodal height and azimuth, the real incident grows like \(\rho^j\), while its outgoing correction decays. Thus the coefficient of the real quadrature would vanish. Identically vanishing imaginary part would leave a real outgoing scattered correction and hence zero scattered field. The real incident alone cannot vanish on the entire inner wall: choose a nonnodal horizontal meridional ray through an interior point off the axis and follow it to its last exit. The incident is nonzero there. Rotation through \(\pi/(2j)\) supplies the independent sine orientation. Therefore each vanished order \(j\ge1\) costs eight real shell eigenspace dimensions across its azimuth and parity sectors. Order zero already costs four. The azimuth sectors for different orders are orthogonal.

For any nonzero order-\(j\) Dirichlet mode, integrating its azimuthal energy gives \(k^2\|v\|^2\ge\int_\Omega j^2|v|^2/\rho^2\,dx>j^2\|v\|^2/R_\rho^2\) after the angular integration; strictness uses \(\rho<R_\rho\) in the open shell and \(j>0\). Thus
\[
  1\le q\le\min\left\{\lceil kR_\rho\rceil,
       \left\lfloor\frac{\dim_{\mathbb R}E_\Omega(k^2)+4}{8}\right\rfloor,
       \min\{j\ge1:\text{one order-}j\text{ parity lacks its doublet}\}\right\}.
\]
Here the dimension is for real eigenfunctions of the full Dirichlet Laplacian. High enough sectors have no eigenvalues at this frequency, so the minimum exists. The radial energy estimate is [checked in Lean](../InverseScattering/AzimuthalEnergyCutoff.lean).

For example if both axisymmetric parities have multiplicity two and account for the full shell eigenspace, \(q=1\). The same conclusion follows if either parity at angular order one has dimension less than two in the fixed cosine orientation, regardless of the axisymmetric multiplicities. In those cases (4) gives a two-sided local mismatch of order \(|k-k_0|+|t|\) even if the two perturbations vary together. Rotational covariance makes the norm independent of the tilt's azimuth. At \(k=k_0,t=0\) the right side vanishes; these quantitative tests for neighboring waves leave the putative axial equality possible.

A narrower geometric bound uses the odd sector. Set \(H=\sup_{x\in\Omega}z(x)>0\) and extend the two real order-\(j\) odd quadratures from the upper shell into the coaxial cylinder \(\rho<R_\rho,\ 0<z<H\) by zero, keeping the cosine orientation. They vanish on the equator. For a vanished derivative, \(k^2\) must strictly exceed the second Dirichlet eigenvalue in this cylinder sector,
\[
 \min\left\{(j_{j,2}/R_\rho)^2+(\pi/H)^2,\ (j_{j,1}/R_\rho)^2+(2\pi/H)^2\right\},
\]
where \(j_{j,n}\) denotes the \(n\)-th positive zero of the ordinary Bessel function \(J_j\). Separation of variables on the disk and interval gives the displayed value. Equality in the two-trial min–max bound would give a cylinder eigenfunction vanishing on the open upper part of the inner solid by choosing a trial orthogonal to the first cylinder mode. Unique continuation excludes equality. This upper-sector calculation also applies to inner solids that miss the rotation axis.

## Three fixed receivers for all small tilts when the first angular derivative is nonzero

In the case \(q=1\), the local mismatch estimate can be witnessed by **three fixed observation directions in any prescribed open receiver aperture**, simultaneously for frequency and for both tilt coordinates. Near the north pole use the incident chart \(d(\tau)=(\tau_1,\tau_2,\sqrt{1-|\tau|^2})\). At the reference match the frequency derivative is an axisymmetric far field \(a(\theta)\), nonzero somewhere by (3). In the first tilt coordinate the incident derivative is \(ikx_1e^{ikz}\); rotations and reflection in the incidence meridian force its difference amplitude to have the form \(b(\theta)\cos\varphi\). Rotation by a quarter-turn gives \(b(\theta)\sin\varphi\) for the second tilt coordinate. The condition \(q=1\) gives \(b\not\equiv0\). Both scalar amplitudes are real analytic for \(0<\theta<\pi\), by the far-field integral on a fixed enclosing sphere (also after parameter differentiation). Their zero sets therefore miss a common polar angle in any open coordinate rectangle inside the aperture.

At such an angle take three distinct azimuths in the rectangle. The three real rows \((1,\cos\varphi_l,\sin\varphi_l)\) form an invertible matrix, since a line cannot contain three distinct points of a circle. In the vector of complex receiver readings the linearized mismatch at the reference experiment is this matrix applied to \((a\,\delta\lambda,b\,\tau_1,b\,\tau_2)\). It is bounded below by a positive constant times \(|\delta\lambda|+|\tau|\), since both complex factors are nonzero. The remainder is little-o of the same quantity by joint differentiability. Thus the largest mismatch at those three receivers is comparable above and below to \(|\lambda-\lambda_0|+|\tau|\) locally. In particular, a missing order-one parity doublet in the shell is enough for this conclusion. Selection of the three receivers depends on the fixed pair and the reference experiment.
