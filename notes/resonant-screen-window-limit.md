# Small screen windows at an interior Dirichlet resonance

Let \(O\subset\mathbb R^3\) be a bounded connected smooth solid with connected exterior, \(\Gamma=\partial O\) and \(\nu\) the normal out of \(O\). Fix \(k>0\), allowing \(k^2\) to be a Dirichlet eigenvalue of \(O\), and a plane-wave incidence \(p(x)=e^{ikd\cdot x}\). Let \(W\subset\Gamma\) be a nonempty relatively open window with smooth rim, and impose the Dirichlet condition on the compact screen \(S=\Gamma\setminus W\). For a fixed \(O,k\), as \(|W|\to0\) the exterior field and far field of the screen tend to those of the solid \(O\). A fixed screen is in turn the scattering limit of positive-volume strictly inner thin walls with that window. This continues to hold when the thin walls are transported by smooth diffeomorphisms tending to the identity. These results concern convergence outside \(O\). The interior field need not be small or bounded uniformly as the windows shrink.

## Fixed-screen solution and the rim

Choose a fixed ball \(B_L\) containing a neighborhood of \(\overline O\). The screen form domain is
\[
 V_S=\{v\in H^1(B_L):\gamma_\Gamma v=0\text{ a.e. on }S\}.
\]
It equals the closure in \(H^1(B_L)\) of smooth functions on \(\overline{B_L}\) vanishing on a neighborhood of \(S\). Here is a density argument. The smooth compact rim curves have zero \(H^1\) capacity in three dimensions. In a narrow tube about a rim use a cutoff equal to zero at distance at most \(\varepsilon^2\), equal to one at distance at least \(\varepsilon\), and linear in the logarithm of distance in between. The squared gradient integral is bounded by
\[
 C|\log\varepsilon|^{-2}\int_{\varepsilon^2}^{\varepsilon}\frac{dr}{r}
 \le C|\log\varepsilon|^{-1}
\]
by the tube volume element. First truncate the real and imaginary parts of a given \(H^1\) function at large finite heights, preserving its zero trace. For each bounded truncation multiplication by the rim cutoff converges in \(H^1\): the gradient falling on the cutoff tends to zero by the last estimate, and the other terms converge by dominated convergence. After this removal, local smooth partitions of unity reduce approximation to charts near only smooth open screen faces, and charts away from \(S\). In a face chart flatten the interface and split the function into its two half-chart pieces. The zero trace makes each piece an \(H^1\) zero extension on the other half. Translate a small amount away from the plane and mollify at a radius smaller than the translation, keeping the chart supports by local cutoffs. This approximates the original function and leaves a neighborhood of the face at zero. Away from \(S\) ordinary smooth approximation applies, including up to the outer sphere. Conversely trace continuity gives zero trace on \(S\) for every limit of these approximations.

Take a cutoff \(\eta\) equal to one near \(\overline O\) and zero near \(\partial B_L\), and let \(w=u^s+\eta p\), so \(w\) agrees with the total field near the screen. Its variational problem on \(V_S\) has smooth fixed volume source \(F=(-\Delta-k^2)(\eta p)\) and the exact outgoing spherical DtN map \(T_L\) on \(\partial B_L\):
\[
 \int_{B_L}(\nabla w\cdot\nabla\overline v-k^2w\overline v)
 -\langle T_L\gamma w,\gamma v\rangle
 =\int_{B_L}F\overline v,\qquad v\in V_S.
\]
Here and below a flux pairing is linear in its first entry. The real part of the spherical \(T_L\) quadratic form is nonpositive. The volume gradient term plus a positive volume mass shift therefore gives coercivity, and removing this shift is a compact perturbation by Rellich compactness. For a homogeneous variational solution, the imaginary part paired with \(w\) makes the exterior flux zero and hence its far field zero. Cauchy continuation of this zero solution through the connected open complement of the screen proves uniqueness, since the solution is Helmholtz there by the smooth tests. The complement is connected because the interior and exterior are connected and join through the open window. Thus Fredholm gives existence and uniqueness of the screen solution, including at the interior Dirichlet frequencies of \(O\). [Spherical DtN sign and fixed-ball outgoing formulation](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze)

## Uniform exterior convergence as the windows shrink

Write \(f=\gamma_\Gamma u\) for the common trace of the screen total field, where \(u=w+(1-\eta)p\). It belongs to \(H^{1/2}(\Gamma)\) and vanishes a.e. off \(\overline W\). Let \(E\) denote the interior Dirichlet eigenspace of \(O\) at \(k^2\), interpreted as zero when there is no eigenvalue. The weak Green formula with each \(e\in E\) gives
\[
                         \langle f,\partial_\nu e\rangle_\Gamma=0.
\]
The classical normal traces of \(E\) are smooth. On the closed compatible trace space defined by these conditions, let \(v_f\in H^1(O)\) be the Helmholtz solution with trace \(f\) and \(v_f\perp E\) in \(L^2(O)\). To construct it, lift the trace by a bounded \(H^1\) right inverse and solve on the \(L^2\)-orthogonal complement of \(E\) in \(H^1_0(O)\). The shifted Dirichlet form is invertible onto the corresponding form dual there by the interior spectral gap, and the compatibility condition is exactly vanishing of the lifted defect against \(E\). Subtract the \(E\) component of the lift to obtain the prescribed normalization. This gives a bounded linear map \(f\mapsto v_f\). Let \(\Lambda_{\rm int}^{\perp} f=\partial_\nu v_f\) in the weak trace sense. The actual interior total field is \(v_f+e_f\) for some \(e_f\in E\).

