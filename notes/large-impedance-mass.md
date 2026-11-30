# A volume test at a shell Dirichlet resonance

Fix smooth strictly nested sound-soft walls, a bounded shell \(\Omega\), inner wall \(\Gamma_i\) and outer wall \(\Gamma\). The exteriors are connected. Fix \(\lambda=k^2>0\). All boundary norms below use \(L^2(\Gamma,dS)\), all volume norms use \(L^2(\Omega)\), and the normal on \(\Gamma\) points out of the shell. Write \(\mathcal E\) for the Dirichlet shell eigenspace at \(\lambda\), \(T=\{\partial_\nu v|_\Gamma:v\in\mathcal E\}\), and \(P\) for the boundary orthogonal projection onto \(T\). For \(\eta>0\), let \(K_\eta p\) be the uniquely solvable bounded-domain problem
\[
 (\Delta+\lambda)u=0,\qquad u|_{\Gamma_i}=0,\qquad
 (\partial_\nu-i\eta)u|_\Gamma=p .
\]
When \(p\) is the actual physical outer total-field Neumann trace, \(p\in T\) is equivalent to matching of the full far fields. The statements below work at arbitrary finite shell multiplicity, in the full space or after restriction to an invariant axial parity.

## The large-impedance limit in the volume

Outer differentiation \(N:\mathcal E\to T\) is injective by Cauchy uniqueness, so its inverse \(E:T\to\mathcal E\) is well defined and bounded. On the shell every solution's outer Dirichlet trace is orthogonal to \(T\), by the second Green identity against each element of \(\mathcal E\). Consequently for **every** \(\eta\), the \(T\)-projection of the outer normal derivative of \(K_\eta p\) is exactly \(Pp\). In particular the resonant part is retained when the Dirichlet value tends to zero.

