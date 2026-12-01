# A measured gap for a missing support cap without comparison regularity bounds

Write \(B_a=B_a(0)\) and let \(\alpha_1\) be the first positive zero of the spherical Bessel function \(j_1\). Fix \(a>0\) and \(0<\delta<a\). There are positive \(\epsilon,\gamma,\eta\) such that the following uniform separation holds:
\[
   \|A_D(\cdot;k,d)-A_C(\cdot;k,d)\|_{L^2(S^2)}\ge\eta
   \quad\left(0<k\le\alpha_1/a+\gamma,\quad d\in S^2\right).
\]
Here \(D,C\) are smooth bounded sound-soft solids with connected exteriors,
\[
   B_{a-\epsilon}\subset D\subset B_{a+\epsilon},\qquad
   \overline C\subset\overline B_{a+\epsilon}
                    \cap\{x:x\cdot e\le a-\delta\}
\]
for some unit \(e\), which may depend on the comparison. The comparison wall may degenerate along a sequence, and its exterior may be trapping. No nesting is imposed. Thus in particular one can admit every comparison enclosed by a prescribed smaller concentric ball. The additional bandwidth \(\gamma\) and the dynamic gap \(\eta\) are implicit. The conclusion uses a full \(L^2(S^2)\) pattern.

## Real phases of the physical fields

Suppose no triple \((\epsilon,\gamma,\eta)\) worked. Choose a sequence with the three tolerances tending to zero, with \(k_j\to k_*\in[0,\alpha_1/a]\) and \(d_j\to d_*, e_j\to e_*\). The [two-sided squeeze lemma](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze) gives convergence of the reference far fields to those of \(B_a\) at the limit parameters, using the exterior Cauchy data on a fixed free sphere and its outgoing Green formula. Thus the physical comparison far fields \(A_j\) converge in \(L^2(S^2)\) to the same pattern. First suppose \(k_*>0\).

Let \(u_j\) be the actual total of \(C_j\), extended by zero through the solid. Fix a ball \(B_L\) enclosing all bodies with ample exterior collar. On a free enclosing annulus inside \(B_L\), the radial coefficient of the scattered field for each real orthonormal spherical harmonic \(Y_{\ell m}\) is
\[
                   k_j i^{\ell+1} A_{j,\ell m}\,h_\ell^{(1)}(k_j r).
\]
This follows from the outgoing radial equation and the \(e^{ikr}/r\) far-field convention. It shows that if \(\xi_j\to\xi\) and \(\operatorname{Re}(\xi_j u_j)\) has an \(L^2(B_L)\) limit, its limit on the free annulus agrees with \(\operatorname{Re}(\xi U)\), where \(U\) is the limiting ball total. Each angular coefficient converges by the formula and by incident-wave continuity, and the real harmonic basis is complete. In particular the \(L^2(B_L)\) norms of \(\operatorname{Re}(\xi_j u_j)\) have a common positive lower bound over all unit \(\xi_j\) along the sequence. Otherwise a subsequence with those norms tending to zero and \(\xi_j\to\xi\) would show that a unit real phase of the ball field is zero on an open annulus. Unique continuation out to a ray with nonzero incident frequency and outgoing decay contradicts this. [Outgoing coefficients and phase energy](ball-data-gap-outside-hidden-region.md)

Normalize the two-dimensional real span of the comparison quadratures by choosing an \(L^2(B_L)\)-orthonormal basis \(v_{1,j},v_{2,j}\). The span has dimension two by physical exterior continuation and the two incident phases at infinity. Write \(v_{\ell,j}=\operatorname{Re}(\xi_{\ell,j}u_j)\). The previous lower bound gives bounded \(\xi_{\ell,j}\), and after a subsequence they converge to \(\xi_\ell\).

