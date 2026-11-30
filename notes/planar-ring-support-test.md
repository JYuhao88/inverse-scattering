# A uniform planar support test for large-ring sections

Let \(C_i\Subset C_o\) be smooth bounded planar sections in coordinates \((x,z)\), with axial plane wave \(p_k=e^{ikz}\). The sections can range over sufficiently small, independent smooth radial-graph perturbations of concentric circles of nominal radii \(a,b\) satisfying
\[
0<a_*\le a<b\le b^*,\qquad b-a\ge d_*>0.
\]
For the revolved application require the perturbations to be even under \(z\mapsto-z\). All constants below are uniform over this family. The same proof works locally near any compact, separated family of smooth strictly convex mirror-symmetric seed sections with distinct planar far fields at each positive \(k\). Concentric circles and confocal ellipses are examples. [Planar uniqueness for the two seed families](large-ring-trace-gap.md#why-the-planar-ellipses-separate-one-plane-wave)

## A nonzero demodulated average on a prescribed outer patch

Let \(u_i\) be the physical planar total field of \(C_i\), and let \(g_i=\partial_\nu u_i\) for the normal into the exterior. On the rightmost outer patch write the wall \(P(z)=(X(z),z)\), with its support point at \(z=0\) under mirror symmetry. There are fixed \(\ell,\Delta,B>0\) such that for \(|z|\le\ell\), every \(y=(y_x,y_z)\in\partial C_i\) satisfies
\[
X(z)-y_x\ge\Delta,\qquad |z-y_z|\le B.
\]
To see uniformity, the nominal support gap is at least \(d_*\) and the implicit graph charts near the rightmost points are uniform on the compact nominal family. A fixed small \(C^2\) perturbation retains a positive support gap and a uniformly regular strictly convex chart. Mirror symmetry and strict convexity put the unique support point on \(z=0\), with \(X'(0)=0\). Decrease \(\ell\) so that \(|X'(z)|\le\gamma/2\), where
\[
\gamma=1-\frac{B}{\sqrt{B^2+\Delta^2}}>0 .
\]
For every \(y\) the distance \(d(z,y)=|P(z)-y|\) satisfies
\[
 \partial_z(d(z,y)-z)
 =X'(z)\frac{X(z)-y_x}{d(z,y)}+\frac{z-y_z}{d(z,y)}-1
 \le-\gamma/2 .
\]
For this estimate even a negative \(z-y_z\) causes no problem, since its ratio to distance is then nonpositive. On the revolved wall \(P_R(z)=(R+X(z),0,z)\) the identical derivative bound holds against every inner source azimuth: the horizontal distance between \(P_R(z)\) and \(((R+y_x)\cos\phi,(R+y_x)\sin\phi,y_z)\) is at least \(X(z)-y_x\). Derivatives of the distance in \(z\) to any fixed finite order are bounded independently of \(R\) if the corresponding chart derivatives are bounded, since the distance is at least \(\Delta\) and its normalized displacement has norm one. This generalizes the [transverse support test](transverse-support-frequencies.md#the-exact-test-at-a-transverse-support-point) to rings with a uniformly separated meridian patch.

Take a fixed nonnegative \(\chi\in C_c^\infty(-\ell,\ell)\) with \(\int\chi\,dz=1\) and set
\[
       J_2(k)=\int\chi(z)e^{-ikz}u_i(P(z))\,dz .
\]
The incident contribution equals one. The sound-soft representation is \(u_i=p_k-S_k g_i\), where \(S_k\) uses \(\Phi_k=(i/4)H_0^{(1)}(kd)\). For \(d\) on the compact separated range of planar source distances, \(a_k(d)=e^{-ikd}\Phi_k\) and all its fixed-order \(d\)-derivatives are \(O(k^{-1/2})\) for large \(k\). Indeed the large-argument Hankel expansion gives this bound for \(e^{-iw}H^{(1)}_0(w)\) on a closed sector about the positive real ray. Cauchy's estimates on disks of radius proportional to the real argument give \(\partial_w^j(e^{-iw}H^{(1)}_0(w))=O(w^{-1/2-j})\); the factors \(k^j\) from differentiation in \(d\) cancel the additional powers of \(kd\). [DLMF, Hankel expansion and complex error bounds](https://dlmf.nist.gov/10.17)

One integration by parts in \(z\) against the phase \(d(z,y)-z\) bounds the scattered contribution by
\[
                     |J_2(k)-1|\le C k^{-3/2}\|g_i\|_{L^1(\partial C_i)}.
\]
The differentiated amplitude is \(-\partial_z(\chi a_k(d)/\partial_z(d-z))\). Its integral in absolute value is bounded uniformly by \(Ck^{-1/2}\) before the factor \(1/k\). Source regularity beyond integrability is unnecessary. The direct combined equation \((\tfrac12I+D_k'-ikS_k)g_i=\partial_\nu p_k-ikp_k\) gives \(\|g_i\|_{L^1}\le Ck\) for \(k\ge1\). Indeed the conventional and adjoint combined operator inverse norms with coupling \(k\) are bounded by the explicit star-shaped estimate, uniformly using the lower star support and the upper enclosing radius of the planar inner sections. Cauchy–Schwarz and bounded perimeter convert the \(L^2\) estimate to \(L^1\). The same inverse estimate applies to the conventional combined potential operator in the [ring kernel comparison](large-ring-kernel.md). It is uniform on \(k\ge k_0>0\) for every fixed positive \(k_0\). Hence \(|J_2(k)|\ge1/2\) above a fixed \(K\), for all sections in the starting small neighborhood. [Chandler-Wilde–Monk, Theorem 4.3 and Corollary 4.4](https://www.personal.rdg.ac.uk/~sms03snc/CWMonkSIMA2008.pdf#page=23)

## Closing the compact band and the endpoint at zero

On any compact positive band \([k_0,K]\), the planar physical inner trace on the nominal outer circle has a uniformly positive supremum norm. Its vanishing at some parameter would make the restricted inner field the outgoing outer solution by exterior uniqueness, in conflict with the planar separation result. The same reasoning applies to confocal ellipses. Continuity on compact frequency and seed geometry parameters gives the positive minimum. This persists on a sufficiently small uniform neighborhood of the nominal pair. For instance, pull the planar combined equation back by the graph parametrizations. On the positive band the boundary kernels are uniformly dominated by the integrable logarithmic singularity in the chart, and the weakly singular operator estimates are uniform under small \(C^2\) perturbations. The inverse identity and the separated observation kernel give convergence of the pulled-back physical trace in supremum norm. The ring layer comparison is uniform on this compact band by the same chart bounds. For large \(R\) it therefore preserves the positive trace minimum. The choice of \(K\) precedes this last shrink of the neighborhood, so the large-\(k\) planar bound stays valid. [Azimuthal layer kernels](large-ring-kernel.md#operator-and-physical-trace-convergence) · [Compact separation and moving radii](large-ring-trace-gap.md#uniformity-down-to-zero-and-up-to-contact)

Finally suppose the three-dimensional revolved pair matches. Its physical inner field restricts to a nonzero axisymmetric Dirichlet shell mode at \(k^2\), by Rellich and unique continuation. In the translated section \(G=C_o\setminus\overline C_i\), multiply the meridional field by \(\sqrt{R+x}\) to obtain \(V\in H^1_0(G)\). For a fixed planar disk \(B_M\) containing all sections the energy identity and zero extension into \(B_M\) give
\[
 k^2\ge \lambda_1(B_M)-\frac1{4(R-M)^2}.
\]
The potential is negative in the gauged Dirichlet operator and enters with the displayed minus sign. Thus one fixed interval adjoining zero is excluded for all large \(R\), uniformly over the sections. This step needs no zero-frequency continuation of the planar combined-field operator or lower bound for a far-field difference near zero.
