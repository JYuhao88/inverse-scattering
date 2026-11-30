# Fixed-solid spectral gaps and the physical Neumann trace

Let \(D\Subset O\) be smooth bounded sound-soft obstacles with connected exteriors and connected outer solid \(O\). Assume a common rotation axis and equatorial reflection, with a single axial incident plane wave. Fix \(k>0\) and write \(\lambda=k^2\). Work in either real axisymmetric parity sector. The two physical outer Neumann quadratures \(g_1,g_2\) refer to the outgoing standing total field with incident part \(\cos(kz)\) or \(\sin(kz)\) in the selected sector. They are determined by the one axial measurement and the prescribed outer obstacle, or can be computed from its direct problem. The test also works with the traveling real and imaginary components in the full real space. [Shell trace matching and standing-wave independence](shell-matching.md)

Let \((\mu_j,\phi_j)_{j\ge1}\) be the ordered real Dirichlet spectrum and an orthonormal eigenbasis of the **solid** \(O\) in the chosen sector. For smooth, real, sector-compatible lifts \(\Psi_1,\Psi_2\) on \(\overline O\), require zero trace on \(\partial D\), and put \(\psi_l=\Psi_l|_{\partial O}\). The lifts can be supported near the outer wall. Define
\[
 F_l=-(\Delta+\lambda)\Psi_l,\qquad
 A_{li}=\int_{\partial O}\psi_l\,g_i\,dS,\qquad
 f_j=(\langle F_l,\phi_j\rangle_{L^2(O)})_{l=1,2}.
\]
Choose \(\theta>0\) with \(1+\theta(\mu_2-\lambda)>0\), and put
\[
                   G_\theta=\sum_{j\ge2}
                  \frac{f_j f_j^{\mathsf T}}{1+\theta(\mu_j-\lambda)} .
\tag{1}
\]
If \(D\) is star-shaped about \(c\in D\), take the real symmetric matrix
\[
 B_{ih}=\frac1{2\lambda}
       \int_{\partial O}((x-c)\cdot\nu_o)\,g_i g_h\,dS.
\tag{2}
\]
More generally \(B\) can be any upper bound in positive-semidefinite order on the mass Gram matrix of the two **physical inner** standing quadratures in \(O\setminus\overline D\). That mass Gram can itself be used for arbitrary inner geometry. If \(G_\theta\) is positive definite, the test is
\[
                   A^{\mathsf T}G_\theta^{-1}A-B\ \succ\ 0.
\tag{3}
\]
Strict positivity in (3) rules out a match in the selected sector and hence rules out the axial traveling-wave match. One can use any positive definite upper bound on \(G_\theta\) in (3). These inequalities use the actual exterior traces, including when both shell multiplicities are exactly two and the spectral counts pass.

## The eliminated solid mode and the weighted comparison

Under matching, the physical inner standing quadratures \(p_1,p_2\) restrict to linearly independent shell Dirichlet modes at \(\lambda\) with outer normal derivatives \(g_1,g_2\). Their zero extensions into \(O\) belong to the solid Dirichlet form domain and preserve the \(L^2\) and energy products. Choose a nonzero real vector \(a\in\mathbb R^2\) so that \(v=a_1p_1+a_2p_2\), zero-extended, satisfies \(\langle v,\phi_1\rangle=0\). The choice uses one linear constraint on two independent physical modes, and \(v\ne0\). The solid form expansion gives
\[
            \sum_{j\ge2}[1+\theta(\mu_j-\lambda)]
                         |\langle v,\phi_j\rangle|^2=\|v\|_2^2 .
\tag{4}
\]
Each weight is strictly positive by the assumption on \(\theta\). Also \(\lambda>\mu_2\) is already necessary. The non-strict bound follows from the same expansion. In the equality case \(v\) would be a solid eigenfunction vanishing on the nonempty open \(D\), contrary to unique continuation in \(O\).

Green's second identity in the shell gives \((Aa)_l=\langle v,F_l\rangle_{L^2(O)}\). Indeed the \(v\)-trace vanishes on both walls and the \(\Psi_l\)-trace vanishes on the inner wall, leaving only \(\int_{\partial O}\psi_l\partial_{\nu_o}v\). For each \(t\in\mathbb R^2\), Cauchy–Schwarz in (4) yields
\[
                  |t^{\mathsf T}Aa|^2\le \|v\|_2^2\,t^{\mathsf T}G_\theta t.
\]
The series (1) converges entrywise by Parseval and the uniform positive lower bound on the denominators. For any positive definite upper bound \(\widehat G\) on \(G_\theta\), take \(t=\widehat G^{-1}Aa\). The result is \((Aa)^{\mathsf T}\widehat G^{-1}(Aa)\le\|v\|_2^2\), including when \(Aa=0\). For (2), the Dirichlet Rellich identity gives
\[
  2\lambda\|v\|_2^2
  =\int_{\partial O}(x-c)\cdot\nu_o\,|a_1g_1+a_2g_2|^2\,dS
   -\int_{\partial D}(x-c)\cdot\nu_D\,|\partial_{\nu_D}v|^2\,dS ,
\]
with \(\nu_D\) outward from \(D\). The minus sign comes from the shell's outward normal on the inner wall. Star-shapedness makes the subtracted term nonnegative, and so \(\|v\|_2^2\le a^{\mathsf T}Ba\). The strict reverse comparison (3) is impossible for the selected \(a\). [Dirichlet Rellich identity and its trace normalization](forbidden-strip-trace.md#exponential-decay-through-the-strip)

