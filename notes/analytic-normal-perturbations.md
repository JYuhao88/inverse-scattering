# Locating an arbitrary analytic enclosing wall with a single plane wave

Use the sound-soft Dirichlet condition on both the inner and the enclosing obstacle. Let \(S=\partial O_0\) be the compact embedded real analytic boundary of a bounded smooth obstacle in three dimensions with connected exterior. It may be nonconvex, have positive genus, or fail to be a radial graph. Choose a length unit and an axis. Write \(z=x_3\), \(\rho=(x_1^2+x_2^2)^{1/2}\), \(\nu\) for the unit outward normal to \(S\), \(\beta=\sqrt2\) and \(\alpha_n=e^{-\sqrt n}\). Take the analytic normal graphs
\[
 S_n=\left\{p+\alpha_n\left[(2-\cos(nz(p)))^\beta+
                       (2-\cos(n\rho(p)))^\beta\right]\nu(p):p\in S\right\}.
\]
Let \(O_n\) denote their enclosed domains. For large \(n\) these are embedded, converge to \(S\) in \(C^\infty\), and preserve any rotations about the chosen axis and equatorial reflection symmetries of the reference.

There are \(C<\infty\) and \(n_0\), depending only on the reference and length unit, such that for \(n\ge n_0\) the following implication holds. If a smooth \(D\Subset O_n\) with connected exterior matches the full complex far field of \(O_n\) at any single positive wavenumber and direction, then
\[
                \sup_{x\in S_n}\operatorname{dist}(x,\overline D)\le C/n.       \tag{1}
\]
The constant is independent of inner geometry, eigenvalue multiplicity, resolvent bounds, wavenumber and incident direction. Formula (1) is a one-sided wall distance. A smooth inner set with long thin protrusions can approach many wall points while omitting substantial interior volume.

## Uniform complex charts through the axis

The expression \(\cos(n\rho)\) is an entire function in the two complex horizontal coordinates. Its even power series uses only \(x_1^2+x_2^2\). For \(Z=a+i b\in\mathbb C^2\) and either square root \(w^2=Z\cdot Z\), one has
\[
 (\operatorname{Im}w)^2=
 \frac{|Z\cdot Z|-\operatorname{Re}(Z\cdot Z)}2
 \le \frac{|a|^2+|b|^2-(|a|^2-|b|^2)}2=|b|^2 .
\]
Thus \(|\cos(nw)|\le e^{n|b|}\), even when \(w=0\) or no individual square root can be chosen consistently on the chart. On complex neighborhoods of a real point of radius \(1/n\) both cosines are bounded by a fixed constant. Cauchy estimates give \(O(n^m)\) for their real derivatives of order \(m\). The two positive real bases lie between one and three, so the same bounds follow by the chain rule for their fixed powers. Multiplication by \(\alpha_n\) gives convergence in each smooth norm. The tubular neighborhood theorem gives the embeddings and their enclosed domains for large \(n\). [Complex cylindrical radius estimate in Lean](../InverseScattering/ComplexCylindricalRadius.lean)

At each point \(p\) of \(S\), one can choose an analytic curve \(Q(s)\) on its complexified chart, \(Q(0)=p\), real for real \(s\), of one of the following forms.

- If a horizontal normal component has magnitude at least \(1/3\), write the associated horizontal coordinate as a graph in the other horizontal coordinate and \(z\). Fix the other coordinate, and set \(z=z(p)+s\).
- Otherwise \(|\nu_z|\ge\sqrt{1-2/9}\), so write the surface as a graph over the horizontal plane. Use \(Q_T(s)=(\rho(p)+s)e\) with \(e=p_T/\rho(p)\) off the axis and any horizontal unit vector at the axis. In this chart the entire cylindrical cosine equals \(\cos(n(\rho(p)+s))\), also for negative real or complex signed radius.

The same fixed positive chart radius and derivative bound can be used for all the chosen curves and for \(\nu(Q(s))\). Indeed the closed portions where the indicated normal component exceeds the threshold in absolute value have finite covers by analytic graph charts with smaller relatively compact real subcharts. Shrink their complex neighborhoods and take finite minima and maxima. This also covers every horizontal direction in the second chart.

