# A spectral budget for radiation from a resonant shell

Let \(D_i\Subset D_o\) be nonempty smooth bounded connected domains in \(\mathbb R^3\), with connected exteriors and connected shell \(\Omega=D_o\setminus\overline{D_i}\). Fix \(\lambda=k^2>0\). The argument can use the full complex Dirichlet spectrum. If the obstacles share an axis and a transverse mirror plane, it also applies separately to each real rotation-invariant mirror sector. All counts and dimensions below use the chosen sector. Write \(r_j\) for the number of Dirichlet eigenvalues strictly below \(\lambda\), counted with multiplicity, and \(m_j\) for the multiplicity at \(\lambda\), for \(j=i,o,s\) denoting the inner solid, outer solid and shell.

For \(v\) in the resonant shell space \(E_s\), let \(t_o(v)=\partial_{\nu_o}v\) on \(\Gamma_o=\partial D_o\). Define
\[
 Pv(\omega)=\int_{\Gamma_o}e^{-ik\omega\cdot y}t_o(v)(y)\,dS_y,\qquad
 n=\dim\ker P,\qquad b=\dim\operatorname{ran}P=m_s-n .
\]
In a real sector the rank is over \(\mathbb R\). The range lies in the real form fixed by \(f(\omega)\mapsto\overline{f(-\omega)}\). The budget is
\[
 \boxed{\quad r_o\ \ge\ r_i+r_s+m_i+b.\quad} \tag{1}
\]
It holds without a scattering match. At a match for a unit plane wave, \(b\ge1\). In the common axial and mirror setting both standing sectors satisfy \(b_\pm\ge1\). In particular, a known \(r_o\le r_i+r_s+m_i\) excludes matching at the given \(k\), even if the shell has arbitrarily many eigenfunctions there. The test needs spectra of the solid and the shell, and uses no coordinate separation.

