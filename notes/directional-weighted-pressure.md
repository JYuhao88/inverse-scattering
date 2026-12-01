# Directional pressure tests on actual matching walls

Suppose two strictly nested smooth bounded sound-soft obstacles \(D_i\Subset D_o\) have connected exteriors. Fix a unit plane wave at \(k>0\), write \(g_i,g_o\) for the complex physical Neumann traces with normals pointing out of the respective solids, and let \(\Omega=D_o\setminus\overline D_i\). At a far-field match the physical inner total field \(v\) is Dirichlet on both walls and its outer Neumann trace equals \(g_o\). The tests below apply for any multiplicity at \(k^2\). They also test individual discrepancy chambers of a transverse crossing pair, using the physical Neumann traces restricted to the appropriate wall patches. [Physical shell matching](shell-matching.md) · [Accessible transverse crossing loops](ordered-or-crossing-loop.md)

## An exact weighted square and a directional chord bound

Fix a spatial unit direction \(e\), set \(s=e\cdot x\), and take a real smooth positive weight \(\chi(s)\) on the height range of \(\Omega\). Write \(J'=\chi\) and let \(L_e\) be an upper bound for the lengths of the connected components of the intersections of \(\Omega\) with lines parallel to \(e\). The whole enclosing width in direction \(e\) can be used for \(L_e\). At a match,
\[
\begin{aligned}
 P_\chi(e)
 &:=\int_{\partial D_o}J(e\cdot x)(e\cdot\nu_o)|g_o|^2\,dS
        -\int_{\partial D_i}J(e\cdot x)(e\cdot\nu_i)|g_i|^2\,dS\\
 &=2\int_\Omega |\partial_e(\sqrt{\chi}\,v)|^2\,dx
        +\tfrac12\int_\Omega(\log\chi)''\,\chi\,|v|^2\,dx .              \tag{1}
\end{aligned}
\]
The additive constant in \(J\) leaves this value unchanged at a match, by the translation pressure balance. In particular
\[
 P_\chi(e)\ \ge\
 \left(\frac{2\pi^2}{L_e^2}+\tfrac12\inf_{\Omega}(\log\chi)''\right)
                         \int_\Omega\chi\,|v|^2\,dx .                 \tag{2}
\]
The last integral is positive for the prescribed nontrivial field. All quantities on the first line of (1) are measurable from the two physical forward problems. If an interior evaluation method is available for the inner field, one may lower bound the last integral of (2) using any interior subregion. Neither test requires computing the shell eigenspaces.

For the proof take \(F(x)=f(e\cdot x)\) with \(f'=J\). The gradient-multiplier Green identity gives the pressure in the first line of (1) as
\[
                2\int_\Omega\chi|\partial_e v|^2
                        -\tfrac12\int_\Omega\chi''|v|^2.
\]
Indeed the commutator with \(\nabla F\cdot\nabla+\Delta F/2\) yields \(2D^2F\) in the gradient term and \(-\Delta^2F/2\) in the volume term, with boundary weight \(\partial_\nu F\); the Dirichlet condition removes tangential boundary derivatives. On the inner wall the shell normal is \(-\nu_i\). [Gradient-multiplier derivation and sign](radial-pressure-gap.md#the-identity)

Set \(w=\sqrt{\chi}\,v\) and \(a=\chi'/(2\chi)\). Then \(\sqrt{\chi}\,\partial_e v=\partial_e w-aw\). In the integral of its squared norm the cross term is \(-a\partial_e|w|^2\), which contributes \(a'|w|^2\) by integration by parts and the zero boundary trace of \(w\). Since \(\chi''/\chi=2a'+4a^2\), the coefficient remaining after subtraction is \(2(a^2+a')-\chi''/(2\chi)=a'=(\log\chi)''/2\). This is (1). For (2), zero extend \(w\) as an \(H^1\) function and use its one-dimensional \(H^1\) representatives on almost every parallel line. On each occupied interval the two endpoint values vanish, so the Dirichlet Poincaré inequality gives \( \int |\partial_e w|^2\ge \pi^2 L_e^{-2}\int |w|^2\). Integrating over the transverse plane gives (2). For the smooth domains, almost every parallel line is transverse to the walls, which also verifies the endpoint traces directly.

The formula holds for each real combination of the real and imaginary quadratures. At a matching pair the corresponding physical fields are real-linearly independent on any open shell component, by continuation to infinity and the changing phase of the plane wave. Thus when the coefficient in (2) is strictly positive, the matrix obtained by polarizing \(P_\chi(e)\) on those two columns is positive definite. In axial incidence with a common equatorial mirror, the same conclusion holds on all four real standing-wave quadratures. The weight need not preserve their parity if one uses the full matrix. [Independence of the physical standing quadratures](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

## Localized Gaussian and exponential observations

For a Gaussian of height center \(t\) and width \(\sigma>0\), use
\[
 \chi(s)=e^{-(s-t)^2/(2\sigma^2)},\qquad
 J(s)=\int_{-\infty}^s e^{-(u-t)^2/(2\sigma^2)}\,du .
\]
Then the coefficient in (2) is \(2\pi^2/L_e^2-1/(2\sigma^2)\). Every \(\sigma>L_e/(2\pi)\) gives a strict pressure test, for an arbitrary center \(t\). A nonpositive measured value for any such \(J\), direction or nonzero quadrature combination excludes matching. This is a family of slab-sensitive tests built from surface multipliers with no tangential derivatives of the Neumann trace.

For every real \(\alpha\ne0\), take \(\chi(s)=|\alpha|e^{\alpha s}\) and \(J(s)=\operatorname{sgn}(\alpha)e^{\alpha s}\). Formula (1) becomes an exact nonnegative square with no potential term, and (2) gives a strictly positive lower bound. The quadratic directional pressure test is the constant choice \(\chi=1\). [Fixed directional projector](fixed-projector-test.md)

Another way to write these scalar tests is to push the signed normal pressure difference onto the height line. Let \(\sigma_e\) be the pushforward of \((e\cdot\nu_o)|g_o|^2\,dS\) minus the pushforward of \((e\cdot\nu_i)|g_i|^2\,dS\) under \(x\mapsto e\cdot x\). The translation identity gives \(\sigma_e(\mathbb R)=0\). With \(B_e(t)=\sigma_e([t,\infty))\), compact support and Fubini yield
\[
                          P_\chi(e)=\int_{\mathbb R}\chi(t)B_e(t)\,dt .
\]
Values at heights with atoms do not affect the last integral. The Gaussian result therefore tests the sign of a smoothed projected pressure primitive. It does not claim pointwise sign of that primitive at every height.

## Exposed discrepancy chambers of crossing pairs

For a mutually noncontained matching pair with connected walls and exteriors, write \(G\) for the unbounded common exterior and \(K=\mathbb R^3\setminus G\) for its filled solid. Let \(V\) be a nonempty connected component of \(\operatorname{int}K\setminus\overline{D_1}\). The physical total field of \(D_1\) is zero on its boundary, by its own Dirichlet condition and agreement with the other total field on \(G\). Away from exposed intersection curves, split the boundary of \(V\) into the reference-wall faces \(A_1\subset\partial D_1\) and the competitor exposed faces \(A_2\subset\partial D_2\cap\partial G\). A point of \(\partial V\) that is not on the first wall must lie on \(\partial G\), because components have no interior frontier in \(\operatorname{int}K\setminus\overline{D_1}\). The outward normals of \(V\) are respectively \(-\nu_1\) and \(+\nu_2\). On \(A_2\) equality of the physical fields and their derivatives from \(G\) identifies the Neumann derivative of the continued first field with the actual \(g_2\) of the second obstacle. There is no continuation of an unmeasured hidden wall trace in this identification.

The exposed curves are finite, smooth and transverse by the [crossing-loop theorem](ordered-or-crossing-loop.md). Near them the component \(V\) is on the obstacle side of the exposed competitor face and the exterior side of the reference face, a transverse wedge in smooth local coordinates. Away from the exposed contact set each boundary point of \(V\) has only its single physical face. One may therefore apply the Green identity on the pieces outside small tubular neighborhoods of the curves. The artificial cutting surfaces have areas \(O(\epsilon)\) when the tube radius is \(\epsilon\), and the fields and derivatives needed in the identity are bounded there up to the reference wall. Along the artificial surfaces the Dirichlet boundary simplification cannot be used, but the original Green and integration-by-parts boundary terms are uniformly bounded and vanish in the limit. The volume terms converge by boundedness on the same compact region. Equivalently the wedge is locally Lipschitz and the zero trace belongs to \(H^1_0(V)\). Thus (1) and (2) hold on \(V\) with the actual **patchwise** signed pressure
\[
             \int_{A_2} J(e\cdot x)(e\cdot\nu_2)|g_2|^2\,dS
                 - \int_{A_1} J(e\cdot x)(e\cdot\nu_1)|g_1|^2\,dS .
\]
The reference quadratures are independent on \(V\) by continuation in the connected exterior of \(D_1\). Hence each chamber must pass the positivity test separately. Summing their fluxes first can lose this condition. This is a necessary measured constraint at arbitrary multiplicity, without a general assertion that some chamber or direction must fail it.
