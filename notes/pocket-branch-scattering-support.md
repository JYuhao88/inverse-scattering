# Separate pocket branches constrain the measured scattering support

Fix one positive wavenumber \(k\) and one unit traveling-wave incidence \(d\). Let \(D_1,D_2\) be bounded smooth sound-soft solids with connected physical exteriors \(X_i=\mathbb R^3\setminus\overline D_i\). Suppose the two full complex far fields are equal to \(A\). Set
\[
 B=\overline D_1\cap\overline D_2,\qquad
 G=\text{unbounded component of }X_1\cap X_2 .
\]
Let \(P_\alpha\) range over the bounded components of \(X_1\cap X_2\), and put \(S_{\alpha,i}=\partial P_\alpha\cap\overline D_i\). These wall sets are compact. Each is contained in \(\partial D_i\), and their union covers \(\partial P_\alpha\). Write \(K_A\) for the measured convex scattering support obtained from the exterior continuation radii \(R_A(q)\). [Measured radius and convex support](measured-inner-pocket-penetration.md)

For every assignment \(\sigma_\alpha\in\{1,2\}\), define the compact carrier
\[
             J_\sigma=B\ \cup\
                       \overline{\bigcup_\alpha S_{\alpha,\sigma_\alpha}} .
 \tag{1}
\]
The physical scattered field from the common outgoing tail has a smooth outgoing Helmholtz continuation throughout \(\mathbb R^3\setminus J_\sigma\). In particular,
\[
          K_A\subseteq\bigcap_\sigma\operatorname{conv}(J_\sigma).
 \tag{2}
\]
The bounded pockets may be infinite in number. This uses neither equality of the two physical fields in them nor a bound on their capacity.

## Choosing one physical field in each sealed component

On \(G\) the two physical totals agree by Rellich and unique continuation. On a bounded \(P_\alpha\) use the actual field \(u_{\sigma_\alpha}\). At every point of just one physical exterior, use the field of that exterior. These rules prescribe the field everywhere off \(B\), but its regularity is needed only off \(J_\sigma\).

At a point of \(X_1\cap X_2\) away from \(J_\sigma\), all nearby points are in the same open common-exterior component, so the chosen physical branch is analytic there. At a remaining point \(x\notin J_\sigma\), suppose \(x\in X_i\) but \(x\notin X_{3-i}\). Choose a small open ball \(U\) about \(x\) contained in \(X_i\) and disjoint from \(J_\sigma\). No pocket assigned \(3-i\) can meet \(U\). Indeed, from a point of such a pocket in \(U\), follow the straight segment to \(x\) up to its first exit from the pocket. An exit point in \(U\) cannot be in the common exterior, since that exterior's open components are locally constant. It therefore lies in \(S_{\alpha,3-i}\), contrary to \(U\cap J_\sigma=\varnothing\). Throughout \(U\) the construction agrees with \(u_i\), including its part in \(G\). This proves analyticity and the local equation even at wall points approached by infinitely many pockets. The scattered part is outgoing because the construction agrees with the physical totals far outside the two solids. Every such compact continuation carrier contains \(K_A\) in its convex hull, proving (2).

If equality of \(u_1,u_2\) has been proved separately on some pockets, omit those pockets from (1). In the local proof points of those components can use \(u_i\), whichever is available in the ball.

## One supporting direction at a time

For a unit \(n\), let \(h_E(n)=\sup_{x\in E}n\cdot x\) and use \(-\infty\) when \(E\) is empty. Choose on every pocket the wall set with the smaller support value. Equation (2) gives
\[
 h_{K_A}(n)\ \le\
 \max\left\{h_B(n),\,\sup_\alpha\min_{i=1,2}h_{S_{\alpha,i}}(n)\right\}.
 \tag{3}
\]
Omit already matched pockets from the supremum. The support value on the left is determined by the same far field as the radius test: \(h_{K_A}(n)=\lim_{T\to\infty}(R_A(-Tn)-T)\), since \(|Tn+x|=T+n\cdot x+O(T^{-1})\) uniformly on compact \(K_A\).

