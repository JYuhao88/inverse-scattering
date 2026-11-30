# A constrained spectral count from known interior values

Fix a smooth sound-soft inner obstacle, a positive wavenumber \(k\), and one incident plane wave. Let \(G\) be a bounded connected smooth comparison layer outside the inner obstacle. Suppose a proposed matching outer wall would lie strictly inside the outer boundary of \(G\). By Rellich and continuation the physical inner total field vanishes on that proposed wall. The real shell fields are therefore Dirichlet modes at \(\lambda=k^2\). With a common axis and mirror at axial incidence use the four real standing quadratures, or the two in either parity sector. [Physical shell matching](shell-matching.md) · [Standing quadratures](nodal-count.md#axial-incidence-with-a-common-mirror-plane)

Let \(K\) be a nonempty prescribed smooth open carrier with \(\overline K\subset G\), known to be strictly inside the shell of every candidate under consideration. It may have several components. Assume \(Y=G\setminus\overline K\) is connected. On \(K\) fix an \(m\)-dimensional real space \(S\) of observed linear combinations of the physical mode values. In the shell case these combinations are independent on every open patch, by unique continuation. The calculation also applies to the component-wise modes below. Write
\[
 Q_A(f,g)=\int_A(\nabla f\cdot\nabla g-\lambda fg)\,dx,\qquad
 V_K=\{u\in H^1_0(G):u|_K\in S\}.
\]
Use \(\operatorname{ind}_-\) for the maximal dimension of a subspace where a real form is negative definite. If a match exists, then
\[
 \boxed{\quad m\ \le\ \operatorname{ind}_-(Q_G|_{V_K})
       = r_Y+\operatorname{rank} L+\operatorname{ind}_-\mathcal C
       \ \le\ N_G^{<}(\lambda).\quad}                                      \tag{1}
\]
Here \(r_Y=N_Y^{<}(\lambda)\) counts strict lower Dirichlet modes on \(Y\). The other terms in the middle expression are the finite-dimensional computations described below. This extends the [coercive prescribed-ball test](forced-ball-radius-test.md) to resonant complements and to complements with strictly lower modes. It uses actual physical field values in the carrier, with no continuation of the wall to complex coordinates.

## Computing the compatible response

Let \(E_0\) be the Dirichlet \(\lambda\)-eigenspace of \(Y\). Define \(L:S\to E_0^*\) by
\[
             (Lw)(e)=\int_{\partial K}w\,\partial_{\nu_Y}e\,dS .
\]
For \(w\in S_0=\ker L\), solve the bounded Dirichlet Helmholtz problem on \(Y\) with value \(w\) on \(\partial K\) and zero on \(\partial G\). Write the solution as \(z_w\). The equation is solvable exactly on this compatible subspace. In fact any smooth lifting \(\ell_w\) of the boundary data satisfies \(Q_Y(e,\ell_w)=(Lw)(e)\), by Green's identity, and the shifted Dirichlet form is invertible on the spectral complement of \(E_0\) in its form domain. Lifts can be selected linearly, and \(z_w\) is unique modulo \(E_0\).

The real symmetric form
\[
               \mathcal C(w,v)=Q_K(w,v)+Q_Y(z_w,z_v),
                \qquad w,v\in S_0
\]
is independent of that choice. Adding an element of \(E_0\) to a lift has no effect because \(Q_Y(z_w,e)=0\) for \(e\in H^1_0(Y)\), and \(E_0\) is in the radical of the Dirichlet form. All quantities in (1) use bounded-domain eigenvalues, boundary pairings, and the compatible Dirichlet solves.

## Strict necessity at a physical match

Let \(\widetilde w\) be the zero extension to \(G\) of the candidate shell mode corresponding to \(w\). It is linear in \(w\) and satisfies \(Q_G(\widetilde w,\widetilde w)=0\). For \(w\in S_0\), put \(q_w=\widetilde w|_Y-z_w\in H^1_0(Y)\). The boundary values coincide and the cross term vanishes by the equation for the lift. Thus
\[
                    0=\mathcal C(w,w)+Q_Y(q_w,q_w).
\]
Project \(q_w\) onto the strictly lower Dirichlet modes of \(Y\). On the kernel of this linear projection, \(Q_Y(q_w,q_w)\ge0\). If it is zero, the spectral expansion places \(q_w\) in \(E_0\). In that case \(\widetilde w|_Y=z_w+q_w\) solves Helmholtz on all of \(Y\). It vanishes on the open collar between the proposed outer wall and the comparison wall. Connectedness of \(Y\) and unique continuation make it zero on all of \(Y\). Since each carrier piece is strictly inside the shell, \(Y\) contains a nonempty open shell neighborhood beside it. The corresponding physical combination is nonzero on every such open neighborhood unless its coefficient vector is zero. This rules out equality for \(w\ne0\).

Consequently \(\mathcal C\) is negative definite on the kernel of the low-mode projection, whose dimension is at least \(m-\operatorname{rank}L-r_Y\). This proves the first inequality in (1) once the index is identified. Equivalently, a trial subspace of \(S_0\) of dimension exceeding \(r_Y\) on which \(\mathcal C\) is nonnegative excludes all such enclosing matches. For instance, with four observed modes, one strictly lower complementary mode and one independent compatibility condition, two nonnegative response directions already suffice. At \(r_Y=0=L\), the entire response has to be negative definite, as in the coercive result. [Response and dimension step in Lean](../InverseScattering/CarrierSpectralTest.lean)

## Why the index is exact and how to add constraints

Restriction maps \(V_K\) onto \(S\). A lift supported inside \(G\) exists since the prescribed functions are smooth on a neighborhood of \(\overline K\). The kernel of restriction is the zero extension of \(H^1_0(Y)\), by the smooth carrier trace condition. On the strict lower and higher spectral subspaces of this kernel the shifted form is nondegenerate, with bounded inverse on their form duals. Subtract their form-orthogonal projections from arbitrary lifts. This splits off the negative index \(r_Y\), leaving a finite-dimensional quadratic form that contains \(E_0\) and has quotient \(S\).

In that finite-dimensional form the pairing of \(E_0\) with lifts of \(S\) is \(L\), of rank \(\ell\). Choose dual bases \(e_j\) of a rank-\(\ell\) part of \(E_0\) and \(v_j\) lifting \(\ell\) independent noncompatible values. Replace each \(v_j\) by \(v_j-\frac12\sum_i e_i Q_G(v_i,v_j)\). The \(2\ell\)-dimensional block then has zero diagonal blocks and off-diagonal identity matrices, and contributes exactly \(\ell\) negative directions. The unused kernel vectors in \(E_0\) are in the radical of the full remaining form. After removing this block and the radical, the remaining classes correspond to \(S_0\). They have the form \(\mathcal C\) since their lifts solve the complementary weak problem. This gives the middle equality in (1). Finally \(V_K\subset H^1_0(G)\) gives the last inequality. [Related resonant form splitting at a wall](interface-spectral-budget.md#projection-proof-and-exact-remainder)

One can enlarge the carrier by imposing known values on more pieces, with the **same** coefficient vector on all pieces that come from one physical field combination. Restriction of the larger trace space to any nonempty open piece is injective by independence there. The constrained domain can only shrink, so its combined budget \(r_Y+\operatorname{rank} L+\operatorname{ind}_-\mathcal C\) cannot increase. The individual terms need not be monotone. This also explains why treating different pieces as independent degrees of freedom can lose a constraint. The bound is exact for the chosen constrained quadratic form. It still does not identify which carrier to choose for an arbitrary pair.

## Carriers available from the scattering data

Under strict enclosure the shell contains an open collar of the inner wall. A component of the joint nonzero set of the physical quadratures that accumulates at the inner wall must intersect that collar. It cannot cross any matching outer wall because every quadrature vanishes there. It therefore lies wholly in the shell, so compact balls or other smooth pieces therein are eligible carriers. If one such component is unbounded, matching is already impossible. For finitely many disjoint bounded forced components use the zero-extended weak modes on each separately, giving four independent coefficients per component in the axial mirror setting. Put a carrier piece strictly inside each chosen component. The mode restrictions there are independent and every nonzero extended combination is nonzero on an open patch of \(Y\) beside one of its selected pieces. This verifies the strictness premise above. The component-wise \(H^1_0\) and eigenfunction properties follow by field-value truncation. [Joint components and independent modes](nodal-count.md#axial-incidence-with-a-common-mirror-plane)

A rotation- and mirror-invariant carrier and comparison layer permit the entire calculation in either axisymmetric mirror sector, using its own complementary spectrum. A sector lift is an ordinary weak Helmholtz solution because arbitrary tests can be averaged over rotations and projected to the specified parity. The result is a test using a prescribed comparison layer and observed carrier data. It leaves open whether a violating carrier exists for every putative match.

[Finite-dimensional carrier index bounds in Lean](../InverseScattering/CarrierSpectralTest.lean)
