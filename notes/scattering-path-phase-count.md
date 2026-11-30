# Counting relative scattering phases for singular incident data

Fix the wavenumber \(k>0\). Let \(D_t\), \(0\le t\le T\), be a smooth outward deformation of smooth bounded sound-soft obstacles with connected exteriors, with normal speed \(v_t\ge0\). Assume the path moves on some wall patch, and remove any final stationary interval. Let \(F_t\) use the coefficient of \(e^{ikr}/r\) for its far-field pattern, let \(\kappa=k/(2\pi)\), and let \(S_t=I+i\kappa F_t\) on \(L^2(S^2,dS)\). A finite complex measure \(\mu\) on \(S^2\) represents the incident field \(\int e^{ikx\cdot\omega}\,d\mu(\omega)\). In particular a plane wave is represented by a point mass. Call \(\mu\) matched if \(F_T\mu=F_0\mu\).

If there are \(d\) complex-linearly independent matched finite measures, then arbitrarily close to the endpoint at least \(d\) relative scattering eigenphases approach zero from below, counted with multiplicity. The nonnegative scattering generator \(H_t=iS_t^*\dot S_t\) satisfies
\[
                   \int_0^T\sum_{j=1}^d\lambda_j(H_t)\,dt
                   \ \ge\ 2\pi d,                                  \tag{1}
\]
where the nonnegative eigenvalues are ordered decreasingly and padded by zeros. The argument also applies in an angular symmetry sector that reduces all the operators, provided the matched measures belong to the same sector.

The whole-operator bound already follows from shell resonance under an ordinary outward endpoint crossing, as shown below. The [incident-specific path length and endpoint gap](monotone-scattering-path.md) use the actual measured channel.

## The endpoint count on finite measures

