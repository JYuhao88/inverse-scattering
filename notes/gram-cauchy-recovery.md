# Angular Gram recovery and the solid Cauchy defect

Fix smooth bounded connected sound-soft domains \(D_i\Subset D_o\) with connected exteriors and real \(k>0\). Work at a fixed wavenumber and in one real mirror sector of an axially symmetric pair. Suppose the real Dirichlet eigenspace \(E\) of the shell at \(k^2\) has dimension two and its radiation map has real rank two. Fix a known real entire standing incident field \(I\), as for the axial odd or even measurement. The complex far-field convention is \(s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\). Take \(A\) to be an exact measurement from one known member of the pair. The argument with an arbitrary candidate \(A\) also works if both full wall residuals are tested.

The [measured radiation-rank criterion](measured-radiation-rank.md) tests the rank of the physical pair directly from one mirror-symmetric axial scan.

An [abstract optical model](rank-two-optical-model.md) satisfies the angular requirements in both parities. The trial layers and their values on the actual walls provide the additional geometric information here.

## Recovering one candidate from the angular data

Let \(v_1,v_2\) be a real basis of \(E\). Denote their outer and inner Neumann traces for the **shell outward normals** by \(o_\ell\) and \(i_\ell\), respectively. Put
\[
 f_\ell(\omega)=P_o o_\ell(\omega)
   =\int_{\Gamma_o} e^{-ik\omega\cdot x}o_\ell(x)\,dS_x,\qquad
 y=-4\pi A.
\]
For \(\mathcal C h(\omega)=\overline{h(-\omega)}\), each \(f_\ell\) is \(\mathcal C\)-fixed. Define the real matrix and complex right-hand side using the inner product linear in its second entry,
\[
 G_{\ell m}=(f_\ell,f_m)_{L^2(S^2)}\in\mathbb R,\qquad
 b_\ell=(f_\ell,y)_{L^2(S^2)},\qquad
 \Delta_G=G_{11}G_{22}-G_{12}^2>0.
\]
The inner product of two \(\mathcal C\)-fixed vectors is real, and their real linear independence also implies complex linear independence by applying \(\mathcal C\) to any complex relation. Hence \(G\) is real symmetric positive definite. Its entries can be computed without an angular integration or a singular wall integral,
\[
 G_{\ell m}=\frac{16\pi^2}{k}\int_{\Gamma_o}
       o_\ell\,\operatorname{Im}(S_o o_m)\,dS
   =-\frac{16\pi^2}{k}\int_{\Gamma_o}
       o_\ell\,\operatorname{Im}(S_i i_m)\,dS .
\]
The first equality is the sphere integral of \(e^{ik\omega\cdot(x-y)}\), or the optical imaginary-part identity for the single layer. The second equality uses the zero shell trace of \(S_o o_m+S_i i_m\) on \(\Gamma_o\). In particular, the last expression uses separated smooth kernels. [Optical identity and two-wall layer pairing](compressed-wall-test.md#the-candidate-and-its-nonradiating-freedom)

The recovered coefficients are
\[
 z_1=\frac{G_{22}b_1-G_{12}b_2}{\Delta_G},\qquad
 z_2=\frac{G_{11}b_2-G_{12}b_1}{\Delta_G}.
\]
With \(v=z_1v_1+z_2v_2\), the real and imaginary parts of \(z\) are the candidate coefficients of the real and imaginary standing shell modes. Equivalently the two real right-hand sides come from the \(\mathcal C\)-quadratures \((y+\mathcal C y)/2\) and \((y-\mathcal C y)/(2i)\). The least-squares angular error is the scalar
\[
 \begin{aligned}
 \mathcal R_A
 &=\big\|y-z_1 f_1-z_2 f_2\big\|_{L^2(S^2)}^2\\
 &=\|y\|^2-
 \frac{G_{22}|b_1|^2-2G_{12}\operatorname{Re}(\overline b_1 b_2)+G_{11}|b_2|^2}
      {\Delta_G}.
 \end{aligned}
\]
The two real quadratures satisfy the [Lean Gram identity and span criterion](../InverseScattering/RadiationGramRecovery.lean). Summing their squared errors gives the complex identity displayed above. In particular \(\mathcal R_A\ge0\), and \(\mathcal R_A=0\) is equivalent to \(y\in\operatorname{span}_{\mathbb C}\{f_1,f_2\}\). At zero error the reconstructed \(v\) is the only candidate in \(E\otimes\mathbb C\). Positive error excludes matching. For perturbations of the data the coefficient map has operator norm at most \(4\pi/\sqrt{\lambda_{\min}(G)}\) in the displayed basis, with respect to the angular \(L^2\) norm. This follows from the smallest singular value of the map with columns \(f_1,f_2\).

## The Cauchy error is a solid eigenfield normal trace

Use \(o=\sum_\ell z_\ell o_\ell\), \(i=\sum_\ell z_\ell i_\ell\), and define the candidate defects in the solid interiors by
\[
 e_o=I-S_o o\quad\text{in }D_o,\qquad
 e_i=I+S_i i\quad\text{in }D_i.
\]
The exact identity
\[
 \boxed{\quad e_o|_{D_i}=e_i\quad}
\]
follows from the zero extension of \(v\), namely \(\widetilde v=S_o o+S_i i\). The corresponding exterior trial fields \(I-S_o o\) and \(I+S_i i\) agree outside \(\overline D_o\). [Two-wall source identity](resonant-incidence-test.md#what-the-outgoing-layer-coefficients-detect)

Assume \(\mathcal R_A=0\) and let \(j\in\{o,i\}\) denote the measured obstacle. Its exterior trial field has the measured outgoing amplitude, so it coincides with the measured physical total field by Rellich and exterior continuation. Thus \(e_j\) has zero Dirichlet values on the measured wall and belongs to the complex solid Dirichlet eigenspace \(W_j\) at \(k^2\) in the chosen sector, including the zero vector. The layer construction preserves the rotation and reflection symmetries of its density. Write \(g_j\) for the true physical total Neumann trace for the outward normal of the solid. The single-layer jump, with interior derivative minus exterior derivative equal to the density, gives
\[
 \partial_{\nu_o}e_o=g_o-o\quad(j=o),\qquad
 \partial_{\nu_i}e_i=g_i+i\quad(j=i).
\]
Hence \(e_j\) records exactly the Cauchy error left by the angular reconstruction. Injectivity of the solid eigenfunction Neumann trace follows from boundary Cauchy uniqueness. Furthermore \(e_o=0\) and \(e_i=0\) are equivalent by the boxed identity and unique continuation in connected \(D_o\). If they vanish, the two exterior trial fields have zero Dirichlet values and give the physical fields for the prescribed \(I\). They agree in the common exterior. The jump then identifies both Neumann traces with the trial values. Conversely, if the obstacles match, the physical common shell mode has the same outgoing amplitude and hence equals the recovered mode by rank two. The physical single-layer representations give zero defects in both interiors. [Physical interior layer criterion](resonant-incidence-test.md#an-exact-interior-test-using-only-shell-modes)

In particular an angular match already certifies complete matching if the measured solid is nonresonant at \(k^2\). At a measured-solid resonance the extra test is finite, and it concerns only a known solid eigenspace. It does not require a direct exterior solve.

## A scalar criterion at resonance

Write \(m_j=\dim_\mathbb C W_j\). Fix any open ball \(B\Subset D_i\). Restriction to \(B\) is injective on \(W_i\) and \(W_o\) by unique continuation. Evaluations separate either finite-dimensional space, so one can preselect \(m_j\) points \(x_1,\ldots,x_{m_j}\) of \(B\) whose evaluation matrix in any chosen basis of \(W_j\) is invertible. Define
\[
 \mathcal D_j(A)=\mathcal R_A+\sum_{\alpha=1}^{m_j}
        \big|I(x_\alpha)-(S_o o)(x_\alpha)\big|^2 .
\]
For an exact measurement from \(j\), \(\mathcal D_j(A)=0\) if and only if the physical pair matches and the reconstructed \(v\) provides the complete Cauchy traces. The argument first uses the nonnegative angular residual to place \(e_j\) in \(W_j\). The sampled function is \(e_j\) on \(B\) by the boxed identity, even if the inner obstacle supplied the data. All the point samples use only the separated outer layer. When \(m_j=0\) the sum is empty. A nonzero value supplies an exact exclusion. The Gram identity and the squared-sample sum provide a finite-dimensional form suitable for formal verification. [Solid eigenspace sampling and zero criterion in Lean](../InverseScattering/SolidDefectSampling.lean) · [Evaluation of independent functions](../InverseScattering/PointEvaluationMatrix.lean)

The sample values also reconstruct the discrepancy itself when \(\mathcal R_A=0\). If \(U_{\alpha r}=\psi_r(x_\alpha)\) is the evaluation matrix of a basis of \(W_j\) and \(e=(e_j(x_\alpha))_\alpha\), then \(e_j=\sum_r(U^{-1}e)_r\psi_r\). For the boundary Gram matrix \(B_{rs}=(\partial_\nu\psi_r,\partial_\nu\psi_s)_{L^2(\Gamma_j)}\), the squared Neumann-trace error is exactly
\[
 \big\|g_j-g_j^{\rm trial}\big\|_{L^2(\Gamma_j)}^2
      =(U^{-1}e)^*B(U^{-1}e).
\]
Thus even when an angularly perfect candidate fails, its Cauchy defect on the measured wall can be determined from the known walls, the relevant eigenmodes and the measured amplitude.

If the measured obstacle is the outer one, the \(m_o\) additional sample sites may instead be chosen on \(\Gamma_i\). In fact the restriction \(W_o\to C(\Gamma_i)\) is injective under the shell radiation-rank assumption. An outer-solid eigenfunction zero on \(\Gamma_i\) restricts to a shell mode, and its outer normal trace has zero radiation by the solid Green identity. Rank two forces that shell mode to vanish, hence the solid eigenfunction vanishes by continuation. The same reconstruction then uses only wall points and a separated layer. If the provenance of \(A\) is unknown, the implication that \(e_j\) lies in \(W_j\) is unavailable. In that case one can still use the recovered angular candidate and test both full wall residuals. [Two-wall criterion without measurement provenance](compressed-wall-test.md#one-point-on-either-wall-detects-every-failed-match)


## Arbitrary finite shell multiplicity and the quotient defect

The [finite sampling lemmas in Lean](../InverseScattering/SolidDefectSampling.lean) give the exact probe count and zero-residual criterion from the kernel of the restriction map. The two-wall layer identities below identify that kernel for the physical problem.

Now let \(E\) be any finite-dimensional real Dirichlet shell eigenspace in the chosen sector, retaining the connected-solid and measurement assumptions above. Write \(N=\ker(P_o o_{\bullet}:E\to L^2(S^2))\), \(n=\dim_\mathbb R N\), and \(b=\operatorname{rank}_\mathbb R(P_o o_{\bullet})\). All real radiations are fixed by \(\mathcal C\), so the complexified kernel has dimension \(n\) and the complexified image has dimension \(b\). In this section \(N_{\mathbb C}\) means that complexified kernel.

Select \(b\) real shell modes whose outgoing angular columns are linearly independent. The same Gram projection, now with a real positive-definite \(b\times b\) matrix, gives a candidate \(v_0\) in their complex span. The angular residual \(\mathcal R_A\) is the squared distance from \(-4\pi A\) to that angular span. If \(b=0\), take \(v_0=0\) and \(\mathcal R_A=\|-4\pi A\|^2\) with no matrix inversion. If \(\mathcal R_A=0\), all shell modes with the measured amplitude form the affine space \(v_0+N_{\mathbb C}\). Thus the angular data determine a unique candidate modulo the nonradiating modes. [Finite sample witnesses for the angular range](resonant-incidence-test.md#what-the-outgoing-layer-coefficients-detect)

For \(w\in N_{\mathbb C}\), both \(S_o o_w\) and \(S_i i_w\) vanish in the connected exteriors of their generating walls. This follows by Rellich, since their far fields sum to zero and the first is zero by definition of \(N\). Define the two interior lifts with their respective signs,
\[
 L_o w=(S_o o_w)|_{D_o},\qquad
 L_i w=(-S_i i_w)|_{D_i}.
\]
Both have zero Dirichlet values on their solid wall, so \(L_j w\in W_j\). Moreover \(L_o w=w\) on \(\Omega\) because the inner layer vanishes there, and \(L_o w|_{D_i}=L_i w\) by the zero-extension identity on \(D_i\). Thus \(L_o\) is injective, and \(L_i\) is injective by unique continuation in connected \(D_o\) from the nonempty open \(D_i\). In particular \(m_o,m_i\ge n\).

For a candidate \(v\) denote its defects by \(e_j(v)\), with the same signs \(e_o(v)=I-S_o o_v\) and \(e_i(v)=I+S_i i_v\) as above. They satisfy
\[
 e_j(v_0+w)=e_j(v_0)-L_j w,\qquad w\in N_{\mathbb C}.
\]
At zero angular residual, on the known measured solid \(j\) the candidate exterior field is the physical field by Rellich, and \(e_j(v_0)\in W_j\). Both the class and the following exact decision are independent of the chosen angular representative,
\[
 \boxed{\qquad
 \text{complete matching}
 \ \Longleftrightarrow\
 \mathcal R_A=0\quad\text{and}\quad [e_j(v_0)]=0\text{ in }W_j/L_j(N_{\mathbb C}).
 \qquad} \tag{3}
\]
Indeed, a zero class gives a \(w\in N_{\mathbb C}\) such that \(e_j(v_0+w)=0\), and this \(w\) is unique by injectivity of \(L_j\). The defects of that adjusted mode vanish in both solids, since the outer one restricts to the inner one and unique continuation in \(D_o\) gives the converse. Their boundary values give the physical trial fields on both exteriors, and the layer jump gives both Cauchy traces. Conversely a complete match supplies a shell mode with the measured radiation and vanishing defects in both solids. Its difference from \(v_0\) lies in \(N_{\mathbb C}\), so the quotient class is zero. In particular if \(m_j=n\), angular membership alone suffices at the measured wall, even if it resonates. The case \(b=\dim E\) has \(n=0\) and recovers the earlier criterion.

### Outer measurement and direct probes on the inner wall

The inner-wall restriction \(R_i:W_o\to C(\Gamma_i)\) has kernel exactly \(L_o(N_{\mathbb C})\). The inclusion follows from \(L_o|_{D_i}=L_i\), whose Dirichlet trace is zero. For the reverse inclusion, let \(h\in W_o\) vanish on \(\Gamma_i\). Its restriction \(w=h|_\Omega\) is a shell mode in the chosen sector. The Green identity in \(D_o\) against entire plane waves gives zero radiation for its outer Neumann trace, so \(w\in N_{\mathbb C}\). Since \(L_o w=w\) on the shell, continuation inside \(D_o\) gives \(h=L_o w\).

The range \(R_i(W_o)\) therefore has complex dimension \(m_o-n\). Choose exactly \(m_o-n\) distinct points on \(\Gamma_i\) whose evaluations determine that range, by the point evaluation theorem. When \(A\) is measured from \(D_o\), zero angular residual and zero values of \(e_o(v_0)\) at those points are equivalent to (3). In particular one can use the single nonnegative score
\[
 \mathcal R_A+\sum_{\alpha=1}^{m_o-n}
 \left|I(x_\alpha)-(S_o o_{v_0})(x_\alpha)\right|^2,\qquad x_\alpha\in\Gamma_i .
\]
These values can be computed with the separated outer layer and do not change under \(v_0\mapsto v_0+w\), since \(R_i(L_o w)=0\). Site selection uses the range of the solid eigenfunctions restricted to \(\Gamma_i\), so it does not require constructing a basis of \(N_{\mathbb C}\). One can also read \(m_o-n\) as the rank of that restriction itself. [Independent point evaluations](../InverseScattering/PointEvaluationMatrix.lean)

### Inner measurement and removing the kernel by interior values

Fix any ball \(B\Subset D_i\). Let \(K_i=L_i(N_{\mathbb C})\). Preselect \(n\) distinct sites \(x_1,\ldots,x_n\in B\) whose evaluations are an isomorphism \(K_i\to\mathbb C^n\). The sites exist by interior unique continuation and the point evaluation theorem. From the values of \(e_i(v_0)=e_o(v_0)|_{D_i}\) at these sites, form the unique \(\ell\in K_i\) taking the same values. The resulting defect \(\bar e_i=e_i(v_0)-\ell\) is independent of the angular representative. When the angular residual is zero, it belongs to
\[
 W_i^0=\{h\in W_i:h(x_1)=\cdots=h(x_n)=0\}.
\]
The evaluation map on \(W_i\) is already onto \(\mathbb C^n\) via its restriction to \(K_i\), so \(W_i=W_i^0\oplus K_i\) and \(\dim_{\mathbb C}W_i^0=m_i-n\). Choose \(m_i-n\) further distinct points in \(B\) whose evaluations determine \(W_i^0\). They can avoid the first \(n\) points since the remaining nonempty open set still separates solutions by unique continuation. The first \(n\) values fix the kernel correction, and the remaining \(m_i-n\) residual values test whether \(\bar e_i=0\). Again the measured field enters only through the angular data and the separated outer layer evaluation of \(e_i\). An exact nonnegative score uses the angular residual plus the squared moduli of the latter residual values. The interpolation in \(K_i\) is defined even when the angular residual is positive, in which case the score already excludes matching. Empty interpolation and empty residual sums handle \(n=0\) and \(m_i=n\), respectively.

### Size of a nonzero quotient defect

When angular membership holds, either selection induces an isomorphism from \(W_j/L_j(N_{\mathbb C})\) onto \(\mathbb C^{m_j-n}\). Use direct inner-wall values for \(j=o\) and the residual values after interpolation for \(j=i\). Equip the quotient with the norm
\[
 \|[h]\|_{\nu,j}=
    \inf_{\ell\in L_j(N_{\mathbb C})}\|\partial_{\nu_j}(h-\ell)\|_{L^2(\Gamma_j)}.
\]
The solid Neumann trace is injective by Cauchy uniqueness, so this is a norm. By the jump identity this norm on \([e_j(v_0)]\) is exactly the minimum measured-wall Neumann error over all angular candidates \(v_0+N_{\mathbb C}\). With any basis of the quotient, its squared norm is the Schur complement of the kernel block in the positive-definite solid Neumann Gram matrix. Thus the \(m_j-n\) independent residual values not only decide matching but determine that minimum Cauchy error. They are the number required for a linear reconstruction of an arbitrary quotient class. An independent nonlinear test, or restrictions on which classes are realized by physical data, may have other sample requirements.
