# Finite matching frequencies for a fixed positively curved convex pair

Let \(D_1,D_2\subset\mathbb R^3\) be distinct bounded convex sound-soft solids with \(C^\infty\) boundaries and strictly positive principal curvatures. For one traveling plane wave \(e^{ikd\cdot x}\), write \(A_j(k,d,\omega)\) for the complete complex outgoing far field in convention \(e^{ikr}A_j/r\). There is \(K<\infty\), depending only on the pair, such that no complete far fields match for \(k\ge K\), for **any** real unit incidence direction \(d\). The whole set of matching experiments \((k,d)\in(0,\infty)\times S^2\) is finite. The pair need not be nested. This is a paper proof using continuum scattering and Dirichlet spectral theory.

A [separate support-plane proof](union-support-first-hit.md) gives finiteness for any two smooth strictly star-shaped solids, even with flat or nonconvex patches. The specular calculation below also treats the size of the high-frequency far-field difference for positively curved pairs.

## Uniform nonforward specular formula

Use the support function \(h_D(n)=\max_{\overline D}x\cdot n\) and put \(n=(\omega-d)/|\omega-d|\) at \(\omega\ne d\). The point \(p=p_D(n)\) is the unique point of this outward normal, with Gaussian curvature \(\mathcal K_D(p)>0\). The reflected phase and leading amplitude are
\[
 \Phi_D(d,\omega)=(d-\omega)\cdot p=-|\omega-d|h_D(n),
 \qquad
 A_D(k,d,\omega)=-\tfrac12\mathcal K_D(p)^{-1/2}e^{ik\Phi_D(d,\omega)}
                 +o(1).
 \tag{1}
\]
The leading specular formula goes back to Majda. In the opposite outgoing time convention Petkov and Stoyanov give the pointwise formula by the same stationary phase calculation. Only the common nonzero constant and positive magnitudes of the amplitudes matter below. [Majda, *High frequency asymptotics for the scattering matrix and the inverse problem of acoustical scattering*](https://doi.org/10.1002/cpa.3160290303) · [Petkov–Stoyanov, §2 and p. 304](https://library2.msri.org/books/Book47/files/petkov.pdf#page=8)

Here is why the error needed for varying \(d\) is uniform on each closed set \(|\omega-d|\ge\delta>0\) for a **fixed** obstacle. Taylor's Theorem 5.3 gives the corrected Kirchhoff expansion for the exact scattered normal derivative and its \(S^1_{2/3,1/3}\) symbol. Apply it with incident direction parameter \(-d\) and reverse the boundary datum sign to obtain the total derivative. In just the boundary variable \(y\), it gives
\[
 e^{-ikd\cdot y}\partial_\nu u_D(y)
   =ik(\nu(y)\cdot d-|\nu(y)\cdot d|)+R(y,d,k),
 \qquad |R|\le Ck^{2/3}.
 \tag{2}
\]
The **full** demodulated derivative is smooth with \(y\)-derivatives of order \(a\) bounded by \(C_a k^{1+a/3}\), uniformly in \(d\). These are the symbol bounds in the theorem, with the zeroth-order error from (5.6). The incident direction is a parameter in that theorem. On compact parameter sets the finitely many boundary and incidence charts give common constants. The remainder in (2) need only be differentiated in patches away from \(\nu\cdot d=0\), where the displayed leading term is smooth. [Taylor, §5, equation (5.6) and Theorem 5.3](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/diffscat.pdf#page=17) · [Melrose–Taylor, corrected Kirchhoff approximation](https://doi.org/10.1016/0001-8708(85)90093-3)

The physical representation gives \(A_D=-(4\pi)^{-1}\int_{\partial D} e^{-ik\omega\cdot y}\partial_\nu u_D(y)\,dS_y\). The surface phase has exactly two stationary points with normals \(\pm n\). For \(|\omega-d|\ge\delta\) they are uniformly nondegenerate by positive curvature, and uniformly away from glancing because \(|\nu\cdot d|=|\omega-d|/2\) at both. Outside fixed small neighborhoods of them the phase gradient has a positive uniform lower bound. Two integrations by parts applied there to the smooth full demodulated derivative give \(O(k^{-1/3})\) by its symbol bound.

In each stationary neighborhood, the \(R\) contribution in a disk of radius \(k^{-5/12}\) about the critical point is \(O(k^{2/3}k^{-5/6})=O(k^{-1/6})\). In dyadic annuli of radius \(s\ge k^{-5/12}\) within the neighborhood, the phase gradient is comparable to \(s\). The \(a\)-th derivatives of \(\nabla\Phi/|\nabla\Phi|^2\) are \(O(s^{-1-a})\), and derivatives of the annular cutoffs cost \(O(s^{-a})\). The amplitude bound \(O(k^{1+a/3})\) on these non-glancing neighborhoods shows that \(N\) integrations by parts bound each annular contribution by
\[
 C_N k s^2\left(\frac{k^{1/3}+s^{-1}}{ks}\right)^N
 \le C_N k^{1-N/6}s^2 .
\]
Summation and \(N=8\) make this \(o(1)\). All estimates are uniform on \(|\omega-d|\ge\delta\), using the smooth Gauss inverse and compactness. For the smooth leading term, ordinary stationary phase applies inside each fixed stationary neighborhood. At the shadow stationary point its leading amplitude vanishes identically near the point. At \(p\) the principal factor in parentheses in (2) is \(-|\omega-d|\), and the phase Hessian in orthonormal tangent coordinates is \(|\omega-d|\) times the positive second fundamental form. The two-dimensional stationary phase factor \(2\pi i/k\), the determinant, and the factor \(-ik/(4\pi)\) give (1) in the stated convention. This proves local uniformity without taking a glancing limit of the approximation.

## The phase difference and exposed walls

Suppose \(k_j\to\infty\) were exact matching wavenumbers for incidences \(d_j\). Extract \(d_j\to d_*\). Put
\[
 \Psi(d,\omega)=\Phi_{D_1}(d,\omega)-\Phi_{D_2}(d,\omega).
\]
If \(\Psi(d_*,\cdot)\) takes two distinct values away from \(d_*\), join such points by a compact connected arc in \(S^2\setminus\{d_*\}\). For all large \(j\) the arc is uniformly away from \(d_j\), and the interval of values of \(\Psi(d_j,\cdot)\) on the arc has length bounded below by continuity. That interval contains an odd multiple of \(\pi/k_j\). At the corresponding \(\omega_j\) the two leading terms in (1) have opposite complex phases, and each has positive modulus bounded below independently of \(j\). The uniform error cannot cancel their difference, contradicting exact equality.

Thus \(\Psi(d_*,\cdot)\) is constant away from \(d_*\). Its limit approaching \(d_*\) is zero, since the support functions are bounded and \(|\omega-d_*|\to0\). This uses only the geometric formula for the phase. The map \(\omega\mapsto(\omega-d_*)/|\omega-d_*|\) covers the open hemisphere \(n\cdot d_*<0\), with inverse \(\omega=d_*-2(d_*\cdot n)n\). Hence the support functions coincide on that hemisphere. The standard support-point formula
\[
 p_{D_j}(n)=h_{D_j}(n)n+\nabla_{S^2} h_{D_j}(n)
\]
therefore gives an open common boundary patch with the same outward normals. Its outward supporting rays are disjoint from both obstacles and connected to infinity, so the patch is exposed from the unbounded common exterior. The [common exposed wall patch theorem](single-wave-finite-fiber.md#a-common-exposed-wall-patch-determines-the-connected-wall) says that any exact equal-data experiment on these two obstacles would then identify the solids. Apply this to any of the experiments in the sequence, regardless of whether its incidence equals \(d_*\). This contradicts distinctness and proves a high-frequency cutoff uniform in \(d\).

For fixed incidence the argument needs only the pointwise version of (1). At each nonforward observation, equality along \(k_j\to\infty\) would imply \(e^{ik_j\Psi(d,\omega)}\to1\), since the amplitude ratio is positive and the limit has modulus one. A nontrivial interval of phase values would then make this convergence hold at every point of that interval, contradicting the integral of \(e^{ik_j t}\) over it by dominated convergence. The uniform version also shows a positive uniform sup-norm gap at high frequency for pairs without any common exposed wall patch: otherwise take a sequence of differences tending to zero and repeat the same arc argument. Pairs with a common exposed patch already have exact uniqueness, but this phase argument supplies no uniform gap for them.

## Finiteness jointly in frequency and incidence

The geometry fixes one nonempty bounded chamber for all experiments. Write \(G\) for the unbounded common exterior. Relabel if necessary so that \(D_2\setminus\overline D_1\) contains an open ball, which is possible for distinct regular-open solids. Choose a component \(W\) of \((\mathbb R^3\setminus\overline G)\setminus\overline D_1\) containing such a ball. Its boundary lies in \(\partial G\cup\partial D_1\), and \(\partial G\subset\partial D_1\cup\partial D_2\). At an exact match, the physical total field \(u_1^{k,d}\) vanishes on \(\partial W\) by its own wall condition and continuity of the Rellich equality on \(G\). Truncating each real quadrature by \(\operatorname{sgn}(v)(|v|-\epsilon)_+\) proves that its restriction belongs to \(H^1_0(W)\) even if \(W\) is irregular. Unique continuation in the connected exterior of \(D_1\) and the nonzero incident wave at infinity show that the restriction is nonzero. Thus \(k^2\) belongs to the Dirichlet spectrum of this **fixed** chamber. Zero extension into a containing ball gives the compact embedding \(H^1_0(W)\hookrightarrow L^2(W)\) by Rellich compactness, and the Poincaré inequality gives a strictly positive first eigenvalue. Only finitely many eigenvalues lie below \(K^2\), each with finite multiplicity. [Filled discrepancy chamber argument](traveling-chamber-scattered-mass.md#an-intrinsic-test-for-protruding-competitors)

For any one such \(k\), the restrictions corresponding to distinct matched directions \(d_1,\dots,d_m\) are complex-linearly independent. A vanishing combination on \(W\) would extend throughout the exterior of \(D_1\) by unique continuation. Choose a unit vector \(v\) such that the numbers \(d_j\cdot v\) are pairwise distinct, which excludes only finitely many great circles. Along \(x=t v\), the zero combination would imply \(\sum_{j=1}^m b_j e^{ikt(d_j\cdot v)}=O(t^{-1})\), since every scattered term is \(O(t^{-1})\). The integral of its squared modulus over \(T<t<2T\), divided by \(T\), tends to \(\sum_j |b_j|^2\) by the distinct frequencies, and also tends to zero by the pointwise bound. Thus each \(b_j=0\). The number of matching directions at \(k\) is at most the complex Dirichlet eigenspace dimension at \(k^2\). Summing those multiplicities over the chamber spectrum below \(K^2\) gives a finite upper bound on the total number of matching experiments. Once the high-frequency cutoff is established, this argument uses only the one inhabited discrepancy chamber and applies to crossing, disjoint and nested pairs alike.
