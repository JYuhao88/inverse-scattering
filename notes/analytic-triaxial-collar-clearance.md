# Uniform inner clearance for an analytic perturbation of a triaxial ellipsoid

Let \(T=\operatorname{diag}(3,2,1)\), \(E=TB_1\), \(h(\omega)=\omega_1^2\omega_2^2\), and let \(D_\varepsilon\) have wall
\[
       \Gamma_\varepsilon=\{T(1+\varepsilon h(\omega))\omega:\omega\in S^2\}.
\]
Fix \(0<k_-\le k_+<\infty\). There are constants \(\varepsilon_0,c,\eta>0\) such that the following holds simultaneously for \(|\varepsilon|<\varepsilon_0\), \(k_-\le k\le k_+\), and \(d\in S^2\). If a different bounded smooth sound-soft obstacle \(C\) with connected exterior has exactly the same complete complex far field as \(D_\varepsilon\) for the plane wave \(e^{ikd\cdot x}\), then
\[
  \overline C\subset D_\varepsilon,\qquad
  \operatorname{dist}(\overline C,\Gamma_\varepsilon)\ge c,\qquad
  \overline C\subset (1-\eta)E .
\]
The constants are existential. The statement permits arbitrary curvature and topology of the inner wall. The conclusion is uniform through critical points of the physical wall flux. The [fixed-outer result](fixed-outer-contact-spectrum.md) gives a clearance for each fixed experiment; here a single clearance works across the family and the band.

## A common collar for the physical fields

Consider any sequence \(\varepsilon_j\to0,\ k_j\to k>0,\ d_j\to d\). In a finite system of real-analytic sphere charts \(y\mapsto\omega(y)\), use the signed coordinate
\[
  X_j(y,s)=T(1+\varepsilon_j h(\omega(y))+s)\omega(y).
\]
The exterior is \(s>0\). On smaller fixed polydisks these charts are holomorphic and commute with conjugation. The Jacobians at real wall points are invertible because the radial vector is transverse, uniformly on a finite cover. Shrink each polydisk so the complex determinant stays away from zero for all large \(j\). The pulled-back Helmholtz operators \(L_j\) are uniformly elliptic on the real boxes, have common analytic coefficient bounds there by Cauchy's estimates, and converge with their coefficients to \(L_0\). Their normal principal coefficients have a common positive lower bound up to choice of sign.

