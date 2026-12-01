# Exponential attenuation of exact Dirichlet traces along a thin outer collar

Fix a bounded smooth sound-soft outer solid \(O\) with connected exterior, a real \(k>0\), and one plane-wave direction. Write \(\Gamma=\partial O\), \(\nu\) for its outward normal, and \(g=\partial_\nu u_O\) for the actual outer total-field normal trace. Let \(D_\delta\Subset O\) be a smooth strictly inner obstacle. Put \(\Omega_\delta=O\setminus\overline{D_\delta}\). No assumption is made on the multiplicity of \(k^2\) in this shell.

Suppose there is a fixed relatively open patch \(P\subset\Gamma\) on which the shell between the two closest walls is
\[
 G(P)=\{p-t\nu(p):p\in P,\ 0<t<h_\delta(p)\},\qquad
 0<a\delta\le h_\delta(p)\le b\delta .
 \tag{1}
\]
The graph \(t=h_\delta(p)\) belongs to the inner wall, so both sides of this collar are homogeneous Dirichlet boundaries. This covers the part of a perforated inner wall away from its window supports. It does not restrict the rest of the shell. Fix a smooth test \(\psi\) compactly supported in \(P\), and a positive distance \(D\) such that its support is in \(\{p\in P:\operatorname{dist}_\Gamma(p,\Gamma\setminus P)>D\}\). Surface distance may be taken componentwise. The constants below use the fixed outer tubular metric, \(a,b\), \(k\) and \(\psi\). [Perforated walls and absolute physical Cauchy convergence](perforated-inner-approximation.md)

Let \(\mathcal E_\delta\) be the complex Dirichlet eigenspace of \(\Omega_\delta\) at \(k^2\) and \(T_\delta=\{\partial_\nu v|_\Gamma:v\in\mathcal E_\delta\}\). For constants \(C_\psi,c>0\) independent of \(\delta\), all sufficiently small \(\delta>0\) satisfy
\[
 \left|\int_\Gamma \partial_\nu v\,\bar\psi\,dS\right|
    \le \eta_\delta\,\|v\|_{L^2(\Omega_\delta)},\qquad
 \eta_\delta=C_\psi\delta^{-3/2}e^{-cD/\delta},
 \quad v\in\mathcal E_\delta .
 \tag{2}
\]
Thus even at an exact shell resonance, a putative match with \(\int_\Gamma g\,\bar\psi\ne0\) forces the shell mode carrying the measured Cauchy data to have an exponentially large \(L^2\) norm.

## Decay without a hypothesis on window shape

Choose a fixed sufficiently short normal tube. Let \(J_-,J_+>0\) be its Jacobian bounds and let \(L\) bound the physical gradient of a function lifted constantly in \(t\), in units of its surface gradient. Define \(C_P=(b/\pi)\sqrt{J_+/J_-}\). In \(G(P)\), the one-dimensional Dirichlet Poincaré inequality in each normal fiber gives
\[
      \|\varphi\|_{L^2(G(P))}\le C_P\delta\,\|\nabla\varphi\|_{L^2(G(P))}
 \tag{3}
\]
whenever both endpoint values vanish. No derivatives of \(h_\delta\) enter this estimate.

Let \(p\mapsto d_P(p)=\operatorname{dist}_\Gamma(p,\Gamma\setminus P)\) on \(P\), and denote by \(G_j\) the portion of \(G(P)\) over \(d_P>j\ell\). Use a surface cutoff \(\chi_j\) equal to one at \(d_P\ge(j+1)\ell\), zero at \(d_P\le j\ell\), and changing linearly in between. Its constant normal extension satisfies \(|\nabla\chi_j|\le L/\ell\) almost everywhere. One can start with \(j=1\), so the support is separated from the artificial edge \(\partial P\). In the use below the normal graph can be smooth on \(P\), as it is for the perforated construction. The weak Helmholtz equation tested with \(\chi_j^2 v\) gives the exact real energy identity
\[
 \int_{G(P)}|\nabla(\chi_j v)|^2-k^2|\chi_j v|^2
       =\int_{G(P)}|\nabla\chi_j|^2|v|^2 .
 \tag{4}
\]
The test and the cutoff field may be extended by zero over the rest of \(\Omega_\delta\), since they vanish on the two physical walls and near the artificial patch edge. In particular this uses no boundary condition on a window. Formula (4) follows by expanding the product and taking the real part of the weak equation.

