# Uniform reduction of the large-ring layer kernels

Let \(\Gamma\) be a fixed smooth compact planar meridian boundary in coordinates \(p=(x,z)\). Translate it to physical cylindrical radius \(\rho_p=R+x>0\) and revolve it about the \(z\)-axis. Assume the planar and revolved exterior problems have connected exteriors. We consider the axial incidence \(e^{ikz}\) and \(k\in[k_-,k_+]\) with \(0<k_-\le k_+<\infty\). The axial fields and the combined-field density are rotation invariant by uniqueness. All estimates below are uniform on this frequency band, for source and target meridian coordinates in fixed compact sets. In particular they include the operator diagonal limit on \(\Gamma\).

## Exact kernels and the outgoing planar limit

For \(q=(y,w)\), set \(s=|p-q|\), \(L=2\sqrt{(R+x)(R+y)}\), and \(a(u)=(1-u^2)^{-1/2}\). Define
\[
 I_L(s)=\int_0^L\frac{e^{ik\sqrt{s^2+t^2}}}{\sqrt{s^2+t^2}}a(t/L)\,dt,
 \qquad
 I_\infty(s)=\int_0^\infty\frac{e^{ik\sqrt{s^2+t^2}}}{\sqrt{s^2+t^2}}\,dt .
\]
The second integral is improper. In the angular average of the three-dimensional kernel \(\Phi_3=e^{ikr}/(4\pi r)\), the distance squared is \(s^2+L^2\sin^2(\phi/2)\) and the source area element is \((R+y)\,d\phi\,ds_q\). The substitution \(t=L\sin(\phi/2)\), splitting the azimuth into two symmetric halves, gives the planar single-layer kernel \(A_R=(2\pi)^{-1}\sqrt{(R+y)/(R+x)}\,I_L(s)\). Conjugating the meridian operators by multiplication by \(\sqrt{1+x/R}\) reduces this to
\[
 K_R(p,q)=\frac1{2\pi}I_L(s).
\]
With \(t=s\sinh v\), the limit is \(K_\infty(p,q)=\frac i4 H_0^{(1)}(ks)=\Phi_2(p,q)\). The integral representation of the Hankel function first applies at \(\operatorname{Im} k>0\). For \(k\) approaching the positive real axis from above, integration by parts on \(t\ge T\) bounds the tail by \(C/T\) uniformly. On the compact initial interval use dominated convergence at each \(s>0\). This proves the specified outgoing boundary value. [Hankel integral representation](https://dlmf.nist.gov/10.9.E10)

For the double layer the physical meridional normal \(\nu_q\) differentiates the source point without differentiating its area element. Before conjugation the kernel is
\(\partial_{\nu_q}A_R-(\nu_{q,y}/(R+y))A_R\), where \(\nu_{q,y}\) denotes the horizontal component of the planar normal. Differentiating the square-root conjugation factor therefore gives the exact conjugated double-layer kernel
\[
 B_R(p,q)=\partial_{\nu_q}K_R(p,q)
      -\frac{\nu_{q,y}}{2(R+y)}K_R(p,q).                     \tag{1}
\]
The limiting kernel is \(\partial_{\nu_q}\Phi_2\). Formula (1) is for the integral kernel off the diagonal. The exterior double-layer jump is \(+\tfrac12 I\) with the outward solid normal, unchanged under conjugation. For the boundary integral itself one may average in azimuth before integrating in meridian arclength, since the smooth three-dimensional surface double-layer kernel has an integrable weak singularity. [Exterior combined-layer convention and solvability](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=10)

## Three estimates uniform down to small meridian separation

Fix \(S>0\). Uniformly for \(0<s\le S\) and all sufficiently large \(L\),
\[
 |I_L-I_\infty|\le C L^{-1/2},\qquad
 |\partial_s(I_L-I_\infty)|\le C L^{-1},\qquad
 |\partial_L I_L|\le C L^{-1/2}.                            \tag{2}
\]
Set \(r=\sqrt{s^2+t^2}\), and choose fixed \(T>\max(1,S)\). On \(t\ge T\), the derivative of \(kr\) is at least \(k_-/\sqrt2\). Its second derivative is \(ks^2/r^3=O(t^{-3})\). Thus a single integration by parts there costs a constant times the amplitude at the endpoints, its integrated absolute derivative, and its absolute integral weighted by \(t^{-3}\).

For the first estimate, on \([0,L/2]\) compare the two integrands directly. There \(a(t/L)-1\le Ct^2/L^2\) and \(\partial_t a(t/L)\le Ct/L^2\). The difference on \([0,T]\) is \(O(L^{-2})\) by the absolute bound \(t^2/r\le t\). On \([T,L/2]\) the difference amplitude \((a(t/L)-1)/r\) is \(O(t/L^2)\) and its derivative is \(O(L^{-2})\), giving \(O(L^{-1})\) by integration by parts. The infinite tail from \(L/2\) is also \(O(L^{-1})\) by the same argument with amplitude \(1/r\).

For the remaining finite tail, on \([L/2,L-1]\) use
\[
 \frac{a(t/L)}{r}\le C L^{-1/2}(L-t)^{-1/2},
 \qquad
 \left|\partial_t \frac{a(t/L)}r\right|
 \le C L^{-1/2}(L-t)^{-3/2}.
\]
The derivative bound follows from \(a(t/L)\le C\sqrt{L/(L-t)}\), \(|\partial_t a(t/L)|\le C\sqrt L(L-t)^{-3/2}\), and \(r\ge L/2\). Integration by parts gives \(O(L^{-1/2})\). On \([L-1,L]\) the first bound is integrable and yields the same order without integration by parts. This proves the first estimate. It also explains why the endpoint where the two azimuthal branches meet cannot be treated as a bounded density.

For the second estimate, the differentiated unweighted integrand has modulus at most \(s/r^3+k_+s/r^2\). On \([0,L/2]\) multiply this by \(Ct^2/L^2\). The \(r^{-2}\) term contributes \(O(L^{-1})\) because \(t^2/r^2\le1\). For the \(r^{-3}\) term use \(st^2/r^3\le1\), which also gives \(O(L^{-1})\) without a small-\(s\) logarithm: the comparison integrand on the whole initial interval is at most \(C(1+k_+S)/L^2\), for **every** \(0<s\le S\). No differentiation at \(s=0\) is used. On the finite tail the differentiated integrand is \(O(L^{-2})a(t/L)\), whose integral is \(O(L^{-1})\). The infinite differentiated tail has the same bound by absolute integration. The differentiation is justified for \(s>0\) by absolute convergence of the differentiated infinite integral, locally uniformly in \(s>0\).

For the last estimate write \(t=Lu\) before differentiating. The integration endpoints are then fixed and the exact derivative for \(s>0\) is
\[
 \partial_L I_L(s)
   =\frac1L\int_0^L e^{ikr}
              \left(\frac{s^2}{r^3}+\frac{ik t^2}{r^2}\right)a(t/L)\,dt .
\]
The absolute integral of the \(s^2/r^3\) term is \(O(1)\). On the initial half use \(\int_0^\infty s^2(s^2+t^2)^{-3/2}\,dt=1\), and on the final half use \(r\ge L/2\) and \(\int_0^L a(t/L)\,dt=\pi L/2\). For the second term the integral on \([0,T]\) is \(O(1)\), and on \([T,L/2]\) it is \(O(1)\) by integration by parts with amplitude \((t^2/r^2)a(t/L)\). There the derivative of \(t^2/r^2\) is \(O(t^{-3})\), and the integrated derivative of \(a\) is bounded. On \([L/2,L-1]\) the amplitude is \(O(\sqrt L(L-t)^{-1/2})\) and its derivative is \(O(\sqrt L(L-t)^{-3/2})\), giving an integral \(O(\sqrt L)\). The final unit interval gives \(O(\sqrt L)\) by absolute integration. Dividing by \(L\) proves the last estimate in (2).

## Operator and physical trace convergence

On the compact meridian sets, \(L\) is comparable to \(R\), \(|\partial_{\nu_q}s|\le1\) for \(p\ne q\), and \(\partial_{\nu_q}L=L\nu_{q,y}/(2(R+y))=O(1)\). Moreover \(|I_\infty(s)|\le C(1+|\log s|)\), by integrating \(1/r\) on \([0,T]\) and using the oscillatory tail bound on \([T,\infty)\). Therefore (1) and (2) yield
\[
 \begin{aligned}
 |K_R-\Phi_2|&\le C R^{-1/2},\\
 |B_R-\partial_{\nu_q}\Phi_2|&\le C R^{-1/2}
                         + C R^{-1}(1+|\log |p-q||).
 \end{aligned}                                             \tag{3}
\]
The logarithm is uniformly integrable over the source curve for \(p\in\Gamma\). Locally the chord distance is comparable to arclength distance by smoothness; away from the diagonal use compactness. Hence the full conjugated combined-field operator \(\tfrac12 I+B_R-i\eta K_R\) converges to the planar outgoing one in \(C(\Gamma)\) operator norm at rate \(O(R^{-1/2})\), for a fixed nonzero real \(\eta\). The invertible planar operator and its inverse vary continuously with \(k\), so the inverse norms are bounded on the prescribed compact band. The norm perturbation lemma gives a uniform inverse for large \(R\), and the inverse identity gives the same convergence rate for the solutions with their corresponding transformed right hand sides. The latter are \(-\sqrt{1+x/R}\,e^{ikz}\), converging uniformly to \(-e^{ikz}\) at rate \(O(R^{-1})\).

On a compact observation meridian curve strictly outside the planar inner obstacle, the source separation has a positive minimum. The same estimates give uniformly convergent combined potentials there, and multiplication back by \(1/\sqrt{1+x/R}=1+O(R^{-1})\) gives convergence of the physical three-dimensional total trace to the planar total trace at rate \(O(R^{-1/2})\). This comparison concerns total fields near the translated meridian. No identification of the three- and two-dimensional far-field normalizations is needed. For a strictly enclosing fixed comparison meridian, if its planar trace is nonzero at every frequency on the band, continuity and compactness give a positive minimum of the trace supremum norm. The large-ring comparison then cannot have the same three-dimensional far field: that would force its inner total field to vanish on the comparison wall.
