# The full logarithmic axis germ at a polar fold

Use the physical setting and incoming branch in the [polar-axis Abel argument](polar-axis-abel.md). Write \(a=\alpha\) for the upper fold height and \(Y>a\) for the fixed upper ordinate. Suppose the ungauged slice has the convergent expansion
\[
 U(x)=A(x)+(x-a)^{m+1/2}B(x),\qquad B(a)=D\ne0.
\]
Then the measured total field on the upper axis has an exact convergent germ on a slit disk:
\[
 f(a+z)=A_f(z)+z^m B_f(z)\log z,\qquad
 B_f(0)=\frac{\sqrt{Y-a}\,D}{m!}\prod_{j=0}^{m}(j+\tfrac12)\ne0.     \tag{1}
\]
Both coefficients are holomorphic through zero. The branch of \(\log z\) is real on the positive ray. The monodromy increment is the analytic function \(2\pi i z^m B_f(z)\). For oblique incidence the rotational average has the same restriction to the axis as the actual field.

## Computing the log germ

Split the Abel transform \(T(w)=\int_w^Y U(x)(x-w)^{-1/2}\,dx\) at \(\beta=a+b\), choosing \(b>0\) strictly smaller than the convergence radii of \(A\) and \(B\). The upper integral is holomorphic for \(w\) near \(a\); write the lower integral using \(x=w+t^2\) and \(0\le t\le\sqrt{\beta-w}\). Its part from \(A\) is holomorphic through \(w=a\), as one sees by putting \(t=\sqrt{\beta-w}\,v\) with \(0\le v\le1\).

