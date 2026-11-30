# A shell-width bound from exterior reach

Let \(D\Subset O\) be bounded smooth obstacles in \(\mathbb R^3\), and suppose \(\mathbb R^3\setminus\overline D\) is connected. Write \(A=\overline D\) and let \(\operatorname{reach}(A)\ge\tau>0\). For some \(0<\delta<\tau\), suppose
\[
                    \sup_{p\in\partial O}\operatorname{dist}(p,A)\le\delta.
\]
Then every \(w\in H^1_0(O\setminus A)\) satisfies
\[
 \|w\|_2^2\le
 \frac{4\delta^2}{\pi^2(1-\delta/\tau)^2}\,\|\nabla w\|_2^2 .
 \tag{1}
\]
A direct Cauchy–Schwarz proof gives the slightly weaker coefficient \(\delta^2/[2(1-\delta/\tau)^2]\). The constants depend on the exterior reach and wall distance only.

## The entire shell is in the exterior tube

Write \(A_\delta=\{x:\operatorname{dist}(x,A)\le\delta\}\). In the open exterior tube of width \(\tau\), the nearest point \(p\in\partial D\) is unique and the coordinates are \(x=p+s\nu(p)\), \(0<s<\tau\), where \(\nu\) is outward. Conversely every such normal point has distance \(s\) and projects to \(p\). For a smooth boundary the outward normal is the unique exterior unit normal at \(p\). The normal-ray statement and continuity of the nearest projection follow from the positive-reach theorem. [Federer, *Curvature Measures*, Theorem 4.8(4), (12) and (13)](https://users.math.msu.edu/users/iwenmark/Teaching/MTH995/Papers/MMod_Federer.pdf#page=18)

The complement of \(A_\delta\) is path-connected. Given two points there, first join them by a path in the open connected exterior of \(A\). Choose \(\delta<\ell<\tau\) also smaller than both endpoint distances to \(A\). On the part of the path with \(0<s<\ell\), replace \(p+s\nu(p)\) by \(p+\ell\nu(p)\), leaving the rest unchanged. The map is continuous at \(s=\ell\), fixes the endpoints and sends the path into \(\mathbb R^3\setminus A_\delta\). Now \(\partial O\subseteq A_\delta\) by hypothesis. Any point of \(O\setminus A_\delta\) could be joined to a point far outside \(\overline O\) in the complement of \(A_\delta\), contrary to the path having to meet \(\partial O\). Hence \(O\subseteq A_\delta\).

## The weighted one-dimensional estimate

Use the signed principal curvatures \(\kappa_1,\kappa_2\) of \(D\nu\), positive on a sphere. Since \(p\) minimizes distance to \(p+s\nu(p)\) for \(s<\tau\), the second derivative of half the squared distance along a unit principal curve through \(p\) is \(1+s\kappa_i\ge0\). Letting \(s\uparrow\tau\) gives \(\kappa_i\ge-1/\tau\). In particular the multipliers \(1+s\kappa_i\) are strictly positive for \(s<\tau\). The normal coordinate map is injective by the nearest-point theorem, locally invertible by these positive multipliers, and has Jacobian
\[
                     J(s)=(1+s\kappa_1)(1+s\kappa_2)
\]
relative to surface area times \(ds\). The upper principal curvatures can be arbitrarily large. [Normal Jacobian bounds in Lean](../InverseScattering/ReachJacobian.lean)

Start with \(w\in C_c^\infty(O\setminus A)\) and extend by zero to the whole space. Along each normal let \(f(s)=w(p+s\nu(p))\). Then \(f(\delta)=0\) since \(O\subseteq A_\delta\) and the extension is continuous. For \(0\le s\le t\le\delta\) each factor of \(J(s)/J(t)\) is at most \(1\) if its curvature is nonnegative, and at most \((1-\delta/\tau)^{-1}\) otherwise. Applying Cauchy–Schwarz from the far end and then Fubini gives
\[
 \int_0^\delta |f(s)|^2J(s)\,ds
 \le \frac1{(1-\delta/\tau)^2}
      \int_0^\delta |f'(t)|^2 J(t)\!
            \left(\int_0^t(\delta-s)\,ds\right)dt
 \le \frac{\delta^2}{2(1-\delta/\tau)^2}\int_0^\delta |f'|^2J.
\]

For (1), put \(m(s)=J(s)/(1-s/\tau)^2\). This weight is nondecreasing. Each factor \((1+s\kappa_i)/(1-s/\tau)\) is positive with derivative \((\kappa_i+1/\tau)/(1-s/\tau)^2\ge0\). For each \(a\in[0,\delta)\) the interval \([a,\delta]\) satisfies the one-ended Poincaré inequality
\[
         \int_a^\delta |f|^2\le \frac{4(\delta-a)^2}{\pi^2}\int_a^\delta |f'|^2 .
\]
It follows by even reflection across \(a\) and the two-ended Dirichlet inequality on the reflected interval. Integrate with respect to the positive measure \(m(0)\,\delta_0+m'(a)\,da\), first replacing \((\delta-a)^2\) by \(\delta^2\). By Fubini this proves the weighted bound with \(m\) and constant \(4\delta^2/\pi^2\). Use \(J\le m\le J/(1-\delta/\tau)^2\) to obtain (1) on this ray. Integrate over \(\partial D\), drop the tangential energy using \(|f'|\le|\nabla w|\), and pass to \(H^1_0\) by density. For convex inner obstacles a separate argument uses both ends more sharply. [Convex shell-width bound](convex-shell-width.md)

## Consequence for matching far fields

When the outer obstacle also has connected exterior, a common full far field under one plane wave forces a nonzero shell Dirichlet eigenfunction at \(k^2\). Equation (1) therefore implies \(k\delta\ge(\pi/2)(1-\delta/\tau)\). In particular the elementary estimate also gives \(k\delta\ge\sqrt2(1-\delta/\tau)\). [Shell reduction](shell-matching.md)

For the [analytic normal perturbations](analytic-normal-perturbations.md), take \(\delta=C/n\) from the necessary wall-distance condition. If \(k\delta<\sqrt2\), any matching smooth inner obstacle must have
\[
                \operatorname{reach}(\overline D)
                      \le\frac{\delta}{1-k\delta/\sqrt2}.
\]
Indeed reach at most \(\delta\) already satisfies the conclusion. Otherwise apply the elementary bound with \(\delta<\tau\le\operatorname{reach}(\overline D)\) and take the supremum over such \(\tau\), including arbitrarily large \(\tau\) if the reach is infinite. Equation (1) strengthens this statement by replacing \(\sqrt2\) with \(\pi/2\) in the cutoff and denominator. Thus a bounded-frequency matching sequence forces exterior reach \(O(n^{-1})\), with no convexity, star-shapedness or nontrapping assumption on the inner body.
