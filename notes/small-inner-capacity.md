# A lower bound on inner capacity for an all-frequency match

Let \(O\subset\mathbb R^3\) be a fixed bounded smooth sound-soft obstacle with connected exterior, and let \(K\subset O\) be compact with positive clearance \(\delta=\operatorname{dist}(K,O^c)\). Fix a vertical axis and the coordinate \(z\). Consider arbitrary smooth nonempty sound-soft \(D\) with connected exterior, \(\overline D\subset K\), and \(z n_z\ge0\) on \(\partial D\), with normal pointing out of \(D\). There is a constant \(c_*(K,O)>0\) such that if the full far fields of \(D,O\) match for **any** positive wavenumber and a common unit plane wave, then
\[
                              \operatorname{cap}(\overline D)>c_*(K,O).
\]
The normalization is \(\operatorname{cap}(\overline B_r)=r\). The thresholds are independent of the inner boundary charts, curvature, number of components and the incident direction. More precisely, when \(\operatorname{cap}(\overline D)\le c_*\), the physical inner total field has \(\sup_{\partial O}|u_D|\ge1/2\) at every positive wavenumber and direction. The same assertion holds on a sufficiently small smooth outer normal-graph neighborhood, using the same compact clearance set. At a match Rellich and exterior unique continuation would give zero physical inner total trace on \(\partial O\).

## A common high-frequency threshold

