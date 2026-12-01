# Where an inner match can reach the core at the first axial threshold

Let \(S\subset\mathbb R^3\) be a bounded connected smooth solid invariant under rotations about \(z\). Use the real axisymmetric Dirichlet eigenvalues \(\lambda_1,\lambda_2,\ldots\) of \(S\), counted with multiplicity. Suppose the third eigenvalue is simple, so \(\lambda_2<\lambda_3<\lambda_4\), and write \(e_3\) for its real unit \(L^2(S)\) eigenfunction. All capacities below are Newtonian capacities in energy normalization, \(\operatorname{Cap}(F)=\inf\int_{\mathbb R^3}|\nabla h|^2\) over compactly supported cutoffs that equal one near the compact set \(F\). In particular \(\operatorname{Cap}(\overline B_r)=4\pi r\).

Consider a nonempty, distinct nested match \(C\subset O\subset bS\), with smooth obstacles and connected exteriors, for one axial plane wave at \(k>0\). Dilation about the reference center transfers the physical fields and the trial spaces to \(C'=b^{-1}C\), \(O'=b^{-1}O\), at squared wavenumber \(\lambda=b^2k^2\). Assume \(O\) is axisymmetric. The far-field symmetry forces \(C\) to be axisymmetric as well. Containment can be obtained independently for sufficiently squeezed references about balls and spheroids, with no comparison shape assumption. Let \(U\) be any nonempty connected component of \(O'\setminus\overline{C'}\). [Symmetry inheritance and confinement](axial-squeeze-uniqueness.md)

## Capacity of the part outside a connected chamber

