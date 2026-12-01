# A strict two-wall test using tangential derivatives of the physical Neumann traces

Let \(D_i\Subset D_o\) be nonempty bounded smooth sound-soft solids with connected exteriors, illuminated by the same unit plane wave at \(k>0\). Use the outward normal of each solid on its own wall \(\Gamma_j=\partial D_j\). Write \(S_j=D_{\Gamma_j}\nu_j\) for the shape operator, \(H_j=\operatorname{tr} S_j\) for its unnormalized mean curvature, and \(w_j=(x-c)\cdot\nu_j\) for an arbitrary fixed center \(c\). Use the surface Laplacian with nonpositive spectrum. For a real wall trace \(g\), define
\[
 \mathcal Q_j[g]=\int_{\Gamma_j}\left[
   \big\langle(3H_j I+5S_j)\nabla_{\Gamma_j}g,\nabla_{\Gamma_j}g\big\rangle
   +\left(H_j^3+2H_j|S_j|^2+\operatorname{tr}(S_j^3)
                  -2\Delta_{\Gamma_j}H_j-\frac{k^4}{5}w_j\right)g^2
                          \right]\,dS . \tag{1}
\]
All the derivatives of \(g\) here are tangential and of first order. Equivalently the \(-2\Delta_\Gamma H\) contribution can be evaluated as \(4\int g\,\nabla_\Gamma H\cdot\nabla_\Gamma g\).

**Test.** For each wall take the real and imaginary Neumann traces of its own physical total field. If the complete far fields agree, the \(2\times2\) real matrix obtained by polarizing \(\mathcal Q_i-\mathcal Q_o\) on the two physical trace columns is positive definite. For common equatorial reflection and axial incidence, the same statement holds for all four real standing-wave columns together. Any nonpositive direction, including a genuinely zero eigenvalue, rules out equality. The forms need no convexity, sign of curvature, or bound on shell multiplicity. [Physical shell matching and four-mode independence](shell-matching.md)

## Boundary computation and strictness

For a hypothetical match, let \(u\) be a real linear combination of the corresponding quadratures of the inner total field on \(\Omega=D_o\setminus\overline D_i\). Then \(u|_{\partial\Omega}=0\) and \(\Delta u=-k^2u\). Its outer normal derivative with respect to \(D_o\) equals that of the same quadrature combination of the outer physical field. On both walls smooth regularity and continuity of the actual matching field justify the derivatives below. First use the outward **shell** normal and denote its corresponding data by \(\nu,S,H,g\).

