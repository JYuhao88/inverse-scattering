# Coupled equatorial tests without a monotone trace ratio

Let two smooth strictly nested sound-soft obstacles share reflection across \(z=0\). Use one incident plane wave with direction normal to that plane, at \(k>0\). From the inner total field and its reflection form the even and odd standing fields for \(\cos(kz)\) and \(\sin(kz)\). Write \(E_1,E_2\) and \(O_1,O_2\) for their real quadratures. The main determinant test works without rotational symmetry and with any number of equatorial cut components. The nodal-end test further down uses an axisymmetric disk meridian. Both use the actual physical fields and allow arbitrary resonance multiplicities. [Physical standing modes](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

## A quantitative test from all four cross moments

Write \(A\) for the horizontal cut of the shell, \(\Sigma\) for the upper part of the candidate outer wall, and \(\nu\) for the outer obstacle normal on \(\Sigma\). On \(A\), set \(F_i=E_i|_A\) and \(H_j=\partial_z O_j|_A\). Use planar area \(d\mu\) on \(A\). For axisymmetric fields this reduces to \(2\pi\rho\,d\rho\) on the full radial cut. Define the real matrix
\[
 M_{ij}=\int_A F_i(s)H_j(s)\,d\mu(s).
\]
Before using any matching assumption, Green's second identity on the upper shell gives
\[
 M_{ij}=\int_\Sigma(E_i\partial_\nu O_j-O_j\partial_\nu E_i)\,dS .
 \tag{1}
\]
The true inner Dirichlet traces are zero, and on the planar cut \(O_j=0\), with outward normal \(-e_z\). At a match the true outer total traces also vanish, so \(M=0\). Thus the identity holds for the actual inner physical fields on any such candidate, including at a putative multiple shell resonance. [Equatorial Green identity](equatorial-tests.md#a-primitive-test-from-the-half-shell)

For two points of the cut define the oriented areas
\[
 D_F(s,t)=F_1(s)F_2(t)-F_2(s)F_1(t),\qquad
 D_H(s,t)=H_1(s)H_2(t)-H_2(s)H_1(t).
\]
Expansion of the individual products and integration in both variables gives exactly
\[
         2\det M=\int_A\int_A D_F(s,t)D_H(s,t)\,d\mu(t)\,d\mu(s).
 \tag{2}
\]
All terms are integrable: after expansion each is a product in two separate variables of integrable continuous trace products. This is the two-channel Andréief identity. It keeps the signed relative orientation of the two traces at pairs of radii rather than requiring either trace vector to advance monotonically in projective angle. The identity is unchanged in content under separate invertible real changes of basis of the two trace pairs. [Iterated integral identity checked in Lean](../InverseScattering/EquatorialCrossDeterminant.lean)

For example, let \(A_0,A_1\subset A\) be disjoint measured subpatches of positive area, and let \(\epsilon\in\{-1,1\}\). If \(\epsilon D_FD_H\ge\gamma>0\) on \(A_0\times A_1\), the product has the same bound on the transposed rectangle. If the integral of the negative part of \(\epsilon D_FD_H\) over the full square is at most \(B\), then
\[
           \epsilon\det M\ge\gamma\mu(A_0)\mu(A_1)-B/2 .
\]
This certificate allows negative contributions outside those rectangles and is applicable even if both projective trace directions repeat. A nonzero cross matrix of rank one also excludes matching directly by (1).

Let \(D\) and \(N\) be the combined \(L^2(\Sigma)\) norms of the four actual Dirichlet and Neumann traces respectively, with sums of component squared norms. Applying Cauchy–Schwarz to (1) and then the Euclidean triangle inequality for the two rank-one arrays of component bounds gives \(\|M\|_{\rm F}\le DN\). Explicitly, if \(e,o,e',o'\in\mathbb R^2\) are the component norm vectors for \(E,O,\partial_\nu E,\partial_\nu O\), then
\[
 \|M\|_{\rm F}\le |e|\,|o'|+|o|\,|e'|\le DN .
\]
Also \(2|\det M|\le\|M\|_{\rm F}^2\), by \(2|ad-bc|\le a^2+b^2+c^2+d^2\) for a two-by-two matrix. Consequently a verified determinant lower bound \(|\det M|\ge\delta>0\) and any upper bound \(N\le N_0\) give
\[
                              D\ge\frac{\sqrt{2\delta}}{N_0} .
\]
This is a strict lower bound on the Dirichlet mismatch of the actual inner field at the candidate outer wall, independent of the dimension of its candidate shell eigenspaces. The finite determinant inequality is also verified in the Lean module linked above. The physical Green and norm arguments are on paper.

For an elementary illustration of why pairwise orientation is a different condition, take abstract traces \(F(t)=(\cos t,\sin t)\) and \(H(t)=(1+2\cos 3t)F(t)\) on \((0,2\pi)\) with Lebesgue measure. Neither trace pair is injective in projective direction. Their relative sign also changes, but the cross matrix is \(\pi I\) by trigonometric orthogonality. This illustrates the algebraic test only, without asserting realization by physical wall traces.

## A strict odd-index test using a single positive even projection

Now assume both obstacles are coaxial, the selected invariant shell component has an upper off-axis meridian homeomorphic to a disk with the finite graph closure of the [meridian index budget](meridian-global-index-budget.md), and its equatorial face is one annulus \(I\). Suppose one real combination \(F\) of the even physical equatorial traces is strictly positive throughout \(I\). No condition is imposed on the ratio of the two even traces.

At a match, Green orthogonality implies that the equatorial normal trace \(H_f=\partial_z f(\rho,0)\) of every nonzero odd resonant shell eigenfunction \(f\) has both signs in \(I\). Indeed \(\int_I \rho F H_f=0\), and \(H_f\) cannot be identically zero by odd parity and Cauchy uniqueness. Thus \(f\) has at least one inward nodal end at an interior equatorial radius. On any off-axis, off-equator physical wall arc, each distinct zero of \(\partial_\nu f\) gives another inward end. This follows from the finite leading boundary harmonic jet of the Dirichlet field with zero first derivatives there. [Boundary and equatorial sign sectors](equatorial-chebyshev-index.md)

Let \(s_1,\ldots,s_q\) be distinct wall marks in such arcs, including marks on either wall. If the map from the odd eigenspace at \(k^2\) to its real normal values at these marks has rank strictly smaller than the odd multiplicity, choose a nonzero mode in its kernel. It has at least \(q+1\) distinct nodal ends. The disk Euler bound yields
\[
                          r_-\ge\left\lceil\frac{q+1}{2}\right\rceil,
\]
where \(r_-\) counts odd axisymmetric eigenvalues strictly below \(k^2\). The same conclusion applies if rank is tested only on the physical odd doublet. In particular, if two regular sampled wall points give proportional real vectors of the odd physical Neumann values, including when one vector is zero, a matched shell with \(F>0\) must have \(r_-\ge2\). This needs neither monotonicity nor an interior common-zero count. A selected wall marking test only uses the actual field at finitely many boundary points.

There is a further restriction when \(r_-=1\). Select an odd physical projection that kills the Neumann value at any one wall mark. Its equatorial normal trace has exactly one sign-changing zero \(s\in I\), since it must contribute at least one equatorial end and the total end count is at most two. Let \(G\) be a second independent real even equatorial trace and set \(R=G/F\). The two zero moments show that the positive weighted masses of \(|H_f|\) on either side of \(s\), with measure \(\rho F\,d\rho\), are equal, and that their weighted means of \(R\) are equal. Independence and analytic continuation imply that \(R\) is nonconstant on each open side, whenever both traces are from the physical even doublet. Each mean lies strictly inside its side's ratio range, in the sense of the strict extended-real infimum and supremum bounds. Therefore those two open ranges must overlap. A separation of the ranges across this single measured switch rejects a match even if \(R\) oscillates elsewhere. The argument uses integrability of the original trace products and does not require an endpoint bound on \(R\).

These are conditional fixed-pair tests. A general smooth shell provides neither a determinant imbalance nor a positive even projection. The estimates give no unconditional exclusion at all multiplicities without such data.
