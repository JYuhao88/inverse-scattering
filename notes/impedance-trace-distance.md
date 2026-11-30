# Recovering the physical shell trace distance by impedance solves

Let \(D\Subset O\) be bounded smooth sound-soft obstacles with connected exteriors, and write \(\Omega=O\setminus\overline D\), \(\Gamma=\partial O\) and \(\Gamma_i=\partial D\). Fix \(k>0\), write \(\lambda=k^2\), and use the outer obstacle normal on \(\Gamma\). Let \(g=\partial_\nu u_O\) be its **physical total-field** Neumann trace for the prescribed incident wave. Let \(T\subset L^2(\Gamma)\) be the complex space of outer normal traces of Dirichlet shell eigenfunctions at \(\lambda\). The construction applies in the full complex space or separately in an invariant parity sector. This includes exactly two real resonant modes in each of the two axial standing sectors.

For \(\tau>0\), solve the bounded shell problem
\[
 (\Delta+\lambda)v_\tau=0,\qquad
 v_\tau|_{\Gamma_i}=0,\qquad
 (\partial_\nu-i\tau)v_\tau|_\Gamma=g ,
 \qquad f_\tau=v_\tau|_\Gamma .
 \tag{1}
\]
Then the exact trace distance is
\[
 \boxed{\qquad
 \tau^2\|f_\tau\|_{L^2(\Gamma)}^2
         \ \nearrow\ \operatorname{dist}_{L^2(\Gamma)}(g,T)^2
               \quad \text{as }\tau\to\infty .
 \qquad}
 \tag{2}
\]
For each fixed \(\tau>0\), \(f_\tau=0\) is already equivalent to the physical match for this incidence. A finite homogeneous trial \(w\), vanishing on \(\Gamma_i\), gives the certified lower bound
\[
 \boxed{\qquad
 \operatorname{dist}_{L^2(\Gamma)}(g,T)\ge
 \tau\|w|_\Gamma\|_{L^2(\Gamma)}
       -\|g-(\partial_\nu-i\tau)w|_\Gamma\|_{L^2(\Gamma)} .
 \qquad}
 \tag{3}
\]
The constant in (3) is independent of the shell eigenvalues and their multiplicities. The trace \(g\) can be computed from the fixed outer scattering problem or determined from its exact far field by Rellich and continuation. Formula (3) requires the physical trace or a certified approximation to it.

## Why the mixed problem stays invertible

Use the \(H^1(\Omega)\) form domain with zero inner trace. The form for (1) is
\[
 \int_\Omega(\nabla v\cdot\nabla\overline\phi-\lambda v\overline\phi)
      -i\tau\int_\Gamma v\overline\phi.
\]
It is a compact perturbation of the coercive form with volume term \(+\int_\Omega v\overline\phi\), by the compact volume and \(L^2\) boundary embeddings on a bounded smooth domain. For a homogeneous solution the imaginary part forces zero outer trace. The Robin equation then gives zero outer normal derivative. Boundary Cauchy uniqueness forces vanishing on every shell component that meets an open outer boundary patch. Every component does so, since a path from it to infinity in the connected inner exterior has a first exit from \(O\), and the strict wall separation gives an outer patch at that exit. Consequently both signs of \(i\tau\) give uniquely solvable problems for \(g\in L^2(\Gamma)\). The normal derivative on \(\Gamma\) is understood initially as a weak trace. Equation (1) puts it in \(L^2(\Gamma)\).

