# Axial Jordan chains in the boundary-generator core

Fix strictly nested smooth sound-soft solids \(D_i\Subset D_o\) with connected exteriors, wavenumber \(k>0\), and outer wall \(\Gamma\). Assume \(D_o\) is connected. The [boundary generators](boundary-generators.md) act on smooth outer-wall densities by conjugating spatial differentiation through the interior free single layer \(S\). The shell trace space \(T\) consists of the outer normal traces of Dirichlet shell modes at \(k^2\). Its largest subspace \(C\) invariant under all three generators is finite dimensional. A vector in \(C\), and every word obtained by applying the generators to it, has a matching shell trace. The results here constrain this full invariant space and its Jordan structure. They do not assume that \(T\) itself is invariant.

Suppose both obstacles are solids of revolution about the same axis. Every joint character on \(C\) is an axial traveling-wave character, including over the complex numbers. If both walls also have the common equatorial reflection, define \(q\) to be the smallest nonnegative angular order at which one reflection parity in the fixed real azimuthal orientation \(\cos(q\varphi)\) has shell eigenspace dimension less than two at \(k^2\). If \(q=0\), then \(C=0\). Otherwise each of the two traveling sign blocks of \(C\) has complex dimension at most \(q^2\), and every Jordan block of the axial generator has length at most \(q\). In particular \(q=1\) permits only the two ordinary axial traveling modes, and no generalized chains.

## Verifying the generators and the physical meaning of a chain

For the outgoing fundamental solution \(e^{ikr}/(4\pi r)\), write \(u^-,u^+\) for the inner and outer restrictions of \(Sg\) across \(\Gamma\). The common Dirichlet trace is \(f\), and the inner-minus-outer jump of the outward normal derivative is \(g\). The traces of \(\partial_j u^-\) and \(\partial_j u^+\) therefore differ by \(\nu_j g\). Modify the outgoing field \(\partial_j u^+\) by the exterior Dirichlet lift of \(\nu_jg\) to get the correct exterior trace. The normal derivative jump of the modified pair is
\[
        B_jg=\partial_{\Gamma,e_j}g-H\nu_jg-\Lambda_{\mathrm{ext}}(\nu_jg),
\]
where \(H=\operatorname{div}_\Gamma\nu\), \(\partial_{\Gamma,e_j}\) differentiates along the tangent projection of \(e_j\), and \(\Lambda_{\mathrm{ext}}\) uses the same outward obstacle normal. Indeed, the mixed Hessian jump is the tangential derivative of \(g\), and the normal-normal jump is \(-Hg\) by the decomposition of the Laplacian into its normal and tangential parts. The shared tangential Dirichlet trace removes the tangential Laplacian from the jump. The final term subtracts the exterior lift's normal derivative. Gluing these two fields proves \(SB_jg=\partial_j Sg\) inside \(D_o\).

The interior single-layer restriction is injective on smooth densities. A zero interior solution has zero trace, hence the outgoing exterior solution is zero, and its jump gives \(g=0\). It is also onto smooth interior homogeneous Helmholtz fields: glue that field to the outgoing exterior Dirichlet lift of its value and take the normal jump. The resulting single layer is the glued field by uniqueness of an entire outgoing Helmholtz solution. This argument works at solid Dirichlet resonances. Differentiating on the interior and using injectivity gives \([B_j,B_l]=0\) and \(\sum_j B_j^2=-k^2\). For any entire Helmholtz incident wave \(I\), the outer obstacle's physical Neumann trace is the unique density with \(Sg=I\) inside. In fact, the same glue uses \(I\) on the interior and the negative of the scattered field outside. The latter has Dirichlet value \(I\), and the derivative jump is the total normal derivative. Thus if such a density lies in \(T\), the [shell matching criterion](shell-matching.md) applies to that prescribed incident field. [Layer jump and exterior Dirichlet solvability](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=10)

## Only the axial characters survive continuous rotations

Use \(S\) to identify \(C\) with a finite-dimensional space of interior solutions invariant under the usual partial derivatives. Joint generalized eigenspaces exist for the commuting complex matrices. The rotation action preserves \(T\) and conjugates the triple \(B_j\) as a vector, so it preserves \(C\) and rotates the finite set of joint characters. Since the rotation group is connected, it must fix each character. No nonzero vector of \(\mathbb C^2\) is fixed by all the physical transverse rotations: rotation by \(\pi\) acts there by minus the identity. In particular the complex null transverse directions do not provide exceptions. The Helmholtz identity then leaves only \((0,0,ik)\) and \((0,0,-ik)\).