For \(kC_P\delta\le1/\sqrt2\), combine (3) and (4). With \(\ell=2LC_P\delta\) this gives
\[
 \int_{G_{j+1}} |v|^2
 \le \frac{2C_P^2\delta^2 L^2}{\ell^2}\int_{G_j}|v|^2
 \le \tfrac12 \int_{G_j}|v|^2 .
\]
The same identity, before multiplying by the Poincaré factor, gives
\[
           \int_{G_{j+1}}|\nabla v|^2
             \le 2L^2\ell^{-2}\int_{G_j}|v|^2 .
\]
Starting from \(\int_{G_1}|v|^2\le \|v\|_{L^2(\Omega_\delta)}^2\) and iterating up to \((j+1)\ell<D\) bounds the \(L^2\) norm and \(\delta\) times the gradient norm above \(\operatorname{supp}\psi\) by \(C\exp[-(\log2)D/(4LC_P\delta)]\|v\|_2\). Floors and the starting index only change the constant. [Related normal-fiber gap estimates](thin-shell-surface-spectrum.md)

Lift the fixed \(\psi\) to \(G(P)\) by \(\Psi(p-t\nu)=\psi(p)\vartheta(2t/(a\delta))\), where \(\vartheta(0)=1\) and \(\vartheta\) vanishes for arguments at least one. This lift misses the inner wall. Uniform tubular bounds give \(\|\Psi\|_2=O_\psi(\delta^{1/2})\) and \(\|\nabla\Psi\|_2=O_\psi(\delta^{-1/2})\). Green's formula on the collar writes the left pairing of (2) as \(\int(\nabla v\cdot\nabla\bar\Psi-k^2 v\bar\Psi)\). The preceding two bounds yield (2) with \(c=(\log2)/(4LC_P)\). No uniform estimate for the actual interior scattering solution has been assumed.

## An unconditional trace estimate on a given resonant shell

Assume each connected shell component touches a relatively open part of \(\Gamma\), or just take \(\Omega_\delta\) connected as in the perforated-wall example. If \(\mathcal E_\delta\ne0\), define
\[
 \sigma_\delta
   =\min_{\substack{v\in\mathcal E_\delta\\\|v\|_{L^2(\Omega_\delta)}=1}}
       \|\partial_\nu v\|_{L^2(\Gamma)}>0.
\]
Cauchy uniqueness gives injectivity of the Neumann trace on a component having an open outer wall patch. Finite-dimensional compactness gives positivity. Its square is the smallest eigenvalue of the outer trace Gram matrix in a volume-orthonormal basis of \(\mathcal E_\delta\). For \(e=\|g-\partial_\nu v\|_2\), the triangle inequality yields \(\sigma_\delta\|v\|_2\le\|g\|_2+e\). Apply (2) and take the infimum over \(v\) to obtain
\[
 \operatorname{dist}_{L^2(\Gamma)}(g,T_\delta)
 \ \ge\
 \frac{\bigl(\,|\int_\Gamma g\bar\psi|-\eta_\delta\|g\|_2/\sigma_\delta\,\bigr)_+}
      {\|\psi\|_2+\eta_\delta/\sigma_\delta}.
 \tag{5}
\]
If the shell is nonresonant, the distance equals \(\|g\|_2\). The same derivation works in \(H^{-1/2}(\Gamma)\) using the \(H^{-1/2}\) trace Gram matrix and the \(H^{1/2}\) test norm.

Cauchy uniqueness for the actual outer total field gives a test with \(\int_\Gamma g\bar\psi\ne0\) in every nonempty \(P\). If a family has a certified \(\sigma_\delta\) whose decay is slower than \(\eta_\delta\), (5) gives a uniform positive distance to the **entire exact shell trace space** even if the physical Cauchy data of the nearly matching obstacles converge. The adaptive test is for the specified outer wall and its actual fixed-wave trace. For variable outer walls it is enough to have uniform tubular constants, a uniform positive test pairing and a bounded physical trace norm.

