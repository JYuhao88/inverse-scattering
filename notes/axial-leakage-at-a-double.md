# One derivative identifies both standing traces at exact double resonance

Fix smooth strictly nested coaxial mirror-symmetric obstacles with connected exteriors and connected outer solid. Suppose the real **axisymmetric** Dirichlet eigenspaces at \(k^2>0\) have dimension exactly two in each reflection parity. Let \(T_E,T_O\) be their complex outer Neumann trace spaces, \(P_E,P_O\) the surface \(L^2\) orthogonal projections, and \(Z=\mathcal D_{e_z}\) the [outer axial generator](one-axial-generator.md). Everything defining the two operators
\[
       L_E=(1-P_O)Z|_{T_E},\qquad L_O=(1-P_E)Z|_{T_O}
\]
comes from the two walls at the specified frequency. Each uses only the axisymmetric exterior DtN operator on the outer wall.

If the single axial beam matches, then **both maps have rank exactly one**, and
\[
               \ker L_E=\mathbb C q_E,\qquad \ker L_O=\mathbb C q_O ,
\]
where \(q_E,q_O\) are the physical outer traces for the cosine and sine standing incidences. Thus rank zero in even one sector also rejects a candidate, even though it superficially leaves more allowable derivative directions. Ordinary containment of \(Zg\) in the opposite plane in *one step* recovers each physical standing direction, up to a complex scalar, conditional on a match. The orders \(+1,-1\) in azimuth are unneeded for this conclusion.

## Why the conjugate trace must leave the opposite plane

Under a match, independence of the two real quadratures in each parity and boundary continuation give \(T_s=\operatorname{span}_{\mathbb C}\{q_s,\overline q_s\}\). The single-layer interior identification gives \(\mathcal Pq_s=I_s\) for \(I_E=\cos(kz), I_O=\sin(kz)\), so \(Zq_E=-kq_O,\ Zq_O=kq_E\). To differentiate the other direction in the plane one must keep the outgoing correction. With outgoing and incoming layers \(S^\pm\), reality of \(I_s\) gives \(S^-\overline q_s=I_s\) inside \(O\). The difference of kernels is
\[
 \Phi^+(x,y)-\Phi^-(x,y)
     =\frac{ik}{8\pi^2}\int_{S^2}e^{ik\omega\cdot(x-y)}\,dS_\omega .
\]
The exterior scattered far field is \(A_s(\omega)=-(4\pi)^{-1}\int_\Gamma e^{-ik\omega\cdot y}q_s(y)\,dS_y\). Consequently
\[
 \mathcal P\overline q_s=I_s+H_{h_s},\qquad
 H_h(x)=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,dS_\omega,\qquad
 h_s(\omega)=-\frac{ik}{2\pi}\overline{A_s(-\omega)} .
\]
Both standing amplitudes are nonzero. The differentiated correction to \(Z\overline q_s\) has density \(ik\mu h_s\), where \(\mu=\omega_z\). If \(Z\overline q_s\) belonged to the opposite plane, equality of interior fields would give a linear dependence of \(I_{\bar s},H_{h_{\bar s}},H_{ik\mu h_s}\) with nonzero coefficient on the last term. Here \(\bar s\) denotes the opposite parity. Equality on the open outer solid extends to all of space by analyticity. Fourier uniqueness for finite measures separates the two polar atoms of the standing incidence from the two smooth angular densities. The resulting proportionality \(\mu h_s\in\mathbb C h_{\bar s}\) contradicts [first axial derivative independence](mixed-parity-jet-rank.md#the-first-axial-derivative-cannot-interchange-the-scattered-parities). This proves the assertion for either source parity. [Lean wall-cap obstruction](../InverseScattering/AxialDerivativeNonproportional.lean) · [Lean image, kernel and distance in the two-dimensional plane](../InverseScattering/AxialLeakagePlane.lean)

The same argument only requires exact dimension two in the **target** parity to force \(Z\overline q_s\notin T_{\bar s}\). At higher source dimension this proves positive rank of \(L_s\); other source directions can also survive. If only the source has dimension two, the target could contain other smooth angular corrections and the rank-one conclusion would need further input.

At arbitrary finite multiplicities \(d_s,d_{\bar s}\), consider the actual conjugate physical trace \(\overline q_s\). If each \(Z^j\overline q_s\), \(0\le j\le N\), stays in its corresponding parity space, then
\[
               d_s\ge2+\lfloor N/2\rfloor,\qquad
               d_{\bar s}\ge1+\lceil N/2\rceil .
\]
To see this, subtract the appropriate known multiple of the physical \(q\) in each parity. The interior fields that remain have angular densities \((ik\mu)^j h_s\). These are complex linearly independent for distinct orders: a polynomial vanishing times a nonzero continuous density on the sphere must vanish on an open latitude interval. In each parity the pure standing wave is an additional independent atomic measure. This works for any chosen subset of the derivative orders as well. It bounds the number of consecutive retentions of the conjugate trace whenever either multiplicity is known.

## A data-dependent positive lower bound for the nonzero singular value

For either sector let \(\sigma_s\) be the larger singular value of \(L_s\), in the \(L^2\) norms. At a match the rank-one calculation gives
\[
 \sigma_s=\frac{\operatorname{dist}_{L^2}(Z\overline q_s,T_{\bar s})}
                  {\operatorname{dist}_{L^2}(\overline q_s,\mathbb C q_s)} .
\]
The numerator has a positive bound depending only on the physical standing amplitudes, the outer wall, and interior sample positions. Choose three interior points \(p_j\) for which the three columns \(I_{\bar s}(p_j),H_{h_{\bar s}}(p_j),H_{ik\mu h_s}(p_j)\) have rank three. Such a triple exists inside any nonempty open subregion because the three analytic functions are linearly independent on it. Take a unit vector \(w\in\mathbb C^3\) perpendicular to the first two columns. Then
\[
 \operatorname{dist}_{L^2}(Z\overline q_s,T_{\bar s})
 \ \ge\
 \frac{\left|\sum_j\overline w_j\,H_{ik\mu h_s}(p_j)\right|}
      {\left\|\sum_j\overline w_j\,\Phi^+(p_j,\cdot)\right\|_{L^2(\Gamma)}}>0 .
\]
Indeed the observation functional obtained by applying \(w^*\) to the three single-layer samples vanishes on the entire opposite trace plane. Applied to \(Z\overline q_s\), it gives the numerator because the incident contribution is a multiple of the first column. Its operator norm is the displayed denominator, by the complex \(L^2\) pairing, and cannot be zero. This tests the size of the nonzero singular value as well as the zero one, using only one traveling far field and its reflection.

## Verifying candidates on unchanged walls

When the two kernels are complex lines, choose arbitrary nonzero generators \(v_E,v_O\) of them. Matching requires \(Zv_E\) to be a nonzero multiple of \(v_O\), \(Zv_O\) to be a nonzero multiple of \(v_E\), and the product of the two multiples to be \(-k^2\). These tests are independent of the scalar normalizations. Conversely, if they hold, \(Z\) on their sum has the eigenvalues \(\pm ik\). If the outer solid meets its axis, the [one-generator characterization](one-axial-generator.md) then proves an actual axial match. In the toroidal case apply its additional radial observation to a \(+ik\) eigenvector. The [outer-wall model attaining equality](axial-invariant-space.md#why-this-still-permits-an-axial-match) exhibits precisely why the second Dirichlet wall matters. This is an exact finite procedure for the two given planes; at present there is no geometric proof that one necessary test always fails for every admissible pair.