Put \(z=w-a\) and expand \((x-a)^m B(x)=\sum_{j\ge 0}b_j(x-a)^j\), with \(b_j=0\) for \(j<m\) and \(b_m=D\). For \(z>0\) the term with \(b_j\) contributes \(b_j I_j(z)\), where
\[
 I_j(z)=2\int_0^{\sqrt{b-z}}(z+t^2)^{j+1/2}\,dt .
\]
The base case is \(I_{-1}(z)=2\log(\sqrt{b-z}+\sqrt b)-\log z\). Differentiating \(t(z+t^2)^{j+1/2}\) gives
\[
 I_j(z)=\frac{\sqrt{b-z}\,b^{j+1/2}}{j+1}
          +\frac{2j+1}{2j+2}z I_{j-1}(z).
\]
Consequently the coefficient of \(\log z\) in \(T(a+z)\) is
\[
 L_T(z)=-\sum_{j\ge0} b_j z^{j+1}\prod_{\ell=0}^j\frac{2\ell+1}{2\ell+2}.
\]
For \(|z|\le b/2\) the analytic parts of \(I_j\) are \(O(b^{j+1})\), with a bound independent of \(j\): each recursion term is bounded by a constant times \(b^{j+1}(|z|/b)^i\), including the final analytic part of \(I_{-1}\). Thus both series converge locally normally. Equality on the positive segment gives the holomorphic-log form on the slit disk. The log coefficient of \(-T'(a+z)\) has leading term \(D z^m\prod_{\ell=0}^{m}(\ell+\tfrac12)/m!\).

In the notation of the [Abel inverse](polar-axis-abel.md#recovering-a-logarithmic-derivative-on-the-axis), put \(g(w)=f(w)/\sqrt{Y-w}\) and split its integral equation at \(\beta\):
\[
 g(w)=F(w)+\int_w^\beta R(w,s)F(s)\,ds .
\]
Here \(F=-T'\) plus a term holomorphic near \(a\), and \(R\) is the Volterra resolvent kernel of \(K_w\). The kernel is holomorphic on a neighborhood of the closed triangle, by ordered integration along straight complex segments and factorial bounds on the iterates. For the log term \(F_{\log}(s)\log(s-a)\), where \(F_{\log}(a+z)=O(z^m)\), split the resolvent integral into the integral from \(a\) to \(\beta\) minus the integral from \(a\) to \(w\). The first is holomorphic in \(w\) by integrability of the log. In the second put \(s=a+zv\), \(0<v<1\). The equality \(\log(zv)=\log z+\log v\) gives a holomorphic log coefficient of order at least \(m+1\). The rest is holomorphic by dominated integration against \(1+|\log v|\). The integral of the nonlogarithmic part of \(F\) is likewise holomorphic near \(a\), by splitting at \(a\). Thus the resolvent contributes no term of order \(m\) to the log coefficient. Multiplying by \(\sqrt{Y-w}\) proves (1).

## The physical candidate list and the other sheets

Let \(q=\operatorname{ord}_0 A_f\), with \(q=\infty\) if \(A_f\equiv0\). On any fixed slit determination, or any bounded range of lifted arguments, (1) has no zeros sufficiently near \(a\). If \(q<m\), divide by \(z^q\) and use \(z^{m-q}\log z\to0\). If \(q\ge m\), divide by \(z^m\) and use \(|\log z|\to\infty\) and \(B_f(0)\ne0\). This gives an exclusion disk for the real candidates in the [axis constraint](polar-axis-abel.md#allowed-tips-of-a-matching-obstacle). To certify a radius, bound \(A_f/z^q\) away from zero and \(B_f\) above when \(q<m\), or bound \(A_f/z^m\) above and \(B_f\) away from zero when \(q\ge m\). Beyond this disk and below the far-axis cutoff, the remaining search is on a compact interval with a holomorphic neighborhood. A contour within that neighborhood which encloses the interval and avoids zeros gives a count by the argument principle, including nonreal zeros within the contour.

On the full logarithm cover, if \(q\ge m\) the same local exclusion holds on all sheets, since \(|\log z|\ge|\log|z||\). If \(q<m\), infinitely many cover zeros project arbitrarily close to zero. Put \(\nu=m-q>0\), \(u=\log z\), and \(a_0(z)=A_f(z)/z^q\). The zero equation becomes
\[
 u e^{\nu u}=C(e^u),\qquad C=-a_0/B_f,\qquad C(0)\ne0 .
\]
Let \(c\) be a local holomorphic logarithm of \(C\) near zero. For large integers \(|n|\), put \(h_n=2\pi i n/\nu\) and \(u_n^0=h_n+(c(0)-\log h_n)/\nu\), using principal values for \(\log u\) near \(h_n\). On any fixed small circle centered at \(u_n^0\),
\[
 \nu u+\log u-c(e^u)-2\pi i n
 =\nu(u-u_n^0)+O\!\left(\frac{1+\log|n|}{|n|}+|n|^{-1/\nu}\right).
\]
Indeed \(|u-h_n|=O(1+\log|n|)\) there and \(|e^u|=O(|n|^{-1/\nu})\). Rouché's theorem gives a zero inside each circle for sufficiently large \(|n|\). Exponentiating gives (1) at these zeros with the lifted logarithm. The lifted arguments are unbounded, so these zeros do not enter the physical candidate list.

The log singularity gives exact local control of zeros and monodromy. A comparison can still use a zero on the physical sheet farther from the fold.

## A fixed-frequency uniqueness certificate

Let \(p\) be the reference upper pole, \(p>a\), and suppose its analytic wall has the usual horizontal tangent there. The known zero \(f(p)=0\) has finite order \(j\), since \(f\) is nonzero on the outgoing real tail. Form the deflated function \(G(z)=f(z)/(z-p)^j\), taking its removable value at \(p\). Choose \(a+\epsilon<p<L\) so the physical sheet has no zeros on \((a,a+\epsilon]\) by the log test and on \([L,\infty)\) by the radiation asymptotic. Let \(\mathcal C\) be a positively oriented simple contour in the holomorphic neighborhood of \([a+\epsilon,L]\), enclosing the interval with its closed interior in that neighborhood. If \(G\) has no zeros on \(\mathcal C\) and its winding number about zero there is zero, then \(p\) is the only allowed upper axial contact. A uniform complex approximation of \(G\) on the contour suffices for this winding test if its error is less than the certified minimum modulus of the approximant there.

For axial incidence this certifies uniqueness among bounded smooth comparisons with connected wall and exterior, even when \(j>1\). Such a comparison inherits rotation symmetry by [data symmetry](data-symmetry.md), and the [upper-contact argument](polar-axis-abel.md#allowed-tips-of-a-matching-obstacle) gives contact at \(p\). The reconstructed analytic field near \(p\) agrees with each physical field in the local exterior. The upper axial ray lies in both exteriors and supplies the initial exterior equality, and each local exterior side is connected. Hence both walls are zeros of that local analytic field. The unique [smooth axial nodal tip germ](axial-tip-reconstruction.md#exact-local-test-at-a-real-axis-point) at \(p\) gives an open common wall patch. The [common exposed patch theorem](single-wave-finite-fiber.md#a-common-exposed-wall-patch-determines-the-connected-wall) then gives equality of the connected walls.

For oblique incidence the same conclusion follows if \(j=1\). In this case use the *full* reference total field analytically continued through its wall near \(p\), whose axial derivative is \(f'(p)\ne0\). The comparison field agrees with this continued field on its local connected exterior by the axial-ray argument. A constant phase makes the real part have nonzero axial derivative, so the implicit function theorem gives just one local real zero hypersurface there for the real part. Both smooth walls lie in it and each contains a relative neighborhood of \(p\), giving the common patch without rotational symmetry of the comparison.

This certificate uses complex values of one continued physical measurement at one frequency and has no small-\(k\) premise. Its contour test is an additional data condition; (1) alone does not establish zero winding.

## Frequency dependence near the exact prolate spheroid

Fix \(A>B>0\) and a real incident direction \(d\). Let \(C\ge0\) vary in the [Laurent family](laurent-polar-fold.md), let \(p_C^{\rm tip}=A+B+C\) be its upper pole, and let \(a_C=\min_{s\ge1} M_C(s)\) be its upper fold. For \(C=0\) this is the prolate spheroid with axial semiaxis \(p_0^{\rm tip}\) and focal distance \(a_0=2\sqrt{AB}\). Define \(b(C,k,d)\) to be the coefficient of the order-zero \(\log z\) in the upper physical axial germ at \(a_C+z\). This coefficient is defined even if it vanishes and the first nonzero logarithm has positive order. For each fixed \(d\), \(k\mapsto b(0,k,d)\) is real analytic on \((0,\infty)\), extends analytically across \(0\), and satisfies
\[
 b(0,0,d)=
 \left[\log\frac{p_0^{\rm tip}+a_0}{p_0^{\rm tip}-a_0}\right]^{-1}>0 .
\]
Indeed, the static total is \(1-Q_0(\xi)/Q_0(p_0^{\rm tip}/a_0)\), where \(\xi=z_{\rm axis}/a_0\) on the upper axis and \(Q_0(\xi)=\tfrac12\log((\xi+1)/(\xi-1))\). Thus the exceptional positive frequencies \(b(0,k,d)=0\) are discrete for each fixed direction.

Here are the analytic estimates needed for this conclusion. For fixed \(k_0\ge0\), the combined-field boundary operator and its inverse are locally holomorphic in a complex frequency disk about \(k_0\) with the shape fixed. In the operator of Dalla Riva–Luzzini–Musolino use \(1-ik\) instead of \(1-i\operatorname{Re}k\) for this extension. The two choices agree at real \(k\), the fundamental solution is holomorphic in \(k\), and invertibility at the center, including \(k_0=0\), gives the complex disk by norm-continuity and a Neumann series. The incident Dirichlet datum is holomorphic there. The normal trace and the exterior layer expressions are consequently holomorphic in \(k\) when the wall is fixed. The same operators give continuous dependence on real \(C\) on a common smaller frequency disk. In particular the pulled-back total Neumann traces are locally uniformly bounded. [Dalla Riva–Luzzini–Musolino, Propositions 3.1–3.4 and Theorems 4.1 and 4.3](https://arxiv.org/pdf/2110.05393#page=9)

The direct parameter-dependence statement on fixed real exterior subdomains does not by itself provide a complex polar collar crossing the wall. For that step use the local analytic Dirichlet estimate after straightening the real wall on a half-ball. Translate to the moving tip and use the local graph given by the analytic Laurent family. The flattened chart, coefficients and their analytic bounds are uniform, and so is ellipticity of the principal part. The zero-order coefficient \(k^2\) remains bounded. The total fields have uniform local \(H^1\) bounds on the exterior half-ball. For example, the single-layer representation with bounded pulled-back Neumann density gives a locally uniform \(L^\infty\) bound by integrating \(|x-y|^{-1}\) on the uniformly smooth wall, and boundary Caccioppoli with zero Dirichlet data bounds \(H^1\) on the smaller patch. The single-layer identity for real \(k\) extends to the local complex \(k\) disk by the identity theorem. The analytic Dirichlet estimate on a still smaller fixed half-ball then bounds each order-\(n\) Sobolev seminorm by \(K^{n+1}n!\) times the local \(H^1\) norm. Ordinary finite-order boundary regularity justifies applying the estimate there. Sobolev embedding on a smaller patch absorbs the fixed derivative loss into \(K\). The resulting Taylor series give holomorphic extensions on a common disk about the translated pole, with common bounds on smaller disks. This argument also applies to a complex scalar field by writing it as a real two-component system with bounded zero-order matrix. [Costabel–Dauge–Nicaise, Part I, Theorem 2.7.1(i), estimate (2.68), and Proposition 2.6.7 with Remark 2.6.8 on its constants](https://perso.univ-rennes1.fr/monique.dauge/publis/CoDaNi_Analytic_Part_I.pdf)

Normal-family compactness in the polar disk and agreement on a positive real exterior interval identify any parameter limit with the continued limiting field. For fixed shape, this also gives continuity in complex \(k\) throughout the polar disk. The integral of the extension along the boundary of a small triangle in the frequency disk vanishes on the real exterior interval, by holomorphy of the direct field there. As a holomorphic function of the axial variable it then vanishes throughout the polar disk. Morera's theorem makes the polar germ holomorphic in \(k\). This step does not require differentiating a boundary-analytic extension with respect to the shape.

The same polar disk and a single contour in the axial source plane can be used near each \((0,k_0)\), by removing the short upper cap as in the [static perturbation construction](laurent-static-axis-gap.md#the-seed-and-its-continuation-under-perturbation). The remainder of the contour stays positively separated from the moving physical carrier. For a fixed sufficiently high \(Y\), choose the incoming parameter \(p=\operatorname{sgn}(s-s_{*,C})\sqrt{M_C(s)-a_C}\) on a common compact neighborhood of the approach and fold. The incoming rectangular continuation uses a common family of product neighborhoods with positive slack from \(x=y\), and ordered Volterra iterates bounded by \(K_1^n/n!\) on compact subsets. Thus for fixed shape the high slice is holomorphic in \(k\), and as \((C,k)\to(0,k_0)\) it converges holomorphically in \(p\) on a common disk about \(p=0\), in the sense of locally uniform convergence there. This applies at \(C=0\) as well: the inward construction uses only the simple local minimum of \(M_C\), without the cubic returning-tail estimate.

Write \(W(p,y)=\sqrt{y-x}\,U(x,y)\) for the gauged lifted field, \(x=a_C+p^2\). The incoming sign is \(p=-\sqrt{x-a_C}\), so the coefficient of \(\sqrt{x-a_C}\) in \(U(x,Y)\) is \(-W_p(0,Y)/\sqrt{Y-a_C}\). Abel inversion gives the simple formula
\[
                      b(C,k,d)=-\tfrac12 W_p(0,Y).
\]
It is independent of the high ordinate since the mixed equation has \(W_{py}(0,y)=0\). This proves analyticity at fixed spheroidal shape and continuity under joint Laurent perturbation. The common holomorphic bounds on the unfolded slice allow the split and the Abel resolvent in (1) to be made on common disks in \(z=w-a_C\); in particular all holomorphic remainders there have a single bound on a smaller disk.

If \(b(0,k_0,d)\ne0\), the incoming fold has a simple logarithm for all sufficiently close \((C,k)\). On a common real interval \(0<z<z_0\),
\[
                f_{C,k,d}(a_C+z)=b(C,k,d)\log z+O(1)
\]
with a uniform error. For example the additional logarithmic term from \(B_f(z)-B_f(0)=O(z)\) is uniformly bounded by the common analytic estimate. Choose \(\inf|b|>0\) over the parameter neighborhood and then choose \(z_0\) small enough that \(\inf|b|\,|\log z_0|\) exceeds the error. This excludes real axial zeros uniformly just above the moving fold. The same proof is local in \(d\) where the limiting coefficient is nonzero. At a zero of \(b(0,k,d)\), this argument gives no uniform exclusion from the logarithm alone, and the discrete exceptional set is for each fixed \(d\), with no assertion of a common discrete set for all directions.

## Parabolic coordinates for the full log germ

Suppose the axial germ at the fold is \(f(a+u)=A(u)+B(u)\log u\). Here the factor \(u^m\) in (1) is included in \(B\), so the argument also covers a vanishing simple-log coefficient. Suppose \(A,B\) are holomorphic and bounded on a common disk, with continuous dependence on the parameters in the topology of locally uniform convergence. Let \(u=z_{\rm axis}-a\) and let \(\rho\) be signed transverse position. Introduce parabolic coordinates
\[
 p=u+\sqrt{u^2+\rho^2},\qquad q=u-\sqrt{u^2+\rho^2},\qquad
 2u=p+q,\qquad -\rho^2=pq .
\]
These \(p,q\) differ from the signed fold parameter used above. On the real upper axis take \(p=2u>0,\ q=0\); nearby choose the square root determined by that choice. The incoming rotationally averaged total field has the form
\[
                  U(p,q)=P(p,q)+Q(p,q)\log(p/2),\qquad
                  Q(0,q)=B(q/2).                                  \tag{8}
\]
The coefficients \(P,Q\) are holomorphic on a common bidisk at \((0,0)\), including the origin, and retain the locally uniform parameter continuity. The equality starts from the physical incoming germ on the upper axis. Away from \(p=0\) its right side gives the continuation in the bidisk on a chosen logarithm lift.

To prove this, take \(v^2=pq\), so \(v=i\rho\) is allowed on the real side. The [circular representation](polar-axis-abel.md#the-chord-representation) for the Helmholtz equation is the angular mean of
\[
              e^{kv\sin\theta}
              f\bigl(a+u+v\cos\theta\bigr).
\]
For \(w=e^{i\theta}\) set \(t=v/p\), with \(p\ne0\). The argument measured from \(a\) factors as
\[
  u+\tfrac v2(w+w^{-1})=\tfrac p2(1+tw)(1+t/w).
\]
On the incoming region near \(p>0,\ q=0\) use \(|t|<1\). Its logarithm is the sum of \(\log(p/2)\) and the two power-series logs \(\log(1+tw),\log(1+t/w)\). They agree with the physical branch by continuity from \(q=0\). All uses of the circular representation at this stage are in a neighborhood of a nonsingular axial point, where (1) supplies the analytic continuation of the measured germ.

For either \(F=A\) or \(F=B\) expand the *weighted* function
\[
 e^{kv(w-w^{-1})/(2i)}F\bigl(u+v(w+w^{-1})/2\bigr)
      =\sum_{n\ge0}v^n F_n(u;w).
\]
The power \(v^n\) is a sum of products of \(n\) factors of Laurent degrees \(+1\) and \(-1\). Thus \(F_n\) has powers \(w^\ell\) only for \(|\ell|\le n\), \(n\equiv\ell\pmod2\). Both the exponential from the Helmholtz equation and the axial function enter this support statement. It holds for \(k=0\) as well. Choose a radius \(r>0\) in \(v\) and a disk in \(u\) such that \(|u|+r\) is strictly within the common axial disk. Cauchy's estimate in \(v\), uniform on \(|w|=1\), bounds every Laurent coefficient of \(F_n\) by \(M r^{-n}\), with common \(M\) on bounded parameter patches. Hence the weighted Fourier coefficient of order \(\pm\ell\), for \(\ell\ge0\), has the form
\[
             v^\ell D_{F,\pm\ell}(u,v^2),\qquad
       |D_{F,\pm\ell}(u,\zeta)|
             \le \frac{M r^{-\ell}}{1-|\zeta|/r^2}
             \quad (|\zeta|<r^2).
\]
Each \(D\) is holomorphic by normal convergence and depends continuously on the parameters on smaller disks.

Taking the zero Fourier mode of the sum of the logs gives explicit coefficients:
\[
 \begin{aligned}
 Q(p,q)&=D_{B,0}\big((p+q)/2,pq\big),\\
 P(p,q)&=D_{A,0}\big((p+q)/2,pq\big)\\
 &\quad+\sum_{\ell\ge1}\frac{(-1)^{\ell+1}}{\ell}\,q^\ell
       \big(D_{B,\ell}+D_{B,-\ell}\big)\big((p+q)/2,pq\big).
 \end{aligned}
\]
The apparent negative powers of \(p\) disappear because \(t^\ell v^\ell=q^\ell\). The displayed bounds give normal convergence in a common small bidisk in \(p,q\), with no condition on their ratio there. They also give continuity of the same formula with respect to the parameters. Finally \(D_{B,0}(u,0)=B(u)\), which proves the restriction in (8). This calculation leaves \(Q(0,q)\) nontrivial whenever the axial log coefficient function \(B\) is nontrivial, even if \(Q(0,0)=0\). It does not assert an estimate uniform in arbitrarily large \(k\).
