---
fact_id: d2c7bd5c1b94fbec
problem_id: single-wave-uniqueness
author: direct-nested-annular-pressure-moments-T3OwgU
predecessors: [10245083170de24b, 02d6256b9c4c5160]
glossary_introduces: {}
external_refs: []
---

## statement
Let c∈R³, 0<a<R, and two distinct bounded connected C∞ sound-soft solids D_i,D_o with connected exteriors satisfy B_a(c)⊂D_i, closure(D_i)⊂D_o, D_o⊂B_R(c). Let A=B_R(c) minus closure(B_a(c)), W=D_o minus closure(D_i), and λ_(1,l) be the first Dirichlet radial eigenvalue in angular degree l of A, with full three-dimensional angular multiplicities. Prescribe one traveling plane wave exp(ik d·x) with |d|=1, k>0, λ_(1,1)<k²≤λ_(1,2). Let g_i,g_o be the exterior Neumann data of their individual physical total fields, with each normal pointing out of its own obstacle. Choose the four real orthonormal annulus eigenfunctions strictly below k², namely the positive ground monopole φ_0 with eigenvalue λ_0=λ_(1,0), and the dipoles φ_j (j=1,2,3) with a common radial factor times the Cartesian directions (x_j−c_j)/|x−c| and eigenvalue λ_j=λ_(1,1). Define complex m_j=[∫_(∂D_o) φ_j g_o − ∫_(∂D_i) φ_j g_i]/(λ_j−k²). Let w be the nonnegative nonzero Dirichlet ground state of any component of W extended by zero, and put p=(∫_W w (φ_1,φ_2,φ_3))/(∫_W w φ_0), a real vector; also m_dip=(m_1,m_2,m_3).
If the two full complex outgoing far fields for this one incident wave agree, m_j=∫_W φ_j u_i with u_i the physical inner total, and Re(m_dip−p m_0), Im(m_dip−p m_0) are real linearly independent. If m_0≠0 consequently Im(conj(m_0)m_dip)≠0 independently of the ground state. If m_0=0 then Re m_dip and Im m_dip are linearly independent. The conclusion holds with k²=λ_(1,2) and even for contact with the comparison spheres; it assumes strict separation of the two actual walls. The exact full concentric annulus cannot match at any k>0. In particular, in the indicated band, any common nonidentity rotation of the domains about the line through c parallel to d rules out a far-field match, even for a finite cyclic symmetry of the domains and without global rotational or reflection symmetry.

## proof
Use signed fact 10245083170de24b for the ordering and multiplicities of the annular eigenvalues (there are one monopole and three dipoles strictly below the first degree-two eigenvalue, with no second radial mode below it). Its open-omission and strict variational arguments also apply below. Use signed fact 02d6256b9c4c5160 for the concentric two-sector exclusion, reproduced explicitly here for clarity. The pressure moments are formed from the two individual physical Neumann traces, not arbitrary extensions of a common trace and not assumed available from the same measured data without evaluating the candidate scatterers.

# Two-wall Neumann moments in the low annular band

Fix \(c\in\mathbb R^3\), \(0<a<R\), an incident plane wave \(e^{ikd\cdot x}\) with \(k>0\) and \(|d|=1\), and two bounded smooth connected sound-soft solids with connected exteriors. Assume
\[
 B_a(c)\subset D_i,\qquad \overline D_i\subset D_o,\qquad D_o\subset B_R(c).
\]
Set \(W=D_o\setminus\overline D_i\) and \(A=B_R(c)\setminus\overline B_a(c)\). Write \(\lambda_{1,\ell}\) for the first radial Dirichlet eigenvalue of \(A\) in angular degree \(\ell\). In the band
\[
                       \lambda_{1,1}<k^2\le\lambda_{1,2},
\]
the strict lower spectral subspace of the full three-dimensional annulus has four real dimensions. Its orthonormal basis consists of a positive radial monopole \(\phi_0\) and the three dipoles \(\phi_1,\phi_2,\phi_3\) in the first degree-one radial level. Use Cartesian angular factors \((x_j-c_j)/|x-c|\) for the dipoles, with a common radial normalization. The next radial degree-zero eigenvalue is strictly above \(\lambda_{1,2}\). Spectral multiplicities and endpoint bounds

Let \(u_i,u_o\) be the two physical total fields from the separate scattering problems for this wave. Write \(g_i=\partial_{\nu_i}u_i\), \(g_o=\partial_{\nu_o}u_o\) for their exterior Neumann derivatives, using normals pointing **out of the respective obstacles**. The following four complex numbers are defined whether or not the far fields match:
\[
 m_j=\frac{\displaystyle\int_{\partial D_o}\phi_jg_o\,dS
               -\int_{\partial D_i}\phi_jg_i\,dS}{\lambda_j-k^2},
 \qquad j=0,1,2,3,
\]
where \(\lambda_0=\lambda_{1,0}\) and \(\lambda_j=\lambda_{1,1}\) for \(1\le j\le3\). The radial factors extend smoothly to the two annular endpoints, so these integrals are also well-defined where an obstacle touches a bounding comparison sphere.