The \(v_{\ell,j}\) are uniformly bounded in \(H^1(B_L)\), even if the original fields are unbounded there. To see this, for any such phase field with bounded \(\xi_j\) subtract the incident correction
\[
 h_j(x)=\operatorname{Re}(\xi_j e^{ik_jd_j\cdot x})+
              \int_{S^2}e^{ik_j\theta\cdot x}
                \frac{-\overline{\xi_j A_j(-\theta)}}{2c_{k_j}}\,d\theta,
 \qquad c_k=\frac{2\pi}{ik}.
\]
Then \(v_j-h_j\) is outgoing, by canceling the incoming coefficient of the conjugate scattered field. The correction is bounded in every fixed \(C^m(B_L)\) norm by Cauchy–Schwarz and the measured \(L^2\) bound. The real part of the outgoing spherical DtN operator \(T_{k_j}\) on \(\partial B_L\) is nonpositive, and its \(H^{1/2}\to H^{-1/2}\) norm is bounded on compact positive frequency bands. Green's identity for the zero-extended real phase fields, with boundary source \(\partial_\nu h_j-T_{k_j}\gamma h_j\), gives
\[
              \|\nabla v_j\|_{L^2(B_L)}^2
                    \le k_j^2\|v_j\|_{L^2(B_L)}^2+C\|v_j\|_{H^1(B_L)}.
\]
This proves the claim for each normalized basis vector. The correction formula and multiplier sign are detailed in the [fixed-core far-field argument](core-farfield-gap.md#selecting-one-bounded-real-field).

Pass simultaneously to weak \(H^1\), strong \(L^2\) limits \(v_1,v_2\), still orthonormal on \(B_L\). In the limit any compact subset of the union of \(\{|x|>a\}\) and \(\{x\cdot e_*>a-\delta\}\) eventually misses \(C_j\). The limiting phase field \(v_\ell\) solves Helmholtz there within \(B_L\), by testing on the free compact subsets, and equals \(\operatorname{Re}(\xi_\ell U)\) throughout that connected open set by the far-annulus identification and unique continuation. Here \(U\) is the real-analytic continuation of the physical ball total to the punctured space, given by its outgoing spherical expansion. This region contains a fixed nonempty open subset of the missing cap strictly inside \(B_a\). It also contains the full shell \(B_L\setminus\overline B_a\). [Ball continuation](ball-nodal-rigidity.md)

## Subtracting the known exterior energy

Let \(v\) be any real combination of \(v_1,v_2\), let \(v_j\) be the same combination of the basis fields, and let \(\xi\) be the corresponding limit phase coefficient. Choose a free sphere of radius \(L'\) with \(a<L'<L\) separated from the carriers. Interior elliptic estimates on a collar of that sphere improve the local convergence to strong \(C^1\): for the varying \(k_j\), the difference solves a Helmholtz equation with smooth right-hand side tending to zero, and the local \(L^2\) convergence is already strong. Write \(q_E(w)=\int_E(|\nabla w|^2-k_*^2|w|^2)\). The physical Dirichlet conditions on \(C_j\), Green's identity, and lower semicontinuity imply
\[
        q_{B_{L'}}(v)
            \le\lim_j\int_{\partial B_{L'}}v_j\,\partial_r v_j
            =\int_{\partial B_{L'}}v\,\partial_r v .
\]
The limit outside \(B_a\) is the ball quadrature and has zero trace on \(\partial B_a\). The last flux is therefore exactly \(q_{B_{L'}\setminus\overline B_a}(v)\) by Green's identity on the exterior annulus. Subtraction yields \(q_{B_a}(v)\le0\), and the trace theorem gives \(v|_{B_a}\in H^1_0(B_a)\).

The two restrictions to \(B_a\) are independent. If a combination vanished there, then on the open interior cap \(\operatorname{Re}(\xi U)=0\). Unique continuation on \(\mathbb R^3\setminus\{0\}\) and the nondecaying incident phase require \(\xi=0\). The combination is then zero in the exterior annulus as well, contradicting orthonormality unless its two coefficients vanish. This gives a real two-dimensional trial space in \(H^1_0(B_a)\) with Rayleigh quotient at most \(k_*^2\). If \(k_*^2<\lambda_2(B_a)=\alpha_1^2/a^2\), min–max is a contradiction.

At equality choose a nonzero combination orthogonal to the first ball eigenfunction. It realizes the minimum on that orthogonal complement and is a degree-one Dirichlet eigenfunction of the ball. Such an eigenfunction extends to all of space as a finite sum of \(j_1(k_*r)Y_{1m}\), decaying as \(O(1/r)\). On the interior cap it agrees with the corresponding ball quadrature. Unique continuation on the punctured space makes them agree all the way to infinity. If \(\xi\ne0\), the quadrature has a nondecaying incident term along a ray with \(d_*\cdot\omega\ne0\), a contradiction. If \(\xi=0\), the eigenfunction vanishes on the cap and is zero, again a contradiction. Thus the annular flux argument includes the spectral endpoint. Allowing \(\gamma\to0\) in the original contradiction proves existence of some positive bandwidth beyond it.

## Static limit and scope

At \(k_*=0\), use the uniform fixed-box estimate
\[
  A_C(\omega;k,d)=-\operatorname{cap}(\overline C)+O(k),
\]
with capacity normalized by \(\operatorname{cap}(\overline B_s)=s\). The error is uniform over smooth obstacles in a fixed ball and all \(d,\omega\): the fixed-sphere outgoing DtN differs from the static one by at most \(k\) in boundary \(L^2\), and the static truncated energy is coercive uniformly on the zero-extended Dirichlet test spaces. Lifting the same plane wave by a fixed cutoff and subtracting the static and dynamic equations gives the uniform \(H^1\) estimate; the Green formula gives the stated far-field expansion. This argument imposes no convexity condition on the comparison. [Uniform cutoff proof and explicit capacity cap test](hausdorff-near-ball.md#positive-data-separation-for-an-inner-convex-body-with-a-fixed-deficit)

Indeed the fixed supporting half-space yields a capacity gap by monotonicity, even for a nonconvex \(C_j\). The tent comparison from the same proof gives, for \(s=a+\epsilon_j\),
\[
  \operatorname{cap}(\overline C_j)\le s-\frac{\delta^3}{48s^2},
  \qquad \operatorname{cap}(\overline D_j)\ge a-\epsilon_j .
\]
These differ by a positive constant for all sufficiently large \(j\), contrary to convergence of the measured difference to zero at \(k_j\downarrow0\). This completes the full-pattern result. It also excludes any smaller-ball competitor whose closure lies in the stated containing ball and misses a fixed support cap. The argument does not require unnormalized local-field bounds or convergence of the varying comparison solids to a regular domain.

In particular the theorem with \(D=B_a\) gives an \(L^2(S^2)\) neighborhood of the ball datum containing no such comparison. At an experiment in the certified band, a pattern within \(\eta/2\) of the ball pattern still has distance at least \(\eta/2\) from every comparison in the missing-cap class, by the triangle inequality. This statement uses closeness of the full measured pattern at that experiment.

The native Danus cold review verified the shape-independent energy and static estimates, the compactness trial-space conclusion at any positive limiting frequency, and the endpoint argument giving the uniform positive gap beyond the second ball eigenvalue. [Signed fact](../experiments/danus/signed-runs/near-ball-missing-cap-gap/816c26e730b01514.md) · [Verification receipt](../experiments/danus/signed-runs/near-ball-missing-cap-gap/receipt.json)