The real and imaginary parts of the physical inner total field restrict to independent axisymmetric Dirichlet modes at \(\lambda\) on \(U\). Their traces vanish by the common-exterior equality and the inner Dirichlet condition. This remains valid when the walls touch by field-value truncation into \(H^1_0(U)\). Along with the positive ground state of \(U\), whose eigenvalue is strictly below \(\lambda\), they give a real three-dimensional trial space \(L\subset H^1_0(U)\), extended by zero into \(S\). The ground state is axisymmetric by simplicity because the connected rotation group preserves \(U\). Every unit vector in \(L\) has gradient energy at most \(\lambda\). [Three physical chamber trials](axial-squeeze-uniqueness.md#three-axisymmetric-trial-functions)

Take a real unit \(w\in L\) orthogonal to the first two reference eigenfunctions and fix its sign so that \((w,e_3)_{L^2(S)}\ge0\). Put \(\tau=\lambda-\lambda_3\). The spectral expansion implies \(\tau\ge0\), and writing \(w=a e_3+e_\perp\) gives
\[
 \|e_\perp\|_2^2\le \frac{\tau}{\lambda_4-\lambda_3},
 \qquad
 \|\nabla(w-e_3)\|_2^2
  =\lambda_3(1-a)^2+\|\nabla e_\perp\|_2^2
  \le \frac{\lambda_4+\lambda_3}{\lambda_4-\lambda_3}\,\tau .      \tag{1}
\]
Indeed \((1-a)^2\le1-a^2=\|e_\perp\|_2^2\) and \(\|\nabla e_\perp\|_2^2-\lambda_3\|e_\perp\|_2^2\le\tau\).

Extend \(e_3\) by zero outside \(S\), and let \(\eta>0\). The compact set
\[
                  F_\eta=(\overline S\setminus U)\cap\{|e_3|\ge\eta\}
\]
contains the part of the closed inner obstacle in this superlevel set. Approximate \(w\) in \(H^1\) by functions \(w_n\in C_c^\infty(U)\). Each \(w_n\) vanishes in an open neighborhood of \(F_\eta\). For \(0<\eta'<\eta\) the compactly supported Sobolev function \(\min(1,|e_3-w_n|/\eta')\) equals one on a neighborhood of \(F_\eta\), by continuity of the zero-extended eigenfunction. Such a cutoff is admissible for capacity: mollify at sufficiently small radii so that the constant plateau still contains \(F_\eta\). Its energy is bounded by \((\eta')^{-2}\|\nabla(e_3-w_n)\|_2^2\). Pass \(n\to\infty\) and \(\eta'\uparrow\eta\). In particular
\[
 \operatorname{Cap}\bigl(\overline{C'}\cap\{|e_3|\ge\eta\}\bigr)
 \le \operatorname{Cap}(F_\eta)
 \le \frac{\lambda_4+\lambda_3}{\lambda_4-\lambda_3}\,\frac{\tau}{\eta^2}.       \tag{2}
\]
The same bound applies to all of the complement of the single chosen chamber in the superlevel set. It allows irregular chamber boundaries and does not replace the trial function by a pointwise representative of an arbitrary Sobolev class.

At the equality endpoint \(\lambda=\lambda_3\), the minimizing trial vector belongs to the reference eigenspace and vanishes on the nonempty open set \(C'\). Unique continuation contradicts its unit norm. This exclusion needs no simplicity assumption if at least the first two modes are projected away. Thus a distinct match always has \(b^2k^2>\lambda_3\). For balls and spheroids the one-sided confinement theorem applies at any finite frequency ceiling. In particular for a sufficiently small **inward-only squeeze** \((1-\varepsilon)S\subset O\subset S\), axial single-wave uniqueness holds for every \(0<k\le\sqrt{\lambda_3}\), including the endpoint, against arbitrary smooth comparisons with connected exterior. The same endpoint follows by applying the spectral equality argument directly to the three-dimensional trial space after confinement.

## Positive capacity is forced in a fixed core

Suppose now that the scaled outer contains a fixed smooth rotationally invariant \(U_0\Subset S\) with \(\lambda_2^{\rm ax}(U_0)<\lambda_3\). For a homothetic squeeze about a ball or spheroid, take \(U_0\) to be a fixed sufficiently large inward homothety. For \(0<\tau\le\tau_0<\lambda_4-\lambda_3\), there is a constant \(c_0>0\), independent of \(C',O',\tau\), such that
\[
                           \operatorname{Cap}(\overline{C'}\cap\overline{U_0})\ge c_0 .          \tag{3}
\]
To see this, the Dirichlet eigenvalues of \(G=O'\setminus\overline{C'}\) in the axisymmetric sector are individually strictly higher than the same-index values on \(S\). Equality would give a zero-extended trial vector attaining the reference Rayleigh value and thus a reference eigenfunction vanishing on the open set \(C'\). This min–max proof uses the compact inclusion for \(H^1_0(G)\) in bounded geometry and also works for touching walls. Therefore at most three axisymmetric eigenvalues of \(G\), counting multiplicity, are at or below \(\lambda\). There are already at least two modes exactly at \(\lambda\) by the physical chamber trials. If \(\overline{C'}\cap\overline{U_0}\) had sufficiently small capacity, cut the first two eigenfunctions of \(U_0\) off by \(1-h\), with \(h=1\) near this compact set. The cutoff test gives two strictly negative directions for the shifted form at \(\lambda\), a contradiction. Its constants are uniform for the prescribed energies because \(\lambda_3-\lambda_2^{\rm ax}(U_0)>0\) and \(\lambda\le\lambda_3+\tau_0\). The cutoff can be averaged under rotations without increasing its energy. [Explicit interior capacity bound](interior-capacity-spectral-test.md#an-explicit-interior-capacity-bound)

If \(\lambda\downarrow\lambda_3\) along hypothetical distinct matches, (2) and (3) together imply that a fixed positive amount of capacity remains in every fixed neighborhood of the nodal set of \(e_3\) in the core, for all sufficiently small \(\tau\). In detail, on the compact complement of such a neighborhood within \(\overline{U_0}\), \(|e_3|\) has a strictly positive minimum whenever that complement is nonempty. Its capacity intersection with the inner tends to zero by (2). Subadditivity then gives the lower bound near the nodal set. Closed inner neighborhoods or compact closed distance sublevels can be used in this argument to keep all capacity sets compact.

For \(S=B_a\), \(e_3\) is a nonzero constant times
\[
       j_2(\alpha_2 |x|/a)\,P_2(x_3/|x|),\qquad
       P_2(\mu)=\tfrac12(3\mu^2-1).
\]
Here \(\alpha_2\) is the first positive zero of \(j_2\); the radial factor has no interior zeros away from the origin. The nodal set inside the ball is the union of the two cones \(x_3=\pm |x|/\sqrt3\), including their common apex. Take \(r_0>0\) small enough that \(4\pi r_0<c_0/4\), and restrict to the core annulus \(\overline{U_0}\setminus B_{r_0}\). For every fixed small \(\rho>0\), on this annulus away from the \(\rho\)-neighborhood of the cones one has \(|e_3|\ge c\rho\) with \(c>0\) independent of small \(\rho\). This follows from the positive radial minimum on the annulus and the simple angular zeros of \(P_2\). Thus the intersection of the inner solid with the complement of that cone tube has capacity at most \(C\tau/\rho^2\), with constants depending on the fixed annulus. Subadditivity of capacity and (3) imply that the closed tube of radius \(\rho\) within the annulus contains inner capacity at least \(c_0/2\) for all sufficiently small \(\tau\). In particular the forced capacity cannot be confined to a neighborhood of the cone apex that shrinks to zero, or to the outer boundary collar.

Without a common equatorial symmetry this lower bound is collective for the two cones. If the inner solid is also mirror invariant and the core is a concentric ball, the two separated truncated cone tubes have equal capacities after intersecting with the inner solid, so each has capacity at least \(c_0/4\) for sufficiently small \(\rho,\tau\). These are necessary capacity constraints on hypothetical matches just above the first axial threshold. They do not imply a nodal wall exists or that such a match is impossible.

## An above-threshold uniqueness band for filled horizontal slices

For a ball reference \(B_a\), the localization excludes an entire comparison class on a strictly larger band. Suppose the closed comparison solid is invariant under every horizontal contraction
\[
 H_t(x_1,x_2,z)=(tx_1,tx_2,z),\qquad 0\le t\le1.
\]
At a match it also inherits rotations about the measured axis, so every nonempty horizontal slice of its closure is a closed disk about the axis, permitting a disk of radius zero. No restriction is imposed on how the radii vary with \(z\). There exist fixed \(K>\alpha_2/a\) and \(\varepsilon>0\) such that every smooth body of revolution \(O\) with connected exterior between \((1-\varepsilon)B_a\) and \((1+\varepsilon)B_a\) is determined by one axial full complex far field at any \(0<k\le K\) among all smooth comparisons with connected exterior and this contraction property. In particular the comparison need not be close to the ball, or convex in any direction containing the axis.

Here are uniform choices in terms of the constants of (2)–(3). Take \(U_0=B_{0.9a}\). It satisfies \(\lambda_2^{\rm ax}(U_0)<\lambda_3^{\rm ax}(B_a)\). In fact \(\alpha_1<3\pi/2\) and \(\alpha_2>5\pi/3\). For the latter, at \(x=5\pi/3\) the expression \(2x^3j_2(x)=(x^2-3)\sqrt3-3x\) is positive since \(x>5\). Positivity near zero, simplicity of the zeros, and the lower bound \(2\pi\) for a second radial zero then give the claim. Thus \(\alpha_1/0.9<\alpha_2\).

Fix \(0<\tau_0<\lambda_4-\lambda_3\) and let \(c_0>0\) be the capacity lower bound of (3) for this core and \(\tau_0\). Write \(A=(\lambda_4+\lambda_3)/(\lambda_4-\lambda_3)\). Choose \(0<r_0<0.9a\) with \(4\pi r_0<c_0/4\), and choose a fixed \(0<\rho\le r_0/10\). On the compact portion of \(\overline U_0\setminus B_{r_0}\) at distance at least \(\rho\) from the full pair of cones, let \(\eta_\rho>0\) be a lower bound for \(|e_3|\). If this portion is empty its capacity contribution below is zero. For \(A\tau/\eta_\rho^2\le c_0/4\), (2) and subadditivity imply that
\[
 \overline{C'}\cap\overline U_0\cap
 \{\,|x|\ge r_0,\ \operatorname{dist}(x,\{x_3=\pm |x|/\sqrt3\})\le\rho\,\}
\]
has capacity at least \(c_0/2\). In particular it contains a point \(x=(x_1,x_2,z)\). A closest point on the cones has norm at least \(0.9r_0\); its axial and cylindrical components have magnitudes \(|x_{\rm cone}|/\sqrt3\) and \(\sqrt{2/3}|x_{\rm cone}|\). The displacement is at most \(r_0/10\), so \(|z|\ge r_0/3\) and \(\sqrt{x_1^2+x_2^2}\ge r_0/2\).

Contractions and rotations therefore place the entire horizontal disk of radius \(s_*=r_0/12\) at this height in \(\overline{C'}\). Every point on that disk has radius between \(r_0/3\) and \(\sqrt{(0.9a)^2+s_*^2}<a\). It also satisfies \(|x_3|/|x|\ge4/\sqrt{17}\), hence \(P_2(x_3/|x|)\ge31/34\). The radial factor has positive minimum on the indicated fixed annulus. Thus there exists \(\eta_0>0\), independent of the height or comparator, such that \(|e_3|\ge\eta_0\) on the disk.

For example, the disk's capacity is at least \(\pi s_*\) in the energy normalization. Its uniform probability measure has Newtonian energy at most \(1/(\pi s_*)\): for each point of the disk, bound the integral of \(1/|x-y|\) over the disk by the integral over the centered planar disk of radius \(2s_*\), which is \(4\pi s_*\), then divide by the area \(\pi s_*^2\) and include the kernel factor \(1/(4\pi)\). The reciprocal-energy bound for capacity follows by pairing any admissible cutoff against this probability measure and applying the gradient Cauchy–Schwarz inequality to the Newtonian potential. This strictly positive lower bound is independent of the disk height by translation invariance. It contradicts (2) whenever \(A\tau/\eta_0^2\le\pi s_*/2\).

For instance take
\[
 \tau_*=\min\bigl\{\tau_0,\ c_0\eta_\rho^2/(4A),\ \pi s_*\eta_0^2/(2A)\bigr\}>0,
 \qquad K=\sqrt{\lambda_3+\tau_*/2}.
\]
First take the one-sided confinement tolerance for this finite \(K\) from [axial squeeze uniqueness](axial-squeeze-uniqueness.md#one-sided-confinement-from-the-exact-reference-exterior). Reduce it so that \((1-\varepsilon)/(1+\varepsilon)>0.9\) and \((1+\varepsilon)^2K^2\le\lambda_3+\tau_*\). With \(b=1+\varepsilon\), the scaled outer then contains \(U_0\). Any match distinct from the reference is confined, and has either \(b^2k^2\le\lambda_3\), already excluded by the endpoint argument, or \(0<\tau\le\tau_*\), excluded by the disk. All constants depend on the fixed ball and the chosen core and tube. No uniform geometric bounds on the comparator are used.