A half-space refinement allows the assignment to change within a pocket. Let \(H=\{n\cdot x>t\}\) miss \(B\). If each connected component of \(P_\alpha\cap H\) has relative boundary in \(H\) missing at least one of the two closed solids, assign it that exterior branch. The same segment argument, now inside a small ball in \(X_i\cap H\), constructs a Helmholtz continuation throughout \(H\). This agrees with the far field outside a large ball on their overlap, since that entire overlap belongs to \(G\). Gluing it there leaves a compact carrier contained in \(\{n\cdot x\le t\}\), so \(h_{K_A}(n)\le t\). This can distinguish disjoint high portions of a pocket even if the entire pocket meets both walls.

In particular, for a fixed actual experiment with the first solid, violation of (3) or of the half-space test by its measured \(A\) rules out the second solid. This is an exact-data obstruction. It is different from the [effective overlap-capacity estimate](arbitrary-pocket-capacity-gap.md), whose carrier is \(B\cup\overline{\bigcup_\alpha P_\alpha}\). The separate wall assignments do not amount to gluing the two physical original fields over their full common exterior.

The reduction of the convex carrier is strict in actual smooth sealed-pocket geometries. For example, take the [reflected quartic solids](pocket-capacity-unbounded-ratio.md)
\[
   D_\pm=\{(r^2-1)^2\mp2z<\epsilon\},\qquad 0<\epsilon<1/4.
\]
Their closed overlap lies in \(|z|\le\epsilon/2\). The wall of \(D_-\) bordering any common-exterior pocket has \(z\le0\): there \((r^2-1)^2+2z=\epsilon\) and \((r^2-1)^2-2z\ge\epsilon\). Similarly the wall of \(D_+\) bordering a pocket has \(z\ge0\). A proposed match must therefore have \(K_A\subseteq\{|z|\le\epsilon/2\}\), by choosing opposite branches for the upper and lower directions. The full effective carrier contains \(\overline B_{1/4}\), so its convex hull alone supplies no such slab. The strict slab reduction concerns the allowable geometry of the measured support. No quartic far-field evaluation enters it.

## When local analytic continuation removes a pocket

Suppose the closures of two common-exterior components share a point \(x\). If both actual physical fields admit Helmholtz extensions to a full ball about \(x\), equality on one component implies equality on the other. The extensions agree on a nonempty open subset of the first component in the ball, hence on the whole ball by unique continuation. Because the second component also meets the ball, unique continuation inside it completes the proof. Starting from \(G\), one may therefore omit from (1) every pocket linked to \(G\) by a finite chain of such witnessed contacts. If every pocket is reached, the original physical fields glue off \(B\) despite disconnected common exterior, and \(K_A\subseteq\operatorname{conv}B\). This is an extension assumption on the actual germs at the contact points; contact alone for smooth walls gives no such identity.

Individual simple connectedness, even together with analytic walls, does not ensure this contact topology. In the reflected quartic example each solid is strictly star-shaped about its own center and their union contains a full open neighborhood of the unit sphere. The pocket containing \(\overline B_{1/4}\) is separated from \(G\) by that neighborhood. The analytic-contact argument cannot pass through this separation. In particular it gives no way to discard every retained wall portion for general analytic sealed pockets. [Pairwise physical gluing where the full common exterior is connected](matched-intersection-capacity.md)

## A connected example with a remote round patch

