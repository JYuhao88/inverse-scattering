# Separating-sphere traces force two downward dipole levels

Let \(P=B_s(p)\) and \(B_b(c)\) be an off-center pocket and reference ball, with \(s<|c-p|\), and let \(\kappa\) be the first positive zero of \(j_1\). Consider a sequence of one-wave experiments at \(k_j\to k_*=\kappa/s\), with any unit directions \(d_j\). The smooth sound-soft reference \(D_j\) is squeezed between concentric balls about \(c\) of radii \(b-\epsilon_j,b+\epsilon_j\), and the smooth sound-soft comparison \(C_j\) has closure in the \(\epsilon_j\)-neighborhood of \(\partial P\), with \(\epsilon_j\to0\). Each physical exterior is connected. Suppose that the physical complete complex far fields of \(D_j,C_j\) for the same unit traveling plane wave differ by a quantity tending to zero in \(L^2(S^2)\). No symmetry or capacity-density assumption is made.

Fix any \(s<R<|c-p|\) and \(\beta\ge0\). For large \(j\), \(C_j\) is strictly inside \(B_R(p)\). Write \(\lambda_m^{(j)}(R,\beta)\) for the eigenvalues, counted with real multiplicity, on \(B_R(p)\setminus\overline C_j\), with zero Dirichlet data on \(\partial C_j\) and real Robin condition \(\partial_\nu v+\beta v=0\) on \(\partial B_R(p)\). A necessary condition for the proposed near-match sequence is
\[
                  \lambda_3^{(j)}(R,\beta)<k_j^2
                  \qquad\text{for all sufficiently large }j . \tag{1}
\]
Moreover, for \(R-s\) sufficiently small the mixed eigenvalues in positions \(2,3,4\) converge to the first Dirichlet dipole level of \(P\). In this case at least two levels of that cluster must be strictly below the actual measured \(k_j^2\). Thus any comparison class with a reverse third-eigenvalue bound on one such separating sphere admits a uniform near-ball far-field gap on a sufficiently small compact band about \(k_*\), within the stated shrinking-neighborhood geometry.

## Every unnormalized real phase develops a large trace

Translate to \(p\) for all spherical harmonics, restoring unit incident amplitude by the common plane-wave phase if desired. Put \(S_R=\partial B_R(p)\), let \(u_j\) denote the physical comparison total, and let
\[
             f_j(\xi)=\gamma_{S_R}\operatorname{Re}(\xi u_j),
                    \qquad \xi\in\mathbb C .
\]
Along any subsequence we may arrange \(d_j\to d_*\). The two-sided squeeze and the proposed far-field convergence then give \(A_{C_j}\to A_{B_b(c)}\) in \(L^2(S^2)\) with the limiting \(k_*,d_*\). In particular the far-field amplitudes are bounded along the whole sequence. This is the [fixed-sphere reference convergence](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze).

