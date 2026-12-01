# A smooth solid torus with two controllable Dirichlet doublets at energy 65

There is a smooth solid torus \(O\) in \(\mathbb R^3\), invariant under rotations about the vertical axis and reflection in \(z=0\), for which the axisymmetric Dirichlet spectrum has **exact multiplicity two in each reflection parity** at \(\lambda=65\). Six smooth ambient transports preserving both symmetries make the map to the two real symmetric \(2\times2\) spectral blocks locally invertible. Their common eigenvalue can be held at exactly \(65\), rather than adjusted as a seventh parameter. The major radius can also be chosen so that the full three-dimensional eigenspace at \(65\) has dimension four. The construction starts with a square solid meridian and differs from the [two-wall annular crossing construction](exact-double-ring-tuning.md), where one tunes a shell and its common eigenvalue together.

## Square modes and six independent wall products

On the square \(Q=(0,\pi)^2\) in \((x,y)\), set \(z=y-\pi/2\), so the mirror is \(y\mapsto\pi-y\). The normalized modes are \(\phi_{pq}(x,y)=(2/\pi)\sin(px)\sin(qy)\), \(p,q\ge1\), with eigenvalue \(p^2+q^2\). The solutions of \(p^2+q^2=65\) are
\[
 (p,q)=(8,1),(4,7),(7,4),(1,8).
\]
This follows by testing \(1\le p\le8\). Since reflection multiplies \(\sin(qy)\) by \((-1)^{q+1}\), the first two modes are even and the last two are odd. Thus each has an isolated doublet and there are no other square eigenfunctions at \(65\).

On \(x=0\) the outward normal derivative is \(-2p\sin(qy)/\pi\). The products of these derivatives within each parity give six reflection-even real-analytic functions \(g_1,\ldots,g_6\), using the two diagonal products and the one off-diagonal product in each block. Their linear independence is unchanged by their nonzero normalization factors. Ignoring such factors, use
\[
\begin{array}{lll}
  1-\cos(2y),& 1-\cos(14y),& \cos(6y)-\cos(8y),\\
  1-\cos(8y),& 1-\cos(16y),& \cos(4y)-\cos(12y).
\end{array}
\]
Use frequencies \(2,14,6,16,12\) first, and then \(8\), in any putative dependence. All coefficients vanish. These functions are accordingly independent on every nonempty open subinterval.

Choose a reflection-even nonnegative smooth cutoff \(\chi(y)\) supported strictly within the side and positive on an interval. Take the six outward velocities \(h_j(y)=\chi(y)g_j(y)\) there, zero on the other sides. Extend them to smooth compactly supported reflection-equivariant planar vector fields \(V_j\) with \(V_j(x,y)=-\chi_x(x)h_j(y)e_x\) near that side, where \(\chi_x=1\) near \(x=0\) and vanishes near \(x=\pi\). Then \(\Phi_p=\mathrm{id}+\sum_{j=1}^6p_jV_j\) is a global smooth diffeomorphism for sufficiently small real \(p\in\mathbb R^6\); its perturbation derivative has norm less than one and \(\Phi_p\) is identity outside a compact set. The six independent entries of the two spectral blocks have derivative matrix
\[
                    -\left(\int_0^\pi \chi\,g_i g_j\,dy\right)_{i,j=1}^6 .           \tag{1}
\]
It is invertible by positive definiteness of the Gram matrix.