Place \(O\), \(K\) and their fixed neighborhoods in \(B_{R_0}\), and take the multiplier radii \(R_0,2R_0\) and observation ball \(B_{5R_0}\). One common radial cutoff in the parabolic-trapping multiplier works for every \(D\), since the boundary vector field is \(z e_z\). The fixed large-\(k\) threshold and constants in Lemma 3.5 of Chandler-Wilde, Spence, Gibbs and Smyshlyaev depend on that cutoff and these radii. The explicit expressions in (3.18)–(3.20), (3.22) and (3.30) give their uniformity. Lift the physical scattered field by adding a fixed radial cutoff of \(p_{k,d}(x)=e^{ik d\cdot x}\), with transition supported at radii between \(5R_0/2\) and \(7R_0/2\), where the multiplier cutoff is one. The lift has zero wall trace and compact forcing of \(L^2\) norm \(O(1+k)\). The resolvent bound for this support gives a common \(H^1_k\) bound \(C(1+k)^2\) on the lift, and thus on the scattered field, in the observation ball for \(k\) above the common threshold. [Primary multiplier proof, Lemma 3.5 and (3.30)](https://www.personal.rdg.ac.uk/~sms03snc/sima_trapping2020.pdf) · [Explicit uniformity for ring obstacles](large-ring-high-frequency.md#a-common-parabolic-trapping-bound-after-rescaling)

Choose a single smooth cutoff \(\chi_K\), independent of the candidate \(D\), equal to zero near \(K\) and one outside the \(\delta/4\)-neighborhood of \(K\). By multiplication and zero extension, \(\chi_K u_D^s\) is an outgoing free field with compact source \(f=[-\Delta,\chi_K]u_D^s\). There is no interface at \(\partial D\) because \(\chi_K=0\) near \(K\). Its \(L^1\) norm is at most \(C(1+k)^2\), by the fixed support volume and the preceding energy estimate. Outside that neighborhood the free potential of \(f\) equals \(u_D^s\).

For each unit incident direction \(d\), choose a horizontal unit \(n\perp d\). At an outer support point \(p\) normal to \(n\),
\[
 n\cdot p-\sup_{Y\in\operatorname{supp}f}n\cdot Y\ge 3\delta/4 .
\]
In fact \(h_O(n)\ge h_K(n)+\delta\) by the clearance, and the source is supported within \(\delta/4\) of \(K\). The unit direction from any source to \(p\) has positive \(n\)-component bounded below uniformly by this gap divided by an upper bound on the distance. A smooth wall chart tangent to \(d\) at \(p\) therefore has strictly negative first derivative for the phase \(|X-Y|-d\cdot X\) on a small chart patch, uniformly in the fixed source region and for nearby directions. Use a smooth nonnegative coordinate test of unit mass. Three integrations by parts give a demodulated scattered test of modulus at most \(C(1+k)^2/k^3\). A finite direction cover gives common constants, and the patch geometry persists for nearby outer walls. Since the tested incident wave is one, there is one \(k_H\ge1\) for which \(\sup_{\partial O}|u_D|\ge1/2\) for all \(k\ge k_H\), without any small-capacity hypothesis. [Transverse support phase and uniform integration by parts](transverse-support-frequencies.md#the-exact-test-at-a-transverse-support-point)

## Small capacity on the remaining band

Fix a sphere \(B_S\) enclosing the outer neighborhood and the cutoffs. Write \(c=\operatorname{cap}(\overline D)\). For \(c>0\) the variational definition gives a real compact smooth \(\varphi\ge1\) near \(\overline D\) with \(\|\nabla\varphi\|_2^2\le 8\pi c\). Compose with a smooth bounded Lipschitz truncation taking values in \([0,1]\), zero at and below zero and one at and above one. Multiply by a fixed smooth cutoff equal to one near \(K\) and supported in \(B_S\). This gives \(\eta=1\) near \(\overline D\), \(0\le\eta\le1\), and
\[
                           \|\eta\|_{H^1(B_S)}\le C_0\sqrt c .       \tag{1}
\]
Indeed homogeneous Sobolev bounds the \(L^6(\mathbb R^3)\) norm of the truncated \(\varphi\) by its gradient norm, and the fixed localization support controls the \(L^2\) term and the gradient of the product. Thus (1) is uniform over the candidate obstacles, regardless of how the small-capacity sets are situated in \(K\). [Variational capacity, §1.1](https://arxiv.org/pdf/1901.11309)

For \(0\le k\le k_H\) take the exact outgoing exterior DtN map \(T_k\) on \(\partial B_S\), using decay at \(k=0\). Put
\[
 B_k(v,w)=\int_{B_S}(\nabla v\cdot\nabla\overline w-k^2v\overline w)
                   -\langle T_k\gamma v,\gamma w\rangle .
\]
The spherical eigenvalues of \(T_k\) have nonpositive real parts and satisfy a uniform \(H^{1/2}\to H^{-1/2}\) bound on this band. Hence \(B_k\) is uniformly bounded and
\[
 \operatorname{Re}B_k(w,w)+(k_H^2+1)\|w\|_2^2\ge\|w\|_{H^1}^2 .
 \tag{2}
\]
Uniformity includes \(k=0\). [Spherical DtN bounds for the exact wire problem](thin-planar-wire-scattering.md#the-positive-width-tube-disappears-on-bounded-frequency-intervals)

Let \(V_D=\{v\in H^1(B_S):v=0\text{ a.e. in }D\}\). Its members have zero Dirichlet trace on the smooth wall of \(D\). There is a uniform stability estimate for the forms restricted to \(V_D\) when \(c\) is sufficiently small. To see this quantitatively, for any \(f\in L^2(B_S)\) take the free incoming potential of \(f\) extended by zero, \(z_f=\Phi_{-k}*f\), with \(\Phi_{-k}(x)=e^{-ik|x|}/(4\pi|x|)\). Green's formula yields
\[
 B_k(v,z_f)=\int_{B_S}v\overline f,\qquad
 \|z_f\|_{H^2(B_S)}\le C_1\|f\|_2 .
\]
The boundary normal of \(z_f\) is \(T_k^*\gamma z_f\). The bound follows from Young's inequality for the \(L^1\) kernel truncated to a larger fixed ball, then interior elliptic regularity across \(\partial B_S\) for the whole-space equation with the extended source. Sobolev embedding in three dimensions, including \(H^2\hookrightarrow L^\infty\) and \(\nabla H^2\hookrightarrow L^6\), gives
\[
 \|\eta z_f\|_{H^1}\le C\|\eta\|_{H^1}\|z_f\|_{H^2}\le C'\sqrt c\,\|f\|_2 .
\]
For example, the product term \(\eta\nabla z_f\) is bounded by \(\|\eta\|_{L^3}\|\nabla z_f\|_{L^6}\). Inserting \((1-\eta)z_f\in V_D\) as a test, and taking the supremum over \(\|f\|_2=1\), gives
\[
 \|w\|_2\le C_2 M(w)+C_3\sqrt c\,\|w\|_{H^1},\qquad
 M(w)=\sup_{\substack{v\in V_D\\\|v\|_{H^1}=1}}|B_k(w,v)|.
 \tag{3}
\]
The constants can be taken for all \(c\le1\) in the fixed system of length units. For \(w\in V_D\), (2) and (3) give \(\|w\|_{H^1}\le C_4 M(w)\) as soon as \(2(k_H^2+1)C_3^2 c\le1/2\), by squaring (3), absorbing the \(\|w\|_{H^1}^2\) term and using Young's inequality on \(M(w)\|w\|_{H^1}\).

Extend the physical total field \(u_D\) by zero in \(D\). Then \(W=u_D-p_{k,d}\) belongs to \(H^1(B_S)\) and \(B_k(W,v)=0\) on \(V_D\), by the direct problem with the outgoing sphere condition. Taking \(w=W+\eta p_{k,d}\in V_D\), its residual \(M(w)\) is controlled by the form applied to \(\eta p_{k,d}\). Stability and (1) give \(\|W\|_{H^1}\le C\sqrt c\). To improve the estimate, now use \(B_k(W,(1-\eta)z_f)=0\), which gives for every \(f\)
\[
 \left|\int_{B_S}W\overline f\right|
   = |B_k(W,\eta z_f)|
   \le C\sqrt c\,\|W\|_{H^1}\|f\|_2\le C'c\|f\|_2 .
\]
Thus \(\|W\|_{L^2(B_S)}=O(c)\). On a fixed wall neighborhood clear of \(K\), \(W\) solves the homogeneous Helmholtz equation. Local \(H^2\) estimates and Sobolev embedding give \(\sup_{\partial O}|u_D-p_{k,d}|\le C_5 c\). All constants in this argument are controlled by the locating and clearance data, the chosen enclosing ball and cutoffs, and \(k_H\), uniformly in \(d\). No counterpart of the multiplier wall-sign condition is needed on this bounded band.

Taking \(c_*\le\min\{1,[4(k_H^2+1)C_3^2]^{-1},(2C_5)^{-1}\}\) gives \(\sup_{\partial O}|u_D|\ge1/2\) on this band. Together with the high-frequency estimate this proves the result. The small-capacity step strengthens the logarithmic cutoff argument for tubes about planar wires by allowing unrelated compact inner sets and using the linear-in-capacity exterior amplitude estimate. The earlier outer capacity obstruction bounds the size of the outer solid in terms of the physical inner Neumann mass at a given frequency. The present bound is a positive lower bound on the **inner geometric capacity** independent of the matching frequency, for a fixed clearance class with the stated high-frequency wall sign. [Planar wire exclusion](thin-planar-wire-scattering.md) · [Outer capacity versus inner Neumann mass](capacity-obstruction.md)

For mirror-symmetric outer walls and coaxial inner obstacles a [cross-sectional capacity argument](axial-capacity-without-clearance.md) removes the fixed-clearance condition in the exact-matching obstruction.
