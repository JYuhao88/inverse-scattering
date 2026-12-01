# Polynomial confocal-height perturbations of a triaxial ellipsoid

Let \(D_b\) be a triaxial ellipsoid centered at zero, with chart
\[
 X(r,\omega)=\bigl(\sqrt{r^2+\beta_1}\omega_1,\sqrt{r^2+\beta_2}\omega_2,r\omega_3\bigr),
 \qquad \beta_1>\beta_2>0,\quad r_b>0 .
\]
Take a real spherical polynomial \(p\), and let \(D_\varepsilon\) have wall \(r=r_b+\varepsilon p(\omega)\). The filled focal disk \(K\) is inside every such solid for sufficiently small \(|\varepsilon|\). For any fixed \(0<k_-\le k_+<\infty\), each sufficiently small \(D_\varepsilon\) is determined among bounded smooth obstacles with connected exterior by the full complex far field of one plane wave, at any \(k\in[k_-,k_+]\) and any real unit direction. In particular \(p=\omega_1^2\omega_2^2\) gives nonquadric examples for every sufficiently small nonzero \(\varepsilon\). Coordinate reflections would force an ellipsoid representing this wall to be centered and principal-axis diagonal. All three axis intercepts are unchanged, so it would have to equal \(D_b\), although the height changes where \(p\ne0\). The walls converge in \(C^2\), so they remain strictly convex for small \(\varepsilon\).

The proof uses exact confocal separation for the quadratic reference, including its focal-disk and moving-meridian results. The perturbation argument below uses a polynomial in the *confocal* wall parametrization. It does not treat the same polynomial inserted in an affine-radial graph, since conversion to confocal coordinates can introduce angular denominators.

## Weighted norms for the separated operator

Use the angular operators \(T_k,H_k\) formed with \(A=\operatorname{diag}(-\beta_1,-\beta_2,0)\) in the reference chart. On \(r>0\) a nonvanishing scalar multiple of the physical Helmholtz operator is
\[
 \mathcal P_k
 = D(r)\partial_r^2+\tfrac12D'(r)\partial_r
      +k^2r^4-4r^2T_k+4H_k,\qquad
 D(r)=(r^2+\beta_1)(r^2+\beta_2).
 \tag{1}
\]
The two angular operators are sums of constant multiples of squares of the three rotation derivatives and multiplication by polynomials of degree at most two. For the second-order part of \(H_k\), this uses the identity
\(\operatorname{div}(B\nabla)=\sum_i a_i L_i^2\), where \(L_i=(e_i\times\omega)\cdot\nabla_{S^2}\). The angular operators have a real orthonormal joint basis. Label its blocks \(P^{\rm j}_\ell\) by pairing the ordered \(T_k\) eigenvalues with the round levels \(\ell(\ell+1)/4\), with multiplicity. Each joint block reduces both operators even when a repeated joint eigenvalue has more than one degree label. Write \(\Pi_j\) for the ordinary round projections. [Confocal operator identities](triaxial-confocal-input-audit.md) · [Basis labels and angular evaluation](triaxial-complex-modes.md)

