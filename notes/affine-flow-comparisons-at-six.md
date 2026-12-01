# Nonstar-shaped comparisons excluded by affine contractions at six

Let \(E\) be the open ellipsoid of semiaxes \((3,2,1)\), \(k=6\), \(d=(1,1,1)/\sqrt3\), and \(p(x)=e^{6i d\cdot x}\). With \(r_0=9/25\), the measuring core \(B\) is the open centered ellipsoid of squared semiaxes \((8+r_0^2,3+r_0^2,r_0^2)\). The affine-radial reference solid \(D_\varepsilon\) is bounded by
\[
 \bigl\{\operatorname{diag}(3,2,1)(1+\varepsilon\omega_1^2\omega_2^2)\omega:
               \omega\in S^2\bigr\},\qquad \varepsilon\in\mathbb R,
\]
so \(D_0=E\). We use the continued physical total fields from infinity through the exterior of \(B\) and across \(\partial B\), converging in \(C^1\) on a fixed collar of \(\partial B\) as \(\varepsilon\to0\). We also use that any smooth bounded sound-soft comparator \(C\) with connected exterior, **distinct from \(D_\varepsilon\)** and matching its full complex far field for \(p\), satisfies \(\overline C\subset B\) for all sufficiently small \(|\varepsilon|\). [Confinement and convergence theorem](affine-radial-confocal-depth.md)

Let \(L\) be any real \(3\times3\) matrix with \(\|L-I\|_{2\to2}\le 1/100\) in the induced Euclidean operator norm, and let \(c\in\overline B\). A distinct matching comparator \(C\) cannot satisfy
\[
            L(x-c)\cdot\nu_C(x)\ge0\qquad(x\in\partial C).
\]
This conclusion holds simultaneously for all such \(L,c\), for sufficiently small benchmark deformation. It applies if the solid is preserved by all inward contractions \(x\mapsto c+e^{-tL}(x-c)\), \(t\ge0\). On differentiating at a boundary point the initial velocity lies in the inward tangent half-space. The class includes smooth solids with no Euclidean star center, as constructed below.

## The fixed-wave estimate

With \(X=L(x-c)\), use the real flux vector of the physical complex Helmholtz field \(u\)
\[
 J_L=2\operatorname{Re}\big[(X\cdot\nabla\bar u+
                  \tfrac12\operatorname{tr}(L)\bar u)\nabla u\big]
                 +X(k^2|u|^2-|\nabla u|^2).
\]
The Hessian terms cancel by the product rule, \(\operatorname{div}X=\operatorname{tr}L\), and \(\Delta u=-k^2u\). Thus
\[
 \operatorname{div}J_L=2(\nabla u)^*\tfrac{L+L^T}{2}\nabla u
       \ge 2(1-\delta)|\nabla u|^2,\qquad \delta=\|L-I\|.
\]
At a Dirichlet wall with normal \(\nu\), the flux is \((X\cdot\nu)|\partial_\nu u|^2\). For the exact outer ellipsoid \(E\), denote its integral with the outward normal by \(P_L(c)\). The archived [isotropic certificate](triaxial-k6-morawetz-screen.md) gives \(P_I(c)<3473\) for all \(c\in\overline B\). On \(\partial E\), \(x\cdot\nu_E\ge1\), since the unit ball lies in the ellipsoid centered at zero. In particular \(\int_{\partial E}|\partial_\nu U|^2\le P_I(0)<3473\). Also \(|x-c|<6\) for these centers. Therefore \(P_L(c)<3473(1+6\delta)\).

Let \(M_L(c)\) be the flux on the boundary of the measuring core pointing out of \(B\). The same certificate bounds \(R=\operatorname{Re}\int_{\partial B}\bar U\partial_\nu U<-563\), the actual shell mass \(m>25.67\), and the sum of three fiber trace differences \(V(f)>809\). The reference shell has gradient energy \(-R+36m\). The divergence identity on that shell and the lower bound for its symmetric matrix give
\[
 M_L(c)-(1-\delta)V(f)
 <3473(1+6\delta)-(1-\delta)(1126+72\cdot25.67+809)
 \le -64.0276 .
\]
The last affine upper bound attains its maximum at \(\delta=1/100\). The left side on the measuring collar depends continuously on the physical field and its first derivatives, uniformly for the compact family of parameters \((L,c)\). The [confinement and convergence theorem](affine-radial-confocal-depth.md) therefore makes it strictly less than \(-60\) for all sufficiently small benchmark deformations.

