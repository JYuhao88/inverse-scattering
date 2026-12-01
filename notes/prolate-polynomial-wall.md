# A prolate spheroid and a coaxial polynomial wall cannot match

Fix a prolate sound-soft spheroid with center at the radial origin, axis \(e_z\), and focal half-distance \(c>0\). Let the other sound-soft body have positive nonconstant zonal polynomial radius \(R(\mu)\), \(\mu=\omega\cdot e_z\). If the bodies are strictly nested in either order, their full complex far fields for a single axial plane wave differ at every \(k>0\). The proof allows any shell multiplicities and requires no reflection symmetry of the polynomial wall.

## The physical prolate continuation and its logarithmic companion

Write \(b>1\) for the prolate boundary coordinate, \(\gamma=kc\), and \(p(\xi)=\xi^2-1\). Use \(S_j\) for the real orthonormal zonal angular eigenfunctions, with eigenvalues \(\lambda_j=j(j+1)+O(1)\). The [physical focal expansion](spheroidal-focal-obstruction.md#continuation-from-a-spheroid) gives the continuation
\[
 U(\xi,\eta)=\sum_{j\ge0}u_j(\xi)S_j(\eta),\qquad
 (p u_j')'=(\lambda_j-\gamma^2\xi^2)u_j,
 \qquad u_j(b)=0,\quad u_j'(b)=g_j.
\]
These are the actual coefficients for the axial plane wave; the outgoing condition gives \(g_j\ne0\) by persistence of each nonzero incoming coefficient. The physical Cauchy bound is \(|g_j|\le C\exp(-d j\log(j+2))\) for some \(d>0\), at this fixed frequency. The real expansion is valid outside the closed focal segment, including on its portion inside the prolate wall. For incidence along \(-e_z\) the same statement follows by reflection. [Angular and radial equations](https://dlmf.nist.gov/30.13.iv) · [Physical Cauchy coefficient estimate](spheroidal-focal-obstruction.md#why-the-physical-cauchy-coefficients-decay-rapidly-enough)

The angular equation is the same ordinary differential equation as the radial one when the independent variable is allowed to be complex. The regular angular function \(S_j\) is holomorphic through both \(1\) and \(-1\), and has definite parity and \(S_j(1)\ne0\). The coefficients of the differential equation have no other finite singularity, so trivial continuation around these two points makes \(S_j\) entire. In particular the regular radial solution
\[
 F_j(\xi)=S_j(\xi)/S_j(1)
\]
is entire and \(F_j(1)=1\). The Wronskian \(W_j=p(F_j u_j'-F_j'u_j)\) is constant on every radial continuation path and equals \(p(b)F_j(b)g_j\). The quotient satisfies \((u_j/F_j)'=W_j/(pF_j^2)\) near \(1\), where its derivative has residue \(W_j/2\). Thus positive winding once about \(1\) adds \(2\pi i(W_j/2)F_j\) to the radial branch. This residue is independent of the path by which that branch was reached, since the Wronskian with the entire \(F_j\) keeps its initial value. For every sufficiently large \(j\), \(\lambda_j>\gamma^2 b^2\), and the real regular Volterra equation gives \(F_j(b)\ge1\). Consequently \(W_j\ne0\) for all such \(j\). [Regular singularities of the spheroidal equation](https://dlmf.nist.gov/30.2.i) · [Real regular solution and Wronskian](spheroidal-focal-obstruction.md#prolate-focal-segment)

We record the bounds needed for actual analytic continuation of the infinite sums. For a fixed compact set in the complex scalar variable, \(|F_j|+|S_j|\le C\exp(C'(j+1))\) there. To prove this, the regular Volterra equation centered at \(1\) bounds each successive iterate on a small disk by \((C(j+1)^2|\xi-1|)^l/(l!)^2\). For \(F_j\) the starting value is one, and for \(S_j\) it has polynomial growth by spherical elliptic estimates. On any fixed finite-length path separated from \(\pm1\), the system for \((f,f'/(j+1))\) has matrix norm \(O(j+1)\), so its propagator adds a factor at most \(\exp(C(j+1))\). Apply this argument along a joining path and along the boundary of a large disk centered at zero, then use the maximum modulus principle for the two entire functions. This gives the stated bounds on arbitrary compact sets. The same path estimate for \(u_j\), starting from \(b\), gives \(|g_j|\exp(C(j+1))\) on any fixed radial path and in a neighborhood of its image on the continued sheet, provided the path avoids the two singularities. These estimates, combined with the physical Cauchy bound, give normal convergence of the physical sum on compact continuation paths. Derivatives and sums of the continued germs may therefore be taken term by term.

The logarithmic companion
\[
 L(X)=\sum_{j\ge0} (W_j/2)F_j(\xi)S_j(\eta)
 \tag{1}
\]
is an entire Cartesian Helmholtz field. Here is a way to verify this across every coordinate degeneration. Write \(S_j(s)=s^{\epsilon_j}T_j(s^2)\), with \(\epsilon_j\in\{0,1\}\) and \(T_j\) entire. The product \(F_j(\xi)S_j(\eta)\) then equals
\[
 \frac{(z/c)^{\epsilon_j}}{S_j(1)}\,T_j(\xi^2)T_j(\eta^2),
 \qquad
 \xi^2+\eta^2=1+\frac{x_1^2+x_2^2+z^2}{c^2},\qquad
 \xi^2\eta^2=\frac{z^2}{c^2}.
\]
The product of the \(T_j\) factors is symmetric in the two roots. It is holomorphic even where they coincide: expand the product at roots \(a\pm h\), where it is even in \(h\), and use \(h^2\) as the discriminant coordinate. This defines an entire Cartesian function for each summand. On any compact Cartesian set, the two roots stay bounded. Choose square roots with \(\xi\eta=z/c\) and apply the compact bounds for \(F_j\) and \(S_j\) directly. This avoids any lower-bound requirement on \(|S_j(1)|\). The bound for \(F_j(b)\) and the decay of \(g_j\) then make (1) normally convergent. Each term solves Helmholtz by separation on the real regular chart, so the entire sum obeys Helmholtz globally. It is nonzero, because at \(\xi=b\) its angular coefficients \((W_j/2)F_j(b)\) are nonzero for all sufficiently high \(j\).

## Reaching the same radial endpoint from the polynomial wall

At a match, the continued prolate field vanishes on the real polynomial wall. If the prolate body is inner, this is real exterior equality followed by the outer Dirichlet trace. If the prolate body is outer, the [focal containment theorem](spheroidal-focal-obstruction.md#prolate-focal-segment) puts the closed focal segment inside the polynomial body. The continued prolate field is then real analytic throughout the connected polynomial exterior, where it equals the polynomial body's field by Rellich and unique continuation. It is regular through the polynomial wall, and the wall trace follows by continuity. In both orders the foci are strictly inside the polynomial wall.

Complexify a signed meridian with \(t\in\mathbb C^\times\),
\[
 \mu=\tfrac12(t+t^{-1}),\quad \sigma=\tfrac1{2i}(t-t^{-1}),\quad
 \rho=R(\mu)\sigma,\quad z=R(\mu)\mu.
\]
Let \(q_\pm=R(\mu)^2\mp2c\mu R(\mu)+c^2\) be the squared distances to the foci. Their square roots \(r_\pm\) give \(\xi=(r_++r_-)/(2c)\), \(\eta=(r_--r_+)/(2c)\); the real branch uses both positive roots. The two polynomials \(q_\pm\) are coprime in \(\mu\). A common root would have \(\mu R(\mu)=0\), and neither \(R=0\) nor \(\mu=0\) gives a common root because \(c>0\) and \(R(0)>0\). Also \(q_\pm(\pm1)\ne0\) since the foci are strictly inside.

For degree greater than two neither \(q_\pm\) is a square. Indeed, if \(q_+=h^2\), then
\[
 (h-(R-c\mu))(h+(R-c\mu))=c^2(1-\mu^2).
\]
At least one factor has degree at least \(\deg R\) by subtraction. This is impossible when \(\deg R>2\). When \(\deg R=2\), the other factor must be a nonzero constant and the degree-two factor must be proportional to \(1-\mu^2\). It would follow that \(R-c\mu\) is even. Thus a square \(q_+\) is possible only for a quadratic with linear coefficient \(c\). A square \(q_-\) would require linear coefficient \(-c\). In particular at most one is a square.

For degree one, write \(R=A+B\mu\) with \(B\ne0\). Strict focal containment implies \(R(\pm1)>c\), hence \(A>|B|+c\). The quadratic discriminants of \(q_\pm\) are \(4c^2(A^2-B^2\pm2cB)\), which are strictly positive. If a quadratic coefficient vanishes, the corresponding polynomial is genuinely linear, since \(B\ne0\). Thus neither squared distance is a square in this case either.

A nonsquare complex polynomial has a root of odd multiplicity. For each nonsquare \(q_\pm\) choose such a root, which is distinct from \(\pm1\) and from the roots of the other polynomial. The map \(t\mapsto\mu\) is unramified over those roots. Thus each nonsquare admits an independent sign change of its focal root, realized by joining a small loop about such a preimage to the real base parameter. Remove from \(\mathbb C^\times\) the finitely many zeros of \(q_+q_-\rho\) to define these paths. Along their lifts \(\xi\ne\pm1\) because \(\rho^2=c^2(\xi^2-1)(1-\eta^2)\), so continuation of the physical mode sum is valid. This punctured parameter domain remains path-connected.

If neither squared distance is a square, choose any root \(\mu_0\) of \(R\). At that root both squared distances equal \(c^2\); the two independent sign loops allow both square roots to tend to \(+c\). There is also a suitable root in the exceptional quadratic case. By reflecting \(\mu\), it suffices to consider \(q_+=h^2\). Set \(B=R(1)-c=R(-1)+c>c\), and normalize the polynomial square root by \(h(1)=B\). The degree-two factor in the split product vanishes at both endpoints, so \(h+R-c\mu=2B\) is the constant factor. It follows that
\[
 R(\mu)=B+c\mu-\frac{c^2}{4B}(1-\mu^2),\qquad
 h(\mu)=B+\frac{c^2}{4B}(1-\mu^2).
\]
The polynomial \(h\) stays positive on the real meridian, so it is the physical square root there. Completing the square gives the two roots \(\mu=-2B/c\pm1\) of \(R\), and at \(\mu_0=-2B/c+1\) we have \(h(\mu_0)=c\). Use the sign loop for the nonsquare \(q_-\) to make its root tend to \(+c\) also.

In either case choose a preimage \(t_0\) of the selected \(\mu_0\). Since \(R>0\) on \([-1,1]\), \(t_0\ne\pm1\) and \(\sigma(t_0)\ne0\). Join the real base parameter to a point close to \(t_0\), inserting the indicated sign loops before the joining path. On this determination \((\xi,\eta)\to(1,0)\). If \(R(\mu(t))\) vanishes to order \(s\ge1\) at \(t_0\), then the identity for \(\rho^2\) shows that \(\xi-1\) vanishes to order exactly \(2s\), since the factors \(\xi+1\) and \(1-\eta^2\) are nonzero there. A sufficiently small positive loop around \(t_0\) therefore has winding number \(2s\) about the radial argument \(1\), stays away from \(-1\), and returns both focal roots unchanged. The loop itself, and all joining paths, remain separated from the removed parameter points. No convergence at the singular endpoint of the physical sum is required.

## Subtracting the two zero traces

The original physical trace vanishes on a real meridian arc, so its germ vanishes by the holomorphic identity theorem in \(t\). Continue to the small loop from the preceding section; both its initial and returned germs are zero. But their difference is \(2\pi i(2s)L(X(t))\), by the radial Wronskian monodromy and normal convergence. Thus the entire companion vanishes on an open complex meridian neighborhood. As an entire function composed with the Laurent meridian map, \(L(X(t))\) then vanishes on all \(\mathbb C^\times\). In particular it vanishes on the whole real meridian, and rotational symmetry of (1) gives vanishing on the whole polynomial wall. This contradicts the [no-entire-nodal-field theorem for positive nonconstant polynomial radii](polynomial-radius-entire-fields.md). This argument uses the physical axial scattering coefficients and an accessible complex loop particular to the polynomial wall. It is a paper proof for the stated wall class.

## Arbitrary axial displacement for a polynomial radius

Let the comparison have radial origin \(z_0e_z\) for any real \(z_0\), and retain the common axis. Let \(R\) be any positive nonconstant real polynomial. The result holds for every plane-wave direction, with no nesting requirement and with contact or crossing allowed. Use the [azimuthal average and nonzero physical coefficients](spheroid-polynomial-incidence.md#azimuthal-averaging-and-the-actual-prolate-or-oblate-coefficients). A real ray \(z_0e_z+r\omega\) off the axis stays away from the focal segment and lies in the polynomial exterior for \(r>R(\omega\cdot e_z)\). Equal averaged fields at infinity propagate down such rays and give a zero germ on a real meridian wall patch.

Put \(\rho^2=R^2(1-\mu^2)\), \(z=z_0+\mu R\), and \(q_\pm=R^2+2(z_0\mp c)\mu R+(z_0\mp c)^2\). The [compact normalized meridian argument](algebraic-meridian-monodromy.md) uses the meromorphic focal roots \(r_\pm^2=q_\pm\) on the connected curve selected by the physical germ. Its radial coordinate \(\xi=(r_++r_-)/(2c)\) is nonconstant. Indeed, a constant real value \(b_*>1\) on the real patch would give the polynomial identity
\[
 \frac{R(\mu)^2(1-\mu^2)}{c^2(b_*^2-1)}+
 \frac{(z_0+\mu R(\mu))^2}{c^2b_*^2}=1.
\]
Its term of degree \(2\deg R+2\) has nonzero coefficient, because the two denominators are different. The terms involving the displacement have strictly smaller degree. This contradicts the identity on a real open interval.

The nonconstant meromorphic \(\xi\) takes the value \(1\) somewhere on the compact curve. A small loop about that point gives positive radial winding, with the angular variable and both focal roots returning to their original values on the normalized curve. The loop may surround a pole of the angular variable, since the angular modes are entire and the fixed loop itself stays in a bounded angular set. Normal convergence along the loop and its access path gives the nonzero entire logarithmic companion from (1) as the difference of the two zero germs, up to a common nonzero scalar. This companion vanishes on the displaced polynomial wall by the identity theorem. The [polynomial-radius nodal theorem](polynomial-radius-entire-fields.md), applied after translating the radial origin, gives the contradiction. The compact-curve argument covers focal-center displacements as well as either ordering of the two walls.
