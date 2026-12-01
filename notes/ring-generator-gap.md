# The normalized parity generator gap for large near-circular rings

Use the [parity generator pencil](parity-generator-pencil.md) and denote its normalized off-diagonal norm by \(s_R\) at major radius \(R\). Put \(s_R=0\) if either axisymmetric parity trace space is zero. For the [exact double-resonant tuned family](exact-double-ring-tuning.md),
\[
                         s_R=O(R^{-1/2}) .
\]
In particular \(s_R\le1/2\) for all sufficiently large \(R\), at actual even and odd multiplicities \((2,2)\). The constant and the onset radius in this statement are implicit. The gap bound applies to the normalized pencil appearing in the fixed-frequency trace test.

More generally, take a compact set of concentric planar circle pairs with positive inner radius and positive separation, and a compact positive frequency band. For smooth mirror-preserving perturbations of the meridian graphs, \(s_R\to0\) as the major radius tends to infinity and the graphs approach that compact set in the smooth normal-graph topology. This assertion is uniform in the choice of reference pair and wavenumber, and uses the actual shell eigentraces at each wavenumber. No persistence of the multiplicities is required.

## The limiting pencil vanishes on its off-diagonal block

Let \(a<b\) be a planar concentric annulus and let \(E\subset\mathbb N\) be the finite set of polar angular orders supporting a Dirichlet eigenfunction at \(k^2\). A radial mode of order \(n\) exists precisely when
\[
             J_n(ka)Y_n(kb)-Y_n(ka)J_n(kb)=0 .
\]
Thus the change of a continuous argument of \(H_n^{(1)}\) from \(ka\) to \(kb\) is a multiple of \(\pi\). Adjacent orders never both satisfy this condition. Indeed the adjacent Wronskian gives
\[
 \operatorname{Im}\!\left(H_{n+1}^{(1)}(x)\overline{H_n^{(1)}(x)}\right)
             =-\frac{2}{\pi x}\qquad(x>0).
\]
The ratio \(H_{n+1}^{(1)}/H_n^{(1)}\) therefore has its continuous argument \(\delta_n(x)\) in \((-\pi,0)\). The ordinary Wronskian and Nicholson's positive integral give
\[
 \delta_n'(x)=\frac{2}{\pi x}\left(
     |H_{n+1}^{(1)}(x)|^{-2}-|H_n^{(1)}(x)|^{-2}\right)<0.