For a finite estimate of (1), compute the terms through \(N\ge2\). The remaining part is bounded in positive-semidefinite order by
\[
       \frac{\big(\langle F_l,F_m\rangle\big)_{l,m}
                          -\sum_{j\le N}f_j f_j^{\mathsf T}}
                         {1+\theta(\mu_{N+1}-\lambda)} .
\tag{5}
\]
The numerator is the Gram matrix of the projected residual sources. The bound follows termwise from the monotonicity of the eigenvalues. It permits an explicit finite spectral calculation and an upper bound on the remaining sum using only a lower bound on \(\mu_{N+1}\).

## A spectral-cut version and choices of probes

Suppose \(J\ge3\), \(\mu_J>\lambda\), and \(f_j=0\) for \(2\le j<J\). Let \(L\) be the Gram matrix of the projections of the two \(F_l\) onto \(\operatorname{span}\{\phi_j:j\ge J\}\), closed in \(L^2(O)\). The solid spectral expansion and \(v\perp\phi_1\) give
\[
 \|P_{\ge J}v\|_2^2
           \le \frac{\lambda-\mu_2}{\mu_J-\mu_2}\,\|v\|_2^2 .
\]
Indeed the energy is at least \(\mu_2\|v\|_2^2+(\mu_J-\mu_2)\|P_{\ge J}v\|_2^2\). If \(L\) is positive definite, this proves the elementary variant
\[
              A^{\mathsf T}L^{-1}A
                 -\frac{\lambda-\mu_2}{\mu_J-\mu_2}\,B\ \succ\ 0
                  \quad\Longrightarrow\quad \text{no match}.
\tag{6}
\]
It uses one explicit gap and no infinite weighted sum.

There are two independent physical probes on any open outer patch. If a real combination of \(g_1,g_2\) vanished there, the corresponding total field quadrature would have both zero Cauchy data there, hence vanish in the connected exterior. This contradicts physical standing-wave independence. A nonnegative symmetric cutoff \(\omega\) supported on a patch and its symmetry orbits therefore gives an invertible \(A\) by taking \(\psi_l=\omega g_l\). A collar disjoint from \(\overline D\) permits their smooth lifts with zero inner trace.

Finite moment cancellation for (6) can be imposed without changing \(A\), as long as the targeted solid eigenvalues differ from \(\lambda\). Green's identity on \(O\) gives
\[
        \langle F_l,\phi_j\rangle
             =(\mu_j-\lambda)\langle\Psi_l,\phi_j\rangle
                +\int_{\partial O}\psi_l\,\partial_{\nu_o}\phi_j\,dS .
\tag{7}
\]
Compactly supported smooth corrections in a nonempty open part of the collar can supply arbitrary finitely many moments against the \(\phi_j\). Their restrictions are linearly independent there. For a putative dependence, use polynomials in \(-\Delta\) on that open set to isolate the distinct eigenvalues, and unique continuation separates each resulting solid eigenfunction combination. Averaging the corrections over rotations and projecting to the chosen parity preserve the moments. If \(\mu_j=\lambda\), the moment in (7) is determined by the boundary probe and must be set to zero there. In the presence of such resonant constraints, full rank of \(A\) still follows if no nonzero physical trace combination belongs locally to the span of the targeted resonant solid normal traces. This is the linear independence of the two physical probe functionals on the subspace annihilating that finite resonant span.

Full rank and the existence of finite moment corrections do not ensure (3) or (6). The correcting lifts can increase the source Gram matrix, and no explicit new obstacle pair satisfying these strict inequalities is certified here. At a match some nonzero coefficient vector has the non-strict energy upper bound derived in (4). Strict positivity in (3) or (6) violates this constraint and excludes the pair at the specified wavenumber. Under a hypothesized match the two independent physical quadratures permit elimination of one solid mode. The shell multiplicities alone do not decide the matrix inequality. [Weighted two-probe inequalities in Lean](../InverseScattering/SolidGapTraceProbes.lean)

The [optimized-probe analysis](optimized-solid-trace-probes.md) identifies precisely which combinations a full choice of lift can test. The [exact-double ring examples](double-ring-physical-traces.md) separate both physical trace planes and satisfy the augmented criterion with no surviving coefficient line.
