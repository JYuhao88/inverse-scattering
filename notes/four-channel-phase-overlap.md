# Four-channel phase stress and reflected overlap

Fix bounded smooth strictly nested axisymmetric sound-soft obstacles with connected exteriors and a common equatorial reflection. Illuminate along the axis. Write \(U=(\Re E,\Im E,\Re O,\Im O)\) for the four real quadratures of the **physical inner** even and odd total standing waves. These fields solve the real Helmholtz equation and are independent on every nonempty open subset of the inner exterior. Let \(\Omega\) be the shell with the candidate outer boundary \(\Gamma_o\). At a full far-field match all four fields vanish on both walls. [Physical standing quadratures and matching](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

## A joint phase-stress observation

Write \(A=|U|\) and \(N=U/A\in S^3\) where \(A>0\). Define the tangent tensor measure \(\mathcal T\) on \(S^3\) by
\[
 \int_{S^3} S:d\mathcal T
 =\int_{\{A>0\}\cap\Omega} A^2\sum_{j=1}^3
   S_{N(x)}\bigl(\partial_jN,\partial_jN\bigr)\,dx
\]
for continuous symmetric tangent tensors \(S\). It is positive semidefinite and finite, because \(A^2|\nabla N|^2\le|\nabla U|^2\). Axisymmetry makes each spatial contribution have rank at most two, since \(N\) is constant along the azimuthal orbits. Summing over the preimages of one target direction can increase the rank of the resulting tensor at that direction.

For every smooth tangent vector field \(X\) on \(S^3\), there is an exact identity before assuming an outer zero:
\[
 \int_{S^3}\nabla^{S^3}X:d\mathcal T
       =\int_{\Gamma_o} A X(N)\cdot\partial_{\nu_o}U\,dS .             \tag{1}
\]
Use the vector-valued test \(A X(N)\), extended by zero at \(U=0\), in the four Green identities. The map \(y\mapsto |y|X(y/|y|)\) is globally Lipschitz, by homogeneity and its bounded derivative off the origin, so the test has the indicated Sobolev trace. The inner term vanishes from \(U=0\) there. The \(k^2\)-terms vanish by \(N\cdot X(N)=0\). Where \(A>0\), the amplitude-gradient terms cancel using \(N\cdot D X(N)[v]=-v\cdot X(N)\) for tangent \(v\), leaving exactly the tensor contraction. On the zero set all derivatives of the test vanish almost everywhere by Sobolev locality. In the contraction one may replace the ambient derivative by the covariant derivative since both slots are tangent. This proves (1) even with singular common zeros.

In particular a match forces the target measure to be distributionally divergence-free. Away from a match a nonzero left side gives
\[
 \left|\int_{S^3}\nabla^{S^3}X:d\mathcal T\right|
 \le \|X\|_\infty
      \|U\|_{L^2(\Gamma_o;\mathbb R^4)}
      \|\partial_{\nu_o}U\|_{L^2(\Gamma_o;\mathbb R^4)}.
\]
Thus the bulk observable bounds the actual Dirichlet defect below when the normal norm is nonzero. This is a four-field version of the [one-circle phase-energy test](two-wall-phase-energy.md), with mixed target test fields.

For example let \(J\) be a fixed real skew matrix and set \(X(n)=h(n)Jn\). The skew contraction vanishes, leaving the mixed moment
\[
 \int_{\{A>0\}\cap\Omega}
     \sum_{j=1}^3
        \bigl((JU)\cdot\partial_j U\bigr)\,
                  \partial_j\bigl(h(N)\bigr)\,dx
  =\int_{\Gamma_o}h(N)(JU)\cdot\partial_{\nu_o}U\,dS .               \tag{2}
\]
There is no need to unwrap phases. Take \(J\) to rotate the even pair and \(h(n)=n_3^2+n_4^2\). The left side correlates the even phase current with the gradient of the odd amplitude fraction. It does not require the latter to be a function of the even phase. Another choice is the skew rotation in coordinates \(1,3\) and \(h(n)=n_1 n_3\). In both examples the integrand is even under spatial reflection. Indeed the target reflection is \(R=\operatorname{diag}(1,1,-1,-1)\), and \(R^{-1}JR=\pm J\) with the same sign as \(h\circ R=\pm h\). These moments can therefore be evaluated on the upper shell and doubled. The exact identities give tests for the given fields; no claim that one of these moments must be nonzero for every candidate is needed.

## Reflected target overlap at a match

Assume each physical wall is connected. The meridian may have holes, including the toroidal-shell case. A match then forces the following alternative:

* There is an off-axis upper-shell point where all four fields vanish.
* There are distinct reflected off-axis points \(x,R_{\mathrm{sp}}x\) in the shell with \(N(x)=N(R_{\mathrm{sp}}x)\), and another distinct reflected pair \(y,R_{\mathrm{sp}}y\) with \(N(y)=-N(R_{\mathrm{sp}}y)\).

Here \(R_{\mathrm{sp}}\) is spatial reflection in the equator. The pairs are distinct from each other because one consists of nonzero pure-even vectors and the other of nonzero pure-odd vectors. Thus, in the absence of a quadruple zero, the map of meridian points into \(S^3\) repeats an actual value and also attains an antipodal pair. The projection to \(\mathbb{RP}^3\) repeats values at both pairs.

To prove this, take either \(S=E\) or \(S=O\). Its current \(j_S=\operatorname{Im}(\bar S\nabla S)\) vanishes on the two walls. In the signed meridional equations its \(\rho\)-component is even and \(z\)-component odd. Extend the current by zero off the bounded shell in the half-plane \(\rho\ge0\). The radius-weighted extension is continuous and divergence-free distributionally, with zero radial flux from \(\rho=0\). As in the [meridional stream construction](current-obstruction.md#conservation-and-the-stream-function), define
\[
              \Psi_S(\rho,z)=\int_0^\rho s\,\widetilde j_{S,z}(s,z)\,ds .
\]
It is \(C^1\), with \(\partial_\rho\Psi_S=\rho\widetilde j_{S,z}\), \(\partial_z\Psi_S=-\rho\widetilde j_{S,\rho}\), and is odd in \(z\). The connectedness assumption makes the restriction of \(\Psi_S\) to the meridian image of each physical wall constant. For detail, the wall quotient has piecewise smooth paths joining any two points, using ordinary meridian intervals off axis and smooth tip half-intervals on axis. The stream gradient vanishes along these paths. Reflection preserves each wall, so its constant is zero. The stream is also zero on the axis and the equator. In particular the boundary values are zero even if the meridian has several boundary components.

Independence of the two real quadratures implies that \(j_S\) is nonzero on some open subset of the shell. Otherwise their ratio would be locally constant on a nonzero ball, and unique continuation would make them dependent globally. Thus \(\Psi_S\) is nonzero in the shell and, by oddness, somewhere in the upper shell. Its restriction to the compact upper-shell meridian closure has a nonzero extremum attained away from the axis, equator and both walls. If \(S\ne0\) at that interior extremum, the local stream equation
\[
                    \operatorname{div}\bigl((\rho |S|^2)^{-1}
                                          \nabla\Psi_S\bigr)=0
\]
has a positive smooth coefficient and its strong maximum principle gives a locally constant stream. That would give local quadrature dependence again. So there is an interior upper off-axis zero of \(S\). The argument applies separately to \(O\) and \(E\), and uses no assumption on isolated zeros or eigenspace dimension.

At the odd zero, either \(E=0\) too, or spatial reflection preserves the full nonzero vector \(U\), hence its value of \(N\). At the even zero, either \(O=0\) too, or spatial reflection negates the full nonzero vector and its value of \(N\). This proves the alternative. The required upper zeros follow from the two-wall boundary data; local immersion or curvature equations in the unrestricted inner exterior would not imply them. The overlap test gives no contradiction when such reflected coincidences or quadruple zeros occur.
