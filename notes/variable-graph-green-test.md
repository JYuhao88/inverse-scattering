# Testing a divided near-wall trace by Green's identity

Let \(h=k^{-1}\) be the semiclassical parameter. In boundary normal coordinates \(X(q,r)=p(q)+r\nu(q)\), write the Euclidean metric as \(dr^2+g_r(q)\), with coordinate volume density \(J(q,r)\). Assume the charts are uniformly smooth and nondegenerate. Let \(E_h\) be smooth up to the inner wall \(r=0\), with
\[
 E_h(q,0)=0,\qquad P_h=h^2\Delta+1,\qquad P_hE_h=O(h^N)
\]
in the fixed chart for an arbitrarily large chosen \(N\). Assume an \(h\)-polynomial local \(L^2\) bound on \(E_h\). In a slab bounded away from \(r=0\), suppose both nearly normal covector cones are absent from its semiclassical wavefront set, uniformly for the family. The slab, cones and orders needed below can be fixed in advance. Perturbing the chart and the graph with uniformly bounded finite smooth norms preserves the construction.

Take a fixed compactly supported smooth cap test \(\chi(q)\), and a positive graph \(r=g(q)\) with \(g\to0\) in \(C^\infty\). Let \(\psi(q)\) be real smooth with small tangential differential and uniformly bounded derivatives. In the scattering application, \(\psi(q)=d\cdot X(q,g(q))\), with the cap chosen near the upstream normal point. Then, on a possibly smaller cap and with the fixed slab taken sufficiently near the wall,
\[
 \int\chi(q)e^{-i\psi(q)/h}\frac{E_h(q,g(q))}{g(q)}\,dq=O(h^L)
\]
for any prescribed \(L\) by taking the PDE and wavefront estimates to sufficiently high order. The constant uses finitely many uniform seminorms of the chart, graph and phase. In particular it is independent of the smallest positive value of \(g\) on the cap.

## Exact cancellation at the moving graph

By the fundamental theorem of calculus it suffices to bound, uniformly for \(t\in[0,1]\),
\[
 \int \beta(q)\,\partial_rE_h(q,b(q))\,dq,\qquad
 b=tg,\qquad \beta=\chi e^{-i\psi/h}.
\]
Work in the slab **above** the graph \(r=b(q)\), so \(t=0\) is an ordinary boundary case of the same calculation. On that graph let \(F_b(q)=F(q,b(q))\), let \(b^j=g_b^{j\ell}\partial_\ell b\), and put \(D=1+g_b^{j\ell}(\partial_j b)(\partial_\ell b)\). The lower outward normal derivative times surface measure is
\[
 \partial_\nu F\,dS
   =J(q,b)\bigl[-D\,(\partial_r F)_b+b^j\partial_j F_b\bigr]\,dq .
\]
The term \(\partial_j F_b\) is the derivative of the restriction to the graph. Choose the complex test \(V_h\) with graph Cauchy data
\[
 \begin{split}
 V_b&=-\frac{\beta}{J(q,b)D},\\
 J(q,b)\bigl[-D\,(\partial_r V_h)_b+b^j\partial_j V_b\bigr]
    &=-\partial_j\bigl(J(q,b)b^j V_b\bigr).
 \end{split}
\]
An integration by parts in \(q\) in the lower Green form, with no complex conjugation, now gives exactly
\[
 \int_{\mathrm{graph}}\left(V_h\partial_\nu E_h-E_h\partial_\nu V_h\right)dS
   =\int \beta(\partial_rE_h)_b\,dq.
\]
The choice of conormal data cancels the \(E_b\) term, including the contribution of the moving graph slope. This identity uses no estimate for the restriction of the wavefront set to the graph.

## A dual WKB test from two transverse roots

Both \(V_b\) and \(h(\partial_rV_h)_b\) are \(e^{-i\psi/h}\) times smooth bounded amplitudes with common compact support in the cap. The latter amplitude has a constant and an \(h\)-linear term. There are two real eikonal phases \(\phi_\pm\) extending \(-\psi\) from the graph, with \(|d\phi_\pm|=1\), of opposite uniformly transverse normal momenta. The graph slopes and the tangential phase derivatives are small, so the two normal roots are separated from zero and from one another. The ordinary characteristic construction solves the eikonal and the successive transport equations on a common short fixed collar, uniformly in \(t\) and the graph. Their rays and transported supports remain inside a larger cap and inside the corresponding nearly normal cones up to the chosen slab. This follows from the inverse function theorem for the two initial ray maps, whose normal speeds at the graph are bounded away from zero.