The attenuation (2) alone does not supply a lower bound on \(\sigma_\delta\). That constant measures transmission of every linear combination of resonant interior modes through the remaining windows. A small absolute trace on a volume-normalized resonant mode cannot by itself exclude a fixed nonzero trace from a linear space. For fixed \(O,k,d\) an independent geometric argument already rules out a vanishing clearance at exact matching, without testing spectral transmission. Formula (5) instead concerns quantitative distance to the exact eigentrace space. [Fixed-outer exact clearance](fixed-outer-contact-spectrum.md)

## Uniform gap for a slowly shrinking unobstructed window

There is a geometric regime where the complete trace conditioning follows from elementary harmonic continuation. Assume \(O\) is connected, \(D_\delta\) lies within distance \(C_0\delta\) of \(\Gamma\), and a fixed point \(p_0\in\Gamma\) has an unobstructed window
\[
       B(p_0,\varepsilon_\delta)\cap\overline{D_\delta}=\varnothing,\qquad
       \varepsilon_\delta\downarrow0 .
 \tag{6}
\]
Keep the observed patch in (1) at a fixed positive distance from its artificial edge. Put \(p=\log 3/\log(8/7)\). The transmission proof below is uniform for \(k\) in any compact positive band. If
\[
                         \delta\varepsilon_\delta^{-p}\longrightarrow0 ,
 \tag{7}
\]
the distance in (5) is bounded below by a positive constant for all small \(\delta\) and all frequencies in that band, including their exact resonances. For example \(\varepsilon_\delta=1/\log(1/\delta)\) satisfies (7). One can choose the perforated wall bump supported at this slow scale and equal to two on a smaller cap, obtaining (6) after a fixed reduction of the stated window radius. Other windows can be present.

To prove the transmission bound, normalize any \(v\in\mathcal E_\delta\) by \(\|v\|_{L^2(\Omega_\delta)}=1\). Its zero extension lies in \(H^1_0(O)\) with gradient energy \(k^2\), uniformly bounded on the band. For every fixed nonempty interior ball \(B\Subset O\), the norms \(\|v\|_{L^2(B)}\) are bounded below uniformly along small \(\delta\) with a nonzero eigenspace. Otherwise a violating sequence has a strong \(L^2(O)\), weak \(H^1_0(O)\) limit of norm one. Every compactly supported test in \(O\) eventually avoids the inner walls by confinement of those walls to the \(C_0\delta\)-tube of \(\Gamma\). Passing to a subsequence of frequencies in the band, the limit solves Helmholtz on all of \(O\) at the limiting frequency. Its vanishing in \(B\) contradicts interior unique continuation on connected \(O\). This step uses no nonresonance assumption on \(O\).

Let \(a_h=p_0-h\nu(p_0)\) and choose a fixed small \(h_0>0\) within the tubular neighborhood. In dimension four lift \(v\) to \(V(x,z)=e^{kz}v(x)\), harmonic wherever \(v\) solves Helmholtz. For \(h_j=(7/8)^j h_0\), use the concentric radii \(h_{j+1}/16,h_{j+1}/4,h_{j+1}/2\) around \((a_{h_{j+1}},0)\). The previous small ball of radius \(h_j/16\) is inside the middle ball, since the center displacement plus its radius is \((1/8+1/16)h_j<(7/8)h_j/4\). The largest ball is inside the lifted shell as long as \(h_{j+1}/2>C_0\delta\). The \(L^2\) three-ball inequality for harmonic functions has interpolation power \(1/3\) on the smaller norm for these radii. Indeed expansion in orthogonal homogeneous solid harmonics makes the squared ball norms a sum of nonnegative multiples of \(r^{2n+4}\), log-convex in \(\log r\), also for complex coefficients. All lifted large-ball norms have a fixed upper bound by normalization. The initial small-ball norm has a fixed positive lower bound by the previous paragraph and a product subregion of the lifted ball.

