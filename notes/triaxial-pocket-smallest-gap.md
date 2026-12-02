# The smallest triaxial axis gap controls the pocket separation test

Fix \(s>0\), \(b=4s\), centers \(p,c\) with \(|p-c|=2s\), and \(P=B_s(p)\). For a triple of pairwise distinct positive dimensionless axes \(\mathbf a=(a_1,a_2,a_3)\) close to \((1,1,1)\), put \(A_{\mathbf a}=\operatorname{diag}(a_1,a_2,a_3)\), \(P_{\mathbf a}=p+A_{\mathbf a}B_s(0)\), and \(\delta=\min_{i\ne j}|a_i-a_j|\). Let \(D,C\) be smooth bounded connected sound-soft solids with connected exteriors, satisfying
\[
 B_{b-\epsilon}(c)\subset D\subset B_{b+\epsilon}(c),\qquad
 \overline C\subset B_{s+\epsilon}(p).
\]
Their full complex far fields are for one common plane wave \(e^{ikd\cdot x}\), with outgoing coefficient convention \(e^{ikr}A(\omega)/r\).

Write \(W=\partial P_{\mathbf a}\setminus\overline C\), \(a_{\rm surface}=|W|/s^2\), and \(K=\overline{P_{\mathbf a}\cap\overline C}\). Let \(\gamma_s(K)\) be the infimum of \(s^{-1}\int_{B_{2s}(p)}(|\nabla\chi|^2+s^{-2}\chi^2)\) over smooth compactly supported cutoffs \(0\le\chi\le1\) equal to one near \(K\), with \(\gamma_s(\varnothing)=0\). Set \(\gamma=\gamma_s(K)\). There are \(\epsilon,\eta,\sigma>0\) and a common axis tolerance such that
\[
      \|A_D-A_C\|_{L^2(S^2)}\ge\sigma \qquad (0<ks\le23/4,\ d\in S^2)
\]
if \(a_{\rm surface}+\gamma\le\eta\delta\). The alternative \(a_{\rm surface}h+\gamma\le\eta\delta\) suffices if \(W\) lies in the ball of radius \(hs\), \(0<h\le1\), about \(p+sA_{\mathbf a}(1,1,1)/\sqrt3\). The comparison may invade the nominal pocket. The constants are uniform over all ratios of axis gaps.

## Exact factorization of each spectral gap

Set \(\lambda_*=(\kappa/s)^2\), where \(\kappa\) is the first positive root of \(j_1\). Normalize the affine pullback by the square root of its constant Jacobian so that the mass on \(B_s(0)\) is fixed. The pulled-back Dirichlet form is
\[
   q_{\mathbf a}(u,v)=\sum_{\ell=1}^3 a_\ell^{-2}
             \int_{B_s(0)}\partial_\ell u\,\partial_\ell v.
\]
Each of the three coordinate reflections commutes with the form. The first dipole cluster of the ball has one eigenfunction \(u_i^0\) in each character odd in coordinate \(i\) and even in the other two. Min–max and uniform equivalence of the forms preserve the isolated cluster, and preserve one simple eigenpair \((\lambda_i(\mathbf a),u_i(\mathbf a))\) in each indicated character. The real normalized eigenfunction is signed to pair positively with \(u_i^0\). Compactness, the weak equation and convergence of the energies give strong \(H^1_0\) convergence \(u_i(\mathbf a)\to u_i^0\), and uniform higher Sobolev bounds for the elliptic fixed-ball equations give \(C^2\) convergence.