## What a short loop does to the nodal surface

In either chart let \(t_0=z(p)\) or \(\rho(p)\) for the factor varying as \(H_1(s)=2-\cos(n(t_0+s))\). Write \(H_2\) for the other factor. One upper zero \(s_*\) of \(H_1\) satisfies
\[
      |\operatorname{Re}s_*|\le\pi/n,\qquad
      \operatorname{Im}s_*=\operatorname{arcosh}(2)/n.
\]
It is simple. Both factors are analytic on a neighborhood of \(|s|\le 6/n\) for large \(n\) and are nonzero at zero. Pick a small circle about \(s_*\) enclosing no other distinct zero of either factor. Join its base point to zero by a path in that disk avoiding both zero sets. Follow that path, traverse the circle once counterclockwise and retrace the approach. The winding numbers \(m_1,m_2\) of the two factors about zero are \(1\) and a nonnegative integer. The second can be positive if its zero coincides with the first. This construction only needs isolated zeros and does not require uniform separation of the two zero sets.

All paths so chosen, and all repeated traversals, have spatial images
\[
                 Q(s)+\alpha_n[H_1(s)^\beta+H_2(s)^\beta]\nu(Q(s))
\]
within \(C_1/n\) of the real graph point \(p_n\in S_n\) over \(p\), for a single \(C_1\). In fact \(Q(s)-p=O(1/n)\) in the fixed chart, so both cosines have uniformly bounded modulus by the complex-coordinate estimate. On every continued sheet the modulus of a factor power is \(|H_i|^\beta\). The remaining displacement is uniformly \(O(\alpha_n)\). Increase \(C_1\) if necessary so the *closed* ball of that radius contains every orbit as well.

