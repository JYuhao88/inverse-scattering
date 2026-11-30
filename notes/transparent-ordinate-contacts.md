# Tangential ordinate contacts and the measured child sheet

Consider two strictly nested, smooth, bounded coaxial sound-soft bodies with connected exteriors, an equatorial mirror, and regular outermost real equatorial germs. Suppose the positive continuations $(F_i,F_o)$ along $z=-ih$ for $h\ge0$ are complete real analytic algebraic radii. Set
\[
 x_j=F_j-h,\qquad y_j=F_j+h,\qquad E_j=F_j(0).
\]
Use the joined field for both axial traveling signs, available from the single full complex axial measurement by equatorial reflection. Fix a frequency $k>0$ and suppose the pair matches.

Run the [ordinary and odd ordinate descent](odd-ordinate-continuation.md). If it succeeds below the lowest ordinate, the terminal comparison gives a contradiction. Otherwise let $a$ be the first even normalized horizontal obstruction, of minimal joint degree $d$. Then $0<a<E_i$. On traversing it the forward horizontal direction becomes increasing. Let $b>a$ be the **next forward even obstruction**, of degree $d_b$. Both exist for a match and are shared geometric local-minimum and local-maximum abscissas, respectively. Intervening odd normalized crossings are allowed. [Shared extrema and their physical prefixes](double-critical-obstruction.md#conditional-extension-to-the-first-even-obstruction-after-odd-crossings)

**No-dip exclusion.** Suppose $y_i,y_o\ge a$ everywhere. For each wall require the following conditions.

1. At each contact $y_j=a$ of order $m$, $\nu_2(m)\ge\nu_2(d)$.
2. The contacts for which equality holds in the first condition occur in pairs, paired consecutively in height.
3. On the height interval between the two contacts in each pair, $y_j<b$. One may instead allow $y_j\le b$ if every contact with $b$ in the interval has order $m_b$ satisfying $\nu_2(m_b)>\nu_2(d_b)$.

Under these conditions a match is impossible. A wall that never reaches $a$ satisfies all three conditions. In the no-dip situation at least one wall must attain $a$, since the first even obstruction has $a\ge\min_{j,h}y_j(h)$. The no-flip case includes the sufficient condition $2d\mid m$ at each contact. The extension here supplies a **physical child seed through the full range $a\le y<b$**, independently of any unknown analytic collar width at $a$.

## The child seed comes from compact physical history

Choose a wall attaining $a$, at its first ordinate contact $H>0$. Since $x(H)=a-2H<a$, some compact prefix terminating before $H$ already has $x<a$. Its entire ordinate history stays strictly above $a$, so the existing physical odd seed lifts this whole prefix. Before reaching $x<a$ the normalized horizontal route must traverse the first even edge at $a$ and then the second at $b$. Each intermediate odd vertex preserves the increasing forward projection and a backward excursion restores an earlier determination. Every intermediate projected level in $(a,b)$ is attained on this forward route. The finite prefix provides its actual high-strip bivariate germs, including the normalized chart at $b$. The prefix ends before the first contact with $y=a$.

Reflect this finite horizontal route at a fixed sufficiently large independent ordinate $X$. The reflection law exchanges the two signed fields and $x,y$, with the same radial gauge. It gives a vertical seed at $x=X$ on the ordered atlas that starts at regular high $y$, proceeds through the known incoming odd charts to $a$, and continues on the child until $b$. On the child the projection is increasing as the route goes away from $a$. Thus from the child end toward the incoming high end the projected $y$ first decreases to $a$, then increases. The chart at the join is $y=a+q^d$ with incoming side $q>0$ and child side $q<0$. At $b$ one has an incoming half-chart with $y=b-r^{d_b}$, $r\ge0$. A finite portion with endpoint below $b$ suffices for strict excursions. With the order assumption for contacts at $b$, the actual compact chart at $b$ can be included too. The high incoming values equal the principal physical seed.

To transfer this seed to the regular starting abscissa $x_e$ near each equator, solve the ordinary top-right rectangular Goursat problem in each normalized ordinate chart, gluing along its finite overlaps. If $Y(u)$ is its projection, the coefficient is $Y'(u)Q(x,Y(u))$. It is analytic across a ramification center and has no pole in these transfer rectangles, since $x\ge x_e>0$ and $Y\ge a>0$. Uniqueness identifies the high end with that recipient's principal germ, and the equatorial collar recovers its physical wall zero there. The child values are continued physical data, with their sheet fixed by the measured common germ. [Reflected seed transfer](ramified-ordinate-seed.md#constructing-the-donors-normalized-seed)

## Lift all wall contacts and preserve the high branch

Each contact with $a$ is an isolated minimum of the ordinate. Write locally
\[
 y_j(h)-a=(h-H)^m B(h),\qquad B(H)>0.
\]
For $g=\gcd(m,d)$, put $J=d/g$ and $L=m/g$. The first condition says $J$ is odd, so $h-H=t^J$ preserves real orientation. The analytic signed root through the contact is
\[
 q(t)=\pm t^L B(H+t^J)^{1/d}.
\]
Its sign is fixed by the incoming value. It changes sheets exactly when $L$ is odd, equivalently $\nu_2(m)=\nu_2(d)$. Between consecutive flips the wall is on the child. The third condition keeps its whole excursion on the measured child interval. Contacts with odd ramification centers on either arm of the atlas have their unique analytic signed lifts after odd uniformizers. At an allowed contact with the far end $b$ the analogous formula for $b-y_j$ gives an even numerator and an odd denominator, so the wall turns back on the same child arm. These claims use only finite contact orders. There are finitely many contacts, since $y_j(h)>h$ and a nonzero analytic difference from a constant has isolated zeros on each compact interval.

Use the future lower envelope **in the order of the atlas**, keeping the high independent ordinate always on the incoming arm. Between the wall point and any higher point of the atlas integrate the equation with the oriented differential $dY$. The ordinate projection $Y$ reverses at $a$, so clearance requires a check on both arms. Let $H_{\rm last}$ be the last flip back to the incoming arm, if there is a child excursion. Then $H_{\rm last}<a$, since $y_j(H_{\rm last})=a$ and $F_j>0$. For all earlier horizontal parameters $h\le H_{\rm last}$, every point in the needed atlas has $Y\ge a$, so
\[
 x_j(h)+Y\ge F_j(h)+a-h>0.
\]
After that last flip, the future wall and the active envelope stay on the incoming arm, where $Y$ increases in atlas order. For $t\ge h$, $y_j(t)>t\ge h$, so $x_j(h)+\inf_{t\ge h}y_j(t)\ge F_j(h)>0$. These are locally uniform positive bounds on compact pieces. The short initial equatorial collar has the same clearance by openness. A wall without flips uses the latter bound throughout. The lower envelope is attained on every future ray, because the lifted wall is continuous in the atlas order and eventually goes to the incoming high end.

Apply the signed Volterra construction with the transferred seed and zero on the lifted wall. On every compact piece with finite top the ordinate projection has bounded total variation, because the atlas has two monotone arms with finitely many coordinate changes. The integral iteration orders the horizontal parameters, and its absolute majorant uses only this total variation and the coefficient bound. Local analytic charts follow by solving near the analytic lifted wall and transferring through successive characteristic rectangles, with equality on overlaps by uniqueness. This supplies actual bivariate fields on all finite prefixes, including across all the contacts described above. [Signed envelope construction](ramified-ordinate-seed.md#signed-envelope-and-paired-contacts) · [Odd atlas continuation](odd-ordinate-continuation.md#a-finite-ordered-atlas-for-the-physical-seed) · [Pole clearance and two-arm variation in Lean](../InverseScattering/TransparentOrdinateContacts.lean)

Due to pairing, both wall lifts eventually return to the incoming arm. For high independent ordinates the original $y$ and the original incident function are present throughout the continued horizontal route. On a fixed compact horizontal piece subtract this incident function and use the two ordered rectangular integrals at a sufficiently high bottom. They give the usual $O(e^{C\sqrt y})$ bound for the scattered difference and its first ordinate derivative, with initial data from the same physical high seed. Only finitely many odd local uniformizers were added, so the normalized horizontal route and the compact comparison remain finite. The final ordinates grow on the incoming arm and the complete algebraic tails satisfy the finite, decreasing infinite, or increasing infinite endpoint tests. Those tests force equality of the analytic wall germs, contrary to strict enclosure. [Finite-order route and tails](finite-order-meridian.md#equality-of-two-measured-routes-and-terminal-comparisons) · [Final increasing comparison](last-return-energy.md#comparison-of-the-two-final-determinations)

## A geometry-only sufficient version

For a possible $a$, let $n_i,n_o$ be the geometric projected orders at the two first abscissa hits, and put $e_*=\min(\nu_2(n_i),\nu_2(n_o))$. The matching degree satisfies $1\le\nu_2(d)\le e_*$. Require on each wall that all ordinate contact orders at $a$ have valuation at least $e_*$, and that the contacts of valuation exactly $e_*$ come in pairs. If $\nu_2(d)<e_*$, there are no flips. If $\nu_2(d)=e_*$, exactly the specified pairs flip. If every potential paired excursion has ordinate maximum strictly below the **smallest common positive local-maximum abscissa larger than $a$**, the strict form of the child test applies regardless of which common maximum is the actual $b$. Apply these tests to every candidate $a$ in the shared-minimum condition to obtain geometry-only exclusion at every positive frequency.

An actual dip below $a$, a contact with even $J$, an unpaired final change of arm, or a negative excursion passing out of the available child interval requires additional continuation information. A local analytic crossing supplies only a bounded child interval.
