# A signed-frequency wall pair and a local discreteness test

Fix one analytic Laurent reference and one real incidence direction \(d\). For axial incidence its rotationally invariant total field is denoted \(U_k\). The signed frequency convention uses incident wave \(e^{ikd\cdot x}\) and free kernel \(\Phi_k(x)=e^{ik|x|}/(4\pi|x|)\) for real \(k\) of either sign. Thus \(U_{-k}(x)=\overline{U_k(x)}\) on the real exterior. Analytic continuation in a Schwarz-invariant coordinate region gives
\[
              U_{-k}(z)=\overline{U_k(\bar z)}
              \qquad (k\text{ real}).
\]
For a logarithm chart this is on the lift real on the positive axis. The identity holds there by analytic continuation from the physical collar. The field is locally holomorphic in the frequency on a common spatial chart by the [combined-field and polar-collar argument](polar-axis-log-monodromy.md#frequency-dependence-near-the-exact-prolate-spheroid). At \(k=0\), invertibility holds for the static exterior problem. The argument uses a fixed analytic shape and a finite incoming fold strip, so the parameter reasoning does not require proximity to a spheroid.

## The two actual static fields

Set
\[
 E(k)=\tfrac12(U_k+U_{-k}),\qquad
 J(k)=\frac{U_k-U_{-k}}{2ik}.
\]
Both are even and holomorphic in \(k\) near zero, with the singularity in \(J\) removable. At real \(k\ne0\) their common real zeros are exactly the zeros of the measured total field. They also define the same complex common-zero set as \(U_k,U_{-k}\). At \(k=0\) the pair has the following limit.

Write \(q_k=\partial_\nu U_k\) for the exterior normal trace, with \(\nu\) pointing out of the solid. Set \(M=(4\pi)^{-1}\int_{\partial O}q_0\,dS\), and let \(V_d\) be the real harmonic field in the exterior, zero on the wall and with \(V_d-d\cdot x=O(|x|^{-1})\). It is obtained by solving the static exterior Dirichlet problem for datum \(-d\cdot x\) and adding \(d\cdot x\). Differentiating \(U_k=e^{ikd\cdot x}-S_kq_k\) at \(k=0\) gives
\[
 J(0)=d\cdot x-S_0\bigl(\partial_kq_k|_{k=0}/i\bigr)-M
      =V_d-M U_0,\qquad E(0)=U_0 .
\]
The constant \(-M\) comes from \(\partial_k\Phi_k|_0=i/(4\pi)\). The second equality uses the zero Dirichlet trace of both sides, their same large-distance asymptotic, and uniqueness for the decaying static difference. The identity extends to every shared continuation chart. Consequently the pair \((E,J)\) at zero has the same common zeros as \((U_0,V_d)\). This removes the algebraic degeneracy that would arise from testing \(U_0\) against its identical Schwarz reflection. It gives no disjointness of the two static complex nodal sets.

## A local frequency projection criterion

Let \(K,T\subset\mathbb C\) be connected open frequency and transverse-coordinate regions. Let \(D\subset\mathbb C\) be a bounded vertical-coordinate disk. Suppose a measured analytic pair \(F,G\) is holomorphic on an open neighborhood of \(K\times T\times\overline D\), and that
\[
   |F(k,t,z)|+|G(k,t,z)|>0
                \quad(k\in K,\ t\in T,\ z\in\partial D).                \tag{1}
\]
The functions may be \(E,J\) or their quotients by a known common wall equation. The projection of \(\{F=G=0\}\) in \(K\times T\times D\) to \(K\times T\) is proper: over any compact base the closed zero condition and (1) keep its inverse image compact away from the side. Its image \(Z\) is a complex analytic subset. If a putative matching wall supplies a common real nodal arc in a fiber \(k=k_*\), with nonconstant transverse coordinate \(t\), the set \(Z_{k_*}=\{t:(k_*,t)\in Z\}\) has a limit point in \(T\). Analyticity in the single variable \(t\) then implies \(Z_{k_*}=T\). These implications use the wall arc from the actual physical continuation, with the known wall removed if one used quotients. [Remmert proper mapping theorem](https://www.math.uwo.ca/faculty/adamus/adamus_publications/AGI.pdf#page=28)

In particular, if for one \(t_*\in T\) and one \(k_{\rm good}\in K\) there is **no complex common zero in \(\overline D\)**, then the admissible match frequencies for arcs of this kind belong to a discrete subset of \(K\). Indeed \(\{k:(k,t_*)\in Z\}\) is a proper analytic subset of a connected one-dimensional domain. It is finite on compact subsets. In the focal chart one may use the lifted coordinate \(t=\log p\) and the vertical coordinate \(q\); finite \(q\)-fibers rule out a nontrivial arc with constant \(t\). Finite fibers follow, for instance, if at least one of \(F,G\) is nontrivial as a function of \(q\) in each fiber. Condition (1) already ensures that the two are not both identically zero there. [Parabolic log chart](polar-axis-log-monodromy.md#parabolic-coordinates-for-the-full-log-germ)

Thus finitely many such charts give a verified finite exceptional set on a compact frequency band, provided every possible matching patch in the band enters one of the charts in the stated way and each chart has its own side clearance and empty complex fiber. The empty fiber can be tested at \(k_{\rm good}=0\) by using \((U_0,V_d)\), when the chart hypotheses hold on a connected complex parameter region reaching zero. A certified positive lower bound of \(|U_0|+|V_d|\) on that compact fiber suffices.

Small-frequency physical uniqueness for strictly nested obstacles does not imply this complex empty-fiber condition. The projection concerns local possibly nonreal zeros and includes arcs that do not close into any physical wall. Even an interval of parameters with no real common zeros gives no such complex control. For example, \(F(k,t,z)=(1+ik)(z^2+1-k^2)\), \(G(k,t,z)=z^2+1-k^2\), have no real common zero for real \(|k|<1\) and have real nodal arcs for real \(k>1\), while their common complex projection is onto the whole base in a sufficiently large vertical disk on a bounded frequency region. The example is an analytic obstruction to the projection inference; it is not a scattering field. The static formula and the local criterion leave open verification of the required complex empty fibers and side clearance for an arbitrary fixed Laurent wall throughout its fold, middle, and known-pole regions.