Suppose now there were a point \(p_n\) at distance greater than \(4C_1/n\) from \(\overline D\) at a match. The physical inner total field vanishes on \(S_n\) by the shell reduction. Its layer representation gives a single-valued holomorphic extension in the complex ball centered at \(p_n\) of radius \(\operatorname{dist}(p_n,\overline D)/3\). All traversals stay strictly inside. The identity theorem applied along the continued curve gives, on returning to the same real \(p\), zeros on its complex normal line at parameters
\[
 \alpha_n\big[a_1\zeta^{\ell m_1}+a_2\zeta^{\ell m_2}\big],\qquad
    \zeta=e^{2\pi i\sqrt2},\quad a_i=H_i(0)^\beta>0,\quad \ell=0,1,\ldots .
\]
These take infinitely many values. The polynomial \(a_1Z^{m_1}+a_2Z^{m_2}\) is nonconstant even when both exponents agree, by positivity. Its fibers are finite and the powers of \(\zeta\) are distinct. The zeros accumulate strictly inside the normal-line disk, so the field vanishes identically there. [Physical layer extension](irrational-outer-meridian.md#a-loop-that-produces-infinitely-many-zeros-on-a-horizontal-line) · [Positive polynomial orbit in Lean](../InverseScattering/PositiveOrbitPolynomial.lean)

The same strict clearance holds on an open patch about \(p_n\). Apply the construction separately at each point of a smaller patch, where the clearance still exceeds \(4C_1/n\). At every base point it gives a real normal interval about the physical graph of radius at least \(C_1/n\). The real tubular coordinate map \((q,t)\mapsto q+t\nu(q)\) is a local diffeomorphism there for large \(n\). The union of these intervals contains a three-dimensional open set in the exterior of \(D\) on which the total field is zero. Unique continuation through the connected exterior contradicts the unit incident modulus at infinity. This proves (1). In particular the normal rays themselves may meet the inner body again at positive distance; the argument uses only their local intervals. [Physical mismatch from a nonempty open set of normal intervals in Lean](../InverseScattering/NormalPatchMismatch.lean)

## Consequences for comparing obstacles

The [exterior reach and shell width estimate](reach-shell-width.md) converts (1) to a geometric obstruction at a specified wavenumber. With $\delta=C/n$ and $k\delta<\pi/2$, a matching smooth inner obstacle must satisfy $\operatorname{reach}(\overline D)\le\delta/(1-2k\delta/\pi)$. In particular matches at bounded wavenumber would require exterior reach tending to zero at least as fast as $1/n$, even for nonsymmetric or trapping inner bodies.

For any fixed candidate \(D\Subset O_0\), even one containing trapping cavities, all sufficiently large \(O_n\) distinguish every smooth inner contained in \(\overline D\) at all positive frequencies. More generally, any matching sequence of inner closures with Hausdorff limit \(L\) must have \(S\subseteq L\subseteq\overline O_0\). If \(L\) is itself a smooth solid with connected exterior, then \(L=\overline O_0\). Otherwise a point of \(O_0\setminus L\) could reach infinity in the complement of \(L\) without crossing \(S\subseteq L\). A compact smooth comparison family whose members differ from \(O_0\) is therefore excluded for all sufficiently large \(n\), all directions and all positive frequencies. This applies to a toroidal reference as well as to sphere-like bodies.

For a reference with nonconvex closure there is also a conclusion uniform over **all convex inner obstacles**, without any smooth-family compactness requirement: for all large \(n\) none can match. A Hausdorff limit of their closures would be convex, contain \(S\), and be contained in \(\overline O_0\). Every point of the closed solid lies in the convex hull of its boundary, so this would make its closure convex. For a strictly star-shaped analytic reference in a compact smooth comparison family that includes the reference, the [smooth diagonal exclusion](smooth-nested-diagonal.md) rules out the only remaining smooth limit as well.

Formula (1) applies to the displayed perturbed walls. Passing to \(n\to\infty\) does not turn an equality of the two original far fields into equalities for the perturbed comparison problems.

### References that are not star-shaped and bounded-band stability

Suppose \(\overline O_0\) is not star-shaped about any of its points. For all sufficiently large \(n\), the analytic \(O_n\) distinguishes every strictly enclosed smooth star-shaped inner obstacle, at every positive wavenumber and every incident direction. To see this, take a hypothetical matching subsequence and pass to a Hausdorff limit \(L\) of the inner closures and a limit \(c\in L\) of their star centers. For every \(x\in L\), approximate \(x\) by points of the inner closures and pass to the limit along their segments from the centers. Then \([c,x]\subseteq L\). Equation (1) gives \(S\subseteq L\subseteq\overline O_0\). If \(x\in O_0\setminus\{c\}\), continue the ray from \(c\) through \(x\) to its first exit from \(O_0\) beyond \(x\). This exit belongs to \(S\), so its segment from \(c\) puts \(x\) in \(L\). Thus \(L=\overline O_0\), contrary to the hypothesis.

The same compactness argument, without invoking (1), gives \(\delta>0\) such that
\[
 \sup_{p\in S_n}\operatorname{dist}(p,L)\ \ge\ \delta
\]
for all large \(n\) and every nonempty compact \(L\subseteq\overline O_n\) star-shaped about a point of \(L\). Otherwise a sequence with these suprema tending to zero would again yield \(S\subseteq L\subseteq\overline O_0\) and the same contradiction. Fix a sufficiently large \(n\) with \(C/n<\delta\), and fix \(K<\infty\). There is a \(C^3\) normal-graph neighborhood of this fixed \(S_n\) and a positive lower bound for the physical outer Neumann distance to the full complex shell trace space, for all \(0<k\le K\), all \(d\), and all strictly enclosed smooth star-shaped inners.

Indeed, failure would give graphs converging to the fixed \(S_n\) and residuals tending to zero. Choose any fixed interior point of \(O_n\) at positive distance from the moving walls. Testing the physical outer Neumann single layer at this point and using a common upper bound on wall area puts a positive lower bound on the norm of that Neumann trace. Thus the approximating shell eigenfunctions are eventually nonzero, and the containing-ball Rayleigh bound puts the frequencies in a compact positive band. The [interface-source argument](four-lobe-all-frequency.md#trace-and-volume-estimates) then makes the inner total traces on the moving outer walls tend to zero, with constants independent of the inner star centers and inradii. Take a Hausdorff limit \(L\) of the inner closures and pass to limiting frequency and incidence. The uniform star-shaped volume estimates and interior elliptic regularity give a limiting Helmholtz field off \(L\) which vanishes on a patch of \(S_n\) at clearance greater than \(C/n\). The scattered part of the limit is outgoing, by convergence of the Cauchy data on a common distant sphere and its outgoing Green formula. An interior Green sphere in the separated patch gives the single-valued complex extension needed for the loop above. For example one can take a real sphere of radius three quarters of the clearance and a complex ball of one third that real radius. For \(C\ge4C_1\) this contains the whole loop and leaves room to repeat it at nearby base points. The resulting real open zero set contradicts unique continuation and the unit incident modulus at infinity. Here \(\mathbb R^3\setminus L\) is connected even if \(L\) has empty interior. From any point outside \(L\) the outward ray from \(c\) stays outside \(L\), by the segment property.

### A thin round torus with an all-frequency trace margin

Take \(O_0=\{(\rho-R)^2+z^2<a^2\}\) with positive \(R,a\) and \(R-a>(R+a)/\sqrt2\). For every sufficiently large \(n\) there is a \(C^3\) normal-graph neighborhood of \(S_n\) and a positive lower bound for the physical outer Neumann distance to the entire complex shell trace space, uniformly over all positive wavenumbers, all single incident directions and all strictly enclosed smooth star-shaped inner obstacles. The perturbed comparison walls may lack either symmetry, and the inner star center may lie anywhere in the inner body. The constants may depend on \(n\).

For the unbounded-frequency part work first near the round torus itself. In any sequence of outer graphs tending to \(S\), take a compact star-shaped Hausdorff limit \(L\subseteq\overline O_0\) of the inner closures, a limiting star center \(c\in L\), and a limiting unit incident direction \(d\). Write \(d_T\) for the horizontal projection. Choose horizontal unit \(e\perp d_T\) with \(e\cdot c\le0\). Set \(E=R+a\) and \(p=Ee\) at height zero. If \(p\in L\), its midpoint with \(c\) has squared horizontal radius at most
\[
                    \frac{|c_T|^2+E^2+2E(e\cdot c)}4
                      \le \frac{E^2}{2}.
\]
That midpoint would be in \(L\) by star-shapedness, but it lies in the excluded cylinder \(\rho<R-a\), a contradiction. The transverse supporting plane \(e\cdot x=E\) meets the closed round torus only at \(p\). Since \(e\cdot d=0\), the entire closed backward ray \(p-\mathbb R_{\ge0}d\) lies in this plane and misses \(L\). Its clearance from \(L\) is positive, and \(d\) is tangent to \(S\) at \(p\).

If frequencies tend to infinity and trace residuals tend to zero along this sequence, the [same interface-source estimate](four-lobe-all-frequency.md#trace-and-volume-estimates) gives small inner Dirichlet traces on the outer graphs. The [separated-ray average](four-lobe-all-frequency.md#unbounded-frequencies) applies at \(p\). A fixed compact cutoff equal to one near \(L\) is supported away from the backward ray, so the dephased outgoing kernel has a nonzero first tangential phase derivative on the transition support. Two integrations by parts beat the \(O(k)\) commutator source norm, while the dephased incident average remains one. This contradicts the small traces. Thus there are a \(C^3\) neighborhood of \(S\), a finite threshold \(K\), and a positive trace margin for all \(k\ge K\). Otherwise one could choose graphs within \(1/j\) of \(S\), \(k\ge j\), and residual less than \(1/j\), giving precisely the sequence just excluded.

The round torus is not star-shaped about any point of its closure. For each center, the segment to a point of opposite horizontal direction on the outer equator crosses the excluded axis. All sufficiently large \(S_n\) lie in the round-torus high-frequency neighborhood. Apply the fixed-\(n\) bounded-band assertion with this threshold \(K\), choosing the interior single-layer test point at \((R,0,0)\) in the tube. Intersect the two neighborhoods and take the smaller margin. This gives the asserted bound for all \(k>0\), including at shell resonances of any multiplicity.
