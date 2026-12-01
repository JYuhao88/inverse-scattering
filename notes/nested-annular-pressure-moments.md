# Two-wall Neumann moments in the low annular band

Fix \(c\in\mathbb R^3\), \(0<a<R\), an incident plane wave \(e^{ikd\cdot x}\) with \(k>0\) and \(|d|=1\), and two bounded smooth connected sound-soft solids with connected exteriors. Assume
\[
 B_a(c)\subset D_i,\qquad \overline D_i\subset D_o,\qquad D_o\subset B_R(c).
\]
Set \(W=D_o\setminus\overline D_i\) and \(A=B_R(c)\setminus\overline B_a(c)\). Write \(\lambda_{1,\ell}\) for the first radial Dirichlet eigenvalue of \(A\) in angular degree \(\ell\). In the band
\[
                       \lambda_{1,1}<k^2\le\lambda_{1,2},
\]
the strict lower spectral subspace of the full three-dimensional annulus has four real dimensions. Its orthonormal basis consists of a positive radial monopole \(\phi_0\) and the three dipoles \(\phi_1,\phi_2,\phi_3\) in the first degree-one radial level. Use Cartesian angular factors \((x_j-c_j)/|x-c|\) for the dipoles, with a common radial normalization. The next radial degree-zero eigenvalue is strictly above \(\lambda_{1,2}\). [Spectral multiplicities and endpoint bounds](annular-discrepancy-count.md#computing-the-sixth-threshold)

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

The exceptional full annulus cannot match at any positive frequency. Its physical total has nonzero incoming coefficients in both monopole and first angular dipole sectors because the incident wave has them and the scattering correction is outgoing. If both walls were Dirichlet for that total, each sector would satisfy the annular radial determinant. The degree-zero determinant requires \(k(R-a)\in\pi\mathbb Z\); degree one requires \(k(R-a)-[\arctan(kR)-\arctan(ka)]\in\pi\mathbb Z\). The bracket lies in \((0,\pi/2)\). [Incompatibility of the concentric radial conditions](annular-candidate-count.md#why-the-annular-count-is-strict)

In the four real coordinates of the strict lower subspace the ground state projects to a positive multiple of \((1,p)\). Quotienting by its line is exactly the real linear map \((q_0,q_{\rm dip})\mapsto q_{\rm dip}-p q_0\). Injectivity on the three-dimensional trial space says that the two quadrature vectors remain independent in this quotient, proving the test.

## A common rotation about the incident axis

Suppose the domains are invariant under the same nonidentity rotation about the line through \(c\) parallel to \(d\). The two physical totals inherit that rotation by covariance and exterior uniqueness. The annular dipoles transform as a spatial vector, so the moment vector \(m_{\rm dip}\) is complex axial. One may choose a rotation-invariant nonnegative ground state \(w\) for the rank test, in which case \(p\) is real axial. If the rotation permutes some components, average the nonnegative ground state of a component over the closure of the rotation group. The weak eigenvalue equation on \(W\) is preserved under this averaging, the average is nonzero by positivity of its integral, and its eigenvalue remains strictly below \(k^2\). The projection argument applies to this averaged ground state as well. The two vectors in the rank test are now collinear, giving a contradiction for every wave in the stated band. The result allows finite rotational symmetry and does not require reflection.

The native Danus cold review checked the physical Green identity, strict spectral projection, quotient-rank and phase tests, and finite-rotation obstruction. [Signed fact](../experiments/danus/signed-runs/nested-annular-pressure-moments/d2c7bd5c1b94fbec.md) · [Verification receipt](../experiments/danus/signed-runs/nested-annular-pressure-moments/receipt.json)