Here is a form calculation of (1) that avoids a regularity hypothesis at the square corners. For two real orthonormal modes \(u,v\) with the same base eigenvalue \(\lambda\), the first matrix variation under transport \(V\), before a change of frame, is the pulled-back energy derivative minus \(\lambda\) times the mass derivative. It is
\[
 \int_Q
 \big[(\operatorname{div}V)(\nabla u\cdot\nabla v-\lambda uv)
            -\nabla u^T(DV+DV^T)\nabla v\big].
\]
Frame derivatives cancel by differentiation of orthonormality at the scalar spectral block. The volume integrand is the divergence of
\[
 V(\nabla u\cdot\nabla v-\lambda uv)
       -(V\cdot\nabla u)\nabla v-(V\cdot\nabla v)\nabla u
\]
using \(\Delta u=-\lambda u,\ \Delta v=-\lambda v\). The boundary term is \(-\int_{\partial Q}(V\cdot\nu)\partial_\nu u\,\partial_\nu v\) since both modes vanish on the straight sides. The vector field vanishes near the corners and the sine modes are smooth up to each side. Equivalently the form derivatives can be read on the common \(L^2\)-unitary pullback below. [Form derivation for multiple eigenvalues, Suzuki–Tsuchiya](https://arxiv.org/abs/2309.00273)

## Riesz matrices through smoothing and transport

Use the smooth inward rounded squares
\[
 Q_m=\left\{(x,y):
   \left(2x/\pi-1\right)^{2m}
      +\left(2y/\pi-1\right)^{2m}<1\right\},\qquad m=1,2,\ldots .
\]
Their defining gradients are nonzero on the unit level. They are reflection invariant and exhaust \(Q\) increasingly. Consider the meridian operator on \(\Phi_p(Q_m)\)
\[
       L_\epsilon=-\Delta_{x,y}-\frac{\epsilon^2}{4(1+\epsilon x)^2},               \tag{2}
\]
with Dirichlet boundary and the same reflection, and also consider it on \(\Phi_p(Q)\). In this section \(m=\infty\) means \(Q\). The potential is real for real \(\epsilon\) and analytic and bounded on a fixed small complex parameter neighborhood containing \(\epsilon=0\).

For real parameters, pull this operator back unitarily to \(L^2(Q_m)\) by \(\Phi_p\) and the positive square root of its Jacobian \(J_p=\det D\Phi_p\). Its form domain is \(V_m=H^1_0(Q_m)\). Write the spaces as subspaces of \(V_\infty=H^1_0(Q)\) by zero extension. For example the pulled-back gradient form is
\[
 \int_{Q_m} J_p (D\Phi_p)^{-1}(D\Phi_p)^{-T}
      \nabla(J_p^{-1/2}u)\cdot\nabla(J_p^{-1/2}\bar v).
\]
In complexifying \(p\), the same holomorphic coefficients occur on both factors, with only the test function conjugated. The potential part is multiplication by the pulled-back potential in (2). The resulting form plus the identity differs from \(\int(\nabla u\cdot\nabla\bar v+u\bar v)\) by a form of norm \(O(|p|+|\epsilon|^2)\) on \(V_m\times V_m\). This follows directly from the smooth bounded derivatives of the ambient transports, analytic inversion of \(D\Phi_p\) near the identity, and the square root near \(J_p=1\). The bound is independent of \(m\). A common sufficiently small complex polydisc therefore gives uniformly invertible shifted forms, by a Neumann series.

Restrict the resulting shifted resolvents to input from \(L^2(Q)\), and extend the outputs by zero back to \(L^2(Q)\). Denote these compact operators by \(R_m(p,\epsilon)\). They are holomorphic in the polydisc, preserving parity. In real parameters their nonzero eigenvalues are the reciprocals \((1+\lambda)^{-1}\) of the Dirichlet spectrum shifted by one. They converge to \(R_\infty(p,\epsilon)\) in operator norm uniformly on smaller closed polydiscs. To prove this, take convergent parameters in such a compact set and \(L^2(Q)\) unit inputs \(f_m\rightharpoonup f\) along a subsequence, as in a contradiction argument for the operator norm. The solutions are bounded in \(H^1_0(Q)\) and converge subsequentially strongly in \(L^2(Q)\). Every compactly supported smooth test in \(Q\) belongs to \(V_m\) eventually. Passing to the form equation with these tests identifies the limit with the unique full-square shifted solution at the limiting parameters and input \(f\). The full-square outputs for the same parameter and input sequences tend to that same limit by compactness. This proves the asserted operator norm convergence. The argument uses no uniform \(H^2\) bounds at the rounded corners.

In each parity take the Riesz projection for \(R_m\) on a fixed small contour around \(1/66\), excluding all other base shifted eigenvalues and zero. The contour stays in the resolvent set for all large \(m\) and small complex parameters, by uniform operator norm convergence and the Neumann series for the contour resolvent. The projections are holomorphic and have rank two, since they are norm-close to the two base projections. Project the corresponding fixed square modes into the two-dimensional ranges. Their holomorphic bilinear Gram matrix, with pairing \(\int_Q uv\), is near the identity. Apply its holomorphic inverse square root near the identity to produce a frame that is real orthonormal for real parameters. On this frame the compressed shifted resolvent matrix is invertible. Its inverse minus the identity defines \(M_m^\pm\), the real symmetric \(2\times2\) spectral block in each real parity. Their real eigenvalues on real parameters are the original meridian Dirichlet eigenvalues corresponding to the contour. Uniform holomorphic convergence on smaller polydiscs gives convergence of the blocks and all fixed parameter derivatives by Cauchy estimates. For the form differentiation used in (1), the Riesz projections are also holomorphic into the form space: under the contour integral one may write \((z-R_m)^{-1}=z^{-1}I+z^{-1}R_m(z-R_m)^{-1}\), the first integral being zero because the contour excludes zero. The second term has image in \(V_m\) and is holomorphic there by the shifted form inverse. [Kato, analytic Riesz projections](https://www.maths.ed.ac.uk/~v1ranick/papers/kato1.pdf)

## Exact retuning and revolution

Let \(F_m(p,\epsilon)\in\mathbb R^6\) consist of the three independent entries of each \(M_m^\pm-65I\). At the square \(F_\infty(0,0)=0\) and \(L=D_pF_\infty(0,0)\) is (1). At \(\epsilon=0\), \(F_m\) converges in \(C^1\) to \(F_\infty\) near \(p=0\). Choose a small closed ball on which \(\|I-L^{-1}D_pF_m\|\le1/2\) for large \(m\). Since \(F_m(0,0)\to0\), \(p\mapsto p-L^{-1}F_m(p,0)\) maps the ball into itself and is a contraction. This gives zeros \(p_m\to0\) and an invertible derivative at each such zero. Fix any sufficiently large finite \(m\). Now the analytic implicit function theorem gives \(p=p_m(\epsilon)\) for all sufficiently small real \(\epsilon\), keeping \(F_m=0\) and the six-parameter derivative invertible.

Take \(\epsilon=1/R>0\) sufficiently small. Translate the planar meridian to physical cylindrical radius \(r=R+x>0\) and height \(z=y-\pi/2\) and revolve \(\Phi_{p_m(\epsilon)}(Q_m)\) about the \(z\)-axis. A bounded smooth disk away from the axis produces an embedded smooth solid torus. Its axisymmetric Dirichlet operator in the meridional coordinates is
\[
        -\partial_x^2-\partial_y^2-(R+x)^{-1}\partial_x
\]
with measure \(2\pi(R+x)\,dx\,dy\). Multiplication by \(\sqrt{2\pi(R+x)}\) is unitary onto planar \(L^2\), preserves the zero trace, and conjugates the operator exactly to (2). Both the potential and the transport preserve the mirror parity. The Riesz cluster ranks are two each and both matrices equal \(65I\), giving exact dimensions in the stated sectors. Varying \(p\) from its tuned value yields the six planar ambient transports via \(\Phi_{p+\Delta p}\Phi_p^{-1}\). Their cylindrical lift is supported away from the axis and gives smooth axisymmetric ambient transports in three dimensions. The rank condition transfers by the same unitary conjugation.

## Excluding extra three-dimensional modes

Fix the rounded square index and the analytically tuned curve \(p=p_m(\epsilon)\). In the Fourier sector \(e^{in\varphi}\), \(n\ge1\), the same gauge gives the planar operator \(L_{\epsilon,n}\) on the same varying meridian, with potential
\[
                (n^2-\tfrac14)\frac{\epsilon^2}{(1+\epsilon x)^2}.
\]
For each fixed real \(\epsilon>0\) this differs from \(L_{\epsilon,0}\) by a strictly positive multiplier, bounded below by a positive constant on the compact meridian closure. The eigenvalues in this sector therefore lie strictly above their same-index axisymmetric counterparts by min–max. Let \(N\) be the number strictly below \(65\) in the combined axisymmetric spectrum at \(\epsilon=0\). The two exact blocks and spectral continuity keep that count at \(N\) for small \(\epsilon\). For each fixed \(n\), the first \(N\) eigenvalues in its sector are also strictly below \(65\) for sufficiently small \(\epsilon>0\), since the \(n\)-dependent multiplier tends uniformly to zero there. All remaining eigenvalues in that sector are strictly above \(65\) by the positive multiplier comparison. Thus for each fixed \(n\) there is some positive \(\epsilon\) with no eigenvalue \(65\) in its sector.

To choose one \(\epsilon\) for all sectors, use the holomorphic tuned parameter curve and pull each sector back to the fixed rounded meridian. Regard the pulled-back operator minus \(65\) as a bounded form map from \(H^1_0\) to its dual. Factor it by the pulled-back free Dirichlet gradient form plus the identity, invertible on a small complex disk in \(\epsilon\) independently of \(n\). The remaining mass terms are compact maps from \(H^1_0\) to its dual by the compact inclusion into \(L^2\), and are holomorphic for each fixed \(n\). The analytic Fredholm theorem and the absence of an eigenvalue at some small positive \(\epsilon\) show that the bad parameters in each sector are discrete in that disk. Avoid their countable union over \(n\ge1\). Negative Fourier indices give the same equations as the positive ones. The full spatial multiplicity at \(65\) is then exactly four. [Analytic Fredholm alternative and compact operator perturbation, Kato](https://www.maths.ed.ac.uk/~v1ranick/papers/kato1.pdf)

## Simultaneous transport of an inner collar obstacle

The form convergence above needs only \(V_m\subset H^1_0(Q)\) and eventual membership of every compactly supported smooth test, so it also applies to strictly contained perforated curtains. More precisely, fix a tuned smooth meridional disk \(\Omega\) with \(\epsilon>0\) as just constructed. Let smooth mirror-invariant closed inner meridian solids \(C_j\Subset\Omega\) lie within a collar of \(\partial\Omega\) of width tending to zero, and vary both walls by the same six ambient transports from the tuned parameter. On \(\Omega\setminus C_j\) all compactly supported tests of \(\Omega\) are eventually admissible, and all zero-extended form spaces are inside \(H^1_0(\Omega)\). The same shifted form proof, now based at the fixed tuned disk, applies with the fixed potential in (2). Hence the two shell cluster matrices and their entries' transport Jacobians converge locally to the tuned disk's. There are small common transports tending to the identity for which the shell has both exact doublets at \(65\), with the rank-six spectral map still invertible. Containment, exterior connectivity when present initially, and volumes tending to zero are preserved by the common ambient diffeomorphisms. In particular the construction supplies the exact spectral adjustment for curtains chosen by inward normal thickness and a smooth aperture. At a major radius chosen as above, no extra nonaxisymmetric modes occur after sufficiently small retunings of these shells. Indeed for fixed \(R\) all transported solids have radius at most a fixed \(R_{\max}\), and the cylindrical energy gives the lower bound \(n^2/R_{\max}^2\) in Fourier sector \(n\). Only finitely many nonzero sectors need be considered. For each, shifted resolvent convergence to the tuned solid retains its spectral gap about \(65\). Thus the shell also has full multiplicity four. This is a spectral statement. Far-field approximation after such a retuning requires a separate direct-problem estimate at the possible internal resonances. [Thin perforated collars and direct-field approximation](perforated-inner-approximation.md)

## A sphere-type outer solid and a two-window inner torus

The same fixed-energy outer construction can have the topology of a closed three-ball. Start from the tuned torus at a major radius where its full multiplicity is four. The six planar transports above can be chosen horizontal everywhere, as in the displayed formula for \(V_j\). Thus they preserve all height slices and act monotonically in the horizontal coordinate. The fixed torus meridian consequently meets each intermediate height in one interval \(a(z)<r<b(z)\), with \(a(z)>0\) and with \(a,b\) smooth and even near the equator. This holds because the rounded square has the analogous interval property before transport.

For a small \(h>0\), extend the radial material at \(|z|<h\) all the way to the axis, retaining the outer endpoint \(b(z)\). At \(h<|z|<2h\) replace the inner radius by
\[
                  a_h(z)=a(z)g\bigl((|z|-h)/h\bigr),
\]
where \(0<g\le1\) on \((0,1)\), \(g(t)=\sqrt t\) near \(0^+\), and \(g=1\) near \(1\) and beyond. Such a function is obtained by cutting off smoothly between \(\sqrt t\) and \(1\) inside \((0,1)\). At \(z=\pm h\) the axis point is on the new wall and all \(0<r<b(z)\) are inside the solid. For \(|z|\ge2h\) keep the original slices. Call the open solid \(E_h\). It contains the original torus, and its added material is inside the slab \(|z|<2h\).

The new wall is smooth at the axis. Near the upper pole its equation is \(r^2=a(z)^2(z-h)/h\), whose right side has nonzero \(z\)-derivative at \(h\). Solve smoothly for \(z\) as a function of \(x_1^2+x_2^2\) in Cartesian coordinates, and reflect for the lower pole. Elsewhere the unchanged meridian wall and the smooth radial graph join on their open agreement sets. Removing the segment on the rotation axis from the boundary of the meridian half-domain leaves a single embedded arc from one new pole to the other. Revolving its interior gives a cylinder closed by the two smooth caps, so the wall is an embedded sphere. Its exterior is connected by Jordan–Brouwer separation, and its bounded closed side is diffeomorphic to a closed three-ball by smooth Schoenflies in dimension three. The closed sets converge in Hausdorff distance to the original closed torus plus the equatorial disk \(z=0,\ r\le a(0)\). Indeed the added material lies in a shrinking slab with radial endpoints tending to \(a(0)\), and that disk is contained in every \(\overline E_h\). [Alexander's three-dimensional Schoenflies theorem](https://doi.org/10.1073/pnas.10.1.6)

For the spectra, work in Cartesian \(H^1_0\) on a common containing ball, by zero extension. This avoids a degenerate cylindrical gauge at the axis. The zero-extended form spaces on \(E_h\) have the following two limits. Every compactly supported smooth torus test is admissible on every \(E_h\) since the torus is contained there. Conversely, a bounded \(H^1\) sequence of zero-extended functions has subsequential weak \(H^1\) and strong \(L^2\) limits. Those limits vanish almost everywhere off the torus, since the added sets converge into a planar set of volume zero. The limiting functions are in \(H^1_0\) of the torus, by the zero trace characterization for its smooth wall. These statements also hold in each axisymmetric reflection parity by group projection.

Use the same six ambient transports on \(E_h\). If \(p_*\) is the tuned torus parameter, the maps are \(\Psi_q=\Phi_{p_*+q}\circ\Phi_{p_*}^{-1}\) in the meridian, lifted to Cartesian space and equal to the identity near the axis. They are affine in the new parameters \(q\) with smooth spatial coefficients, furnishing the holomorphic family needed for the form argument. The uniform shifted coercive estimates are unchanged. When taking a subsequence of solutions with weakly convergent inputs and strongly convergent parameters, the weak limit is in the torus form domain by the second limit property. Tests in that domain pass to the limit first on compactly supported smooth tests by the first property and then by density. The same argument proves locally uniform operator norm convergence of the shifted resolvents, now in the full Cartesian \(L^2\) space. The parity Riesz blocks and their derivatives converge to those at the tuned torus. The contraction argument again retunes the six entries to \(65I\) with parameters tending to zero and with invertible derivative at the retuned shapes. The full Riesz projection still has rank four because of the full-space norm-resolvent convergence. Thus a fixed sufficiently small \(h>0\) after retuning gives a smooth sphere-type outer solid with exact full multiplicity four, two in each axisymmetric parity, and six independent controls.

For this fixed outer solid, choose two disjoint rotational polar caps on its sphere boundary, interchanged by \(z\)-reflection and containing the two poles. Choose a smooth axisymmetric even function \(\phi\le1\) on the boundary that is negative inside the caps, positive outside their closures, and has simple transverse zero on each cap rim. In the inward normal collar, with \(p\) a boundary point and \(t\) the inward distance, use the inner obstacle
\[
                         (t-2\delta)^2<\delta^2\phi(p)
\]
for small \(\delta>0\). The inner obstacles are strictly contained and their volumes tend to zero. The defining relation has nonzero gradient on the boundary. At a point with \(\phi=0\) use the nonzero surface gradient of \(\phi\), and otherwise use the \(t\) derivative. Their meridians are smooth disks, based on the connected interval between the two cap rims, with centered inward normal fibers, and stay away from the axis for small \(\delta\). Revolving gives a smooth connected solid torus. The exterior of the inner obstacle is connected. Each point outside its occupied fibers in the collar can exit towards the outer or the inner side along that fiber, and either polar window connects the two sides. The deep core of the outer solid remains connected for small inward offsets by the tubular collar. The shell between the walls is likewise connected via the windows.

Variation of both walls by the six common ambient transports preserves the topology and the two mirrored windows. Its shell form spaces are inside the fixed outer form domain before transport, and every compactly supported outer test is eventually admissible as \(\delta\to0\). Thus the shell retuning of the preceding section applies in Cartesian space as well, preserving the exact two doublets and full multiplicity four for thin two-window inner tori. Each inner torus is strictly inside its own transported sphere-type outer solid. This gives the same spectral geometry with a sphere boundary outside and a torus boundary inside.