Let \(\mathbf a'\) be obtained by swapping \(i,j\). Spatial coordinate exchange shows \(\lambda_i(\mathbf a')=\lambda_j(\mathbf a)\). Test the two eigen-equations for \(u=u_i(\mathbf a)\) and \(v=u_i(\mathbf a')\) against one another and subtract:
\[
 (\lambda_i(\mathbf a)-\lambda_j(\mathbf a))\langle u,v\rangle
  =(a_i^{-2}-a_j^{-2})
       \left(\langle\partial_i u,\partial_i v\rangle
                    -\langle\partial_j u,\partial_j v\rangle\right).
\]
The directional energies of the spherical dipole odd in coordinate \(i\) are \(3\lambda_*/5\) along \(i\) and \(\lambda_*/5\) along \(j\). This is the directional Rellich calculation proved in signed fact 2ab7b2632238f930, using the eigenfunction stress and the sphere moments \(1/5\) and \(1/15\). Hence the bracket tends to \(2\lambda_*/5\), the mass pairing tends to \(1\), and the exact factor \((a_i^{-2}-a_j^{-2})/(a_j-a_i)=(a_i+a_j)/(a_i^2a_j^2)\) tends to \(2\). Thus
\[
     \frac{\lambda_i(\mathbf a)-\lambda_j(\mathbf a)}{a_j-a_i}
              \longrightarrow \frac{4\lambda_*}{5}
         \quad(\mathbf a\to(1,1,1),\ a_i\ne a_j).
 \tag{1}
\]
The limits are joint in all three axes. Since there are only three pairs, the least cluster gap is bounded below by \(c_s\delta\) for a fixed \(c_s>0\), with no lower bound on relative axis-gap ratios.

## Measured separation with apertures and intrusion

If the asserted uniform bound failed, choose simultaneous tolerances tending to zero. Then \(\epsilon_j\to0\), \(\mathbf a_j\to(1,1,1)\), the discrepancy tends to zero, and the relevant aperture and intrusion cost is \(o(\delta_j)\). At a zero limiting frequency the fixed-box uniform static expansion in signed fact 816c26e730b01514 gives a strict capacity gap, since \(\operatorname{cap}(\overline C_j)\le s+\epsilon_j\) and \(\operatorname{cap}(\overline D_j)\ge4s-\epsilon_j\) in ball-radius normalization. At a positive limit, that fact's reference-side squeeze and enclosing-sphere normalization arguments give convergence to the reference ball data and two real comparison phases orthonormal in \(L^2\) on a fixed surrounding ball, bounded in \(H^1\) after zero extension. The outgoing coefficient identification and nonremovability of every nonzero reference quadrature at \(c\), from the proof of signed fact 591ef14fdc9db36f, force both limits to vanish outside \(\overline P\). The cutoff cost \(\gamma_j\to0\) makes any compact test in \(P\) admissible after multiplication by \(1-\chi_j\), converging in \(H^1\). The limits thus solve Helmholtz in \(P\) and have zero trace inherited from the exterior. Strong \(L^2\) convergence leaves two orthonormal pocket eigenfunctions. By the ball spectrum estimate in signed fact 516fa3b54dee846f, the only cluster of multiplicity at least two up to \(ks=23/4\) is the first dipole. This compactness argument does not use the gap rate.

Let \(v_\xi\) be the real combination of normalized phases with coefficients \(\xi\in\mathbb R^2\). For the normalized cluster modes \(\phi_i\) on \(P_{\mathbf a_j}\), put \(m_i(\xi)=\int_{P_{\mathbf a_j}}v_\xi\phi_i\). The mass matrix has a least singular value bounded below, since its limiting columns are coordinates of orthonormal spherical dipoles in the full three-dimensional cluster. Use the cutoff computation in the proof of signed fact 66174e70015ac2e2, before it invokes any first-order gap. The subharmonic lift of the zero-extended absolute phase gives a uniform local bound \(O(|\xi|)\). Testing by \(\chi^2v_\xi\) bounds \(\|\chi\nabla v_\xi\|_2\) by a constant times \(|\xi|\) times the square root of cutoff energy. The test \((1-\chi^2)\phi_i\), extended by zero through the nominal wall, has zero trace on the actual wall even at crossings. Integration by parts in \(P_{\mathbf a_j}\) gives
\[
 (k_j^2-\lambda_i)m_i(\xi)=\int_W v_\xi\partial_\nu\phi_i\,dS+O(\gamma_j)|\xi|.
\]
The linear error follows by pairing \(\chi\nabla v_\xi\) with \(2\phi_i\nabla\chi\) and \(\chi\nabla\phi_i\), using the uniform \(C^1\) mode bounds and infimizing. The boundary term is \(O(a_{\rm surface})|\xi|\). For the localized alternative, subtract \(\partial_\nu\phi_i\) at the specified center from the integrand. The three remainder bounds are \(O(a_{\rm surface}h)|\xi|\) by the \(C^2\) mode bounds, and all center derivatives are bounded away from zero by their spherical dipole limits. Choose a unit phase in the kernel of \(\xi\mapsto\int_W v_\xi\); a mass row bounded below there bounds its detuning by the localized error. Apply that same row to all phases to bound the common aperture integral. Thus all row residuals are \(O(a_{\rm surface}h+\gamma_j)|\xi|\). This is the row argument in signed facts de9da727c8435d00 and 66174e70015ac2e2, independent of a first-order spectral gap.

Now discard the row nearest \(k_j^2\) and choose a unit phase annihilating its mass coordinate. Another row has order-one mass by the lower singular bound. Its detuning is \(o(\delta_j)\), as is that of the discarded row. Those two levels violate (1). This proves the uniform separation, including retuning of frequency and incident direction.

## Capacity mesh version

The local capacity-mesh trace estimate in the proof of signed fact a171cb6c85add44c applies to the uniformly smooth walls \(S=\partial P_{\mathbf a}\). It uses uniform tubular charts, the capacity bound and the physical equation, independently of the first-order splitting assumption in that fact. On a maximal intrinsically \(\rho\)-separated net require \(\operatorname{cap}(\overline C\cap\overline B_\rho(y_i))\ge c_0\rho\) at every site for a fixed \(c_0>0\). Define \(K\) instead using the inner parallel of \(P_{\mathbf a}\) at distance \(4\rho\). If \(\rho/s+\gamma\le\eta\delta\), the local trace estimate on that inner face is \(O(\rho)|\xi|\) in \(L^2\). The same cutoff calculation gives row residual \(O_s(\rho/s+\gamma)|\xi|\). The parallel displacement changes each ordered eigenvalue of the cluster by \(O_s(\rho)\) by min–max under uniformly smooth pullbacks. In a contradiction sequence \(\rho=o(\delta)\), this keeps every cluster gap bounded below by a multiple of \(\delta\). Compactness and the same two-row argument give the uniform gap with mesh-dependent tolerance and no aperture-area assumption.

For small \(t>0\), the axes \((1-t,1-t-t^2,1-2t)\) have \(\delta=t^2\), and \((1-t,1-t-e^{-1/t^2},1-2t)\) have \(\delta=e^{-1/t^2}\). The flat example is covered by the exact factor of \(a_j-a_i\) in (1).

Native Danus accepted the joint divided-difference estimate, both aperture criteria, and the capacity-mesh extension. [Signed fact bd23fa85c8ae783a](../experiments/danus/signed-runs/triaxial-pocket-smallest-gap/bd23fa85c8ae783a.md) · [Verification report](../experiments/danus/signed-runs/triaxial-pocket-smallest-gap/verification.json)
