# Weighted nodal jets at characteristic folds

Consider an off-axis complex meridian point reached by a nonzero holomorphic branch of a rotational Helmholtz field. With local centered characteristic coordinates \(s,t\), and after the nonvanishing square-root radial gauge, the equation is \(U_{st}=Q(s,t)U\) with \(Q\) holomorphic. Suppose a regular nodal wall has characteristic tangent \(s=0\) there. It is a holomorphic graph
\[
             s=S(t)=a t^m+O(t^{m+1}),\qquad a\ne0,\quad m\ge2 ,
\]
unless it is the characteristic line itself. The finite integer \(m\) is the ramification order of its projection to the \(s\)-coordinate. The ordinary leading homogeneous polynomial gives only the characteristic tangent in this configuration. The following weighted polynomial also distinguishes different wall curvatures and higher contacts. [Ordinary characteristic angle test](complex-wall-intersections.md#the-local-obstruction)

## Two folds of one holomorphic germ

Give \(s,t\) weights \(m,1\). Let \(L\) be the minimum weight of a nonzero Taylor coefficient of \(U\), and \(H\) the polynomial of terms of that weight. The term of weight \(L-m-1\) in \(U_{st}\) comes solely from \(H_{st}\). The product \(QU\) has minimum weight at least \(L\), hence \(H_{st}=0\). This remains immediate if the differentiated weight is negative. A monomial with positive exponents in both variables has nonzero mixed derivative to a distinct monomial. Thus \(H\) has only pure \(s\) and pure \(t\) terms. Substitution of the wall graph gives \(H(a,1)=0\) by taking the coefficient of \(t^L\). Both pure terms must therefore occur:
\[
           L=mp,\qquad H=A s^p+B t^{mp},\qquad
           p\ge1,\quad AB\ne0,\quad Aa^p+B=0.
\]
In particular the first orders of the two characteristic traces \(U(s,0)\) and \(U(0,t)\) are \(p\) and \(mp\), respectively. A single traced fold therefore requires the order on the folded characteristic line to be divisible by the fold order. When the actual physical continuation on both characteristic lines is available, these orders and the ratio of the leading coefficients provide a test using only that field.

If two distinct regular nodal walls have the same characteristic tangent, apply the argument with the smaller finite ramification order. A larger order or an identically zero graph would give \(H(0,1)=B=0\), a contradiction. Thus both have the same finite \(m\), with leading coefficients \(a_1,a_2\) satisfying
\[
                      (a_1/a_2)^p=1 .
\]
When \(a_1=a_2\), they are the same wall germ. Indeed \(t^{-mp}U(t^m\xi,t)\) is holomorphic near \((a_1,0)\) and equals \(A\xi^p+B\) at \(t=0\). Its root at \(\xi=a_1\) is simple. The holomorphic implicit function theorem gives precisely one branch \(\xi(t)\) there. Thus distinct finite folds with real nonzero leading coefficients of the same sign cannot be zero walls of a common holomorphic germ. A straight characteristic line also cannot share a distinct regular zero branch at that point. If the second branch has \(t\) as a regular parameter, the same argument covers every finite order \(m\ge1\). If its tangent is \(t=0\), the ordinary leading polynomial would have two characteristic tangents, which the ordinary angle test excludes.

There is also a test from one known wall normal jet. Along \(s=S(t)\) put \(g(t)=U_s(S(t),t)\) and \(h(t)=U_{ss}(S(t),t)\). Chain rules and \(U=0\) give
\[
 g'(t)=S'(t)h(t),\qquad
 h'(t)=S'(t)U_{sss}(S(t),t)+Q(S(t),t)g(t).
\]
In particular \(g(t)=g(0)+O(t^m)\). If \(S(t)=a t^m+a_{m+1}t^{m+1}+O(t^{m+2})\), then
\[
 [t^m]g=a h(0),\qquad
 [t^{m+1}]g=a_{m+1}h(0)+\frac{m}{m+1}a Q(0,0)g(0).
\]
On a noncharacteristic incoming arc \(g\) is determined by the physical Cauchy trace and the analytic coordinate and gauge factors. When that tracked trace has a meromorphic or analytic continuation along the normalized curve to the fold, a pole or a violation of these jet identities rules out an ambient holomorphic extension of the tracked field there. The identities are necessary conditions for regularity.

## What a finite ramified cover preserves

There is a weaker test if the same field has finite ramification in the folded characteristic. Assume the two tracked curves lift to a single holomorphic solution \(\widetilde U(\xi,t)\) on a full bidisk about the point, for \(s=\xi^q\), \(q\ge1\). The lifted equation is
\[
             \widetilde U_{\xi t}=q\xi^{q-1}Q(\xi^q,t)\widetilde U .
\]
For comparisons with order \(m\), use weights \(m,q\) on \(\xi,t\) and parameterize the lifted wall by \(t=\eta^q\), \(\xi=\eta^m\beta(\eta^q)\), where \(\beta(0)^q=a\). To construct this parametrization take a local analytic \(q\)-th root of the nonvanishing factor \(S(t)/t^m\); its constant root specifies the lift. The leading jet again has only pure terms. Substitution for one wall shows both occur, so \(H=A\xi^p+B t^b\) with \(mp=qb\) and \(A\beta(0)^p+B=0\). A larger fold order again forces \(B=0\), a contradiction. For equal orders the two lifted coefficients have a ratio that is a root of unity. Raising that ratio to the \(q\)-th power gives \((a_1/a_2)^p=1\). In particular different absolute values of \(a_1,a_2\) remain impossible on any such finite cover. For equal leading coefficients the lifts may have different leading phases on that cover, so equality of the projected wall germs does not follow from this argument.

The same proof applies if the lifted solution is merely meromorphic with a possible finite pole along \(\xi=0\). In fact its zero wall rules out a pole of this type. If the polar order were \(N>0\), the coefficient of \(\xi^{-N-1}\) in the lifted PDE would give \(-N a_{-N}'(t)=0\), where \(a_{-N}\) is the leading Laurent coefficient. It would be a nonzero constant. Then \(\xi^N\widetilde U\) would be holomorphic and nonzero at \((0,0)\), even though it vanishes along a lifted wall accumulating there. This is impossible. This argument requires a finite Laurent principal part on the bidisk with no other polar divisor. It supplies no conclusion for infinite monodromy, essential singularities, or poles on a different divisor. For a double cover, writing the odd part as $\sum_{n\ge0}c_n(t)\xi^{2n+1}$ gives a triangular coefficient recurrence. Its first nonzero coefficient is constant along each connected characteristic continuation interval, because its derivative involves only lower odd coefficients. The corresponding Lean theorem propagates the vanishing of all lower odd coefficients from a single height. [Odd coefficient recurrence](../InverseScattering/FoldMonodromy.lean)

## A fold can be regular or ramified

If actual data along the transverse characteristic \(t=0\) are known and holomorphic in \(s\), with \(\phi(0)=0\), solve with wall \(s=S(t)\) using the other integration order:
\[
 U(s,t)=\phi(s)-\phi(S(t))+
      \int_0^t\int_{S(t)}^s Q(u,v)U(u,v)\,du\,dv .
\]
On a small product of disks with \(S(D_t)\subset D_s\), straight segment integration and the ordered factorial estimate give a unique holomorphic solution. The graph is regular in the \(t\) coordinate even at its \(s\)-fold. This extends a previous physical branch only if its transverse seed and zero wall are already known on a common overlap. There is no implication that this seed is available from an arbitrary continuation in the \(s\)-direction. [Goursat construction](thick-lemniscate-goursat.md#a-goursat-continuation-with-data-on-a-curved-wall) · [Savina, nonlocal Helmholtz reflection](https://people.ohio.edu/savin/S99doc.pdf)

Even for the exact local gauged Helmholtz coefficient \(Q\), an ambient fold singularity is possible in a local solution. Take \(s=t^m\) and the cover \(s=\xi^m\). Solve the lifted holomorphic equation with wall \(\xi=t\) and seed \(\widetilde U(\xi,0)=\xi\) by the same Goursat formula. Off \(\xi=0\), restriction via \(\xi=s^{1/m}\) gives actual solutions of the original equation in slit sectors. The wall trace vanishes on the lift \(\xi=t\). The value \(U(s,0)=s^{1/m}\) proves nontrivial monodromy and precludes a holomorphic germ in the original variables. On the lifted wall, \(U_s=\widetilde U_\xi(t,t)/(m t^{m-1})\sim 1/(m t^{m-1})\). This local example imposes no radiation or plane-wave incidence. It demonstrates why a candidate fold test for physical matching must include an explicit accessible common germ or a controlled common ramified cover.

Lean verifies the pure-power decomposition with actual multivariate polynomial partial derivatives and arbitrary positive integer weights, the higher-order obstruction once the substituted leading coefficients are given, and the root-of-unity relation on projecting a finite common cover. The derivation of the weighted Taylor equation from a holomorphic field and fold accessibility are paper steps. [Weighted jet algebra](../InverseScattering/CharacteristicFoldJet.lean)
