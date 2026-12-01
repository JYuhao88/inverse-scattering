# A polar characteristic fold distinguishes all Laurent dilations

Take the real-analytic wall of revolution with signed meridian
\[
 L(w)=Aw+B/w+Cw^3,\qquad M(w)=L(1/w),\qquad |w|=1,
 \quad A>B>0,\quad 0<3C<A-B .
\]
The Cartesian meridian coordinates are \(z=(L+M)/2,\ \rho=(L-M)/(2i)\). Its upper polar height is \(a=A+B+C\). The quantity
\[
 H_*=\min_{s\ge1}M(s)
     =A/s_*+Bs_*+C/s_*^3,\qquad
 s_*^2=\frac{A+\sqrt{A^2+12BC}}{2B},
\]
is determined by one full complex plane-wave far field at each fixed \(k>0\), for every incident direction. In particular distinct positive centered dilations of the same profile have different data at all frequencies, even when a fixed physical meridian carrier [blocks both escaping endpoints](laurent-meridian-width.md#one-thick-shell-example-and-one-obstruction-to-universal-accessibility). The invariant also distinguishes different dilations and axial translations of a fixed profile. The continuation below uses the physical field and a zero wall condition; it does not require the physical Green representation to stay valid all along the folded wall.

## From the real pole to a characteristic seed

Average the physical total field over rotations about the axis. The scattered correction still radiates, its axial values stay fixed, and the averaged incident field is \(e^{ikd_z z}J_0(k|d_\perp|\rho)\). Equal original far fields give equal averaged total fields in the common far exterior. The physical analytic boundary allows the averaged total field to continue across the real polar tip. [Analytic boundary regularity and the axial carrier](analytic-axial-carrier-collar.md)

Write \(x=M\), \(y=L\). Let \(K\) be the filled signed meridian in the plane of the axial source coordinate. The axial germ \(H(Z)=e^{-ikZ}u^{\rm sc}(0,Z)\) is single-valued off \(K\): for each physical source the axial squared distance is \((Z-z_s-i\rho_s)(Z-z_s+i\rho_s)\), and its root is normalized by \(r\sim Z\) at infinity with cut on the vertical segment in \(K\). The normalized Green layer gives \(H=O(1/Z)\) uniformly at complex infinity, since \(r-Z=-z_s+O(1/Z)\) uniformly over the compact source.

Only the upper polar cap needs to be removed. The physical analytic continuation through the pole gives a holomorphic axial germ in a small disk centered at \(a\). In this disk the near-pole wall is \(\operatorname{Re}Z=b(\operatorname{Im}Z)\) for an even real-analytic function \(b\le a\), and \(K\) lies to its left. The part of the disk outside \(K\) is connected: every point there joins the right half of the disk by a horizontal segment. Thus the polar and original exterior germs agree throughout their overlap by the identity theorem, starting from the real segment to the right of \(a\). Since the pole uniquely maximizes \(\operatorname{Re}Z\) in \(K\), for small \(\delta>0\) the disk contains all of \(K\cap\{\operatorname{Re}Z>a-\delta\}\). The glued axial germ therefore has the compact carrier \(K\cap\{\operatorname{Re}Z\le a-\delta\}\). This argument uses only polar analyticity, a local instance of the [analytic carrier collar](analytic-axial-carrier-collar.md#local-meridian-deformation).

Choose a positively oriented rectangle \(\partial N\) enclosing this carrier with \(\sup_{\partial N}\operatorname{Re}\zeta<a\). The Cauchy representation, with the large outer contour vanishing by \(H=O(1/Z)\), gives one canonical scalar germ on the product half-planes
\[
 \operatorname{Re}x,\ \operatorname{Re}y>\sup_{\partial N}\operatorname{Re}\zeta .
\]
Indeed for each contour point \(\zeta\) use
\[
 r_\zeta=\sqrt{x-\zeta}\,\sqrt{y-\zeta}
\]
with the two principal roots in the right half-plane, and integrate \(H(\zeta)e^{ik\zeta}e^{ik r_\zeta}/(2\pi i r_\zeta)\). At \(x=y=Z>a\) this root equals \(Z-\zeta\). The axial Cauchy formula recovers the physical axial germ, and the regular axisymmetric Helmholtz Taylor recurrence identifies the scalar contour field near that real axis. The expression is symmetric in \(x,y\), so its holomorphic Taylor expansion descends to \((\rho^2,z)\) around the diagonal. In particular it agrees with the genuine boundary-analytic Helmholtz germ at the upper pole, by agreement in real exterior neighborhoods approaching that pole. [Axis Cauchy representation and recurrence](axial-singularity-carrier.md#a-contour-representation-adapted-to-the-path)

Now follow the analytic meridian parameter \(w=s>1\) a short distance from \(1\). Take \(s_1\in(1,s_*)\) close enough to \(1\) that \(x_1=M(s_1)>\sup_{\partial N}\operatorname{Re}\zeta\), and put \(y_1=L(s_1)\). The contour field plus the incident wave vanishes on the local complexified wall germ there by continuation from a real unit-circle arc. Moreover it supplies the actual characteristic data at \(x=x_1\) for every \(y\ge y_1\). This is where the analytic carrier erosion matters: \(x_1<a\) lies inside the physical projected axial interval.

## Goursat continuation and the nontrivial fold

For \(s>1\), \(y-x=(A-B)(s-s^{-1})+C(s^3-s^{-3})>0\). Also \(L'=A-B/s^2+3Cs^2>0\). Since \(M'(1)=B-A-3C<0\), \(M'(s)\to B>0\), and \(M''=2A/s^3+12C/s^5>0\), the coordinate \(x=M(s)\) has exactly one nondegenerate minimum. Use the analytic increasing parameter
\[
 p=\operatorname{sgn}(s-s_*)\sqrt{M(s)-H_*},\qquad
 x(p)=H_*+p^2,\qquad y=S(p)=L(s(p)).
\]
Write \(p_1=p(s_1)<0\). Fix any sufficiently large positive \(p_2>|p_1|\). On \([p_1,p_2]\), \(S\) increases and \(S(p)>x(p)\).

If \(U\) is the scalar averaged total field, gauge it by \(V=\sqrt{y-x}\,U\) on this real wedge and nearby complex neighborhoods. Since \(\rho=(y-x)/(2i)\), the ordinary Helmholtz gauge \(V\propto\sqrt\rho\,U\) turns the positive-frequency equation into
\[
 V_{xy}=Q(x,y)V,\qquad Q(x,y)=-\frac{k^2}{4}+\frac{1}{4(y-x)^2}.
\]
In particular the singular diagonal is \(y=x\), below the starting seed and below every wall point used here. Set \(W(p,y)=V(x(p),y)\) on the lifted determination. Its equation is \(W_{py}=2p Q(x(p),y)W\), with wall data \(W(p,S(p))=0\).

Here is a common domain for the continuation. Fix any finite \(Y>S(p_2)\). Partition \([p_1,p_2]\) into consecutive short intervals \([p_j,p_{j+1}]\) so
\[
 x(t)<S(p_j)-\tfrac12\min_{[p_1,p_2]}(S-x)
 \qquad(t\in[p_j,p_{j+1}]).
\]
Each rectangle \([p_j,p_{j+1}]\times[S(p_j),Y]\) admits a thin complex enlargement avoiding the diagonal. Choose the two neighborhoods convex in their respective coordinates, shrinking the first so that its image under \(S\) stays in the second. At \(p_j\) take the known vertical seed \(\phi_j(y)\), from the canonical contour for \(j=1\), and from the preceding step thereafter. It vanishes at the joint wall point. Use
\[
 W(p,y)=\phi_j(y)-\phi_j(S(p))
  +\int_{p_j}^p\int_{S(p)}^y 2t Q(x(t),l)\,W(t,l)\,dl\,dt .
\]
All segments stay in the enlarged product. The \(n\)-th Picard iterate of the integral operator is bounded by \(C_Y^n|p-p_j|^n/n!\), because its \(p\)-integrations are nested along segments from the same base point and all vertical integration lengths are bounded for this \(Y\). This gives a unique holomorphic solution. It has the stated wall and seed values and the differentiated equation. Monotonicity of \(S\) ensures the next vertical edge lies in its domain all the way from the new wall point to \(Y\). Two neighboring solutions coincide near the wall point on that edge by the same local Volterra uniqueness, then throughout their connected product overlap by analytic identity. Shrink the horizontal neighborhoods so that only adjacent rectangles overlap. The first solution and the physical canonical germ likewise coincide near \((p_1,S(p_1))\) by local uniqueness. This equality extends up the vertical edge through a common open product with \(x(p)\) to the right of \(\partial N\) and \(\operatorname{Re}(y-x(p))>0\), on which both gauges are positive for real \(y>x(p)\). The continuation thus starts from the same canonical germ at height \(Y\) for every finite \(Y>S(p_2)\). No estimate uniform as \(Y\to\infty\) is needed. [Curved-wall Volterra construction](returning-schwarz-branches.md#continuing-the-actual-field-on-a-two-sheeted-cover)

Suppose the incoming slice at any sufficiently large such \(Y\) were holomorphic in \(x\) through \(H_*\). Its composition with \(H_*+p^2\) equals \(W(p,Y)\) for negative real \(p\) near zero and thus on a complex disk by the identity theorem. This makes \(W(p,Y)\) even. To compare the full germs, put \(D(p,y)=W(p,y)-W(-p,y)\) on a small product of disks around \((0,Y)\). Then \(D(p,Y)=D(0,y)=0\) and \(D_{py}=2pQ(H_*+p^2,y)D\). Indeed the change of sign of the \(p\) derivative cancels that of the prefactor \(2p\). Integrating from these two zero edges gives a homogeneous Volterra equation, whose unique solution is zero by the same ordered-factorial estimate. Thus the two sheets agree as germs near \((0,Y)\), even if \(Y\) was the only assumed regular slice.

Continue that equality in the high horizontal strip to opposite parameters \(p=\pm p_0\), where \(0<p_0<|p_1|\) is chosen close enough to \(|p_1|\) that the incoming germ there is canonical and \(x(p_0)>\sup_{\partial N}\operatorname{Re}\zeta\). The high strip is available on the entire common interval of both signs by the compact rectangles. The returning germ then also equals the canonical one near \((p_0,Y)\). At fixed positive \(p\) near \(p_0\), continue down the vertical segment to \(y=S(p)\), where both determinations are regular. The lifted one vanishes there, so the canonical contour field plus the incident wave has a zero germ on the returning wall.

Beyond this point both \(x,y\) strictly increase, and the contour half-plane domain persists. Consequently the returning trace would remain zero for every subsequent real \(w=s\). For the tail, the branch can be fixed on the *whole exterior of a sufficiently large parameter circle* by
\[
 r_\zeta(w)=w^2\sqrt{(L(w)-\zeta)/w^3}\sqrt{(M(w)-\zeta)/w},
\]
where the factors under the principal roots converge uniformly over the contour to \(C>0\) and \(B>0\), respectively. On the large positive real ray this formula is exactly the initial product of principal roots, since multiplying their arguments by positive reals preserves their determination. Thus the tail integral gives a single-valued analytic continuation of the same zero trace to the full exterior annulus. In particular \(|r_\zeta|\asymp|w|^2\) uniformly over the contour, and the outgoing correction has growth \(O(|w|^{-2}e^{C_k|w|^2})\). For axial incidence choose a terminal ray with \(\arg w=-\operatorname{sgn}(d_z)\pi/6\); the axial incident wave grows exponentially in \(|w|^3\). For a nonaxial direction stay on the positive real ray, where \(z\) is real and \(\rho\) is imaginary of order \(w^3\); the positive integral for \(J_0\) of an imaginary argument gives exponential growth in \(w^3\). Neither can be canceled by the outgoing correction. [Exact Laurent tail estimates](laurent-meridian-width.md#the-physical-wall-and-one-clear-path)

The assumed regular slice is therefore impossible. For each sufficiently high finite \(Y\), start at a canonical point \(x_0\) with \(a<x_0<Y\). On decreasing \(x\), the canonical field first joins the incoming lifted determination near \(x_1\) and is analytic at every \(x>H_*\) along this segment. Its first nonremovable point is \(H_*\). This is a statement about a single analytic continuation of the measured physical germ, not merely about the location of a singular coordinate in the wall parametrization.

## Fixed-frequency comparison and scaling

Two putatively matching walls have equal axial germs on the far real ray by Rellich. Their respective canonical contour fields agree near a far diagonal point by the regular axisymmetric Helmholtz recurrence. The intersection of their product half-planes is itself a connected product half-plane. The analytic identity extends throughout it, so no connectedness of a complement of two carriers is required. Choose one finite \(Y\) large enough for both folded constructions and a starting point \(a_{\max}<x_0<Y\) in this intersection. The two gauges agree there by their common positive real choice. If their \(H_*\) values differed, their fixed-\(Y\) slices would coincide by analytic continuation above the larger fold value. The slice with the lower fold would then continue the other one holomorphically across the larger fold, a contradiction.

A centered dilation multiplies \(A,B,C\), hence \(H_*\), by its scale. If the centers also translate along the axis, the upper fold coordinate is \(z_0+H_*\). Reflecting both obstacles and the same incident direction across the zero plane applies the upper argument to their lower ends, with fold coordinate \(-z_0+H_*\). The two coordinates determine both the scale and the axial shift for copies of a fixed profile. No nesting assumption is needed for that comparison, since both initial germs come from the common far exterior. In a strictly nested pair the conclusion therefore rules out the prescribed physical outer Neumann trace at all shell multiplicities.

For \((A,B,C)=(2,1,1/100)\), this distinguishes the reference from its \(49/50\) dilation, whose filled projected carrier has the two blocking circles in the [Laurent width example](laurent-meridian-width.md#one-thick-shell-example-and-one-obstruction-to-universal-accessibility). Here the lifted Goursat continuation across the fold replaces a path that would have to avoid the entire fixed carrier.

This argument uses a positive polar-coordinate fold of the specific Laurent wall. For the height quartic \(\rho^2=1-z^2-z^4\), the corresponding real polar branch has \(x=z-\sqrt{z^2+z^4-1}\) strictly decreasing beyond its pole. This fold test by itself gives no conclusion for that full dilation family.
