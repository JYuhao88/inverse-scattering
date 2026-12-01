# A third-order compatibility test at an orthogonal crossing rim

Two real-analytic walls can meet orthogonally and still fail to be simultaneous Dirichlet walls of any nonzero local Helmholtz field. This excludes the explicit translated pair
\[
   A=\operatorname{diag}(2,3/2,4/3),\qquad
   B=\operatorname{diag}(2,3,4),\qquad w=(1,0,0)
\]
in the notation \(D_A=\{(X-w)^TA(X-w)<1\}\), \(D_B=\{X^TBX<1\}\). In particular they have different full complex far fields at every common real \(k>0\) and for every plane-wave direction. Their normal dot product vanishes identically along the real rim, so the intersection-angle condition alone does not distinguish them. [Orthogonal example and exposed convex crossings](translated-ellipsoid-crossings.md#an-exact-crossing-example-and-an-orthogonal-example)

## Normal-plane coordinates and the first resonant order

Let \(\gamma(s)\) be a real-analytic rim parametrized by arclength, with tangent \(T\). Assume that the two analytic walls are orthogonal along the rim. Denote their consistently chosen normal directions by \(e_y,e_x\), respectively, and put \(\tau=\langle e_x',e_y\rangle\). Let \(\kappa_x,\kappa_y\) be the components of \(T'\) in this frame. In the normal-plane coordinates \(X=\gamma(s)+x e_x(s)+y e_y(s)\), the cross-sectional graphs of the first and second walls have expansions
\[
 y=a_1(s)x^2+b_1(s)x^3+O(x^4),\qquad
 x=a_2(s)y^2+b_2(s)y^3+O(y^4).
 \tag{1}
\]
Set \(q=1-\kappa_x x-\kappa_y y\), \(\mathscr L=-y\partial_x+x\partial_y\) and \(D=\partial_s-\tau\mathscr L\). The frame identities
\(e_x'=-\kappa_x T+\tau e_y\), \(e_y'=-\kappa_y T-\tau e_x\) give
\(\partial_s X=qT+\tau(-y e_x+x e_y)\). The Euclidean volume density is \(q\) after shrinking to \(q>0\). The squared gradient there is \(|\partial_x u|^2+|\partial_y u|^2+q^{-2}|Du|^2\). Since \(D\) is divergence-free in the coordinate Lebesgue measure, the exact Laplacian is
\[
 \Delta u=q^{-1}\big[\partial_x(q\partial_xu)+\partial_y(q\partial_yu)+D(q^{-1}Du)\big].
 \tag{2}
\]
Conjugating by \(v=q^{1/2}u\) turns the first two terms of (2) into \(\partial_x^2+\partial_y^2+|\nabla_{x,y}q|^2/(4q^2)\) acting on \(v\). The tangential part has transverse order zero in the following sense. If \(v_n\) is the first transverse homogeneous term of degree \(n\) and all lower coefficient functions vanish on the rim interval, its leading contribution is exactly \(D^2v_n\) at degree \(n\), and there is no contribution of a smaller degree. This follows because \(D\) preserves transverse order, \(q=1+O(|(x,y)|)\), and \(Dq=O(|(x,y)|)\).

At each \(s\), flatten the first cross-sectional wall by the holomorphic planar coordinate \(x+iy=F_s(\zeta)\), with \(F_s(\zeta)=\zeta+i a_1\zeta^2+i b_1\zeta^3+O(\zeta^4)\). Precisely, if the graph function in (1) is \(y=f_s(x)\), use the analytic extension \(F_s(\zeta)=\zeta+i f_s(\zeta)\). This change of variable depends analytically on \(s\) and preserves each coordinate to first order. Its normal Laplacian becomes a scalar factor times the flat planar Laplacian. After multiplying the equation by \(|F_s'|^2\), the degree-\(n\) contribution of the lower-order terms is unchanged, since \(|F_s'|^2=1+O(|\zeta|)\), and the leading action of \(D\) remains \(\partial_s-\tau\partial_{\arg\zeta}\). In the new coordinate \(\zeta=X_0+iY_0\), the second wall is
\[
 X_0=a_2Y_0^2+(b_2-b_1)Y_0^3+O(Y_0^4).
 \tag{3}
\]
Indeed \(\Re F_s=a_2Y_0^2+(B-2a_1a_2+b_1)Y_0^3+\cdots\) when \(X_0=a_2Y_0^2+BY_0^3+\cdots\), while \(\Im F_s=Y_0-a_1Y_0^2+\cdots\); substitution in the original second graph gives \(B=b_2-b_1\).

Let \(u\) now be a nonzero real-analytic real solution of \((\Delta+k^2)u=0\) vanishing on both wall sheets, and take \(n\) to be the smallest transverse degree with coefficient functions that are not all identically zero on a connected rim interval. These functions are analytic in \(s\). This convention allows the actual order to jump at an individual point of the rim. Let \(v_j\) be the degree-\(j\) terms of \(v\) in the new coordinate. Its first terms \(v_n,v_{n+1}\) are planar harmonic by (2). Vanishing on the horizontal straightened wall and on the leading vertical part of (3) gives
\[
    v_n=c(s)\Im\zeta^n,\qquad v_{n+1}=d(s)\Im\zeta^{n+1},\qquad
    n\ge2\ \text{even},\quad c\not\equiv0.
\]
At degree \(n\) in the equation, the mass and normal zeroth-order terms are multiples of \(\Im\zeta^n\). The two \(D\)'s in (2) contribute to the other harmonic with coefficient \(-n(2\tau c'+\tau'c)\), since \(\partial_{\arg\zeta}\Im\zeta^n=n\Re\zeta^n\). Thus the degree-\((n+2)\) term solves
\[
 \Delta_{\zeta} v_{n+2}=P(s)\Im\zeta^n+Q(s)\Re\zeta^n,\qquad
 Q=n(2\tau c'+\tau'c).
\]
Its general homogeneous solution with zero horizontal trace is
\[
 v_{n+2}
  =e(s)\Im\zeta^{n+2}
   +\frac{P}{4(n+1)}|\zeta|^2\Im\zeta^n
   +\frac{Q}{4(n+1)}\bigl(|\zeta|^2\Re\zeta^n-\Re\zeta^{n+2}\bigr).
\]
Here \(\Delta_\zeta(|\zeta|^2H_n)=4(n+1)H_n\) for planar harmonic \(H_n\). In the coefficient of \(Y_0^{n+2}\) after substituting (3), \(v_n\) contributes \(-(-1)^{n/2}n c(b_2-b_1)\). Its term quadratic in the real perturbation is real before taking the imaginary part. The degree-\((n+1)\) harmonic has no linear variation in \(X_0\) at \(iY_0\), so it contributes only at degree \(n+1\) and then at degrees at least \(n+3\). Finally \(v_{n+2}\) contributes \((-1)^{n/2}Q/[2(n+1)]\) to the coefficient in question. Consequently a common wall field requires
\[
           2\tau c'+\tau'c=2(n+1)(b_2-b_1)c.              \tag{4}
\]
This condition is independent of \(k\). At a point \(s_0\) with \(\tau(s_0)=0\), \(\tau'(s_0)\ne0\), let \(m\ge0\) be the finite order there of the analytic coefficient \(c\). Comparing the first nonzero power of \(s-s_0\) in (4) gives the necessary condition
\[
          2m+1=(n+1)\frac{2(b_2-b_1)(s_0)}{\tau'(s_0)}.
 \tag{5}
\]
In particular the coefficient ratio must be a positive rational number with odd numerator and odd denominator after reduction. Allowing \(m>0\) is essential, since the transverse order can increase at the designated point.

## Checking the ratio for the translated ellipsoids

Take the rim point \(p=(r,y,0)\) where \(r=2-\sqrt{5/2}\), \(y=\sqrt{(1-2r^2)/3}\). Both \(r,y\) are positive. Put \(a=|A(p-w)|\), \(b=|Bp|\) and use the frames \(e_x=Bp/b=(C,S,0)\), \(e_y=A(p-w)/a=(-S,C,0)\), \(T=e_3\) at \(p\). Orthogonality and the explicit coordinates give
\[
 b^2=3-2r^2,\qquad C^2=4r^2/b^2,\qquad a/b=3y/(4r),
 \qquad CS>0 .
\]
Write \(A_{xx},A_{xy},B_{yy},B_{xy}\) for entries in the normal frame at \(p\). The expansion of the two quadrics in the fixed normal plane at \(p\) gives
\[
 b_1=\frac{A_{xy}A_{xx}}{2a^2},\qquad
 b_2=\frac{B_{xy}B_{yy}}{2b^2}.
\]
Indeed, the first quadratic has linear term \(2ay\), quadratic terms \(A_{xx}x^2+2A_{xy}xy+A_{yy}y^2\), and no higher terms. Substituting (1) gives its displayed cubic coefficient, with the second computed in the swapped coordinates. Since the global matrices are diagonal,
\[
    A_{xx}=\tfrac32+\tfrac12 C^2,\quad A_{xy}=-\tfrac12 SC,\quad
    B_{yy}=2+C^2,\quad B_{xy}=SC .
\]
Along the rim \(\tau=\langle BT,e_y\rangle/b\). At \(p\) it is zero. Differentiating the two wall identities along the unit-speed rim gives
\(T'=-(B_{33}/b)e_x-(A_{33}/a)e_y\) there, and \(e_y'=(A_{33}/a)T\). It follows that
\[
   \tau'=-\frac{B_{33}B_{xy}}{b^2}
         +\frac{A_{33}(B_{33}-B_{yy})}{ab}.
\]
The numerical parameters are exact. Substitution of \(A_{33}=4/3\), \(B_{33}=4\), the frame entries, and \(y^2=(1-2r^2)/3\) gives
\[
 \frac{\tau'}{CS/b^2}=\frac{12+8r^2}{9(1-2r^2)}>0,\qquad
 \frac{2(b_2-b_1)}{CS/b^2}=\frac{6+4r^2}{3(1-2r^2)} .
\]
Their ratio is \(3/2\). Since \(n\) is even, the right side of (5) is a half-integer, contradicting its odd integral left side.

If the two far fields matched, their actual exterior totals would agree in the exposed common wedge by Rellich and continuation. Take their real parts, which are nontrivial by the real plane-wave phases along a far ray. Each extends analytically from its own smooth analytic Dirichlet wall near \(p\), by analytic boundary regularity for the homogeneous analytic equation. This is applied separately on smooth one-wall neighborhoods. The extensions agree on their open common wedge, hence coincide on a smaller ball and vanish there on both sheets. This produces exactly the prohibited germ. [Analytic boundary regularity, Morrey, §6.7](https://link.springer.com/book/10.1007/978-3-540-69952-1) · [Exposed crossing and physical exterior equality](exposed-crossing-angle.md)

At a zero of \(\tau\) of finite order \(\ell\ge1\), (4) also forces \(b_2-b_1\) to vanish to order exactly \(\ell-1\), where order zero means a nonzero value. If their first coefficients are \(\tau_\ell\) and \(B_{\ell-1}\), the required ratio is \(2B_{\ell-1}/\tau_\ell=(2m+\ell)/(n+1)\). This follows by comparing the first term on the left, whose coefficient is \((2m+\ell)\tau_\ell c_m\ne0\). For \(\tau\equiv0\) on an interval, (4) requires \(b_2-b_1\equiv0\) there. These conditions leave open compatible ratios and rims on which \(\tau\) has no zeros.

On a closed rim with globally chosen outward normals and \(\tau\) nowhere zero, the same equation has a global necessary condition. The order \(n\) is the minimal transverse order along the connected rim, so the coefficient \(c\) in the chosen frame is periodic. Equation (4) makes it nowhere zero. Integrating its logarithmic derivative around the rim gives \(\oint (b_2-b_1)/\tau\,ds=0\), since both \(\log|c|\) and \(\log|\tau|\) are periodic. A fixed strict sign of the integrand therefore also rules out a common nodal germ along the rim.


The obstruction for this pair only uses the boundary germs on an exposed arc through the specified point. Consequently it still applies after smooth deformations of either solid away from that arc, provided an exterior neighborhood in the common wedge stays accessible from infinity for both solids together. The deformation can change curvature or topology elsewhere. For the displayed pair the [independent exact symbolic calculation](../experiments/certify_orthogonal_ellipsoid_jets.py) computes the degree-by-degree compatibility using the two quadratic defining functions as the transverse coordinates.
