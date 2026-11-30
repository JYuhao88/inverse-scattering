# Robust all-frequency separation for strictly nested coaxial pairs

Fix axial incidence \(e^{ikz}\). Consider a \(C^\infty\) equivariant normal-graph chart of pairs of smooth bounded sound-soft obstacles with connected exteriors and \(\overline D_i\subset D_o\). Assume the inner obstacle is strictly star-shaped about an interior point on the common axis, in the sense of a positive minimum of \((x-x_0)\cdot\nu\). The outer wall can be nonconvex and need not be star-shaped. Both bodies are surfaces of revolution about the incident axis and have the marked upstream axial hits described below. One can also require equatorial reflection in the chart. Then an open dense set of pairs in this chart has different full complex far fields for every \(k>0\). Openness is in the **pair** chart. The result does not make a fixed inner wall uniformly distinguishable from all its possible outer enclosures.

The fixed-pair input is a local filtered high-frequency gap. It uses only the direct field of the inner body. The outer wall enters as the surface on which that field is tested. In particular no polynomial estimate for the outer forward solution at high frequency is required.

## The two branches at the marked outer pole

Write \(p_i=(0,z_i)\) and \(p_o=(0,z_o)\) for the first upstream hits of the axial ray on the inner and outer walls, respectively. Thus \(L=z_i-z_o>0\). A pole here is the first hit **along the axis**, and may lie above off-axis parts of its wall. Locally write the fronts as graphs \(z=f_j(b)\), \(b\in\mathbb R^2\), with \(\nabla f_j(0)=0\). For the inner cap let \(D^2f_i(0)=\kappa I\), by rotational symmetry. Suppose
\[
 \kappa\ne0,\qquad \kappa\ne-1/L,\qquad \kappa\ne-1/(2L).
 \tag{1}
\]
These inequalities are open and dense in the pair chart. Indeed an inner height variation \(\varepsilon |b|^2\chi(|b|^2)\) supported near the pole changes \(\kappa\) while keeping \(z_i\) and \(L\) fixed. Apply the mirrored variation to the other cap if reflection is imposed. Strict star support and strict enclosure persist for sufficiently small changes. The same type of local variation can make the outer curvature nonzero if desired, but its sign and its nonvanishing are irrelevant to the argument. The required outer transversality is that the tangent plane at the pole is perpendicular to the axis.

