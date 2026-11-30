# Directional far fields in the large-ring limit

Let \(T\subset\mathbb R^2\) be a fixed bounded smooth planar obstacle in meridian coordinates \((x,z)\). Translate \(T\) to cylindrical radius \(R+x\) and revolve it about the vertical axis. Assume the planar and revolved obstacles have connected exteriors. Use incidence \(e^{ikz}\) in both dimensions and \(k\in K=[k_-,k_+]\Subset(0,\infty)\). The normalizations are
\[
 u_2^s(r\xi)=r^{-1/2}e^{ikr}(A_2(\xi)+O(r^{-1})),\qquad
 u_R^s(r\omega)=r^{-1}e^{ikr}(A_R(\omega)+O(r^{-1})).
\]
The observation distance \(r\) is separate from the ring radius \(R\). Put \(s=\sin\theta,\ c=\cos\theta\) for the three-dimensional polar angle \(\theta\). By axial invariance \(A_R\) depends only on \(\theta\). On every compact polar interval in \(0<\theta<\pi\),
\[
 \boxed{\quad
 A_R(\theta)=\sqrt{\frac R{s}}\left[
      e^{-ikRs} A_2(s,c)-i e^{ikRs} A_2(-s,c)\right]+O(1).
 \quad}                                                               \tag{1}
\]
The error is uniform on that interval and on \(K\). Apply the same formula to a difference of the far fields of two fixed meridians at a common ring radius and frequency.

## The two azimuthal stationary contributions