Write \(v_j=u_{D_{\varepsilon_j}}\circ X_j\) on the exterior side. Their local \(H^1\) norms are bounded. One way to see this for this family is to transport a fixed exterior truncating ball minus \(E\) by a smooth radial diffeomorphism realizing the wall displacement near \(E\) and equal to the identity near the truncating sphere. In the variational problem use total Dirichlet data zero and exact outgoing spherical Dirichlet-to-Neumann data for the scattered part. The pulled-back forms converge in operator norm, the incident right-hand sides converge, and the limiting direct operator is invertible at the positive real frequency. Local boundedness of the inverses follows by a Neumann series. In particular the exterior real limit is the triaxial physical field. Equivalently one can use the [direct-field compactness result for squeezed walls](convex-comparisons-near-triaxial.md#uniform-input-and-one-sided-volume-confinement).

On each exterior half-ball \(L_jv_j=0\) and \(v_j|_{s=0}=0\). Use the analytic half-ball estimate of Costabel, Dauge and Nicaise, Proposition 2.6.4 with homogeneous Dirichlet boundary condition. The input order-two estimate (2.47) is uniform here. On the common test space use the estimate for \(L_0\), bound \((L_j-L_0)w\) by \(o(1)\|w\|_{H^2}\), and absorb its principal part. Normal noncharacteristicity (2.50) and the analytic bounds are also uniform. The recurrence in that proposition bounds its constants in terms of these inputs. On a concentric half-ball of half the radius, choosing the nested radius increment proportional to \(1/(m+1)\) gives, with fixed \(A,B\),
\[
   \max_{|\alpha|=m}\|\partial^\alpha v_j\|_{L^2}
        \le A B^m m!,\qquad m\ge0 .
\]
Here the low-order norms were already bounded, and \(m^m\le e^m m!\). Sobolev embedding in dimension three, using two extra derivatives on the half-ball, gives supremum bounds of the same factorial type up to \(s=0\). Taylor expansion at real wall points therefore gives bounded holomorphic extensions to common smaller complex neighborhoods on both sides. Shrinking charts once more gives holomorphic compact convergence by normal families and the uniqueness of a holomorphic limit known on the real exterior open set. Transition maps agree with the physical ones there, so the extensions agree on overlapping local spatial collars through the wall. [Costabel–Dauge–Nicaise, Chapter 2, §6, Proposition 2.6.4](https://costabel.perso.math.cnrs.fr/publis/CoDaNi_Analytic_Part_I.pdf#page=101)

The zeroth coefficient \(v_j(y,0)\) vanishes also for complex \(y\), by holomorphic identity. The reduced pairs \(w_j,w_j^\#\), with \(w_j^\#(z)=\overline{w_j(\bar z)}\), converge on smaller polydisks, since
\[
                   w_j(y,s)=v_j(y,s)/s
                           =\int_0^1\partial_s v_j(y,\tau s)\,d\tau .
\]
For the reference, \(s\) and the confocal defining function \(q-q_b\) have the same simple smooth complex wall and hence differ by a holomorphic unit locally. The [reduced common-zero germ lemma](triaxial-reduced-wall-germs.md) applies at every real point of \(\partial E\), including the meridian poles. On a neighborhood of each such point and for all large \(j\), the reduced pair has no complex common-zero germ of dimension two. In particular it cannot contain an open smooth real wall patch. The ordinary total field can still vanish on the forced wall \(s=0\).

## Reaching a hypothetical inner wall

By [one-sided confinement](convex-comparisons-near-triaxial.md#uniform-input-and-one-sided-volume-confinement), every match lies within \(D_\varepsilon\) for sufficiently small \(|\varepsilon|\), uniformly over the indicated band. For a distinct match the inclusion is strict at the closures by the [nested contact argument](touching-nodal-boundaries.md). To see the topology used here, if \(\Gamma_\varepsilon\subseteq\partial C\), any exterior point of \(C\) inside \(D_\varepsilon\) would have to cross \(\partial C\) to join infinity. Thus regular openness gives \(C=D_\varepsilon\). Otherwise any shared point and the connected outer wall give a transition from contact to positive gap; the local touching argument applies there. This also works when the inner boundary has several components.

If there were no uniform clearance, choose distinct matches \(C_j\) at the convergent parameters above, with distances \(\delta_j\downarrow0\). Choose a minimizing pair \(p_j\in\Gamma_{\varepsilon_j}\), \(x_j\in\partial C_j\). After extraction both tend to one real point \(p\in\partial E\). The open segment from \(p_j\) to \(x_j\) avoids \(\overline C_j\) by minimality. It lies in \(D_{\varepsilon_j}\), since another outer-wall crossing would give a closer pair. For large \(j\) that whole segment and its endpoints lie in a single smaller physical collar chart at \(p\). Rellich equality on the outside of \(D_{\varepsilon_j}\) identifies the analytic collar continuation with the physical total field of \(C_j\) near \(p_j\). Unique continuation propagates this equality along the open segment. At \(x_j\) the local exterior side of a smooth inner boundary chart is connected and meets the segment. The Dirichlet condition and continuity give an open real patch of \(\partial C_j\) on which the collar continuation vanishes. Shrink this patch so it is disjoint from \(\Gamma_{\varepsilon_j}\); it is then a common-zero patch for \(w_j,w_j^\#\). This contradicts the reduced dimension bound at \(p\).

Finally for \(x=T\rho\omega\in\overline C\), its outer point on the same radial ray is at distance at most \(\|T\|(1+|\varepsilon|\|h\|_\infty-\rho)\). The clearance just proved bounds this distance from below. Shrinking \(\varepsilon_0\) and taking, for example, \(0<\eta<c/(2\|T\|)\) sufficiently small gives the claimed open core inclusion, also at \(x=0\).

At \(k=5\) these walls furnish an explicit nonquadric shape family above the third solid Dirichlet level for small positive \(\varepsilon\). At oblique incidence there is also a [positive distance to every incident-preserving mirror datum](stable-reflection-data-gap.md). An asymmetric inner wall lying deep in the core still requires a separate argument. The boundary estimate used here supplies only a local complex neighborhood of the moving wall.

## Why the confocal polynomial argument does not transfer directly

For \(E=TB_1\) use the signed confocal parametrization \(X\) with \(r_b=1,\ \beta_1=8,\ \beta_2=3\); then \(X(1,\omega)=T\omega\) and \(\partial_rX(1,\omega)=T^{-1}\omega\). For the same physical affine-radial family, let \(r=1+g_\varepsilon(\omega)\) be its graph in these confocal coordinates. Such a graph exists smoothly on the real sphere for small \(\varepsilon\), by transversality and compactness. Pair the first shape variation with the (unnormalized) normal \(T^{-1}\omega\) to eliminate the tangential reparametrization. This gives
\[
       \dot g_0(\omega)=\frac{\omega_1^2\omega_2^2}
                               {\omega_1^2/9+\omega_2^2/4+\omega_3^2}.
\]
The denominator has genuine complex zeros. On the complexified real great circle
\(\omega(z)=(\cos z,\cos\theta\sin z,\sin\theta\sin z)\), with \(0<\theta<\pi/2\), the derivative has a pole at \(z=i b(\theta)\), where
\[
   b(\theta)=\operatorname{arctanh}\!
       \left(\frac{1}{3\sqrt{\cos^2\theta/4+\sin^2\theta}}\right)
       \longrightarrow \tfrac12\log 2\qquad(\theta\uparrow\pi/2).
\]
The numerator is nonzero at each of these poles. The equatorial example \((3/\sqrt5,2i/\sqrt5,0)\) also gives an [exact pole certificate in Lean](../InverseScattering/TriaxialConfocalProjection.lean). In the round harmonic norm with weights \(e^{\tau\ell}\), a bounded element restricts holomorphically to \(|\Im z|<\tau\) on every real great circle. Indeed a rotation generator on degree \(\ell\) has frequencies of magnitude at most \(\ell\); complex rotation costs at most \(e^{\ell|\Im z|}\) and real point evaluation costs \(O(\sqrt{2\ell+1})\). Summation on any smaller strip follows by Cauchy–Schwarz. Thus for \(\tau>\tfrac12\log 2\) even the linearized confocal graph fails this weighted bound. A uniform \(O(|\varepsilon|)\) estimate for \(g_\varepsilon\) in that norm would place \(\dot g_0\) in the same space by weak compactness and its known smooth limit on the real sphere. This identifies a specific failed estimate for the original benchmark. It leaves open whether a different extension argument, a smaller sufficient weight, or a direct physical trace test resolves its compact core. [Polynomial confocal-height theorem](confocal-polynomial-height-transfer.md)