Apply the Euclidean Reilly identity to each component of \(F=\nabla u\) and sum. The scalar identity for a real \(f\) is
\[
 \int_\Omega\big((\Delta f)^2-|D^2f|^2\big)
 =\int_{\partial\Omega}
       \left[H f_\nu^2+2 f_\nu\Delta_\Gamma f
                      +\langle S\nabla_\Gamma f,\nabla_\Gamma f\rangle\right]\,dS .
 \tag{2}
\]
It follows directly by integrating the divergence of
\((\Delta f)\nabla f-D^2f\,\nabla f\), decomposing at the wall, and integrating \(-\nabla_\Gamma f\cdot\nabla_\Gamma f_\nu\) by parts on the closed surface. [Reilly, Theorem 1](https://doi.org/10.1512/iumj.1977.26.26036)

On the boundary, \(F=g\nu\), \(\partial_\nu F=\nabla_\Gamma g-Hg\nu\), and \(D_XF=(Xg)\nu+g SX\) for a tangent vector \(X\). The first two equalities follow from the zero Dirichlet trace and the boundary value \(\Delta u=0\). Codazzi in Euclidean space gives \(\Delta_\Gamma\nu=\nabla_\Gamma H-|S|^2\nu\), by summing the derivatives of \(D_X\nu=SX\) in an intrinsic geodesic frame. Hence
\[
 \Delta_\Gamma F=(\Delta_\Gamma g-g|S|^2)\nu+2S\nabla_\Gamma g+g\nabla_\Gamma H .
\]
The three terms in (2), after summing components, are respectively
\[
\begin{aligned}
 &H|\nabla_\Gamma g|^2+H^3g^2,\\
 &4\langle S\nabla_\Gamma g,\nabla_\Gamma g\rangle
 +2g\nabla_\Gamma H\cdot\nabla_\Gamma g-2Hg\Delta_\Gamma g+2H|S|^2g^2,\\
 &\langle S\nabla_\Gamma g,\nabla_\Gamma g\rangle+\operatorname{tr}(S^3)g^2 .
\end{aligned}
\]
Surface integration by parts gives the integrand of (1) apart from its \(w\) term. At the inner wall the shell orientation reverses \(S,H,g\); the resulting quadratic integral changes sign when written in terms of the inner solid's outward quantities. The same is true of \(w g^2\).

Let \(T=D^3u\) and let \(v_j=\sum_{a=1}^3 T_{jaa}=\partial_j\Delta u\) be its trace vector. The symmetric cubic trace part in three dimensions is \(E(v)_{abc}=(v_a\delta_{bc}+v_b\delta_{ac}+v_c\delta_{ab})/5\). It has trace \(v\), and direct contraction gives \(\langle T,E(v)\rangle=|E(v)|^2=3|v|^2/5\). Consequently
\[
 \int_\Omega (|\Delta F|^2-|D^2 F|^2)
 =\frac25 k^6\int_\Omega u^2-\int_\Omega |T-E(v)|^2 .
\]
Here \( |\Delta F|^2=k^4|\nabla u|^2\) and the Dirichlet energy identity gives \(\int|\nabla u|^2=k^2\int u^2\). The exact Rellich identity \(\int_{\Gamma_o}w_o g_o^2-\int_{\Gamma_i}w_i g_i^2=2k^2\int_\Omega u^2\) now removes this mass term, so
\[
                   \mathcal Q_i[g_i]-\mathcal Q_o[g_o]
                    =\int_\Omega |D^3u-E(\nabla\Delta u)|^2 . \tag{3}
\]
The center \(c\) is arbitrary because the Rellich identity uses the translated dilation field \(x-c\). [Boundary Rellich identity](radial-pressure-gap.md) · [Lean cubic trace decomposition](../InverseScattering/CubicTraceEnergy.lean)

If the right side of (3) is zero, smoothness gives \(D^3u=E(-k^2\nabla u)\) on every open shell component. For \(i\ne j\), comparing \(\partial_j u_{iii}\) with \(\partial_i u_{iij}\) gives \(u_{ij}=0\). Comparing \(\partial_j u_{iij}\) with \(\partial_i u_{ijj}\) gives \(u_{ii}=u_{jj}\), so \(D^2u=-(k^2/3)uI\). Differentiating this diagonal formula yields \(u_{iij}=-(k^2/3)u_j\) for \(i\ne j\), whereas the cubic identity gives \(u_{iij}=-(k^2/5)u_j\). Thus \(\nabla u=0\), and the Helmholtz equation forces \(u=0\). The real and imaginary parts of the traveling field are independent on the shell. A relation would extend by unique continuation to the inner exterior and evaluating far along the incident direction at phases \(1\) and \(i\) forces its two coefficients to be zero. In the mirror case the four standing quadratures have the analogous independence stated in the shell theorem. This proves strict positive definiteness in both formulations.

For axial symmetry the tangential derivative in (1) is the ordinary meridional arclength derivative and integration uses the surface area weight \(2\pi\rho\). For the sector-by-sector calculation take the center at the intersection of the axis and the reflection plane. All coefficients then have reflection symmetry, so the mixed even/odd entries vanish and the four-column matrix splits into two real \(2\times2\) sectors. With an off-plane center use the full matrix for an arbitrary candidate pair: the axial translation term in the weight can contribute a mixed entry. The criterion therefore uses two curvature-weighted surface matrices computed from the actual wall fields, with no shell eigenbasis. It is a necessary condition on a fixed pair; the argument gives no general reason that a physical pair must violate it.

## Certifying a negative direction with finitely many measured modes

Suppose the inner obstacle for the measurement satisfies \(\overline D_i\subset B_t(c)\). Choose \(b>t\) such that the entire proposed outer wall has positive clearance from \(\overline B_b(c)\). An a priori certified \(M_c(t)\) in the [measured containing-ball formula](measured-containing-balls.md) bounds the discarded blocks of the translated scattered series after degree \(L\). In fact, the terminating Hankel polynomial in reverse coefficient order gives \(|z h_\ell^{(1)}(z)|\le C_\ell z^{-\ell}e^z\) for positive real \(z\), and the positive squared-modulus series gives the lower bound \(C_\ell z^{-\ell}\). Thus the outgoing remainder on \(r\ge b\) has bound
\[
  \|u^s-u^s_{\le L}\|_\infty
       \le e^{kb}(t/b)^{L+2} M_c(t).
\]
Here the real radial modulus is reduced from \(r\ge b\) to \(b\) by monotonicity. The exponent \(L+2\) includes the \(1/r\) factor in the Hankel function. [Hankel coefficient bound](outer-sphere-continuation.md#the-ball-field-on-the-complex-radius-cover)

Choose a ball radius \(a>0\) smaller than the wall's clearance from \(\overline B_b(c)\). Put \(E_L=e^{kb}(t/b)^{L+2}M_c(t)\). At each wall point, lift the Helmholtz remainder \(e(x)\) to the harmonic function \(e^{ks}e(x)\) on the four-dimensional ball of radius \(a\). Its modulus is at most \(e^{ka}E_L\). At the center the Euclidean norms of the first and second derivatives of the Poisson kernel, for probability sphere measure, are at most \(4/a\) and \(30/a^2\). These bounds follow by differentiating \((1-|X|^2)/|X-\omega|^4\) at \(X=0\) and then rescaling by \(a\). The actual normal trace derivative on the surface obeys \(\partial_\tau(\partial_\nu e)=D^2e(\tau,\nu)+\nabla e\cdot S_o\tau\). In particular a real or imaginary Neumann quadrature from the finite measurements has \(H^1(\Gamma_o)\) error at most
\[
 \delta_L=|\Gamma_o|^{1/2}e^{ka}E_L
   \sqrt{(4/a)^2+\big(30/a^2+4\|S_o\|_\infty/a\big)^2}.
\]
For a fixed linear combination of quadratures use the corresponding sum of individual errors. The outer field's trace in a hypothetical match must be this continuation of the inner field. For a fixed real combination, if \(B_o\) bounds the sup norms of both coefficient weights in (1), then
\[
 |\mathcal Q_o[g]-\mathcal Q_o[g_L]|
 \le B_o\big(2\|g_L\|_{H^1(\Gamma_o)}\delta_L+\delta_L^2\big).
\]
A strict negative margin of the inner form minus the predicted outer form, larger than this and any certified error in the inner trace, therefore excludes a match from finitely many angular coefficients with a proved tail bound. This version needs the radial separation stated above. It uses no sign information on the total field and no solved eigenfunctions of the shell.
