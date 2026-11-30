# A relative far-field factorization through a resonant shell

Fix smooth bounded sound-soft obstacles \(D_i\Subset D_o\) with connected exteriors, write \(\Gamma=\partial D_o\), and set \(\Omega=D_o\setminus\overline D_i\). Let \(\nu\) point out of \(D_o\). Use the outgoing convention \(\Phi_k(x,y)=e^{ik|x-y|}/(4\pi|x-y|)\) and \(w(r\omega)=r^{-1}e^{ikr}(w^\infty(\omega)+O(r^{-1}))\). The results below hold at the Dirichlet eigenvalues of the shell, including multiple ones.

## A bounded interface operator at resonance

Write \(X=H^{-1/2}(\Gamma)\), \(X'=H^{1/2}(\Gamma)\), with duality \(\langle f,p\rangle_\Gamma\) linear in \(f\). For \(p\in X\) let \(w_p\) be the outgoing solution in the exterior of \(D_i\) of
\[
 (-\Delta-k^2)w_p=p\,\delta_\Gamma,\qquad w_p|_{\partial D_i}=0.
\]
It is continuous in trace on \(\Gamma\). Its normal derivative on the shell side minus that on the outer exterior side equals \(p\). Put \(A(k)p=w_p|_\Gamma\). This is the trace of the inner exterior Dirichlet Green single layer on \(\Gamma\).

There is a direct expression using free kernels and only the nonsingular exterior combined-field inverse on the inner boundary. Denote single-layer operators from \(\partial D_a\) to \(\partial D_b\) by \(V_{ba,k}\), with analogous notation \(K_{ba,k}\) for double layers. For the diagonal \(K_{ii,k}\) use the principal value boundary operator. For any fixed real \(\eta\ne0\),
\[
 A(k)=V_{oo,k}-
  (K_{oi,k}-i\eta V_{oi,k})
  (\tfrac12 I+K_{ii,k}-i\eta V_{ii,k})^{-1}V_{io,k}.
 \tag{1}
\]
Indeed the free single layer on \(\Gamma\) gives the required jump. The second term cancels its trace on \(\partial D_i\) without changing that jump. The inner combined-field operator is invertible for every real \(k>0\), and both off-diagonal layer operators have smooth kernels by strict separation. The Helmholtz single layer on the closed outer surface differs compactly from the coercive Laplace single layer \(V_{oo,0}:X\to X'\). Thus \(A\) is Fredholm of index zero. Formula (1) also gives real-analytic dependence on \(k\) locally for real \(k>0\), by the fixed-surface kernel dependence and analytic inversion of the combined-field operator. [Colton–Kress, Theorem 2.5 and its combined-field operator](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=10) · [Albicker–Griesmaier, Section 3, layer factorizations and compact corrections](https://publikationen.bibliothek.kit.edu/1000123682/87679145#page=7)

Let \(G:X'\to L^2(S^2)\) send exterior Dirichlet data on \(\Gamma\) to its outgoing far field, and let \(Q_o\) send an incident density to the outward Neumann trace of the outer total field. For given incident data, form the field equal to \(u_i\) in the shell and \(u_i-u_o\) in the exterior of \(D_o\). These pieces have the same trace on \(\Gamma\), and their derivative jump is \(Q_o g\). They therefore give \(w_{Q_o g}\) by uniqueness of the outgoing inner problem. Consequently,
\[
 u_i|_\Gamma=A Q_o g,\qquad F_i-F_o=G A Q_o. \tag{2}
\]
In particular, (1) evaluates the residual for the actual plane wave using the physical outer normal trace. The first term \(V_{oo,k}Q_o\delta_d\) is the incident plane wave on \(\Gamma\) by the exterior representation and trace. The correction in (1) is evaluated using only the separated kernels and the inner combined-field solve. No resonant shell Dirichlet-to-Neumann map is needed.

## Reciprocity, flux, and the exact matching kernel

Take \(c=2\pi/(ik)\) and \(S_o=I+c^{-1}F_o\). Define \(G^\dagger\) by \(\langle f,G^\dagger h\rangle_\Gamma=(Gf,h)_{L^2(S^2)}\). For smooth incident density \(g\), the outer total field has outgoing spherical coefficient \(c S_o g\) and incoming coefficient \(-c g(-\omega)\). Apply Green's identity in the outer exterior to \(\overline{u_o[g]}\) and the outgoing solution of Dirichlet data \(f\). The boundary term on \(\Gamma\) is \(+\langle f,Q_o g\rangle_\Gamma\) because the truncated exterior normal is \(-\nu\). At infinity the outgoing coefficient of \(u_o[g]\) contributes \(-4\pi(G f,S_o g)\) after conjugation, since \(2ik\overline c=-4\pi\). The other pair of outgoing terms cancels. Therefore
\[
 Q_o=4\pi G^\dagger S_o,\qquad
 B:=(F_i-F_o)S_o^*=4\pi G A G^\dagger. \tag{3}
\]
The equalities extend to \(L^2\) by continuity. The kernel identities also apply to a point incidence, by applying the smooth angular kernels to \(\delta_d\). [Colton–Coyle–Monk, the scattering normalization and unitarity](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf#page=24) · [Spherical expansion for a smooth Herglotz density](time-reversal.md#the-corrected-incidence-is-an-involution)

Taking the imaginary part of the Green energy identity for \(w_p\), with the source paired with \(\overline{w_p}\), gives
\[
 \operatorname{Im}\langle A p,p\rangle_\Gamma=k\|G A p\|_{L^2(S^2)}^2. \tag{4}
\]
The orientation follows from the negative sign on \(-\int_{S_R}\overline{w_p}\partial_r w_p\) in the energy identity. Exterior Dirichlet uniqueness and Rellich make \(G\) injective. The adjoint \(G^\dagger\) is also injective. Otherwise (3) would give \(Q_o g=0\) for \(g=S_o^*h\ne0\), and zero Dirichlet data and Cauchy uniqueness would force \(u_o[g]=0\) outside. The entire incident Herglotz field would then be outgoing, hence zero by free-space uniqueness, which makes \(g=0\) by injectivity of the Fourier representation.

In fact \(\ker A\) is exactly the space \({\cal T}_\lambda\) of outer Neumann traces of shell Dirichlet eigenfunctions at \(\lambda=k^2\). If \(A p=0\), exterior uniqueness makes \(w_p=0\) on the outer side. Its shell restriction is a zero-Dirichlet eigenfunction with outer Neumann trace \(p\). Conversely, extending such an eigenfunction by zero outside gives an outgoing inner-exterior solution with precisely this derivative jump. The two constructions are inverse. There is no missing kernel from shell components, because a shell solution with zero jump extends to a homogeneous outgoing solution in the inner exterior and must vanish.

In particular, a plane incidence matches if and only if \(Q_o\delta_d\in{\cal T}_\lambda\). For square-integrable incidence, \(\ker B=(G^\dagger)^{-1}{\cal T}_\lambda\). Relative optical positivity is exact, since \(I+(ik/(2\pi))B=S_iS_o^*\) is unitary and hence \(\operatorname{Im}B=(k/(4\pi))B^*B\). This positivity vanishes precisely on already matching data. Strict positivity of the Laplace layer and compactness of the correction imply positivity of \(\operatorname{Re}\langle A p,p\rangle_\Gamma\) on a finite-codimensional subspace of \(X\), and consequently positivity of \(\operatorname{Re}(B h,h)\) on a finite-codimensional subspace of \(L^2\). This leaves open whether the particular Cauchy trace \(Q_o\delta_d\) is in the exceptional space.

At a fixed shape and \(k\), let \(J:X\to X'\) be the Riesz identification for the displayed pairing. The positive imaginary part of \(\widetilde A=J^{-1}A\) gives \(\ker\widetilde A=\ker\widetilde A^*\). Indeed a vector in either kernel has zero imaginary quadratic form, so the positive imaginary operator itself annihilates it. Thus the restriction of \(\widetilde A\) to \({\cal T}_\lambda^\perp\) is boundedly invertible onto that complement. In particular
\[
 \|A p\|_{X'}\asymp\operatorname{dist}_{X}(p,{\cal T}_\lambda).
\]
The constants depend on the pair and frequency. This is a boundary residual estimate. The far-field map \(G\) is compact, so it does not give the same estimate in far-field norm on the full infinite-dimensional complement.

## The full crossing form at a multiply resonant value

Use \(\lambda=k^2\) as parameter. At \(\lambda_0>0\) let \(p,q\in\ker A(\lambda_0)\), and let \(v_p,v_q\) be the corresponding shell eigenfunctions. The derivative of \(w_p\) with \(p\) fixed satisfies \((\Delta+\lambda_0)\dot w_p=-v_p\) on the shell and has outer trace \(A'(\lambda_0)p\), with zero inner trace. Green's identity with \(\overline{v_q}\) yields
\[
 \big\langle A'(\lambda_0)p,q\big\rangle_\Gamma
   =\int_\Omega v_p\overline{v_q}\,dx. \tag{5}
\]
Both minus signs cancel, one from the differentiated PDE source and the other from the boundary term against the zero-Dirichlet test. The form is positive definite on the entire kernel.

In the orthogonal decomposition \(X={\cal T}_{\lambda_0}\oplus{\cal T}_{\lambda_0}^\perp\), the \(00\)-block of \(\widetilde A(\lambda)\) is \((\lambda-\lambda_0)C+O((\lambda-\lambda_0)^2)\), where \(C\) is the positive definite form (5) in the Riesz coordinates. The off-diagonal blocks are \(O(|\lambda-\lambda_0|)\). The \(11\)-block remains invertible. The Schur complement shows a first-order inverse pole supported on the kernel, with leading block \((\lambda-\lambda_0)^{-1}C^{-1}\). This controls how the whole resonant eigenspace is crossed, including arbitrary multiplicity.

On \(\ker B(\lambda_0)\), both outer derivative terms of the factorization derivative vanish under pairing, giving
\[
 (B'(\lambda_0)h,j)_{L^2}=
   4\pi\int_\Omega v_{G^\dagger h}\overline{v_{G^\dagger j}}\,dx
   \qquad(h,j\in\ker B(\lambda_0)).
\]
Thus the far-field crossing form on its finite-dimensional matching subspace is positive definite as well. No isolation of zero in the spectrum of the compact operator \(B\) is required for this compressed identity. At the boundary-operator level, changing a matching incident density cannot cancel the first-order change from a nonzero frequency derivative at fixed shapes: its contribution lies in the range of \(\widetilde A(\lambda_0)\), orthogonal to the positive kernel block (5). [Fixed-incidence derivative pairing](trace-perturbation.md#frequency-derivative-at-a-hypothetical-match)

## An incident-independent range test at a fixed resonant shell

The factorization gives a boundary spectral test that can use one parity at a time. With \(J\) as above, let \(\widetilde G=GJ:X\to L^2(S^2)\). It is compact and injective with dense range, so its nonzero singular pairs have \(\widetilde G\psi_m=\sigma_m\varphi_m\), \(\widetilde G^*\varphi_m=\sigma_m\psi_m\), with both systems complete. In particular \(\widetilde G^*=G^\dagger\). For a finite-dimensional candidate trace space \({\cal T}\subseteq{\cal T}_\lambda\), set
\[
 M_N[p]=\sum_{m=1}^N \sigma_m^{-2}|(p,\psi_m)_X|^2,\qquad p\in{\cal T}.
\]
The singular expansion makes \(p\in\operatorname{ran}G^\dagger\) equivalent to \(\sup_N M_N[p]<\infty\). In finite dimensions the following uniform criterion is equivalent to \({\cal T}\cap\operatorname{ran}G^\dagger=\{0\}\):
\[
 \lim_{N\to\infty}\min_{\substack{p\in{\cal T}\\\|p\|_X=1}}M_N[p]=+\infty .
\]
For the converse direction, a bounded sequence of minima gives convergent unit minimizers along a subsequence. Each fixed partial sum is continuous and is bounded by the later sums, so the limit unit vector has bounded full sum. An empty trace sector is already disjoint.

For common axial and mirror symmetry the invariant even and odd sectors can be used separately in this test. A hypothetical pure axial plane-wave match produces a nonzero smooth matched density in each sector by corrected time reversal of the associated standing incidence. Its outer Neumann trace is nonzero by Cauchy uniqueness and is in \({\cal T}_\lambda\cap\operatorname{ran}G^\dagger\) by (3). Thus divergence of the minimum in either sector rules out that pure plane-wave match, even when neither shell sector is simple. This is a fixed-pair criterion. Its divergence is a spectral condition that must be established for the prescribed obstacles. [Time reversal in both standing sectors](time-reversal.md#the-corrected-incidence-is-an-involution)

## An exact limit of the range argument

Even smooth incident Herglotz densities can match through the kernel in (3) with **nonzero** common scattered fields. For concentric sound-soft balls of radii \(a\) and \(b=a+\pi/k\), take incident field \(j_0(kr)=\sin(kr)/(kr)\), the Herglotz wave of constant density \(1/(4\pi)\). If \(\sin(ka)\ne0\), the inner total field
\[
 u_a(r)=e^{-ika}\frac{\sin(k(r-a))}{kr}
\]
vanishes also at \(r=b\). The scattered wave \(-\sin(ka)e^{ik(r-a)}/(kr)\) is nonzero and satisfies the outer scattering conditions with the same incidence, so the full far fields agree.

The same construction gives a matching space of arbitrarily large dimension for smooth incidence. In degree \(\ell\) take \(a\) with \(j_\ell(ka)\ne0\) and choose \(b>a\) at a later zero of
\[
 j_\ell(kr)y_\ell(ka)-y_\ell(kr)j_\ell(ka).
\]
This radial real combination is nontrivial and oscillates at infinity, so such \(b\) exists. The total field for each of the \(2\ell+1\) incident spherical harmonics has that radial factor up to a nonzero scalar. Hence all those channels match, each with nonzero outgoing coefficient. In particular the range condition in (3) may fail transversality in arbitrary dimension even in concentric geometry. These incident waves are smooth Herglotz waves. The single plane wave uses a point mass in direction and contains all angular degrees. [DLMF, plane-wave expansion and spherical Hankel functions](https://dlmf.nist.gov/10.60.E7) · [DLMF, leading spherical Bessel asymptotics](https://dlmf.nist.gov/10.52)

For physical plane incidence and a spherical reference obstacle, the analytic continuation of the Mie series gives separate restrictions, including the center-pole obstruction when the comparison exterior contains the ball center. [Spherical reference obstacle](ball-reference.md)