Write \(h=(I-P)p\). Let \(S\) be the selfadjoint operator part of the mixed Dirichlet-to-Neumann relation on \(T^\perp\), obtained by projecting the outer normal derivative to \(T^\perp\). As in the [boundary resolvent formula](impedance-trace-distance.md#the-operator-behind-the-distance), the actual outer trace is \(f_\eta=(S-i\eta)^{-1}h\). For \(f\in\operatorname{dom}S\), let \(Jf\) be the homogeneous shell lift with inner trace zero, outer trace \(f\), and outer Neumann trace orthogonal to \(T\). It is obtained from any lift by subtracting its projected normal trace through \(E\). It is unique, since two such lifts differ by a Dirichlet eigenfunction with zero outer normal trace. Hence
\[
                 K_\eta p=E(Pp)+J(S-i\eta)^{-1}h.                    \tag{1}
\]
This is the mixed-wall version of the operator-part construction for a Dirichlet-to-Neumann relation. [Behrndt–ter Elst, Proposition 4.1 and Theorem 5.9](https://arxiv.org/pdf/1403.3167#page=17)

The lift \(J\) extends boundedly from \(T^\perp\subset L^2(\Gamma)\) to the volume space. A bound can be obtained by transposition. Let \(R_\lambda\) be the inverse of the Dirichlet operator \(-\Delta-\lambda\) on \(\mathcal E^\perp\), with zero action on \(\mathcal E\), and set \(C_0=\|\partial_\nu R_\lambda|_\Gamma\|_{L^2(\Omega)\to L^2(\Gamma)}\), where the notation means take the normal trace of the reduced resolvent. Dirichlet \(H^2\) regularity and the spectral gap to the nonresonant spectrum bound this number. For example, if \(\|w\|_{H^2}\le C_{\rm ell}(\|-\Delta w\|_2+\|w\|_2)\) for zero Dirichlet \(w\), the bound \(C_0\le C_{\rm tr}C_{\rm ell}[1+(1+\lambda)/\delta_\lambda]\) follows, with \(\delta_\lambda=\operatorname{dist}(\lambda,\sigma(-\Delta_D)\setminus\{\lambda\})>0\) and \(C_{\rm tr}\) the normal trace constant.

Take the lift \(u_0\) with \(u_0\perp\mathcal E\) by subtracting the volume eigenspace projection. Green's identity tested against \(R_\lambda g\) gives
\[
 (u_0,g)_\Omega=-(f,\partial_\nu R_\lambda g)_\Gamma,\qquad
 \|u_0\|\le C_0\|f\| .
\]
Here and below the inner product is linear in its first argument. To bound its projected normal derivative, choose a boundary orthonormal basis \(t_j\) of \(T\) and smooth lifts \(\Psi_j\) with outer trace \(t_j\), zero outer normal derivative and supported away from the inner wall. A boundary collar provides such lifts. Green's identity gives
\[
 (\partial_\nu u_0,t_j)_\Gamma=(u_0,(-\Delta-\lambda)\Psi_j)_\Omega .
\]
Set \(C_1^2=\sum_j\|(-\Delta-\lambda)\Psi_j\|^2\). Then \(\|P\partial_\nu u_0\|\le C_0 C_1\|f\|\). The correction \(E(P\partial_\nu u_0)\) is orthogonal to \(u_0\) in volume. In particular one may take
\[
       \|J\|\le C_J:=C_0\sqrt{1+\|E\|^2 C_1^2}.
\]
For a volume orthonormal basis of \(\mathcal E\), \(\|E\|^{-2}\) is the smallest eigenvalue of the boundary Gram matrix of its normal traces; an empty eigenspace gives \(E=0\). Density of \(\operatorname{dom}S\) in \(T^\perp\) gives the bounded extension of \(J\).

The selfadjoint resolvent bound now gives the uniform rate
\[
 \|K_\eta p-E(Pp)\|\le C_J\eta^{-1}\|h\| .                            \tag{2}
\]
For smooth \(p\) the quantity \(h\) is in \(\operatorname{dom}S\), and
\[
 \|\eta(K_\eta p-E(Pp))-iJh\|\le C_J\eta^{-1}\|Sh\|.
\]
Indeed \(\eta(S-i\eta)^{-1}-iI=-iS(S-i\eta)^{-1}\); its strong limit is zero on all of \(T^\perp\). In particular the volume mass tends to \(\|E(Pp)\|^2\), with absolute error at most \(2\|E(Pp)\|C_J\|h\|/\eta+C_J^2\|h\|^2/\eta^2\). The limit generally keeps the resonant projection of mixed data.

## A complete bulk observation with one real density

For each **real** \(p\), a single complex Robin solve gives the exact criterion
\[
 \operatorname{Im}K_\eta p=0 \text{ in }L^2(\Omega)
        \quad\Longleftrightarrow\quad p\in T.
 \tag{3}
\]
If the solution is real, the imaginary part of its Robin condition forces its outer Dirichlet trace to vanish, and its normal derivative is \(p\). Conversely \(p\in T\) gives the real eigenfunction \(Ep\) by uniqueness. Equivalently \(\|K_\eta p\|^2-\|\operatorname{Re}K_\eta p\|^2\) vanishes exactly on the real resonant trace space. This subtracts the **real quadrature's mass at the same impedance**, rather than subtracting two total masses.

Since \(J\) and \(S\) commute with conjugation, for real \(p\) formula (1) gives \(\operatorname{Im}K_\eta p=\eta J(S^2+\eta^2)^{-1}h\). Thus the volume measurement yields
\[
 \operatorname{dist}(p,T)\ \ge\
 \max\left\{\frac{\eta}{C_J},\,\frac{1}{\|K_\eta\|}\right\}
                           \|\operatorname{Im}K_\eta p\| .           \tag{4}
\]
The second bound follows directly by subtracting any real \(e\in T\) before applying \(K_\eta\). For real \(p\), its projection \(Pp\) is real and its real and complex distances are equal. For a rigorous computation, any certified upper bound on either denominator suffices. If an exact homogeneous trial \(w\) has outer Robin residual \(\epsilon=\|p-(\partial_\nu-i\eta)w\|\), then \(\|\operatorname{Im}K_\eta p\|\ge [\|\operatorname{Im}w\|-\|K_\eta\|\epsilon]_+\). A measurement error in \(p\) can be included in \(\epsilon\).

For several real traces \(p_j\), denote their volume observations by \(b_j=\operatorname{Im}K_\eta p_j\). By real linearity, (4) gives the matrix comparison \(\operatorname{Gram}((I-P)p_j)\succeq (\eta/C_J)^2\operatorname{Gram}(b_j)\). Their kernels agree by (3). Applying this to the actual real and imaginary Neumann quadratures in one standing sector gives the residual rank and a lower bound on the projected physical trace distance, including at exact double resonance. A nonzero moment of a \(b_j\) against any fixed real volume probe already gives a lower bound through Cauchy–Schwarz. The scalar estimates may be summed in squares for the real and imaginary parts of an arbitrary complex physical trace.

One can also use two distinct positive impedances \(\eta,\zeta\) on an undivided complex \(p\). Equality \(K_\eta p=K_\zeta p\) is equivalent to \(p\in T\), by subtracting the two Robin conditions on that common solution. The resolvent identity or subtraction of the two boundary equations gives
\[
 \|K_\eta p-K_\zeta p\|
 \le \min\{C_J/(\eta\zeta),\,\|K_\eta\|/\zeta,\,\|K_\zeta\|/\eta\}
                               |\eta-\zeta|\,\operatorname{dist}(p,T).
\]
Here the last two estimates follow since the difference has \(\eta\)-Robin data \(i(\eta-\zeta)f_\zeta\), or the corresponding \(\zeta\)-Robin data. Comparing the full volume fields is essential for this converse.

## Why a single Yukawa mass inequality remains incomplete

In the [positive-resolvent test](yukawa-trace-iteration.md#a-finite-rejection-criterion-with-a-resonant-shell) one may replace the finite-impedance cap by the exact limit \(\|E(Pp)\|^2\). This makes the first step succeed on every nonzero \(p\in T^\perp\), because the cap is zero and \(M_1(p)=\|(-\Delta_{E_i,D}+\lambda)^{-1}\gamma^*p\|^2>0\). The interface source map is injective, by testing arbitrary smooth prescribed interface traces. The limit does not give a complete first-step inequality on mixed data, even at exact resonance. In fact fix nonzero \(e\in T\) and any finite step count \(N\). With \(\phi=Ee\) extended by zero, the telescope gives
\[
 M_N(e)=\|\phi\|^2-(B^N\phi,\phi)<\|\phi\|^2 .
\]
The strictness follows because the spectral multiplier \(B(t)=4\lambda t/(t+\lambda)^2\) is positive for \(t>0\), and the nonnegative inner-exterior Dirichlet Laplacian has no \(L^2\) zero eigenvector. Its zero-energy eigenvector would have vanishing gradient by the Dirichlet form, and hence vanish in the connected exterior by square integrability. For any \(h\ne0\) in \(T^\perp\), continuity gives \(M_N(e+\epsilon h)<\|E e\|^2\) for sufficiently small nonzero \(\epsilon\), although \(e+\epsilon h\notin T\). This is a fixed finite-step limitation on boundary data. It does not construct a matched physical pair.

In an exact-double parity, a nonzero combination of the two independent physical quadratures with \(Pp=0\) exists if their projections into \(T\) are dependent. In that case the first step and sufficiently large finite impedance already reject that combination by (2). A full-rank projection is possible algebraically, so that first-step argument needs an additional input. The volume criterion (3) applies in either case. It replaces the multiple-step question by a direct solve whose physical observation must be shown nonzero to prove mismatch for the prescribed geometry. No universal nonzero lower bound is supplied for arbitrary doubly resonant pairs.
