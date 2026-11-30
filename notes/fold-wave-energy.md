# Energy between the two sheets of a returning fold

Use one axial plane wave \(e^{ikz}\), \(k>0\), and the [returning-fold hypotheses](returning-schwarz-branches.md). Write \(T=\rho\), \(H=h\) on the real slice \(z=-iH\), and \(x=T-H,\ y=T+H\). Past its fold a wall is a timelike graph \(H=l(T)\): since \(x'(h)>0\), one has \(F'(h)>1\), so \(0<l'(T)<1\). We compare two walls with the same fold abscissa \(\alpha\) but possibly different fold heights. This fixes the location of the two-sheeted cover. The other axial incidence follows by reflection; a single traveling wave suffices.

Here is a necessary condition for a match. Assume that eventually the lower wall satisfies \(0<l'\le b<1\) and \(\int^{\infty}|l''(T)|\,dT<\infty\). At every sufficiently large \(T\) where the other wall is at height \(l_2(T)\ge l(T)\), one must have
\[
                  l_2(T)-l(T)\le k^{-1}\log T+C .
\]
The comparison actually works from either wall satisfying these conditions whenever the other lies above it at the time in question. The constants are for the specific walls and frequency. In particular, two regularly growing post-fold tails whose inverse heights differ by a positive power of \(T\) cannot match, including where their fold abscissas agree. The [polynomial family](equal-fold-polynomial.md) gives an exact shape identification this way.

## The sheet difference has no incoming value on the null line

Let \(V_-,V_+\) denote the incoming and outgoing determinations of the gauged total field \(\sqrt T\,u(-iH,T)\). Near the fold they are respectively \(W(-\sqrt{x-\alpha},y)\) and \(W(+\sqrt{x-\alpha},y)\) in the curved-wall Goursat construction. Continue the outgoing determination along its own wall to any finite point of the returning tail, with an arbitrarily high finite upper characteristic height. The same Goursat subdivisions used at the first return continue to work because \(T>0\) and the outgoing wall graph over \(p=\sqrt{x-\alpha}\) is regular and increasing in height. For \(x>E\) and \(y>E\) the inward determination at large height is the principal physical layer. On the compact remaining \(x\) interval the inward fold chart supplies it. For \(T\) sufficiently large this constructs both determinations on the whole interval \(l(T)\le H\le T-\alpha\). Indeed for fixed \(x\), increasing \(y\) above the returning-wall graph increases \(T\). Equivalently, at fixed \(T\) the region above this graph extends from its wall to \(x=\alpha\).

For a second body with the same far field and fold abscissa the incoming determinations agree at high heights by Rellich and physical continuation. The two lifted outgoing determinations agree above both of their wall graphs. To check this at any finite positive \(p\), first take a horizontal strip of heights greater than both graphs along the compact signed-\(p\) path from a common inward patch. The identity there continues across \(p=0\) and then vertically to the higher wall graph. Thus at a given \(T\) with \(l_2(T)\ge l(T)\) both returning zero values refer to one solution; the curve of the second body need not stay above the first at earlier times. [Physical fold cover and first odd coefficient](returning-schwarz-branches.md)

Set \(M=V_+-V_-\), and put \(v(T)=k^2+1/(4T^2)\). The exact equation and boundary values are
\[
 M_{TT}-M_{HH}+v(T)M=0,\qquad M(T,l(T))=-V_-(T,l(T)),\qquad
                      M(T,T-\alpha)=0 .
\]
The last condition follows from the agreement of the sheets at \(p=0\). It removes the incoming exponential from the characteristic boundary of this moving interval. At any other matched returning zero above the wall one likewise has \(M=-V_-\).

The characteristic derivative of \(M\) can be singular. Put \(X=T-H-\alpha\). Locally at \(X=0\), the odd part of the analytic fold expansion gives
\[
 M=c_1\sqrt X+O(X^{3/2}),\qquad c_1\text{ constant in }y .
\]
The coefficient can be zero. The differentiated remainder is \(O(\sqrt X)\) in the transverse direction on each finite piece of the null line. Fix a smooth cutoff \(\chi\) equal to one near zero and supported in \((-1,1)\). Subtract \(c_1\sqrt X\chi(X)\) for \(X\ge0\) and extend the remainder by zero for \(X<0\). This extension and both its first derivatives vanish on the edge from the inside. It satisfies the wave equation weakly with the additional forcing \(-v(T)c_1\sqrt{X_+}\chi(X)\), of uniformly bounded spatial \(L^2\) norm: the wave operator annihilates any distribution depending only on the null coordinate before adding its zeroth-order term. The starting time can be taken high enough that the null cutoff never touches the lower wall since \(T-l(T)\to\infty\).

## A comoving energy on the outer half-line

At the lower wall \(x=T-l(T)\ge (1-b)T-O(1)\). The principal scattered layer and its first two partial derivatives in \((T,H)\) are \(O(1/T)\) uniformly at this wall. In fact its squared source distance has real part comparable to \(T^2\), imaginary part \(O(T)\), and first and second derivatives \(O(T)\) and \(O(1)\), uniformly on a fixed-width wall neighborhood. Its principal square root has bounded imaginary part and bounded first two derivatives. Differentiation of the outgoing kernel under the compact source integral gives these bounds. Thus with \(g(T)=V_-(T,l(T))\),
\[
 |g|+|g'|\le C\sqrt T e^{kl(T)},\qquad
 |g''|\le C(1+|l''|)\sqrt T e^{kl(T)} .
\]
Subtract also \(-g(T)\eta(H-l(T))\), with smooth cutoff \(\eta(0)=1\) supported in a fixed-width collar. The remaining unknown \(u\) has homogeneous Dirichlet data, compact spatial support at each finite \(T\), finite initial energy and forcing \(f\) with
\[
 \|f(T)\|_2\le C\big(1+(1+|l''(T)|)\sqrt T\,e^{k l(T)}\big).
\]

With \(a=l'(T)\) use the energy on \(H\ge l(T)\)
\[
 E(T)=\int_{l(T)}^\infty \left[e+a j\right]dH,\quad
 e=\tfrac12(|u_T|^2+|u_H|^2+v|u|^2),\quad
 j=\operatorname{Re}(u_T\overline{u_H}) .
\]
It is comparable to the ordinary energy since \(|a|\le b<1\). Put \(P=(|u_T|^2+|u_H|^2-v|u|^2)/2\). The differentiated density has current \(j+aP\) and source
\[
 \operatorname{Re}(f\overline{u_T+a u_H})+
                    v'|u|^2/2+a' j .
\]
At the moving edge \(u_T=-a u_H\) and \(u=0\), so \(j+aP+a(e+a j)=0\); the boundary term cancels. One may first integrate up to \(X=\varepsilon>0\) and let \(\varepsilon\downarrow0\); the regularized first derivatives vanish at the null edge on compact time intervals. Since \(v'\le0\), Cauchy–Schwarz and Gronwall give
\[
 \sqrt{E(T)}\le C\left(1+\int_{T_0}^T\|f(t)\|_2 dt\right)
                   \le C T^{3/2}e^{k l(T)} .
\]
Here \(\int|a'|<\infty\) and \(l\) is increasing. The same inequality follows at zero energy by first differentiating \(\sqrt{E+\varepsilon}\). The one-dimensional bound \(\|u\|_\infty^2\le2\|u\|_2\|u_H\|_2\) is independent of the width. Restoring the cutoff terms therefore yields \(|M(T,H)|\le C T^{3/2} e^{k l(T)}\) on the whole active interval. [Multiplier and moving-wall identities in Lean](../InverseScattering/FoldWaveEnergy.lean)

At the other wall both real characteristics tend to infinity on its returning path. The principal ungauged scattered layer there is \(O((xy)^{-1/2}\exp(o(H)))\), by the source estimate in the returning-fold proof. Since \(H=l_2(T)\to\infty\), the modulus of the gauged total \(V_-\) is at least \(\sqrt T e^{k l_2(T)}/2\) for all sufficiently large \(T\). Its equality to \(-M\) at the second zero gives the stated logarithmic bound. Equal fold abscissa alone is no longer sufficient for a candidate match. [A sharper near-wall comparison for power-law tails](adiabatic-fold-tail.md)