The strict reduction can also enforce separation for an actual smooth connected pair, while neither individual convex hull gives the slab. Start with the quartics above. Their farthest axial wall points are \(q_\pm=\pm h e_3\), with \(1<h<\sqrt3\). For \(D_+\), the outermost radius is attained at \(z=r=h\) since \(F_+\) minimizes over a radius sphere there. The root \((h^2-1)^2-2h=\epsilon\) at \(h>1\) is simple and its axial derivative is positive. Thus a small singly exposed wall chart near \(q_+\) is a graph with upward exterior, and its free collar is in \(G\). The reflected statement holds near \(q_-\). The downward vertical lines from sufficiently near-axis points of the bottom chart of \(D_-\) stay outside that solid after they leave it: for the fixed horizontal coordinates and for \(z\) at or below the bottom chart, \((z^2+|x'|^2-1)^2+2z\) increases as \(z\) decreases. The corresponding upward property holds at \(q_+\).

Use three disjoint smooth embedded arcs based on singly exposed wall points and otherwise contained in \(G\). The first starts at \(q_+\), travels up to height \(3\), out to \(x_1=3\), down to height \(-5\), and back along that level to \(x_+=-5e_3\), all in \(x_2=0\). The second is its central reflection, based at \(q_-\) and ending at \(x_-=5e_3\). For the third, start on the bottom chart of \(D_-\) with \(x_1=0,\ x_2=\tau>0\) small. Go down to height \(-4\), out to \(x_2=2\), down to height \(-51/10\), and back to the axis at \(c_+=-(51/10)e_3\). Smooth the corners away from the initial wall segments and endpoints. The paths are disjoint before and after sufficiently small rounding. All segments outside the initial outward collars are beyond \(B_{\sqrt3}\), apart from initial axial or near-axial outward pieces that stay free by the preceding graph calculation. Along these paths there is positive clearance from the original opposite solid and from the closure of every pocket collectively. Indeed the compact arcs lie in \(G\) except at singly exposed bases, whose exterior collars likewise meet only \(G\).

First replace a tiny patch at \(q_+\) by an exact patch of the sphere of radius \(1/10\) centered at \(q_+-(1/10)e_3\). This is realized by a smooth diffeomorphism supported near \(q_+\). In graph coordinates, if \(f(x')\) is the original wall and \(g(x')\) the round graph tangent there, move \(z\) by \(\chi(x',z)(g(x')-f(x'))\) with a smooth cutoff equal to one on a smaller chart. The difference of the graphs is \(O(|x'|^2)\), so the \(z\) derivative of the vertical map is positive for a sufficiently small support. Outside that support it is the identity.

Next use an ambient flow along each arc \(\gamma\). A moving vector field
\[
                  V_t(x)=\chi_0((x-\gamma(t))/\delta)\,\gamma'(t)
\]
with \(\chi_0=1\) near zero and compact support translates a sufficiently small ball about the arc's base exactly to a ball about its endpoint. Its support stays in an arbitrarily thin neighborhood of the arc. Take all three supports disjoint and missing the opposite solid and the entire closed effective carrier. Thus the composition, including the first local graph change, is one global diffeomorphism of the pair, fixed near the original overlap and all closed pockets. It creates three thin protrusions and preserves the connectedness and smoothness of the individual solids and physical exteriors. It preserves the original bounded common-exterior components, since these are fixed and connected components of the common exterior are mapped bijectively. The branch carrier and slab bound therefore persist unchanged. The new individual convex hulls both contain \([-e_3,e_3]\), because the unchanged original \(e_3\) or \(-e_3\) and the appropriate transported axial wall point belong to each solid's closure.

The first transported wall patch is on the sphere of radius \(1/10\) about \(c_+\), with its outward free collar in the deformed common unbounded exterior. The third flow places some interior material of the *other* solid inside this formal sphere: an interior point sufficiently close to the third base is translated to a point as close to \(c_+\) as desired. This same connected solid has points far outside the formal sphere, so it also meets the formal sphere itself. Consequently the other physical exterior alone does not supply a continuation through that sphere or a free half-space containing it.

Suppose now the two deformed solids match. The branch bound \(K_A\subseteq\{|z|\le\epsilon/2\}\) supplies one analytic total field throughout the lower half-space \(z<-\epsilon/2\), with its usual traveling incident and outgoing scattered tail. It vanishes on the transported round wall patch by agreement in the adjacent free common exterior. Its trace on the entire formal sphere is analytic, so it vanishes on that sphere. The field inside the sphere is then either zero or a regular Dirichlet eigenfunction of a ball. Such an eigenfunction is a finite sum of regular spherical Bessel modes, by angular separation and the centrifugal bound, and extends to an entire field decaying along real rays. Unique continuation in the lower half-space identifies the total with that decaying extension, including the zero case. A traveling plane wave plus an outgoing correction cannot decay along a ray going down to infinity. This contradiction excludes equality at every \(k>0\) and every unit incidence for this connected pair.

The remote patch argument uses the branch-supplied free continuation across material of the other solid. If a proposed remote round patch instead lay on a full sphere and interior already free of the other solid, the same regular-ball argument could start directly from that physical field and would not require the branch theorem.

Native Danus review accepted the branch construction, the half-space refinement, the local analytic contact criterion, and the connected round-patch example. [Signed fact and verification receipt](../experiments/danus/signed-runs/pocket-branch-scattering-support/receipt.json)
