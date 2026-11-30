# Far-field length along a monotone obstacle deformation

Fix \(k>0\), a unit direction \(d\), and the incident wave \(I(x)=e^{ikd\cdot x}\). Suppose the prescribed nested obstacles are the endpoints of a smooth nested family \(D_t\), \(0\le t\le1\), with smooth compact boundaries, connected exteriors and outward normal speed \(V_t\ge0\). Require strict positive speed on a wall patch at some interior time. This persists on a smaller patch for an open interval of times. For example, two smooth strictly nested radial graphs about the same center admit such a path by interpolating their radii. Obstacles of different boundary topology may admit no such smooth path. All measurements below use the coefficient \(A_t(\omega)\) of \(e^{ikr}/r\) in the scattered field of \(D_t\). Let \(g_t=\partial_{\nu_t}u_t\) be the outward normal trace of the total field and use ordinary surface area on \(S^2\).

**If \(A_1=A_0\), the energy and length of this path must satisfy**
\[
 \boxed{\quad
 \left(\int_0^1\|\dot A_t\|_2\,dt\right)^2
   >\frac{\pi}{k}\int_0^1\!\int_{\partial D_t}V_t|g_t|^2\,dS\,dt .
 \quad}                                                        \tag{1}
\]
This test and its boundary version below apply at any shell multiplicity. They require direct fields along a chosen deformation and can be used to test a proposed pair. They do not estimate these quantities from the two endpoint patterns alone. The test also applies separately to cosine and sine incidences along a mirror-preserving path under axial illumination.

## Normal work as angular area