For every \(j,\ell\) there are constants independent of the block sizes and uniform in the frequency band such that
\[
 \|\Pi_j P^{\rm j}_\ell\|_{2\to2}\le
 C B^{|j-\ell|}/|j-\ell|!.
 \tag{2}
\]
For the low and high round-degree tails the projected eigen-equation is a Sylvester equation, whose inverse costs the reciprocal of the spectral gap. Beyond a fixed degree difference, that gap is at least \(|j-\ell|^2/8\). Multiplication by the potential moves the round degree by at most two. Iteration gives (2) in operator norm on the whole joint block. [Block estimates and proof](confocal-angular-weight-equivalence.md#block-estimates-and-transfer)

Fix a finite radial interval \(I\). For \(\tau\ge0\), give \(L^2_\tau(I\times S^2)\) the norm \(\sum_j e^{2\tau j}\|\Pi_j v\|_2^2\) under the square root. Give \(H^2_\tau\) the norm whose square is
\[
 \sum_{a=0}^2\sum_{j\ge0} e^{2\tau j}(1+j)^{2(2-a)}
                   \|\partial_r^a\Pi_j v\|_2^2 .
 \tag{3}
\]
The unweighted versions are equivalent to the cylinder \(L^2,H^2\) norms. The joint-block versions of both weighted norms are equivalent to their round versions. Indeed, the block change of basis after weighting each fixed radial derivative has norm majorant
\[
 C\,e^{\tau|j-\ell|}(1+|j-\ell|)^2
                     B^{|j-\ell|}/|j-\ell|! .
\]
Its row and column sums are uniformly bounded. Apply the resulting Schur bound to the block vectors, and use the adjoint overlaps for the reverse estimate. The weights commute with radial derivatives. The constants may depend on \(\tau\) but are uniform for \(k\in[k_-,k_+]\). Every fixed polynomial multiplier is bounded on \(L^2_\tau\), since its matrix in round degrees has finite bandwidth. Each rotation preserves round degree and has size \(O(1+j)\) on degree \(j\), so any combination of at most two rotations and radial derivatives maps \(H^2_\tau\) to \(L^2_\tau\).

## Outgoing inversion after flattening

Choose \(I=[r_b,R]\) with room for fixed subcollars. On the physical exterior of \(D_b\), let \(G_k\) solve (1) with homogeneous Dirichlet trace, outgoing condition, and forcing on \(I\times S^2\), extended by zero for \(r>R\). Here one divides the forcing by the positive physical prefactor in (1) on \(I\) before using the usual exterior resolvent. Restrict the result to \(I\). At fixed positive energies this map is bounded \(L^2\to H^2\), uniformly on the frequency band, by boundedness of the cutoff outgoing Dirichlet resolvent and interior and Dirichlet boundary estimates. The artificial surface \(r=R\) is an interior regularity surface for the extended problem, with an \(L^2\) source on both sides. This construction encodes the exact outgoing exterior Dirichlet-to-Neumann condition there. [Outgoing obstacle resolvent, Dyatlov–Zworski §§4.1–4.2](https://math.mit.edu/~dyatlov/res/res_final.pdf)

The map \(G_k\) commutes with each joint-block projection. Projecting the real solution gives the forced separated radial equation and the homogeneous inner wall condition. The usual outgoing expansion on real large confocal slices gives the outgoing condition for each reconstructed fixed mode. Uniqueness of the physical outgoing Dirichlet equation then identifies the projected resolvent with the resolvent of the projected forcing. This applies to a single vector in a repeated eigenspace as well. Apply the unweighted estimate block by block, multiply by \(e^{\tau\ell}\), and sum. With (2)–(3) this proves \(G_k:L^2_\tau\to H^2_\tau\) is bounded for every finite \(\tau\), uniformly on the band. No inverse of a separately prescribed boundary operator is needed.

Take a fixed smooth radial cutoff \(\chi\) equal to one near \(r_b\) and zero on an outer subcollar. Flatten the perturbed wall using
\[
 F_\varepsilon(r,\omega)=(r+\varepsilon\chi(r)p(\omega),\omega).
\]
It maps the reference exterior to the perturbed one and is the identity beyond the cutoff. Let \(\mathcal P_{\varepsilon,k}\) denote the pullback of the *premultiplied* operator (1). In chain-rule expressions its radial derivative becomes \(J^{-1}\partial_r\), where \(J=1+\varepsilon\chi'p\), and an angular rotation becomes
\[
 L_i-\frac{\varepsilon\chi L_i p}{J}\partial_r .
\]
The transformed polynomial radial coefficients are evaluated at \(r+\varepsilon\chi p\). Expanding all terms through order two gives only products of smooth radial functions, fixed spherical polynomial multipliers, and powers of \(J^{-1}\). Derivatives of \(J^{-1}\) have the same form. For each fixed \(\tau\) the multiplier norm of \(\varepsilon\chi'p\) is \(O_\tau(|\varepsilon|)\) uniformly in \(r\), so its inverse is a convergent multiplier series. It follows that
\[
 \|\mathcal P_{\varepsilon,k}-\mathcal P_k\|_{H^2_\tau\to L^2_\tau}
                         \le C_\tau|\varepsilon| .
 \tag{4}
\]
This proof uses angular polynomial degree and radial smoothness of the cutoff. It requires no analytic radial cutoff.

Let \(I_{k,d}(r,\omega)=e^{ikd\cdot X(r,\omega)}\). Choose another smooth radial cutoff \(\psi\) supported in the region where \(F_\varepsilon\) is the identity, equal to one near \(R\) and beyond it. Then \(f_{k,d}=-\mathcal P_k(\psi I_{k,d})\) is supported in a fixed subannulus. It belongs to every \(L^2_\tau\), uniformly for the compact frequencies and directions. In fact (1) annihilates \(I_{k,d}\), so the forcing is a radial commutator applied to the incident wave. The incident exponential on each real confocal slice has factorial round harmonic tails by its Taylor polynomials in \(\omega\), uniformly on compact radial intervals, and the same holds for its first radial derivative.

The equation
\[
 v_\varepsilon=G_k\bigl[f_{k,d}-
                 (\mathcal P_{\varepsilon,k}-\mathcal P_k)v_\varepsilon\bigr]
 \tag{5}
\]
has a unique solution in \(H^2_\tau\) for small \(|\varepsilon|\) depending on \(\tau\), by (4). Its difference from \(G_k f_{k,d}\) is \(O_\tau(|\varepsilon|)\) there. The solution equals the physical pulled-back total field minus \(\psi I_{k,d}\). Indeed, extend \(v_\varepsilon\) by the outgoing continuation of the unperturbed resolvent in (5) for \(r>R\), where the change of variables is the identity. Undo the flattening and add back \(\psi I_{k,d}\). The result satisfies physical Helmholtz and homogeneous Dirichlet, and differs from the plane wave by an outgoing field. The change of variables is the identity throughout the incident commutator region. Both the commutator source and the operator perturbation vanish near \(r=R\), so the pieces solve the same weak equation across that surface. Exterior uniqueness identifies the result. Thus the weighted estimate controls the actual field.

## Continuation to fixed shells and to the signed disk faces

Choose \(r_s\) in the unshifted outer region strictly between \(r_b\) and \(R\). The pulled-back total field agrees with the physical one there. One-dimensional \(H^2\) trace bounds applied to (3) give exponentially weighted \(L^2(S^2)\) bounds for its value and its first radial derivative at \(r_s\), with the same \(O_\tau(|\varepsilon|)\) bound on their differences from the reference data at the same \(k,d\). For a joint mode with degree label \(\ell\), continue these actual Cauchy data by the regular scalar ODE from (1). In the signed variable \(r\) its leading coefficient \(D(r)\) is nonzero even at zero.

On any fixed compact real signed interval containing \(r_s\), take a simply connected small complex rectangular neighborhood avoiding the roots of \(D\). The system for \((v,v_r/(1+\ell))\) has matrix norm \(O(1+\ell)\) there. Bounded path lengths give the same exponentially bounded radial continuation as in the reference proof. On every fixed bounded neighborhood of the real angular sphere in \(Q\), analytic angular evaluation has cost at most \(C A^\ell\), from the factorial angular estimate. Taking \(\tau\) larger than the sum of the radial and angular exponents plus a positive margin gives normal convergence of the modal sums on this product. It also gives normal convergence as \(\varepsilon\to0\), by applying the same bound to the difference of the Cauchy data and retaining \(2\ell+1\) labels per degree. Thus each prescribed finite shell away from the focal disk has a common complex neighborhood with physical holomorphic convergence. The signed cylinder through \(r=0\) also has this convergence. On real \(r>0\) the reconstructed total field agrees with the original one wherever the latter is physically exterior, by unique continuation from the unshifted region. It glues there to the physical solution for larger \(r\). [Radial and angular growth estimates](triaxial-complex-modes.md)

If \(k_j,d_j\) vary in the compact band and converge, the weighted estimates apply uniformly. The continued reference fields at \(k_j,d_j\) converge holomorphically on smaller fixed neighborhoods to the reference field at the limit parameters. For this assertion one can use the uniform bounds and normal-family compactness, identifying every limit on a real exterior open patch by direct scattering continuity and then using holomorphic identity. No continuous choice of joint eigenvectors as the frequency varies is needed. On the two open angular hemispheres at signed \(r=0\), the real chart is locally an analytic diffeomorphism across each corresponding face of \(K\). The signed convergence therefore gives convergence of the two separate physical face germs, including their Cauchy traces on compact interior disk patches. [Signed physical charts at the disk](triaxial-focal-disk.md#continuation-to-both-faces)

## Confinement and the limiting disk

For clarity, write \(U_j\) for the physical total field of \(D_{\varepsilon_j}\) and its above continuation. Suppose there is a sequence of distinct smooth comparisons \(C_j\) with equal data, \(\varepsilon_j\to0\), and \(k_j,d_j\) converging in the allowed band. The reference fields in the limit have the positive limiting frequency and direction. The two-sided squeeze of \(D_{\varepsilon_j}\) and the one-sided confinement theorem give \(C_j\subseteq D_{\varepsilon_j}\) for large \(j\), and touching is excluded for a distinct pair. The touching argument also covers a comparison with several boundary components and connected exterior. If the entire connected outer boundary is shared, any exterior point inside the outer solid would require an exterior path crossing that shared boundary, an impossibility. Otherwise connectedness of the outer wall supplies a transition from contact to positive gap, and the local touching proof applies at that transition. [One-sided confinement](convex-comparisons-near-triaxial.md#uniform-input-and-one-sided-volume-confinement) · [Touching obstacles](touching-nodal-boundaries.md)

On every compact real shell \(r\ge r_{\min}>0\), the exact pair
\[
 W=U/(r-r_b),\qquad W^\#=U^\#/(r-r_b)
\]
has common zero germs of complex dimension at most one. At the reference wall this is the reduced germ theorem. Away from it, repeat the same meridian intersections, restricting the radial disk to contain at most the base radial value among zeros of the common polar trace \(U_e(q,1)\). If this base value is not a polar zero, no such fiber can occur. If it is a polar zero, a putative common hypersurface gives an open family of entirely nodal meridians at that *one* radial value, including the argument through a pole. Their open real patch would extend by real analytic identity to a full confocal nodal slice, contrary to the radial energy theorem for a second wall. This extends the dimension bound to the whole compact real shell. [Reduced zeros, including poles and persistence](triaxial-reduced-wall-germs.md) · [No second confocal slice](confocal-scattering-commutation.md#direct-shell-proof)

The same local dimension bound follows for the nearby pairs divided by \(r-r_b-\varepsilon_j p(\omega)\), on a common neighborhood of the compact real shell. Near \(r=r_b\) flatten by the local analytic shift \(r\mapsto r+\varepsilon_j p(\omega)\). Each actual continued field pulled back by the shift vanishes at \(r_b\) by its physical Dirichlet condition and holomorphic identity. Division by the fixed radial factor preserves holomorphic convergence on smaller charts by the integral of the radial derivative. Away from \(r_b\) the denominators are nonzero on sufficiently small fixed charts. Use the compact-slice persistence argument and a finite chart cover. In particular a smooth real wall patch strictly off the perturbed reference wall cannot be nodal in that shell.

If a comparison reaches \(r\ge r_{\min}>0\), take its point of maximal confocal radius. The confocal radius has a continuous extension equal to zero on \(K\), and the positive-radius maximum of the compact comparison is on its wall. The outward constant-angular ray from this point avoids the comparison and the focal disk, so is accessible to infinity. Rellich and unique continuation give equality of the continued reference field and the comparison field along that ray and on the connected exterior side of a small smooth wall chart at the point. A whole off-reference wall patch is therefore nodal. For this argument apply the dimension bound on a slightly larger radial interval than \([r_{\min},R]\), to cover possible equality at its lower endpoint. This contradiction for every fixed \(r_{\min}>0\) shows that along the countersequence the comparisons shrink into arbitrarily thin neighborhoods of \(K\). In particular every Hausdorff subsequential limit \(L\) of their closures lies in \(K\), and their vertical extents tend to zero. The conclusions use strict separation from the reference wall at the nodal patch and impose no reach bound on \(C_j\).

Every interior disk point belongs to \(L\). If a point were missing, choose a small fixed ball about it whose closure misses \(C_j\) for all sufficiently large \(j\) and whose planar section is in the disk interior. One point in its upper half and one in its lower half reach infinity along outward vertical half-rays, because the comparisons have vanishing vertical extents. On those two half-balls \(U_j\) agrees with the physical \(C_j\) field by continuation from the far zone along the rays. The latter is analytic across the whole ball, so the two separate signed face germs of \(U_j\) have equal trace and equal physical normal derivative on the planar patch. The signed convergence passes these two equalities to the exact reference. Cauchy uniqueness would identify its two analytic face germs on that patch, contrary to focal-disk nonextension. Thus \(L=K\). [Nonextension through a disk patch](triaxial-focal-disk.md#no-interior-patch-admits-one-extension-from-both-faces)

Finally there is an interior disk point \(x_0\) where both exact reference face values are nonzero. Otherwise the product of the two analytic face values vanishes throughout the connected open disk, and one face value vanishes identically. The exact signed angular trace at \(r=0\) is real analytic across the entire angular sphere, by its normally convergent modal series on a complex angular neighborhood. A zero face is a zero open hemisphere and hence gives an entirely zero endpoint trace. This is impossible by the high-mode Dirichlet radial energy argument on \(0\le r\le r_b\), using the angular deficit bound at \(r=0\). [Endpoint energy argument](convex-comparisons-near-triaxial.md#convex-compactness-and-exclusion-of-a-flat-limit)

Choose interior points of \(C_j\) tending to \(x_0\), with nonzero vertical coordinate. Such a choice is possible by \(L=K\) and openness of the solids. On each corresponding vertical line, select the uppermost point of \(\overline C_j\) if the chosen point is above the plane, and the lowermost if it is below. The selected wall point has the same sign of height and is exposed by the corresponding outward vertical ray, which avoids \(K\). Its total field is zero, so by Rellich, continuation and continuity the corresponding continued \(U_j\) is also zero there. The points tend to \(x_0\). On a subsequence with fixed face, signed convergence forces that exact face value to be zero at \(x_0\), a contradiction. This completes the compact-band assertion, including all incidence directions.