## The two-wall rank test

Choose a nonnegative nonzero Dirichlet ground state \(w\) on a connected component of \(W\), extending it by zero to the other components. Let
\[
 p=\frac{\displaystyle\int_W w(\phi_1,\phi_2,\phi_3)\,dx}
         {\displaystyle\int_W w\phi_0\,dx}\in\mathbb R^3,\qquad
 m_{\rm dip}=(m_1,m_2,m_3).
\]
The denominator is positive. If the physical far fields agree, the two real vectors
\[
 \operatorname{Re}(m_{\rm dip}-p\,m_0),\qquad
 \operatorname{Im}(m_{\rm dip}-p\,m_0)
\]
are linearly independent. In particular, in the case \(m_0\ne0\), a condition independent of the ground state is
\[
                            \operatorname{Im}(\overline{m_0}m_{\rm dip})\ne0 .
\]
Indeed, if this vector vanished then multiplication by \(\overline{m_0}\) would make \(m_{\rm dip}-p m_0\) real, and its two quadratures would be dependent. If \(m_0=0\), the full rank test already involves only the dipole moment vector computed from the two physical Neumann traces.

To prove the test, equality of the far fields gives \(u_i=u_o\) in the exterior of \(D_o\) by Rellich and unique continuation. Strict separation gives smoothness of \(u_i\) across \(\partial D_o\), so its value there is zero and its derivative along \(\nu_o\) equals \(g_o\). On the inner wall \(u_i=0\) and its derivative along the outward normal of \(W\) equals \(-g_i\). Apply Green's second identity to \(u_i\) and the real test \(\phi_j\), using \(\Delta u_i=-k^2u_i\) and \(\Delta\phi_j=-\lambda_j\phi_j\). Thus
\[
 (\lambda_j-k^2)\int_W\phi_j u_i\,dx
       =\int_{\partial D_o}\phi_jg_o\,dS-\int_{\partial D_i}\phi_jg_i\,dS .
\]
The integrals are bilinear, so taking real and imaginary parts gives exactly the coefficients of the two quadrature projections.

The restrictions of \(\operatorname{Re}u_i,\operatorname{Im}u_i\) to \(W\) are independent real Dirichlet eigenfunctions at \(k^2\). Any real relation even on one component would continue in the connected physical exterior of \(D_i\), contradicting the two recurrent incident phases at infinity. In each component its simple ground-state eigenvalue is strictly below \(k^2\). Upon extending by zero to \(A\), the ground state and the two quadratures span a real three-dimensional trial space with Rayleigh quotients \(\le k^2\). Their cross terms with the ground state vanish by the different eigenvalues on its component.

Unless \(D_i=B_a(c)\) and \(D_o=B_R(c)\), there is a nonempty open subset of \(A\) omitted by \(W\). If the inner body differs from the core, use its open portion in \(A\). Otherwise use the part of the circumball outside the closed outer body, which is nonempty and open by regular openness of the smooth solid. Projection onto the strict lower subspace is injective on the trial space. A nonzero vector in its kernel would have quotient at least \(k^2\) from the annular spectral expansion, hence would attain equality and be an annular eigenfunction at \(k^2\). It is zero on the omitted open set, contrary to unique continuation. This handles \(k^2=\lambda_{1,2}\) with the same strict spectral cutoff.

The exceptional full annulus cannot match at any positive frequency. Its physical total has nonzero incoming coefficients in both monopole and first angular dipole sectors because the incident wave has them and the scattering correction is outgoing. If both walls were Dirichlet for that total, each sector would satisfy the annular radial determinant. The degree-zero determinant requires \(k(R-a)\in\pi\mathbb Z\); degree one requires \(k(R-a)-[\arctan(kR)-\arctan(ka)]\in\pi\mathbb Z\). The bracket lies in \((0,\pi/2)\). Incompatibility of the concentric radial conditions

In the four real coordinates of the strict lower subspace the ground state projects to a positive multiple of \((1,p)\). Quotienting by its line is exactly the real linear map \((q_0,q_{\rm dip})\mapsto q_{\rm dip}-p q_0\). Injectivity on the three-dimensional trial space says that the two quadrature vectors remain independent in this quotient, proving the test.

## A common rotation about the incident axis

Suppose the domains are invariant under the same nonidentity rotation about the line through \(c\) parallel to \(d\). The two physical totals inherit that rotation by covariance and exterior uniqueness. The annular dipoles transform as a spatial vector, so the moment vector \(m_{\rm dip}\) is complex axial. One may choose a rotation-invariant nonnegative ground state \(w\) for the rank test, in which case \(p\) is real axial. If the rotation permutes some components, average the nonnegative ground state of a component over the closure of the rotation group. The weak eigenvalue equation on \(W\) is preserved under this averaging, the average is nonzero by positivity of its integral, and its eigenvalue remains strictly below \(k^2\). The projection argument applies to this averaged ground state as well. The two vectors in the rank test are now collinear, giving a contradiction for every wave in the stated band. The result allows finite rotational symmetry and does not require reflection.
