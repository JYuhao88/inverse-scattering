# Equatorial and cylindrical stresses of an abnormal resonant shell

Let \(\Omega\) be a bounded smooth strictly nested shell in \(\mathbb R^3\), with a common rotation axis and equatorial reflection. Fix \(k>0\). Let \(U_+=(u_1,u_2)^{\mathsf T}\) and \(U_-=(u_3,u_4)^{\mathsf T}\) be two independent real axisymmetric Dirichlet modes in the even and odd parities, respectively, at \(k^2\). At an exact physical double match these can be taken to be the real and imaginary parts of the cosine and sine total fields. Write \(U=(U_+,U_-)^{\mathsf T}\). An abnormality of the two-wall shape constraints supplies symmetric real matrices \(A,B\) with \(H\ne0\) such that
\[
  (\partial_\nu U)^{\mathsf T}H\,\partial_\nu U=0
       \quad\text{on both walls},\qquad H=\operatorname{diag}(A,B).
 \tag{1}
\]
The conclusions below require (1) on both walls. A relation on the outer wall alone can leave a flux from the inner wall. [Hadamard rank formulation](resonant-trace-constraint-rank.md)

## Compact stress and the equatorial test

Set \(q=U^{\mathsf T}HU\) and \(R_{ij}=(\partial_i U)^{\mathsf T}H\partial_j U\) on the shell. Extend both by zero. The Dirichlet condition gives \(q=dq=0\) on the walls, and its Hessian there is \(2(\partial_\nu U)^{\mathsf T}H\partial_\nu U\,\nu\otimes\nu=0\) by (1). Thus \(q\) is \(C^2\) after extension. The same computation gives \(R_{ij}=0\) at the walls, so its extension is continuous. The symmetric compactly supported stress
\[
                        S_{ij}=R_{ij}-\tfrac14\partial_{ij}q
\]
has zero divergence. In the shell the equation gives
\(\Delta q=2\,\operatorname{tr}R-2k^2q\) and
\(\partial_j R_{ij}=\frac12\partial_i(\operatorname{tr}R-k^2q)\), summing in \(j\). This gives the claim there and, because the stress has zero boundary limit, also distributionally across the walls. Multipliers \(x_i\) with a cutoff equal to one on the support then give \(\int S_{ij}=0\). Integrating the Hessian terms away yields \(\int R_{ij}=0\) and then \(\int q=0\). These global unweighted identities agree with the affine Rellich identities. [Affine pressure tensor](fixed-projector-test.md#an-anisotropic-pressure-test-without-a-spectral-calculation)

Integrating the \(z\) row of the divergence equation in the transverse variables shows that \(\int_{\mathbb R^2}S_{zz}(x_T,z)\,dx_T\) is constant in \(z\) and hence zero. In particular, with the signed axial mass and kinetic marginals
\[
 m_z(z)=\int_{\mathbb R^2} q(x_T,z)\,dx_T,\qquad
 e_z(z)=\int_{\mathbb R^2}R_{zz}(x_T,z)\,dx_T ,
\]
one has \(m_z''=4e_z\), including on slices meeting a wall. Consequently \(\int e_z=0\) and \(\int z^2e_z=\frac12\int q=0\). These identities hold with the analogous marginals in any fixed spatial direction. Equatorial symmetry makes the axial kinetic marginal even, so the two zero moments with weights \(1,z^2\) rule out a nonzero marginal with at most one sign change on \(z>0\).

At the equatorial cut \(C=\Omega\cap\{z=0\}\), put \(f=U_+|_C\) and \(h=\partial_z U_-|_C\). Reflection gives \(\partial_z U_+=0\) and \(U_-=0\) there. The \(S_{zz}\) flux condition and the equation for \(U_+\) give the matrix test
\[
 \boxed{\qquad
 \operatorname{tr}\left(B\int_C h h^{\mathsf T}\right)
 =
 \operatorname{tr}\left(A\int_C
       \left[\sum_{\alpha=1}^2(\partial_\alpha f)(\partial_\alpha f)^{\mathsf T}
                    -k^2 f f^{\mathsf T}\right]\right).
 \qquad}                                                          \tag{2}
\]
Indeed \(q_{zz}|_C=2h^{\mathsf T}Bh+2f^{\mathsf T}A\,\partial_z^2U_+\), and
\(\partial_z^2U_+=-\Delta_T f-k^2 f\). Integrate the transverse Laplacian by parts using the zero wall values of \(f\) on the cut boundary. At a smooth mirror-invariant wall the equatorial intersection is transverse because the wall normal is horizontal there. If the cut is nonempty and the shell is connected, \(\int_C h h^{\mathsf T}\) is positive definite: a kernel combination would have zero Cauchy values on an open equatorial patch. The ordinary mass matrix \(\int_C f f^{\mathsf T}\) is positive definite by the same argument for the even fields.

Equation (2) is a signed, within-parity pressure identity. The mixed-parity Green identities \(\int_C f_i h_j=0\) test different products. At a hypothetical physical match all entries of (2) can be formed from the physical inner solution on the specified cut. Thus, after finding candidate abnormal matrices from outer-wall products, one can reject each matrix that violates (2), even before testing the inner-wall quadratic relation. [Mixed-parity equatorial Green tests](equatorial-tests.md#a-primitive-test-from-the-half-shell)

## Cylindrical weighted cancellations

Write \(\rho\) for distance to the rotation axis. First suppose the shell closure is separated from the axis. For any smooth spatial \(F\), the divergence identity and integration by parts give
\[
       \int_\Omega R:D^2F=\tfrac14\int_\Omega q\,\Delta^2F .
\]
Only the values of \(F\) near the compact support matter. For \(F=\rho\), its Hessian has only an azimuthal entry, whereas each mode is axisymmetric. Since \(\Delta\rho=\rho^{-1}\) and \(\Delta^2\rho=\rho^{-3}\) off the axis, this gives
\[
                        \int_\Omega \rho^{-3} q\,dx=0.               \tag{3}
\]
For \(F=\log\rho\), the Hessian has meridional radial entry \(-\rho^{-2}\) and azimuthal entry \(+\rho^{-2}\), and the Laplacian is zero. Thus
\[
               \int_\Omega \rho^{-2}(\partial_\rho U)^{\mathsf T}
                                          H\,\partial_\rho U\,dx=0. \tag{4}
\]
Taking \(F=\rho^2/2\) gives the same zero kinetic moment without the weight. Equations (3) and (4), together with the unweighted zero moments, imply that any nonzero radial marginal of the signed mass or radial kinetic density cannot have at most one sign change. In fact, if a marginal changes sign only at \(\rho_0\), subtract the weight's value at \(\rho_0\) from the strictly decreasing weight. The weighted difference has one strict sign on a positive-measure set and a weak sign everywhere, contrary to the two vanishing moments. The radial measure in this argument carries the usual positive Jacobian \(\rho\).

When the shell can meet the axis, the mass identity has a regularized form. Put \(m_\rho(\rho)=\int_{\mathbb R}q(\rho,z)\,dz\) using the zero extension. The radial row of the rotationally invariant divergence equation reads
\[
 \partial_\rho(\rho S_{\rho\rho})
      +\partial_z(\rho S_{\rho z})=S_{\phi\phi}
                                     =-\frac{1}{4\rho}\partial_\rho q .
\]
The last equality uses axisymmetry and the azimuthal Hessian of a scalar. Integrating in \(z\) and then in \(\rho>0\) gives \(\int_0^\infty m_\rho'(\rho)/\rho\,d\rho=0\). The radial stress endpoint at zero vanishes because \(S\) is bounded. The derivative integrand is bounded near zero because \(q\) is rotationally invariant and \(C^2\). Integration by parts yields the finite identity
\[
                \int_0^\infty \frac{m_\rho(\rho)-m_\rho(0)}{\rho^2}\,d\rho=0 .
                                                                    \tag{5}
\]
Thus if this marginal is nonconstant, its axis value can be neither its global maximum nor its global minimum. Equation (5) reduces to (3) when \(m_\rho(0)=0\) and the shell is separated from the axis.

These tests use global fields and the two-wall cancellation. For instance, a certified radial mass marginal with one sign change excludes the tested abnormal pair of matrices in an axis-free shell even when every equatorial Taylor-product order test is inconclusive. The matrix signature alone does not fix the sign changes of these signed marginals. The identities leave open universal exclusion of all indefinite abnormalities in general shells.
