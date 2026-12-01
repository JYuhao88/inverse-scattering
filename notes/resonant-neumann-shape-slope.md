# First variation of the physical Neumann trace distance at a match

Fix an inner obstacle \(D\), a wavenumber \(k>0\), and one nonzero traveling plane-wave incidence. Let \(O_t\) be a smooth one-parameter family of smooth outer obstacles strictly enclosing \(D\), with connected exteriors, parametrized by ambient diffeomorphisms \(X_t\) fixing a neighborhood of \(D\). Assume the family is \(C^1\) in a smooth shape chart with at least \(C^3\) spatial regularity. Suppose the far fields of \(D\) and \(O_0\) agree for this wave. Write \(\Gamma_t=\partial O_t\), \(g_t=\partial_{\nu_t}u_{O_t}\), and \(T_t\) for the full complex space of outer normal traces of shell Dirichlet modes at \(k^2\), allowing \(T_t=0\). The outer normal is the one pointing out of \(O_t\). The normal speed at the base is \(h=\partial_tX_t|_{t=0}\cdot\nu_0\). Use the Jacobian-weighted pullback by \(X_t\) to regard all traces as elements of \(H=L^2(\Gamma_0;\mathbb C)\); it is unitary for physical surface measures.

Let \(S_t\) be the trace on \(\Gamma_t\) of the outgoing single layer for the Dirichlet Green function of the fixed inner exterior, also conjugated by this unitary pullback. Put \(f_t=u_D|_{\Gamma_t}\) in the same coordinates and \(e_t=(I-\Pi_{T_t})g_t\). The [signed-source identity](local-neumann-trace-distance.md#the-signed-source-and-the-local-testing-kernel) gives
\[
 S_t e_t=f_t,\qquad \ker S_t=T_t,\qquad
 f_t=t h g_0+o(t)\quad\text{in }H.
\]
For the kernel assertion, a zero single-layer trace gives zero field in the connected outer exterior by outgoing uniqueness and a Dirichlet mode in the shell. Its normal jump is the layer density. A shell mode glued to zero outside gives the reverse implication. At the base, Rellich and continuation identify the physical fields on the outer side. Thus \(f_0=0\), \(g_0\in T_0\), and the inner field's gradient at \(\Gamma_0\) is \(g_0\nu_0\). Differentiating the transported trace gives \(h g_0\), with no Jacobian term since the base trace vanishes.

The operators \(S_t\) converge in \(H\)-operator norm to \(S_0\). In common wall coordinates their free Green parts have singularity \(1/(4\pi|X_t(x)-X_t(y)|)\), and their difference including the smooth Jacobian factors is \(O(|t|/|x-y|)\) locally uniformly. This follows from \(C^1\) spatial control on \(X_t-\mathrm{Id}\) and uniform local comparability of distances. The smooth inner boundary correction varies uniformly because \(D\) stays separated from the walls. Both Schur integrals of \(1/|x-y|\) are bounded on a smooth compact surface. This proves operator-norm continuity across all shell multiplicities.

## Lower slope at jumps and exact slope at constant rank

For \(F\in\operatorname{ran} S_0\), let \(S_0^\dagger F\) be the unique solution of \(S_0r=F\) orthogonal to \(T_0\). This inverse is used only on its range in \(H\). With the right side interpreted as \(+\infty\) outside the range, one has
\[
 \liminf_{t\to0,\ t\ne0}\frac{\operatorname{dist}(g_t,T_t)}{|t|}
    \ \ge\ \|S_0^\dagger(hg_0)\|_2 .
\]
In fact, along any sequence realizing a finite lower limit the vectors \(e_t/t\) are bounded and have a weakly convergent subsequence with limit \(e\). Operator-norm continuity and the trace identity give \(S_0e=hg_0\). Weak lower semicontinuity of the norm proves the estimate by minimality of the orthogonal solution. A simpler direct lower bound is \(\|h g_0\|_2/\|S_0\|\), from \(\|f_t\|_2\le\|S_t\|\|e_t\|_2\).

If the multiplicity at \(k^2\) is constant locally, the orthogonal projections \(\Pi_{T_t}\) are differentiable. To see this, unitary pullback of the Dirichlet Laplacian to the fixed volume space gives a \(C^1\) operator family from its common Dirichlet \(H^2\) domain to \(L^2\). A fixed small spectral contour about \(k^2\) then gives a \(C^1\) finite-dimensional cluster frame in \(H^2\). Under constant multiplicity, every vector in that cluster is an actual eigenmode at \(k^2\). Taking the pulled normal traces gives a \(C^1\) trace frame. The trace is injective on the base eigenspace by boundary Cauchy uniqueness. If the shell is disconnected, every shell component has an open outer boundary patch, since a path in the connected exterior of \(D\) from any shell point to infinity must first exit \(O_0\). Thus its finite Gram matrix remains invertible. The direct exterior Dirichlet-to-Neumann shape dependence likewise gives \(C^1\) regularity of \(g_t\). [Dalla Riva, Luzzini and Musolino, Theorem 4.3 and Corollary 4.4](https://arxiv.org/abs/2110.05393)

Consequently \(e_t\) is differentiable. Since \(e_0=0\), differentiating \(\Pi_{T_t} e_t=0\) gives \(e'_0\perp T_0\), and norm continuity of \(S_t\) suffices for \(S_0 e'_0=h g_0\). Hence on this path the exact limit is
\[
   \lim_{t\to0,\ t\ne0}\frac{\operatorname{dist}(g_t,T_t)}{|t|}
      = \|S_0^\dagger(hg_0)\|_2 .
\]
When \(h\not\equiv0\), a nonempty wall patch has \(h\ne0\). The physical \(g_0\) cannot vanish on that patch, since zero Dirichlet and Neumann data there would make the total field identically zero by Cauchy uniqueness and conflict with the incident wave at infinity. The limit is then strictly positive.

## Spectral compatibility and an unscaled bound at jumps

For \(F\in H^{3/2}(\Gamma_0)\), the condition \(F\in\operatorname{ran}S_0\) is equivalent to \(F\perp T_0\). Indeed a field with trace \(F\) produced by the layer has homogeneous Helmholtz equation in the shell and zero inner Dirichlet data, so Green's identity gives the orthogonality. Conversely, the orthogonality is the Fredholm compatibility condition for that inhomogeneous shell Dirichlet problem at \(k^2\). This follows by taking an \(H^2\) Dirichlet lift, solving its induced forcing on the complement of the Dirichlet eigenspace, and using boundary elliptic regularity. Glue the resulting shell solution to the unique outgoing outer solution of trace \(F\). The normal jump belongs to \(L^2\) and is a density representing the glued field in the fixed inner Green kernel. This proves the range assertion without taking a bounded inverse on all of \(H\).

The first variation also identifies the possible limiting eigentraces. Choose an orthonormal base eigenbasis \(v_j\) in the shell and put \(r_j=\partial_{\nu_0}v_j\). In the finite cluster frame the derivative of the compressed Dirichlet operator at the base has matrix \(B\) with form
\[
       B(c,d)=-\int_{\Gamma_0}h
                  \left(\sum_j c_jr_j\right)
                  \overline{\left(\sum_j d_jr_j\right)}\,dS .
\]
Only the outer wall moves. Define \(T_{\rm surv}\subset T_0\) to be the trace image of the nullspace of \(B\). For a sequence \(t\to0\), any bounded sequence of traces in \(T_t\) has a subsequence converging to a member of \(T_{\rm surv}\). Indeed all exact eigenmodes at \(k^2\) belong to the fixed-size moving cluster. Uniform injectivity of its trace frame bounds their coefficients. Dividing their matrix equations by \(t\) and passing to a subsequence gives the claimed nullspace condition, because the compressed matrix is \(k^2 I+tB+o(t)\). Applying this to the projections of \(g_t\) gives the unscaled estimate
\[
     \liminf_{t\to0,\ t\ne0}\operatorname{dist}(g_t,T_t)
          \ \ge\ \operatorname{dist}(g_0,T_{\rm surv}).
\]
At a match, the right side is positive exactly when \(h g_0\not\perp T_0\), by the displayed form. In particular if \(h\) has one sign and is nonzero on the outer boundary of every shell component, \(B\) is definite because the trace of a nonzero mode on its component cannot vanish on an open wall patch. Then \(k^2\) leaves the shell spectrum for small nonzero \(t\), and the distance tends to \(\|g_0\|_2\). Along a constant-multiplicity path one instead has \(B=0\), in agreement with the compatibility needed for its exact slope. These statements concern fixed frequency and a fixed inner obstacle. [Hadamard variation for multiple eigenvalues, Suzuki and Tsuchiya](https://arxiv.org/abs/2309.00273)
