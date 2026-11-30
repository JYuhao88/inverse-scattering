# Which wall tests can detect a failed shell match?

Fix one strictly nested smooth pair, a positive wavenumber and an entire incident Helmholtz field \(I\). Write \(T\) for the finite-dimensional **complex** space of outer Neumann traces of the Dirichlet shell modes under consideration. For the axial problem, take the modes and the standing incidence of the same parity. On \(\Gamma=\partial D_o\) write \(Vt=(S_ot)|_\Gamma\) for the free outgoing single layer, and \(\Pi_T\) for the \(L^2(\Gamma)\) projection. All densities in \(T\) are smooth. The inner product in this note is \((f,g)=\int\overline f g\).

**The projected system \(\Pi_T Vt=\Pi_T I|_\Gamma\), \(t\in T\), is always solvable.** This holds for every finite multiplicity, including at simultaneous Dirichlet resonance of both solid obstacles. Testing against all the shell traces on the wall therefore produces a candidate for *every* entire incidence. The remaining interior equations, or a failed full boundary value at a point of either wall, can exclude that candidate. [Exact interior matching criterion](resonant-incidence-test.md)

## The candidate and its nonradiating freedom

Put \(A=\Pi_T V|_T\), and
\[
 Pq(\omega)=\int_\Gamma e^{-ik\omega\cdot y}q(y)\,dS_y,\qquad
 N=\{q\in T:Pq=0\}.
\]
The Hermitian imaginary part of the boundary operator is
\[
 (V-V^*)/(2i)=\frac{k}{16\pi^2}P^*P.
\]
Indeed its kernel is \(\sin(k|x-y|)/(4\pi|x-y|)\), including its continuous diagonal value. Integrating \(e^{ik\omega\cdot(x-y)}\) over \(S^2\) gives \(4\pi\sin(k|x-y|)/(k|x-y|)\). In particular \(\operatorname{Im}(q,Aq)=k\|Pq\|^2/(16\pi^2)\) for \(q\in T\).

If \(Pq=0\), the outgoing layer has zero far field and vanishes in the connected exterior by Rellich. Continuity gives \(Vq=0\), and the imaginary-part identity gives \(V^*q=0\). Conversely, if \(Aq=0\) or \(A^*q=0\), the imaginary quadratic form vanishes, so \(Pq=0\). Hence
\[
 \ker A=\ker A^*=N,\qquad \operatorname{ran} A=N^\perp\ \text{within }T .
\]
The finite-dimensional kernel and range deductions, including the unique orthogonal solution, are checked in [CompressedTrace.lean](../InverseScattering/CompressedTrace.lean). For \(q\in N\) the interior layer \(v=S_oq\) has zero boundary values and outward normal derivative \(q\) by the single-layer jump. Applying Green's second identity in \(D_o\) to \(\overline v\) and \(I\) gives \(\int_\Gamma\overline q I=0\). Thus \(\Pi_T I|_\Gamma\in N^\perp\), proving solvability. There is one solution \(t_*\) orthogonal to \(N\), and all projected solutions are \(t_*+N\). [Colton–Kress, single-layer representation, jump and exterior uniqueness](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

On \(N^\perp\ne\{0\}\), let \(\sigma\) be the smallest singular value of \(P|_{N^\perp}\). Put \(\beta=k\sigma^2/(16\pi^2)>0\). Cauchy–Schwarz applied to the imaginary quadratic form gives \(\|At\|\ge\beta\|t\|\) there. This bounds the inverse used to find \(t_*\). It supplies a numerical error bound if a certified lower bound for \(\sigma\) is available.

## How many additional samples suffice?

Let \(n=\dim_\mathbb C N\), and choose any open ball \(B\Subset D_o\), with \(D_o\) connected. The full physical match is equivalent to
\[
 (I-S_o t_*)|_B\ \in\ \{S_o q|_B:q\in N\}.
\]
Here the interior layer is injective on \(N\): a zero germ vanishes throughout \(D_o\) by continuation; its zero wall value gives exterior vanishing by outgoing Dirichlet uniqueness, and the jump then gives zero density. For any basis \(q_1,\ldots,q_n\) of \(N\), a failure is therefore witnessed by a nonzero augmented determinant at exactly \(n+1\) points of \(B\), or by \(n+1\) regular spherical expansion coefficient rows there. These sites can depend on the candidate and incidence. One may equivalently compute the interior Gram matrix of the \(n\) basis fields and their residual in \(L^2(B)\). Analyticity promotes equality almost everywhere on \(B\) to interior equality. [Finite sample theorem in Lean](../InverseScattering/InteriorSamples.lean)

