# Fixed-wall pressure and spectral projector tests

Let \(D_i,D_o\) be smooth bounded sound-soft obstacles with connected exteriors and \(\overline{D_i}\subset D_o\). Fix the frequency \(k>0\), the incident plane wave and both obstacles. Use the outward **obstacle** normals \(\nu_i,\nu_o\), and write \(g_i,g_o\) for the corresponding physical total-field normal derivatives. If their far fields match, the restriction \(v\) of the inner total field to \(\Omega=D_o\setminus\overline{D_i}\) is a nonzero Dirichlet eigenfunction at \(k^2\). Its normal traces with the stated orientations are \(g_i,g_o\), including at the outer wall by exterior equality and normal matching. The tests below apply at arbitrary multiplicity and do not require symmetry of the obstacles. [Physical shell reduction](uniqueness.md#exact-cauchy-matching-criterion)

## An anisotropic pressure test without a spectral calculation

For either obstacle and any reference center \(c\in\mathbb R^3\), form the symmetric tensor
\[
 \mathsf{T}_D(c)=\int_{\partial D}
       \operatorname{sym}((x-c)\otimes\nu_D(x))\,|g_D(x)|^2\,dS_x .
\]
At a match, put \(\mathsf{T}=\mathsf{T}_{D_o}(c)-\mathsf{T}_{D_i}(c)\). Then
\[
 \mathsf{T}=2\int_\Omega\operatorname{Re}
            (\nabla v\otimes\overline{\nabla v})\,dx,\qquad
 \operatorname{tr}\mathsf{T}=2k^2\|v\|_{L^2(\Omega)}^2>0 .
 \tag{1}
\]
To prove this, use a symmetric real matrix \(M\) and the first-order multiplier \(X=(M(x-c))\cdot\nabla\). Its commutator with \(\Delta\) is \(2\sum_{j,l}M_{jl}\partial_j\partial_l\), so Green's identity for \(Xv\) and \(\bar v\), followed by integration by parts in the bulk, gives
\[
 \int_{\partial\Omega} M(x-c)\cdot\nu_\Omega
       |\partial_{\nu_\Omega}v|^2\,dS
   =2\int_\Omega (\nabla\bar v)^T M\nabla v\,dx .
\]
Here \(Xv=(M(x-c)\cdot\nu_\Omega)\partial_{\nu_\Omega}v\) on the Dirichlet wall. The shell normal is \(-\nu_i\) on the inner wall, which produces the difference in (1). A constant translation multiplier has zero commutator, so matching also requires \(\int_{\partial D_o}\nu_o|g_o|^2=\int_{\partial D_i}\nu_i|g_i|^2\). In particular the difference in (1) is independent of \(c\) at a match. [Hassell–Tao, Rellich commutator formula (2.1)](https://arxiv.org/pdf/math/0202140)

There is a geometric lower bound on each directional entry. For a unit vector \(b\), let \(W_b\) be any upper bound on the lengths of the connected intervals of \(\Omega\) on lines parallel to \(b\). The directional width of \(D_o\) is one choice. The one-dimensional Dirichlet Poincaré inequality on each such interval, then Fubini, give \(\|\partial_b v\|_{L^2(\Omega)}^2\ge \pi^2\|v\|_{L^2(\Omega)}^2/W_b^2\). Consequently matching requires
\[
 \boxed{\displaystyle
 b^T\mathsf{T}b\ \ge\ \frac{\pi^2}{k^2W_b^2}\operatorname{tr}\mathsf{T}
 \quad\text{for every unit }b.}
 \tag{2}
\]
In particular \(\mathsf{T}\) is positive definite. A violation of positivity of its trace, or of any one inequality (2), rejects the fixed pair using two forward pressure traces and shell geometry. This does not require computing the shell eigenspace or comparing the full far fields. In the rotationally symmetric case with axial incidence, \(\mathsf{T}\) is diagonal with equal transverse entries, so the axial and transverse tests already give two separate scalar checks.

One can use real and imaginary pressure components jointly. Replace \(|g_D|^2\) by the products of any two real shell-compatible components. Polarization gives the corresponding bilinear form of (1), and (2) becomes a positive-semidefinite matrix inequality in the component indices. If those shell modes are independent, the trace of the tensor in the spatial indices is a positive-definite matrix in the component indices by the mass identity in (1). With a common mirror plane, the standing even and odd fields can also be used, since equal axial data supply matching for both standing incidences. The two real components in each parity are independent, so a nonpositive determinant of the measured two-component mass matrix in either parity already excludes matching. [Standing-wave independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

For the odd standing fields, use the upper half-shell to bound the longest axial chord. Their equatorial trace vanishes, so an axial slice crossing the mirror plane splits into two Dirichlet intervals. Reflection gives the same upper bound \(W_{d,+}\) in the lower half. Inequality (2) for the odd component matrix then uses \(W_{d,+}\) in place of \(W_d\), with a stronger bound when the longest full chord is shortened by this cut.

## The sharp weighted capacity of a finite set of probes

Choose a real volume-orthonormal basis \(\varphi_1,\ldots,\varphi_m\) of the exact Dirichlet eigenspace of \(\Omega\) at \(k^2\). One may also use a single real invariant sector when the physical field component belongs to it. Let \(\boldsymbol t_j=(t_{j,o},t_{j,i})\) be the two shell normal traces with the obstacle normals. For a pair of real traces define the signed quadratic form
\[
 Q(\boldsymbol h)=
 \int_{\partial D_o}((x-c)\cdot\nu_o)|h_o|^2\,dS
  -\int_{\partial D_i}((x-c)\cdot\nu_i)|h_i|^2\,dS .
 \tag{3}
\]
The same formula defines a Hermitian form on complex traces. Even though the weights can change sign, (1) with \(M=I\), polarized on the exact eigenspace, gives the positive-definite Gram matrix \(R=2k^2I_m\) in the trace basis. Thus for \(\boldsymbol h=\sum_j z_j\boldsymbol t_j\) one has \(Q(\boldsymbol h)=z^*Rz\). This also proves injectivity of the combined trace map with no star-shapedness assumption.

Let \(\ell_1,\ldots,\ell_N\) be real linear probes of smooth traces, extended complex-linearly if needed. These may be point evaluations at either wall or averages with prescribed test functions. Let \(B_{\alpha j}=\ell_\alpha(\boldsymbol t_j)\), \(\mathsf K=B R^{-1}B^*\), and \(y_\alpha=\ell_\alpha(g_o,g_i)\). Then a match requires
\[
 yy^*\ \preceq\ Q(g_o,g_i)\mathsf K .
 \tag{4}
\]
Indeed \(y=Bz\) and any \(b\in\mathbb C^N\) gives
\[
 |b^*y|^2
   =|(R^{-1/2}B^*b)^*(R^{1/2}z)|^2
   \le (b^*\mathsf K b)(z^*Rz).
\]
The constant for each \(b\) is sharp over the shell trace space by taking \(z\) proportional to \(R^{-1}B^*b\) when this is nonzero. When \(\mathsf K\) is singular, the combined finite condition means \(y\in\operatorname{ran}\mathsf K\) and \(y^*\mathsf K^\dagger y\le Q(g_o,g_i)\) if \(Q(g_o,g_i)>0\). In fact \(y^*\mathsf K^\dagger y\) is the least energy \(z^*Rz\) among all shell coefficients producing those probe values, by least-norm inversion of \(BR^{-1/2}\). The inequality does not assert that a single coefficient vector fits any probes beyond the ones selected. With several matched components and their measured Gram matrix \(G\) for the polarized form (3), the necessary inequality is \(Y^*\mathsf K^\dagger Y\preceq G\), together with range membership column by column. It follows by orthogonally projecting the coefficient columns onto the row space of \(BR^{-1/2}\).

For \(r\) independent matched components one also gets a rank restriction with no pseudoinverse of \(\mathsf K\). If \(Z\) is their coefficient matrix, \(A=R^{1/2}Z\) and \(S=BR^{-1/2}\), then \(G=A^*A>0\), \(Y=SA\), and
\[
 \mathsf K-YG^{-1}Y^*=S(I-A G^{-1}A^*)S^*\succeq0,
 \qquad \operatorname{rank}(\mathsf K-YG^{-1}Y^*)\le m-r .
 \tag{4a}
\]
The middle factor is the orthogonal projection onto the complement of the \(r\) coefficient columns. With exactly two real shell modes in a parity sector, use the real and imaginary standing-wave components and obtain \(\mathsf K=YG^{-1}Y^*\) for every finite probe family in that sector. At higher multiplicity, a nonzero minor of order \(m-r+1\), or a negative direction of the residual matrix, rejects matching. This compares the part of the spectral projector missing from the physical components and works even for singular probe matrices.

For example one outer point \(x\) needs only
\[
 |g_o(x)|^2 \le \frac{Q(g_o,g_i)}{2k^2}
       \sum_{j=1}^m |t_{j,o}(x)|^2 .
\]
This uses the diagonal of the trace of the volume-normalized eigenspace projector and a single pressure value in addition to the weighted integrals. It requires no unweighted projection of the entire physical trace onto the shell trace space.

There is an outer-only version if the inner obstacle is star-shaped about \(c\). Use \(Q_o(h)=\int_{\partial D_o}((x-c)\cdot\nu_o)|h|^2\). Its Gram matrix on the outer eigentraces is
\[
 R_{jl}=2k^2\delta_{jl}
   +\int_{\partial D_i}((x-c)\cdot\nu_i)t_{j,i}t_{l,i}\,dS
   \ \succeq\ 2k^2 I_m .
\]
Thus \(R\) is positive even if the outer weight takes both signs. Formula (4) now holds with \(Q_o(g_o)\), the outer-only probes, and this \(R\). The exact inner integral sharpens the weaker bound using only \(R\succeq 2k^2I_m\). More generally the same outer-only test applies whenever this finite \(R\) is independently certified positive definite. [Scalar Rellich lower bound](trace-perturbation.md#a-bound-on-the-perturbed-trace-projection)

## A quantitative residual for bounded probes

For a real sector let \(H\) be the appropriate boundary \(L^2\) space, with one wall or the direct sum of two walls. The signed weight defines a bounded linear multiplication operator \(W\) with \(Q(h)=\langle Wh,h\rangle\). Use a bounded probe \(\ell(h)=\langle\phi,h\rangle\) with sharp shell capacity \(C\) as above. Let \(T\) be the relevant trace space, \(t=P_Tg\) the ordinary orthogonal projection, and \(r=\|g-t\|\). Then
\[
 |\ell(g)|\le \|\phi\|r+
     \sqrt{\,C\big(Q(g)+2\|W\|\|g\|r\big)}.
 \tag{5}
\]
Indeed \(\|t\|\le\|g\|\) and \(|Q(g)-Q(t)|\le\|W\|(\|g\|+\|t\|)r\). Apply the shell capacity bound \(|\ell(t)|^2\le C Q(t)\), then account for the residual in the bounded probe. The radicand in (5) is nonnegative by the same estimates. In particular, a certified violation of the exact-trace bound at \(r=0\) gives a positive quantitative distance from the shell trace space. Point evaluation is instead used directly in (4), since it is unbounded on boundary \(L^2\).

For instance, put \(q=CQ(g)\), \(\gamma=2C\|W\|\|g\|\), and \(\delta=|\ell(g)|-\sqrt{\max(q,0)}\). If \(\delta>0\) and both denominators are positive, (5) gives
\[
 r\ge \min\left\{\frac{\delta}{2\|\phi\|},\frac{\delta^2}{4\gamma}\right\}.
\]
Indeed \(\delta\le\|\phi\|r+\sqrt{\gamma r}\). If \(q<0<\gamma\), nonnegativity of the radicand also gives \(r\ge-q/\gamma\).

These tests use exact resonant data or rigorously bounded versions of their finite integrals and matrices. Neither the stress tensor nor a finite pressure sampling gives a universal exclusion of all smooth resonant pairs.

[FixedProjectorTest.lean](../InverseScattering/FixedProjectorTest.lean) verifies sharpness of the real capacity from a representing vector in a positive Gram form, the bounded-probe residual estimate (5), and strict exclusion from the signed capacity inequality. The Helmholtz commutator and the physical pressure identification are paper steps.