For either sign \(\sigma\in\{1,-1\}\), put \(\alpha=\sigma ik\). A function in its joint block has the form \(e^{\alpha z}P(x,y,z)\) on the interior, with \(P\) a polynomial. Indeed there is a common finite order \(N\) such that each of \(\partial_x^N,\partial_y^N,(\partial_z-\alpha)^N\) kills the functions in the block. Removing \(e^{\alpha z}\) makes the three \(N\)-th pure coordinate derivatives zero. The functions are analytic in the interior by Helmholtz regularity, so their Taylor series are finite in every variable locally, and the polynomial identity propagates on the connected \(D_o\). The polynomial satisfies
\[
            \bigl(\partial_x^2+\partial_y^2+\partial_z^2
                                  +2\alpha\partial_z\bigr)P=0.     \tag{1}
\]
These functions are genuinely finite angular jet incidences at the pole of sign \(\sigma\). To see this directly, differentiate the real-analytic family
\[
 e^{ik(\xi_1x+\xi_2y+\sigma\sqrt{1-\xi_1^2-\xi_2^2}\,z)}
\]
finitely many times at \(\xi=0\). After removing its axial exponential the derivatives are polynomial solutions of (1). At \(z=0\), they give all transverse monomials up to nonzero constants. Evaluation at \(z=0\) is injective on polynomial solutions of (1): the highest transverse coefficients solve \((\partial_z^2+2\alpha\partial_z)h=0\), whose polynomial kernel is exactly the constants. Work down in transverse degree, using zero value at \(z=0\) after all higher coefficients vanish. Thus the differentiated plane waves reproduce every \(P\) in the block.

## An angular-multiplicity budget for the chains

Put \(\zeta=x+iy\), and use the formal polynomial variables \(\zeta,\bar\zeta\), so \(\Delta_{x,y}=4\partial_\zeta\partial_{\bar\zeta}\). The rotation representation is diagonalizable by angular weights. In a single weight \(m\), write the polynomial as a combination of monomials \(\zeta^a\bar\zeta^bP_{ab}(z)\) with \(a-b=m\). Its top transverse monomial has coefficient a nonzero constant, since (1) gives the above homogeneous normal equation in that slot. Every lower monomial in that weight has both indices smaller. Thus \(\partial_{\bar\zeta}^{\,b}\) isolates a nonzero multiple of \(\zeta^a e^{\alpha z}\) in the same sign block, and \(\partial_\zeta^{\,a}\) isolates \(\bar\zeta^b e^{\alpha z}\). Repeated differentiation gives every lower order as well. Interpretation through \(S\) makes these pure transverse monomials actual matched angular-jet incidences.

Common equatorial reflection exchanges the signs, and reflection in a plane containing the axis exchanges \(\zeta\) and \(\bar\zeta\). The latter follows from axial invariance of the two bodies. Therefore whenever order \(j\) occurs among the isolated pure monomials, the matched entire incidences include
\[
        \rho^j\cos(j\varphi)\cos(kz),
        \qquad \rho^j\cos(j\varphi)\sin(kz),
\]
each in its own mirror parity and the fixed azimuthal orientation. Neither standalone incident wave can vanish on the entire wall of a bounded nonempty obstacle. Choose an interior point with positive radius, nonzero angular cosine and nonzero standing factor, and follow the horizontal radial ray at that height and azimuth to its first exit. The same factors are nonzero there. Consequently each of these waves has nonzero physical far field by Rellich and exterior uniqueness.

