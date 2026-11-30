# A width obstruction for a convex inner sound-soft obstacle

Let \(K\subset\mathbb R^3\) be a compact convex body with \(C^2\) boundary, and let \(D_o\) be a bounded smooth obstacle with connected exterior and \(K\subset D_o\). Define the outward Hausdorff width
\[
 \delta=d_H(K,\overline{D_o})
       =\max_{x\in\overline{D_o}}\operatorname{dist}(x,K).
\]
If the two obstacles have the same full complex far field for one unit plane wave of wavenumber \(k>0\), then
\[
 k\delta> j_{0,1},
\]
where \(j_{0,1}\) is the first positive zero of the ordinary Bessel function \(J_0\). The conclusion allows any shell multiplicity and any shape of the outer boundary. [DLMF, Bessel function zeros](https://dlmf.nist.gov/10.21.i)

## Normal slices and a strict lower bound

Set \(\Omega=D_o\setminus K\) and \(L_\delta=\{x:0<\operatorname{dist}(x,K)<\delta\}\). Then \(\Omega\subseteq L_\delta\), since the distance strictly increases on each outward normal ray and no interior point of \(D_o\setminus K\) can maximize it. Equal far fields and Rellich give a zero outer trace for the inner total field. Its restriction to \(\Omega\) is therefore a Dirichlet eigenfunction at \(k^2\). The restriction is nontrivial by interior continuation in the connected exterior of the convex body, since the incident part has modulus one and the scattered part decays. In particular \(k^2\ge\lambda_1(\Omega)\).

Every exterior point has a unique nearest point on \(K\), and the segment joining them follows the outward normal. Conversely every outward normal ray has its starting point as the unique projection onto \(K\), by the supporting-plane inequality. Hence \(x=y+t\nu(y)\) gives global coordinates on \(L_\delta\), with \(y\in\partial K\) and \(0<t<\delta\). In the convention \(\kappa_i\ge0\) for the eigenvalues of \(D\nu\) on the tangent plane, the Jacobian is
\[
 J_y(t)=(1+\kappa_1(y)t)(1+\kappa_2(y)t)=1+H_y t+G_y t^2,
 \quad H_y=\kappa_1+\kappa_2,\quad G_y=\kappa_1\kappa_2 .
\]
The normal derivative is an orthogonal component of the gradient. Extend \(H^1_0(\Omega)\) functions by zero to \(H^1_0(L_\delta)\) and retain only the normal derivative in the energy. The zero extension follows by approximation by compactly supported smooth functions, so it requires no star-shapedness of the outer obstacle. The same approximation in the global coordinates justifies applying the one-dimensional inequalities on \(H^1_0(0,\delta)\) to the normal slices.

For \(w\in H^1_0(0,\delta)\), the weights \(1,t,t^2\) in the derivative and mass integrals have Poincaré constants at least \(\pi^2/\delta^2,j_{0,1}^2/\delta^2,\pi^2/\delta^2\), respectively. The constant weight is the interval inequality. For weight \(t\), \(w(|x|)\) is a radial \(H^1_0\) function on the planar disk of radius \(\delta\), as follows by approximating \(w\) by functions vanishing near both endpoints. The disk ground state is \(J_0(j_{0,1}|x|/\delta)\), which is positive inside and solves the Dirichlet eigenvalue problem. The point trace at \(t=0\) is immaterial to this lower bound. For weight \(t^2\) use \(f(t)=t w(t)\), for which \(\int |f'|^2=\int t^2|w'|^2\) by integration by parts and \(\int |f|^2=\int t^2|w|^2\).

Since \(H_y,G_y\ge0\), adding the three weighted inequalities yields
\[
 \delta^2\lambda_1(\Omega)\ \ge\
 j_{0,1}^2+(\pi^2-j_{0,1}^2)m_\delta,\qquad
 m_\delta=\min_{\substack{y\in\partial K\\0\le t\le\delta}}
          \frac{1+G_y t^2}{1+H_y t+G_y t^2}
 \ \ge\ \frac{1}{1+\delta\max_{\partial K}H_y}>0 .
\]
The disk ground state has \(j_{0,1}^2<\pi^2\), also by strict domain monotonicity from the square of side \(\sqrt2\,\delta\) inscribed in the disk. The nondegenerate constant term thus retains a positive gap above \(j_{0,1}^2\) for every fixed inner body and width.

## Curvature anisotropy and an annular comparison

Alternatively on each normal slice set \(f=\sqrt{J_y}\,w\). Integration by parts at the zero endpoints gives the exact normal energy
\[
 \int_0^\delta J_y|w'|^2\,dt
   =\int_0^\delta\bigl(|f'|^2+V_y|f|^2\bigr)\,dt,\qquad
 V_y=\frac{(\sqrt{J_y})''}{\sqrt{J_y}}
     =-\frac{(\kappa_1-\kappa_2)^2}{4J_y^2}.
\]
This is the outward convex form of the normal-coordinate method of Freitas and Krejčiřík, who treat two-sided curved layers and derive the same curvature potential. Here convexity makes the outward chart global for every width. [Freitas–Krejčiřík, Theorem 1, Proposition 1 and equations (13)–(15)](https://arxiv.org/pdf/1602.04990)

Put \(D=\max_{\partial K}|\kappa_1-\kappa_2|\). The estimate \(J_y\ge1\) immediately gives \(\lambda_1(\Omega)\ge\pi^2/\delta^2-D^2/4\), which is useful for nearly umbilic bodies. A stronger comparison uses \(J_y(t)\ge 1+d_y t\) for \(d_y=|\kappa_1-\kappa_2|\), so
\[
 V_y(t)\ge-\frac{D^2}{4(1+Dt)^2}.
\]
For \(D>0\) this is exactly the conjugated radial potential of the planar annulus of radii \(D^{-1}\) and \(D^{-1}+\delta\). Its Dirichlet ground state is radial by rotation invariance and simplicity. Thus \(\lambda_1(\Omega)\) is at least the first eigenvalue of that annulus. For \(D=0\) the corresponding bound is \(\pi^2/\delta^2\). Each lower bound may be used in the necessary condition \(k^2\ge\lambda_1(\Omega)\).

The universal spectral constant \(j_{0,1}\) is sharp as the inner geometry varies. An ellipsoid with semiaxes \(a,a,L\), where \(a<\delta\), has outward layer containing the product of the planar annulus \(a<\rho<\delta\) and \(-L<z<L\). Those points lie outside the ellipsoid since \(\rho>a\), and their distance to it is at most \(\rho\) since the corresponding axis point lies inside it. The product gives an upper bound \(\lambda_1(\{a<\rho<\delta\})+\pi^2/(4L^2)\) on the first layer eigenvalue. As \(a\downarrow0\), the annular eigenvalue tends to the disk eigenvalue, by testing with the disk ground state times a logarithmic cutoff on \([a,\sqrt{a\delta}]\) whose radial energy tends to zero. Letting \(L\to\infty\) gives the sharp limit for the spectral estimate. This example concerns the shell eigenvalue alone.
