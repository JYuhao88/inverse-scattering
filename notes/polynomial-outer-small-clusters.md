# A fixed polynomial outer wall distinguishes arbitrary sufficiently small inner clusters

Let the outer sound-soft solid in three dimensions have radial graph \(r=P(\cos\theta)\) about the origin, where \(P>0\) on \([-1,1]\) is a real polynomial of degree \(m\ge2\). For each positive integer \(N\) there exists a radius \(r_N(O)>0\) with the following property. No smooth strict inner obstacle with connected exterior whose entire boundary is covered by \(N\) balls of radius \(r_N(O)\) can yield the same full complex far field as \(O\) at **any** positive frequency and for **any** one incident plane wave. The inner shape, position, symmetry, clearance and possible ray trapping are unrestricted within these hypotheses. The case \(N=1\) gives a positive lower bound on the diameter of every possible matching inner. No numerical value is asserted for the common scale.

This also treats the positive even polynomial \(P(\mu)=a+b\mu^2\), \(a,b>0\), when the inner contains the origin. An odd-winding loop is impossible there. The escape path below has an endpoint at complex infinity; it avoids any need to change the sign of the physical kernel. [Center winding obstruction](opposed-atomic-projection.md#small-inners-around-a-prescribed-interior-location)

## A punctured disk clear of every source

Write \(d_0\) for the axis, \(e\perp d_0\) a horizontal unit vector, and consider the complex meridian
\[
 \mu=(w+w^{-1})/2,\qquad \sigma=(w-w^{-1})/(2i),\qquad
 X_e(w)=P(\mu)(\mu d_0+\sigma e).
\]
The unit parameter circle is on the real physical outer wall. For any real source \(y\in\overline O\), its squared distance to this observer is
\[
 Q_y=P(\mu)^2-2P(\mu)(\mu y\cdot d_0+\sigma y\cdot e)+|y|^2 .
\]
As \(w\to0\), \(P(\mu)\sim p_m 2^{-m}w^{-m}\) with \(p_m\ne0\). Consequently \(Q_y/P(\mu)^2=1+O(|w|^{m-1})\) uniformly for \(y\in\overline O\) and all phases of \(w\). Fix a sufficiently small punctured disk so this ratio is within \(1/2\) of one. Either continued square root has magnitude between positive multiples of \(|w|^{-m}\), uniformly. In particular the whole punctured disk can be used for every source and every incident direction. [Polynomial meridian normalization](polynomial-wall-trace-rank.md#the-explicit-complex-path-for-each-wall)

For a fixed tuple of possible source centers \(c_1,\ldots,c_N\in\overline O\), choose a real base point on the meridian different from them all. The rational functions \(Q_{c_j}\) are nonzero there. Their poles and zeros constitute a finite set. A finite stem from the base to the punctured disk can avoid that set and the meridian poles. Compactness gives \(\eta>0\) such that \(Q_y\) never vanishes anywhere on the stem if \(|y-c_j|<\eta\) for any \(j\). Continue from the physical positive root for every inner source on overlapping neighborhoods of the stem. Bounds and local choices are uniform over the compact inner wall, so the outgoing single-layer integral continues along it. Once inside the punctured disk either branch can be written \(\pm P(\mu)\sqrt{Q_y/P(\mu)^2}\) with the principal root of the ratio. Signs can depend on the connected component of the source wall. The estimate below holds for either sign.

## Escaping the incident wave at fixed frequency

For any real incident direction \(d\) with nonzero projection on \(\operatorname{span}(e,d_0)\), the Laurent expansion of \(d\cdot X_e\) at zero has a pole of order \(m+1\). Its leading coefficient is a nonzero real multiple of \(d\cdot d_0+i d\cdot e\). Turning inside the punctured disk to a suitable fixed ray gives \(-\operatorname{Im}(d\cdot X_e)\ge c_d|w|^{-m-1}\) on its tail. On the other hand the continued outgoing layer of the physical inner density \(g\) obeys
\[
   |S_D^+ g(X_e(w))|\le C\|g\|_{L^1(\partial D)} |w|^m
                                    \exp(Ck|w|^{-m}).
\]
The normalization is the outgoing kernel \(e^{ik\sqrt{Q_y}}/(4\pi\sqrt{Q_y})\). At any fixed \(k>0\) and for the actual (finite) density norm this bound is smaller than the incident modulus \(\exp(k c_d |w|^{-m-1})\) on a sufficiently late tail. A match would identify these two functions on the real meridian by the physical inner Dirichlet representation and zero outer trace. The identity theorem continues the equality along the chosen path, a contradiction. The proof needs no uniform density bound as frequency or inner shape varies.

Use two meridians with perpendicular horizontal vectors and choose the tuple's \(\eta\) to work for both finite stems. For every \(d\) at least one projection is nonzero, so \(\eta\) is independent of incidence and frequency. The open neighborhoods of radius \(\eta/2\) in the maximum norm over center tuples cover the compact space \(\overline O^N\). For a finite subcover use a common source tolerance strictly below the smallest retained \(\eta/2\). This permits an arbitrary tuple and all its nearby sources in the preceding proof. For ball centers initially outside \(\overline O\), replace each nonempty ball center by a boundary source in it and double its radius, shrinking the final common tolerance by a factor two. Empty balls may be discarded or filled by repeating another center. The argument permits sources approaching the outer wall without a common positive physical clearance.

The polynomial outer wall in the [Guo-initialized experiment](refined-goursat-certificate.md) has degree eight and satisfies the positivity hypothesis, so this obstruction also applies to arbitrarily placed small alternative inner candidates for that fixed outer wall. The separate certificate there addresses the actual fitted pair. Here a fixed finite cover of source clusters is essential. A general inner can block every available finite stem. A compactness argument over source tuples of unbounded cardinality would not give the required positive tolerance.

## An explicit axial-width test with no small-cluster condition

For \(P(\mu)=a+b\mu^2\), \(a,b>0\), any matching inner must reach both heights \(z\ge r_*\) and \(z\le-r_*\), where
\[
       r_* = \min_{x\ge1}\left(\frac{b x}{4}+\frac{a+b/2}{x}
                                        +\frac{b}{4x^3}\right)
                 >\sqrt{b(a+b/2)} .
\]
In particular when \(a=b=1\), a matching inner would need axial width strictly greater than \(\sqrt6\). This excludes arbitrarily complicated inner bodies confined to an equatorial slab even if they nearly touch the outer wall there.

For the positive support use the stem \(w=e^{-s}\), \(s\ge0\). Its real spatial part is \(P(\cosh s)\cosh s\,d_0\) and its imaginary part is horizontal of length \(P(\cosh s)\sinh s\). The real characteristic circle therefore has minimum height \(P(\cosh s)e^{-s}\), also valid at \(s=0\) where the circle is one point. Substituting \(x=e^s\) gives the displayed formula. The minimum is attained since it grows at infinity, and the arithmetic-geometric mean bound on the first two terms is strict after the positive third term is included. If the entire source wall had upper height less than \(r_*\), the whole stem would miss it. Once in the clear punctured disk, turn to the growing incident ray as above. Choosing the horizontal meridian gives this argument for each incident direction. Reflection of the stem treats the lower height, independently of any symmetry of the inner body. The scale is explicit even if the inner contains the origin, for which the odd-winding construction fails.

## Concentration near a prescribed compact set of zero length

Let \(K\subset\overline O\) be compact with one-dimensional Hausdorff measure zero. There is a positive tubular tolerance about \(K\) in which an entire inner source wall is excluded, simultaneously at every frequency and direction. This allows infinitely many possible source locations.

For either of the two meridian planes consider the forbidden parameters \(w\ne0\) for which \(Q_y(w)=0\) for some \(y\in K\). Their set is relatively closed by compactness of \(K\), and has one-dimensional Hausdorff measure zero. Indeed at a root of multiplicity \(j\) the holomorphic function \(\partial_w^{j-1}Q_y\) has nonzero first derivative in \(w\). Its real two-variable Jacobian in \((\operatorname{Re}w,\operatorname{Im}w)\) is invertible. The implicit function theorem represents its zero as a smooth function of the three real source coordinates nearby. Restricted to the stratum of roots of multiplicity \(j\), it therefore parametrizes the original root there. A countable local cover for each multiplicity and local Lipschitz bounds show that the forbidden set is a countable union of images of subsets of \(K\) of zero length. Every root has finite multiplicity because no \(Q_y\) is identically zero.

Choose a real base on the unit circle outside that null set and a point in the clear punctured disk. A compact polygonal path connects them while missing the forbidden set and zero. For example, choose an intermediate vertex in a bounded open disk. On the bounded region swept out by the two segments, each endpoint has positive distance from the closed forbidden set augmented by zero. Radial projection of that set about either endpoint is locally Lipschitz and gives a zero-length set of directions. The intermediate vertices whose first or second segment hits it form a set of planar measure zero. The resulting compact path has positive minimum squared-distance modulus over \(K\), which persists on a whole tubular neighborhood of \(K\). Apply the same tail argument and take the smaller tolerance for the two planes. In particular the source walls of a sequence of hypothetical matches cannot converge in Hausdorff distance to a compact set of zero length, even when the wavenumbers diverge.

## Why a general inner wall can block the stem

Take the inner wall to be a sufficiently close inward parallel surface of the outer wall. On either tested meridian let \(w=e^{i(\theta+i\tau)}\) for a fixed small \(\tau>0\) and let \(p(\theta)=X_e(e^{i\theta})\). Uniformly in real \(\theta\), the observer has real part \(p+O(\tau^2)\) and imaginary part \(\tau p'+O(\tau^3)\). Since \(P>0\), the real tangent \(p'\) has length bounded away from zero. For an observer \(A+iB\) the real sources where \(Q_y=0\) form the circle centered at \(A\) with radius \(|B|\) in the plane normal to \(B\). Project the local real outer normal onto that plane and normalize it. This differs from the normal by \(O(\tau^2)\) because \(p'\) is tangent. The two opposite circle points in this direction have signed distances to the outer wall equal to \(\pm\tau |p'|+O(\tau^2)\), using the smooth signed-distance function in a fixed tubular neighborhood. For a sufficiently small fixed inward offset, one point lies strictly inside the inner solid and the other outside the outer wall. Thus every point of the whole parameter circle \(|w|=e^{-\tau}\) has a characteristic circle that meets the inner boundary. Every stem from the unit circle to the puncture in that meridian is blocked. This shows explicitly why the concentration hypothesis cannot simply be dropped from this continuation argument. It gives no equality of far fields.
