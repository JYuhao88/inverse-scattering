# A real equatorial singularity from a positive simple Schwarz fold

Let the reference be a bounded smooth sound-soft body of revolution with connected exterior and equatorial mirror \(z=0\). Let \(E>0\) be its outermost equatorial wall radius. Suppose its regular analytic meridian germ there is the germ of the branch
\[
 z=-ih,\qquad \rho=F(h)>0,\qquad (x,y)=(F(h)-h,F(h)+h),\qquad h\ge0.
\]
Use \(x,y\) as independent complex coordinates, with \(z=i(x-y)/2\) and \(\rho=(x+y)/2\). Assume \(F\) is real analytic along this branch, \(y\) is increasing, and \(x\) decreases with nonzero derivative to a unique nondegenerate minimum \(\alpha>0\), then increases with nonzero derivative to \(+\infty\). The short analytic continuation past the real equator is noncharacteristic and has \(x>E\). This holds, in particular, when \(F\) is even near \(h=0\). The [polynomial folded meridians](folded-polynomial-meridian.md#the-two-branches) satisfy these hypotheses.

For a positive frequency, illuminate the reference by the axial standing wave \(\cos(kz)\). Its equatorial total field, initially known outside the reference, has a real radial analytic continuation from large radius to every \(r>\alpha\). It has a nonremovable half-integer Puiseux term at \(r=\alpha\). Consequently, for the original axial **traveling** plane wave, its full complex far field cannot match that of any bounded smooth sound-soft comparison obstacle with connected exterior whose closed equatorial section has all radii at most \(\alpha\). The comparison can lack all symmetries, and equality of its outermost equatorial radius with \(\alpha\) is allowed. An empty equatorial section also meets the condition. More generally, each azimuthal radial ray must meet the closed comparison solid at a radius strictly greater than \(\alpha\).

## A nonzero odd coefficient at the single fold

The physical total field \(U\) for cosine incidence is even in \(z\), by uniqueness and the reference mirror. After the nonvanishing radial gauge \(v=\sqrt{(x+y)/2}\,U\) it satisfies
\[
 v_{xy}=Q(x,y)v,\qquad Q(x,y)=-k^2/4-\frac1{4(x+y)^2}.
\]
The actual physical outgoing layer gives a holomorphic branch around the real quadrant \(x,y>E\), agreeing on overlaps by the principal square root. It is symmetric under exchanging \(x,y\), because that exchange reverses \(z\) and preserves \(\rho\). The symmetry holds first on a physical exterior patch and then throughout the quadrant's continuation. [Principal layer from equatorial clearance](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

Use the signed analytic fold parameter \(p=\operatorname{sgn}(h-h_*)\sqrt{x(h)-\alpha}\), where \(h_*\) is the minimum point. Then \(x=\alpha+p^2\), and the complex wall is \(y=S(p)\), holomorphic in a neighborhood of the finite \(p\)-interval between the two passages through an incoming seed value \(x_e>E\). Indeed near the minimum one takes the analytic square root of the nonvanishing factor in \(x(h)-\alpha\). The strict derivative hypotheses give analytic inverses away from the minimum, and the branch extends a short way before the equator. Choose \(x_e\) close enough to \(E\) that the incoming wall value at \(p=-\sqrt{x_e-\alpha}\) lies in the local Dirichlet extension at the equator. This supplies the short lower part of the characteristic seed. The rest, at larger \(y\), is supplied by the principal physical layer. The two agree on a neighborhood of real exterior data near the equator.

The lifted equation is
\[
 (W_1)_{py}=2p\,Q(\alpha+p^2,y)W_1 .
\]
On thin complex rectangles containing the real finite \(p\)-interval and increasing finite height intervals, solve by the curved-wall Goursat formula with zero data on \(y=S(p)\) and the above data on the incoming seed line. All rectangles can stay away from \(x+y=0\): \(\alpha>0\) and the real wall ordinates on this compact segment are positive. The solutions agree under enlargement by uniqueness. On an open neighborhood of the incoming seed near the equator they match the actual field by the same two data, and they agree with the principal layer on the connected exterior overlap near the incoming seed at larger heights. [Goursat construction and uniqueness](thick-lemniscate-goursat.md#a-goursat-continuation-with-data-on-a-curved-wall)

The solution \(W_1\) cannot be even in \(p\) near the fold. If it were, its parity identity would propagate to a symmetric neighborhood of the full finite \(p\)-interval and to all the heights in the construction. In particular it would identify the germ near the outgoing passage through \(x=x_e\) with the principal-layer germ near the incoming passage. This is equality on neighborhoods, because parity changes \(p\) in an open neighborhood of the incoming seed to an open neighborhood of the outgoing seed. Along the outgoing wall, the continued zero trace would then stay in the principal layer all the way to infinity.

This is impossible for the physical standing incident field. On the outgoing tail \(x=F-h\to+\infty\), uniformly for every compact wall source the complex squared distance satisfies
\[
 \operatorname{Re}(q_{\rm src})
    = F^2-h^2+O(F+1)\asymp F x,\qquad
 |\operatorname{Im}(q_{\rm src})|=O(h).
\]
The principal square root has modulus bounded below by a constant times \(\sqrt{Fx}\), and its imaginary part is \(O(h/\sqrt{Fx})=o(h)\). Thus the physical scattered layer grows at most subexponentially in \(h\). On this wall the prescribed incident field is \(\cosh(kh)\), which grows exponentially. Gauging by \(\sqrt{\rho}\) multiplies the two fields by the same factor. [Physical source-distance calculation for a returning wall](folded-polynomial-meridian.md#contradiction-on-the-returning-tail)

Let \(j\) be the first odd index whose Taylor coefficient in \(W_1(p,y)\) at \(p=0\) is not identically zero as a function of \(y\). It exists by the preceding argument. The coefficient \(2p\,Q(\alpha+p^2,y)\) is odd in \(p\). Equating the coefficient of \(p^{j-1}\) in the PDE shows that the derivative in \(y\) of the \(p^j\) coefficient depends only on strictly lower odd coefficients, all zero. Thus this coefficient is a nonzero constant \(c\), independent of \(y\) on the connected height interval. Uniqueness on overlaps makes it the same constant throughout the compatible finite-height enlargements. [Odd-coefficient recurrence](characteristic-fold-jets.md#what-a-finite-ramified-cover-preserves)

## Passing to the diagonal

Choose a height \(Y>E\) in the high overlap, above the finite wall segment used in the preceding construction, and put \(p_0=-\sqrt{Y-\alpha}\). At such heights one can extend \(W_1(p,y)\) in the incoming direction from the short seed interval down to \(p=p_0\) using the principal layer \(v(\alpha+p^2,y)\). In that part \(x>E\), and the two definitions agree as holomorphic germs on the overlap. Compactness gives a thin neighborhood of the entire real \(p\)-interval from \(p_0\) through \(0\), at heights close to \(Y\). Define the analytic edge function \(B(p)=W_1(p,Y)\) there.

Now let \(x=\alpha+p^2,\ y=\alpha+q^2\) and use the ordinary two-characteristic rectangular Goursat problem
\[
 W_{pq}=4pq\,Q(\alpha+p^2,\alpha+q^2)W,\qquad
 W(p,p_0)=B(p),\qquad W(p_0,q)=B(q).
\]
The two data agree at the corner. Use a symmetric product in the sense that both coordinates use the same thin complex rectangle containing \([p_0,0]\) and extending slightly beyond \(0\). The coefficient is holomorphic there because \(x+y\ge2\alpha\) on the real square. Straight segment integration and the Volterra series give a unique holomorphic solution, symmetric in \(p,q\).

For \(q\) near \(p_0\), this solution agrees with \(W_1(p,\alpha+q^2)\). The latter has the prescribed data on \(q=p_0\). On the other edge near the corner it equals the principal layer at \(x=Y\), and symmetry of the principal layer identifies those data with \(B(q)=v(\alpha+q^2,Y)\). Uniqueness with the two edges, followed by identity on the connected overlap, gives equality for \(q\) near \(p_0\) up to a neighborhood of \(p=0\). In particular the coefficients of \(p^n\), for odd \(n<j\), vanish there, and the coefficient of \(p^j\) is \(c\). These identities extend as holomorphic identities in \(q\) to \(q=0\). By symmetry the corresponding statements hold with \(p,q\) exchanged.

It follows that the diagonal \(W(p,p)\) has no odd degree below \(j\). Its coefficient at odd degree \(j\) equals \(2c\), since the only monomials of that total degree with an odd exponent are then \(p^jq^0\) and \(p^0q^j\). Thus the two singular contributions add for the even standing field.

On the physical diagonal \(x=y=r\) one has \(z=0,\ \rho=r\). Near \(r=Y\) and out beyond \(Y\) the incoming diagonal uses the principal layer, as can be seen by agreement at the corner with a neighborhood of the high exterior quadrant. Following \(p=q=-\sqrt{r-\alpha}\) continues the gauged field analytically for each \(r>\alpha\). The gauge \(\sqrt r\) is nonzero and analytic near \(r=\alpha\). Consequently the ungauged diagonal has a nonzero term of order \((r-\alpha)^{j/2}\), following its even, analytically integral powers. Its derivative of order \((j+1)/2\) is unbounded as \(r\downarrow\alpha\). This proves the claimed real singularity. [Lean diagonal coefficient and right-sided smoothness obstruction](../InverseScattering/FoldDiagonalJet.lean)

## Excluding a comparison that reaches no farther than the singular circle

Suppose the full complex far fields for the axial traveling wave agree. On a far real exterior neighborhood the total fields then agree by Rellich. Average the comparison field over rotations about the reference axis and over the equatorial reflection where all these observation points belong to its exterior. On the far exterior this average equals the reference cosine total field. This follows from reflection symmetry of the reference, rotation invariance of its axial incidence, and linearity. The comparison average is used only where all sampled points are exterior.

For every \(r>\alpha\), all points of the equatorial circle of radius \(r\) lie in the open comparison exterior by the equatorial hypothesis. Compactness of that circle gives a common exterior neighborhood on which the rotation and reflection average is analytic and solves Helmholtz. On \(z=0\) its radial trace is analytic for the whole connected interval \(r>\alpha\). The far-field equality and the identity theorem in that real variable identify it with the reference diagonal continuation throughout this interval. This step requires no assertion that the two physical exterior fields agree inside the reference.

As \(r\downarrow\alpha\) those circles approach a compact subset of the closed comparison exterior, which can include points on its wall. Smooth Dirichlet boundary regularity bounds every fixed order of spatial derivatives of the physical comparison field uniformly on the sampled exterior side there. Radial derivatives of the average are averages of those derivatives in real transverse directions, so they remain bounded as well. This contradicts the unbounded derivative of order \((j+1)/2\) at the reference singularity.

The same reasoning works on a single clear radial ray. On the real equator the reference traveling total value equals its cosine total value by mirror symmetry, at every azimuth. If one azimuth has no closed comparison-solid points at radii greater than \(\alpha\), the actual traveling comparison value along that ray is analytic for all \(r>\alpha\), is equal to the reference scalar at large \(r\), and has bounded one-sided derivatives at \(\alpha\). This contradicts the same half-power. Thus every azimuth has an obstructing equatorial point beyond \(\alpha\). In particular the planar convex hull of the closed equatorial section must contain the closed disk of radius \(\alpha\) in its planar interior. In each direction its support exceeds \(\alpha\) by the ray test; compactness and continuity of the support function give a strictly positive minimum excess. For a convex comparison intersecting the plane in its three-dimensional interior this puts the disk inside the open solid itself. The argument does not require an unmeasured incidence or the comparison's mirror symmetry.

## A finite inverse fiber within the returning-fold class

Fix \(k>0\), the coordinates and the full even standing-wave far-field datum. In the class above with compact connected globally analytic walls, there are only finitely many reference candidates giving that datum. This does not require an ordering of their real walls. Equal data for the axial traveling wave also imply equal even data in this reference class, by averaging the incident direction with its equatorial reflection. The equatorial radial trace of the traveling total field already equals the even trace there, so it also determines the fold position in the argument below.

First, the datum fixes \(\alpha\). If two candidates had different values, their real radial continuations would agree for \(r\) larger than both by equality near infinity and the one-variable identity theorem. At the larger fold radius one would have a half-integer singularity while the other would have an analytic extension through the point.

With this common \(\alpha\), take a sufficiently high exterior seed \(Y\) for each of the two characteristic edges in the preceding construction. The double-cover solutions at different choices of \(Y\) agree on the overlaps. In fact each agrees with the same principal layer on the part of its product where both incoming coordinates have \(x,y>E\): it agrees near its seed corner, and identity extends this to the connected real rectangle of such coordinates and its thin complex neighborhoods. So two different seed rectangles have a common open piece on which they agree, and then agree throughout their overlap near the negative real square. If comparing two different candidates, take the seeds above both equatorial radii, and use the same even exterior field there. The two variables on the cover always have the same incoming signs. This constructs a datum-dependent analytic function
\[
 K(q)=W(0,q),\qquad -\infty<q\le0,
\]
holomorphic locally along that half-line and across \(q=0\). For sufficiently negative \(q\), the single-cover gluing, with seed height allowed to vary, gives \(K(q)=W_1(0,\alpha+q^2)\).

The function \(K\) has no zeros sufficiently far down the negative half-line. To see this, subtract the gauged cosine incident term from \(W_1\) and retain the fixed compact incoming segment \(p\in[p_e,0]\), where \(p_e<0\) is the short incoming seed with \(x_e=\alpha+p_e^2>E\). On \(p=p_e\) the gauged physical scattered layer is \(O(e^{C\sqrt y})\). Indeed at fixed \(x_e\) its source distance squared is affine in \(y\), with leading coefficient \(x_e-b\cos\varphi+i z_b\) for a real source of cylindrical radius \(b\), axial height \(z_b\) and relative azimuth \(\varphi\). This coefficient is uniformly separated from zero by compactness and \(b\le E\) when \(z_b=0\). The positive square-root factor of the gauge then cancels the order \(y^{-1/2}\) kernel denominator. [Characteristic seed estimates](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

Restart the scattered-field equation at one fixed horizontal height \(Y_1\) above the wall on this compact segment. The bottom data are bounded and the coefficient \(2pQ(\alpha+p^2,y)\) is bounded for \(y\ge Y_1\). For the horizontal and vertical characteristic data, the ordinary rectangular integral equation bounds the \(j\)-th iterate up to a height \(y\) by the supremum of the inhomogeneous term up to that height times
\[
 \frac{(B|p_e|(y-Y_1))^j}{(j!)^2}.
\]
Both variables are ordered, giving the two factorials. Summation costs at most \(\exp(2\sqrt{B|p_e|(y-Y_1)})\), so the scattered part at \(p=0\) is \(O(e^{C'\sqrt y})\). The gauged incident part there is
\[
 \sqrt{(\alpha+y)/2}\cosh(k(y-\alpha)/2)
          \sim \frac{e^{-k\alpha/2}}{2\sqrt2}\sqrt y\,e^{ky/2},
\]
which dominates. In particular \(K(q)\ne0\) for all sufficiently negative \(q\). Its remaining real zeros form a discrete set in a compact interval, with no accumulation at \(q=0\) because \(K\) is analytic across that point. There are thus only finitely many of them. [Rectangular Volterra estimate](../InverseScattering/SchwarzVolterraBound.lean)

For every candidate, let \(b=y(h_*)>\alpha\) be its fold height. Its wall trace is zero at \(W_1(0,b)\). This gives a zero of \(K\) at \(q_b=-\sqrt{b-\alpha}\): the double and single covers agree at enough height, and the identity continues along the negative \(q\)-axis to \(q_b\), where both are defined. Thus the finite list of negative real zeros bounds the possible fold heights.

There is at most one candidate for a given \(b\) on this list. Using \(q\) as an analytic function of \(y\) near \(b\) gives the same lifted field \(W_1(p,y)\) for two such candidates near \((0,b)\), with equation \((W_1)_{py}=2pQW_1\). Both lifted walls are analytic zero graphs \(y=S_j(p)\) with finite positive slopes. Indeed \(y'(h_*)=2\) and \(p'(h_*)=\sqrt{x''(h_*)/2}>0\). The field germ is nonzero by continuation from the physical data. Its first homogeneous term satisfies the constant mixed equation. Two different positive slopes cannot both be zero lines of a pure-power term, since their ratio would have to be a nontrivial root of unity. If their slopes agree but the germs differ, division by each distinct wall graph forces the square of the common tangent form into the leading polynomial. That form is noncharacteristic for the mixed principal operator, so the square divisibility is impossible. [Characteristic angles and tangent jets](complex-wall-intersections.md#the-local-obstruction) · [Double-factor obstruction](nodal-gap-residue.md#the-residues-at-a-matched-pair-of-walls)

The lifted wall germs therefore coincide. The coordinate \(h=(S(p)-\alpha-p^2)/2\) has nonzero derivative at the fold, so the candidates have the same \(F(h)\) near the same \(h_*=(b-\alpha)/2\). Their real-analytic parametrizations give equality back to the real equatorial germ. On compact connected globally analytic walls, a common germ extends to equality of the walls, and their bounded interiors coincide. Consequently the number of global candidates is at most the number of negative real zeros of \(K\). This is a finite-fiber result within the specified returning class. It does not assert that the candidate count must equal one.

For one **traveling** axial wave, the [same-sheet energy comparison](characteristic-fold-tail.md) gives injectivity in the single-return algebraic class even when candidate heights differ. Its growing incident exponential uses the traveling-wave data on the imaginary meridian.
