# Finite-source exclusion on polynomial radial walls

Fix \(k>0\). Let \(D\) be a sound-soft obstacle with positive radial profile \(R(\mu)\), where \(\mu=\omega\cdot e_z\) and \(R\) is a real polynomial of degree \(n\ge2\). Consider rotation-invariant incidences and far fields about this axis. If an entire incident field has an outgoing far field represented by finitely many real point multipoles, its outgoing far field is zero. In particular, once the no-entire-Dirichlet-mode theorem for positive polynomial radial walls is applied, the map from rotation-invariant finite angular measures to the far-field quotient by finite multipoles is injective. The argument uses no mirror parity. The shell application below can use either mirror sector when both obstacles have that symmetry.

## An isolated characteristic singularity

Write \(\Phi(X)=e^{ik\sqrt{X\cdot X}}/(4\pi\sqrt{X\cdot X})\) with the positive root at real points. By exterior Rellich and unique continuation, a finite outgoing representation agrees with the physical scattered field wherever both are regular in the exterior. After merging terms and discarding removable singularities, all genuine centers lie strictly inside \(D\). An exterior center would contradict local regularity. At a wall center the highest point multipole has a singular leading spherical harmonic, hence is unbounded on some ray in the exterior cone, while the physical field is bounded up to the smooth wall. Rotational invariance forces the genuine centers to lie on the axis, since rotations preserve the finite singular center set. At each center the invariant multipoles are spanned by axial source derivatives \(\partial_c^m\Phi(X-ce_z)\). Indeed the outgoing angular component at each multipole degree is a zonal harmonic, and the axial derivatives through degree \(m\) span these components through that degree by the triangular polynomial basis \(1,\mu,\ldots,\mu^m\) in the far field of one centered fundamental solution. [Localization and uniqueness of finite centers](finite-source-quotient.md#localization-of-finite-multipole-centers)

Use the rational meridian
\[
 \mu(t)=\tfrac12(t+t^{-1}),\qquad
 \sigma(t)=\tfrac1{2i}(t-t^{-1}),\qquad
 X(t)=L(t)(\sigma(t),0,\mu(t)),\qquad L(t)=R(\mu(t)).
\]
The bilinear squared distance from center \(c\) is
\[
 Q_c(t)=(X(t)-ce_z)^2=(L(t)-ct)(L(t)-c/t).
\]
If there is a nonzero center, choose one of largest absolute value. The polynomial \(t^n(L(t)-ct)\) has degree \(2n\) and equal nonzero constant and leading coefficients because \(n\ge2\). Its roots are all nonzero and their moduli multiply to one. There are no unit-circle roots. On \(|t|=1\), \(L(t)>0\) is real, so \(L(t)=ct\) would force \(t=1\) or \(t=-1\) and make the center a real wall pole. There is therefore a root \(t_*\) with \(|t_*|>1\). At this root \(L(t_*)=ct_*\ne0\), and \(Q_b(t_*)\) can vanish only when \(b=c\) or \(b=ct_*^2\). A second real center of this size is excluded by maximality. In particular the origin, if present, is regular at \(t_*\).

In addition, \(\partial_c Q_c(t_*)=c(1-t_*^2)\ne0\). On a local sheet, the order-\(m\) derivative in \(c\) of \(e^{ik\sqrt{Q_c}}/\sqrt{Q_c}\) has leading term given by the order-\(m\) derivative of \(Q_c^{-1/2}\). It is a nonzero constant times \((\partial_c Q_c)^m Q_c^{-m-1/2}\). Other differentiated terms have lower singular order, on either choice of root. Thus the highest derivative with nonzero coefficient at \(c\) produces an uncancellable divergence as \(t\to t_*\), including when \(Q_c\) has a multiple zero.

If the origin is the sole center, choose any root \(\mu_*\) of \(R\) and a corresponding \(t_*\ne0\). Along the meridian the leading term from the highest axial derivative \(m\) is a nonzero constant times \(L^{-m-1}P_m(\mu(t))\). This follows by extracting the order-\(m\) coefficient in the generating function of \((L^2-2cL\mu+c^2)^{-1/2}\). The subsequent powers in the exponential Green kernel have smaller singular order after differentiation. The factor \(P_m(\mu_*)\) is nonzero. The roots of \(P_m\) are in \((-1,1)\), where \(R>0\). This again gives a divergence on a local sheet. [Legendre generating function](https://dlmf.nist.gov/18.12.E11) · [Zeros of orthogonal polynomials](https://dlmf.nist.gov/18.2.vi)

On a real meridian arc the physical Dirichlet condition makes the finite multipole sum equal to the negative of the entire incident field evaluated on \(X(t)\). Starting from that arc, continue the roots \(\sqrt{Q_c}\) along a path in \(\mathbb C^\times\) avoiding the finitely many characteristic zeros, and then along a slit neighborhood approaching the selected \(t_*\). The identity theorem preserves the equality there. The incident side is holomorphic and bounded near the finite nonzero \(t_*\); the multipole side diverges. This contradiction excludes every nonempty finite representation. Both the continuation and the contradiction work for complex multipole coefficients.

## Charge to the two-wall radiation budget

In one common sector let \(\mathcal K\) denote the finite complex angular measures with matching outgoing far fields for \(D_i\Subset D_o\), and assume at least one wall has the polynomial profile above. Use the shell radiation map \(P\), the shell eigenspace \(E_s\), and \(n_0=\dim\ker P\) from the [interface spectral budget](interface-spectral-budget.md). At a match for \(\mu\in\mathcal K\), Rellich identifies the two total fields in the common exterior, and the common shell restriction \(v_\mu\in E_s\) has \(P v_\mu=-4\pi F_i\mu=-4\pi F_o\mu\). If \(P v_\mu\) is a finite multipole amplitude, the preceding single-wall result gives \(F_i\mu=F_o\mu=0\). Then the incident Herglotz wave vanishes on the polynomial wall. The no-entire-Dirichlet-mode theorem and Fourier uniqueness for finite measures give \(\mu=0\).

Let \(\mathcal F\) denote the vector space of finite multipole amplitudes in the sector and let \(f_s=\dim(\operatorname{ran}P\cap\mathcal F)\), using complex dimensions. The map \(\mu\mapsto[Pv_\mu]\) into \(\operatorname{ran}P/(\operatorname{ran}P\cap\mathcal F)\) is injective. Consequently
\[
 m_s\ge n_0+f_s+\dim\mathcal K,
 \qquad r_o\ge r_i+r_s+m_i+f_s+\dim\mathcal K .
\]
The [Lean dimension argument](../InverseScattering/FiniteSourceIncidenceBudget.lean) starts from the abstract quotient injectivity premise and proves both inequalities for the actual submodules, including finiteness of the incidence space.
For a pure standing match, time reversal gives the independent smooth corrected incidence, so \(\dim\mathcal K\ge2\). At exact double resonance the entire sector is accounted for by these two input directions, with \(n_0=f_s=0\). Thus an independently found nonzero finite-multipole radiation mode excludes a pure standing match at exact double resonance. At larger multiplicity each such mode charges an additional spectral dimension. This also proves that the two physical quadratures in the [frozen polynomial pair](polynomial-wall-trace-rank.md) remain independent modulo finite multipoles. An approximate multipole fit supplies no intersection dimension. [Standing correction and time reversal](time-reversal.md#the-regular-matching-line-at-exact-multiplicity-two)

The bound does not assert a positive \(f_s\) for a given pair. Individual far-field injectivity, unitarity and cyclicity alone cannot force a third joint channel, as the [injective atomic optical model](injective-atomic-optical-model.md) demonstrates.
