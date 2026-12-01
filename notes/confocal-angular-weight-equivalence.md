# Finite exponential angular weights for perturbations of a confocal wall

Fix one centered triaxial confocal reference \(D_b\), one \(k>0\), and the chart \(X(r,\omega)\) with \(\lambda-a_3=r^2\). Let \(L=-\Delta_{S^2}/4\), let \(T=L+P\) be the confocal angular operator with its quadratic multiplication potential \(P\), and choose the real joint eigenbasis of \(T,H\). Label this basis by the ordered eigenvalues of \(T\) and the ordered round eigenvalues \(\mu_\ell=\ell(\ell+1)/4\), including multiplicities. The subspace \(\mathcal E_\ell\) with label \(\ell\) has dimension \(2\ell+1\), and the spectrum of \(T|_{\mathcal E_\ell}\) lies in \([\mu_\ell-\|P\|_\infty,\mu_\ell+\|P\|_\infty]\). This labeling may split an eigenspace of \(T\); each chosen subspace still reduces \(T\) and \(H\). Let \(Q_\ell\) denote its orthogonal projection and \(P_j\) the round degree-\(j\) projection. [Global angular operators](confocal-scattering-commutation.md#global-angular-operators) · [Joint eigenbasis and single-mode tail estimates](triaxial-complex-modes.md#the-joint-basis-and-its-exact-factorial-tails)

## Block estimates and transfer

For any finite \(\tau\ge0\) and \(s\in\mathbb R\) there is equivalence of the two norms
\[
 \bigg(\sum_j e^{2\tau j}(1+j)^{2s}\|P_j u\|_2^2\bigg)^{1/2}
 \quad\text{and}\quad
 \bigg(\sum_\ell e^{2\tau\ell}(1+\ell)^{2s}\|Q_\ell u\|_2^2\bigg)^{1/2}.
 \tag{1}
\]
The constant depends on the potential, \(\tau\), and \(s\). In particular this statement applies to cluster subspaces directly, without summing the individual estimates over all modes within either cluster.

For \(j>\ell\) separated enough, set \(X=P_{\ge j}|_{\mathcal E_\ell}\), \(A=L|_{\operatorname{ran}P_{\ge j}}\), \(B=T|_{\mathcal E_\ell}\). Multiplication by \(P\) has round bandwidth two. Since \(L\) commutes with \(P_{\ge j}\), the exact identity is
\[
 AX-XB=-P_{\ge j}P P_{\ge j-2}|_{\mathcal E_\ell}=:F.
\]
The range of \(X\) belongs to the domain of \(A\) by smoothness of the joint modes. For any real \(c\) strictly between the two spectral sets,
\[
 X=\int_0^\infty e^{-t(A-c)}F e^{t(B-c)}\,dt .
\]
This follows by differentiating \(e^{-t(A-c)}Xe^{t(B-c)}\); the separated spectra make the endpoint at infinity zero in operator norm. In particular \(\|X\|\le\|F\|/(\mu_j-\mu_\ell-\|P\|_\infty)\). For \(j<\ell\) apply the same argument to \(X=P_{\le j}|_{\mathcal E_\ell}\), using the reversed semigroup signs and the bandwidth identity \(P_{\le j}P=P_{\le j}P P_{\le j+2}\). On either side the gap is at least \(|j-\ell|^2/8\) once \(|j-\ell|\) exceeds a fixed threshold. Iterating with step two gives
\[
                   \|P_jQ_\ell\|\le C\,\frac{B_0^{|j-\ell|}}{|j-\ell|!}.
 \tag{2}
\]
In fact this bounds the entire appropriate tail projection. For the factorial, the product of squares of the positive integers of the same parity up to \(m\) bounds \(m!\) from above, by pairing each integer with its predecessor. Omitting the fixed bottom factors only costs a constant.

To prove (1), expand \(P_j u=\sum_\ell P_jQ_\ell u\). The exponential ratio is at most \(e^{\tau|j-\ell|}\), and the ratio of polynomial weights is at most \((1+|j-\ell|)^{|s|}\). Thus the scalar majorant for the operator matrix is dominated by the convolution kernel \(C e^{\tau m}(1+m)^{|s|} B_0^m/m!\) for \(m=|j-\ell|\). This kernel is summable, giving the norm bound by the discrete \(\ell^1\)-to-\(\ell^2\) convolution inequality. The reverse follows identically from adjoints \(Q_\ell P_j\). The calculation on finite expansions extends by completion. In a fixed radial interval, this comparison also holds after radial integration and for each radial derivative, since the angular projections are independent of \(r\).

## Application to a fixed finite weight in the physical problem

Fix a real spherical polynomial \(p\), for example \(p(\omega)=\omega_1^2\omega_2^2\). Perturb the wall to \(r=r_b+\varepsilon p(\omega)\). Choose a fixed real smooth radial cutoff \(\chi=1\) near \(r_b\) and zero beyond a fixed finite radius. Flatten the exterior by \(R=r+\varepsilon\chi(r)p(\omega)\), keeping \(\omega\) fixed. For small real \(\varepsilon\) this is a diffeomorphism. The reference equation, after multiplication by the nonzero real chart factor, is
\[
 \mathcal L_0=D(r)\partial_r^2+\tfrac12D'(r)\partial_r
                       + k^2r^4-4r^2T+4H
\]
with \(D(r)=(r^2+\beta_1)(r^2+\beta_2)\). The angular differential part is polynomial in the three rotation vector fields with constant coefficients depending polynomially on \(r\); its zeroth order coefficients are spherical polynomials. [Global confocal and signed radial formulas](triaxial-confocal-input-audit.md)

Use round weighted \(H^2_\tau\) on a fixed closed confocal annulus with inner level \(r_b\), outer level beyond the cutoff support. Concretely, use the sum in squares of the norms in (1) with \(s=2-h\) on \(\partial_r^h u\), \(h=0,1,2\), integrated in \(r\). Its \(L^2_\tau\) source norm uses \(s=0\). A rotation preserves every round block and is of size at most \(\sqrt{j(j+1)}\) on degree \(j\), so it maps each weighted \(H^{s+1}\) to weighted \(H^s\). Multiplication by a fixed spherical polynomial is bounded at each of these orders: it has finite bandwidth, and each block is bounded by the unweighted \(L^\infty\) norm of the multiplier. Products of such bounded multiplication operators are bounded too.

The pulled-back equation uses the exact substitutions
\[
 \partial_R=(1+\varepsilon\chi' p)^{-1}\partial_r,\qquad
 L_i\big|_R=L_i\big|_r-
   \frac{\varepsilon\chi L_i p}{1+\varepsilon\chi'p}\partial_r .
\]
The inverse multiplier is the operator norm Neumann series on each of the finitely many weighted spaces in question for small enough \(\varepsilon\) at fixed \(\tau\). Radial derivatives and rotation derivatives of this coefficient bring only fixed smooth radial factors, spherical polynomials, and powers of the same inverse multiplier. Coefficients polynomial in \(R\) expand finitely. This yields, for fixed \(\tau\), a bound
\[
       \|(\mathcal L_\varepsilon-\mathcal L_0)u\|_{L^2_\tau}
                          \le C_\tau |\varepsilon|\|u\|_{H^2_\tau},
 \tag{3}
\]
with the left side supported in the chosen annulus. No complex extension of the radial cutoff is used.

For homogeneous wall data let \(G_0\) be the actual outgoing source solver for \(\mathcal L_0\) with compact radial support in that annulus, restricted to the annulus. The usual fixed-frequency exterior Dirichlet local \(H^2\) estimate gives the unweighted source-to-field bound. Here the source in the physical equation is obtained by dividing by the confocal chart multiplier, uniformly bounded away from zero in the annulus. The solver commutes with each \(Q_\ell\). Indeed after projection the radial equations preserve the homogeneous data and the outgoing condition, and reconstruction of the finitely many fixed angular modes in \(\mathcal E_\ell\) preserves the physical Sommerfeld condition. Apply the unweighted estimate to \(Q_\ell u\) with source \(Q_\ell f\) in the premultiplied equation. The unweighted product \(H^2\) norm and the joint norm with polynomial weights \(s=2-h\) are equivalent by (1) at \(\tau=0\), with constants independent of the projection label. Square, multiply by \(e^{2\tau\ell}\), and sum to obtain \(\|G_0 f\|_{H^2_\tau}\le C_\tau\|f\|_{L^2_\tau}\), returning to the round norm via (1). This avoids any need for a sign estimate on an artificial outgoing DtN form. The solver is the physical radiation solution before its restriction. [Reference outgoing projection and boundary estimates](triaxial-confocal-input-audit.md#physical-boundary-pairing)

Use the physical total field \(U_0\) of the exact reference as a starting solution. On the fixed annulus \(U_0\) has finite \(H^2_\tau\) norm for every finite \(\tau\) by the factorial angular and radial estimates (or the same band estimates for the entire incident field). The correction solves
\[
 w=-G_0(\mathcal L_\varepsilon-\mathcal L_0)(U_0+w).
\]
Equations (1) and (3) give a contraction for \(|\varepsilon|\) below a threshold depending on \(\tau\). Its annular solution determines a global outgoing correction by the source solver, with zero wall data in flattened coordinates. The flattening is the identity at infinity, so the incident wave is unchanged. After undoing the flattening, physical exterior uniqueness identifies the result as the total field of the perturbed wall. The perturbation of the total field is \(O_\tau(|\varepsilon|)\) in the fixed annular pulled-back norm. This comparison is available for any prescribed finite weight by choosing a sufficiently small perturbation.

## Limit on the continuation claim

At any fixed outer confocal level strictly beyond the cutoff support the physical field and its radial trace have the corresponding exponential angular bounds by the radial Sobolev trace theorem. The complex reference propagation from this level along fixed compact radial paths incurs a factor \(e^{C\ell}\). Evaluation at complex angles with \(\|\omega\|\le A\) incurs at most \(C_A^{\ell+1}\). Choosing the initial \(\tau>C+\log C_A\) therefore gives normal convergence on any specified compact radial and angular target of this form for sufficiently small \(\varepsilon\). This propagation uses the unchanged radial equation past the cutoff, with the exterior solution continued as a homogeneous separated field; it need not be identified with the pulled-back field within the cutoff. A fixed nonzero perturbation has only the weights secured by its own smallness bound. In particular, the inverse multiplier and Grönwall costs do not produce a uniform threshold as \(\tau\to\infty\). The global moving-meridian argument for the exact reference uses estimates at arbitrarily large complex angles and so requires an additional argument beyond this finite-weight comparison. [Complex radial and angular growth for the exact reference](triaxial-complex-modes.md) · [Moving meridian zero-set application](triaxial-moving-meridian.md#positive-envelopes-over-the-phase-plane)

For the local collar and focal-core argument, the finite weight can be used directly in confocal coordinates. On any fixed compact real signed-radial interval containing zero, \(D\) is nonzero, so choose a thin complex tube avoiding its zeros and apply the same degree-uniform ODE bound there. A sufficiently large **finite** weight gives normal convergence of the perturbed physical continuation off the focal disk on fixed compact sets, and of the two separate signed face branches on any fixed compact patch in the interior of that disk. The latter branches and their Cartesian first derivatives converge to the respective branches of the exact reference by the signed local diffeomorphisms. This form of convergence preserves both a mismatch of the two face Cauchy traces and a nonzero trace on a chosen face. Such points can be chosen simultaneously at the exact reference: the reference face Cauchy traces fail to agree on every open interior patch, and on any patch on which a face value is nonzero at a point, that nonvanishing persists on a smaller open patch. Nonzero values on at least one face follow from the reference radial energy argument up to \(r=0\). This provides the local inputs for the first-contact and focal-core exclusion without requiring that the *difference* of the two reference fields be single-valued across the focal disk. [Signed face identification and removal](triaxial-focal-disk.md#no-interior-patch-admits-one-extension-from-both-faces) · [Focal-core and collar argument](weighted-triaxial-data.md#excluding-a-uniformly-thin-focal-core-without-energy-bounds-on-the-candidate)