To match the Cauchy data, use the sum of the WKB solutions for the two phases. At order \(j\), let \(a_{\pm,j}\) denote their transport amplitudes. Their initial values solve the two linear equations
\[
 \begin{split}
 a_{+,j}+a_{-,j}&=B_j,\\
 i(\partial_r\phi_+)a_{+,j}+i(\partial_r\phi_-)a_{-,j}
    &=C_j-\partial_r a_{+,j-1}-\partial_r a_{-,j-1}
 \end{split}
\]
on the graph, with previous terms zero at order \(j=0\). Here \(B_j,C_j\) are the coefficients of the desired two Cauchy data after removing their common phase, and the earlier amplitude derivatives are known from transport. The determinant is bounded away from zero by transversality. By construction the trace is exact, and the error in the normal derivative can be made \(O(h^M)\) for arbitrary chosen \(M\), with the same bound for finitely many scaled derivatives. Make that datum exact too by adding the normal derivative error times \((r-b(q))\eta(r-b(q))\), with \(\eta=1\) near zero and compactly supported below the upper cutoff slab. This correction contributes \(O(h^M)\) to the scaled PDE residual. It avoids requiring a separate trace bound for \(E_h\).

The amplitudes have compact transverse support propagated from the cap test. They can be extended by zero beyond the transported support inside the ray-chart domain. Thus no lateral cutoff on an active ray is needed. Multiply the summed test by a smooth upper cutoff of \(r\) which is one below the slab and vanishes across it. The desired graph data remain exact. The resulting \(P_hV_h\) consists of an arbitrarily small smooth error and the upper commutator term. The latter is supported in the fixed interior slab with semiclassical momenta close to \(d\phi_\pm\).

## Estimate and scattering application

Green's identity above the graph with no upper or lateral boundary contribution gives
\[
 h^2\int\beta(\partial_rE_h)_b\,dq
     =\int_{r\ge b}\left(V_h P_hE_h-E_hP_hV_h\right)dx .
\]
The first term and the smooth small part of the second are controlled by the uniform polynomial norms and the chosen residual orders. For the remaining upper commutator insert a semiclassical cutoff equal to one near its two phase graphs. The discarded part of the commutator is \(O(h^\infty)\) by nonstationary phase, uniformly for the smooth phase family. Its transpose applied to \(E_h\) is \(O(h^\infty)\) by the wavefront hypothesis, using both signs because the pairing is bilinear. Take the residual orders large enough to absorb the displayed factor \(h^2\). This proves the estimate uniformly even as \(t\to0\). No normal-frequency extension of \(E_h\) through the actual wall is used.

For the convex scattering application, take \(E_h\) to be the scattered field minus the reflected Dirichlet WKB sum in a fixed illuminated cap. That sum has the exact scattered wall trace. It can be Borel summed with thresholds chosen uniformly from the coefficient bounds for the family. Alternatively one uses a finite transport sum and requests the finite microlocal remainder order needed in the Green estimate. Its leading reflected amplitude on the central normal is \(A(q_0,r)=\det(I+2rS(q_0))^{-1/2}\), with \(S=d\nu\). Uniform positive curvature, smooth dependence and a sufficiently small near-normal cap give \(1-A(q,r)\ge c r\) there. The finite higher transport coefficients vanish at \(r=0\), so their divided contributions are \(O(h)\). The required local polynomial bound follows from the exterior cutoff resolvent with a smooth lifting of the boundary data. Only **nearly normal** wavefront exclusion in the fixed interior slab is needed. Incoming covectors traced backward there reach incoming infinity, where an outgoing field has no wavefront. Outgoing covectors traced backward meet the illuminated cap transversely, and the homogeneous remainder trace relates outgoing and incoming covectors by ordinary transverse Dirichlet reflection. They then reach incoming infinity. These statements can be implemented using the interior propagation estimate and the hyperbolic factorization into the two roots of the principal normal symbol in the cap. All trajectories used stay a fixed distance from glancing in boundary phase space; their parameters and the estimates can be chosen uniformly on converging convex charts. A local reflected WKB sum can be cut off above the testing slab, with the cutoff residual on outgoing rays, and on a larger cap away from the reflected ray segments used here.

At a matched outer graph \(r=g(q)\) the inner total field is zero. After demodulating by its incident phase, the real part of its leading incident-plus-reflected contribution divided by \(g\) is
\[
 \frac{1-A(q,g(q))\cos((\phi_{\rm ref}(q,g(q))-\psi(q))/h)}{g(q)}
 \ \ge\ \frac{1-A(q,g(q))}{g(q)}\ \ge\ c .
\]
Testing against nonnegative nonzero \(\chi\) contradicts the higher transport \(O(h)\) and the Green estimate for \(E_h\). This supplies the near-wall test without pointwise control in glancing directions or a lower bound on the local wall gap.