If \(f_\tau=0\), \(v_\tau\) is a shell Dirichlet eigenfunction or zero, with outer normal trace \(g\). Conversely any shell mode with that normal trace solves (1) and has zero outer trace. The standard shell Cauchy matching criterion glues the shell mode to the physical outer total field, proving the claimed equivalence to far-field equality. In particular, this argument does not use the Dirichlet inverse at \(\lambda\) in either solid. [Shell Cauchy matching and exterior gluing](meridian-trace-ode.md) · [Dirichlet and impedance uniqueness via Green's identity, Colton–Kress, Theorem 2.5 proof](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=11)

## The operator behind the distance

On the complex Hilbert space \(\mathcal H=L^2(\Gamma)\), consider the Dirichlet-to-Neumann relation \(\mathcal A\) of all pairs \((f,b)=(v|_\Gamma,\partial_\nu v|_\Gamma)\) with \(v\in H^1(\Omega)\), \((\Delta+\lambda)v=0\), \(v=0\) on \(\Gamma_i\), and \(b\in\mathcal H\). Its multivalued part, the set of \(b\) for which \((0,b)\in\mathcal A\), is exactly \(T\). The second Green identity shows symmetry and gives \(f\perp T\) for every \((f,b)\in\mathcal A\). Trace regularity and the compact Dirichlet resolvent make \(T\) finite-dimensional with smooth elements. If \(f\in C^\infty(\Gamma)\cap T^\perp\), any smooth lift \(\widetilde f\) vanishing on the inner wall has \((\Delta+\lambda)\widetilde f\) orthogonal to the Dirichlet eigenspace by Green's identity. Hence the homogeneous Helmholtz Dirichlet problem with those traces is solvable after adding a zero-trace correction, by Fredholm. Its solution is smooth. These \(f\)'s are dense in \(T^\perp\), by smooth approximation and subtraction of the finite-dimensional projection onto \(T\).

Thus the operator part of \(\mathcal A\) is a densely defined symmetric operator \(S\) on \(T^\perp\), given by \(Sf=P_{T^\perp}b\) for \((f,b)\in\mathcal A\). The definition is single-valued because two possible \(b\)'s differ by \(T\). Both \(S-i\tau\) and \(S+i\tau\) are onto \(T^\perp\), by the two Robin problems above. The usual resolvent criterion for a symmetric operator then makes \(S\) selfadjoint. Equivalently the relation is the graph of \(S\) plus its vertical subspace \(\{0\}\times T\). This is the mixed-wall variant of the Dirichlet-to-Neumann relation at a real Dirichlet eigenvalue. [Behrndt–ter Elst, Proposition 4.1 and Theorem 5.9](https://arxiv.org/pdf/1403.3167#page=17)

With \(h=P_{T^\perp}g\), (1) consequently gives \(f_\tau=(S-i\tau)^{-1}h\). If \(d\mu_h\) is the spectral measure of \(S\) at \(h\), then
\[
 \tau^2\|f_\tau\|^2
    =\int_{\mathbb R}\frac{\tau^2}{s^2+\tau^2}\,d\mu_h(s).
\]
The integrands increase to one and lie between zero and one, which proves (2). For \(h\in\operatorname{dom}S\) there is also a squared-distance error bound
\[
 0\le \operatorname{dist}(g,T)^2-\tau^2\|f_\tau\|^2
       \le \tau^{-2}\|S h\|^2 .
 \tag{4}
\]
Smooth physical traces satisfy the domain condition by the preceding compatibility argument and smoothness of the elements of \(T\). The quantity on the right of (4) is a separate bound to be enclosed if an upper error estimate is needed.

For several physical Neumann quadratures \(g_j\), let \(f_{\tau,j}\) be their Robin traces. Polarization gives increasing positive semidefinite matrices in the Loewner order,
\[
 \big(\tau^2(f_{\tau,i},f_{\tau,j})\big)_{ij}\ \nearrow\
        \big((P_{T^\perp}g_i,P_{T^\perp}g_j)\big)_{ij},
\]
where the boundary inner product may be taken linear in its second argument. This recovers, for example, the entire residual Gram matrix of the two physical real quadratures in a double standing sector. The underlying Robin problems preserve the axial and mirror subspaces whenever the walls do.

## An a posteriori test with exact homogeneous trials

Let \(w\in H^1(\Omega)\) solve Helmholtz in the shell with zero inner trace and with outer normal trace in \(L^2(\Gamma)\). Set \(r=g-(\partial_\nu-i\tau)w|_\Gamma\) and \(e=v_\tau-w\). The error solves the same homogeneous equation and inner condition with Robin data \(r\). The imaginary part of the first Green identity gives
\[
 \tau\|e|_\Gamma\|^2=-\operatorname{Im}\int_\Gamma r\,\overline e
       \le\|r\|\,\|e|_\Gamma\|,
 \qquad\text{hence}\qquad
 \tau\|e|_\Gamma\|\le\|r\|.
\]
Combining the triangle inequality with the lower side of (2) proves (3). In particular \(\tau\|w|_\Gamma\|>\|r\|\) excludes a match at that specified \(k\). If the norm of the physical trace error is at most \(\epsilon\), one may use the computed Neumann trace in \(r\) and subtract \(\epsilon\) from the right side of (3). Validated lower and upper quadratures of the two norms suffice. An approximate PDE trial with an uncontrolled interior residual does not satisfy this argument.

## Finite trial spans with complete diagnostic power

There is a complete source family with exactly zero inner Dirichlet data. Choose any nonempty open source window \(W\subset\mathbb R^3\setminus\overline O\). For \(y\in W\), take the outgoing Dirichlet Green function \(G_D(x,y)\) of the **inner exterior** evaluated at \(x\in\Omega\). Each trial solves the homogeneous shell equation and vanishes on \(\Gamma_i\). It can be constructed by taking the free point-source field and cancelling its inner wall trace with an outgoing Dirichlet solve on the inner obstacle. The same combined-field operator on the inner boundary is used for all \(y\). The point-source singularity stays outside the trial region. [Inner-exterior Green layer and combined-field correction](relative-factorization.md#a-bounded-interface-operator-at-resonance)

The Robin traces
\[
 b_y=(\partial_\nu-i\tau)_xG_D(x,y)|_{\Gamma}
\]
have dense complex span in \(L^2(\Gamma)\). To prove this, let \(h\) be orthogonal to all of them and form the inner-exterior combined potential
\[
 V(y)=\int_\Gamma
    [\partial_{\nu_x}G_D(y,x)-i\tau G_D(y,x)]\,\overline{h(x)}\,dS_x .
\]
Reciprocity without conjugation gives \(V=0\) on \(W\), hence throughout the connected outer exterior by unique continuation. Near \(\Gamma\), the correction in \(G_D\) to the free kernel is smooth by strict separation. The usual free layer jumps therefore apply. The exterior trace equation for \(V\) is the half-identity plus single- and double-layer boundary operators of order \(-1\), along with the smooth correction. It gives smoothness of \(h\) by iteration in Sobolev spaces. The exterior minus shell value jump is \(\bar h\), and the exterior minus shell normal derivative jump is \(i\tau\bar h\). Since \(V\) is zero outside, its shell Robin trace \((\partial_\nu-i\tau)V\) is zero. It also vanishes on the inner wall by the Dirichlet Green kernel. Uniqueness for (1) gives zero in the shell, and the value jump gives \(h=0\). [Colton–Kress, combined-layer jumps and the sign in the impedance uniqueness proof, PDF p. 11](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=11)

One can also use the inner obstacle's physical total fields \(u_D(\cdot;d')\) for trial incidences \(d'\) in any nonempty open angular aperture. Mixed reciprocity for the inner Green function reads \(G_D^\infty(\omega,x)=u_D(x;-\omega)/(4\pi)\). To see the normalization, scale \(G_D(\cdot,R\omega)\) by \(Re^{-ikR}\). Its free incident term tends to \(e^{-ik\omega\cdot x}/(4\pi)\) on fixed compact sets with derivatives. The fixed inner combined-field solve preserves that convergence away from the inner wall. Green reciprocity then identifies the same limit as the outgoing coefficient for source \(x\) and observation \(\omega\). The first derivatives in \(x\) converge on the separated outer wall as well. If \(h\) annihilates the Robin traces of these plane-incidence trials, the combined potential \(V\) has zero far field on the antipodal aperture by this identity. Analyticity in observation, Rellich's lemma and the same jump argument again give \(h=0\). These trial illuminations are forward solves for the prescribed inner geometry. The measured data remain the single physical trace \(g\) in (1). [Mixed reciprocity and its normalization, Colton–Kress §3](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

For nonmatching data and any fixed \(\tau>0\) one has \(f_\tau\ne0\). Take a finite combination \(w\) of these sources with Robin residual norm less than \(\tfrac12\tau\|f_\tau\|\), possible by density. The error estimate then implies that the right side of (3) is strictly positive. More generally, for every fixed \(\tau\) the supremum of the right side of (3) over finite combinations equals \(\tau\|f_\tau\|\), by approximation and the error estimate. One may project the trial span onto a rotation or parity sector when the physical data lie there, since the projection preserves density in that subspace and commutes with the two traces. This yields a complete finite-trial exclusion for exact \((2,2)\) as well as other multiplicities. Its completeness concerns the existence of a positive finite witness at each nonmatch. It gives no fixed bound on the source count or an unconditional exclusion of all doubly resonant pairs.

[ImpedanceTraceDistance](../InverseScattering/ImpedanceTraceDistance.lean) proves the scalar spectral integral convergence, monotonicity, second-moment error bound, and the trial lower bound allowing measurement error. The selfadjoint mixed Dirichlet-to-Neumann identification is the analytic step above.
