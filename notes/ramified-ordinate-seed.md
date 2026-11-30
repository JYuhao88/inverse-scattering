# A ramified ordinate seed at the minimum height

Use the axial, equatorially symmetric sound-soft setting. An imaginary meridian has \(z=-ih\), positive real analytic radius \(F(h)\), and
\[
 x(h)=F(h)-h,\qquad y_w(h)=F(h)+h,\qquad h\ge0 .
\]
Its ordinary physical continuation starts at the regular outermost equator of radius \(E=F(0)\). Consider a lower bound \(a>0\) for the entire wall ordinate, with \(y_w(h)=a\) allowed. The [ordinary lower-envelope construction](ordinate-lower-envelope.md) requires a regular seed through the lowest height. Here a characteristic singularity can occur exactly at \(y=a\).

A **donor** of the measured seed is a profile whose initial regular decreasing \(x\) branch first reaches \(a\) at a finite even-order turn after the equator. A simple fold is included. Its ordinate can have later drops. On its incoming side, take the minimal normalized characteristic coordinate \(x=a+p^d\), \(p>0\), of the actual field for the negative axial incidence. This defines the integer \(d\ge1\). The donor can be the profile under comparison, the other candidate in a putative match, or any profile known to give the same full complex axial datum. The construction supplies a normalized vertical seed in \(y=a+q^d\) for the positive incidence. It preserves the ordinary physical germ at high \(y\) when \(q>0\).

For a recipient with \(E>a\), the nonnegative-coordinate construction works when every contact of \(y_w\) with \(a\) has finite order \(r\) satisfying
\[
                       \nu_2(r)\ge 1+\nu_2(d).
\]
In particular \(2d\mid r\) suffices. The recipient need not be the donor and its \(x\) criticals need not be simple. The construction and its finite-order itinerary give the existing terminal uniqueness tests for two such recipients of a common datum, provided their last ordinate legs are increasing and their final \(x\) tails meet the relevant conditions. These tail conditions hold for complete algebraic profiles in the stated class. A signed variant below also covers certain quadratic contacts of a square-root seed.

## Constructing the donor's normalized seed

