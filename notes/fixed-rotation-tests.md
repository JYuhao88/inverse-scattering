# Fixed-pair tests from transverse Killing fields

Let \(D_i\Subset D_o\) be smooth sound-soft obstacles with connected exteriors. Use the individual domain normals \(\nu_i,\nu_o\), so the shell normal is \(-\nu_i\) on the inner wall and \(\nu_o\) on the outer wall. Work at a fixed real \(k>0\). If one plane-wave far field matches, the physical total fields agree in the outer exterior, and the inner field supplies the Dirichlet shell mode whose individual normal traces are the two physical traces. When the bodies share the axial mirror symmetry, the same conclusion holds for the real and imaginary components of each of the two standing total fields. These components give known real trace pairs on the two walls. [Physical shell criterion](shell-matching.md)

## A second-order trace test

Let \(X(x)=a+Lx\) be a Euclidean Killing field, with \(L^{\mathsf T}=-L\), and write \(\mathcal X=X\cdot\nabla\). On either wall split \(X=h\nu+Y\) into its scalar normal component \(h=X\cdot\nu\) and its tangent field \(Y\). Define \(W=hY\) and the real boundary differential operator
\[
 {\cal D}_X g=2 W\cdot\nabla_\Gamma g+(\operatorname{div}_\Gamma W)g .
\]
If \(u=0\) on the wall and \((\Delta+k^2)u=0\), put \(g_u=\partial_\nu u\). Then the second derivative has the exact trace
\[
 (\mathcal X^2u)|_\Gamma={\cal D}_X g_u. \tag{1}
\]
In fact the Dirichlet trace gives \(\nabla u=g_u\nu\). With the sign convention \({\rm II}(Y,Y)=\langle D_Y\nu,Y\rangle\), the tangential and mixed Hessian components are \(g_u{\rm II}(Y,Y)\) and \(Yg_u\), respectively. The normal-normal component is \(-Hg_u\) because \(\Delta u=0\) on the wall, with \(H=\operatorname{div}_\Gamma\nu\). Expanding \(\mathcal X^2u\) yields
\[
 2hYg_u+\bigl({\rm II}(Y,Y)+\nu\cdot D_X X-Hh^2\bigr)g_u
 =2hYg_u+(Yh-Hh^2)g_u.
\]
Here \(D_X X=D_Y X+hL\nu\), whose last term has zero normal component, and \(Yh=\nu\cdot D_Y X+{\rm II}(Y,Y)\). Finally, \(\operatorname{div}_\Gamma Y=-Hh\) because the tangential trace of the skew matrix \(L\) is zero. This proves (1).