On the exterior side \(u=u_O+z_f\), with \(u_O\) the physical total field of the closed solid and \(z_f\) the outgoing exterior Helmholtz solution of Dirichlet data \(f\). The Poisson map to \(H^1(B_L\setminus\overline O)\) is bounded, and \(\Lambda_{\rm ext}f=\partial_\nu z_f\) uses the same \(\nu\) out of \(O\). With \(g_O=\partial_\nu u_O\), the screen variational equation gives
\[
        \langle(\Lambda_{\rm int}^{\perp}-\Lambda_{\rm ext})f,f\rangle
                    =\langle g_O,f\rangle .                     \tag{1}
\]
Indeed, take a global \(H^1\) lift of the trace \(f\), supported away from \(\partial B_L\), as test in the total-field equation near \(\Gamma\). This is an admissible screen test since \(f=0\) on \(S\). One can obtain such a lift by matching the traces of separate interior and exterior lifts and applying an exterior cutoff. The equation contains no volume source on this neighborhood. Green's formula on the two sides gives interior flux minus exterior flux. The extra \(\partial_\nu e_f\) term vanishes in this pairing by compatibility. This avoids imposing a pointwise interface condition at the rim.

For suitable \(a,c>0\) depending on \(O,k,L\), all compatible traces \(f\) supported a.e. on a set of surface area less than \(a\) satisfy
\[
 \operatorname{Re}\langle(\Lambda_{\rm int}^{\perp}-\Lambda_{\rm ext})f,f\rangle
                       \ \ge c\|f\|_{H^{1/2}(\Gamma)}^2 .        \tag{2}
\]
To see this, let \(f_j\) be unit compatible traces whose supports have area tending to zero. Their weak \(H^{1/2}\) limits are zero by the compact embedding into \(L^2(\Gamma)\): any strong \(L^2\) limit must vanish as the sets supporting the approximants have area tending to zero. The bounded Poisson maps thus give weak \(H^1\) and strong \(L^2\) convergence to zero for \(v_{f_j}\) and for \(z_{f_j}\) on the bounded exterior region. The trace bound gives \(\|v_{f_j}\|_{H^1(O)}^2\ge c_0>0\), and hence
\[
 \operatorname{Re}\langle\Lambda_{\rm int}^{\perp}f_j,f_j\rangle
     =\|\nabla v_{f_j}\|_2^2-k^2\|v_{f_j}\|_2^2\ge c_0-o(1).
\]
Green's identity on the capped exterior and \(\operatorname{Re}T_L\le0\) likewise give
\[
 -\operatorname{Re}\langle\Lambda_{\rm ext}f_j,f_j\rangle
 =\|\nabla z_{f_j}\|_2^2-k^2\|z_{f_j}\|_2^2
       -\operatorname{Re}\langle T_L\gamma z_{f_j},\gamma z_{f_j}\rangle
 \ge -o(1).
\]
Every violating sequence for the bound with \(c=c_0/2\) would contradict these estimates. This gives (2) for a sufficiently small area threshold \(a\), independently of window placement or shape.

Combining (1) and (2) and using the continuity \(H^{1/2}(\Gamma)\hookrightarrow L^2(\Gamma)\) bounds
\[
       \|f\|_{H^{1/2}(\Gamma)}\le C\|g_O\|_{L^2(W)}\longrightarrow0.  \tag{3}
\]
The smooth rims have zero surface area. The exterior bounded Poisson map and its weak normal trace now give convergence of the Dirichlet and Neumann data on \(\Gamma\), with Neumann convergence in \(H^{-1/2}\), using data from the exterior side. The far-field difference tends to zero uniformly on \(S^2\). For example the exterior solution estimate on a bounded annulus outside \(O\) gives \(C^1\) convergence on a fixed intervening sphere by interior regularity, and the far-field Green formula there is continuous in these data.

## Positive-volume walls tending to one fixed screen

Fix a smooth window \(W\) as above. On \(\Gamma\) take a smooth defining bump \(b\ge0\) with \(W=\{b>1\}\), \(db\ne0\) at \(b=1\), and \(b<1\) off \(\overline W\). Use the thin solid in tubular normal coordinates
\[
 C_\delta=\left\{p-t\nu(p):\ \big((t-2\delta)/\delta\big)^2+b(p)<1\right\}.
\]
The closed surfaces of the solid are smooth by the regular level test. If \(\{b<1\}\) is connected, the solid and its wall are connected, and its complement is connected by the open window and the normal-fiber paths. This includes a torus with a single annular slit cutting its boundary along an equatorial longitude, since the complement of that closed slit on the torus is a connected cylinder. The analytic limit below needs the connected exterior of each approximant, which this construction supplies even without requiring an individually connected thin solid. The solids lie in the \(3\delta\) tubular collar strictly inside \(O\). On a compact subset of \(\Gamma\setminus\overline W\) their normal fibers contain an interval around depth \(2\delta\).

