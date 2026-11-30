# Optimizing fixed-solid Neumann trace probes

Fix the setting of the [solid spectral-gap test](solid-gap-trace-probes.md), with inner solid \(D\), outer solid \(O\), connected shell \(G=O\setminus\overline D\), and \(\lambda=k^2>0\). Work in either real axisymmetric mirror sector, and denote the two physical outer normal traces by \(g_1,g_2\). The same argument works in the full real space with the traveling quadratures. Let \((\mu_j,\phi_j)\) be the solid Dirichlet spectrum. For \(j_0=1\) or \(2\), choose \(\theta>0\) with \(1+\theta(\mu_{j_0}-\lambda)>0\) and use the Hilbert space
\[
 X=\{v\in H^1_0(O):v\perp\phi_1,\ldots,\phi_{j_0-1}\},\qquad
 \|v\|_\theta^2=\|v\|_2^2+\theta Q(v,v),\qquad
 Q(v,w)=\int_O(\nabla v\cdot\nabla w-\lambda vw).
\tag{1}
\]
All spaces and functions are restricted to the chosen sector. The norm in (1) is equivalent to the \(H^1_0\) norm on \(X\), by the solid eigenfunction expansion and the positive lower weight. With \(j_0=2\), a putative double match supplies at least one nonzero real combination whose zero extension belongs to \(X\).

## What the original lift optimization tests

For smooth outer \(\psi\), fix a smooth lift \(\Psi\) on \(\overline O\) with outer value \(\psi\) and zero trace on \(\partial D\). Set \(F_\Psi=-(\Delta+\lambda)\Psi\). In varying \(\Psi\) with these traces fixed, the added functionals on \(X\) are \(Q(\chi,\cdot)\), with closure equal to the closure for
\[
                        \chi\in V_0=H^1_0(G)\oplus H^1_0(D),
\]
viewed by zero extension. Indeed every smooth correction with both traces zero splits into these two Dirichlet functions, while compact smooth functions in the two pieces are dense there. Green's formula gives \(F_{\Psi+\chi}-F_\Psi=Q(\chi,\cdot)\) in \(X^*\) for smooth such corrections.

By Hilbert-space projection in \(X^*\), the infimum of the source dual norm over these lifts is
\[
 \inf_{\Psi}\|F_\Psi\|_{X^*}
      =\sup_{v\in K\setminus\{0\}}
           \frac{|\int_{\partial O}\psi\,\partial_{\nu_o}v|}{\|v\|_\theta},
 \qquad
 K=\{v\in X: Q(v,\chi)=0\text{ for every }\chi\in V_0\}.
\tag{2}
\]
In fact \(K\) is the Riesz annihilator of the correction subspace. Its members are Helmholtz solutions on each piece with common Dirichlet value at the inner interface, and with zero outer value. For \(v\in K\), \(F_\Psi(v)=Q(v,\Psi)\) because \(v\) has zero outer trace. In the two piece Green formulas the terms at the inner interface vanish since \(\Psi\) vanishes there. This leaves exactly the outer normal trace in (2). Elliptic regularity on an outer collar bounds this normal trace in \(L^2(\partial O)\) by the \(X\) norm. The collar is separated from \(\partial D\), and the exterior boundary condition on it is homogeneous Dirichlet. Thus \(T:v\mapsto\partial_{\nu_o}v\) is a bounded map from \(K\) into the real sector of \(L^2(\partial O)\).

For any \(g\) in that boundary space the exact scalar test after optimizing both lifts and probes is described by
\[
 \sup_\psi\frac{|\langle g,\psi\rangle|}{\|T^*\psi\|_\theta}
 =
 \begin{cases}
 \min\{\|v\|_\theta:v\in K,\ Tv=g\},&g\in T(K),\\
 +\infty,&g\notin T(K).
 \end{cases}
\tag{3}
\]
The supremum uses smooth probes, and a zero denominator with nonzero numerator counts as \(+\infty\). If the supremum is finite, \(T^*\psi\mapsto\langle g,\psi\rangle\) is a bounded functional on the range for smooth \(\psi\). Density extends it to the closure of the range. Its Riesz vector is the minimum-norm solution of \(Tv=g\), which also proves the converse and equality of the norms. The infimum in (2) need only be approached by lifts. Every strict comparison using it persists for sufficiently good smooth approximations.

