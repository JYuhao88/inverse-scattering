# Two-wall density transfer

Let \(D_i\Subset D_o\) be bounded connected smooth solids in \(\mathbb R^3\), with connected exteriors and outward solid normals \(\nu_j\) on \(\Gamma_j=\partial D_j\). Fix \(k>0\). Use fundamental solutions \(\Phi^\pm(x,y)=e^{\pm ik|x-y|}/(4\pi|x-y|)\) for \(-\Delta-k^2\), their single layers \(S_j^\pm\), and the interior potentials \(P_j^\pm=S_j^\pm|_{D_j}\).

## The transfer maps

On smooth densities, \(P_j^\pm\) is a bijection onto the smooth interior Helmholtz solutions up to the wall. For a given such solution \(u\), solve the same-sign exterior Dirichlet problem with boundary value \(u|_{\Gamma_j}\). The interior and exterior fields glue continuously, with source density
\[
g=\partial_{\nu_j}u-\Lambda_j^\pm(u|_{\Gamma_j}),
\]
where \(\Lambda_j^\pm\) is the same-sign exterior Dirichlet-to-Neumann map in the direction \(\nu_j\). The glued field equals \(S_j^\pm g\) by whole-space radiating uniqueness. If \(P_j^\pm g=0\), exterior Dirichlet uniqueness first gives zero exterior field, and the normal jump gives \(g=0\). This uses exterior Dirichlet uniqueness and therefore applies also at Dirichlet eigenvalues of the solid. The incoming result follows by conjugation. See [the acoustic direct problem and jump relations](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf) and [the boundary-generator conventions](boundary-generators.md).

With \(R_i\) denoting interior restriction, define
\[
K_{i\leftarrow o}^\pm=(P_i^\pm)^{-1}R_iP_o^\pm.
\]
In particular,
\[
 K^\pm g
 =\partial_{\nu_i}(S_o^\pm g)|_{\Gamma_i}
 -\Lambda_i^\pm((S_o^\pm g)|_{\Gamma_i}).
\]
The wall separation makes the two outer-to-inner traces smoothing, and the smooth-wall exterior Dirichlet-to-Neumann map takes \(H^{s+1}\) to \(H^s\). Hence this formula extends \(K^\pm\) continuously from \(L^2(\Gamma_o)\), or \(H^{-1/2}(\Gamma_o)\), into every Sobolev space on \(\Gamma_i\). It is compact into \(L^2(\Gamma_i)\). Injectivity follows from unique continuation in the connected solid \(D_o\), followed by injectivity of \(P_o^\pm\). In the weak density class the latter uses continuity of the \(H^{1/2}\) trace and the \(H^{-1/2}\) normal jump of the locally \(H^1\) single layer.

For three nested walls, successive transfers of a fixed sign compose to the direct transfer by restriction. For a constant direction \(a\), let \(\mathcal D^\pm_{j,a}=(P_j^\pm)^{-1}\partial_aP_j^\pm\) on smooth densities, as in [the boundary-generator construction](boundary-generators.md). Differentiation commutes with restriction, so
\[
 K^\pm\mathcal D^\pm_{o,a}
 =\mathcal D^\pm_{i,a}K^\pm .
\]
The same holds for every finite derivative word and polynomial in those operators, throughout with one choice of sign.

## The kernel is exactly the shell trace space

Put \(\Omega=D_o\setminus\overline{D_i}\). For a Dirichlet \(k^2\)-eigenfunction \(v\in H^1_0(\Omega)\), denote its two normal traces by \(N_j(v)=\partial_{\nu_j}v\). Both normals point out of their respective solids. Extending \(v\) by zero gives a field \(V\) with
\[
(-\Delta-k^2)V=N_o(v)\delta_{\Gamma_o}-N_i(v)\delta_{\Gamma_i}.
\]
This yields \(V=S_o^\pm N_o(v)-S_i^\pm N_i(v)\) for each sign by whole-space radiation uniqueness. Restriction to \(D_i\) gives \(N_i(v)=K^+N_o(v)=K^-N_o(v)\).