For unrestricted smooth mirror walls the [opposed-atom argument](opposed-atomic-projection.md#an-unconditional-radiation-rank-requirement-at-a-nested-match) moreover gives \(b_++b_-\ge3\) at a match. Thus two sectors each allowing at most one radiating dimension already exclude matching, irrespective of their multiplicities.

When either wall has a [rational radial meridian arc](rational-wall-atomic-escape.md), a match forces \(b_\pm\ge2\) in each standing sector. Thus \(r_o\le r_i+r_s+m_i+1\) in either sector excludes it. This applies to [both fitted walls](polynomial-wall-trace-rank.md). At \(m_s=b=2\) the [angular Gram test](gram-cauchy-recovery.md) recovers the unique candidate to test against the prescribed incidence.

## The interface kernel

Let \(V=H^1_0(D_o)\), and identify \(V_0=H^1_0(D_i)\oplus H^1_0(\Omega)\) with its image in \(V\) by zero extension. Functions in \(V_0\) have zero trace on the inner interface \(\Gamma_i\), while \(V\) permits a common nonzero trace there. Use the closed shifted form \(Q(u,v)=\int_{D_o}(\nabla\overline u\cdot\nabla v-\lambda\overline u v)\), or its real version in a real sector. Smooth boundaries give the trace and extension statements. In the rotation-invariant mirror sectors, a sector solution is also a weak solution against arbitrary tests, by averaging rotations and projecting the tests to the same parity.

The outer-solid eigenfunctions at \(\lambda\) that belong to \(V_0\) are exactly the fields formed by continuing a shell mode in \(\ker P\) through the inner interface. For the forward direction, extend the outer-solid eigenfunction \(w\) by zero across \(\Gamma_o\). Its distributional equation is
\[
 (-\Delta-\lambda)\widetilde w=(\partial_{\nu_o}w)\delta_{\Gamma_o}.
\]
Fourier evaluation at \(k\omega\) gives \(P(w|_\Omega)=0\). Restriction to \(\Omega\) is injective by unique continuation in \(D_o\). Conversely take \(v\in\ker P\), and let \(t_i(v)\) be its inner-wall derivative for the shell outward normal. The outgoing single layers satisfy
\[
 \widetilde v=S_o t_o(v)+S_i t_i(v),\qquad
 P_i t_i(v)=-Pv=0
\]
by zero extension and comparison of the outgoing coefficients. Each layer vanishes in the connected exterior of its generating obstacle by Rellich. Thus \(S_o t_o(v)\) equals \(v\) in \(\Omega\), is an interior Helmholtz field on the entire solid \(D_o\), and has zero trace on both walls. It is the required solid eigenfunction. This shows that the common eigenspace has dimension \(n\). It also gives \(n\le\min(m_i,m_s,m_o)\) by restriction and unique continuation. [Two-wall source identity and nonradiating kernel](resonant-incidence-test.md#what-the-outgoing-layer-coefficients-detect)

## Projection proof and exact remainder

Let \(Z_0\subset V_0\) be the direct sum of the two piece spectral subspaces through \(\lambda\). Its dimension is \(r_i+m_i+r_s+m_s\), and \(Q\le0\) there. Project \(Z_0\) in \(L^2(D_o)\) onto the strictly lower solid eigenspace of dimension \(r_o\). A vector in the kernel has a solid spectral expansion supported at or above \(\lambda\). Hence \(Q\ge0\) on such a vector. Equality holds, and the positive spectral weights force all the strictly higher coefficients to vanish. The vector is therefore an outer-solid eigenfunction belonging to \(V_0\). Conversely each such eigenfunction belongs to \(Z_0\) and has zero projection. The projection kernel consequently has dimension \(n\), proving (1). [Lean nonnegative spectral weights](../InverseScattering/SpectralWeights.lean) · [Lean dimension step](../InverseScattering/InterfaceSpectralBudget.lean)

There is an exact formula with an additional nonnegative term. Put \(K=\ker(Q|_{V_0})\), \(K_0=K\cap\ker(Q|_V)\), and take the compatible interface classes
\[
 {\cal C}=\{[v]\in V/V_0:\ Q(e,v)=0\text{ for every }e\in K\}.
\]
Since \(Q(K,V_0)=0\), the condition is independent of the representative. Each class in \({\cal C}\) has a lift \(h\) satisfying \(Q(V_0,h)=0\). Indeed, on the \(L^2\)-orthogonal complement of \(K\) in \(V_0\), the shifted form has a bounded inverse to its form dual by the gap in the piece spectra. Subtract from \(v\) the solution of the restricted form equation. Compatibility then handles the remaining tests from \(K\). Define \(Q_\Gamma([h],[h'])=Q(h,h')\), which is independent of the lifts because their differences belong to \(K\). The formula is
\[
 r_o=r_i+r_s+(m_i+m_s-n)+\operatorname{ind}_{-} Q_\Gamma . \tag{2}
\]
Here the negative index is the supremum of dimensions of subspaces of compatible classes on which the form is negative definite.

To prove (2), split off the above invertible complement of \(K\) in \(V_0\) by \(Q\)-orthogonality. Its negative index is \(r_i+r_s\). In the remaining space \(F\) the pairing map \(v\mapsto Q(\cdot,v)|_K\) has rank \(d=\dim K-\dim K_0\), since its annihilator in \(K\) is exactly \(K_0\). Choose a complement of \(K_0\) in \(K\) with basis \(e_1,\ldots,e_d\), and \(y_j\in F\) with \(Q(e_i,y_j)=\delta_{ij}\). Replace \(y_j\) by \(y_j-\tfrac12\sum_i e_iQ(y_i,y_j)\). The resulting span of the \(e_i,y_i\) is nondegenerate with form matrix having zero diagonal blocks and identity off-diagonal blocks. Thus its negative index is \(d=m_i+m_s-n\). Its \(Q\)-orthogonal complement in \(F\), modulo the radical \(K_0\), represents the compatible classes with form \(Q_\Gamma\). Indeed \(Q(K,v)=0\) eliminates the \(y_i\) coefficients and quotienting by \(V_0\) removes the \(e_i\), \(K_0\), and the invertible complement already split off. Negative indices add on these orthogonal blocks, giving (2). This is the form-domain version of the resonant interface count. [Related equatorial count and references](parity-spectral-count.md#the-even-index-from-compatible-equatorial-values)

The same splitting identifies the radical of \(Q_\Gamma\) with the outer-solid eigenspace at \(\lambda\) modulo the eigenfunctions that vanish on the interface. Thus its dimension is \(m_o-n\).

## Which part of the budget is used by a physical match?

For any family of matching incident fields in the chosen sector, the complex span of their common outgoing amplitudes has dimension at most \(b\), since \(A^\infty=-Pv/(4\pi)\) for the shell restriction \(v\). In a real sector use the complexification of \(P\). Since its real range lies in the fixed real form of angular conjugation, complexification preserves the rank. A unit plane wave has nonzero outgoing amplitude. Otherwise Rellich and continuation leave the incident wave alone, whose modulus is one on the wall. Each of the two axial standing waves also scatters nontrivially from a bounded nonempty domain. To see this, choose an interior point at a height where the standing wave is nonzero and follow a horizontal line to the boundary. Hence each matching standing sector consumes at least one unit of the budget (1). For a real standing wave one can see the nonzero rank directly on the imaginary shell mode \(q=\operatorname{Im}u\). The wall optical identity gives
\[
 -\int_{\Gamma_o} I\, t_o(q)\,dS=k\|A^\infty\|_{L^2(S^2)}^2>0,
\]
whereas the integral is zero for an outer nonradiating trace by Green's identity in \(D_o\). [Optical sign for standing data](compressed-wall-test.md#how-many-additional-samples-suffice)

Suppose a standing wave \(I\) matches and \(r_o=r_i+r_s+m_i+1\). Then \(b=1\), \(n=m_s-1\) and the negative index in (2) is zero. In particular both solids must have multiplicity at least \(m_s-1\) in that sector. There is also a determined non-scattering incidence for both walls. Let \(p=\operatorname{Re}u\), \(q=\operatorname{Im}u\) be the independent real standing shell components. Since \(Pq\ne0\), there is a unique \(\beta\in\mathbb R\) with \(P(p+\beta q)=0\). For \(v=p+\beta q\) the field \(S_ot_o(v)\) on \(D_o\) is a nonzero solid eigenfunction vanishing on both walls, by the interface characterization. The real part of the physical layer identity gives its entire extension
\[
 S_ot_o(v)=I+(1+\beta^2)\operatorname{Im}S_ot_o(q)\quad\text{in }D_o .
\]
Indeed \(\operatorname{Re}S_ot_o(p)=I+\operatorname{Im}S_ot_o(q)\) and \(\operatorname{Re}S_ot_o(q)=-\operatorname{Im}S_ot_o(p)\) there. For real traces, the imaginary layer is the entire sine-kernel Herglotz wave. Under \(Pv=0\), that imaginary layer is zero for \(v\) and the two imaginary layers for \(p,q\) satisfy the same real linear relation as their angular data. The entire right side is therefore a standing atomic incidence with a smooth Herglotz correction and zero Dirichlet traces on both walls. This removes scattering for that corrected incidence by direct uniqueness. It leaves the original pure standing match unanswered in the rank-one case. The [odd construction](standing-corrected-nodes.md) gives arbitrarily many strictly nested smooth walls for one corrected incident wave. If the radiating line in this sector consists of fields with a common finite spherical-harmonic cutoff about some center, the [infinite-degree theorem](finite-standing-multipoles.md) rules out a physical standing-wave match. More generally this holds if every amplitude on the line is a finite sum of polynomial angular factors times phases from real point sources. [Finite-center obstruction](finite-point-sources.md) [Atomic-plus-smooth non-scattering example](time-reversal.md#when-a-plane-wave-has-an-infinite-cyclic-space)

If \(n=0\), for example when either solid is nonresonant at \(\lambda\), the full shell multiplicity \(m_s\) is charged in (1). More generally \(n\le\min(m_i,m_o,m_s)\) bounds the budget without computing the radiation map. One may upper bound \(r_o\) by the strict count of any containing domain by zero extension and min–max. For symmetric sector bounds the container must preserve the corresponding symmetries. These necessary tests depend on the actual geometry; the compatible form has no automatic negative direction established by the present argument.

## The extra index can vanish at a radiating match

An explicit radial Herglotz match shows that nonzero radiation and exact physical matching by themselves do not imply a negative direction of \(Q_\Gamma\). Take \(k=1\) and concentric balls of radii \(a=1/2\) and \(R=a+\pi\). On a radius-\(s\) ball take incidence \(I(r)=\sin r/r\), with the continuous value at the origin. The scattered solution is \(-\sin(s)e^{-is}e^{ir}/r\). Its amplitude is unchanged by \(s\mapsto s+\pi\) and is nonzero for \(s=a\). On the shell, \(\sin(r-a)/r\) is a positive Dirichlet eigenfunction at energy \(1\) and hence is the simple ground state. The inner ball has no eigenvalue at or below \(1\). The outer ball has exactly one eigenvalue below \(1\) and none at \(1\). Its first radial root is \(\pi<R\) and the second is \(2\pi>R\). The first nonradial root is larger than \(R\). Indeed, for angular degree one the numerator \(\sin x-x\cos x\) increases on \((0,\pi)\) and decreases on \((\pi,R)\), with \(-\sin(1/2)+R\cos(1/2)>0\) at \(R\). Higher degrees have greater radial eigenvalues by the centrifugal potential in the Rayleigh quotient. It follows that \(r_o=b=1\), \(r_i=r_s=m_i=n=0\), and \(\operatorname{ind}_{-}Q_\Gamma=0\) by (2). The incident field in this example is a regular spherical average of plane waves. It provides no equality for a single plane wave.