Use angular inner product linear in its first argument. Write \(\kappa=k/(2\pi)\), \(S_t=1+i\kappa F_t\), \(G_t\) for the exterior Dirichlet-to-far-field operator, and \(Q_t\) for the total Neumann map on incident densities. Use their \(L^2\) angular and wall realizations; the map from the wall to the far field has a smooth kernel on these disjoint compact surfaces (equivalently use mixed reciprocity with a smooth incident direction). In the fixed normalization, reciprocity gives \(Q_t=4\pi G_t^*S_t\). The shape derivative has exterior boundary value \(-V_t Q_t f\), so \(\dot F_t=-G_tV_tQ_t\). Thus
\[
   \dot S_t=-i B_t B_t^* S_t,\qquad
   B_t=\sqrt{2k}\,G_t\sqrt{V_t}.
\]
The square root acts by multiplication on the moving wall; no time derivative of this multiplier is needed. [Kirsch, shape derivative, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf#page=4) · [Reciprocity and the kernel of the interface operator](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel)

For \(f=\delta_d\), set \(y(t)=S_t f\) and \(v(t)=y(t)-y(0)=i\kappa(A_t-A_0)\). The fixed atom cancels in \(v\). In formulas with \(y\), the other angular factor is smooth and we use distributional pairing, or approximate \(f\) by a unit-mass smooth approximate identity. The scattered amplitudes and their shape derivatives converge uniformly in angle and time by joint continuity of the direct-solution kernels on the compact family. Wall traces converge uniformly after pullback. Set
\[
 b_t=B_t^*y(t)=\frac{\sqrt{2k}}{4\pi}\sqrt{V_t}\,g_t,\qquad
 e_t=\|b_t\|^2,\qquad
 E=\int_0^1 e_t\,dt,\qquad L=\int_0^1\|\dot v(t)\|\,dt .
\]
Then \(i\dot v=B_tb_t\), and \(\operatorname{Re}(i\dot v,y(t))=e_t\). Strictly positive speed gives \(E>0\), since on no open patch can both physical Cauchy traces vanish. Integrating and subtracting the constant \(y(0)\) yields
\[
 E=\operatorname{Re}(i v(1),y(0))
           +\int_0^1\operatorname{Re}(i\dot v,v)\,dt.             \tag{2}
\]
The endpoint term is zero at a match. Define the two dimensionless lengths
\[
 \ell_f=\int_{\{e_t>0\}}\frac{\|\dot v\|^2}{e_t}\,dt
       =2k\int_{\{\int V_t|g_t|^2>0\}}
                 \frac{\|\dot A_t\|_2^2}{\int_{\partial D_t}V_t|g_t|^2\,dS}\,dt,
 \qquad
 \ell=\int_0^1\|B_t B_t^*\|\,dt .
\]
Since \(i\dot v=B_tb_t\), \(\ell_f\le\ell\), both are finite, and weighted Cauchy–Schwarz gives \(L^2\le E\ell_f\). Each is invariant under smooth increasing reparametrization; when the speed vanishes identically at a time the corresponding integrands are zero.

## A closed curve and its equality case

For a closed rectifiable piecewise smooth curve in a complex Hilbert space, write \(\mathcal A=\int\operatorname{Re}(i\dot v,v)\,dt\). Reparametrize by normalized arclength, omitting stationary segments. The resulting Lipschitz periodic curve \(w\) has \(\|w'\|=L\) almost everywhere for nonconstant paths. With \(w(s)=\sum_{n\in\mathbb Z} w_n e^{2\pi i n s}\), integration by parts and Parseval give
\[
   \mathcal A=-2\pi\sum_n n\|w_n\|^2,\qquad
   L^2=4\pi^2\sum_n n^2\|w_n\|^2 .
\]
For a separable Hilbert space these formulas follow by scalar Fourier theory in an orthonormal basis and summing. The mixed sum is absolutely convergent by Cauchy–Schwarz. The period is one. Thus \(2\pi|\mathcal A|\le L^2\). For \(\mathcal A>0\), equality forces \(w_n=0\) except at \(n=0,-1\), because \(n(n+1)>0\) at every other integer. Hence the image is a translated circle in one complex line. More precisely, in squared-speed units the deficit at a return is exactly
\[
 L^2-2\pi E=4\pi^2\sum_n n(n+1)\|w_n\|^2 .                     \tag{3}
\]
This also applies to a path closed by a straight chord for the non-strict inequality. [Mathlib, Fourier series and Parseval on the additive circle](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Fourier/AddCircle.html)

For traveling incidence the equality circle is impossible. On an interval of positive normal speed the derivative of the far field is nonzero. Indeed a zero derivative would force the outgoing shape derivative field to vanish by Rellich, hence \(V_tg_t=0\) on the wall, contradicting boundary Cauchy uniqueness. Suppose the amplitudes there have the form \(A_*+c(t)h\) with \(|c(t)-c_*|=q>0\). Choose \(a<b\) in this interval with distinct coefficients and leave a later moving subinterval. Let \(W=(u_b-u_a)/(c(b)-c(a))\), an outgoing solution throughout the exterior of \(D_b\) with pattern \(h\). For every later \(t\), Rellich gives \(u_t=u_b+(c(t)-c(b))W\) in the exterior of \(D_t\). On a moving patch of the later walls the zero boundary value therefore gives
\[
        |u_b+(c_*-c(b))W|^2=q^2 |W|^2 .
\]
Those patches sweep a real open subset of the exterior of \(D_b\), by the inverse function theorem for the wall parameters and time. Both sides are real analytic throughout the connected exterior, so this identity propagates to infinity. The left side tends to one, the right side to zero. For cosine or sine incidence take a sequence on the axis with incident modulus one instead. Combining with (2) and (3) proves (1) and the stronger necessary tests
\[
                 2\pi < L^2/E \le \ell_f\le \ell .                 \tag{4}
\]
Failure of either strict lower threshold excludes equality of the physical outer Neumann trace with **every** shell Dirichlet eigentrace. This last implication uses the [two-wall matching equivalence](shell-matching.md). For a common mirror symmetry the one axial traveling match would give both standing matches; it suffices for one standing path to fail its necessary test.

## The far fields span more than one complex direction

For the traveling wave there is a stronger rigidity statement on **every** open time interval containing a strictly moving patch. The amplitudes on the interval cannot lie in any affine complex line, even if its scalar coefficient curve is allowed arbitrary speed and shape.

Suppose \(A_t=A_*+c(t)h\), \(h\ne0\), there. Choose \(a,b,W\) as above, fixing the smooth coefficient \(c\) by a continuous linear functional nonzero on \(h\). On the swept open set, at points where \(W\ne0\), \(R=u_b/W\) lies in the scalar curve \(c(b)-c(t)\). This \(C^1\) image has planar measure zero. A rank-two point of the real differential \(dR\) would give an open image, a contradiction. The minors of the differential therefore vanish on a nonempty open set. Multiplying each minor by \(|W|^4\) gives the real analytic determinant formed from the components of \(W\nabla u_b-u_b\nabla W\), with no denominator. The identity propagates across the connected exterior of \(D_b\). Thus \(dR\) has real rank at most one throughout \(\{W\ne0\}\) there.

Choose a meridian from the forward direction \(d\) on which \(h\) is not identically zero. A real analytic nonzero angular amplitude has this property on some meridian and has no zeros on a sufficiently small punctured initial arc of that meridian. Put \(\mu=d\cdot\omega\). On compact subarcs of \(-1<\mu<1\) with \(h\ne0\), the outgoing expansions give
\[
 R=e^{ikr(\mu-1)}P+C,\qquad
 P=r/h+O(1),\quad P_r=1/h+O(r^{-2}),\quad P_\mu=r(1/h)' +O(1),
 \qquad C_r=O(r^{-2}),\quad C_\mu=O(1).
\]
Here \(C=u_b^{\rm sc}/W\); expand the fixed-sphere outgoing Green representation in \(1/r\) after removing \(e^{ikr}/r\), locally uniformly with differentiated remainders in \(\mu\) and \(1/r\). For \(R_0=e^{ikr(\mu-1)}P\), the Jacobian \(\operatorname{Im}(\overline{\partial_rR_0}\,\partial_\mu R_0)\) is \(|P|^2\) times
\[
 (\partial_r\log|P|)(kr+\partial_\mu\arg P)
       -(\partial_\mu\log|P|)(k(\mu-1)+\partial_r\arg P).
\]
Adding \(C\) changes the Jacobian by \(O(r)\). Dividing by \(r^2\) and taking the limit gives \(k|h|^{-2}(1+(\mu-1)\partial_\mu\log|h|)\). Its vanishing forces \((1-\mu)|h|\) constant along this punctured forward arc. Boundedness at \(\mu=1\) forces that constant to be zero, contradicting the choice of the arc. In particular, no parametrization along a single complex radial channel can describe the full traveling-wave data along even a short expanding interval. This does not exclude a return along a curve spanning two or more complex directions.

## An endpoint gap from a short path

Let \(d_v=\kappa\|A_1-A_0\|_\infty\), \(n=\sqrt{4\pi}\) and \(M=\|f\|_{\rm TV}+\kappa n\|A_0\|_2\). In (2) the endpoint pairing has modulus at most \(Md_v\). Close the angular curve by its straight chord. The chord contributes zero to \(\mathcal A\), and its length is at most \(nd_v\). The non-strict closed-curve bound gives
\[
 P:=2\pi E-L^2\le (2\pi M+2nL)d_v+n^2d_v^2 .
\]
Consequently whenever \(P>0\), putting \(C=2\pi M+2nL\),
\[
    d_v\ \ge\ \frac{2P}{C+\sqrt{C^2+4n^2P}} .                    \tag{5}
\]
If only an upper bound for \(\ell_f\) is available, \(P\ge(2\pi-\ell_f)E\). The numerator and denominator in (5) may equivalently be evaluated at this smaller positive deficit, by monotonicity of the positive root. Since the bounded map \(G_o A_\Gamma:L^2(\partial D_o)\to C(S^2)\) annihilates every shell eigentrace and takes \(g_o\) to the endpoint discrepancy up to sign, (5) divided by \(\kappa\|G_o A_\Gamma\|\) bounds the physical \(L^2\) trace distance from below whenever the denominator is positive. At \(P>0\) it must be positive. Using a certified upper bound on this operator norm also suffices. [Interface factorization](relative-factorization.md)

## A quantitative correction using two angular observations

The nonlinearity of the traveling pattern gives a positive correction to the one-turn threshold that can be estimated from intermediate fields. Choose any two orthonormal angular test functions and let \(P_2\) take the two corresponding complex coefficients of \(v\). Equip the observed path with normalized arclength \(d\sigma=\|\dot v(t)\|dt/L\), and let \(K_2\) be the \(2\times2\) Hermitian covariance matrix of \(P_2v\) for this measure. Write \(\eta=\lambda_{\min}(K_2)\). A hypothetical return requires
\[
               2\pi E+8\pi^2\eta\ \le L^2\le E\ell_f.              \tag{6}
\]
Indeed for \(n\notin\{0,-1\}\) the integer \(n(n+1)\) is at least two. In arclength coordinates approximate \(P_2w\) by \(P_2w_0+e^{-2\pi i s}P_2w_{-1}\). This approximation takes values in an affine complex line. Its mean-square error is at least the mean-square distance to that line, which in turn is bounded below by \(\lambda_{\min}(K_2)\): project onto a unit complex normal to the line and subtract the mean, the optimal constant. Parseval and contraction of \(P_2\) bound the error above by \(\sum_{n\ne0,-1}\|w_n\|^2\). Equation (3) proves (6). For a traveling wave some pair of observations has \(\eta>0\), since three points with two complex-linearly independent differences can be detected by projecting to their two-dimensional difference span. Neighborhoods of those points have positive arclength mass. Particular preselected observations can have \(\eta=0\).

For an arbitrary open path close it by a chord of length \(s_0=\|v(1)\|\le L\). The normalized arclength of the resulting closed path gives its original portion mass \(L/(L+s_0)\). In any unit observation direction the variance on the combined path is at least this fraction times the original variance, by minimizing the mean-square error over scalar constants. Thus its least observed covariance eigenvalue is at least \(\eta/2\). Applying the same Fourier deficit bound to the signed area of the closed curve (it holds for either sign of its actual area as written) and then (2) shows that (5) still holds when \(P\) is replaced by
\[
                       P_2^{\rm gap}=2\pi E-L^2+4\pi^2\eta,
\]
provided this number is positive. Here \(L,E,\eta\) all use the original open path. In particular at \(L^2=2\pi E\), two observations with \(\eta>0\) give a strictly positive **quantitative** endpoint and Neumann-trace gap. A rigorous numerical application needs enclosures for the time integrals as well as the two projected fields.

## A limitation on optimizing over paths

For concentric balls of radii \(a,b=a+\pi/k\) the regular incident Herglotz wave \(j_0(kr)\) does have identical endpoint far fields. Its total field at radius parameter \(s\) is \(e^{-iks}\sin(k(r-s))/(kr)\). On **every** smooth outward interpolation between these spheres the regular incident gives a nonconstant loop with positive work by boundary Cauchy uniqueness. The non-strict isoperimetric bound therefore forces \(\ell\ge2\pi\) for every such interpolation, including nonspherical ones. Along the concentric interpolation the scalar amplitude \(-e^{-iks}\sin(ks)/k\) traces a circle. The traveling-wave input has the stronger strict test and the nonlinearity above. This example shows why minimizing the full operator length over outward paths alone cannot ensure a value strictly below \(2\pi\) for all nested geometries. It does not produce traveling-wave equality. [Radial matching field](relative-factorization.md#an-exact-limit-of-the-range-argument) · [Exact sphere actions and their stability](scattering-path-spheres.md)

[ScatteringPathLength](../InverseScattering/ScatteringPathLength.lean) formalizes the signed Fourier deficit and the surviving modes from spectral weights, the strict threshold from positive work, the positive-root bound, and the affine-circle boundary obstruction from a continued modulus identity and outgoing limits. It also checks the off-mode weight bound used in (6) and the forward meridian differential equation. [ScatteringPathWork](../InverseScattering/ScatteringPathWork.lean) checks the integral speed estimate, pointwise adjoint work, fixed-reference endpoint cancellation, and zero chord area. The [two-channel version](standing-path-pencil.md) uses the smooth time-reversal correction to test the physical standing span. The shape derivative, Hilbert-valued Fourier identities for the arclength parametrization, propagation of real analytic identities, and asymptotic Jacobian above are paper arguments.