For a distinct match, confinement gives \(\overline C\subset B\). Rellich uniqueness and continuation through the connected common region exterior to \(\overline B\) identify the fields there and hence their Cauchy data on the measuring wall. Apply the identity to the actual field \(u_C\) between \(\partial B\) and \(\partial C\). Extend it by zero through \(C\). The fiber inequality \(2\int_B |\nabla\widetilde u_C|^2\ge V(f)\) and the inward orientation of the inner wall in this calculation give, simultaneously for every \(L,c\) above,
\[
       \int_{\partial C} L(x-c)\cdot\nu_C\ |\partial_{\nu_C}u_C|^2 < -60.
\]
Any actual matching inner must satisfy all these signed inequalities. For a general reference the argument from a strict center-uniform isotropic margin to *some* neighborhood of \(I\) only needs bounded collar data, the fiber inequality and continuity of \(M_L\) in \(L,c\). The explicit matrix radius here uses the separately verified triaxial estimates.

## An admissible shape with empty star kernel

Choose \(c=0\), \(L=\operatorname{diag}(1+1/100,1,1)\), and a unit \(\omega_0\) for which \(L\omega_0\) is not parallel to \(\omega_0\). The map \(H(t,\omega)=e^{tL}\omega\) is a smooth diffeomorphism from \(\mathbb R\times S^2\) onto punctured space. Indeed \(|e^{-tL}x|\) decreases strictly from infinity to zero for every nonzero \(x\), and crosses one transversely. Choose a covector \(n\) with \(n\cdot L\omega_0=1\) and \(n\cdot\omega_0<0\), possible by linear independence. Let \(f\) be a smooth even function on \(S^2\) with \(f(\omega_0)=0\) and differential \(df(\omega_0)=-n|_{T_{\omega_0}S^2}\). A coordinate bump and its antipodal copy prescribe these jets. Define
\[
 C=\{0\}\cup\{e^{tL}\omega:t<f(\omega)\}.
\]
The bounded function \(f\) puts a full ball around the origin inside \(C\); its smooth boundary is the graph in the flow coordinates and its exterior is connected. Contraction preserves \(C\) by subtracting time. At \(x=\omega_0\), the outward defining function \(t-f(\omega)\) has differential \(n\): the derivatives agree on the transversal direction \(L\omega_0\) and on the tangent space of the sphere. Consequently \(x\cdot\nu_C(x)<0\). The surface is centrally symmetric. If it had a Euclidean star center \(b\), the necessary support inequalities at \(x\) and \(-x\) would give \((x-b)\cdot\nu_C(x)\ge0\) and \((x+b)\cdot\nu_C(x)\ge0\), which contradict their sum. Scaling by a positive number places this example inside any prescribed centered smaller core. This is an example of an excluded geometry.

The same construction has an explicit real-analytic example. Take \(\delta=1/100\), \(L=\operatorname{diag}(1+\delta,1-\delta,1)\) and \(f(\omega)=\tanh((\omega_2^2-\omega_1^2)/\delta)\). At \(\omega_0=(1,1,0)/\sqrt2\), put \(v=(1,-1,0)/\sqrt2\) and \(n=v-(\delta/2)\omega_0\). Then \(L\omega_0=\omega_0+\delta v\), \(n\cdot L\omega_0=\delta/2>0\) and \(n\cdot\omega_0=-\delta/2<0\). The derivatives of \(f\) in the tangent directions \(v,e_3\) are \(-2/\delta,0\), so the outward normal is a positive multiple of \(n\). Its antipodal point excludes every Euclidean star center by the same addition argument. One may scale the solid into the measuring core without changing its invariance under the linear flow.

## Positive distance in the measured data