The space \(K\) in (2) contains more than zero-extended shell modes, even at exact double resonance. Smooth common inner traces can vary in an infinite-dimensional space subject only to the finitely many Fredholm compatibilities with piece Dirichlet eigenfunctions, then be lifted to solutions on both pieces. This follows by subtracting a smooth lift and solving the shifted Dirichlet equation on the orthogonal complement of the finitely many resonant modes. Gluing the solutions gives an \(H^1_0(O)\) field. The finite solid orthogonality conditions in (1) leave an infinite-dimensional image of inner traces. The kernel of \(T|_K\) consists of compatible inner-only resonant functions, since zero outer Cauchy data make the shell piece vanish by unique continuation. In particular, \(T(K)\) can admit a trace through an inner value that a genuine shell mode cannot have.

This obstruction occurs for actual physical traces. Take \(O=B_R\) and \(D=B_{R-\delta}\), and fix \(\lambda>\mu_2\) away from the solid ball Dirichlet spectrum. For small \(\delta>0\) there is no shell eigenvalue at \(\lambda\), since the first eigenvalue is at least \(\pi^2/\delta^2\). The physical standing quadratures for \(O\) nevertheless extend across its spherical wall into this thin shell, with bounded first derivatives and zero outer values. Their values at \(r=R-\delta\) are \(O(\delta)\) in every fixed boundary Sobolev norm. Fill \(D\) by solving its interior Helmholtz Dirichlet problem at these values. After rescaling to the fixed ball the frequency remains a positive distance from its Dirichlet spectrum, so the solution has \(H^1\) size \(O(\delta)\). The glued piecewise solutions representing \(g_1,g_2\) therefore have squared \(H^1(O)\) norms \(O(\delta)\). Choose one nonzero combination satisfying the single solid orthogonality condition when \(j_0=2\). Its squared \(X\) norm is \(O(\delta)|a|^2\), uniformly over admissible \(\theta\), since \(\theta<1/(\lambda-\mu_2)\) in this case. The physical outer Rellich matrix \(B\) with center zero is fixed positive definite. Thus for small \(\delta\) the chosen combination meets the comparison budget \(a^{\mathsf T}Ba\) for every pure lift probe. No strict positive-definite two-probe test of the original form can succeed for this pair. This example illustrates the limitation of pure lift optimization away from shell resonance. [Regular continuation of the ball field](ball-nodal-rigidity.md#two-holomorphic-fields-from-one-measurement) · [Spherical normal energy bound](convex-shell-width.md#curvature-anisotropy-and-an-annular-comparison)

## Invisible inner sources give an exact shell dual

Add an arbitrary real smooth volume source \(s\) compactly supported in \(D\) to each test source \(F_\Psi\). This is a probe modification. It leaves the Green pairing with any zero-extended shell field unchanged. Optimize over the lifts and these sources. The new annihilator is exactly
\[
                   E=X\cap\widetilde E_G(\lambda),
\tag{4}
\]
where the tilde denotes zero extension of the shell Dirichlet eigenspace. Indeed annihilation of all \(s\) forces \(v=0\) in \(D\). Its common interface trace is then zero, and the condition in (2) is the weak Dirichlet eigenfunction equation on \(G\). Conversely every field in (4) annihilates all these modifications. Smooth tests suffice for this annihilation in each sector by symmetry averaging. Replace \(K\) by \(E\) in (2) and (3). The norm on \(E\) is precisely the shell \(L^2\) norm because \(Q(v,v)=0\) there.

This augmented scalar test with \(j_0=1\) detects **every** outer-trace mismatch at fixed \(\lambda\), without a mass estimate that is sharp. The shell trace space \(T(E)\) is finite-dimensional. If a physical trace lies outside it, choose a smooth probe annihilating \(T(E)\) and pairing nontrivially with the physical trace, for instance by subtracting its \(L^2\) projection onto \(T(E)\). The optimized dual norm is zero by (2), so sufficiently accurate smooth lift and inner-source corrections yield a strictly violating scalar comparison for any finite mass upper bound. Conversely a trace in \(T(E)\) is represented by an actual shell eigenfunction, so its best possible scalar lower bound on the required mass is the mass of that eigenfunction. The trace map on \(E\) is injective by zero outer Cauchy data and unique continuation in the connected shell. At exact multiplicity two it suffices to test the two physical quadratures in each sector. Membership of both physical traces in the shell trace space gives the corresponding matched complex mode, by linearity and the shell matching equivalence. This is a completeness result for the optimized probes and does not provide an independent uniform exclusion.

## The exact two-probe criterion after removing a solid mode

For \(j_0=2\), let \(P:\mathbb R^2\to L^2(\partial O)\) be \(Pa=a_1g_1+a_2g_2\), and put \(C=\{a:Pa\in T(E)\}\). On \(C\) write \(R a\) for the unique shell representative in \(E\). Let \(B\) be any physical mass upper matrix as in the [solid gap test](solid-gap-trace-probes.md), for instance the outer Rellich matrix when the inner is star-shaped. With invisible inner sources allowed, there exist two probes and a positive definite dual Gram upper bound giving the strict test (3) of that note **if and only if**
\[
                          \|Ra\|_2^2>a^{\mathsf T}Ba
                               \quad(0\ne a\in C).
\tag{5}
\]
If \(C=\{0\}\), the condition is vacuous. Necessity follows from dual Cauchy–Schwarz applied to any representative \(Ra\).

For sufficiency let \(r=\dim C\). Choose \(r\) smooth probes whose \(T^*\) images are an orthonormal basis of \(R(C)\) in \(E\). These exist because \(T\) is injective on the finite-dimensional \(E\), and its normal traces are smooth. For the other \(2-r\) probes, choose a dual basis to the projections of \(P(C^\perp)\) onto \(T(E)^\perp\), using an orthonormal basis of \(C^\perp\). These projected functions are independent by the definition of \(C\), and are smooth. The new probes annihilate \(T(E)\). The optimal dual Gram is consequently \(\operatorname{diag}(I_r,0)\). Each Riesz minimizer can be approached in \(X^*\) by actual smooth corrected sources, so \(\widehat G_\epsilon=\operatorname{diag}(I_r,0)+\epsilon I_2\) is an upper bound on their Gram for sufficiently good approximations.

On \(C\), the first \(r\) entries of \(Aa\) are the orthonormal coordinates of \(Ra\) and the others vanish. The last \(2-r\) entries of \(Aa\) for arbitrary \(a\) are exactly its coordinates in \(C^\perp\). If strict positivity of \(A^{\mathsf T}\widehat G_\epsilon^{-1}A-B\) failed for \(\epsilon\downarrow0\), take unit violating vectors and pass to a limit. The term \(\|(Aa)_{\rm last}\|^2/\epsilon\) forces the limit into \(C\). The remaining entries give \(\|Ra\|_2^2\le a^{\mathsf T}Ba\) for this unit limiting vector, contrary to (5). This constructs the two probes and proves sufficiency, including \(r=0\) and \(r=2\).

At exact double multiplicity in a sector, \(E\) has dimension one or two after eliminating \(\phi_1\). Condition (5) isolates the only possible surviving coefficient combinations for this eliminated-mode test. A line of compatible traces with admissible mass can prevent strict positivity even if another combination is mismatched. The augmented scalar tests without elimination still detect that mismatch. No example at exact multiplicities \((2,2)\) that satisfies the original finite spectral-gap matrix inequality is asserted here.