Stop at the first \(J\) with \(h_J\le\varepsilon_\delta/8\), so \(h_J>7\varepsilon_\delta/64\). The geometric condition (7) makes every largest ball admissible for small \(\delta\). Iterating the lower bound \(m_{j+1}\ge m_j^3/C^2\) for the small-ball norms gives
\[
       \|V\|_{L^2(B_4((a_{h_J},0),h_J/16))}
                         \ge \exp(-C\varepsilon_\delta^{-p}).           \tag{8}
\]
Indeed \(3^J\le C\varepsilon_\delta^{-p}\).

To recover this lower norm from the boundary observation, extend \(V\) by zero through the outer wall in \(B_4((p_0,0),\varepsilon_\delta)\). Condition (6) ensures that the only interface there is the fixed outer wall. The extension \(\widetilde V\) has distributional Laplacian \(-e^{kz}g_v\,\delta_{\Gamma\times\mathbb R}\) on that ball, where \(g_v=\partial_\nu v|_\Gamma\). Let \(W\) solve the Laplace equation with the same source and zero Dirichlet value on the four-dimensional ball. Testing its coercive weak problem gives
\[
                 \|W\|_{L^2}\le C\varepsilon_\delta^2
                                      \|g_v\|_{L^2(\Gamma)} .           \tag{9}
\]
For this estimate, a test in the ball extended by zero has hypersurface trace norm bounded by \(C\varepsilon_\delta^{1/2}\) times its gradient norm. The trace inequality follows by one-dimensional normal integration over a strip of thickness \(\varepsilon_\delta\) and the ball Poincaré inequality. The source density has hypersurface norm at most \(C\varepsilon_\delta^{1/2}\|g_v\|_2\), since its \(z\) coordinate ranges over length \(2\varepsilon_\delta\). These two factors bound the gradient of \(W\) by \(C\varepsilon_\delta\|g_v\|_2\), and Poincaré adds the last factor of \(\varepsilon_\delta\).