Let \(h=1/k\) and \(U_h\) be the physical inner total field. Use the [normal-ray parametrix](normal-ray-gap.md#isolating-the-physical-ray-of-the-given-plane-wave). Strict star support gives polynomial semiclassical bounds through the \(L^2\) estimate for the physical Neumann density and its outgoing layer. On a plane below both bodies the physical scattered wave is negligible to every order in an incoming phase-space neighborhood of \(+e_z\): the observation gradient of each real-source layer phase points toward negative \(z\), so an incoming cutoff there integrates by parts in the observation variable. Propagate the incident branch along the axial tube. The sole boundary hit in that tube is transverse, and the Dirichlet reflected principal amplitude at the hit is the negative of the incident one. The axial ray and its return segments are clear of the inner wall away from that hit. Neighboring rays have the same finite history up to small phase-space cutoffs. Backward propagation along the selected directions excludes additional branches from elsewhere. This argument identifies the two selected components of the actual total field. [Star-combined estimate](https://people.bath.ac.uk/eas25/papers/scom.pdf) · [Melrose–Taylor, transverse reflection](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/glide.pdf) · [Stefanov–Uhlmann–Vasy, local scalar wave parametrices](https://www.math.purdue.edu/~stefanop/publications/DN_earth_layers.pdf#page=10)

The specular direction for incoming transverse label \(b\) is
\[
 \theta(b)=\frac{(2\nabla f_i(b),|\nabla f_i(b)|^2-1)}
                  {1+|\nabla f_i(b)|^2}.
\]
At a horizontal section of height \(z<z_i\), the return map has derivative \((1+2(z_i-z)\kappa)I\) at \(b=0\). This follows by differentiating \(b+(f_i(b)-z)\theta_\perp(b)/(-\theta_z(b))\). At the outer graph the derivative at the axial hit is the same as at height \(z_o\), since \(Df_o(0)=0\).

For negative \(\kappa\), an intermediate focus need not be avoided. Take a near upstream plane \(z=z_1\), with \(z_o<z_1<z_i\) close enough to the inner hit to precede any focus in the axial tube. Write \(M_1=1+2(z_i-z_1)\kappa>0\). At this plane the selected returning branch has ordinary local WKB data \(a_1(b_1;h)e^{i\phi_1(b_1)/h}\). The axial principal modulus is \(M_1^{-1}\), from the incident unit amplitude, normal reflection, and ray-tube transport. Propagate the returning branch from this plane toward smaller \(z\) by the free one-way Fourier multiplier at normal momentum \(-\sqrt{1-|\eta|^2}\), localized to the axial tube and \(\eta\) small. At the outer graph its oscillatory phase in \((b_1,\eta)\) is
\[
 (b-b_1)\cdot\eta +(z_1-f_o(b))\sqrt{1-|\eta|^2}+\phi_1(b_1).
\]
This formula uses the phase-space evolution through the tube, so it remains valid at intermediate distances where a spatial ray projection is singular. At the axial stationary point the stationary Hessian is nonsingular exactly when
\[
 I+(z_1-z_o)D^2\phi_1(0)
\]
is invertible. The matrix in this display is the derivative of the final transverse position with respect to the near-plane position. By composing the two return maps at the axis, it equals \((1+2L\kappa)I/M_1\). If the final derivative is nonsingular, stationary phase gives the reflected modulus
\[
 \frac{M_1^{-1}}{\sqrt{|\det((1+2L\kappa)I/M_1)|}}
 = |1+2L\kappa|^{-1}.
\]
The signature factor has modulus one, including after a focus. This derivation requires regular projection at the final observation only.

A tangential phase-space cutoff on the outer graph, near \(b=0,\eta=0\), keeps precisely the selected \(+e_z\) and \(-e_z\) bulk branches. These are the only bulk characteristic covectors over the axial point restricting to zero tangential covector. They are both transverse to the outer graph. By characteristic localization and semiclassical trace estimates on the finite outer collar, components separated from these neighborhoods give a negligible filtered trace. In the cutoff limit each selected branch has a smooth local phase with tangential gradient zero at the pole. Let \(T_h\) denote such a tangential cutoff evaluated at the pole and with principal symbol one near the retained covectors. The reverse triangle inequality gives
\[
 |T_h(U_h|_{\partial D_o})(p_o)|
 \ \ge\ \left|1-|1+2L\kappa|^{-1}\right|-O(h).
 \tag{2}
\]
The two phases in this argument are those of the physical incident and returning branches. No assumption on their relative value is needed. By (1) the right-hand side is bounded below by a positive constant at sufficiently large \(k\) for each fixed pair. When \(1+2L\kappa=0\), the final stationary-phase step is singular. When \(|1+2L\kappa|=1\), this leading modulus test gives no gap. A match would make the trace vanish by Rellich, exterior continuation and strict enclosure. [Classical shell matching](shell-matching.md)

## A locally common high-frequency threshold

For the Baire step use a concrete cutoff in local outer coordinates. Take compactly supported smooth \(\chi,\psi\) equal to one near zero and sufficiently localized as in (2). One can use \(T_h=\chi(hD_b)\psi(b)\) at \(b=0\), extending the compactly supported input by zero in the coordinate plane. Its convolution kernel has \(L^1\) norm \(\|\check\chi\|_1\) independent of \(h\). Hence (2) implies a positive lower bound, at every sufficiently large \(k\) for the fixed pair, for
\[
 J(P,k)=\left\|U_{D_i,k}\big|_{\partial D_o}\right\|_{C^0},\qquad P=(D_i,D_o).
\]
For example a valid eventual floor is \(\left|1-|1+2L\kappa|^{-1}\right|/(2\|\check\chi\|_1\|\psi\|_\infty)\), in the indicated Fourier convention. Only this inequality transfers the microlocal result to the unfiltered norm. It makes no assertion that the unfiltered field contains only the two axial branches.

For each fixed \(k>0\), \(J(P,k)\) is continuous in the pair chart by shape continuity of the physical field away from the inner wall, pulling the trace back to the moving outer wall. On the open subchart \(P_*\) with (1), the sets
\[
 C_n=\{P\in P_*:\ J(P,k)\ge 1/n\text{ for every real }k\ge n\},
 \qquad n\in\mathbb N,\ n\ge1 ,
\]
are consequently relatively closed and cover \(P_*\). By Baire the union of their interiors is open dense in \(P_*\). It is also open dense in the full pair chart, since \(P_*\) is open dense. This gives locally common thresholds on a dense open union, without requiring uniform high-frequency parametrix error bounds under arbitrary Fréchet shape perturbations. [Closed-tail Baire lemma in Lean](../InverseScattering/BaireFrequencyTail.lean)

## Combining this with bounded frequencies

For every finite \(K>0\), the set of pairs with no match at \(0<k\le K\) is open. Near any fixed pair put both obstacles in one fixed ball \(B_R\). A match gives a nonzero Dirichlet shell mode. Its zero extension to \(B_R\) and the Rayleigh bound give \(k^2\ge\lambda_1(B_R)>0\), uniformly near that pair. On the remaining compact positive interval, the norm of the far-field difference has a positive minimum for a pair that does not match. Joint continuous dependence on shape and \(k\) preserves this. [Shell eigenvalue necessity](shell-matching.md) · [Continuity of the far field](https://arxiv.org/abs/2110.05393)

The same set is dense. Near any pair, keep the inner body fixed and use two independent real equivariant smooth outer normal velocities in a small two-parameter normal graph. Strict enclosure and the marked geometry persist. At every equality of far-field data, the derivative of their difference with respect to the two parameters is injective over \(\mathbb R\). For a vanishing outgoing far-field derivative, Rellich makes the differentiated exterior field zero. Its boundary datum is minus the normal velocity times the total normal derivative. The latter cannot vanish on a nonempty open patch by boundary Cauchy uniqueness and nontrivial incidence. Thus the velocity is zero. The two normal-graph directions stay independent after small parameter changes.

Choose two real scalar angular evaluations making the parameter Jacobian invertible at each putative match. The implicit function theorem then puts the local matching set inside a \(C^1\) graph from the one-dimensional frequency into the two parameter variables. The image of each such graph has planar measure zero. Countably many local graphs cover the matching set, so arbitrarily small parameters avoid every match on the band. The same argument can be embedded in an outward flow, but only these small two-parameter outer variations are required for density. [Kirsch, the shape derivative](https://doi.org/10.1088/0266-5611/9/1/005) · [Related finite-dimensional avoidance along flows](outward-flow-finiteness.md#a-perturbed-path-free-of-matches-at-every-positive-time)

For each \(n\), intersect the interior of \(C_n\) with the open dense set of pairs with no match below or at \(n\). Their union is open and dense in the pair chart: every open set first meets an open tail neighborhood, and then meets the corresponding bounded-frequency dense set in that neighborhood. Every pair in the union is separated at all positive frequencies. The reflection and stationary-phase argument is at paper level. The high-frequency threshold and the finite-band margins here are qualitative.
