# A scattered-mass budget for a physical plane wave

Fix a bounded smooth sound-soft obstacle \(D\subset\mathbb R^3\) with connected exterior \(X_D\), a wavenumber \(k>0\), and a unit direction \(d\). Write its actual total field \(U=P+s\) with \(P(x)=e^{ikd\cdot x}\) and \(s\) outgoing. The estimates below use the complex traveling wave. They do not apply as stated to a freely chosen standing or Herglotz incidence.

## Half a chamber volume in scattered mass

Suppose a bounded nonempty open set \(\Omega\subset X_D\) has \(U|_\Omega\in H^1_0(\Omega)\). The weak Helmholtz equation then makes \(U|_\Omega\) a Dirichlet eigenfunction at \(k^2\). No smoothness of \(\partial\Omega\) is required. In particular this applies to each bounded component of the nonzero set of the physical total field, by truncation in the field value. [Sobolev zero extension for these components](nodal-count.md)

Use the complex \(L^2(\Omega)\) product linear in its first entry. The eigenspace \(E=\ker(-\Delta^{\rm Dir}_\Omega-k^2)\) is orthogonal to \(\partial_d E\). In fact multiplication by \(\ell(x)=d\cdot x\) preserves \(H^1_0(\Omega)\). Test the equations for \(u,v\in E\) using \(\ell v,\ell u\) respectively, conjugating the second weak identity, and subtract. The result is
\[
 0=\int_\Omega(\overline v\,\partial_d u-u\,\partial_d\overline v)
   =2\langle\partial_d u,v\rangle .
\]
The last integration by parts follows by approximating in \(H^1_0\). The same approximation with the smooth plane wave gives \(\langle\partial_d U,P\rangle=ik\langle U,P\rangle\). Thus \(U\) and \(\partial_d U\) are orthogonal, and they probe the same plane-wave coefficient. Bessel's inequality gives
\[
 |\langle U,P\rangle|^2
       \left(\|U\|^{-2}+\frac{k^2}{\|\partial_d U\|^2}\right)\le|\Omega|.
\]
Here \(U\) cannot vanish identically on \(\Omega\) by exterior unique continuation and the nonzero incident limit. No nonzero \(H^1_0\) function on a bounded set has zero derivative in a fixed direction: its zero extension is an \(L^2(\mathbb R^3)\) function constant on almost all lines in that direction. In particular the transverse energy of \(U\) is strictly positive and
\[
 t=\frac{\|\partial_d U\|^2}{k^2\|U\|^2}\in(0,1),
\]
using \(\|\nabla U\|^2=k^2\|U\|^2\). With \(s=U-P\), completion of the square yields
\[
 \begin{split}
 \|s\|^2
   &\ge |\Omega|+\|U\|^2
             -2\|U\|\sqrt{|\Omega|\,t/(1+t)}\\
   &\ge \frac{|\Omega|}{1+t}>\frac{|\Omega|}{2}.
 \end{split}
\]
A positive transverse Dirichlet bound \(\lambda_\perp\|U\|^2\le\|\nabla_{d^\perp}U\|^2\) improves the coefficient to \(1/(2-\lambda_\perp/k^2)\). For example if the shell lies in a strip of width \(W\) in a direction perpendicular to \(d\), integrate the Dirichlet interval inequality along that direction and take \(\lambda_\perp=\pi^2/W^2\). All norms in this calculation are over \(\Omega\).

## An intrinsic test for protruding competitors

