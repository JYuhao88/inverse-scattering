# Surface spectrum obstruction for a thin sound-soft shell

Let \(D\Subset O\subset\mathbb R^3\) be bounded smooth sound-soft obstacles with connected exteriors. Set \(\Sigma=\partial D\) and \(\Omega=O\setminus\overline D\). Assume the shell lies in the outward normal tube of \(\Sigma\) of width \(\delta\), with \(\delta\) below the tubular radius of the inner wall. A sufficient condition is an outer wall at distance at most \(\delta\) from \(\overline D\) with \(\delta<\operatorname{reach}(\overline D)\). The outer wall need not be a normal graph. [Exterior reach and tube containment](reach-shell-width.md#the-entire-shell-is-in-the-exterior-tube)

Write \(S=d\nu\) for the inner wall's curvature operator with outward normal and define
\[
 {\cal H}_\Sigma=-\Delta_\Sigma+V_0,\qquad
 V_0=-\tfrac14(\kappa_1-\kappa_2)^2.
\]
Use the ordered eigenvalues \(\mu_j\), counted with multiplicity, of the chosen sector of this surface Schrödinger operator. For a mirror-symmetric surface of revolution, \(\mu_{j,+}\) and \(\mu_{j,-}\) will refer to the axisymmetric reflection sectors. The operator is the effective Hamiltonian for thin Dirichlet layers. Here it gives a one-sided spectral count for arbitrary enclosing walls and the multiplicities required by physical scattering. [Krejčiřík–Tušek, §2.3, Eq. (8) and Theorem 2.2](https://arxiv.org/pdf/1406.4103#page=6)

## A comparison for the entire spectrum

There are \(C_1,C_2,\delta_0>0\), depending only on \(\Sigma\), such that for \(0<\delta<\delta_0\), the shell count in any of the above sectors satisfies
\[
 N_\Omega(\Lambda)\ \le\
 \#\{(n,j)\in\mathbb N_{>0}^2:
    (n\pi/\delta)^2+(1-C_1\delta)\mu_j-C_2\delta\le\Lambda\}.
 \tag{1}
\]
The same assertion holds at a strict cutoff with both inequalities strict. In particular, if
\[
 \Lambda<(2\pi/\delta)^2+(1-C_1\delta)\mu_1-C_2\delta ,
\]
only the first transverse branch occurs on the right. Then \(N_\Omega(\Lambda)\ge m\) implies
\[
            \Lambda-\pi^2/\delta^2\ \ge\ (1-C_1\delta)\mu_m-C_2\delta.
 \tag{2}
\]

Zero-extend \(H^1_0(\Omega)\) into the full tube. The extension preserves mass and Dirichlet energy by approximation with compactly supported smooth functions. It commutes with any symmetries shared by the walls. Pull back by \(X(y,t)=y+t\nu(y)\), put \(J=\det(I+tS)>0\), and remove the Jacobian weight by writing \(f=J^{1/2}w\circ X\). Norms become product \(dS\,dt\) norms. Integration by parts in \(t\) at the two Dirichlet ends gives the exact normal contribution
\[
 \int_{\Sigma\times(0,\delta)}
  \left(|\partial_t f|^2+\frac{V_0}{J^2}|f|^2\right)dS\,dt,
\]
because \(V_0/J^2=(\sqrt J)''/\sqrt J\) for \(J=(1+t\kappa_1)(1+t\kappa_2)\). [Lean verification of the second derivative](../InverseScattering/ThinShellCurvaturePotential.lean)

The tangential contribution is
\[
 \int_{\Sigma\times(0,\delta)}
 \left|(I+tS)^{-1}
    \left(\nabla_\Sigma f-\tfrac12 f\nabla_\Sigma\log J\right)\right|^2\,dS\,dt .
\]
The tangent metric here is that at \(y\). Uniformly on the tube, \(J=1+O(\delta)\), \(\nabla_\Sigma\log J=O(\delta)\), and \((I+tS)^{-1}=I+O(\delta)\). The constants are bounded by the curvature and its first surface derivative. Use \(2|a||b|\le\delta|a|^2+\delta^{-1}|b|^2\) on the mixed tangential term. The normal potential differs from \((1-C_1\delta)V_0\) by a uniformly \(O(\delta)\) function. Choosing \(C_1,C_2\) and decreasing \(\delta_0\) gives the total form lower bound
\[
 \|\partial_t f\|^2+(1-C_1\delta)\int_0^\delta q_\Sigma[f(\,\cdot\,,t)]\,dt
     -C_2\delta\|f\|^2,\qquad
 q_\Sigma[g]=\|\nabla_\Sigma g\|^2+\int_\Sigma V_0|g|^2\,dS .
 \tag{3}
\]
Establish the identities on smooth compactly supported tube functions and extend by density. The product basis of surface eigenfunctions and Dirichlet interval sines diagonalizes (3), so (1) follows by min–max. In particular the only sign condition on the curvatures is that the normal coordinate Jacobian is positive on the chosen tube.

## Consequences of a genuine match

Equal full complex far fields make the physical inner total field a Dirichlet eigenfunction at \(k^2\) on \(\Omega\). Its real and imaginary parts are linearly independent over \(\mathbb R\) since a real relation would extend by unique continuation to the connected inner exterior. Along the incident direction it would contradict the rotating plane-wave phase and the decaying scattered field. This gives \(N_\Omega(k^2)\ge2\), in the axisymmetric sector if the pair and incidence are axial. If \(\Omega\) is connected, its positive simple ground state belongs to the same sector and lies strictly below the resonance, increasing the count to \(3\). [Physical shell reduction](shell-matching.md)

With a common equatorial mirror and axial incidence, the standing cosine and sine total fields give two independent real modes per parity. For connected \(\Omega\), the positive ground state is even, so the even count is at least \(3\) and the odd count is at least \(2\). If \(\Omega\cap\{z>0\}\) is connected, its positive simple Dirichlet ground state extends oddly to give an axisymmetric odd mode below the resonance, increasing the odd count to \(3\). The equatorial plane cuts each mirror-invariant wall transversely where they meet, since the outward normal at a fixed point of the reflection lies in the plane. Restriction and odd extension therefore identify the odd form problem with the upper-shell Dirichlet problem. [Standing quadratures and parity](parity-spectral-count.md)

In the first transverse branch of both sectors a matching mirror-axial pair with connected shell must consequently satisfy
\[
 k^2-\frac{\pi^2}{\delta^2}
 \ \ge\ (1-C_1\delta)\max\{\mu_{3,+},\mu_{2,-}\}-C_2\delta
 \tag{4}
\]
with \(\mu_{3,-}\) in place of \(\mu_{2,-}\) when the upper shell is connected. Formula (1) applies across all branches. For an inner sphere of radius \(a\) the axisymmetric sector spectra begin at \(0,6/a^2,20/a^2\) and \(2/a^2,12/a^2,30/a^2\), respectively. Thus the leading threshold in (4) is \(30/a^2\) when the upper shell is connected. The same comparison uses the actual surface eigenvalues of nearby nonspherical inners, which vary continuously under smooth changes of the metric and curvature potential. All the estimates apply to trapping inner obstacles.

## Localization when the widest fibers occupy little area

For \(y\in\Sigma\), let \(g_\delta(y)\) be the supremum of \(t\in(0,\delta)\) with \(X(y,t)\in\Omega\), with value zero for empty fibers. This is measurable because its positive superlevel sets are projections of open sets. Fiberwise Poincaré for the zero-extended slices on \((0,g_\delta(y))\) gives
\[
 \|\partial_t f\|^2\ \ge\
 \int_{\{g_\delta>0\}\times(0,\delta)}
       \frac{\pi^2}{g_\delta(y)^2}|f(y,t)|^2\,dS\,dt .
\]
There can be several components in one fiber. The zero extension still has zero endpoint values for almost every fiber, by the continuous one-dimensional \(H^1\) representative and the full interval Dirichlet condition. Splitting this estimate evenly with the full interval spectral gap gives, for any unit shell eigenfunction with \(k^2-\pi^2/\delta^2\le M\),
\[
 \frac{3\pi^2}{2\delta^2}\|f-\chi_\delta c_\delta\|^2
 + \frac{\pi^2}{2}\int_{\{g_\delta>0\}\times(0,\delta)}
       (g_\delta(y)^{-2}-\delta^{-2})|f|^2\,dS\,dt
 +c\|\nabla_\Sigma f\|^2\ \le\ M+C_0 .
 \tag{5}
\]
Here \(\chi_\delta(t)=\sqrt{2/\delta}\sin(\pi t/\delta)\) and \(c_\delta(y)=\int_0^\delta f(y,t)\chi_\delta(t)\,dt\), with fixed \(c>0,C_0<\infty\) depending only on the inner wall. The estimate uses the uniform lower bound on the normal curvature potential and the form bound \(c\|\nabla_\Sigma f\|^2-C_0\|f\|^2\) on the remaining contributions.

For example, fix the inner wall and suppose the varying outer walls have \(g_\delta(y)\le a(y)\delta\) for a measurable \(0\le a\le1\) with \(a<1\) almost everywhere. As \(\delta\downarrow0\) no shell eigenvalues can remain within bounded excess of \(\pi^2/\delta^2\). Otherwise (5) would give \(\|f-\chi_\delta c_\delta\|=O(\delta)\), with the coefficients bounded in \(H^1(\Sigma)\) and tending to unit norm. A subsequence converges strongly in \(L^2(\Sigma)\) to a unit limit. For each \(0<\eta<1\), (5) forces the mass of \(f\), hence that of the coefficient limit, to vanish on \(\{a\le1-\eta\}\). Fibers with \(g_\delta=0\) already have zero mass. A countable sequence \(\eta\downarrow0\) then contradicts the unit norm. This applies to outer normal graphs of height \(\delta a(y)\) with positive smooth \(a\) whose maximum set has surface measure zero.

The tests constrain the multiplicities and width distribution at frequencies near the first transverse threshold. The exclusion of arbitrary higher frequencies near the strictly star-shaped shape diagonal uses a different wave estimate. [Smooth diagonal exclusion](smooth-nested-diagonal.md)

## Near-parallel axial shells with no match in a fixed threshold window

Fix the inner surface and an invariant sector in which the physical data require two real quadratures. Assume the surface spectrum in that sector is simple. Consider outer walls squeezed between two parallel collars,
\[
 L_{\delta-\varepsilon_\delta}\ \subseteq\ \Omega_\delta\ \subseteq\ L_\delta,
 \qquad L_r=\{y+t\nu(y):y\in\Sigma,\ 0<t<r\},
 \qquad 0\le\varepsilon_\delta=o(\delta^3).
 \tag{6}
\]
The two walls share the symmetries defining the sector. For every fixed real \(M\), all sufficiently small shells in (6) **exclude an exact match at every positive \(k\) with \(k^2\le\pi^2/\delta^2+M\)**. The nested outer wall need only satisfy the set inclusions (6), even when it varies with \(k\).

To see this, the same conjugated form estimate on a full collar gives a two-sided comparison with \(\|\partial_t f\|^2+(1\pm C_1r)q_\Sigma[f]\pm C_2r\|f\|^2\), integrated in the normal variable. The upper estimate follows from the upper metric bound and the same mixed-term inequality as (3). Thus for each fixed index \(j\), the \(j\)-th parallel-collar level in the chosen sector is \(\pi^2/r^2+\mu_j+O_j(r)\), since the second transverse branch tends to infinity relative to \(\pi^2/r^2\). Dirichlet domain monotonicity after restriction to the invariant sector sandwiches the \(j\)-th shell eigenvalue between the two collar levels. Also
\[
 \frac{\pi^2}{(\delta-\varepsilon_\delta)^2}-\frac{\pi^2}{\delta^2}
    =O(\varepsilon_\delta/\delta^3)=o(1).
\]
Consequently the \(j\)-th shifted level tends to \(\mu_j\), uniformly over the admissible outer walls. Choose an index \(J\) with \(\mu_J>M+1\) and use the finitely many separated limits for \(j\le J\). All levels of the shell less than or equal to \(\pi^2/\delta^2+M\) are simple for small enough \(\delta\). This contradicts the required two-dimensional physical eigenspace. The argument also permits \(\varepsilon_\delta\le c_*\delta^3\) for a sufficiently small fixed \(c_*>0\) depending on the least separation of these finitely many surface levels. The extra limiting width of each spectral interval is at most \(2\pi^2c_*\), so take this smaller than the least separation and leave a strict margin.

Here are two geometric settings with simple surface spectra.

- If the inner surface of revolution is generated by one regular meridian arc meeting the axis at its two endpoints, the entire axisymmetric surface spectrum is simple. In meridian arclength \(s\) the operator is \(-\rho^{-1}(\rho f')'+V_0 f\), with \(\rho(s)>0\) in the interior and \(\rho\to0\) at the poles. For any two eigenfunctions at the same level their Wronskian multiplied by \(\rho\) is constant on the arc. Both functions and their meridian derivatives stay bounded at a pole by smooth surface elliptic regularity, so this constant is zero. Ordinary ODE uniqueness at any interior point then gives linear dependence.
- For a toroidal inner surface of revolution with a single closed generating curve off the axis, suppose the equatorial reflection acts as a reflection of this meridian circle with two fixed points. The odd and even axisymmetric surface problems reduce to the same regular Sturm–Liouville equation on a half-meridian, with Dirichlet and Neumann conditions at both ends, respectively. Each separated problem has simple spectrum by the Wronskian test at either endpoint. The measured traveling data determine the odd and even standing matches by reflection, so either of these simple shell sectors suffices for the contradiction.

These exclusions use only real bounded-domain energy and the actual quadrature independence at a match. They hold for symmetry-preserving smooth inner geometries, including trapping, without constructing an outgoing high-frequency parametrix. The width squeeze determines which high frequencies the argument reaches.

## A varying thickness profile at the cubic scale

The same exclusion holds for normal-graph shells with
\[
       0<t<g_\delta(y),\qquad
       g_\delta(y)=\delta-\delta^3 b(y)+o_{C^1}(\delta^3)
\]
for any fixed smooth symmetry-invariant profile \(b\), of arbitrary size and sign. The first-branch limiting surface operator is now \({\cal H}_\Sigma+2\pi^2 b\). Its sector spectrum remains simple in either meridian setting above, since the Wronskian argument allows any smooth real potential.

Regard \(\delta\) here as the nominal width. For signed \(b\) the containing tube can be taken to have width \(2\delta\). The exact change of variables below integrates over the actual graph domain at every step. For the form comparison, first remove \(J\) as in (3), with the integration in \(t\) now ending at \(g_\delta(y)\). Then straighten each interval by \(r=t/g_\delta(y)\) and set \(F(y,r)=\sqrt{g_\delta(y)}\,f(y,g_\delta(y)r)\). The vertical kinetic form becomes exactly \(\int g_\delta^{-2}|\partial_rF|^2\,dS\,dr\). The new tangential differential at fixed physical \(t\), after factoring out \(g_\delta^{-1/2}\), is
\[
 \nabla_\Sigma F-(\nabla_\Sigma\log g_\delta)(r\partial_r F+F/2).
\]
Together with the Jacobian term it has the same metric factor as before, evaluated at \(t=g_\delta r\). Since \(\nabla_\Sigma\log g_\delta=O(\delta^2)\), the mixed-term estimate used for (3) bounds the discrepancy from the flat tangential energy by
\[
 C\delta\big(\|\nabla_\Sigma F\|^2+\|F\|^2\big)
            +C\delta^3\|\partial_r F\|^2.
\]
The normal curvature potential differs from \(V_0\) by \(O(\delta)\). These upper and lower comparison forms separate into the unit-interval sine modes. In the \(n\)-th sine mode the exact leading vertical potential is \((n\pi)^2g_\delta^{-2}\), and the comparison errors from the last displayed bound add at most \(C\delta^3(n\pi)^2\). For \(n=1\), \(g_\delta^{-2}=\delta^{-2}+2b+o(1)\) uniformly, so the shifted first-branch eigenvalues converge to the ordered eigenvalues of \({\cal H}_\Sigma+2\pi^2 b\) by min–max. For all \(n\ge2\) the comparison lower bound is \((n\pi)^2(\delta^{-2}-C)-C\), which leaves every fixed shifted window. The simple limiting sector levels again exclude matches in that window. By the same domain comparison as in (6), the conclusion also holds for arbitrary invariant walls squeezed between two such profiles with the same \(b\) and \(o_{C^1}(\delta^3)\) errors.

## Effective Dirichlet spectrum on a maximum-width plateau

Fix the inner wall and a nonempty smooth open patch \(P\subset\Sigma\) with smooth boundary, invariant under the symmetries in use. Assume \(\Omega_\delta\subseteq L_\delta\) and the following two width conditions.

1. For every compact \(K\subset P\), the shell contains all \(X(y,t)\) with \(y\in K\) and \(0<t<\delta-\varepsilon_\delta(K)\), where \(\varepsilon_\delta(K)\ge0\) and \(\varepsilon_\delta(K)=o(\delta^3)\).
2. For almost every \(y\notin\overline P\), \(g_\delta(y)^{-2}-\delta^{-2}\to+\infty\), with \(g_\delta(y)^{-2}=+\infty\) on an empty fiber.

The ordered shell eigenvalues in the chosen sector satisfy
\[
 \lambda_j(\Omega_\delta)-\pi^2/\delta^2
    \longrightarrow \mu_j^D(P),\qquad j\ \text{fixed},
 \tag{7}
\]
where \(\mu_j^D(P)\) are the sector eigenvalues of \({\cal H}_\Sigma|_P\) with Dirichlet conditions along \(\partial P\). The collar can have arbitrary outer geometry outside the required fibers. For example, the smooth normal graphs \(g_\delta=\delta a\), where \(0<a\le1\) and \(a=1\) exactly on \(\overline P\), satisfy both conditions. The second condition also permits a shrinking deficit \(\delta-g_\delta(y)\), provided it dominates \(\delta^3\) at almost every such point. Indeed for \(0<g\le\delta\),
\[
 g^{-2}-\delta^{-2}\ \ge\ 2(\delta-g)/\delta^3.
\]

For the upper bound, approximate the first \(j\) Dirichlet surface eigenfunctions in form norm by smooth compactly supported tests in \(P\). The tests can be projected back into their sector by rotation averaging and, when needed, parity projection, since \(P\) is invariant. Their common support is contained in one compact \(K\subset P\). Use each test times the normalized first interval sine of length \(\delta-\varepsilon_\delta(K)\), extended by zero in the full tube. Its conjugated trial function belongs to \(H^1_0(\Omega_\delta)\): approximate the sine by compactly supported smooth interval functions and use the contained fibers. The normal energy shift \(\pi^2/(\delta-\varepsilon_\delta(K))^2-\pi^2/\delta^2\) tends to zero. The tangential and curvature contributions converge to \(q_\Sigma\) uniformly on the finite test span by the two-sided form comparison. Min–max, followed by form approximation, gives the upper bound in (7).

For the lower bound, take a sequence \(\delta_\ell\downarrow0\) approaching the lower limit of the \(j\)-th shifted eigenvalues. The first \(j\) real orthonormal conjugated shell eigenfunctions \(f_{i,\ell}\) have a common bounded excess of energy, by the upper bound. For their first-sine coefficients \(c_{i,\ell}\), estimate (5) gives bounded \(H^1(\Sigma)\) norms and
\(\|f_{i,\ell}-\chi_{\delta_\ell} c_{i,\ell}\|=O(\delta_\ell)\).
Pass to a common subsequence with weak \(H^1(\Sigma)\) and strong \(L^2(\Sigma)\) limits \(c_i\). The limits are orthonormal because the sine is normalized and the remainders tend to zero. The fiber mass \(m_{i,\ell}(y)=\int_0^{\delta_\ell}|f_{i,\ell}(y,t)|^2\,dt\) converges to \(|c_i|^2\) in \(L^1(\Sigma)\) by Cauchy–Schwarz and the same strong estimates. Pass again to obtain almost-everywhere convergence for every \(i\). If \(|c_i(y)|>0\) off \(\overline P\), then \(m_{i,\ell}(y)>0\) eventually, so the fibers there are nonempty and the weighted integrand in (5) tends to \(+\infty\). Fatou and the uniform energy bound force \(c_i=0\) almost everywhere off \(\overline P\). The interface has surface measure zero. The zero exterior restriction of an \(H^1(\Sigma)\) function has zero \(P\)-side trace along this smooth interface by agreement of the two sided traces, so \(c_i|_P\in H^1_0(P)\).

Apply (3) to a fixed real linear combination \(f_\ell=\sum_i a_i f_{i,\ell}\), with coefficient limit \(c=\sum_i a_i c_i\). Its vertical form is at least \((\pi/\delta_\ell)^2\|f_\ell\|^2\). Its tangential form is bounded below in the limit by \(\|\nabla_\Sigma c\|^2\), by projection on the first sine followed by weak lower semicontinuity. The curvature term tends to \(\int_\Sigma V_0|c|^2\,dS\) since the fiber mass converges in \(L^1\). The original Rayleigh form of \(f_\ell\) is at most \(\lambda_j(\Omega_{\delta_\ell})\sum_i|a_i|^2\). Thus
\[
 q_\Sigma[c]\ \le\
 \liminf_{\delta\downarrow0}\bigl(\lambda_j(\Omega_\delta)-\pi^2/\delta^2\bigr)
       \sum_i|a_i|^2 .
\]
The \(j\)-dimensional Dirichlet trial space spanned by the \(c_i\) proves the lower bound in (7). This argument preserves the count with multiplicity and works for any family obeying the two width conditions along every sequence under consideration.

For a surface of revolution, let \(P\) be generated by a single meridian arclength interval with endpoints off the axis. Its axisymmetric operator is the regular separated Dirichlet problem \(-\rho^{-1}(\rho c')'+V_0c\) on that interval. Its eigenvalues are simple: the weighted Wronskian of two eigenfunctions is constant and equals zero at an endpoint. A mirror-invariant plateau also gives a simple sector whenever it cuts, in a chosen half-meridian, one interval with separated conditions. For a plateau crossing the fixed equator the cut imposes Neumann data for even functions and Dirichlet data for odd ones. Two disjoint reflected intervals impose Dirichlet data at the two endpoints of the single representative interval. In either setting, simple limits in (7) make every sector eigenvalue \( \lambda_j\le\pi^2/\delta^2+M\) simple for all sufficiently small \(\delta\) and each fixed \(M\), by comparing a finite initial list and one level above \(M\). The two independent physical quadratures in that sector exclude any exact match in this window. The inner obstacle can be trapping.

The width loss on a positive-area set alone only confines the limits to the remaining set. Separate plateau components in the same chosen sector can have coincident limiting eigenvalues. At the other extreme, for an axisymmetric normal graph \(g_\delta=\delta a\) with a fixed continuous profile \(a\), if \(\{a=1\}\) has empty interior in each open meridian, even a positive-area maximum set cannot support a nonzero limiting zonal coefficient. Such a coefficient is continuous on every meridian subinterval away from the poles, by one-dimensional \(H^1\) regularity. Vanishing almost everywhere where \(a<1\) and density of that open set then force it to vanish throughout. The same compactness proof sends every shifted eigenvalue in that sector to \(+\infty\). For a connected real-analytic profile \(a\), a plateau with nonempty interior already makes \(a\equiv1\); the nonconstant exact examples above are smooth profiles.
