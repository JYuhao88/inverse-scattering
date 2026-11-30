# Local uniqueness from separated characteristic critical values

Fix a positive reference imaginary-meridian radius \(F\in C^1[0,R]\), with \(F(0)=E>0\), \(F'(0)=0\) and \(R>E\). Assume there is no pair \(0\le s<t\le E\) satisfying
\[
 F'(s)=1,\quad F'(t)=-1,\quad 0<F(s)-s=F(t)+t\le E.\tag{1}
\]
Equivalently the abscissa \(F-h\) and ordinate \(F+h\) cannot have a common critical value with these heights in this order and in this level range. Separation of *all* their critical values in this range is an easier sufficient test.

**There is a \(C^1[0,R]\) neighborhood of \(F\) in which every strictly nested pair in the complete positive algebraic meridian class has different complex far fields for one axial plane wave, at every positive wavenumber.** Both profiles can vary in that neighborhood. They are assumed to come from bounded smooth coaxial sound-soft obstacles with connected exteriors, common equatorial reflection and regular outermost equatorial germs. Their continuations along the entire imaginary axial ray must be positive, real analytic and algebraic. Only the indicated compact segment enters the distance to the reference. The neighborhood uses the continued radius and its first derivative, so does not assert stability under arbitrary smooth perturbations of the real surface. Shell multiplicities impose no restriction.

## From one first contact to an intervening minimum

Let \(a\) be the first even obstruction furnished by the [odd-ordinate theorem](odd-ordinate-continuation.md). At least one wall reaches \(y=F_j+h=a\). Use the earliest such height \(H_1\) across the two walls. For a finite first contact of order \(m\), the [contact reflection theorem](first-ordinate-reflection.md) gives horizontal degree \(d/\gcd(d,m)\), where \(d\) is the primitive even ordinate degree. Equal first contact times would determine the same incoming wall germ and contradict strict nesting. If the earlier contact is transverse and the second contact occurs at \(H_2>H_1\), the later wall must have a strict local minimum of \(x=F_j-h\) at some \(s_0\in(H_1,H_2)\), with \(x(s_0)=a-2H_1\). It also has a later maximum before \(H_2\). These facts use the entire common field, the strict record \(x(h)>a-2H_1\) before first contact, and the unique real continuations of the incoming branches.

There are two quantitative ways to rule out the intervening minimum.

* If \(y'_2\le-\eta<0\) on an interval \([H_1,T]\) and the starting excess \(0<y_2(H_1)-a<\eta(T-H_1)\), then \(y_2(T)<a\). The first receiver contact is in that interval, on which \(x'_2=y'_2-2<0\) rules out a minimum. The [Lean mean-value argument](../InverseScattering/MeridianContactStability.lean) proves both conclusions needed for this test.
* If the later radius is twice differentiable, Taylor's theorem between \(s_0\) and \(H_2\) gives some \(\xi\) there with
\[
    -F_2''(\xi)=\frac{4(H_2-H_1)}{(H_2-s_0)^2}.
\]
Indeed \(x'(s_0)=0\) and \(x(H_2)-x(s_0)=-2(H_2-H_1)\). Even a one-sided bound \(-F_2''\le M\) therefore necessitates \(M(H_2-H_1)>4\). [Exact second-derivative and spacing lemmas](../InverseScattering/ContactHeightSeparation.lean)

## Compactness proof of the neighborhood theorem

Suppose that strictly nested matching pairs approach \(F\) in \(C^1[0,R]\). Each pair may use a different positive frequency. Write \(a_n\) for its measured first even level and \(H_n\) for its earliest first contact. On that wall the [chronological obstruction](shared-extrema-chronology.md) supplies an earlier geometrical minimum at \(s_n\). With \(F_n\) the earlier wall in that pair,
\[
  0<s_n<H_n<a_n<E_{i,n},\quad F_n'(s_n)=1,\quad
  F_n(s_n)-s_n=a_n=F_n(H_n)+H_n,\quad F_n'(H_n)+1\le0.
\]
Here \(E_{i,n}\to E\) is the physical inner equator even when the earlier contact belongs to the outer wall. The last inequality follows by differentiating from the left at the first contact from above. Both profiles converge uniformly in value and first derivative and \(R>E\); after taking a subsequence, \(s_n\to s,\ H_n\to t,\ a_n\to a\), with \(0\le s\le t\le E\). Positivity of \(F\) on that compact interval gives \(a=F(t)+t>0\). Uniform convergence and continuity give
\[
      F'(s)=1,\qquad F'(t)+1\le0,\qquad
      F(s)-s=a=F(t)+t\le E .
\]
The [Lean compactness lemma](../InverseScattering/MeridianCriticalLimit.lean) also extracts the paired subsequence and passes the moving-point values and derivatives to the limit. The two derivative conditions preclude \(s=t\). By (1) equality in the bound on the ordinate slope is impossible, so \(F'(t)+1<0\). Choose \(\eta>0\) and a fixed small interval around \(t\), extending to its right within \([0,R]\), on which \(F'+1<-2\eta\). For large \(n\), both wall ordinates have derivative below \(-\eta\) throughout this interval. The earlier contact at \(H_n\) is therefore transverse. The other wall's ordinate exceeds \(a_n\) at \(H_n\), since equality would give equal first contacts. Its excess tends to zero by uniform closeness. With a fixed sufficiently small \(L>0\), the excess is less than \(\eta L\) and the whole interval \([H_n,H_n+L]\) lies in the derivative neighborhood. The mean-value test above forces a second contact there and excludes the intervening minimum required by reflection. This contradiction proves the uniform, pairwise assertion. The [Lean local exclusion](../InverseScattering/MeridianLocalExclusion.lean) joins the uniform convergence, the moving critical points and the forced descent, starting from the geometric implication that an earlier transverse contact forces an intervening abscissa minimum. Deriving this implication from the physical field uses the paper proof above.

## Transverse rescaling and the exceptional slopes

Every complete positive real analytic algebraic meridian \(F\) with \(F'(0)=0\) gives reference profiles \(F_\lambda=\lambda F\), \(\lambda>0\), by multiplying the two coordinates perpendicular to the physical axis by \(\lambda\). **All but finitely many factors satisfy (1).** This statement supplies reference neighborhoods. The two candidate obstacles in a neighborhood may be chosen independently, subject to strict nesting and the class hypotheses.

Here is a direct proof. Put \(\tau=1/\lambda>0\). A simultaneous critical value would give, even after discarding the level and height constraints,
\[
 F'(s)=\tau,\qquad F'(t)=-\tau,\qquad
 D(\tau):=F(s)-\tau s-F(t)-\tau t=0 .
\]
The constant profile has no such slopes. Otherwise \(F''\) is algebraic analytic and has finitely many zeros on the positive ray: its zeros are isolated on compact subsets, and a convergent Puiseux expansion at infinity gives a fixed sign on the tail. If \(F''\) vanishes identically, equatorial evenness gives a constant profile. Partition the ray into its finitely many open intervals where \(F''\ne0\), and the finitely many endpoints. Each endpoint contributes at most one positive absolute slope. On an open interval, \(F'\) is strictly monotone with differentiable inverse. For any pair of open intervals for \(s\) and \(t\), the common domain of positive admissible \(\tau\) is an interval. On it the inverse branches give
\[
    D'(\tau)=-s(\tau)-t(\tau)<0 .
\]
The [Lean inverse-branch calculation](../InverseScattering/MeridianSupportSlope.lean) verifies this strict monotonicity. Thus there is at most one exceptional factor from this pair of intervals. Finite summation proves the claim. For a positive reference analytic on the entire ray without algebraicity, the same argument gives local finiteness on compact intervals of scale factors: (1) only involves heights up to \(\lambda E\). The two compared profiles in the neighborhood theorem still require the actual incoming-seed and terminal results supplied by the stated algebraic class.

For two fixed distinct profiles, equality of the two tangent intercepts with the *same* slope gives a further [finite exceptional-scale result](transverse-scale-discrimination.md), valid even when their shapes are far apart.

## An exact benchmark

For the [six-critical-point meridian](late-maximum-profile.md#separating-the-critical-ordinates-and-abscissas), the two sets of eligible critical values are separated by more than \(1/10\). Its equator is between \(1\) and \(1.001\). The theorem thus provides an entire pairwise neighborhood around this explicitly folded reference. In particular two strictly nested walls can be distinguished even when the same six critical points, their ordering, and any prescribed finite number of derivatives at them all agree. The [all-critical-points example](all-critical-reflection-example.md) gives explicit positive perturbation sizes and separate first-contact bounds for such pairs. For this reference, a [separate interval certificate](late-maximum-neighborhood.md) gives the explicit radius \(10^{-14}\) for both function and derivative sup norms on \([0,2]\). The general compactness theorem supplies a neighborhood without a numerical radius.

## What is left in the trace-matching question

For profiles far apart, a later contact can leave room for the required minimum and maximum. At a tangential earliest contact the transferred horizontal degree can also be odd or one, and the intervening-minimum proof then has no even branch to use. Condition (1) removes both possibilities locally by forcing a common interval of strictly negative ordinate slope. The [fixed-pair transverse-scale test](transverse-scale-discrimination.md) still admits a finite set of candidate factors. None of these tests imposes a dimension bound on the shell eigenspaces. For general smooth axisymmetric walls there is also no positive algebraic continuation hypothesis available, so the complex first-contact proof does not establish the full trace exclusion.

The [smooth diagonal exclusion](smooth-nested-diagonal.md) covers pairs near any real smooth strictly star-shaped reference, including the folded benchmark, for every individual incident direction. Its neighborhood is defined in the real smooth shape topology. The explicit meridian radius above controls the continued profile on the indicated segment. For some tangential contacts the [paired-sheet argument](transparent-ordinate-contacts.md) also applies away from the diagonal.
