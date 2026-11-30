# Real nodal chamber balance for matching standing fields

Let two smooth bounded sound-soft obstacles be strictly nested with connected exteriors. Fix one incident plane wave and one positive wavenumber \(k\). If the full complex far fields agree, the inner total field vanishes on both walls of the shell by Rellich, continuation on the outer exterior and continuity to the outer wall. Write \(U=(u_1,\ldots,u_N)\) for any independent real family of physical Helmholtz solutions on the connected inner exterior that vanish on both walls under the match hypothesis. In particular take the two quadratures of the traveling-wave total field. For common-axis obstacles with a common mirror plane and axial incidence one may take the four real quadratures of the even and odd standing total fields. [Physical shell matching](shell-matching.md) · [Standing-field independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

Fix any nonzero \(a\in\mathbb R^N\). Take a connected component \(C\) of either strict sign set of \(a\cdot U\) in the open shell. Then, for every real unit vector \(e\),
\[
 0\in
 \operatorname{int}_{a^\perp\times\mathbb R^N}
       \operatorname{conv}\{(U(x),\partial_e U(x)):x\in\partial C\}.
 \tag{1}
\]
The ambient dimension in (1) is \(2N-1\), equal to seven in the mirror setting. Here \(\partial C\) is the full Euclidean boundary of this individual chamber, including any physical-wall portions. In particular, every second real quadrature combination independent of \(a\cdot U\) takes both signs on the **internal** nodal boundary of every such chamber. On either physical wall the second block in (1) is the corresponding standing-mode Neumann vector multiplied by \(e\cdot\nu\), using the appropriate obstacle normal. The formula gives a candidate-specific exclusion based on a real sign test, at any frequency or eigenspace multiplicity.

## Positive measure on one chamber

Choose the sign of \(v=\pm a\cdot U\) so that \(v>0\) on \(C\), and put \(\phi=v\mathbf 1_C\) extended by zero to \(\mathbb R^3\). It is continuous, compactly supported and nonnegative since \(v=0\) on \(\partial C\). The distribution
\[
 \mu_C=(\Delta+k^2)\phi
\]
is a positive finite measure of full support \(\partial C\). To see positivity without regularity assumptions on \(\partial C\), use regular values \(\delta>0\) of \(v\) tending to zero. The closure of \(C\cap\{v>\delta\}\) lies in \(C\), and its boundary is a smooth regular level. On this set use \(\phi_\delta=(v-\delta)\mathbf 1_{C\cap\{v>\delta\}}\). Green's identity gives, as distributions on \(\mathbb R^3\),
\[
  (\Delta+k^2)\phi_\delta
  =|\nabla v|\,dS\big|_{C\cap\{v=\delta\}}
                       -k^2\delta\,\mathbf 1_{C\cap\{v>\delta\}}\,dx.
\]
The boundary density has positive sign because the outward normal of the superlevel points to decreasing \(v\). The volume error tends to zero in \(L^1\), and \(\phi_\delta\to\phi\) uniformly, so \(\mu_C\) is positive as a distribution. It vanishes off \(\partial C\). Conversely, if it vanished in any ball centered at a point of \(\partial C\), elliptic regularity would give \((\Delta+k^2)\phi=0\) there. The nonnegative function \(\phi\) would be superharmonic there and zero at the center. The strong minimum principle would give \(\phi=0\) on the ball, contrary to that point's belonging to \(\overline C\). Compact support gives finite mass. This is a single-chamber version of a weighted nodal measure identity. [Sogge–Zelditch, Proposition 1 and its nodal-domain proof](https://arxiv.org/pdf/1009.3573)

Any real \(C^2\) probe \(W\) on the closed shell that solves Helmholtz on \(C\) satisfies
\[
                 \int_{\partial C}W\,d\mu_C=0 .
 \tag{2}
\]
In fact extend \(W\) as a compactly supported \(C^2\) function in the ambient space using the smooth shell boundary charts and a cutoff. Distributional integration by parts pairs it with \(\mu_C\) as \(\int_C v(\Delta+k^2)W\,dx=0\). The extension can also be approximated in \(C^2\) by smooth compactly supported functions before applying this calculation. Formula (2) applies even if \(W\) has no zero trace on the physical walls. The actual smooth physical fields and their Euclidean first derivatives meet its regularity hypotheses.

If \(W\) had one weak sign on \(\partial C\), positivity and full support would force it to vanish on the whole \(\partial C\). In that case \(W|_C\) belongs to \(H^1_0(C)\). Indeed the signed value truncations \(\operatorname{sgn}(W)(|W|-\delta)_+\) have compact support in \(C\) and converge to \(W\) in \(H^1(C)\), using \(\nabla W=0\) almost everywhere on the zero level. Each truncation can be mollified inside \(C\). Testing the equation with \(W\) gives \(\int_C(|\nabla W|^2-k^2W^2)\,dx=0\). For a smooth compactly supported real \(\psi\) on \(C\), the positive \(v\) gives the ground-state identity
\[
 \int_C(|\nabla\psi|^2-k^2\psi^2)\,dx
   =\int_Cv^2|\nabla(\psi/v)|^2\,dx .
\]
It follows by expanding the square and integrating the cross term with the equation for \(v\). Approximate \(W\) in \(H^1_0(C)\) and restrict the nonnegative right side to any fixed compact subregion, where \(v\) has a positive lower bound. This yields \(\nabla(W/v)=0\) locally. Connectedness gives \(W=c v\) on \(C\). Therefore every probe independent of \(v\) on \(C\) must take both strict signs on \(\partial C\).

## The test with actual Cauchy data

Take a probe \(W=b\cdot U+\partial_e(c\cdot U)\), where \(b,c\in\mathbb R^N\). Constant-coefficient Helmholtz commutes with \(\partial_e\), so \(W\) is a valid probe. If \(W\) is proportional to \(v\) on \(C\), interior unique continuation extends the relation to the connected inner exterior. Taking its trace on the inner wall eliminates all undifferentiated fields and gives
\[
          (e\cdot\nu_i)\partial_{\nu_i}(c\cdot U)=0 .
\]
The smooth compact inner wall has an open patch with \(e\cdot\nu_i\ne0\), as one sees at a maximum of \(e\cdot x\). Boundary Cauchy uniqueness on that patch and continuation give \(c\cdot U=0\), hence \(c=0\) by physical independence. The original relation then says \(b\in\mathbb R a\). Thus every nonzero functional on \(a^\perp\times\mathbb R^N\) gives an independent probe and has both signs on the displayed set in (1). Since the set is compact and \(a\cdot U=0\) on \(\partial C\), convex separation proves (1). Taking \(c=0\) puts the strict signs on the internal boundary since \(b\cdot U\) vanishes on both physical walls.

For a fixed candidate, the fields and their first derivatives may be taken from the physical inner solution alone. If a chamber of any real projection has its full measured vector of values and first directional derivatives in a closed half-space through zero of \(a^\perp\times\mathbb R^N\), matching is impossible. For example, monotonicity in any one fixed direction of a nonzero quadrature combination along the full chamber boundary, in the sense that the corresponding ambient directional derivative never changes sign there, suffices. This test uses smooth real data and does not require access to complex intersections or a regular nodal chamber boundary. Establishing a sign-separating chamber for every fixed pair remains open.