Before the donor reaches \(x=a\) its ordinate obeys \(y_w=x+2h>a\). At the first turn, with \(h=h_a>0\), it is \(a+2h_a>a\). Choose a short finite extension beyond \(h_a\) for which the whole compact prefix still has minimum ordinate \(\nu>a\). One can apply the ordinary reflected seed bootstrap to this *finite prefix*, lowering the equatorial seeds for both signs below \(\nu\) without going as low as \(a\). Indeed at a first hit of a trial ordinate \(\ell\ge\nu\), the abscissa is \(\ell-2h_\ell\), and the prefix before the hit has \(x+\ell>0\) and all wall ordinates at least \(\ell\). The initial regular \(x\) branch covers every intermediate target strictly above \(a\). This permits the finite-step reflection and top-right rectangle transfer of the ordinary seed proof, now with a target in \((a,\nu)\). If the starting equatorial data already reach that target no lowering is needed. Thus the actual solution is present on an arbitrarily high strip throughout a compact parameter neighborhood of the turn. [Reflection bootstrap on a finite prefix](ordinate-lower-envelope.md#lowering-the-physical-seed-by-reflection)

At the turn write \(x=a+u^m\) with a regular signed parameter \(u\) and even \(m\). Taking the greatest common divisor \(g\) of \(m\) and the occupied Taylor indices of the donor field gives \(d=m/g\) and a holomorphic field \(H(p,y)\) with \(x=a+p^d\) on the incoming root \(p>0\). For each occupied nonzero residue class modulo \(d\), its first coefficient in \(H\) is a nonzero constant in \(y\), by the lifted mixed-equation recurrence
\[
 n c_n'=d\sum_{j\ge0}Q_j(y)c_{n-d(j+1)}.
\]
Hence the order is detectable and constant on the high strip. For \(d=1\) this is the ordinary nonsingular case. This normalization is imposed on the **field**; the geometric order \(m\) need not be minimal. [Finite-order normalization](finite-order-meridian.md#local-real-normalization-and-persistence-of-its-order)

Reflect the donor field with negative incidence across \(z=0\), which interchanges \(x,y\) and gives the field for positive incidence with the same radial gauge. At any sufficiently large fixed abscissa \(X\), this yields holomorphic vertical data in \(q\) at \(y=a+q^d\), near \(q=0\). On \(q>0\) the reflected ordinary inward strip joins these values to the principal-layer data for large \(y\) along the same line. The donor's ramified chart also supplies a holomorphic extension to some bounded negative \(q\) collar when needed. The modulus of that collar is fixed by the donor continuation; only a nonempty collar near zero is automatic.

A matched recipient has the same high principal germ, by exterior uniqueness and analytic identity. At a seed abscissa \(x_e>E\) close to its own equator, take the finite rectangle from \(x_e\) to \(X\), using the donor data at \(X\) and ordinary principal data on a high horizontal top. In \((x,q)\) its equation is
\[
 V_{xq}=d q^{d-1}Q(x,a+q^d)V .
\]
The coefficient is regular on the positive \(q\) rectangle since \(x_e,a>0\), and remains so in a small negative neighborhood of zero. For even \(d\) it is regular along every real \(q\) in the available negative collar. The signed two-characteristic rectangular problem has a unique analytic solution by the finite Volterra construction. It equals the original principal germ high up, so the vertical trace it gives at \(x_e\) is a continuation of that recipient's physical seed. These transfers need no equality of the recipients' equatorial radii or of their lower ordinate histories. [Analytic characteristic rectangles](thick-lemniscate-goursat.md#a-goursat-continuation-with-data-on-a-curved-wall)

There is one simple endpoint exception to \(E>a\). If a matching recipient has \(E=a\) and \(d>1\), the above transfer is already contradictory. Indeed the first occupied nonzero residue coefficient in \(q\) on the right boundary at \(X\) persists unchanged across the finite \(x\) rectangle. The residues below it stay zero by the same triangular equation and their right-end values. Yet the recipient's ordinary analytic Dirichlet extension at its real equator gives an ordinary function of \(y\) at \(x_e>a\) sufficiently close to \(a\). On \(q>0\) it agrees with the transferred germ by identity from the principal region. Its series in \(q\) would contain only powers divisible by \(d\), a contradiction. When \(d=1\), the seed at \(y=a\) is ordinary and the short negative-parameter equator extension is handled by the ordinary construction.

## Contacts and the nonnegative wall coordinate

Let \(E>a\) and assume \(y_w\ge a\) on the recipient. At an interior contact \(h_0\),
\[
 y_w(h)-a=(h-h_0)^r B(h),\qquad r>0\text{ even},\qquad B(h_0)>0 .
\]
There are finitely many contacts, because \(y_w(h)>h\) and the analytic function \(y_w-a\) is not identically zero. Write \(r/d=A/J\) in lowest terms. The nonnegative coordinate \(q_w(h)=(y_w(h)-a)^{1/d}\) is analytic through the contact after a real orientation-preserving substitution \(h-h_0=s^N\) of odd order if and only if \(J\) is odd and \(A\) is even. Sufficiency follows by taking \(N=J\) and
\[
 q_w(h_0+s^J)=s^A B(h_0+s^J)^{1/d}.
\]
Necessity follows by comparing vanishing orders: any odd covering of order \(N\) requires \(rN/d\) to be an even integer, since the lifted coordinate must be nonnegative on both sides. This gives precisely \(\nu_2(r)\ge1+\nu_2(d)\). Thus for odd \(d\) every even-order contact is allowed in this form. For the genuinely ramified simple donor \(d=2\), the nonnegative construction requires a contact order divisible by four.

No assertion is made that the continued field is analytic in the original \(h\) at a point needing an odd covering. It is analytic in each local uniformizer \(s\). Both \(x(h_0+s^N)\) and the ordinate wall coordinate are analytic in \(s\), and the mixed equation in \((s,q)\) has coefficient
\[
 \frac{d}{ds}x(h_0+s^N)\,d q^{d-1}Q(x(h_0+s^N),a+q^d).
\]
The odd covering is monotone and preserves the actual real path orientation. Off its center it glues to the ordinary parameter. At a contact \(y_w'(h_0)=0\), one has \(x'(h_0)=-2\) because \(y_w-x=2h\). Thus a covering of order \(N>1\) introduces an odd-order stationary passage of order \(N\) in the projected \(x\) route. The finite-order field normalization counts it in the same way as any other such passage.

## Signed envelope and paired contacts

The signed Volterra relation in the new ordinate is
\[
 W(h,q)=\phi(q)-\phi(q_w(h))
   +\int_{h_e}^{h}\!\int_{q_w(h)}^{q}
       x'(s)\,d u^{d-1}Q(x(s),a+u^d) W(s,u)\,du\,ds ,
\]
with the analogous formula in each uniformized parameter. On \(q\ge \inf_{t\ge h}q_w(t)\), every integration stays above the corresponding future lower envelope in \(q\). For nonnegative \(q_w\), the coefficient stays away from \(x+y=0\) on compact pieces: \(a+q^d\) increases with \(q\), and the future minimum of \(y_w\) is at least \(h\), so \(x(h)+y\ge F(h)>0\). The short negative-\(h\) equator extension stays positive as well. The finite analytic staircase works in the local uniformizers, starting from the transferred seed; its proof uses signed integrals and needs no analyticity of the envelope itself. On entering a new parameter chart, the overlaps at ordinary points have the same vertical data and zero trace, hence agree by uniqueness. [Signed envelope and analytic staircase](ordinate-lower-envelope.md#signed-volterra-continuation-above-the-envelope)

For even \(d\), there is a second option if the donor supplies a negative seed collar \(q\in[-\eta,0]\). At a contact it suffices to have \(\nu_2(r)\ge\nu_2(d)\), so that \(J\) is odd. Use the analytic *signed* \(s^A B(h_0+s^J)^{1/d}\), with the sign determined by the incoming side. It flips sign exactly when \(A\) is odd. Starting with \(q_w>0\), assume an even number of flips in total, so the final wall coordinate is again positive. Require that every negative excursion have magnitude strictly less than \(\eta\); the strict inequality gives room for complex neighborhoods. Two quadratic contacts for \(d=2\), with one negative interval between them, are the basic instance. At each of the two contacts the signed real square root is analytic and changes sign.

For this signed route the future lower envelope can be negative, and a segment of integration can pass through \(q=0\) even when its \(y\)-ordinates on both ends exceed \(a\). The necessary clearance then follows from the geometry of the contacts. Let \(h_*\) be the last contact ending a negative excursion. It satisfies \(h_*<a\), since \(y_w(h_*)=a=F(h_*)+h_*\) and \(F(h_*)>0\). Whenever the future lower envelope includes zero or negative coordinates up to that last excursion, the earlier horizontal parameters satisfy \(s\le h_*<a\), so \(x(s)+a=F(s)+a-s>0\). For even \(d\), \(a+q^d\ge a\) for all real \(q\). After all such excursions the envelope is nonnegative and the previous clearance applies. Thus finite signed rectangles never cross the pole at \(x+y=0\). The high ordinate comparison always uses the **positive** independent coordinate \(q>0\), including during a negative excursion of the wall itself. The signed route consequently returns with its final zero trace on that same high-ordinate branch.

## Terminal comparison and scope

Once either construction is valid, the actual field and the zero wall are available on every finite parameter chart. At large positive \(q\) the independent coordinate changes back ordinarily to \(y=a+q^d\). On each compact piece of the lifted meridian, the gauged scattered difference and its first \(y\) derivative have the uniform \(O(e^{C\sqrt y})\) bound from the physical high seed and the two ordered mixed integrals. The initial high seed is unchanged by its ramified extension. The finitely many odd parameter charts only add finite-order projected \(x\) criticals, and the real normalized itinerary comparison uses those charts without modification. For terminal comparison the wall is eventually at \(q_w>0\) and \(y_w\to\infty\). In particular the same finite-endpoint and decreasing-infinite-endpoint comparison works when the terminal ordinate is increasing, and the increasing-infinite case uses the last-leg energy sign. For algebraic profiles the terminal ordinate is eventually increasing, and their inverse-height Puiseux asymptotics supply the increasing-infinite conditions. These arguments use an actual common bivariate determination above both final wall graphs. Equality of those graphs recovers the analytic equatorial germ. [Finite-order itinerary](finite-order-meridian.md#equality-of-two-measured-routes-and-terminal-comparisons) · [Last-return comparison](last-return-energy.md#comparison-of-the-two-final-determinations)

A donor with its first \(x\) minimum also global cannot itself have a later ordinate contact at that same minimum, since \(y_w=x+2h\); it can still furnish the seed for a matched recipient. The hypotheses permit a donor with lower later \(x\) values. The construction does not cover an ordinate falling below \(a\), an incompatible contact, a negative excursion outside the available collar, or a signed route that ends on the negative ordinate branch. Those cases would require additional continuation information.

Lean verifies the [contact-order arithmetic](../InverseScattering/OrdinateRootPassage.lean) and [constructs the analytic real ordinate root for a positive analytic unit](../InverseScattering/AnalyticOrdinateRoot.lean).
