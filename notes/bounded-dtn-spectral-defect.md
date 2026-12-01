# Exact negative index of a bounded exterior DtN difference

Let \(D_i\Subset D_o\) be smooth bounded obstacles with connected exteriors. Fix \(\lambda=k^2>0\) and enclose both obstacles in a ball \(B_L\) centered at the origin. Write \(\Sigma=\partial B_L\), \(\Gamma=\partial D_o\), \(G_j=B_L\setminus\overline{D_j}\) for \(j=i,o\), and \(\Omega=D_o\setminus\overline{D_i}\). Choose \(L\) such that \(\lambda\) belongs to neither capped exterior Dirichlet spectrum. Such radii can be chosen arbitrarily large. Indeed each individual Dirichlet eigenvalue of either connected capped exterior decreases strictly as \(L\) increases, by zero extension, min–max and interior unique continuation. To see strictness, if the \(j\)-th eigenvalues were equal for two radii, one can choose a nonzero vector from the first \(j\) smaller-domain eigenfunctions orthogonal to the first \(j-1\) larger-domain eigenfunctions. Its Rayleigh quotient must equal the common value, so it is a larger-domain eigenfunction vanishing on the added annulus. Thus at most countably many radii are excluded.

For \(f\in H^{1/2}(\Sigma)\), solve \((\Delta+\lambda)u_j^f=0\) on \(G_j\), with trace \(f\) on \(\Sigma\) and zero trace on \(\partial D_j\). Let \(\Lambda_j f=\partial_r u_j^f|_\Sigma\) in \(H^{-1/2}(\Sigma)\). Write \(N_i,N_o,N_s\) for the numbers of Dirichlet eigenvalues strictly below \(\lambda\) in \(G_i,G_o,\Omega\), and \(m_s=\dim\ker(-\Delta^D_\Omega-\lambda)\). Then
\[
 \boxed{\ \operatorname{ind}_-(\Lambda_o-\Lambda_i)=N_i-N_o-N_s-m_s.\ } \tag{1}
\]
Here the index is the maximal dimension of a subspace of \(H^{1/2}(\Sigma)\) on which the Hermitian DtN difference is negative definite. Formula (1) includes resonant shells. In the shared axial and equatorial mirror setting one can use the corresponding axisymmetric even and odd spaces separately, counting the capped and shell eigenvalues in that sector. A centered \(\Sigma\) preserves the symmetries and cap invertibility on the whole space suffices for both sectors.

## Recovering the index on the controlled defects

Use the Hermitian form \(Q(v,w)=\int_{G_i}(\nabla v\cdot\overline{\nabla w}-\lambda v\overline w)\), linear in the first argument. In \(V=H^1_0(G_i)\) let \(V_o=H^1_0(G_o)\) and \(V_s=H^1_0(\Omega)\) mean their zero extensions. Put \(Z=V_o^{\perp_Q}\cap V\). The capped invertibility gives the topological \(Q\)-orthogonal splitting \(V=V_o\oplus Z\), and \(Q|_Z\) induces an isomorphism onto its form dual. This follows from the corresponding invertibility on \(V_o\) and \(V\). Thus \(\operatorname{ind}_-Q|_Z=N_i-N_o\). Also \(V_s\subset Z\).

Extend \(u_o^f\) by zero into \(\Omega\) and set \(w_f=\widetilde u_o^f-u_i^f\in V\). The weak equations and Green's identity give
\[
 \langle(\Lambda_o-\Lambda_i)f,g\rangle=Q(w_f,w_g),
 \qquad w_f\in W:=V_s^{\perp_Q}\cap Z. \tag{2}
\]
In the identity the two mixed terms vanish since the \(w\)'s have zero trace on all of \(\partial G_i\). In the inclusion, \(w_f\) solves Helmholtz in each of \(\Omega,G_o\) separately.

The range of \(f\mapsto w_f\) is dense in \(W\) in \(H^1\). Indeed take \(z\in Z\) with \(Q(w_f,z)=0\) for every \(f\). Then \(z\) is weakly Helmholtz in \(G_o\), and
\[
 0=Q(w_f,z)=Q_{G_o}(u_o^f,z)=\int_\Sigma f\,\overline{\partial_r z}\,dS
\]
in trace duality. The inner boundary term vanishes because \(u_o^f|_\Gamma=0\), while \(Q(u_i^f,z)=0\) since \(z\in V\). Hence \(z\) has zero Cauchy data on \(\Sigma\), so \(z=0\) in the connected \(G_o\) and \(z\in V_s\), by the trace characterization of \(H^1_0(\Omega)\). Conversely \(V_s\) annihilates all the defects. The double annihilator in \(Z\) gives density since \(Q|_Z\) is continuously invertible. In a symmetry sector, equivariance gives that the outer normal derivative of \(z\) also belongs to the chosen sector, so testing with that sector's \(f\)'s still gives the full zero Neumann trace. A finite negative-definite set of basis vectors in \(W\) can now be approximated by controlled defects, preserving definiteness of its Gram matrix. This proves that the index of (2) is the index of \(Q|_W\).