For each phase \(v_j=\operatorname{Re}(\xi u_j)\), subtract the smooth incident quadrature and the regular Herglotz correction that cancels the incoming conjugate scattered field. After this subtraction \(v_j-h_j(\xi)\) is outgoing in \(|x-p|>R\). The correcting \(h_j(\xi)\) is bounded in every fixed local \(C^m\) norm by \(C_m|\xi|\), since its angular density has size \(O(|\xi|)\) in \(L^2(S^2)\) from the measured amplitudes on a compact positive frequency band. This is precisely the real-phase correction in [the normalized phase argument](near-ball-missing-cap-gap.md#real-phases-of-the-physical-fields), also in the [signed proof](../experiments/danus/signed-runs/near-ball-missing-cap-gap/816c26e730b01514.md).

In fact,
\[
                    \inf_{|\xi|=1}\|f_j(\xi)\|_{L^2(S_R)}
                              \longrightarrow+\infty . \tag{2}
\]
Otherwise choose unit phases with bounded Dirichlet traces, and extract \(\xi_j\to\xi\), \(|\xi|=1\), and \(d_j\to d_*\). Let \(T_k\) be the outgoing spherical Dirichlet-to-Neumann operator on \(S_R\). On degree \(\ell\) its multiplier is \(k(h_\ell^{(1)})'(kR)/h_\ell^{(1)}(kR)\). The spherical recurrence and the comparison \(|h_{\ell-1}^{(1)}|\le |h_\ell^{(1)}|\) give
\[
            \left|t_\ell(k)+(\ell+1)/R\right|\le k .
            \tag{3}
\]
For \(\ell=0\) this follows from the exact outgoing monopole. The comparison for higher orders follows term by term from the finite positive-coefficient magnitude polynomial. These are the same spherical estimates used in the [signed phase construction](../experiments/danus/signed-runs/near-ball-missing-cap-gap/816c26e730b01514.md); see also [NIST finite Hankel magnitude formula](https://dlmf.nist.gov/10.49.E17) and [NIST spherical derivative recurrence](https://dlmf.nist.gov/10.51.E2).

The outgoing corrections \(v_j-h_j(\xi_j)\) thus have bounded Cauchy traces in \(L^2(S_R)\times H^{-1}(S_R)\). The exterior Green formula on \(S_R\) bounds all spatial derivatives on each compact set strictly outside that sphere. Indeed the separated free kernel and its normal derivative there have uniformly bounded angular Sobolev norms; they can be paired directly with these traces. Adding back \(h_j\), use a diagonal subsequence to obtain a smooth Helmholtz field throughout \(|x-p|>R\). The limit is identified on the far annulus by the individual spherical coefficients. For each fixed index the scattered coefficient is the far-field coefficient in the translated frame times \(k_j i^{\ell+1}h_\ell^{(1)}(k_j r)\); convergence of the far patterns and of the incident waves identifies its limiting real phase. Angular completeness now gives equality on that annulus with \(\operatorname{Re}(\xi U_B)\), where \(U_B\) is the continued physical reference-ball total. Unique continuation carries the equality through \(\{|x-p|>R\}\setminus\{c\}\). Since \(c\) is strictly outside \(S_R\), the smooth limit would extend that nonzero unit phase through \(c\).

This is impossible. Such a regular extension would give an entire real Helmholtz solution vanishing on the reference sphere. Inside the reference ball it is zero or a Dirichlet eigenfunction, and therefore has an entire continuation as a finite sum of regular spherical Bessel modes. That continuation is \(O(1/r)\) along every ray. It cannot equal a nonzero traveling real phase plus a decaying scattered correction. This uses [the off-center pocket phase singularity](near-ball-off-center-pocket-resonance.md#the-two-phases-cannot-reach-the-center-from-the-common-exterior). It proves (2). For each fixed spherical degree cutoff \(J\), the same outgoing coefficient identity gives
\[
                 \|\Pi_{\le J} f_j(\xi)\|_{L^2(S_R)}
                          \le C_J|\xi|
\]
uniformly. Thus the diverging mass in (2) lies in arbitrarily high angular degrees.

## Strictly negative Robin energy on a three-dimensional space

Extend \(v_j=\operatorname{Re}(\xi u_j)\) by zero inside the actual solid, as an \(H^1(B_R(p))\) function. It is admissible for the mixed Robin quadratic form. Green's identity and the outgoing correction give
\[
 \begin{split}
 Q_j(v_j)
 &:=\int_{B_R(p)}(|\nabla v_j|^2-k_j^2|v_j|^2)
                      +\beta\|f_j(\xi)\|_{L^2(S_R)}^2\\
 &=\operatorname{Re}\langle (T_{k_j}+\beta) f_j(\xi), f_j(\xi)\rangle
          +\operatorname{Re}\langle b_j(\xi), f_j(\xi)\rangle ,
 \qquad b_j(\xi)=\partial_\nu h_j(\xi)-T_{k_j}\gamma h_j(\xi).
 \end{split}                                                   \tag{4}
\]
Here \(b_j(\xi)\) is bounded in spherical \(L^2\) by \(C|\xi|\), using \(T_k:H^1(S_R)\to L^2(S_R)\) from (3). For any fixed \(M>0\), (3) bounds the real multiplier \(\operatorname{Re}t_\ell+\beta\) above by \(-M\) for every sufficiently high degree, uniformly in \(j\). The bounded projection onto the remaining finite set of degrees therefore gives
\[
       Q_j(v_j)\le
       -M\|f_j(\xi)\|_2^2+C_M|\xi|^2+C|\xi|\,\|f_j(\xi)\|_2 .
\]
Thus the energy divided by squared trace norm tends uniformly to \(-\infty\) on unit phases. In particular the form is strictly negative on the full two-dimensional real physical phase space for large \(j\).

Choose a real \(\varphi_0\in C_c^\infty(P)\) with Rayleigh quotient strictly below \(k_*^2\) by approximation of the first ball Dirichlet mode. For large \(j\) its support is free of \(C_j\), \(Q_j(\varphi_0)<0\), and its bilinear form pairing with each physical phase is exactly zero. Indeed the phase solves Helmholtz near \(\operatorname{supp}\varphi_0\), and \(\varphi_0\) has zero outer trace. The trial is independent of the phases since a nonzero phase has nonzero trace on \(S_R\) by (2). This gives a three-dimensional strictly negative space, and min–max proves (1).

## The near-match geometry has a Dirichlet limit at the pocket wall

**Wall impermeability theorem.** Under the same near-match hypotheses, define the shifted mixed forms on \(L^2(B_R(p))\) by
\[
       a_j(w)=\int_{B_R(p)}(|\nabla w|^2+|w|^2)
                      +\beta\|\gamma_{S_R}w\|_2^2 ,
 \qquad w\in X_j:=\{w\in H^1(B_R(p)):w=0\text{ a.e. in }C_j\},
\]
with value \(+\infty\) outside \(X_j\). They Mosco-converge to the same expression on the direct sum of the Dirichlet pocket and the exterior annulus with zero inner trace and Robin outer boundary. In particular, every \(H^1\)-weak limit of bounded tests vanishing inside the actual comparison solids has zero trace on the entire pocket surface. This holds for any separating radius \(R\) in the theorem, even when the exterior annulus contributes lower spectral levels.

Let \(w_j\in H^1(B_R(p))\) be bounded, zero almost everywhere inside \(C_j\), and weakly convergent to \(w\). On a further subsequence, take one of the \(L^2\)-normalized physical real phases \(v_{1,j}\) from the [strong pocket energy argument](pocket-dipole-capacity-density.md#strong-convergence-of-the-two-normalized-phases). It converges strongly in \(H^1(B_R(p))\) to a nonzero dipole \(v_1\) inside \(P\) extended by zero outside. For any smooth compactly supported \(\chi\) in \(B_R(p)\), the test \(\chi w_j\) is admissible in the actual exterior variational equation. Its trace on the smooth actual wall is zero by its \(H^1\) zero extension. Passing the strong phase and weak test limits gives
\[
        0=\int_{B_R(p)}(\nabla v_1\cdot\nabla(\chi w)-k_*^2 v_1\chi w)
          =\int_{\partial P}\partial_{\nu_P}v_1\,\chi\,\gamma_{\partial P}w .
\]
The dipole normal trace is a nonzero multiple of a linear function of \(\omega=(x-p)/s\), with a surface-null zero great circle. Hence \(\gamma_{\partial P}w=0\) almost everywhere. Conversely an \(H^1(B_R(p))\) test with zero trace on \(\partial P\) is approximated in \(H^1\) by functions that vanish in an open neighborhood of that wall. For this, approximate separately on the two smooth pieces, using zero inner trace on each and allowing free outer trace on \(S_R\). For each such approximation, its support misses \(C_j\) for all sufficiently large \(j\). A diagonal choice gives recovery.

These two facts yield convergence of any fixed mixed eigenvalue to the eigenvalue of the direct sum of the Dirichlet ball \(P\) and the Dirichlet-inner, Robin-outer annulus. To see this directly, recover finite joint trial subspaces for the upper bound by min–max. For the lower bound, the first finitely many zero-extended normalized eigenfunctions are \(H^1\)-bounded by their bounded eigenvalues and \(\beta\ge0\). Their strong \(L^2\) limits remain orthonormal and have zero pocket-wall trace. Weak lower semicontinuity of gradient and Robin terms gives the Rayleigh inequality on their entire span. This also gives Mosco convergence for the coercively shifted forms.

On the annulus a simple radial-line estimate gives first eigenvalue at least \(2s^2/[R^2(R-s)^2]\), even for \(\beta=0\). Namely each radial test vanishes at \(s\), so Cauchy–Schwarz gives \(|w(r)|^2\le(r-s)s^{-2}\int_s^R t^2|w'(t)|^2dt\). Multiply by \(r^2\), integrate, and then integrate over all angles. The lower bound exceeds \(k_*^2\) for \(R\) sufficiently close to \(s\). The limit then has just one eigenvalue strictly below the threefold dipole, and the next three eigenvalues are \(k_*^2\). This proves the cluster statement following (1).

For the associated conditional gap, fix this \(R,\beta\) and restrict comparison experiments to the actual finite-\(j\) spectral condition \(\lambda_3(R,\beta)\ge k^2\). Choose any compact positive band around \(k_*\) containing no other multiple pocket level. If no uniform tolerance and positive discrepancy existed, compactness of the wavenumber band and of the unit sphere would produce a near-match sequence. Away from \(k_*\) the [multiplicity test](near-ball-off-center-pocket-resonance.md) already excludes its limit, and at \(k_*\) (1) contradicts the assumed spectral condition.

This result uses physical data from one wave, with no prior bound on the unnormalized fields. It leaves the case in which the approximating dipole cluster has at least two levels below the measuring frequency. The separation bound is conditional on the actual truncated spectrum, which is a bounded-domain variational test on the comparison geometry.

## Dense material with a connected exterior and no wall symmetry

The reverse bound in (1) occurs for actual smooth comparisons, even with positive capacity density at every fixed cap radius. Choose \(R\) as above, and take a thin inward layer with radii \(s-2a<r<s-a\), where \(a>0\) is small and \(r=|x-p|\). Its full closed layer disconnects the exterior, so use it only for a mixed-spectrum limit. In the truncated ball the complete layer gives the direct sum of the Dirichlet ball of radius \(s-2a\) and an inner-Dirichlet outer-Robin annulus starting at \(s-a\). The annular first level still exceeds \(k_*^2\) for small \(a\), by the radial-line estimate with \(s-a\) in place of \(s\). The first inner dipole is at \(\kappa^2/(s-2a)^2>k_*^2\). The complete-layer mixed third eigenvalue therefore exceeds \(k_*^2\).

For each fixed \(a\), drill smooth tiny angular apertures. For example, use a sum \(\alpha_\eta(\omega)\) of three smooth cutoffs, supported on disjoint round angular caps of radii tending to zero with \(\eta\). Choose each cutoff radial about its cap center and nonincreasing in polar angle, with value one near the center and nonzero angular derivative as it decreases through \(1/4\). Center the three caps at linearly independent directions and give the three superlevel caps \(\{\alpha_\eta\ge1/4\}\) distinct angular radii. Take the actual open solid
\[
 C_{a,\eta}
 =\left\{r>0:\ (r-s+2a)(s-a-r)>a^2\alpha_\eta(\omega),\
                       \omega=(x-p)/r\right\}.
\]
The radial factor is positive only in the intended layer and has maximum \(a^2/4\). Its derivative vanishes only at the midpoint radius, where the defining gradient is nonzero on the wall by the angular cutoff condition. Thus the wall is smooth. Over the complement of the three closed superlevel caps its material fibers are nonempty intervals containing the midpoint, so the solid is connected. Every point of the open exterior can reach either the inner ball by an inward ray or the outer region by an outward ray. The interiors of the deleted caps give open connections between those regions. This proves connectedness of the physical exterior.

At fixed \(a\), away from the three central directions every point in the complete layer's open interior eventually belongs to \(C_{a,\eta}\). A sequence of bounded \(H^1\) functions vanishing in these perforated solids has weak limits vanishing in that full layer, by compactness in \(L^2\). Recovery for tests already vanishing in the full layer is immediate since \(C_{a,\eta}\) is a subset of it. The same min–max argument as above proves convergence of the mixed eigenvalues as \(\eta\downarrow0\) for this fixed \(a\). For any sequence \(a_j\downarrow0\) choose \(\eta_j\downarrow0\) sufficiently small that the actual \(\lambda_3^{(j)}(R,\beta)>k_*^2\). By inclusion of the corresponding form domains, the eigenvalues of the perforated layer are bounded above by the complete-layer eigenvalues, whose third tends to \(k_*^2\) as \(a_j\to0\). Thus \(K_j=\sqrt{\lambda_3^{(j)}(R,\beta)}>k_*\) and \(K_j\to k_*\). The verified reverse condition holds for \(k\le K_j\). For each \(0<k_-<k_*\) there exist \(j_0,\epsilon_0,\sigma>0\) such that the full \(L^2\) gap is at least \(\sigma\) for every \(j\ge j_0\), every reference \(D\) squeezed at width \(\epsilon_0\), every unit incidence, and \(k_-\le k\le K_j\). Otherwise, with comparison index \(j\ge n\), reference width at most \(1/n\), and gap tending to zero, any positive limiting frequency below \(k_*\) has pocket multiplicity at most one, and at \(k_*\) the reverse condition contradicts (1). If \(s<b\), the same statement holds on \(0<k\le K_j\), by the static argument for a zero limit. The construction supplies no claim for \(k>K_j\).

These actual walls can have no nonidentity Euclidean symmetry. At fixed \(a\) the unchanged open spherical wall patches occupy more than half the wall area for sufficiently small \(\eta\). On each aperture neighborhood, the two changed radial sheets have monotone radial variation at most \(a/2\) as a function of polar angle from that aperture center. The surface-of-revolution area there is \(O_s(\eta^2+a\eta)\), by bounding the graph area integrand by a constant times \(\sin\theta(1+|\partial_\theta r|)\). Any wall symmetry must map some open unchanged sphere patch into another unchanged sphere patch by the area bound, and hence fixes their center \(p\). On the midpoint sphere the deleted set consists of three caps with distinct radii, so each is preserved, as is each of its centers. The three center directions are linearly independent, forcing the orthogonal part to be the identity.

Finally, fix \(0<r\le s/4\) and \(y\in\partial P\). Shift \(y\) radially to \(y_j\) on the midpoint sphere. Its chord-radius \(r/2\) cap lies in \(\overline B_r(y)\) for large \(j\). Remove the three aperture-support caps. The remaining spherical area, all in \(\overline C_j\), is at least \(\pi r^2/8\), uniformly in \(y\) for large \(j\), since the full chord cap has area \(\pi r^2/4\) and the removed total area tends to zero. The normalized surface measure on this compact set has Newton energy at most \(16/r\). Indeed, for any point on the midpoint sphere the chord shell measure is \(2\pi t\,dt\), so integration of \(1/t\) over points within chord distance \(r\) is at most \(2\pi r\). All pairs in the selected cap have distance at most \(r\). The capacity-energy characterization gives \(\operatorname{cap}(\overline C_j\cap\overline B_r(y))\ge r/16\), at every such fixed radius. The exclusion of this family at the first dipole uses the strict mixed-spectrum condition even though material remains present with uniformly positive local capacity density.

The native review verified separating-sphere trace blowup, the strict Robin sign, the wall-impermeability limit, and the asymmetric smooth-aperture example with its shape-dependent cutoff. [Signed review receipt](../experiments/danus/signed-runs/off-center-dipole-robin-detuning/receipt.json)
