# Curved resonant walls beyond the affine cylindrical test

Fix \(k=1\), the axial plane wave \(e^{iz}\), an inner sound-soft ball of radius \(b=43/20\), and the connected outer prolate ellipsoids
\[
 O_L=\{\rho^2/R^2+z^2/L^2<1\},\qquad R=241/100,\qquad L\ge10 .
\]
The ball is strictly enclosed. At the farthest equator the meridian is the ordinary curved graph \(\rho=f_L(z)=R\sqrt{1-z^2/L^2}\). For **every** \(L\ge10\) the quartic cylindrical probe for the actual inner field gives positive distance from the physical outer Neumann trace to the full Dirichlet eigentrace space of the shell at energy one. Every normalized affine axial absolute-majorant test fails at the actual radius \(R\). In each of the two real axisymmetric mirror sectors, there are members of the family where the shell has an eigenvalue equal to one at arbitrarily high spectral indices. The even and odd resonance lengths are constructed separately. This argument gives no common length with both resonances and makes no claim about simplicity or a prescribed multiplicity.

At this particular equator, retaining the complex phases yields the stronger direct check \(|u_i(2.41,0)|>0.232016\). In fact \(|u_i(R,0)|>0.2203\) for every \(2.40\le R\le2.41\). The point test works for any comparison through that ring, independently of its curvature. The curved family demonstrates strict separation of the *absolute* affine and quartic tests and supplies actual shell resonances for them. [Directed complex Mie value and tail](cylinder-polynomial-mie.md)

## The probe at nonzero curvature