Take \(U_t=S_t^*S_0\). Thus \(U_0=I\), \(U_t'=iH_tU_t\), and \(U_T\mu=\mu\) for matched \(\mu\). All the identities involving the identity plus a smoothing operator extend to finite measures: once the identity terms cancel, equality on \(L^2\) gives equality of continuous kernels. We use inner products linear in the first argument and pair a smooth function against a finite measure by integrating against the conjugate measure.

For the physical total-field outward Neumann map \(Q_t\), the shape derivative and mixed reciprocity give
\[
      \dot F_t=-G_t v_t Q_t,\qquad Q_t=4\pi G_t^*S_t,\qquad
      (H_t\mu,\mu)=\frac{\kappa}{4\pi}
           \int_{\partial D_t} v_t\,|Q_t\mu|^2\,dS .                 \tag{2}
\]
Here \(G_t\) is the exterior Dirichlet-to-far-field map, realized on \(L^2\) of the wall in this formula. The last identity extends to measures as an identity of smooth kernels, since the normal trace of the direct solution depends smoothly on the incident angle. At every active time, when \(v_t>0\) somewhere, this form is positive for every nonzero finite measure. Otherwise the total wave would have zero Dirichlet and Neumann values on an open patch, so it would vanish on the connected exterior by boundary Cauchy uniqueness and continuation. Its entire incident wave would be outgoing and thus vanish by free-space uniqueness. Injectivity of the Fourier transform for finite measures on \(kS^2\) then gives \(\mu=0\). The kernel regularity and shape derivative in (2) are those used in the [monotone scattering path](monotone-scattering-path.md#normal-work-as-angular-area).

Choose \(\zeta\in S^1\) such that \(-1\notin\sigma(\zeta U_T)\). This is possible since the only possible accumulation of \(\sigma(U_T)\) is at 1. Necessarily \(\zeta\ne-1\), and the exclusion persists near \(T\). Set
\[
   V_t=\zeta U_t,\quad D_t^{\mathrm{inv}}=(I+V_t)^{-1},\quad
   K_t=-i(V_t-I)D_t^{\mathrm{inv}},\quad
   \gamma=-i(\zeta-1)/(\zeta+1),\quad L_t=K_t-\gamma I.
\]
The superscript on \(D_t^{\mathrm{inv}}\) distinguishes the angular inverse from the obstacle. The Cayley transform \(K_t\) is self-adjoint and its derivative is
\[
              K_t'=2D_t^{\mathrm{inv}}H_t(D_t^{\mathrm{inv}})^* .
\]
Indeed \((D_t^{\mathrm{inv}})^*=V_tD_t^{\mathrm{inv}}\), and differentiating \(K_t=-iI+2iD_t^{\mathrm{inv}}\) gives the formula. The inverse is a scalar times the identity plus a smoothing operator. For \(a=1+\zeta\) and \(J_t=\zeta(U_t-I)\), expand it as
\[
 D_t^{\mathrm{inv}}=a^{-1}I-a^{-2}J_t+a^{-2}J_tD_t^{\mathrm{inv}}J_t.
\]
The last product has a smooth kernel by differentiating its two exterior kernel factors on the compact sphere. The same formula with one time derivative gives continuity and differentiability as smooth kernels under the smooth deformation. Consequently \(L_t\) is smoothing, \(L_T\mu=0\) for every matched measure, and the form of \(K_t'\) is strictly positive on nonzero measures at any active time. The angular inverse and its adjoint really are invertible on the measure space, because their inverse identities extend by the same cancellation of identity terms.

Let \(\epsilon>0\) with \(-\epsilon\notin \sigma(L_T)\), and let \(N\) count eigenvalues of \(L_T\) below \(-\epsilon\). Their eigenvectors are smooth because they have nonzero eigenvalues of a smoothing operator. Add to their span the \(d\) independent matched measures, obtaining a space \(E\) of dimension \(N+d\) in the measure space. The sum is direct since \(L_T\) annihilates the matched vectors and acts invertibly on the eigenvector span. Its cross terms vanish by self-adjointness of the smooth kernel, also when one vector is a measure. The endpoint form is therefore nonpositive throughout \(E\). For each fixed \(t<T\) sufficiently near \(T\), integrating (2) in its Cayley form gives
\[
                  (L_t\mu,\mu)<0\qquad(0\ne\mu\in E).
\]
Every interval \((t,T)\) contains active times by removal of the final stationary part of the path.

Regularize the basis measures by smooth spherical approximate identities with uniformly bounded total variation. The form matrices converge entrywise at the fixed time \(t\): for a continuous kernel on \(S^2\times S^2\), approximate uniformly by finite sums of products of continuous functions and use weak-* convergence on each factor. For small regularization the matrix is still negative definite, which also ensures independence of the regularized basis. In a symmetry sector one can use rotation-invariant spherical mollification, which preserves axial invariance and reflection parity. This gives \(N+d\) strictly negative directions of \(L_t\) on \(L^2\). By norm continuity and the spectral gap at \(-\epsilon\), exactly \(N\) eigenvalues stay below \(-\epsilon\) for sufficiently late \(t\). Hence at least \(d\) lie in \((-\epsilon,0)\). Since the Cayley coordinate is increasing in phase near \(U=1\) and takes the value \(\gamma\) there, these are small negative relative eigenphases. Taking arbitrarily small \(\epsilon\) proves the count without treating zero as an isolated compact-operator eigenvalue.

## From small negative phases to (1)

This part applies to any norm-continuous positive compact \(H_t\) and \(U_t'=iH_tU_t\) with \(U_0=I\). Let \(P_n\) be increasing finite-dimensional orthogonal projections tending strongly to the identity. Compactness and a finite operator-norm net for the family give \(P_nH_tP_n\to H_t\) uniformly in \(t\). The corresponding unitary flows converge in norm uniformly by the Duhamel identity. At a time where the limiting flow has \(d\) eigenvalues with angles in \((-\eta,0)\), choose finitely many isolated spectral clusters strictly inside that arc with total multiplicity at least \(d\). Their Riesz projections retain their ranks under norm approximation. The compressed finite-dimensional flow therefore has at least \(d\) phases in the same arc for all large \(n\).

Unwrap the finite-dimensional eigenphases continuously from zero. The sorted branches of a local self-adjoint logarithm are locally Lipschitz and can be patched over the time interval, accounting for integral multiples of \(2\pi\). At differentiability times the velocities within an eigencluster are the eigenvalues of the compression of \(P_nH_tP_n\) to that cluster. This follows by taking the first variation of the local logarithm on the eigenspace, where the variation compresses to \(P_nH_tP_n\), and using the first-order min–max formula for Hermitian eigenvalues. Velocities are nonnegative. The sum of any \(d\) velocity branches is at most the sum of the largest \(d\) eigenvalues of \(P_nH_tP_n\), since those velocities are diagonal entries in an orthonormal system obtained by diagonalizing each cluster compression. Each chosen late negative angle must have an unwrapped lift of at least \(2\pi-\eta\). Integration and Ky Fan's variational bound for the compression give \(d(2\pi-\eta)\le\int_0^T\sum_{j=1}^d\lambda_j(H_t)\,dt\). Letting \(\eta\) tend to zero proves (1). The same reasoning permits a finite concatenation of piecewise smooth positive-generator paths.

For one matched traveling plane wave, corrected time reversal supplies another matched measure with the opposite atom, independent of the original. For an axial traveling match along an axisymmetric, mirror-preserving path, the cosine and sine standing sectors each have an atomic standing measure and a nonzero smooth matched correction. Thus the bound uses \(d\ge2\) in each of those sectors, or \(d\ge4\) in their direct sum. At exact shell multiplicity two in each standing sector, these are the maximum matching dimensions. [Corrected time reversal and the two-dimensional standing spaces](time-reversal.md#the-regular-matching-line-at-exact-multiplicity-two)

## The same count from shell multiplicity

Let \(D_0\Subset D_T\), with connected shell \(\Omega=D_T\setminus\overline D_0\). Suppose \(v_T>0\) on some wall patch. If the shell Dirichlet eigenspace at \(k^2\) has dimension \(m\), the relative flow has at least \(m\) small negative endpoint phases and satisfies (1) with \(d=m\), independently of the incident data. The connectedness assumption can be replaced by strict positivity of the normal trace form below, for example by active patches on each shell component that supports modes.

Here is the shape crossing calculation. Write \(A_t\) for the inner exterior Dirichlet Green single-layer trace on \(\Gamma_t=\partial D_t\). In a collar of \(\Gamma_T\) the inner Green kernel is the free kernel plus a smooth correction. Its jump is the interior minus exterior normal derivative. The space \(Z=\ker A_T\) consists of the outward normal traces of shell eigenfunctions. For \(p\in Z\), the layer equals the corresponding shell mode inside and is zero outside. Identify nearby walls by normal graph maps and push forward fixed smooth test densities as measures, so the paired layer form is the double integral of the kernel with fixed densities and surface measures on \(\Gamma_T\).

Differentiate that integral at \(T\) with \(p,q\) smooth real traces in \(Z\). The simultaneous kernel derivative has an integrable \(O(|x-y|^{-1})\) singularity: in the free kernel the difference of the two moving-point velocities is \(O(|x-y|)\). At \(T\) the two differentiated terms are separately integrable since a normal dotted with the surface chord is \(O(|x-y|^2)\). The observation-point term is the mean of the two one-sided normal derivatives of the single layer, times \(v_T\), hence pairs as \(\tfrac12\int_{\Gamma_T}v_Tp q\,dS\). Green-kernel transpose symmetry gives the same contribution from the source-point derivative. The real trace basis complexifies to \(Z\), so
\[
                    \langle A_T' p,q\rangle_{\Gamma_T}
                    =\int_{\Gamma_T}v_T p\overline q\,dS
                    \qquad(p,q\in Z).                              \tag{3}
\]
This is positive definite by Cauchy uniqueness for the shell modes on the connected shell and the active patch. The sign agrees with decreasing Dirichlet eigenvalues of an expanding shell, since the frequency crossing form of the same interface operator is positive. [Layer jumps, interface kernel, and frequency crossing form](relative-factorization.md)

Use the fixed positive imaginary tilt from the [boundary coercivity argument](relative-phase-crossing-rates.md#boundary-coercivity-after-a-positive-imaginary-tilt). For some \(\alpha>0\), \(M_T=\operatorname{Re} A_T+\alpha\operatorname{Im} A_T\), in Riesz coordinates on \(H^{-1/2}(\Gamma_T)\), is nonnegative with kernel \(Z\). This follows from the coercive Laplace layer plus compact correction and the outgoing flux identity \(\operatorname{Im}\langle A_Tp,p\rangle=k\|G_TA_Tp\|_2^2\). By (3), \(M_t\) is strictly negative on the transported \(m\)-dimensional space \(Z\) for \(t<T\) sufficiently near \(T\). Density of the range of \(G_t^\dagger\), the adjoint of the injective exterior Dirichlet-to-far-field map in boundary duality, transfers these \(m\) negative directions to the angular form
\[
     C_t=\operatorname{Re}B_t+\alpha\operatorname{Im}B_t,
     \qquad B_t=(F_0-F_t)S_t^*
                    =4\pi G_t A_t G_t^\dagger .
\]
To see this, approximate a finite basis of the negative space by vectors in the dense range and preserve negativity of the finite form matrix, then take their preimages. The conclusion also restricts to invariant sectors by symmetry projection. At the endpoint \(C_T\ge0\) and \(\ker C_T=\ker B_T\): its zero form forces \(G_T^\dagger h\in Z\), and the converse follows either from the factorization or injectivity of \(G_T\).

The unitary \(I+i\kappa B_t=S_0S_t^*\) is conjugate to \(U_t\). Its phase \(e^{i\theta}\) corresponds to the eigenvalue \((\sin\theta+\alpha(1-\cos\theta))/\kappa\) of \(C_t\). The scalar expression has exactly one other zero on the circle besides 1. That point is absent from the endpoint spectrum since a non-1 spectral point is an eigenvalue and would make a vector in \(\ker C_T\setminus\ker B_T\). Norm continuity excludes a neighborhood of the other zero for late times. Every negative eigenvalue tends uniformly to zero in absolute value because \(C_T\ge0\). Thus the \(m\) negative directions near the endpoint give \(m\) small negative relative phases, proving the claimed bound. See also the analogous [frequency phase crossing](relative-phase-crossing-rates.md), which additionally distinguishes eigenvector crossing rates at a resonant pair.

For a smooth outward path with connected terminal shell and vanishing terminal speed, the integrated bound follows by approximation. Choose \(t_n\uparrow T\) with \(D_{t_n}\ne D_T\). Near \(T\), write \(\Gamma_{t_n}\) as the smooth normal graph of \(h_n\le0\) over \(\Gamma_T\), with \(h_n\to0\) smoothly. Keep the path through \(t_n\) and append the linear graph motion from \(h_n\) to zero. Its final normal speed is positive on an open patch where \(h_n<0\). On a unit-time parametrization of this extra piece the speed is \(O(\|h_n\|_\infty)\). At fixed \(k\), the direct Neumann operators \(Q_t:L^2(S^2)\to L^2(\Gamma_t)\) have bounded norms uniformly for these small smooth graphs by smooth dependence of the direct problem, so (2) bounds the added Ky Fan action by \(O(m\|h_n\|_\infty)\). Hence (1) with \(d=m\) survives the limit. Graph interpolation preserves common axial and mirror symmetries. For a disconnected terminal shell this argument requires an active patch sufficient for positivity of (3) on the entire terminal eigenspace.

At any actual match the incidence-to-shell restriction is injective by continuation, outgoing uniqueness, and Fourier injectivity, so the matched-measure dimension cannot exceed \(m\). For connected shells the shell count therefore already implies the matched-measure Ky Fan bound. It supplies a spectral restriction on the path and gives no further exclusion among already resonant pairs through (1) alone.
