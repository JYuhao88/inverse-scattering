# A finite focal-disk penalty measures both physical quadratures

Take the measuring ellipsoid \(B\) of confocal radius \(R=9/25\), the focal disk \(F\) of the \((3,2,1)\) reference, and \(k=6,\ d=(1,1,1)/\sqrt3\). Write \(s(x')=\sqrt{1-x_1^2/8-x_2^2/3}\) in the disk interior. For a smooth candidate \(C\Subset B\), let \(z\) be the restriction to \(F\) of its physical total field, extended by zero through the obstacle. Use the single interior Sobolev trace. For every real phase \(z_a=\operatorname{Re}(az)\), \(|a|=1\), put
\[
 I(z_a)=\int_F |z_a(x')|^2\,\frac{dx'}{s(x')}.
\]
This definition counts the two real components of one wave. The disk area weight is integrable and gives extra weight to points near the rim.

## Coercive form on the full core

For real \(v\in H^1(B)\), use \(q_\alpha(v)=\int_B(|\nabla v|^2-36v^2)+2\alpha I(\operatorname{Tr}_F v)\). In confocal coordinates \(X(r,\omega)=(\sqrt{8+r^2}\,\omega_1,\sqrt{3+r^2}\,\omega_2,r\omega_3)\) the radial energy is \(\int_0^R\sqrt{D}\,\|\partial_r v\|_2^2dr\), \(D=(8+r^2)(3+r^2)\). Evaluation on a fixed positive slice is bounded from \(H^1(B)\) into \(L^2(S^2)\) by the trace theorem. Integration towards zero, with \(\sqrt D\ge\sqrt{24}\), gives a bounded limiting angular trace in the same space. For smooth functions its values agree on the paired upper and lower hemispheres over each disk point. Changing variables on each hemisphere and then taking the dense smooth extension gives
\[
 \sqrt{24}\,\|v(0,\cdot)\|_{L^2(S^2)}^2=2 I(\operatorname{Tr}_F v).
\]
This also identifies the weighted trace with the ordinary interior trace almost everywhere.

If \(v\) has zero outer trace, fix a vertical half-fiber above or below \(F\). Its length \(h\) is at most \(R\). Beyond its disk endpoint extend the value \(v(x',0)\) linearly to zero over length \(1/\alpha\). Poincaré on the enlarged interval gives
\[
 \int_0^h |v'|^2+\alpha |v(x',0)|^2
 \ ≥\ \frac{\pi^2}{(R+1/\alpha)^2}\int_0^h |v|^2.
\]
Every unsplit fiber beyond \(F\) has length below \(R\) by the [focal-slit bound](triaxial-core-k6-focal-slit.md#the-slit-has-a-strict-first-level-gap). Summing, with \(1/s\ge1\), gives a positive Dirichlet spectral gap whenever \(R+1/\alpha<\pi/6\). This holds for every \(\alpha\ge7\). The gap also bounds the \(H^1_0\) norm by a multiple of \(q_\alpha\). The minimum \(m_\alpha(f)\) of \(q_\alpha\) at prescribed outer trace \(f\) consequently exists, is unique, and is a continuous quadratic form on the outer trace space.

For measured Cauchy data \((f_a,g_a)\) on \(\partial B\) let \(Q_\alpha[a]=\langle g_a,f_a\rangle-m_\alpha(f_a)\). At an exact match the zero extension of the candidate quadrature has outer trace \(f_a\) and unpenalized energy \(\langle g_a,f_a\rangle\), by its Dirichlet condition on the inner wall. Thus
\[
             2\alpha I(z_a)\ ≥\ -Q_\alpha[a].
\]
The argument uses all candidate shapes and does not require a pinned wall, star center, or separation from the focal plane.

## One radial solve per measured angular mode

Odd angular modes have zero radial value at zero because the two physical traces agree. In an even mode the form contributes \(\sqrt{24}\alpha |v(0)|^2\). Radial integration by parts gives \(v'(0)=\alpha v(0)\): the inward endpoint term is \(-\sqrt{24}v'(0)\). To test this endpoint separately, use a radial cutoff constant near zero times the smooth even angular mode. This has matching interior face traces, finite energy in the separated form, and is bounded near the rim. Logarithmic cutoff of the capacity-zero rim gives an \(H^1\) test on the physical core. Odd tests may be taken to vanish near zero. The outer normal and angular measure match the ones in the [slit calculation](triaxial-core-k6-focal-slit.md#modal-sign-and-interval-reduction).

Let \(E_0,D_0\) be the two radial branches initialized by \((1,0),(0,1)\) at zero. The free branch in the finite-penalty calculation is \(E_0+\alpha D_0\) in even parity and \(D_0\) in odd parity. Coercivity rules out a zero denominator at the outer core. The same exact physical wall derivatives and finite enclosure as in the slit calculation now use this branch for the free logarithmic derivative. At angular level \(\tau\ge38\) the radial potential on \([0,1]\) is positive, so both branches used here have positive value and derivative at \(R\). The wall-normalized shell branch is negative with positive derivative there. Each omitted contribution to the defect matrix is negative semidefinite.

The [interval calculation](../experiments/certify_triaxial_core_k6_robin.py) retained 218 even and 198 odd modes. It checks the finite matrices twice, directly and by the slit Wronskian correction. The following strict upper bounds include the omitted modes in quadratic-form order. [Reproduction log](../experiments/triaxial-k6-core-robin.txt)

| Penalty \(\alpha\) | Upper bound on \(\lambda_{\max}(Q_\alpha)\) | Lower bound on \(I(z_a)\) at a match |
|---:|---:|---:|
| 100 | \(-705\) | \(705/200\) |
| 10 | \(-677\) | \(677/20\) |
| 7 | \(-668\) | \(668/14\) |

All three rounded inequalities have strictly positive margins at the reference, so they hold after sufficiently small benchmark perturbations. In particular the \(2\times2\) weighted Gram matrix of \((\Re z,\Im z)\) has least eigenvalue greater than \(668/14\). The total mass of the weight is \(2\pi\sqrt{24}\) by integration in elliptical polar coordinates. Adding the estimates for the two quadratures gives
\[
       \max_{x\in F}|z(x)|\ >\ \sqrt{\frac{668}{14\pi\sqrt{24}}}\ >\ 1.76 .
\]
The [checked measure-theoretic implication](../InverseScattering/FocalTracePeak.lean) gives a positive-measure set exceeding 1.76 under the two integral bounds. The amplitude is normalized to one for the incident wave. Since the extended field vanishes on the obstacle, any such peak occurs on an uncovered part of the disk. The two-dimensional Gram bound additionally requires that no rotation of the complex phase can make one quadrature small in the weighted integral. The [native review](../experiments/danus/single-wave-uniqueness/benchmark-results/faf03fb9fd8fe26b.md) checks this implication conditional on the independently enclosed matrix sign. A smooth comparison can, in principle, have local amplitudes above this lower bound.

## Stability in the measured far field

Fix a smaller confocal core \(B_*\Subset B\), e.g. of radius \(0.357\). If \(A_{C_j}\to A_E\) in \(L^2(S^2)\) with \(\overline C_j\subseteq\overline B_*\), the same lower bound applies to the limiting inferior of the least phase energy, using the exact reference matrix. To see this it suffices to consider minimizing phases \(a_j\to a\) with bounded \(I(z_{a_j})\). Cancel their incoming spherical part using the [entire Herglotz lift](core-farfield-gap.md#selecting-one-bounded-real-field). If the selected zero-extended fields had unbounded \(H^1\) norm on a fixed enclosing ball, normalization would give a weak limit supported in \(\overline B_*\) by exterior Rellich and the free collar. Its weighted disk trace would vanish by the assumed bound and the continuity of the trace operator. The fixed-sphere energy inequality would give nonpositive unpenalized energy, contradicting coercivity unless the limit is zero. Strong \(L^2\) convergence and that same inequality then contradict unit normalized \(H^1\) norm. Hence the selected fields stay bounded. The outgoing representation on an intermediate enclosing sphere and unique continuation give strong convergence of their Cauchy traces on \(\partial B\) to the reference quadrature. Apply the displayed finite-penalty inequality at each candidate's own traces and use continuity of \(m_\alpha\). For equality with a sufficiently small affine-radial perturbation, strong convergence of the continued reference traces on this collar follows directly from the [analytic depth result](affine-radial-confocal-depth.md).