Let \(u_i\) be the actual inner total field and \(V=e^{-iz}u_i\). The quartic of the [Mie certificate](cylinder-polynomial-mie.md) satisfies \(P(1)=1\) and \(M_{|P|}(12/5)<0.931921\). With \(P(1+x)=\sum_{j=0}^4 c_jx^j\), write \(C_j=(-i)^j c_j\). The real part of the straight vertical probe \(\sum_j C_j\partial_z^j V(R,0)\) exceeds \(0.068079\). The derivatives below are evaluated at \((R,0)\). Since \(f_L'(0)=f_L'''(0)=0\), the chart probe \(\sum_j C_j\frac{d^j}{dz^j}V(f_L(z),z)|_{z=0}\) differs from the straight one by
\[
 f_L''(0)(C_2 V_\rho+3C_3 V_{\rho z}+6C_4 V_{\rho zz})
 +f_L''''(0) C_4 V_\rho+3 f_L''(0)^2 C_4 V_{\rho\rho} .
\]
For example the \(3 f_L''(0)^2\) term comes from the quadratic Taylor term \(V_{\rho\rho}(f_L(z)-R)^2/2\). The [physical mixed-derivative enclosures](cylinder-polynomial-mie.md#uniform-mixed-derivatives-for-the-same-data) bound the four required moduli by \(1.169,1.003,1.415,1.288\), respectively, since each derivative in the displayed correction contains a radial derivative and the dephased incidence is constant. The resulting error is at most
\[
 1.435716\, |f_L''(0)| + 0.056466\, |f_L''''(0)|
                               +0.186639\, |f_L''(0)|^2 .
\]
Here \(f_L''(0)=-R/L^2\ne0\) and \(f_L''''(0)=-3R/L^4\). The error is less than \(0.034750\) for all \(L\ge10\), leaving real part greater than \(0.0333\) for the actual chart probe. These derivatives are those of the physical curved wall. [Curved-wall filter calculation](cylindrical-polynomial-contact.md#ordinary-quadratic-maxima-in-a-physical-scattering-example)

By continuity choose an open patch of the outer wall on which the real part exceeds a fixed \(0<\sigma<0.0333\). Test with a nonnegative smooth density of unit surface integral supported there. Move the four chart differentiations and the known phase to that density by integration by parts with the surface Jacobian. The resulting functional is an integral against the local physical Green kernel of the inner exterior. If \(g_o\) denotes the actual outer normal trace and \(T_L\) is the full shell Neumann eigentrace space at one, the [glued Green calculation](local-neumann-trace-distance.md) gives
\[
                   \operatorname{dist}_{L^2}(g_o,T_L)\ge \sigma/\|W_L\|_2>0,
\]
where \(W_L\) is the resulting surface Green weight. No uniform upper bound for \(\|W_L\|_2\) as \(L\) grows is needed. The certified inequality \(\inf_{a+c=1}M_{|a+c\xi|}(241/100)>1.048696\) holds at the same radius and over every normalized real or complex affine choice. It is a failure of the affine *absolute-majorant test*, which leaves open other tests using the complex phases of first-order data. [All-affine lower certificate](cylinder-polynomial-mie.md#one-certificate-for-every-affine-weight)

## Each parity has genuine high-index resonances

Put \(\Omega_L=O_L\setminus\overline{B_b}\), and let \(\lambda_j^\pm(L)\) be its real Dirichlet eigenvalues in the axisymmetric even and odd sectors, counted with multiplicity in each sector. The enclosing product cylinder at \(L=10\) has ground energy \(j_{0,1}^2/R^2+\pi^2/400\). By zero extension and the disk and vertical Dirichlet inequalities,
\[
 \lambda_j^{\pm}(10)\ge j_{0,1}^2/R^2+\pi^2/400
          >(240/241)^2+9/400>1 .
\]
The strict lower bound \(j_{0,1}>12/5\) and upper bound \(j_{0,1}<241/100\) follow from the [Bessel bracket](cylinder-side-mie.md#directed-bounds). The lower bound works for every shell mode, regardless of symmetry.

For the long-cylinder limit choose \(R_0\in(j_{0,1},R)\) and a finite length \(\ell\) such that \(j_{0,1}^2/R_0^2+\pi^2/\ell^2<1\). Given any \(j\), choose \(j\) disjoint finite vertical intervals of length \(\ell\) above \(z=3\). For sufficiently large \(L\), the corresponding radius-\(R_0\) product cylinders are contained in \(O_L\), because the meridian radius tends uniformly to \(R\) on every bounded axial interval. They and their reflections miss the inner ball. On each cylinder take its radial disk ground state times the vertical Dirichlet ground state, extended by zero. Add or subtract its reflection to get one trial of the chosen parity. The \(j\) reflected cylinder pairs have disjoint supports. These trials are axisymmetric and the entire trial span has the same Rayleigh quotient \(j_{0,1}^2/R_0^2+\pi^2/\ell^2\). Min–max gives \(\lambda_j^{\pm}(L)<1\) for all sufficiently large \(L\). In fact the same argument with \(R_0\uparrow R\) and \(\ell\to\infty\), and comparison with the transverse disk, gives \(\lim_{L\to\infty}\lambda_j^{\pm}(L)=j_{0,1}^2/R^2\) for each fixed index.

For continuity at any fixed finite \(L\), take the flow of \(z e_z\) close to the outer wall, cut it off to zero near the fixed inner boundary, and preserve the rotation and mirror symmetries in the cutoff. For small time \(s\) the outer wall follows \((x',z)\mapsto(x',e^sz)\), because the cutoff remains one along that compact wall motion. The flow takes the entire shell diffeomorphically onto \(\Omega_{e^sL}\). Pull back the Dirichlet energy and the mass on the fixed shell. The coefficient matrices and Jacobians approach the identity uniformly and are uniformly positive definite, so all Rayleigh quotients obey common multiplicative bounds tending to one. The transported even and odd subspaces are invariant under this pullback. Min–max then proves continuity in each sector. The intermediate value theorem gives at least one length \(L_j^{\pm}>10\) with \(\lambda_j^{\pm}(L_j^{\pm})=1\). Comparison with the fixed containing cylinder of radius \(R\) and height \(2L_{\max}\) gives a finite uniform eigenvalue count at energy one over \(10\le L\le L_{\max}\). Consequently the crossing lengths tend to infinity with their indices in either sector, regardless of how one selects a crossing at each index.

## Nearby smooth nonspherical inner bodies

The result persists for all sufficiently small smooth positive radial perturbations of the inner sphere which are axisymmetric and mirror invariant, at the same fixed \(k=1\). For example, a sufficiently small nonzero addition of \(P_2(\omega_z)\) to the inner radius gives a nonspherical reference. Keep all these inner solids inside a centered ball of radius \(r_0<12/5\), with connected exteriors. They lie strictly inside every \(O_L\), and the two endpoint spectral bounds, test cylinders, and continuity in \(L\) are unchanged. Thus each perturbed inner shape has its own genuine high-index crossings separately in each parity. No deformation of a simultaneous even–odd resonance is invoked.

The compact physical Green formula expresses the measured amplitude by the moving source point and the pulled-back physical normal trace times surface Jacobian. This density is continuous in \(L^1\) under the stated small \(C^{1,\alpha}\) shape perturbations, for \(0<\alpha<1\). On propagating frequencies the amplitude is uniformly bounded and the Hankel grazing logarithm is integrable. At evanescent parameter \(\gamma\), the amplitude is bounded by \(C e^{\gamma r_0}\), uniformly in the perturbed inner. The positive clearance between \(r_0\) and either test radius gives an exponential integrable tail even after inserting the degree-four weight. Dominated convergence proves continuity of the quartic majorant at \(12/5\). For the four mixed derivatives at \((R,0)\), one differentiates the same separated physical Green layer. The kernels and their required derivatives are uniformly bounded and continuous on the compact source region. The Taylor correction is therefore continuous uniformly over \(L\ge10\), since its curvature factors are bounded independently of \(L\). By shrinking the inner neighborhood the positive margin persists. [Moving source estimates](cylinder-side-perturbations.md) · [Continuity of the pulled-back normal trace, Dalla Riva–Luzzini–Musolino, Theorem 4.3](https://arxiv.org/pdf/2110.05393#page=11)

For the affine lower bound, let \(d\mu_h(\xi)\) be the actual positive cylindrical density at radius \(R\) for a perturbed inner wall. The same dominated convergence gives convergence in weighted total variation with weight \(1+|\xi-1|\). For real \(s\), write \(F_h(s)=\int|1+s(\xi-1)|\,d\mu_h\). It converges uniformly on every compact interval of slopes, since its integrand is bounded by \(1+|s||\xi-1|\). Furthermore,
\[
             F_h(s)\ge |s|\int|\xi-1|\,d\mu_h-\int d\mu_h .
\]
The first absolute moment in this inequality has a positive lower bound near the sphere, whose nonzero physical density is positive on an interval away from \(\xi=1\). The total mass is uniformly bounded. Thus outside one fixed compact slope interval all the affine values exceed one with a uniform margin. On that compact interval the strict certified spherical lower bound persists by uniform convergence. Complex normalized slopes cannot improve the bound, since taking the real part of the slope decreases the pointwise modulus for real \(\xi\). This establishes an open family of physical, genuinely curved resonances where the quartic witness separates the full trace space and the affine absolute test fails. The parity spectra can vary freely subject to the separate crossings just proved.