Already a nonzero full wall residual \(I|_\Gamma-Vt_*\) excludes a match, since the density corrections in \(N\) have zero wall value. If the full wall residual is zero, the interior residual is a Dirichlet eigenfunction or zero in the solid \(D_o\). One only needs to decide its membership in \(S_oN\).

In particular \(N=0\) when either solid domain is nonresonant, by the [two-wall layer identity](resonant-incidence-test.md#what-the-outgoing-layer-coefficients-detect). The projected system then gives exactly one candidate, irrespective of the shell multiplicity. A **single interior value** differing from the incident field disproves matching for this candidate. A single agreeing value leaves the test undecided. This conclusion also holds at solid resonance whenever \(P\) is injective on \(T\).

For a real standing incidence write \(t=p+iq\) with \(p,q\) real in the real trace space, so \(T\) is its complexification. Every projected candidate already satisfies
\[
 -\int_\Gamma Iq=\operatorname{Im}(t,At)=\frac{k}{16\pi^2}\|Pt\|^2 .
\]
For an actual match the right side is \(k\|A_o^\infty\|^2\), where the physical scattered far field is \(A_o^\infty=-Pt/(4\pi)\). It is strictly positive for the standing incidence of either parity: a zero far field would leave the standing wave alone with zero values on the entire wall, which a nonempty bounded domain cannot have for either \(\sin(kz)\) or \(\cos(kz)\). Its overlap with the imaginary shell trace has prescribed sign and magnitude. If \(\Pi_T I=0\), all projected candidates are nonradiating, so the strictly positive physical identity excludes a match. For a plane wave this orthogonality amounts to the vanishing of every \(Pq(d)\) for \(q\in T\); for a standing wave take the corresponding weighted combination at \(d\) and \(-d\). More generally Cauchy–Schwarz gives \(\|q\|_{L^2(\Gamma)}\ge k\|A_o^\infty\|^2/\|I\|_{L^2(\Gamma)}\) at a match. For a given pair these are testable constraints. They do not settle an arbitrary doubly resonant shell.

## One point on either wall detects every failed match

There is a stronger test using the two **full** boundary residuals. It works even if both solid domains resonate. For a shell mode \(v\), denote its Neumann traces by \(o_v\) and \(i_v\), with both normals pointing **out of the shell**. The shell mode with a given outer trace in \(T\) is unique by Cauchy uniqueness. Use \(V_{ab}\) for the boundary value at wall \(a\) of the outgoing single layer from wall \(b\). Let \(v_*\) have outer trace \(t_*\) from the compressed solve. Evaluate
\[
 r_o=I|_{\Gamma_o}-V_{oo}o_{v_*},\qquad
 r_i=I|_{\Gamma_i}+V_{ii}i_{v_*}.
\]
Then
\[
 \boxed{\quad\text{physical match for }I
       \quad\Longleftrightarrow\quad r_o=0\text{ on }\Gamma_o
                        \text{ and }r_i=0\text{ on }\Gamma_i.\quad}
\]
Consequently every failed match has at least one point on the union of the walls where the computed residual is nonzero. The selected point may depend on both obstacles, the frequency and the incident field. This includes all finite multiplicities in both axial parity sectors.

**Independence of the projected representative.** Zero extension gives \(\widetilde v=S_o o_v+S_i i_v\) and \(P_o o_v=-P_i i_v\). If \(o_v\in N\), both layer far fields vanish. Each layer vanishes in the exterior of its own wall by Rellich, so both diagonal boundary traces vanish by continuity. Thus both full residuals agree for every member of the projected affine family.

**Necessity.** If the obstacles match, restrict the physical inner total field to the shell. Its outer normal derivative is the physical exterior derivative on the outer wall, while its inner normal derivative is the negative of the physical exterior derivative on the inner wall. The physical single-layer formula for each obstacle gives exactly \(r_o=r_i=0\) for this mode. It solves the projected equations, so the same holds at \(v_*\).

**Sufficiency.** Given zero residuals, the two outgoing scattered fields \(-S_o o_{v_*}\) and \(+S_i i_{v_*}\) give zero Dirichlet traces when added to \(I\) on their respective walls. By direct exterior uniqueness they are the physical scattered fields. Outside \(\overline D_o\) their difference vanishes by the zero-extension identity for \(v_*\). Their complete far fields therefore agree. This proof uses no invertibility of either solid's Dirichlet problem. [Source and jump identities](resonant-incidence-test.md#what-the-outgoing-layer-coefficients-detect)

[TwoWallResidual.lean](../InverseScattering/TwoWallResidual.lean) derives the physical implication for two plane-wave trial fields of a common known amplitude using Rellich and boundary continuity. It separately proves a point witness shared by every projected solution once the kernel inclusions are given. The zero extensions and layer identities above establish the physical inputs on paper.

There is also an interior interpretation. If both residuals vanish then \(f=I-S_o o_{v_*}\) vanishes on both walls. If it is nonzero in \(D_o\), its restriction is a shell mode, and the zero extension from the solid \(D_o\) identifies \(f=S_o(\partial_\nu f)\) there with a nonradiating outer trace. Adding this trace corrects the trial mode to the exact layer solution. This explains how the two-wall test handles the freedom \(N\).

Projecting *both* equations on their respective shell traces gives no further independent equations. In any real modal basis and hence on its complexification,
\[
 \int_{\Gamma_o}\overline{o_u}V_{oo}o_v
  =-\int_{\Gamma_o}\overline{o_u}V_{oi}i_v
  =-\int_{\Gamma_i}i_v V_{io}\overline{o_u}
  =\int_{\Gamma_i}\overline{i_u} V_{ii}i_v .
\]
Here the first and third steps use the zero boundary values of the extensions of \(v\) and \(\overline u\), and the layer kernel is symmetric under transposition. Green's identity for \(I\) on the shell yields \(\int_{\Gamma_o}\overline{o_u}I=-\int_{\Gamma_i}\overline{i_u}I\). Thus the tested (bilinear-form) matrices and right-hand sides in common modal coordinates coincide. Matrices of the corresponding orthogonal projections in nonorthonormal trace bases can differ by their Gram factors. The full residual at a wall point is what supplies information beyond these equations.

## Example at simultaneous solid resonance

Take concentric spheres of radii \(\pi/k\) and \(2\pi/k\). The radial field \(J(x)=j_0(k|x|)=\sin(k|x|)/(k|x|)\) vanishes on both walls. Its shell eigenvalue \(k^2\) is simple: \(J\) has fixed strict sign on the connected open shell, hence spans its Dirichlet ground eigenspace. The outer derivative is a nonzero constant. This trace has \(P_o o=0\) since \(j_0(2\pi)=0\), so \(T=N\) and the orthogonal projected candidate is zero.

For the unit axial plane wave every projected equation holds, but the full residual at either equator is \(1\). The two balls are distinguished there. With the radial Herglotz incidence \(J\) the same projected candidate has zero residual on both walls and the physical scattered fields are both zero. The physical outer normal trace in that case is \(k j_0'(2\pi)\ne0\), exactly the invisible correction missed by projection. This explicit shell tests the simultaneous solid resonance case. Its shell eigenspace is simple and it supplies no example of a doubly resonant parity pair.

## A boundary-only objective for a doubly resonant pair

The two-wall criterion also yields a single nonnegative number for a fixed pair and frequency. This version avoids singular self-interaction quadrature. On \(\mathcal H=L^2(\Gamma_o)\oplus L^2(\Gamma_i)\) put \(b=(I|_{\Gamma_o},I|_{\Gamma_i})\) and
\[
 Xv=(-S_i i_v|_{\Gamma_o},\, S_o o_v|_{\Gamma_i}).
\]
The corresponding diagonal expressions are \(Xv=(V_{oo}o_v,-V_{ii}i_v)\). If \(Xv=0\), the first wall gives zero exterior Dirichlet data for the outgoing outer layer, hence \(P_o o_v=0\). Conversely a nonradiating mode has \(Xv=0\) on both walls. Thus the nullspace consists precisely of the earlier \(N\) under the outer trace identification.

For any exact basis of the complex shell eigenspace, form its columns \(X_j=Xv_j\), the Gram matrix \(H_{ij}=(X_i,X_j)_{\mathcal H}\) and vector \(z_i=(X_i,b)_{\mathcal H}\). Then the exact squared residual is
\[
 J(I)=\min_v\|b-Xv\|_{\mathcal H}^2
      =\|b\|_{\mathcal H}^2-z^*H^\dagger z .
\]
Here \(H^\dagger\) is the Moore–Penrose inverse. Indeed the normal equations \(Hc=z\) always have a solution because \(\ker H=\ker X\) is orthogonal to \(z\). Substitution of any minimizing coefficient vector gives the formula. All fields on the walls are continuous, so a zero surface norm is pointwise zero. The two candidate exterior solutions used above now give \(J(I)=0\) exactly for a physical match. For the unit plane wave \(\|b\|^2=|\Gamma_o|+|\Gamma_i|\).

For shared equatorial mirror symmetry and axial incidence, the even and odd wall functions are orthogonal on both surfaces. The same holds for the images of the respective shell sectors. Thus \(J(e^{ikz})=J_+(\cos(kz))+J_-(\sin(kz))\), with both terms nonnegative. This supplies a fixed-pair objective even when both parity multiplicities are at least two and both solids resonate. Computing the kernel rank, eigenspaces and integrals with enough accuracy to prove positivity remains a separate certification task for each geometry.

## A size test using only separated layers

Suppose \(N^\perp\ne\{0\}\) and use the positive lower singular bound \(\beta\) above. For a test site \(x\in\Gamma_i\) set
\[
 L_x=\left(\int_{\Gamma_o}\frac{dS_y}{16\pi^2|x-y|^2}\right)^{1/2}.
\]
Since \(r_i(x)=I(x)-S_o t_*(x)\), Cauchy–Schwarz and the unique projected representative give
\[
 |r_i(x)|\ \ge\ |I(x)|-\frac{L_x}{\beta}
                \|\Pi_T I|_{\Gamma_o}\|_{L^2(\Gamma_o)} .
\]
A strictly positive right-hand side excludes a match even if the solid obstacles both resonate. For the unit plane wave \(|I(x)|=1\); for a single standing sector use its actual incident value. One can replace \(L_x\) by the upper bound \(\sqrt{|\Gamma_o|}/(4\pi\,\operatorname{dist}(x,\Gamma_o))\). Under \(N^\perp=\{0\}\), the canonical candidate is zero and a nonzero incident trace already supplies a wall witness. The estimate needs an exact or certified lower singular bound on the radiating subspace. Plain discretized singular values do not certify it.

The same estimate gives an a posteriori check of an approximate solve. For \(\widehat t\in T\), let \(\delta=\|A\widehat t-\Pi_T I|_{\Gamma_o}\|\). Its projection onto \(N^\perp\) differs from \(t_*\) by at most \(\delta/\beta\). Its component in \(N\) has zero inner-wall field by the two-wall identity. Thus
\[
 |I(x)-S_o\widehat t(x)|> L_x\delta/\beta
 \quad\Longrightarrow\quad\text{the obstacles do not match for }I .
\]
All norms and evaluations in this inequality are for the exact shell space. Applying it to a numerical mesh also requires enclosures for the eigenspace and integration errors. The norm and strict-test implications are checked in [CompressedTrace.lean](../InverseScattering/CompressedTrace.lean).

## Fixed sites for an analytic pair

Both full residuals can be evaluated with **separated kernels**: on the outer wall \(r_o=I+S_i i_{v_*}\); on the inner wall \(r_i=I-S_o o_{v_*}\). Each expression is analytic in the spatial variable on an ambient neighborhood of its test wall. Assume now that the two walls are compact, connected and real analytic. A residual that fails somewhere on a wall then fails on a dense open subset of that wall, whose complement has surface measure zero.

For one fixed incident direction, one generic point on each wall suffices simultaneously for every positive shell eigenfrequency of the pair. Indeed at each nonmatching eigenfrequency at least one of the two wall residuals is nonzero as a function. In \(X=\Gamma_o\times\Gamma_i\), the set of pairs where both vanish is a proper analytic subset, closed, nowhere dense and null for product surface measure. The positive shell spectrum is countable. Taking the union of those exceptional sets gives the result. The same selection works for both prescribed axial standing incidences by taking their finite union. At frequencies outside the shell spectrum, the existence of a nonzero matching shell mode is already impossible. This is a statement about a fixed pair of obstacles.

For varying plane-wave direction one can still fix **three** pairs of wall points for that obstacle pair, simultaneously for all directions and positive shell eigenfrequencies. Take the full shell eigenspace for each \(k\). In a fixed modal basis the projected matrix is independent of \(d\); selecting its inverse on the orthogonal complement of its kernel makes the coefficients of \(v_*(d)\) real analytic in \(d\). Indeed the right-hand side consists of integrals of \(e^{ikd\cdot y}\) on a fixed compact wall, which even extend holomorphically in the components of \(d\). The separated residual formulas therefore give joint real analyticity in \(d\) and the wall points. For each fixed \(k\), these functions are globally subanalytic on the compact analytic parameter manifolds, by using finitely many charts restricted to smaller compact boxes.

Let \(C_k\subset S^2\) be the directions for which a full residual fails somewhere. This is definable by projection. For \(d\in C_k\) the common zero set \(Z_d\subset X\) has dimension at most three because \(X\) is a connected four-dimensional analytic manifold. Consequently
\[
 \dim\{(d,s_1,s_2,s_3): d\in C_k,\ (s_1,s_2,s_3)\in Z_d^3\}
 \le 2+3\cdot3=11<\dim X^3=12 .
\]
The projection to \(X^3\) and its closure have dimension at most eleven. Its closure is nowhere dense and null in the product surface measure. Taking the countable union over positive shell eigenfrequencies gives a full-measure dense residual set of triples detecting all failed matches. This dimension argument gives existence; the specific sites and the residual values depend on the two geometries. It still requires the shell spectrum and the projected solve. [Coste, *An Introduction to O-minimal Geometry*, Theorems 3.18 and 3.22](https://arxiv.org/abs/2611.32426)
