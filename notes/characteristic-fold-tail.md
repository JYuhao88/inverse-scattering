# One axial far field for algebraic meridians with a single returning fold

Let the obstacles have the same axis and equatorial mirror, connected compact real analytic walls and connected exteriors. Assume that each equatorial wall germ admits the [single returning continuation](returning-schwarz-branches.md). More explicitly, \(z=-ih,\ \rho=F(h)>0\) is real analytic for \(h\ge0\), \(F(0)=E\) is the outermost equatorial radius, \(F'(0)=0\), and \(F(h)+h\) has positive derivative. The function \(F(h)-h\) decreases with nonzero derivative to one nondegenerate minimum \(\alpha\), then increases with positive derivative to infinity. Suppose separately for each obstacle that \(F\) obeys a nontrivial polynomial relation in \(h,F(h)\), with no bound on degree.

**Within this class, the full complex far field of one axial plane wave at any fixed \(k>0\) determines the obstacle.** The comparison permits either order of the real walls and of their fold heights. For a strictly nested pair, only the inner equatorial germ needs to meet the algebraic condition. The outer germ can be any single returning continuation as above, by the [real enclosure ordering](nested-fold-order.md). For strict enclosure the [shell gluing theorem](shell-matching.md) therefore rules out equality of the exterior Neumann trace with any Dirichlet shell eigenmode trace, including simultaneous multiplicity at least two in both axisymmetric parities. The proof below adds the case where the outgoing inverse wall approaches a characteristic direction. Other parts of the argument also cover nonalgebraic walls.

## A wall whose speed tends to one

Let \(T=\rho,\ H=iz\) on the continued meridian and use \(H=l(T)\) for the outgoing wall. Put \(a=l'\), \(s=H-l(T)\), \(D=\sqrt T e^{kl(T)}\), \(v=k^2+1/(4T^2)\), and
\[
              A=1-a^2,\qquad \lambda=k(1+a^2)/A .
\]
Suppose \(0<a<1\), \(a\to1\), \(T-l(T)\to\infty\), \(\lambda=o(T^{4/3})\), and
\[
          |(1-a)^{(j)}|\le C(1-a)T^{-j}\qquad (1\le j\le3).
\]
We will show that \(\Re V_+(T,H)>0\) whenever \(l(T)<H<T-\alpha\) and \(T\) is large. Here the incident phase is chosen as \(e^{ikz}\), and \(V_+\) is the returning determination of the gauged total field. The reflected axial direction follows by symmetry. All estimates are for a single fixed positive wavenumber.

We have \(A\asymp\lambda^{-1}\), \(|A'|/A=O(1/T)\), and \(|\lambda^{(j)}|\le C\lambda/T^j\) through order three by differentiation. Also \(l(T)/T\to1\). Use the [fixed-coordinate forced equation](adiabatic-fold-tail.md#exponential-lifting-and-the-fixed-coordinate-energy) for the difference of the two sheets. Subtract the three near-edge half-powers, extend the regularized difference by zero, and then subtract the incident lifting \(Z=-D e^{-\lambda s}\) and the scattered lifting \(-[V_-(T,l(T))-D]e^{-ks}\). This gives a function \(w\) with zero fixed wall trace and finite differentiated energies on each finite time slice. The upper edge is eventually disjoint from the lower-wall collar since \(T-l(T)\to\infty\).

In the collar of this wall the principal source arguments have positive real part \(\gtrsim (T-H)(T+H)\), imaginary part \(O(T)\), and \(T-H\to\infty\). The square roots there have imaginary parts \(O(\sqrt T)\); their inverses and fixed derivatives needed through order three have polynomial bounds. Consequently the compact scattered layer, its height derivative near the wall and its first three derivatives along the wall are bounded after gauging by \(O(e^{C\sqrt T})\), with an enlarged \(C\). The continued inward scattered field satisfies this same value bound on the whole upper strip, including its compact-\(x\) fold region. The three edge subtractions give polynomial forcing norms and polynomial restored values. [Uniform inward bounds](adiabatic-fold-tail.md#uniform-inward-field-bounds-up-to-the-fold)

Write \(r=\lambda s\) as a weight for estimates and continue taking time derivatives at fixed \(s\). The relative wave residual \(R\) of \(Z\) from the [moving exponential identity](moving-fold-tail.md#reflected-exponential-and-its-residual) is, after exact dispersion cancellation,
\[
 -2(k+\lambda)a\lambda' s+(\lambda's)^2+
 \frac{(k+\lambda)a-\lambda' s}{T}+(k+\lambda)a'+2a\lambda'-\lambda''s.
\]
Its absolute value is bounded by \(C(\lambda/T)(1+r)^2\) and its fixed-\(s\) derivative by \(C(\lambda/T^2)(1+r)^2\), since \(r_T=(\lambda'/\lambda)r\). The logarithmic derivative of \(|Z|\) at fixed \(s\) is \(ka+1/(2T)-\lambda's\), of size \(O(1+r/T)\). Each fixed-degree polynomial times \(e^{-r}\) has spatial \(L^2_s\) norm \(O(\lambda^{-1/2})\). Thus the total forcing satisfies
\[
              \|f\|_2+\|f_T\|_2=O(G),\qquad G=D\sqrt\lambda/T .
\]
The scattered and cutoff terms are absorbed here since \(D=e^{kT+o(T)}\sqrt T\).

## The loss of spatial coercivity

Use \(E[u]=\|u_T\|_2^2+A\|u_s\|_2^2+v\|u\|_2^2\), \(p=w_T\), and \(Y=(1+E[w]+E[p])^{1/2}\). The fixed-coordinate energy identity has relative coefficient bounded by \(C(|A'|/A+|a'|/\sqrt A+|v'|)\). Both \(w_T\) and \(p_T\) have zero trace on the straightened Dirichlet boundary. The commuted forcing is \(f_T+2a'p_s+A'w_{ss}+a''w_s-v'w\). From the original equation,
\[
        \|w_{ss}\|_2\le C\lambda^{3/2}Y+C\lambda\|f\|_2 .
\]
Indeed \(A w_{ss}=p_T-2a p_s-a'w_s+v w-f\) and both first spatial derivatives cost at most \(C\sqrt\lambda\,Y\). The potentially largest coefficient in the commuted source is then \(|A'|\lambda^{3/2}=O(\sqrt\lambda/T)\); the additional coefficient of \(\|f\|_2\) is \(O(1/T)\). We obtain
\[
          Y'\le C\frac{\sqrt\lambda}{T}Y+C G .
\]
The coefficient tends to zero while \(G'/G=ka-1/(2T)+\lambda'/(2\lambda)\to k>0\). Hence \((Y/G)'\le-cY/G+C\) eventually for some \(c>0\), so \(Y=O(G)\) by the ordinary integrating factor. [Scalar differential comparison in Lean](../InverseScattering/FoldDampedComparison.lean) One-dimensional Sobolev applied separately to \(w\) and \(w_s\), retaining the pointwise forcing in the second-derivative estimate, yields
\[
 \|w\|_\infty=O(\lambda^{1/4} G)=O(D\lambda^{3/4}/T)=o(D),
 \quad \|w_s\|_\infty=O(\lambda G)=O(D\lambda^{3/2}/T)=o(\lambda D).
\]
For the latter estimate use \(\|w_s\|_2\le C\sqrt\lambda Y\) and \(\|w_{ss}\|_2\le C\lambda^{3/2}G\). This is where control of the value and of the derivative on different scales matters.

For \(0\le s\le1/\lambda\), the real derivative of the incident and reflected lift is \(kD e^{ks}+\lambda D e^{-\lambda s}\ge e^{-1}\lambda D\). In this collar the edge terms vanish, and the remaining derivative errors are \(o(\lambda D)\). Starting at the zero wall, the real field is strictly positive throughout the open collar. For \(s\ge1/\lambda\) the incident and reflected value is at least \((1-e^{-1})D\). The scattered field, the scattered lifting and the restored edge terms have values \(o(D)\) throughout this upper region, as does \(w\). Thus no further zero occurs. The estimate also applies, for example, to \(1-a\sim c/T\) with the stated differentiated bounds and logarithmically growing \(T-l(T)\).

## Exhausting the algebraic cases

On the outgoing tail \(F'>1\), so the inverse height \(l(T)\) is a single real analytic algebraic branch with \(l(T)\to\infty\), \(T-l(T)\to\infty\). Put \(t=1/T\). The branch \(l(T)/T\) is bounded between zero and one eventually. Clearing denominators in its polynomial relation and using convergent Newton–Puiseux expansions at \(t=0\) expresses this branch as a convergent power series in \(t^{1/N}\) for some integer \(N\). To select the branch, remove repeated factors and take \(t>0\) smaller than every positive zero of the remaining leading coefficient and discriminant. There are finitely many distinct sheets there; continuity fixes the sheet of the real inverse. The boundedness removes all negative powers. All derivatives used below follow by termwise differentiation of convergent expansions. [Greenblatt, proof of the convergent Puiseux theorem](https://arxiv.org/abs/0807.2287)

* If \(l(T)/T\to0\), the first nonzero term gives \(l(T)\sim cT^\gamma\) for \(c>0,\ 0<\gamma<1\). Divergence rules out a constant or decaying leading height. The differentiated expansion gives the [sublinear power estimates](adiabatic-fold-tail.md).
* If the limit is \(d\in(0,1)\), one obtains \(l'\to d\) and \(l'',l'''\to0\), including when the normalized branch is constant. Use the [nonzero subsonic speed estimate](moving-fold-tail.md).
* If the limit is one, \(T-l(T)\sim c T^\beta\) for \(c>0,\ 0<\beta<1\). A vanishing branch difference or a bounded first correction contradicts \(T-l(T)\to\infty\). Thus \(1-a\sim c\beta T^{\beta-1}\) with the differentiated relative bounds above. Now \(\lambda\asymp T^{1-\beta}=o(T)\), so the near-characteristic estimate applies.

Equality of the measured far fields first identifies \(\alpha\). At a fixed large \(T\), equality of the inward germs propagates on the common signed cover above both wall graphs down to the higher of the two returning zeros. If the two heights differed, the lower wall's estimate would exclude this second zero. The two inverse graphs must therefore agree on a full tail, and the identity theorem gives equality back to the equator and across the connected analytic surfaces. [Fold identification](returning-schwarz-branches.md) · [Common-sheet comparison](fold-wave-energy.md#the-sheet-difference-has-no-incoming-value-on-the-null-line)

The proof requires the specified continuation of the physical equatorial germ along the imaginary axis. A polynomial equation can have additional turning points, finite branch endpoints or no such positive continuation. The argument gives no selection of a suitable returning path for an arbitrary smooth obstacle.

## An algebraic example reaching the characteristic direction

Fix rational \(0<\eta<1/2\). On \(|z|<1\) take disks of squared radius
\[
           (1-z^2)\big[1+\delta(4-z^2)^{-\eta}\big]^2 ,
\]
with \(\delta>0\) sufficiently small. These define a bounded smooth real analytic solid with two regular poles since the squared radius has simple zeros at \(\pm1\). Its imaginary continuation is \(F(h)=\sqrt{1+h^2}[1+\delta(4+h^2)^{-\eta}]\), positive and algebraic along the whole path. In particular \(F(h)-h\sim\delta h^{1-2\eta}\to\infty\) and \(l(T)/T\to1\).

To check the number of turns, divide the derivative of \(\sqrt{1+h^2}(4+h^2)^{-\eta}\) by \(1-h/\sqrt{1+h^2}\). The result is
\[
 R(h)=\frac{h(\sqrt{1+h^2}+h)[4-2\eta+(1-2\eta)h^2]}{(4+h^2)^{\eta+1}} .
\]
It is positive for \(h>0\) and grows as \(2(1-2\eta)h^{2-2\eta}\) times an analytic unit in \(h^{-2}\) tending to one. Hence \(R'\) is strictly positive beyond some \(h_0\). Choose \(\delta\) small enough that \(\delta R<1\) on \([0,h_0]\). There is then exactly one transverse crossing of \(\delta R=1\). Since \(F'-1=(1-h/\sqrt{1+h^2})(\delta R-1)\), this is the required nondegenerate minimum. Also \(F'>0\) on \(h>0\), so the other characteristic coordinate increases throughout. This class realizes all rational drift exponents \(1-2\eta\) strictly between zero and one while keeping the physical poles regular.