For any fixed positive confocal radius \(r_*<r_0\), let \(B_*\) have squared semiaxes \((8+r_*^2,3+r_*^2,r_*^2)\). The exact reference has positive \(L^2(S^2)\) far-field distance to the smooth comparison bodies confined to \(\overline B_*\) satisfying the nonnegative wall condition for some admissible matrix and center. Suppose instead their far fields converge to the exact reference datum. Fix a ball \(B_R(0)\) containing the reference, and choose a smooth \(\eta\) equal to zero on a neighborhood of \(\overline B\) and one near the truncating sphere \(S_R\) and beyond. On the comparison exterior put \(w_j=u_j-\eta p\). Then \(w_j=0\) on \(\partial C_j\), \((\Delta+36)w_j=F:=-(\Delta+36)(\eta p)\), with \(F\) fixed and compactly supported in the free interior annulus, and \(w_j\) is outgoing near \(S_R\) and beyond. Extend by zero through \(C_j\) inside \(B_R(0)\), which gives an \(H^1\) function by its zero trace.

The radial exterior DtN map \(T_R\) sends \(H^{1/2}(S_R)\) to \(H^{-1/2}(S_R)\) and uses the normal pointing out of the truncating ball. The printed statement of Gräßle and Sauter's Theorem 3.4(ii) gives boundedness and (iii) gives the nonpositive real form. Use dimension \(n=3\) and their parameter \(s=-6i\), for which \(-\Delta+s^2=-\Delta-36\) and the radiation condition uses the outgoing convention. Green's identity, with the conjugate test and the inner zero trace, gives
\[
 \|\nabla w_j\|_2^2-36\|w_j\|_2^2
 =\operatorname{Re}\langle T_R\gamma w_j,\overline{\gamma w_j}\rangle
    -\operatorname{Re}\int_{B_R(0)} F\overline{w_j}
 \le \|F\|_2\|w_j\|_2 .
\]
All volume norms are on the fixed ball, and the constant is independent of the comparator. [Gräßle–Sauter, Theorem 3.4(ii)–(iii)](https://arxiv.org/html/2503.18837v1#S3)

If \(N_j=\|w_j\|_{H^1}\to\infty\), let \(v_j=w_j/N_j\). A subsequence converges weakly in \(H^1\) and strongly in \(L^2\) of the ball. The normalized volume forcing vanishes. In a fixed free annulus near an intermediate sphere where \(\eta=1\), interior elliptic estimates give convergent Cauchy data for \(v_j\). Its outgoing Green formula passes to the limit there and outside, and its far fields tend to zero since the original far fields are bounded. Rellich uniqueness gives a zero exterior limit. Unique continuation off \(\overline B_*\) then gives zero in the free core collar, and interior estimates give \(C^1\) convergence to zero there. On \(B\), \(v_j=u_j/N_j\), since \(\eta=0\) there. Its flux \(M_{L_j}(c_j)\) tends to zero on the measuring wall uniformly in the parameters. The inner-wall contribution is nonnegative, so the positive symmetric part of \(L_j\) forces \(\nabla v_j\to0\) in \(L^2(B)\). The weak limit on the connected \(B\) is constant and is zero on the free subannulus, hence zero on \(B\) and throughout the fixed truncating ball. Dividing the energy inequality by \(N_j^2\) gives \(\|\nabla v_j\|_2^2\le36\|v_j\|_2^2+\|F\|_2\|v_j\|_2/N_j\). Strong \(L^2\) convergence to zero then contradicts \(\|v_j\|_{H^1}=1\).

For bounded fields, extract a subsequence and use the same free-sphere Green formula to identify the outgoing far field of the limit of \(w_j\). Restore \(\eta p\) to form the limiting total field, which solves Helmholtz off \(\overline B_*\) and has scattered far field \(A_E\). The exact ellipsoid field is defined throughout the exterior of \(\overline B_*\), since its only excluded focal disk is inside \(B_*\), and hence Rellich uniqueness and continuation identify the two total fields on the free measuring collar. The nonnegative wall condition and the fiber inequality give \(M_{L_j}(c_j)-(1-\delta_j)V(f_j)\ge0\) for each physical field. Strong collar convergence contradicts the uniform reference margin. Direct continuity of the reference far field transfers a positive gap to small changes of the reference for this fixed comparison class. The value of that measured gap and a numerical deformation threshold are not estimated here. [Continued exact ellipsoid field](triaxial-focal-disk.md)