Use the unnormalized combined layer \(\mathcal D-i\eta\mathcal S\) with a fixed real \(\eta\ne0\). Denote the densities by \(\mu_2(q)\) and \(\mu_R(q)\) in the same meridian arclength coordinate \(q=(x,z)\), and denote the planar outward normal by \((\nu_x,\nu_z)\). Conjugation by \(\sqrt{1+x/R}\) in the kernel comparison gives \(\|\mu_R-\mu_2\|_\infty=O(R^{-1/2})\) also for these unconjugated densities. [Uniform combined-field density convergence](large-ring-kernel.md#operator-and-physical-trace-convergence)

At an observation azimuth fixed to zero, the 3D far-field layer formula is
\[
 \frac1{4\pi}\int_{\partial T}(R+x)e^{-ikcz}\mu_R(q)
 \int_0^{2\pi} e^{-ik(R+x)s\cos\varphi}
       [-ik(s\nu_x\cos\varphi+c\nu_z)-i\eta]\,d\varphi\,ds_q.
 \tag{2}
\]
The factor \(R+x\) is the surface Jacobian. The planar formula at \(\xi\in S^1\) is
\[
 A_2(\xi)=\frac{e^{i\pi/4}}{\sqrt{8\pi k}}
       \int_{\partial T}e^{-ik\xi\cdot q}
            [-ik\xi\cdot\nu-i\eta]\mu_2(q)\,ds_q.
 \tag{3}
\]
The planar constant follows from \(\Phi_2=(i/4)H_0^{(1)}\); the 3D one comes from \(\Phi_3=e^{ikr}/(4\pi r)\). [Outgoing Hankel asymptotic and its constant](https://dlmf.nist.gov/10.17.E5)

The phase \(-\cos\varphi\) has Hessian \(+1\) at \(0\) and \(-1\) at \(\pi\). Their stationary contributions have factors \(e^{i\pi/4}\sqrt{2\pi/[k(R+x)s]}\) and \(e^{-i\pi/4}\sqrt{2\pi/[k(R+x)s]}\), respectively. Substitution into (2) gives the two integrands in (3) with \(\xi=(s,c)\) and \(\xi=(-s,c)\). The second constant differs by \(e^{-i\pi/2}=-i\). In both terms \(\sqrt{R+x}\) may be replaced by \(\sqrt R\) with \(O(R^{-1/2})\) error on a fixed polar interval. The stationary phase remainder after multiplication by \(R+x\) is \(O(R^{-1/2})\); replacing \(\mu_R\) by \(\mu_2\) costs \(O(1)\), proving (1). Direct verification of the same remainder is available from \(\int_0^{2\pi}e^{-it\cos\varphi}d\varphi=2\pi J_0(t)\) and \(\int_0^{2\pi}\cos\varphi\,e^{-it\cos\varphi}d\varphi=-2\pi iJ_1(t)\), followed by the fixed-order asymptotics. [Bessel integral](https://dlmf.nist.gov/10.9.E1) · [Large positive argument expansions](https://dlmf.nist.gov/10.17.E3)

## A fixed measurement aperture

Let \(\Delta A_R\) and \(\Delta A_2\) denote the complex far-field differences for a pair. On any fixed interval \(I\Subset(0,\pi)\), with both endpoints allowed on opposite sides of the equator, one has
\[
 \frac1{2\pi R}\int_{\theta\in I}|\Delta A_R|^2\,dS
   = \int_I\!\left[|\Delta A_2(s,c)|^2+|\Delta A_2(-s,c)|^2\right]\,d\theta
        +O(R^{-1/2}) .                                                 \tag{4}
\]
Indeed \(dS=s\,d\theta\,d\varphi\), so the prefactor \(R/s\) in (1) cancels exactly after division by the circumference. The interference term is the real part of the integral of \(i e^{-2ikR\sin\theta}\Delta A_2(s,c)\overline{\Delta A_2(-s,c)}\), times two. The amplitude has uniformly bounded first angular derivatives by (3). The only possible stationary angle is \(\pi/2\), with nondegenerate second derivative. Its \(R^{-1/2}\)-neighborhood costs \(O(R^{-1/2})\) by absolute integration. Integrate by parts outside that neighborhood, using \(|\cos\theta|\gtrsim|\theta-\pi/2|\) and the uniform positive lower bound on \(k\); the endpoint and differentiated denominator contributions are of the same order. Thus the equator is included in (4). For an azimuthal interval of length \(\ell\), the right side of (4) is simply multiplied by \(\ell/(2\pi)\).

If \(\Delta A_2\) is nonzero for each \(k\in K\), the right-hand integral in (4) has a strictly positive minimum on \(K\) for every nondegenerate \(I\Subset(0,\pi)\). The planar far field is analytic in observation angle by its compact boundary integral, and the direct density depends continuously on \(k\). Any fixed nonempty open aperture \(U\subset S^2\) contains an angular rectangle with such a polar interval, away from the poles. Consequently
\[
 \|\Delta A_R(k,\cdot)\|_{L^2(U)}\ \ge\ c_U\sqrt{R}
\]
uniformly for \(k\in K\) and all sufficiently large \(R\). A single fixed observation angle can retain oscillating interference. On polar intervals the two complex planar profiles can also be recovered as weak limits by multiplying \(\sqrt{s/R}\,A_R\) by \(e^{ikRs}\) or \(i e^{-ikRs}\), respectively. The other term is weakly zero by the same angular integration estimate and density of smooth tests.

## Total energy and the polar caps

Take a fixed smooth enclosing planar curve \(\Gamma'\) separated from both meridians, and let \(\Gamma'_R\) be its revolution. For the outgoing difference \(w_R\) of the two scattered fields, Green's identity gives
\[
 k\int_{S^2}|\Delta A_R|^2\,dS
      =\operatorname{Im}\int_{\Gamma'_R}\overline{w_R}\,\partial_\nu w_R\,dS .
\]
The annulus used in this identity is the region between the enclosing torus and a distant sphere. The analogous identity in the plane has \(k\int_{S^1}|\Delta A_2|^2\,d\sigma\) on the left. The radial derivatives of the two outgoing expansions give the respective sphere and circle flux factors \(k\).

To pass to the meridian limit on \(\Gamma'\), first use the separated kernel estimates on a slightly thicker fixed neighborhood of \(\Gamma'\). They give \(C^0\) convergence at rate \(O(R^{-1/2})\). The weighted field \(W_R=\sqrt{1+x/R}\,w_R\) solves
\[
 (\Delta_{x,z}+k^2)W_R=-\frac{W_R}{4(R+x)^2}.
\]
Therefore \(W_R-w_2\), with \(w_2\) the planar scattered difference, satisfies the fixed-coefficient planar Helmholtz equation with an \(O(R^{-2})\) source there. The interior \(W^{2,p}\) estimate for \(p>2\) and Sobolev embedding upgrade \(C^0\) convergence to \(C^1\) on a smaller neighborhood of \(\Gamma'\), uniformly in \(k\). Undoing the weight preserves the rate. A meridional normal gives the exact physical normal derivative on the torus, and its area measure is \((R+x)d\varphi\,ds\). Dividing the flux by \(2\pi R\) thus gives
\[
 \frac1{2\pi R}\int_{S^2}|\Delta A_R|^2\,dS
     =\int_{S^1}|\Delta A_2|^2\,d\sigma+O(R^{-1/2}) .                    \tag{5}
\]
This verifies the normalization using the entire sphere. Subtracting (4) over \([\delta,\pi-\delta]\) from (5) bounds the combined normalized polar-cap energy in the limit by \(C\delta\), uniformly on \(K\). Hence the normalized data cannot lose energy into shrinking polar caps, and (4) extends as a limiting statement to intervals with a polar endpoint. Independently, the \(J_0,J_1\) bounds in (2) give \(|A_R(\theta)|\le C R(1+R\sin\theta)^{-1/2}\), so the normalized energy of those two caps is \(O(\delta)\) uniformly for large \(R\). [Physical trace convergence](large-ring-kernel.md#operator-and-physical-trace-convergence)
