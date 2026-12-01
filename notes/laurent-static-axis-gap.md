# A zero-free inward axis for Laurent walls near a static spheroid

Fix \(A>B>0\). Use the Laurent wall
\[
 L_C(w)=Aw+B/w+Cw^3,\qquad M_C(w)=L_C(1/w)
\]
of the [polar fold construction](laurent-polar-fold.md). Write \(a_C=A+B+C\) for its upper pole and \(\alpha_C=\min_{s\ge1}M_C(s)\) for its inward fold. There exist \(C_0,k_0>0\), depending on \(A,B\), such that for \(0<C<C_0\), \(0<k<k_0\), and any unit incident direction, the physical total field continued from the upper real axis is nonzero everywhere on \((\alpha_C,\infty)\) except at \(a_C\). The same holds at \(k=0\) for the exterior harmonic total with limit one. The zero at \(a_C\) is simple and the continued axis field has a nonzero leading logarithm at \(\alpha_C\). Both conclusions are uniform near the indicated reference parameters.

## The seed and its continuation under perturbation

At \(C=k=0\) the wall is the prolate spheroid with axial semiaxis \(a_0=A+B\), equatorial semiaxis \(A-B\), and focal distance \(\alpha_0=2\sqrt{AB}\) from the origin. In prolate coordinates \(\xi\) the exterior capacitary potential with wall value one is \(Q_0(\xi)/Q_0(a_0/\alpha_0)\), where \(Q_0(\xi)=\tfrac12\log((\xi+1)/(\xi-1))\). This follows directly from \(((\xi^2-1)Q_0')'=0\), which is the harmonic equation for a function of \(\xi\) alone, and decay at infinity. Uniqueness of the exterior harmonic Dirichlet problem gives the physical static total. Its axis germ is therefore
\[
 f_{0,0}(z)=1-\frac{\log((z+\alpha_0)/(z-\alpha_0))}
                         {\log((a_0+\alpha_0)/(a_0-\alpha_0))}
 \qquad(z>\alpha_0).
 \tag{1}
\]
It is strictly increasing, zero at \(a_0\), and its leading logarithm has positive coefficient. The continued expression agrees with the physical field on \(z>a_0\).

Near \(C=k=0\) the physical solutions and the pulled-back outgoing densities are continuous down to the static endpoint, uniformly over the incident directions. One can use a fixed nonzero combined-field coupling, invertible at \(k=0\), and operator-norm continuity under these smooth embeddings. The polar boundary patches, after translation to their moving tips, have analytic graph charts with common factorial derivative bounds. Flatten the analytic Dirichlet wall in these charts. Analytic boundary estimates on a smaller half-ball yield uniform factorial bounds for the homogeneous total fields, from a common local norm bound supplied by the direct problem. Taylor expansion then gives extensions on a common polar neighborhood. Normal-family compactness and agreement with the physical exterior limit identify the continued limit there, so these extensions converge also with their derivatives on smaller neighborhoods. This use of uniformity concerns a small finite-dimensional analytic family with common charts and ellipticity constants. [Analytic exterior shape and frequency dependence, including the static endpoint](https://arxiv.org/pdf/2110.05393#page=11) · [Analytic Dirichlet boundary estimates](https://doi.org/10.1002/cpa.3160100204)

Consequently the polar erosion of the axial carrier in the fold proof can use a single upper rectangle contour. Indeed, choose its right edge a fixed short distance left of \(a_0\). Its intersections with the closed projected meridians and the caps to its right lie in the common polar disk once that distance and the parameter neighborhood are small. On the rest of the contour the physical single-layer roots stay separated from their cuts. On the polar disk use the just-constructed continuation, agreeing with the original exterior germ on their connected overlap. The resulting contour densities converge uniformly to the static ones. The contour formula in the [polar fold construction](laurent-polar-fold.md#from-the-real-pole-to-a-characteristic-seed) gives a common holomorphic seed on the product of half-planes to the right of the contour.

For the inward branch only, use the signed coordinate \(p=\operatorname{sgn}(s-s_{*,C})\sqrt{M_C(s)-\alpha_C}\), where \(s_{*,C}\) is the unique simple critical point. Its inverse and the wall ordinate \(S_C(p)\) depend analytically on \(C\) on compact intervals through \(p=0\). Choose a fixed \(p_1<0\) close enough to the parameter of the real pole so that \(x_{1,C}=\alpha_C+p_1^2\) is in the common contour half-plane, with \(S_C(p_1)>x_{1,C}\). Choose \(0<p_2<|p_1|\). On \([p_1,p_2]\) one has \(x=\alpha_C+p^2\le x_{1,C}\); hence a single product rectangle from this interval up to a large fixed \(Y\), with bottom strictly between \(x_{1,C}\) and \(S_C(p_1)\), stays away from the singular diagonal \(y=x\). Its lower bound and thin complex enlargement may be fixed uniformly. The gauged equation and wall data are
\[
 W_{py}=2p\left(-\frac{k^2}{4}+\frac{1}{4(y-\alpha_C-p^2)^2}\right)W,
 \qquad W(p,S_C(p))=0 .
\]
Use the contour seed on \(p=p_1\). The ordered-integral iteration in the [fold construction](laurent-polar-fold.md#goursat-continuation-and-the-nontrivial-fold) converges uniformly on smaller rectangles, with bounds uniform in the parameters, since the kernel and all vertical lengths there are bounded and the horizontal iterates give a factorial. Thus the ungauged slice at \(Y\) converges holomorphically near \(p=0\) and along the inward compact interval. The same slice is supplied by the common contour representation for \(x\ge x_{1,C}\), including a neighborhood of \(x=Y\).

## Sign at the fold, away from the fold, and at the pole

Write the unweighted \(Y\)-slice near the fold on its incoming determination as \(A_C(x)+(x-\alpha_C)^{1/2}B_C(x)\); the dependence on \(k,d\) is suppressed. The functions \(A_C,B_C\) are uniformly holomorphic in a common disk in \(x-\alpha_C\) and converge to the corresponding static coefficients. At the static spheroid the coefficient \(B_0(\alpha_0)\) is nonzero. For instance the [axial Abel inversion](polar-axis-abel.md#recovering-a-logarithmic-derivative-on-the-axis) would make the axis field bounded near the fold if the first square-root coefficient vanished, in contradiction to (1). The inversion also gives
\[
 \tfrac12\sqrt{Y-\alpha_0}\,B_0(\alpha_0)
     =\frac1{\log((a_0+\alpha_0)/(a_0-\alpha_0))}>0 .
\]
The same inversion, with the uniform complex bounds on the slice, yields
\[
 f_{C,k,d}(\alpha_C+s)
     =b(C,k,d)\log s+O(1),\qquad
 b(C,k,d)=\tfrac12\sqrt{Y-\alpha_C}\,B_C(\alpha_C)
 \quad(0<s<s_0),
 \tag{2}
\]
with a single bound on the remainder. To verify the uniform error, split the Abel integral at a fixed interior height separated from the moving fold. Differentiating its near part leaves the square-root derivative singularity and a bounded remainder. The exact elementary integral of that singularity gives the logarithm with coefficient \(B_C(\alpha_C)/2\) in the forcing of the inverse Volterra equation. The other terms are uniformly bounded, including moving-endpoint terms at the split. The Volterra resolvent kernel is uniformly bounded on the compact triangle by its factorial series, and the forcing logarithm has uniformly bounded \(L^1\) norm there. Thus the resolvent correction is bounded. Multiplying back by \(\sqrt{Y-\alpha_C-s}\) only adds a bounded \(O(s\log s)\) to the logarithmic term. In particular \(\operatorname{Re}b\) stays positive uniformly, so \(\operatorname{Re}f_{C,k,d}<0\) sufficiently near \(\alpha_C\).

On compact subsets away from the fold and the pole, the same inversion preserves the convergence to (1) by uniform Volterra estimates. Near \(a_C\) the common polar charts and the strictly positive derivative of (1) give \(\partial_z\operatorname{Re}f_{C,k,d}>0\) on a common interval around the moving pole. The exact Dirichlet value at the pole is zero. Thus the compact real interval left of the pole has negative real part and the interval right of it has positive real part, excluding the pole itself. For all sufficiently large fixed real heights, the uniform bounded-density layer gives \(|f_{C,k,d}(z)-e^{ikd_z z}|\le C'/z\). The incident modulus is one there. Combining these regions proves the asserted zero set.

## Consequence and limitation

By the [polar axis constraint](polar-axis-abel.md), a same-data smooth comparison with connected exterior must have upper last axial contact at a zero above \(\alpha_C\). In this parameter range that contact is exactly the reference pole. The comparison total agrees with the reference analytic extension in its local connected exterior at the common point. To check this, an outward real axial segment is in both exteriors and connects to infinity; equality there extends first to a small common exterior ball and then by unique continuation through the local exterior chart of the comparison. The reference extension therefore vanishes on the comparison wall patch. Its real part has nonzero axial derivative, so its unique local zero hypersurface is the reference wall itself. Both local exterior sides contain the upward axial segment. For a comparison with connected boundary, the [common accessible wall germ theorem](single-wave-finite-fiber.md#a-common-exposed-wall-patch-determines-the-connected-wall) then gives equality of the obstacles.

The small-frequency comparison conclusion has an independent proof from the enclosing-ball and chamber bounds. The extra information here is the exact zero-free interval of the *continued* physical axial field, with control of both the pole and fold. The allowable \(C_0,k_0\) are existential. The argument gives no sign or phase control at arbitrary positive frequency for a specified Laurent profile. [Enclosing-ball bound](single-wave-finite-fiber.md)