Let \(v_k=4\pi^4/(3k^3)\), the volume of the three-dimensional ball with first Dirichlet eigenvalue \(k^2\). On every such chamber the real and imaginary parts of \(U\) are independent: a real relation extends to \(X_D\) by unique continuation and is contradicted along rays with two recurrent incident phases. A linear combination changes sign on the chamber, and the two sign sets have Rayleigh quotient \(k^2\). Faber–Krahn gives \(|\Omega|\ge 2v_k\). [The two-sign argument](nodal-count.md#explicit-volume-estimate)

Suppose another bounded smooth connected sound-soft solid \(C\) with connected exterior gives the same complete complex far field and \(C\not\subset D\). Since smooth solids are regular open, \(C\setminus\overline D\) contains an open set. Let \(G\) be the unbounded common exterior and \(K=\mathbb R^3\setminus G\). A component of \(\operatorname{int}K\setminus\overline D\) meeting \(C\setminus\overline D\) is a bounded nonempty open \(\Omega\). Its boundary lies on the reference wall or on the filled frontier \(\partial K=\partial G\). On that frontier outside \(\overline D\), the comparison wall is reached from \(G\) and Rellich and continuity give \(U=0\). The field also vanishes on the reference wall. Smoothness up to the fixed reference wall gives finite \(H^1\) norm, and field-value truncation gives the required zero trace even for an irregular chamber. [Common-exterior discrepancy construction](single-wave-finite-fiber.md)

For \(0<\tau<1/2\) define
\[
 \mathcal D_\tau(D;k,d)=\int_{X_D} (|s(x)|^2-\tau)_+\,dx .
\]
Uniform outgoing decay gives bounded support to the integrand. By the preceding chamber estimate, a protruding match requires
\[
 \mathcal D_\tau(D;k,d)\ \ge\ \int_\Omega(|s|^2-\tau)
       \ >\ (1/2-\tau)|\Omega|\ \ge\ (1-2\tau)v_k .
\]
Thus one actual reference forward field gives a sufficient test for *every* competing shape of the stated class, without choosing an observation layer. It also bounds the number of bounded nonzero chambers of that field, since the same lower contribution holds on each and they are disjoint. If this test forces \(C\subseteq D\), and if the smooth reference wall has even one point where it is not locally real analytic, it forces \(C=D\) in the connected-wall class. Indeed, a proper nested match cannot touch, and a strictly exterior smooth nodal wall of the inner field is real analytic at every point by the analytic graph theorem. [Nested contact exclusion](touching-nodal-boundaries.md) · [Analyticity of a separated outer wall](analytic-boundary.md)

## A realized small-scale regime

Fix a smooth reference shape \(D_0\) with at least one nonanalytic wall point, for example a smooth radial perturbation of the unit sphere by a function flat but not identically zero on one side of a marked latitude. For fixed \(k>0\) the preceding criterion holds for \(D=aD_0\) with sufficiently small \(a>0\), uniformly in \(d\). To see this, set \(\kappa=ka\) and pull back to \(D_0\). For \(\kappa\) near zero the exterior scattering operator is bounded in fixed local Sobolev norms, uniformly in \(d\). One proof uses the outgoing single-layer boundary equation \(V_\kappa q=-e^{i\kappa d\cdot x}\), with invertible Laplace single layer \(V_0:H^{-1/2}\to H^{1/2}\) in three dimensions. Operator norm continuity at zero gives a uniform density bound; the single-layer potential maps it to bounded \(H^1\) on fixed bounded exterior regions. On \(|x|\) sufficiently large, the kernel as a function of the source point has \(H^{1/2}(\partial D_0)\) norm at most \(C/|x|\), uniformly for bounded \(\kappa\). This follows from the same bounds on the kernel and its tangential first derivatives, so the scattered amplitudes have a uniform \(C/|x|\) bound. For fixed \(\tau>0\) the positive-part integrand therefore lies in a fixed bounded set in the scaled coordinates and its integral is uniformly bounded there. Hence \(\mathcal D_\tau(aD_0;k,d)=O(a^3)\), whereas \((1-2\tau)v_k>0\) is fixed. A common small-scale threshold follows; its value depends on the fixed-shape layer bounds. [Small-wavenumber dependence and uniformity](robust-convex-enclosure.md#completing-the-bounded-part-of-the-spectrum)