For clarity, split off the complement of the resonant eigenspace \(K\) within \(V_s\) by \(Q\)-orthogonality in \(Z\). On this complementary part of \(V_s\) the shifted form is boundedly invertible by the shell spectral gap about \(\lambda\), and its negative index is \(N_s\). The remaining space \(F\) has nondegenerate form and contains \(K\), an isotropic space of dimension \(m_s\). Choose a basis \(e_j\) of \(K\) and vectors \(y_j\in F\) with \(Q(e_i,y_j)=\delta_{ij}\). Such vectors exist by invertibility and linear independence of the \(e_j\)'s. Replacing the \(y_j\)'s by linear combinations with the \(e_j\)'s cancels their Hermitian Gram matrix, for instance \(y_j\mapsto y_j-\frac12\sum_i Q(y_j,y_i)e_i\). Their span together with \(K\) is then the nondegenerate matrix block \(\left(\begin{smallmatrix}0&I\\I&0\end{smallmatrix}\right)\), with exactly \(m_s\) negative directions. In \(F\), the annihilator of \(K\) is \(K\) plus this block's orthogonal complement. Hence \(\operatorname{ind}_-Q|_W=(N_i-N_o)-N_s-m_s\), proving (1). [Related interface form splitting for two solid pieces](interface-spectral-budget.md#projection-proof-and-exact-remainder)

## Consequences for physical data

For every \(f\), equations (2) and density show
\[
 (\Lambda_o-\Lambda_i)f=0
 \quad\Longleftrightarrow\quad w_f\in V_s
 \quad\Longleftrightarrow\quad u_i^f|_\Gamma=0 . \tag{3}
\]
The first equivalence uses \(W^{\perp_Q}\cap Z=V_s\). For the second, if \(u_i^f|_\Gamma=0\), uniqueness on the capped \(G_o\) gives \(u_i^f=u_o^f\) there. In that case \(w_f\) is a shell mode. The linear map \(f\mapsto w_f\) is injective, because if \(w_f=0\), the field \(u_i^f\) vanishes on the open shell, so unique continuation gives \(u_i^f=0\) and \(f=0\). In particular the nullity in (3) is at most \(m_s\).

Take \(f\) to be the actual inner total field trace on \(\Sigma\) from the prescribed plane wave. At a far-field match, Rellich and unique continuation make \(f\) the outer trace as well, and (3) holds. Conversely (3) gives zero inner total field on \(\Gamma\), so its restriction to the unbounded exterior of \(D_o\) is the outer total field by radiating Dirichlet uniqueness. At the *saturated count* \(N_i=N_o+N_s+m_s\), the DtN difference is positive semidefinite and
\[
 A_i=A_o\quad\Longleftrightarrow\quad
 \langle(\Lambda_o-\Lambda_i)f,f\rangle=0
 \qquad (f=u_i^{\mathrm{tot}}|_\Sigma). \tag{4}
\]
Positive semidefiniteness turns a scalar zero into an operator zero by Cauchy–Schwarz for the form. The statement holds in a symmetry sector with the corresponding incident standing field. For an unsaturated count formula (1) gives the precise number of negative directions, and a scalar zero can also come from cancellation between opposite signs. Even at saturation the formula supplies no sign strictly above zero for the given physical trace without an additional estimate.

One may also recover a local monotonicity statement at a putative match without identifying any individual shell eigenbranch. Keep \(D_i\) fixed, allow \(\lambda=\lambda(t)\) and \(D_o=D_o(t)\) to vary smoothly, and let \(V\) be the instantaneous outward normal speed on \(\Gamma\). Both capped problems stay invertible locally. At a match through \(t=t_0\), differentiating (3) in quadratic pairing with the matching trace eliminates its derivative, by self-adjointness. The fixed-drive variation is
\[
 0=\lambda'(t_0)\,\|u_i^{\mathrm{tot}}\|_{L^2(\Omega)}^2+
   \int_\Gamma V\,|\partial_{\nu_o}u_o^{\mathrm{tot}}|^2\,dS . \tag{5}
\]
The fixed-domain frequency derivative of each DtN quadratic form is \(-\|u_j^f\|^2_{L^2(G_j)}\) by differentiating the energy, and the exterior-cavity shape derivative is \(+\int_\Gamma V|\partial_{\nu_o}u_o^f|^2\), since expanding the obstacle removes volume from the cavity. Equivalently the differentiated field has trace \(-V\partial_{\nu_o}u_o^f\) on \(\Gamma\), where the cavity outward derivative is \(-\partial_{\nu_o}\). Thus a differentiable matching family at an expanding wall with \(V\ge0\) and \(V>0\) on an open patch would need \(\lambda'<0\). The mass is nonzero by unique continuation of the physical total field, and the boundary term is strictly positive by boundary Cauchy uniqueness. The same differentiation applies to any differentiable family of matching drives, with sesquilinear mass and boundary Gram forms by polarization. This local statement agrees with [the outward-shell Hadamard crossing test](resonant-neumann-shape-slope.md). It does not remove the negative-index directions accumulated between distinct obstacles at a fixed positive frequency.

## The enclosing sphere can change the sign

For concentric balls of radii \(a<b\), consider constant boundary drive on \(\Sigma\). The capped solution at inner radius \(j\in\{a,b\}\) is \(L\sin(k(r-j))/(r\sin(k(L-j)))\) for unit drive. The difference of the two scalar DtN eigenvalues is
\[
 k\big(\cot(k(L-b))-\cot(k(L-a))\big)
 =\frac{k\sin(k(b-a))}{\sin(k(L-b))\sin(k(L-a))}.
\]
If \(k(b-a)\notin\pi\mathbb Z\), varying \(L\) places the two denominator angles either on intervals with the same sine sign or on intervals with different signs. The displayed quantity attains both signs on open sets of radii. One may avoid the countable capped resonances while retaining either sign. At all these radii sufficiently high spherical degrees still give a positive quadratic contribution. Indeed for \(\ell(\ell+1)>k^2 L^2\) the angular energy dominates \(k^2\|w\|_2^2\) strictly for a nonzero defect of degree \(\ell\). The high angular sign and the cap-dependent low angular sign apply even for spherical obstacles, so the choice of an artificial outer boundary matters in any use of signed DtN monotonicity.
