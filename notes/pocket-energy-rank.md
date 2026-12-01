# A rank condition inside sealed common-exterior pockets

Under the hypotheses of the [annular discrepancy test](annular-discrepancy-count.md), suppose the obstacles are mutually noncontained and their full complex far fields agree. Pick an \(i\)-chamber \(W_i\) containing an open piece of \(D_{3-i}\setminus\overline D_i\), for each \(i=1,2\). On \(W_i\) use a basis \(f_{i,0},f_{i,1},f_{i,2}\) consisting of its real ground state and the real and imaginary parts of its own physical total. Extend all six functions by zero to the surrounding annulus \(A\). Form the real matrix
\[
 M_{ab}=\int_{W_1\cap W_2}\big(\nabla f_{1,a}\cdot\nabla f_{2,b}
                                    -k^2 f_{1,a}f_{2,b}\big)\,dx,
 \qquad 0\le a,b\le2.
\]
Its entries use only the common pockets shared by the selected chambers. Gradients of zero extensions vanish almost everywhere off their respective open chambers, by \(H^1_0\) approximation. The rank is invariant under a change of basis on either side. For each such choice of chambers,
\[
                        \lambda_{6-\operatorname{rank}M}(A)<k^2.
\]

Indeed the spaces \(E_i=\operatorname{span}_{\mathbb R}\{f_{i,a}\}\) have trivial intersection. On the selected open protrusion in \(W_1\) the entire \(E_2\) vanishes. If a combination from \(E_1\) vanishes there, applying \(\Delta+k^2\) shows that its ground-state coefficient is zero, since the simple ground-state eigenvalue is strictly below \(k^2\) and its eigenfunction is positive. The remaining relation of quadratures vanishes on an open set, so propagation to the far zone forces both coefficients to vanish. On each \(E_i\) the shifted energy is nonpositive. Its cross terms vanish on \(E_1\) paired with the right kernel of \(M\) inside \(E_2\). Their direct sum therefore gives \(6-\operatorname{rank}M\) nonpositive trial directions. All these directions miss an open subset of \(A\) by the outer support-sphere argument for incomparable solids. Strictness follows by the same spectral projection as in the discrepancy test.

At \(a/R=1/3,\ kR\le121/20\), the fifth eigenvalue exceeds \(k^2\). A putative incomparable match must have exactly one chamber on each side and must have **rank at least two** in the displayed pocket matrix. An equivalent necessary test is that at least one of its nine \(2\)-by-\(2\) minors is nonzero. This concerns the two actual fields and the chosen ground states. The exterior measurement alone gives no identification of the two fields inside a sealed pocket. A proof that all these minors vanish for a geometrically specified subclass would exclude that subclass in the indicated band.

## A signed constraint for two candidates exchanged by a half-turn

Suppose \(k^2\le\lambda_5(A)\) and a half-turn about \(c+\mathbb R d\) exchanges the two distinct matching solids. Use \(Jv=v\circ T^{-1}\) for its real action on functions on \(A\), where \(T\) is the half-turn. Choose \(W_1\) containing a protrusion of \(D_2\) outside \(\overline D_1\), and use \(W_2=T W_1\). The physical totals are interchanged by covariance, and the normalized positive ground states are also interchanged. Thus \(E_2=J E_1\). Put \(E=E_1\), write \(q\) for the polarized form of Dirichlet energy minus \(k^2\) times mass on \(A\), and regard the cross matrix as the symmetric form
\[
                    M(v,w)=q(v,Jw),\qquad v,w\in E .
\]
Symmetry follows from \(J^2=1\), real symmetry of \(q\), and invariance of \(q\) under \(J\). The integral is still confined to \(W_1\cap W_2\).

The three-dimensional image of \(v\mapsto v+Jv\) lies in the even sector for \(J\); the image of \(v\mapsto v-Jv\) lies in the odd sector. Both maps are injective by \(E_1\cap E_2=\{0\}\), proved above using the open protrusion. The pulled-back forms on \(E\) are, respectively, \(2(q|_E+M)\) and \(2(q|_E-M)\). Both images omit the same nonempty open subset of \(A\): the two incomparable smooth solids either leave an uncovered point of the outer sphere, giving an open annular piece of the unbounded common exterior, or share a point on that sphere, giving an open piece of their common interior by an inward radial displacement. [Omitted set for two protrusions](annular-discrepancy-count.md#counting-discrepancy-chambers)

Below \(k^2\le\lambda_5(A)\) only the first radial levels of angular degrees zero and one can occur. Degree zero is even. In degree one the axial linear form is even and the two transverse linear forms are odd. Thus the strict lower spectral dimension is at most two in each sector. By rotation invariance of the Dirichlet spectral projection and the omitted-open-set argument, neither three-dimensional image can have nonpositive shifted form everywhere. Since \(q|_E\le0\), a positive direction of \(q|_E+M\) makes \(M\) positive in that direction, and a positive direction of \(q|_E-M\) makes \(M\) negative in its direction. Consequently **the actual symmetric pocket cross form must be indefinite**. Any certificate of semidefiniteness in either sign excludes a half-turn exchange in this band.

These strict spectral counts alone do not exclude indefinite coupling. For example, the abstract matrices \(q|_E=\operatorname{diag}(-1,0,0)\) and \(M=\operatorname{diag}(-1/2,1,-1)\) give exactly two negative and one positive directions for each of \(q|_E\pm M\). This is a linear-algebra example only. It supplies no matching physical obstacles.

Native Danus [fact eae7f62b04cb6d27](../experiments/danus/signed-runs/annular-rotational-uniqueness/eae7f62b04cb6d27.md) reviewed the half-turn indefiniteness condition together with the annular rotational uniqueness theorem. [Review receipt](../experiments/danus/signed-runs/annular-rotational-uniqueness/receipt.json)

Lean checks the dimension and energy estimate for the restricted trial space from a symmetric real bilinear form and two disjoint three-dimensional subspaces. The identification of that form with these physical pocket integrals is the argument above. [Formal lemma](../InverseScattering/PocketCrossEnergy.lean) · [Axiom audit](../experiments/devcloud/20261201T205332Z-7670de7b/lean-target-axioms.log)