The operators \(\mathcal X\) and \(\mathcal X^2\) commute with the Laplacian. If \(u,v\) are two real Dirichlet shell eigenfunctions at \(k^2\), Green's identity for \(\mathcal X^2u,v\) gives equality of \(\int_\Gamma g_v{\cal D}_X g_u\,dS\) between the two walls. Integration by parts on each closed wall gives the following explicit test. For a match, all pairs of real physical standing components as above must satisfy
\[
 \int_{\Gamma_o} W_o\cdot(g_{o,v}\nabla_{\Gamma_o}g_{o,u}
                         -g_{o,u}\nabla_{\Gamma_o}g_{o,v})\,dS
 =
 \int_{\Gamma_i} W_i\cdot(g_{i,v}\nabla_{\Gamma_i}g_{i,u}
                         -g_{i,u}\nabla_{\Gamma_i}g_{i,v})\,dS .
 \tag{2}
\]
In particular a nonzero difference computed from the two direct scattering solutions excludes matching at the prescribed pair and frequency, at any shell multiplicity. Equation (2) uses the fixed walls and the two direct scattering solutions. Polarizing the quadratic map \(X\mapsto W\) gives the corresponding test for the symmetrized second derivative \(\mathcal X\mathcal Y+\mathcal Y\mathcal X\), with weight \(W=h_XY_T+h_YX_T\). The antisymmetrized derivative is the first-order Killing commutator. [First-order force and torque identities](shape-matching.md#common-translations-rotations-and-dilations)

## Meridional evaluation and mirror parity

Take an arclength meridian of each surface of revolution, with cylindrical coordinates \((\rho,z)\), normal \(\nu=\nu_\rho e_\rho+\nu_z e_z\), and oriented tangent \(t=\nu_z e_\rho-\nu_\rho e_z\). A transverse rotation about the \(y\)-axis through \(c e_z\) has vector field \(X=(z-c)e_x-xe_z\). Its normal and meridional tangent components are \(\cos\phi\,A_c\) and \(\cos\phi\,B_c\), where
\[
 A_c=(z-c)\nu_\rho-\rho\nu_z,\qquad B_c=(z-c)t_\rho-\rho t_z .
\]
For invariant traces the wall integral in (2) is
\[
 \pi\int \rho A_c B_c\,(g_v\partial_s g_u-g_u\partial_s g_v)\,ds . \tag{3}
\]
The integral sums over the meridians of the wall components. Any poles have zero surface measure, and (2) is smooth there. The same formula for the transverse translation \(X=e_x\) uses \(A=\nu_\rho,B=t_\rho\). The coefficient of \(c^2\) in (3) is exactly that translation test. The constant and linear coefficients give the rotation and the mixed translation–rotation tests.

Under equatorial reflection \(A_0,t_\rho\) are odd and \(B_0,\nu_\rho\) are even. Reflection reverses the chosen arclength orientation, so the skew current \(g_v\partial_s g_u-g_u\partial_s g_v\) has odd parity for two traces of the same parity and even parity for traces of opposite parity. Thus the constant and quadratic coefficients test same-parity pairs, while the linear coefficient tests opposite parity. These formulas also apply to signed phase currents, by taking \(u,v\) to be the real and imaginary components of one standing field.

At the level of trace algebra, (2) is independent of the first-order force and torque constraints. For example, take concentric round walls of radii \(R_i<R_o\) and assign smooth even test traces \(g_u=1\), \(g_v=1+\eta z^2\) on each one, with a fixed \(\eta>0\). The first-order moments vanish on each wall for all pairs from the two trace vectors: rotation about the center is tangent and the translation weight is odd under inversion. For \(X=e_x\) on the radius-\(R\) wall,
\[
 W\cdot(g_v\nabla g_u-g_u\nabla g_v)=2\eta x^2 z^2/R^3 .
\]
The integral is \(8\pi\eta R^3/15\). Indeed mixed coordinate fourth moments on the unit sphere are equal by rotational symmetry, and integrating \(z^4\) in polar coordinates gives mean \(1/5\); the identity \((x^2+y^2+z^2)^2=1\) gives mean \(1/15\) for \(x^2z^2\). The two wall values differ. The example separates the two moment constraints at the level of assigned traces.

## Quantitative bound for paired traces

On the real Hilbert space \(\mathcal H=L^2(\Gamma_o)\oplus L^2(\Gamma_i)\) set \({\cal D}={\cal D}_{X,o}\oplus(-{\cal D}_{X,i})\). On smooth data this operator is skew by integration by parts. Let \(T\) be the finite-dimensional space of paired shell normal traces at \(k^2\), and let \(P_T\) be its orthogonal projection. Equation (2) shows that \(\langle H,{\cal D}G\rangle=0\) whenever \(G,H\in T\).

For any two smooth measured trace pairs \(G,H\), take a certified upper bound \(C_X\) on the operator norm of \({\cal D}|_T:T\to\mathcal H\), finite because the eigenfunctions have smooth traces and \(T\) is finite dimensional. Decompose the residual using the projections. Skewness and the vanishing on \(T\) give
\[
 \begin{aligned}
 |\langle H,{\cal D}G\rangle|
 &\le \|{\cal D}G\|\,\|H-P_TH\|
    +\|{\cal D}P_TH\|\,\|G-P_TG\|\\
 &\le \|{\cal D}G\|\operatorname{dist}(H,T)
    +C_X\|H\|\operatorname{dist}(G,T).
 \end{aligned}
\]
A certified nonzero skew moment therefore bounds the larger of the two trace distances from below by the moment divided by \(\|{\cal D}G\|+C_X\|H\|\). The strict test in (2) itself uses only the two direct solutions and their first tangential trace derivatives. The quantitative distance estimate also uses the finite-dimensional operator bound.

[FixedRotationTests.lean](../InverseScattering/FixedRotationTests.lean) verifies the two Hilbert-space bounds from skewness and vanishing of the moment on the attainable trace subspace. To instantiate its algebraic map on all of the chosen space, take the smooth trace pairs with the \(L^2\) inner product. The finite-dimensional space \(T\) admits an orthogonal projection there, and the distance to \(T\) agrees with its distance in the completion. This keeps every tangential derivative in the domain of \({\cal D}\). The differential identity (1) and Green step (2) are the analytical inputs.