The function \(H=\widetilde V-W\) is harmonic on the window ball. Center three concentric balls at \((p_0+(\varepsilon_\delta/8)\nu(p_0),0)\) with radii \(\varepsilon_\delta/16,\varepsilon_\delta/2,3\varepsilon_\delta/4\). The smallest ball lies on the exterior side, so there \(H=-W\). The middle ball contains the small interior ball in (8), and the largest stays inside the window ball. If \(\varepsilon_\delta^2\|g_v\|_2\le1\), normalization and (9) bound the largest-ball norm uniformly. A fixed positive three-ball power, followed by adding back \(W\), bounds the norm in (8) above by \(C(\varepsilon_\delta^2\|g_v\|_2)^\alpha\) for a uniform \(\alpha>0\). If \(\varepsilon_\delta^2\|g_v\|_2>1\) the lower bound sought already holds. Thus in either case
\[
                    \sigma_\delta \ge c\exp(-C'\varepsilon_\delta^{-p}).
\]
By (7), \(\eta_\delta/\sigma_\delta\to0\). For the varying physical trace \(g_k\), at each frequency choose a fixed smooth test supported in the observed patch with \(\int_\Gamma g_k\bar\psi\ne0\), by boundary Cauchy uniqueness. Continuity of the fixed-wall direct problem in \(k\) and compactness of the band give a finite collection of such tests, with some test pairing bounded below at each \(k\), finite upper bounds for their norms, and a common positive trimming distance \(D\). The physical trace norm is uniformly bounded by the same continuity. Thus (5) proves the uniform positive \(L^2\) gap. This proof does not cover windows shrinking so rapidly that (7) fails. Its role is to control the normalization of exact resonant traces, independently of the absolute physical Cauchy convergence of the perforated sequence.

## An exact resonant sequence at a prescribed laboratory frequency

For example take the smooth perforated walls with a slow shrinking window above. Let \(\lambda_m(\Omega_\delta)\) be the \(m\)-th Dirichlet eigenvalue of the full shell for any fixed \(m\ge1\). The connected shell contains the entire inward parallel solid \(O_{2C_0\delta}\) and is contained in \(O\). Thus min–max gives
\[
 \lambda_m(O)\le\lambda_m(\Omega_\delta)\le\lambda_m(O_{2C_0\delta})
      \longrightarrow\lambda_m(O).
\]
The last convergence follows by the smooth inward parallel diffeomorphisms and their uniformly converging metric and Jacobian coefficients. At \(k_\delta=\sqrt{\lambda_m(\Omega_\delta)}\) the eigenspace in (5) is nonzero and the band argument gives the strictly positive uniform distance. No eigenvalue simplicity or symmetry-sector multiplicity is required. The wavenumbers \(k_\delta\) stay in a compact positive band.

Given any fixed \(k_0>0\), dilate *both* walls of member \(\delta\) by \(s_\delta=k_\delta/k_0\) about a fixed center. At the laboratory wavenumber \(k_0\) the scaled shell has \(k_0^2\) as an exact Dirichlet eigenvalue. The unit-amplitude total field pulls back to the original total field at \(k_\delta\), the outward traces acquire \(s_\delta^{-1}\), and surface area acquires \(s_\delta^2\). The resulting trace transport is an \(L^2\) isometry in three dimensions. It carries the exact shell Neumann space onto the scaled one and preserves the physical trace distance. The uniform positive gap therefore occurs on an actual exact resonant sequence at the single prescribed frequency. The outer reference walls vary by convergent smooth dilations, with all scale factors bounded above and below. This construction does not prescribe either parity multiplicity. [Trace-distance invariance under dilation](double-ring-quadrature-flux.md#keeping-the-laboratory-frequency-fixed) · [Fixed-wall trace continuity](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze)

## Jointly transported walls and all real standing quadratures

Let \(O\) be a bounded connected smooth reference with connected exterior. Start from a family \(D_\delta^0\Subset O\) as above, with an unobstructed window \(B(p_0,\varepsilon_\delta)\), confinement to the \(C_0\delta\) boundary tube, and a fixed open observation patch whose closure is away from the windows. Suppose on a neighborhood of the observation patch the closest inner face is the inward parallel level \(t=\delta\). Let
\[
              O_\delta=\Phi_\delta(O),\qquad
              D_\delta=\Phi_\delta(D_\delta^0)
\]
for smooth ambient diffeomorphisms converging to the identity in \(C^\infty\) near the bounded geometry. They can be extended as small diffeomorphisms of a fixed containing ball that equal the identity near its boundary by a smooth cutoff. The same proof applies to a uniformly small convergent deformation of a different smooth limit after using that limit as \(O\). No rate of convergence relative to \(\delta\) is required. The window may be an annular slit, since the propagation proof uses only a single unobstructed ball at its centerline.

The hypotheses on the moving collar hold with common constants. In fact the moved boundaries have normal tubular charts of common radius with common metric and Jacobian bounds. The bi-Lipschitz estimates for \(\Phi_\delta\) give confinement of \(D_\delta\) to a \(C\delta\) tube and an unobstructed ball of radius \(c\varepsilon_\delta\) at \(p_\delta=\Phi_\delta(p_0)\). On a slightly smaller observation patch, the nearest face is still a normal graph over \(\partial O_\delta\). To see this, compose \((p,t)\mapsto\Phi_\delta(p-t\nu(p))\) with the moved normal coordinate inverse. At \(t=0\) its tangential map is the boundary diffeomorphism and its inward-depth derivative is \(\nu_\delta(\Phi_\delta(p))\cdot D\Phi_\delta(p)\nu(p)>0\), uniformly close to one. The image of \(t=\delta\) has tangential projection a diffeomorphism onto a patch containing the smaller patch, by \(C^1\) closeness and the compact trim. Its depth is comparable to \(\delta\) by uniform bounds on the depth derivative. The pulled-back neighborhood between the two physical sheets is on the same side of the moved graph as the outer boundary. Thus (1) holds in the moved wall's own normal coordinates. Joint transport matters here, since moving just one sheet by \(o(1)\) need not preserve an \(O(\delta)\) separation.

For the uniform transmission estimate, take any volume-normalized exact Dirichlet mode on \(\Omega_\delta=O_\delta\setminus\overline{D_\delta}\) at a frequency in a compact positive band. Extend it by zero in \(D_\delta\) and pull it back to \(O\). These functions are bounded in \(H^1_0(O)\), and the compactness limit of any sequence has \(L^2(O)\) norm one because the physical Jacobians tend to one. Tests compactly supported in \(O\) eventually miss the inward-tube inner bodies. In the pulled-back weak equation the coefficients and mass weight converge to their Euclidean values. Along a convergent frequency subsequence the limit therefore solves Helmholtz at the limiting frequency on \(O\). If the norms in the initial fixed-size interior balls centered along the moving normal at \(p_\delta\) tended to zero, a slightly smaller fixed ball would give an open zero set of the limit. This contradicts connectedness and unique continuation. With this uniform initial lower norm, the geometric shrinking-ball proof of (8) and the boundary source correction (9) apply directly in physical coordinates. The four-dimensional interface \(\partial O_\delta\times\mathbb R\) has uniform tubular and trace constants, so the resulting lower bound
\[
                 \sigma_{\delta,k}\ge c\exp(-C\varepsilon_\delta^{-p})
\]
holds for **every** exact mode in the moving shell. It includes modes outside the axisymmetric sector. No comparison of individual eigenfunctions or eigenspace dimensions is needed. The same positive distance follows if the limiting reference is merely the \(C^\infty\) limit of the moved walls. By the same sequential-compactness argument one can take the bounds uniform in a sufficiently small common deformation neighborhood of the reference.

Assume now that the outer reference, the inner collars and the diffeomorphisms are equivariant under rotations about the incidence axis and its perpendicular mirror plane. For axial incidence let \(g_{1,\delta},\dots,g_{4,\delta}\) be the outward Neumann traces of the real and imaginary quadratures of its physical cosine and sine total fields. Use real coefficients \(\mathbf a=(a_1,\ldots,a_4)\) and put \(g_\delta(\mathbf a)=\sum_j a_jg_{j,\delta}\). There is a uniform \(c_*>0\) such that
\[
       \operatorname{dist}_{L^2(\partial O_\delta)}
                 (g_\delta(\mathbf a),T_{\delta,k})\ \ge\ c_*|\mathbf a|.
 \tag{10}
\]
Here \(T_{\delta,k}\) is the complete complex outer normal trace space of the shell eigenspace at \(k^2\), with zero space permitted. In particular the result holds for the smaller parity-selected target spaces. For the real traces, taking the real part of any candidate in the full complex space cannot increase its distance and gives a candidate in the real space.

For the physical input, the four real Helmholtz fields for the limiting obstacle are independent on every exterior open set. Independence across parities follows from reflection. In either parity a real relation would make the total field a constant phase times a real function. Along a horizontal ray at a nonnodal incident height, outgoing decay makes that phase real. Its scattered part would then be both real and outgoing, hence zero by the Sommerfeld condition and Rellich. A bounded nonempty open solid has a nonempty horizontal slice at some nonnodal height, and that slice has a wall point, so its boundary cannot lie in the standing incident nodal planes. This proves independence. If a real combination of their normal traces vanished on the open observation patch, its Dirichlet trace already being zero, boundary Cauchy uniqueness and exterior continuation would force the corresponding field to vanish identically. Thus the four physical normal traces are independent when restricted to the patch. [Standing-mode independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

Independence gives finitely many fixed smooth real tests compactly supported in the observation patch whose pairings have rank four. Indeed the set of row vectors from all such test pairings has no nonzero annihilating coefficient vector, so it spans \(\mathbb R^4\). Choose four independent rows. Transport each test to the moved boundary by \(\Phi_\delta\). The pulled-back physical normal traces converge locally uniformly to the limiting physical traces at any limiting frequency. One way to obtain this is to pull the outgoing Dirichlet variational problem on a fixed containing ball back by the ambient maps, equal to the identity near the sphere. The fixed-space operator converges in norm to the invertible limiting operator (using the exact outgoing DtN on the sphere), and its incident boundary lifts converge smoothly. This gives \(H^1\) convergence by operator perturbation. Interior and boundary elliptic estimates in the fixed charts upgrade it to \(C^1\) on a smaller closed collar, since the pulled-back principal coefficients and boundary lifts converge smoothly. For the difference, use the corresponding smooth limiting solution to absorb coefficient differences as a small inhomogeneity. The normal and surface Jacobian also converge under the ambient maps. The row matrix therefore stays full rank with a uniform least singular value bound. The argument also permits a compact frequency band by a finite cover of the choices of tests. [Fixed-domain outgoing continuity](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze)

Consequently some transported test \(\psi_{\ell,\delta}\) satisfies \(|\langle g_\delta(\mathbf a),\psi_{\ell,\delta}\rangle|\ge c_0|\mathbf a|\). The \(L^2\) test norms are uniformly bounded, their support has uniform positive trimming distance, and \(\|g_\delta(\mathbf a)\|_2\le M|\mathbf a|\). Applying (5) with the detecting test and using \(\eta_{\delta,k}/\sigma_{\delta,k}\to0\) under (7) proves (10). The nonresonant case follows from the same detecting matrix directly. Thus one real physical trace, either parity doublet of real quadratures, and the entire four-dimensional real span obey the same uniform obstruction. Exact spectral tuning of either parity is an independent geometric input to this application.

## A fixed-window weak trace bound and a diagonal choice

For a fixed window width \(w>0\), the rate restriction (7) can be replaced by compactness and continuation. Suppose the aperture contains an open smooth cap of the reference \(\Gamma\) with a fixed neighborhood, of size allowed to depend on \(w\), disjoint from every sufficiently thin inner wall. Under common ambient transport tending to the identity as \(\delta\downarrow0\) at fixed \(w\), every volume-normalized exact shell mode satisfies
\[
            \|\partial_{\nu_\delta} v_\delta\|_{H^{-1/2}(\partial O_\delta)}
                         \ge \sigma(w)>0
\]
for all sufficiently small \(\delta\). For a contradiction take such modes with traces tending to zero in this norm. Extend them by zero through their inner solids and pull back to \(O\). The preceding compactness argument gives a norm-one \(H^1_0(O)\) limit solving Helmholtz in \(O\). For each smooth test compactly supported on a smaller cap inside the open aperture, take a fixed smooth inward lift supported near that cap and transport the lift by the ambient map. The lift is separated from the inner walls. Green's identity pairs the shell normal trace with the transported test by the volume Helmholtz form with this lift. The test norms in \(H^{1/2}\) are uniformly bounded, while the pulled-back volume integrals converge by weak \(H^1\) convergence and smooth coefficient convergence. Hence the limiting mode also has zero normal trace on the open cap. Its Dirichlet trace is zero there. Boundary Cauchy uniqueness and continuation in connected \(O\) contradict its unit mass. The same proof allows frequencies in a compact positive band by passing to a convergent subsequence. It controls the entire exact eigenspace, even when several eigenmodes coalesce.

For an observed patch of fixed positive distance from the shrinking aperture, the local bound (2) holds as before, and (5) applies with the global \(H^{-1/2}\) trace norm and the dual \(H^{1/2}\) test norm. For an arbitrary sequence \(w_j\downarrow0\), choose \(\delta_j\) sufficiently small at each fixed \(w_j\) that \(\eta_{\delta_j}/\sigma(w_j)<1/j\). If a fixed-window physical screen approximation is available for the same exactly tuned configurations, simultaneously choose \(\delta_j\) so that the physical exterior Cauchy errors against the \(w_j\)-screen are below \(1/j\) in \(H^{1/2}\times H^{-1/2}\), using pullback to the limiting outer wall. The closed-screen limit as \(w_j\to0\) then gives the physical near-match, while the uniform boundary detecting tests in (10) give a fixed positive distance from all exact shell traces in \(H^{-1/2}\). The diagonal uses convergence at each fixed window and requires no quantitative dependence of \(\sigma(w)\) or the screen approximation rate on \(w\). It applies to every real combination of the four standing quadratures when the symmetries are retained. The spectral tuning and the two physical screen convergence steps remain separate inputs to the choice of \(\delta_j\).