The same limit holds for \(\widetilde C_\delta=\Phi_\delta(C_\delta)\) with smooth ambient diffeomorphisms \(\Phi_\delta\to\operatorname{id}\) in \(C^2\) near the whole configuration, taken to be the identity near the truncating sphere. The fixed-source lift \(w_\delta=u^s_{\widetilde C_\delta}+\eta p\) extends by zero through \(\widetilde C_\delta\) to \(H^1(B_L)\) and has the previous outgoing form problem on the subspace of functions zero there. Every \(H^1\)-bounded sequence of these functions has weak limits in \(V_S\). Indeed pull back to the normal fibers of \(C_\delta\) and use the one-dimensional estimate for the squared trace at depth zero from its zero at depth \(2\delta\). The bound is \(C\delta\) times the normal gradient energy over this segment on compact face patches. The pullbacks remain \(H^1\)-bounded and have the same weak limit, since the \(L^2\) difference under a uniformly small \(C^1\) transport tends to zero for \(H^1\)-bounded functions. This last fact follows by integrating the gradient on the straight paths between the identity and \(\Phi_\delta\) in a common neighborhood, where the interpolating maps have bounded Jacobians. Exhaust \(\Gamma\setminus\overline W\) to get the zero trace a.e. on \(S\).

Conversely each smooth test avoiding a neighborhood of \(S\) is admissible for the thin solids for small \(\delta\), since their closures eventually lie in that neighborhood. Thus such tests, and then all of \(V_S\) by the rim density argument, pass the weak outgoing equation to any weak limit. The limits are bounded in \(H^1\): otherwise divide by the unbounded norms and extract a weak \(H^1\), strong \(L^2\) limit. The fixed-source problem then has vanishing source in the limit, yielding zero by screen uniqueness. But testing the normalized equation on its own normalized lift and using \(\operatorname{Re}T_L\le0\) shows its gradient energy tends to zero, contradicting normalization. Consequently the unnormalized lifts converge weakly in \(H^1\) and strongly in \(L^2\) to the unique screen lift. They converge strongly in \(H^1\) as well. In the real energy identity, the mass term and source pair converge, while the nonnegative form \(-\operatorname{Re}\langle T_L\gamma w,\gamma w\rangle\) is weakly lower semicontinuous. Subtracting its lower bound from the limiting real energy bounds the limsup of the gradient energy by the limit's gradient energy. This gives convergence of gradient norms.

On an enclosing sphere strictly inside \(B_L\), interior regularity and the outgoing Green formula again give convergence of the full complex far fields uniformly on \(S^2\). One can also compare exterior Cauchy data on the moved outer surfaces \(\Phi_\delta(\Gamma)\) after pullback. On a fixed cap outside \(O\) with inner face \(\Gamma\), the pulled-back total fields converge strongly in \(H^1\) to the screen total field. The exterior transformed divergence form has coefficient matrix \(A_\delta\to I\) and volume factor \(J_\delta\to1\) uniformly, so its conormal traces converge in \(H^{-1/2}(\Gamma)\) by Green against fixed \(H^1\) lifts from \(\Gamma\) that vanish at the far face. These are the moved physical normal traces paired with the smooth surface Jacobian. Multiplication by the inverse surface Jacobian is uniformly bounded and converges to the identity on this trace space. This yields convergence of the pulled-back normal traces as well. [Earlier zero-extension argument for a windowed thin body](perforated-inner-approximation.md#field-convergence-away-from-an-interior-resonance)

If an independent tuning argument gives exact shell resonances with \(\Phi_\delta\to\operatorname{id}\) for each fixed window, first choose a sequence of windows with area tending to zero and then choose a sufficiently thin member for each window. The fixed-screen limit and (3) yield far-field convergence of these exactly resonant smooth inner bodies to the fixed solid, at the very wavenumber used for tuning. The smoothly transported outer solids also have convergent far fields by continuity of the direct scattering problem. The argument concerns approximation of far fields. It supplies no exact equality at any member and no uniform bound inside \(O\) as the windows close.

At fixed \(k\) the exterior statements are uniform in the unit incident direction if desired. The compatible spaces, Poisson maps and coercivity constants are independent of \(d\), and \(g_O(k,d)\) is uniformly bounded in \(C(\Gamma)\) by continuity and compactness. In the fixed-screen limit a hypothetical countersequence \(d_j\) has a convergent subsequence, and the volume lifts and their sources then converge smoothly. The weak-limit and normalized energy arguments apply to that subsequence as written.