The corrected time reversal of each real standing incidence supplies a nonzero smooth matched density in the same parity and azimuthal orientation. The usual proof applies because after conjugation the real entire incident term remains in place, and only the conjugated outgoing term requires its smooth Herglotz correction. Equivalently the scattering identities for the angular jet follow by differentiating their smooth-kernel structure. The nonzero radiating smooth correction yields a second independent shell solution in this sector. Indeed if the two shell fields were proportional, unique continuation would give the same relation in the full inner exterior. Along a horizontal radial ray of nonzero incidence phase at fixed height, the original incident term has modulus a nonzero constant times \(\rho^j\), while both the scattered field and the total field of the smooth Herglotz correction are \(O(\rho^{-1})\). No nontrivial relation is possible there. [Corrected time reversal and shell restriction](time-reversal.md#the-corrected-incidence-is-an-involution)

It follows that each top transverse index \(a,b\) is less than \(q\). If \(q=0\), even the constant monomial is forbidden, so the invariant space is zero. If \(q>0\), all coefficients fit in the transverse array \(0\le a,b<q\), and injectivity at \(z=0\) gives dimension at most \(q^2\) per sign. The same coefficient recursion reads
\[
  (\partial_z^2+2\alpha\partial_z)P_{ab}
                  =-4(a+1)(b+1)P_{a+1,b+1}.
\]
By decreasing induction from the top row and column, \(\deg_z P_{ab}\le q-1-\max(a,b)\): applying the left-hand operator to a nonconstant polynomial lowers its degree by exactly one. Thus \(\partial_z^qP=0\), which is the asserted length bound on an axial Jordan block. Equivalently, the axial nilpotent \(N_z=B_z-\alpha I\) on that block satisfies \(N_z(2\alpha I+N_z)=-(B_x^2+B_y^2)\), with the second factor invertible. Their powers have the same kernels.

The order \(q\) is finite. If the shell radius is bounded by \(R_\rho\), the angular part of the energy of a nonzero shell mode of order \(j\) is at least \(j^2/R_\rho^2\) times its mass, strictly so for \(j>0\) because \(\rho<R_\rho\) in the shell interior. This rules out every order \(j\ge kR_\rho\). More refined parity spectral information may lower \(q\). The conclusion isolates when generalized matching chains are impossible, even with large axial shell multiplicity. When both ordinary axial standing sectors meet the necessary conditions, a semisimple two-dimensional axial core is still compatible with the estimates. Excluding that core requires additional information about the physical traces. [Related incidence-tilt spectral bound](frequency-jet-mismatch.md)

## Corrected conjugation forces the invariant core to be proper

The following conclusion holds even without geometric symmetries. Use the layer map to identify \(C\) with its space of matched entire exponential-polynomial incidences, and let \(F_C\) be their common physical outgoing far-field map. Then
\[
                         \dim T-\dim C\ \ge\ \operatorname{rank}F_C.
                                                                      \tag{2}
\]
In particular a nonzero shell trace space is never itself invariant under all three boundary generators.

For arbitrary joint characters, the same nilpotent derivative argument as in the axial proof shows that the entire incidence of a core vector is a finite sum of \(e^{\eta_j\cdot x}P_j(x)\), with distinct possible complex vectors \(\eta_j\). No nonzero such sum can decay along every real ray. To verify this, choose a generic real unit observation direction \(s\) so that the numbers \(\eta_j\cdot s\) are distinct and the top homogeneous part of every nonzero \(P_j\) is nonzero on \(s\). If some character in the sum has nonzero real part, choose \(s\) in the open set where the largest real exponential rate is positive. Otherwise all rates are zero. Among the terms of maximal growth, keep those with the largest polynomial degree. Dividing along \(x=rs\) by that growth and degree leaves a nonzero sum of distinct real-frequency exponentials plus \(o(1)\). Its limiting Cesàro mean square is the sum of the squared nonzero coefficients. If the original sum decayed, this normalized quantity would tend to zero, a contradiction. In particular an entire smooth Herglotz wave, which is \(O(|x|^{-1})\) on real rays, cannot be such an exponential polynomial unless its smooth density is zero.

For any matched entire incidence \(I\), conjugate the two total fields. Their new incident fields are
\[
                \overline I+H_h,\qquad
                h=-i\frac{k}{2\pi}\mathcal C (F I),\quad
                (\mathcal C f)(\omega)=\overline{f(-\omega)}.
\]
Indeed the same incoming spherical coefficient calculation as for the standing atom applies to the conjugated outgoing field. Removing \(H_h\) cancels its incoming coefficient and leaves an outgoing scattered field. The two conjugated total fields still agree on the common exterior, so this produces another matched incident field. The construction uses the entire \(I\) with its ordinary outgoing scattering correction, even for a complex exponential that grows in some real directions. [Corrected conjugation of the outgoing part](time-reversal.md#the-corrected-incidence-is-an-involution)

Compose this antilinear transformation on \(C\) with the outer trace and the quotient map to \(T/C\). If its value is zero, \(\overline I+H_h\) must be a finite exponential polynomial, since its trace lies in \(C\). Subtracting the exponential polynomial \(\overline I\) implies the same of \(H_h\), so \(h=0\) by the decay argument and \(F_C I=0\). Thus the kernel of the quotient map is contained in \(\ker F_C\), which proves (2). If \(C\ne0\), a joint eigenvector gives an ordinary exponential \(e^{\eta\cdot x}\), nowhere zero. Its physical scattered field is nonzero by Rellich and the zero Dirichlet condition. Hence \(\operatorname{rank}F_C\ge1\). This proves properness without assuming the characters correspond to ordinary real directions.

In the coaxial mirror case suppose \(C\ne0\) and let \(M\) be the greatest order among the isolated pure transverse monomials described above. Their descendants give all angular orders \(0\le j\le M\). The standing modes of both equatorial parities contribute two independent incident directions at \(j=0\), and the sine and cosine azimuthal orientations contribute four at each \(j>0\). Each of those standing fields has nonzero radiation, and the radiation functions are independent because they belong to distinct azimuthal orders, vertical-reflection types or equatorial parities. Covariance of the far-field map preserves these orthogonal angular sectors. It follows that
\[
              \operatorname{rank}F_C\ge 4M+2,\qquad
              \dim T\ge \dim C+4M+2\ge 8M+4 .
\]
Here \(\dim T\) is the full shell multiplicity, including all azimuthal sectors. For example a full multiplicity at most eleven rules out every generalized chain for a nonzero core. It still allows the ordinary axial core when the two axisymmetric parities each have sufficient multiplicity. The codimension bound itself applies on the fixed unperturbed geometry and uses the physical outgoing correction in addition to the abstract commuting matrices.
