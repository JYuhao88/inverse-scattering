# A fixed outer wall and one experiment leave a positive clearance for every matching inner

Fix a bounded smooth sound-soft solid \(O\subset\mathbb R^3\) with connected exterior, a positive wavenumber \(k\) and a single unit plane-wave direction \(d\). For each bounded smooth sound-soft \(D\Subset O\) with connected exterior and the same complex far field, put
\[
 h(D)=\operatorname{dist}(\overline D,\partial O).
\]
The minimum is over both sets. There is an \(\epsilon(O,k,d)>0\) such that every such \(D\) has \(h(D)\ge\epsilon\). Thus a close approach at even one point excludes a match. There is no restriction on either parity multiplicity, the curvature or topology of the inner, or its distance from other parts of the outer wall.

The [filled-union volume bound](matching-inner-envelope.md) shows that the entire set of realized gaps is finite, including at its supremum. This note gives more information about their locations. For every matching reference with gap larger than \(t>0\), all realized gaps up to \(t\) are drawn from the critical values of an explicit distance function on its nodal set (using squared gaps for squared distance). The shell equivalence transfers each exclusion directly to the physical Neumann trace. [Classical shell matching](shell-matching.md)

## A closest point must be critical even on a singular nodal set

If there is a match, the outer wall \(S=\partial O\) is real analytic by the real analytic graph theorem applied to the inner total field, as in the [analytic boundary argument](analytic-boundary.md). Choose one matching reference \(D_0\) with \(h(D_0)>t>0\), and put \(U=u_{D_0}\). It is single-valued and analytic throughout the open set of distance less than \(h(D_0)\) from \(S\). Its zero set has real dimension at most two there, by unique continuation and the unit incident modulus at infinity. On a closed tube of radius \(t'\) with \(t<t'<h(D_0)\), this zero set \(Z\) and \(S\) are globally subanalytic. Indeed compactness gives finitely many relatively compact restricted analytic charts for \(S\) and for the real and imaginary parts of \(U\), and the distance tube of a compact definable set is definable. No smoothness of the distance function at its cut locus is needed.

For another matching inner at gap \(h\le t\), take a closest pair \(q\in\partial D,p\in S\). The open segment from \(p\) to \(q\) misses \(\overline D\) by minimality, and it stays in the analytic tube since distance to \(S\) is at most distance to \(p\). Equality with the outer total field on the common exterior identifies \(U\) and \(u_D\) up to \(p\), and then along this segment by unique continuation in the tube outside \(D\). A small boundary chart about \(q\) has a connected exterior side meeting the segment. Continuity to the wall gives a full smooth surface patch \(M\subseteq\partial D\cap Z\) about \(q\). The vector \(q-p\) is perpendicular to \(T_qM\) and \(T_p S\) by first variation of squared distance. [Rellich and exterior continuation](rellich.md)

Take a finite definable Whitney stratification of \(Z\), compatible with the boundary of the chosen tube. If \(T\) is the stratum of \(q\), then
\[
                             T_qT\subseteq T_q M .
\]
To see this, the lower-dimensional strata have zero surface area on \(M\); points of two-dimensional strata approach \(q\) along \(M\). At such a point \(Z\) is locally that stratum, by maximal dimension, finiteness and the frontier condition. The two-dimensional tangent there agrees with that of \(M\). Pass to a sequence in one stratum and use smoothness of \(M\) and Whitney (a) at \(q\); if the stratum is \(T\) itself use tangent continuity. This argument permits zeros of both the field and its full gradient. [Loi, Whitney stratification for definable sets](https://arxiv.org/abs/math/9704232)

Consequently \((q,p)\) is a critical point of \((x,y)\mapsto|x-y|^2\) on \(T\times S\). On each stratum product there are finitely many critical values. One proof is to choose a definable smooth-enough stratification (class \(C^6\) suffices), apply Sard to the scalar function, and note that a definable subset of the line of measure zero is finite. The stratum dimensions in the product are at most four. The union of these finite sets contains every \(h(D)^2\le t^2\). The consequences for \(H\) follow by exhausting below its bounded supremum. If \(H\) is a singleton no exhaustion is necessary. [Finite positive minimum in Lean](../InverseScattering/NodalContactClearance.lean)

## A test for a band using the physical normal trace

There is a related quantitative test when a smooth family of outer total fields has a common analytic inward collar. For a fixed analytic \(S\) and \((k,d)\) on compact positive bands the requisite spatial derivative bounds and their continuity in the parameters follow from fixed-wall analytic boundary estimates. One may apply them to the harmonic lifts \(e^{kb}u(x)\) in four dimensions, with zero Dirichlet values on \(S\times(-1,1)\). Lifts for different parameters and their differences solve the same harmonic equation there. A finite cover of \(S\) and the factorial spatial derivative estimates give convergence on a smaller common collar whenever the original fields converge on the exterior patch. [Morrey–Nirenberg on analytic elliptic boundary regularity](https://doi.org/10.1002/cpa.3160100204) · [Parameter compactness at a fixed wall](fixed-obstacle-hausdorff-isolation.md)

Use inward normal coordinates \((y,s)\) about \(S\) and let \(g(y)=\partial_s U(y,0)\). Write \(U=sV\). In these coordinates \(\Delta=\partial_s^2+B(y,s)\partial_s+\Delta_{S_s}\). Since \(U(y,0)\equiv0\), the Helmholtz equation gives \(2\partial_s V(y,0)=-B(y,0)g(y)\). Thus
\[
 W(y,s)=e^{sB(y,0)/2}V(y,s),\qquad W(y,0)=g(y),\qquad \partial_s W(y,0)=0 .
\]
At a closest point in the collar of a matching inner, \(W(y,h)=0\). The tangent plane of its zero wall is the tangent plane of the parallel surface \(S_h\), hence \(d_y W(y,h)=0\) as well. Apply the second-order Taylor estimate to \((W,d_yW)\) on \([0,h]\) in a smaller fixed coordinate chart. With a common bound \(C\) for its second normal derivative and comparable chart metrics this yields
\[
                 |g(y)|+|\nabla_Sg(y)|\le C h^2 .
\]
In particular, a compact set of measurements on which the wall Neumann trace and its full tangential gradient never vanish together admits a uniform positive minimum gap for all matching inners. In a common mirror geometry both standing fields must satisfy this estimate at the **same** closest point; it is enough that their two first jets never vanish simultaneously. The quantitative Taylor part is [checked in Lean](../InverseScattering/NodalContactClearance.lean). The general finite-critical-values result is for a fixed measurement and does not require this jet condition.