Write \(T_o,T_i\) for the full complex outer and inner trace images of this eigenspace and \(J=K^+-K^-\). Then
\[
 \ker J=T_o,\qquad K^+T_o=K^-T_o=T_i.
\]
For the converse, take \(Jg=0\) and put \(W^\pm=S_o^\pm g-S_i^\pm K^\pm g\). Both fields vanish in \(D_i\). Their distributional sources coincide, so \(W^+-W^-\) is an entire Helmholtz field. It vanishes in \(D_i\) and thus everywhere. The common field is both outgoing and incoming outside \(D_o\), hence vanishes there by Rellich uniqueness. For example, the two far-field expansions give equality of the two amplitudes along radii with \(e^{2ikr}=1\), and their negatives along radii with \(e^{2ikr}=-1\), forcing both amplitudes to zero. The common field has continuous Sobolev trace across the walls and its restriction to \(\Omega\) belongs to \(H^1_0(\Omega)\). Smooth Dirichlet boundary regularity and the jumps now recover \(N_o=g\) and \(N_i=K^\pm g\). This also proves the kernel identity in \(L^2\) and \(H^{-1/2}\) since an element of either kernel is automatically smooth.

Complex conjugation interchanges \(K^+\) and \(K^-\). In particular, a real outer density is a real shell normal trace precisely when its outgoing transfer is real. The same test applied to the real and imaginary parts recovers the complex trace space.

## Far-field identity and the physical incidence

Normalize the outgoing single-layer amplitude and the Herglotz wave by
\[
 F_jg(\omega)=\frac{1}{4\pi}\int_{\Gamma_j}e^{-ik\omega\cdot y}g(y)\,dS_y,
 \qquad
 H_h(x)=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,dS_\omega .
\]
The identity \(\int_{S^2}e^{ik\omega\cdot r}dS_\omega=4\pi\sin(k|r|)/(k|r|)\) gives \(S_j^+-S_j^-=(ik/(2\pi))H_{F_j}\). Using the transfer identity on \(D_i\) yields
\[
\begin{aligned}
 P_i^-Jg
 &= (S_o^+-S_o^-)g|_{D_i}-(S_i^+-S_i^-)K^+g|_{D_i}\\
 &= \frac{ik}{2\pi}H_{F_og-F_iK^+g}|_{D_i}.
\end{aligned}
\]
The Herglotz wave determines its density by entire unique continuation and injectivity of the Fourier transform of a finite measure. Thus the discrepancy \(Jg\) vanishes exactly when the transferred outgoing layers have identical far fields.

For the actual outgoing sound-soft total Neumann trace \(q_j^+\) under an incident plane wave \(I\), one has \(P_j^+q_j^+=I|_{D_j}\). Indeed, glue \(I\) inside the solid to minus the scattered field outside, so the jump is \(q_j^+\). Hence \(K^+q_o^+=q_i^+\). With the physical far fields \(A_j\), one has \(F_jq_j^+=-A_j\), and the identity above becomes
\[
 P_i^-Jq_o^+=-\frac{ik}{2\pi}H_{A_o-A_i}|_{D_i}.
\]
In particular the actual outer trace belongs to \(T_o\) exactly at a physical match. The incoming analogue uses the incoming physical outer trace as input to \(K^-\).

## Wall tests and conditioning

For a fixed sign, injectivity and the trace identity give \(g\in T_o\) if and only if \(K^\pm g\in T_i\). For any derivative word, testing its outer density for membership in \(T_o\) is exactly equivalent to testing the corresponding word on \(K^\pm g\) for membership in \(T_i\). Thus those two leakage zero tests carry the same information once the input is transferred. Orthogonal projections onto the two trace spaces can have different behavior, since \(K^\pm\) is generally not an isometry.

In the \(L^2\) norms, the transferred distance is bounded above by \(\|K^\pm\|\operatorname{dist}(g,T_o)\). A global reverse bound with a positive constant fails. An orthonormal sequence in \(T_o^\perp\) has outer distance one, while compactness sends its transferred norms to zero. On the finite-dimensional trace space itself, transfer is a linear isomorphism and its inverse is bounded for the fixed pair.

[BoundaryDensityTransfer](../InverseScattering/BoundaryDensityTransfer.lean) proves that an injective intertwining map preserves and reflects the finite derivative tests, and identifies the resulting descending subspaces. The two-wall layer representation and its exact physical kernel above are paper proofs.