\]
In Nicholson's integral for the squared modulus the factor \(\cosh(2nt)\) strictly increases with \(n\) for \(t>0\), and \(K_0(2x\sinh t)>0\). Consequently \(\delta_n(kb)-\delta_n(ka)\in(-\pi,0)\), whereas two resonances would make it a multiple of \(\pi\). [NIST DLMF 10.5.2, adjacent Wronskian](https://dlmf.nist.gov/10.5.E2) · [NIST DLMF 10.9.30, Nicholson's integral](https://dlmf.nist.gov/10.9.E30)

On the outer planar circle the exterior Dirichlet-to-Neumann map is diagonal in polar Fourier modes: its eigenvalue of order \(n\) is \(k(H_{|n|}^{(1)})'(kb)/H_{|n|}^{(1)}(kb)\), using the outward disk normal. Its sign is the radial-derivative sign, opposite to the convention of the outward normal of the unbounded exterior. The planar boundary generator in the \(z\) direction is
\[
  {\cal D}^{P}_z g=\tau_z\,\partial_s g-b^{-1}\nu_z g-
                         \Lambda^{P}(\nu_z g),
\]
with arc length \(s\), unit tangent \(\tau\), and outward disk normal \(\nu\). Each term shifts the polar Fourier index by \(\pm1\). The trace space is supported on indices \(n\) with \(|n|\in E\). Two signed indices differing by one have absolute values differing by one, so the result above gives \(P_T{\cal D}_z^P|_T=0\). Thus the normalized planar off-diagonal norm is exactly zero, at every eigenvalue or combination of angular multiplicities. [Shen–Wang, radial versus exterior-normal convention, p. 1958, equations (2.11)–(2.12)](https://www.math.purdue.edu/~shen7/pub/SW_SINUM07.pdf#page=5)

## The physical three-dimensional generators on an axisymmetric trace

Let \(p=(x,z)\) be the meridian parameter, with physical cylindrical radius \(\rho=R+x\). At azimuth \(\varphi\), write \(\nu=(\nu_x,\nu_z)\) for the meridian outward normal and \(\tau=(\tau_x,\tau_z)\) for its unit tangent. Let \(\kappa\) be its signed curvature with the convention \(\kappa=b^{-1}\) on the outer circle. The sum of the principal curvatures on the revolved surface is
\[
                 H_R=\kappa+\frac{\nu_x}{R+x}.
\]
This follows by differentiating the normal along the meridian and along a parallel, where the azimuthal derivative contributes \(\nu_x/(R+x)\). Let \(\Lambda_R^{(m)}\) be the meridian exterior DtN map on the azimuthal \(m\) channel, with the physical outward obstacle normal. For an axisymmetric density \(g\), the three boundary generators are
\[
 \begin{aligned}
   {\cal D}_z g &= \tau_z\partial_sg-H_R\nu_z g-\Lambda_R^{(0)}(\nu_z g),\\
   {\cal D}_{x_1}g&=\cos\varphi\,{\cal D}_{\rho,R}g,\qquad
   {\cal D}_{x_2}g=\sin\varphi\,{\cal D}_{\rho,R}g,\\
   {\cal D}_{\rho,R}g&=\tau_x\partial_sg-H_R\nu_x g-\Lambda_R^{(1)}(\nu_x g).
 \end{aligned}
\]
The possible azimuthal derivative term in the tangential gradient vanishes on \(g\). Rotation symmetry and azimuthal reflection give the same order-one operator on the cosine and sine channels. If the surface inner product is divided by \(2\pi R\), an axisymmetric density has the meridian inner product with measure \((1+x/R)\,ds\). The horizontal two squared norms together are exactly one squared norm of \({\cal D}_{\rho,R}g\) in this meridian measure, since each contributes the factor \(1/2\). The \(z\)-generator acts in the axisymmetric space with no angular factor. This common factor in all forms has no effect on the value of \(s_R\). [Wall generator and normal convention](boundary-generators.md)

## The order-one DtN convergence

The [large-ring layer estimates](large-ring-kernel.md#three-estimates-uniform-down-to-small-meridian-separation) extend to each fixed azimuthal order \(m\) by inserting \(\cos(m\varphi)\) in the azimuthal integral. More precisely the conjugated single-layer kernel before its fixed \(1/(2\pi)\) factor becomes the same \(I_L(s)\) with \(a(u)\) replaced by
\[
             a_m(u)=(1-u^2)^{-1/2}T_m(1-2u^2),\qquad u=t/L .
\]
Here \(T_m\) is the Chebyshev polynomial and \(L\) is the diameter parameter in the cited kernel formula. The cosine weight arises by pairing the two azimuthal preimages under \(t=L\sin(\varphi/2)\). On the first half of the integral one has \(a_m-1=O_m(u^2)\) and \(a'_m=O_m(u)\). Near the endpoint the former absolute bounds for \(a,a'\) continue to bound \(a_m,a_m'\), up to constants depending on fixed \(m\). Differentiating in \(L\) after substituting \(t=Lu\) leaves \(a_m(u)\) fixed. Thus the three estimates for \(I_L-I_\infty,\partial_s(I_L-I_\infty),\partial_L I_L\) hold as written. The source-normal formula for the double layer stays the same, as the azimuthal phase is independent of the meridian source coordinates. Its exterior jump \(+\frac12I\) and the logarithmic diagonal bound yield the same uniform \(C\)-operator convergence for the combined-field equation, including order \(m=1\).

For meridian graphs tending smoothly to a limiting circle and \(k_R\to k_*>0\), pull all boundary integral operators back to the same polar chart. The planar combined-field operators are continuous there in \(C\)-operator norm: near the diagonal the uniform integrable bound is \(C(1+|\log|p-q||)\), and off that diagonal the kernels converge uniformly. A common planar inverse bound follows by invertibility and norm perturbation. Consequently the exterior solution with smoothly convergent meridian Dirichlet data converges uniformly near any fixed exterior curve separated from the limiting circle, in both fixed channels \(m=0,1\). [Combined operator convergence and exterior uniqueness](large-ring-kernel.md#operator-and-physical-trace-convergence)

To recover the **normal derivative on the wall**, multiply the meridian exterior field by \(w_R^{1/2}\), where \(w_R=1+x/R\). Its equation in fixed meridian coordinates is
\[
 \left(\partial_x^2+\partial_z^2+k_R^2+
                        \frac{1/4-m^2}{(R+x)^2}\right)\widehat u_R=0.
\]
On a neighborhood of the separated observation curve, interior estimates for the equation of the difference improve convergence to every fixed Sobolev order on a smaller neighborhood. Choose that curve to be a thin outer parallel circle about the limiting disk. The collar between it and the actual outer meridian has first Dirichlet eigenvalue strictly above the frequency band if the collar is thin enough, uniformly for large \(R\); this follows from the radial Poincaré inequality and smooth pullback. The added potential is \(O(R^{-2})\), so the zero-boundary inverse on the collar is uniformly bounded. Pull the collar back smoothly, lift the convergent Dirichlet data on both its boundaries, and apply the Dirichlet \(H^2\) estimate. This gives \(H^2\) convergence and hence strong \(L^2\) convergence of the normal trace after undoing the gauge. The gauge adds only the vanishing term \(-\nu_x\widehat u_R/(2(R+x))\) inside the factor \(w_R^{-1/2}\). The thin exterior collar is distinct from the resonant physical shell. [Collar recovery for physical Neumann traces](double-ring-physical-traces.md#transferring-the-probes-and-the-lower-bound)

## Passing to the gap, including split or vanishing modes

The axisymmetric shell operator has the same gauge with \(m=0\). At a smooth limit of strictly nested circles the meridian shell modes satisfy a uniform reverse normal-trace bound
\[
  \|v_R\|_{L^2(\Omega_R,w_R\,dx\,dz)}
       \le C\|\partial_\nu v_R\|_{L^2(\Gamma_R,w_R\,ds)}
\]
on the actual eigenspace at the tested \(k_R^2\). Otherwise take mass-one modes with outer normal traces tending to zero. After gauge and smooth pullback they have uniform Dirichlet elliptic bounds in each fixed Sobolev order. A subsequence converges in \(L^2\) and in every fixed smooth norm, and gives a nonzero planar eigenfunction with both outer Cauchy data zero. Cauchy uniqueness on the outer circle gives a contradiction. Thus shell trace vectors bounded in the normalized surface \(L^2\) norm are precompact after pullback in every fixed smooth norm. Their limits are planar Dirichlet shell traces at the limiting frequency. This proof also applies to complex trace vectors and to each parity separately.

Suppose \(s_{R_j}\not\to0\) along a sequence of the stated smooth near-circle limits. Pass to a subsequence with a limiting circle pair and frequency in the compact parameter set. The form definition of \(s_{R_j}\) supplies one trace in each actual parity, with each trace normalized to have squared \(A_\pm\)-norm one and mixed \(B_z\)-pairing bounded away from zero. Since \(A_\pm\ge k_-^2 I\), both traces are bounded in normalized surface \(L^2\). The preceding compactness and the two DtN convergences show that both traces and their three generator forms converge to the planar ones, with the horizontal components combined as above. In particular the limiting mixed \(B_z\)-pairing would be nonzero. This contradicts the exact planar Fourier shift test. Empty sectors already have \(s_R=0\) by convention, and a reduction in dimension of any other sector requires no extra step. The sequence argument gives the stated uniform assertion over the compact set.

## A power bound on the tuned branch

For the tuned family the meridian graphs and \(k_R\) depend analytically on \(1/R\), so all their fixed smooth seminorm differences from the reference are \(O(R^{-1})\). The common-domain Riesz frames converge at that rate in \(H^2\) by analyticity of the \(L^2\)-to-graph-norm resolvent. Subtracting the eigen-equations on the fixed annulus and applying the higher-order Dirichlet estimates gives \(O(R^{-1})\) in every fixed Sobolev norm. In particular outer normal trace bases converge at that rate in every fixed smooth norm. Their limiting outer trace Gram matrices are nonsingular by Cauchy uniqueness, so orthonormalizing the traces in the normalized surface inner product preserves the rate. [Analytic frame and quantitative tuning](exact-double-ring-tuning.md#the-physical-gauge-and-exact-spectral-blocks)

For these bases, the combined-field operator difference from the reference planar operator is \(O(R^{-1/2})\). The three kernel estimates give this rate relative to the same planar curve. The remaining planar modulation by the small curve and frequency changes is \(O(R^{-1})\): the single-layer distance ratio is \(1+O(R^{-1})\) even near the diagonal, while the double-layer normal numerator \(\nu_q\cdot(q-p)\) and its perturbation are respectively \(O(|p-q|^2)\) and \(O(R^{-1}|p-q|^2)\) in polar coordinates by Taylor's formula. These estimates with the logarithmic singularity give the claimed operator norm bound. The inverse identity gives the same rate for the combined density and the field near the fixed exterior curve. Subtracting the two gauged equations in that neighborhood and then in the pulled-back thin collar preserves the \(O(R^{-1/2})\) rate in the \(L^2\) wall Neumann data, because the coefficient and inner Dirichlet data errors are \(O(R^{-1})\) in the needed smooth norms. Thus all finite generator forms converge at that rate. In particular \(M_z=O(R^{-1/2})\) on the tuned trace space because its planar limit vanishes. The positive lower bound \(A_\pm\ge k_-^2 I\) then gives \(s_R=O(R^{-1/2})\). This is a power estimate with fixed but unenclosed constants, rather than a computed numerical onset radius.
