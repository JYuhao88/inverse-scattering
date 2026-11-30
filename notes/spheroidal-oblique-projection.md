# Identifying a spheroid from one plane wave at arbitrary incidence

Let \(D_0\) be a non-spherical prolate or oblate spheroid in \(\mathbb R^3\), with boundary \(\Gamma_0\). Fix \(k>0\) and any real unit incident direction \(d\). If a nonempty bounded smooth sound-soft obstacle \(D\) with connected exterior has the same complete complex far field for the wave \(e^{ikd\cdot x}\), then \(D=D_0\). This paper proof allows nonaxial incidence and an arbitrary comparison shape. It extends the [axial proof](spheroidal-nodal-projection.md) by complexifying one real meridian at a time and using a shared axial point on all these meridians.

## Complex meridian growth of the reference field

Translate and rotate the coordinates so the spheroid is centered and its axis is \(e_3\). Translation gives the same constant incident phase in both direct problems. Write \(c>0\) for the focal parameter, \(\gamma=kc\), \(\sigma=1\) for prolate and \(\sigma=-1\) for oblate. Put
\[
 \xi(q)=\tfrac12(q+\sigma/q),\qquad
 s(q)=\tfrac12(q-\sigma/q),\qquad p(\xi)=\xi^2-\sigma,\qquad
 X(q,\omega)=c\big(s(q)\omega_1,s(q)\omega_2,\xi(q)\omega_3\big).
\]
The physical chart \(q>1,\ \omega\in S^2\) parametrizes the complement of the closed focal segment or disk \(K\). The reference boundary is \(\xi=b\), at a positive real \(q_b>1\). Use \(A=-\Delta_{S^2}+\sigma\gamma^2\omega_3^2\). In the azimuthal sector \(e^{im\varphi}\), index its orthonormal eigenfunctions \(S_{\ell m}\) by \(\ell\ge |m|\) in increasing eigenvalue order. By the block min–max principle,
\[
 |\lambda_{\ell m}-\ell(\ell+1)|\le\gamma^2 .
\]
The projected radial equation for total or scattered modes is
\[
 (p Y')'=\left(\lambda_{\ell m}-\gamma^2\xi^2+\frac{\sigma m^2}{p}\right)Y .
 \tag{1}
\]
For example the azimuthal coefficient in the Helmholtz operator multiplied by its spheroidal metric factor is \((1-\omega_3^2)^{-1}+\sigma/p\). The first term belongs to \(\Delta_{S^2}\), and the second acts as \(-\sigma m^2/p\). [DLMF prolate separation](https://dlmf.nist.gov/30.13.iv) · [DLMF oblate separation](https://dlmf.nist.gov/30.14.iv)

The angular projection estimates are uniform in \(m\). In each sector the multiplication operator \(\omega_3^2\) has norm at most one and couples only spherical-harmonic degrees at distance at most two. If \(P_{\le j}\), \(P_{\ge j}\) project to ordinary spherical-harmonic degrees on either side of a cutoff, then projecting \(A S_{\ell m}=\lambda_{\ell m} S_{\ell m}\) bounds the low projection by
\(\gamma^2\|P_{\le j+2}S_{\ell m}\|/(\lambda_{\ell m}-j(j+1))\) when this denominator is positive. The high projection has the corresponding bound with \(\|P_{\ge j-2}S_{\ell m}\|\) and \(j(j+1)-\lambda_{\ell m}\). On the relevant side of \(\ell\), the denominator is at least \(|j-\ell|^2/2\) once \(|j-\ell|\) exceeds a threshold depending only on \(\gamma\). Iteration in steps of two, with norm at most one for the terminal projection, gives
\[
 \|P_j S_{\ell m}\|_2\le C\frac{B^{|j-\ell|}}{|j-\ell|!} .
 \tag{2}
\]
The same bound applies to the relevant cumulative projection. Indeed the product of the squares of every other positive integer, from \(|j-\ell|\) down to one or two, is at least \(|j-\ell|!\). Omitting the finitely many lowest factors costs a fixed constant. [Discrete recurrence in Lean](../InverseScattering/SpheroidalAngularTail.lean) · [DLMF spherical harmonics](https://dlmf.nist.gov/14.30)

Fix a real transverse unit vector \(e\perp e_3\) and a complex meridian coordinate \(t\ne0\). Set
\[
 \omega_e(t)=\tfrac12(t+t^{-1})e_3+\tfrac1{2i}(t-t^{-1})e,\qquad
 T=\max(|t|,|t|^{-1}).
\]
An ordinary degree-\(j\) spherical harmonic restricts to a trigonometric polynomial of degree at most \(j\) on the real meridian. The addition theorem bounds its supremum on the real unit sphere by \(\sqrt{(2j+1)/(4\pi)}\) times its spherical \(L^2\) norm. Each of its \(2j+1\) possible trigonometric coefficients is bounded by that supremum. Hence the complex meridian restriction of \(P_j S_{\ell m}\) is bounded by \(C(C_0T)^j\|P_j S_{\ell m}\|_2\), with the polynomial factor in \(j\) absorbed by \(C_0^j\). Summing (2) above and below \(\ell\) gives a holomorphic meridian extension satisfying
\[
 |S_{\ell m}(\omega_e(t))|\le C(C_0T)^\ell e^{CT}.
 \tag{3}
\]
These constants are uniform in \(m\) and in the real meridian. The same argument with \(T=1\) gives an exponential bound in \(\ell\) on the real sphere.

The plane-wave trace at \(\xi=b\) is the exponential of \(i\gamma\) times a real linear function of \(\omega\). Its degree-\(j\) Taylor term is an ordinary polynomial of degree at most \(j\) with \(L^2\) norm at most \(C B_1^j/j!\). Pair the terms \(j<\ell\) with \(P_{\le j}S_{\ell m}\) and use the absolute Taylor tail for \(j\ge\ell\). Then its coefficients \(f_{\ell m}\) satisfy \(|f_{\ell m}|\le C B_2^\ell/\ell!\) uniformly in \(m\).

The radial scattered mode has \(Y_{\ell m}(b)=-f_{\ell m}\). Its derivative there has the same factorial bound after enlarging \(B_2\). In fact the weighted outgoing DtN operator, reading the derivative \(\partial_\xi\), is diagonal in this basis by separation and exterior Dirichlet uniqueness. A fixed projected mode really is outgoing: on large real slices \(|X|=c\xi+O(\xi^{-1})\), \(X/|X|=\omega+O(\xi^{-2})\), and the physical far-field expansion with the radial derivative gives the outgoing condition for that coefficient. Reconstruction of the fixed mode retains that condition, since the angular chart varies by \(O(r^{-2})\) with derivative \(O(r^{-3})\) along a physical ray. The DtN pairing for datum \(S_{\ell m}\), divided by \(c\,p(b)\) via the identity \(h_\eta h_\varphi/h_\xi=c\,p(b)\), is therefore its scalar multiplier. Boundedness of the exterior DtN map and \(\|S_{\ell m}\|_{H^1}^2\le 1+\lambda_{\ell m}+\gamma^2\) give a polynomial bound on this multiplier, uniformly in \(m\). [Exterior DtN estimate](https://arxiv.org/abs/1504.01037) · [Axial DtN argument](spheroidal-nodal-projection.md#the-radial-extension-and-outgoing-growth)

Each fixed radial mode continues as a single-valued holomorphic function of \(|q|>1\). As in the axial case, (1) has no coefficient singularities there, and the physical compact-source Green formula makes
\[
 q e^{-i\gamma\xi(q)}Y_{\ell m}(\xi(q))
\]
holomorphic at \(q=\infty\). To see the last assertion, keep \(\omega\) real and continue each quadratic distance \(Q_y=(X-y)\cdot(X-y)\) near infinity by its physical root \(c\xi(q)(1+O(q^{-1}))\). The root minus \(c\xi(q)\) and \(q/\sqrt{Q_y}\) are analytic in \(q^{-1}\) through zero, uniformly for the fixed compact real wall sources \(y\) and \(\omega\in S^2\). Integration and projection preserve holomorphy. The radial equation thus has trivial monodromy on this particular solution about a large circle, which generates the fundamental group of \(|q|>1\). This uses the physical layer only near complex infinity with real angular variables. [Physical Green formula](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

For any fixed \(q_0>1\), propagate the Cauchy data from \(q_b\) to \(|q|=q_0\) along compact paths of uniformly bounded length. In (1), \(|m|\le\ell\) makes the coefficient matrix of the system for \((Y,Y'/(\ell+1))\) of size at most \(C(\ell+1)\) on these paths. The cost \(e^{C(\ell+1)}\) preserves the factorial bound. The maximum principle for the outgoing normalization, on the exterior of that circle including infinity, then yields
\[
 |Y_{\ell m}(\xi(q))|
 \le \frac{C B_3^\ell}{\ell!\,|q|}e^{-\gamma\Im\xi(q)}
 \qquad (|q|\ge q_0).
\]
Sum with (3) over \(\ell\ge0\) and \(-\ell\le m\le\ell\). The \(2\ell+1\) factor adds at most a polynomial in \(T\), absorbed into \(e^{CT}\). The scattered meridian field \(V_e\) is holomorphic on \(\{|q|>1\}\times\mathbb C^\times\), by normal convergence, with
\[
 |V_e(q,t)|\le \frac{C}{|q|}\exp(-\gamma\Im\xi(q)+CT)
 \qquad (|q|\ge q_0).
 \tag{4}
\]
On the real sphere the same modal sum is locally uniformly convergent throughout the chart \(q>1\). Each angular eigenfunction is smooth on the sphere and each summand solves the physical equation off \(K\), so the sum is a distributional Helmholtz solution there and is real analytic. Completeness identifies it with the reference scattered field in the physical exterior.

## The meridian common zero set

Call the meridian nonexceptional when \((\alpha,\beta)=(d\cdot e_3,d\cdot e)\ne(0,0)\). In this meridian the incident phase divided by \(\gamma\) is
\[
 P(q,t)=\tfrac12(a(q)t+b_*(q)t^{-1}),\qquad
 a=\alpha\xi-i\beta s,\quad b_*=\alpha\xi+i\beta s .
\]
Use the holomorphic projection \(w=\xi-P\). The coefficients \(a,b_*\) are nonzero on \(|q|>1\), since their leading and inverse powers of \(q\) have equal nonzero coefficient moduli. For every \(q_0>1\), on \(|q|\ge q_0\) they have moduli bounded above and below by positive constants times \(|q|\). The quadratic relation
\[
 a t^2-2(\xi-w)t+b_*=0
\]
therefore gives
\[
 \max(|t|,|t|^{-1})\le C(1+|w|/|q|)
 \qquad (|q|\ge q_0).
 \tag{5}
\]
When \(|t|\ge1\), divide the relation by \(t\) and bound \(|a||t|\) by \(2|\xi-w|+|b_*|\). For \(|t|\le1\) use the reciprocal relation. In particular the \(t\)-coordinates in each compact set of \((q,w)\) in \(|q|>1\) lie in a fixed compact annulus. [Coefficient and reciprocal bounds in Lean](../InverseScattering/SpheroidalMeridian.lean)

Set \(U_e=e^{i\gamma P}+V_e\) and \(U_e^\#(q,t)=\overline{U_e(\bar q,1/\bar t)}\). Both functions are holomorphic on \(\{|q|>1\}\times\mathbb C^\times\), and their common zeros there include the real physical zeros with \(q>1,\ |t|=1\). The involution \((q,t)\mapsto(\bar q,1/\bar t)\) conjugates the values of \(\xi,P,w\), and preserves \(T\). Using (4) at both conjugate points and then (5), the common zeros satisfy
\[
 \log |q|+\gamma|\Im w|\le C(2+|w|/|q|)
 \qquad (|q|\ge q_0).
 \tag{6}
\]
The sign follows from \(|e^{i\gamma P}|=\exp(-\gamma\Im\xi+\gamma\Im w)\).

A closed irreducible one-dimensional component \(C_*\) of the common zeros cannot have \(w=w_0\) constant. At fixed \(w_0\) the quadratic allows only finitely many \(t\) over any \(q\), so the component has nonconstant projection to \(q\). This projection is open by the open mapping theorem on local normalized branches. It is closed in \(\{|q|>1\}\) by the compact-annulus bound (5) over compact \(q\)-sets, so it is onto. In particular the component would contain points at arbitrarily large positive real \(q\). Their \(T\)'s stay bounded by (5). By (4) the scattered field then tends to zero, while the incident modulus is \(e^{\gamma\Im w_0}>0\). This contradicts the zero. The same large real \(q\) physical decay, for instance at \(t=1\), shows \(U_e\) is not identically zero on its connected domain. Hence the common zero set has complex dimension at most one. [Analytic-set decomposition and normalization](https://www-fourier.ujf-grenoble.fr/~demailly/source_files/analgeom/agbook.pdf)

Every such \(C_*\) has constant \(q\). For clarity, apply the fiber-envelope argument from the [axial proof](spheroidal-nodal-projection.md#curves-of-common-zeros) using \(w\) as the holomorphic projection, even though this meridian parametrization need not be globally one-to-one over \((q,w)\). From (6), \(|q|\le C_1+|w|\) on the component by considering \(|q|>\max(q_0,|w|)\). On the imaginary \(w\)-axis one has \(|q|\le C_2\), by considering \(|q|\ge\max(q_0,C/\gamma)\) and absorbing the last term of (6). Pick \(R>\max(C_2,1)\). Over each \(w\) take the supremum of \(0\) and \(\log(|q|/R)\). This function is upper semicontinuous and positive values are attained. Indeed a sequence with positive limiting excess over \(R\) stays in a compact \(q\)-annulus over compact \(w\)-sets, and the \(t\)-annulus bound (5) keeps the sequence in a compact subset of the complex meridian domain. The component is closed there.

At a positive maximum in a fiber, a normalized local branch has \(w=w_0+z^j\), since \(w\) is nonconstant on the connected normalization and hence on every local branch. The harmonic function \(\log(|q(z)|/R)\) and the covering of base circles give the submean inequality on small \(w\)-circles. It also holds at zero values by nonnegativity. The envelope is therefore subharmonic, zero on the imaginary axis and \(O(\log(2+|w|))\) at infinity. Comparison on right and left half-disks with \(\varepsilon\Re\sqrt{1\pm w}\), followed by radius tending to infinity and then \(\varepsilon\downarrow0\), gives zero everywhere. Thus \(|q|\le R\) on the curve. Now take the fiber supremum of \(1\) and \(|q|\). Positive excess over \(1\) still gives compactness in both variables by (5). The same submean argument using the modulus itself makes this envelope a bounded subharmonic function on \(\mathbb C\). By Liouville it is constant, and this constant exceeds \(1\) since the component is nonempty. A maximum of \(|q|\) is attained on the normalization, forcing \(q\) to be constant.

A real curve of physical zeros in a nonexceptional meridian has its accumulation points on one-dimensional components of the common zero set. Every such component has \(q\) constant, so at an accumulating physical point with radius \(q_*>1\) the holomorphic function \(U_e(q_*,t)\) vanishes identically in \(t\) by the identity theorem. In particular the field vanishes at the positive axial point of that slice, which is \(t=1\) on every meridian.

## Smooth wall patches and the comparison

Let \(W\) be a connected small smooth two-dimensional wall patch off \(K\) on which the real continued reference field vanishes. No fixed meridian plane can contain a relatively open subpatch of \(W\). In fact the restriction of the field to that plane minus its intersection with \(K\) is real analytic on a connected planar domain, since the removed set is a compact line segment. A wall subpatch contained in the plane is open in the plane locally, so vanishing there would force vanishing throughout the punctured plane. On its unbounded real rays the field instead has a unit-modulus incident wave and \(o(1)\) scattered field.

Off the axis, the azimuth map \(\varphi\) on \(W\) has a dense open set of points at which its tangential derivative is nonzero. Otherwise on a nonempty open subpatch its derivative would vanish, so the azimuth would be locally constant and such a subpatch would sit in one meridian plane. If \(\alpha=0\), the exceptional azimuths are those whose transverse directions are perpendicular to \(d\), and they form just one real meridian plane. Excluding that plane still leaves a dense set. The axis also has empty relative interior in \(W\). At each retained point the level of the azimuth map gives a nontrivial local curve in the fixed nonexceptional meridian. Its physical \((q,t)\) coordinates give a non-isolated common zero there. The preceding argument makes the entire meridian of that radius nodal, including its positive axial point.

The axial field as a function of real \(q>1\) is real analytic and nonzero for all sufficiently large \(q\), again by the real far-field decay and unit incident modulus. Its zero set is thus closed and discrete in \((1,\infty)\). By density and continuity of the radius, every point of \(W\) has radius in that same discrete set. Connectedness forces constant \(q\) on \(W\). The full confocal slice at that radius is a connected analytic spheroid. The restricted reference field is real analytic on it, and the patch is relatively open in that slice, so the entire slice is nodal.

Only the original reference slice can be entirely nodal. If a second real slice had zero total field, every full radial mode would vanish at its two levels. Let \(\xi_{\max}\) be the larger level. In (1) the coefficient \(\lambda_{\ell m}-\gamma^2\xi^2+\sigma m^2/p\) has a uniform positive lower bound for all sufficiently large \(\ell\) and all \(|m|\le\ell\) between the levels. In the prolate case \(m^2/p\ge0\). In the oblate case \(p\ge1\), so \(\lambda_{\ell m}-m^2/p\ge\ell-\gamma^2\). Integrating (1) against the conjugate radial mode and using \(p>0\) forces those high modes to vanish between the levels, and ODE uniqueness extends their vanishing to all exterior slices. The exterior total field on each large real slice would therefore lie in one fixed finite-dimensional angular span. Each coefficient in that span tends to zero. Indeed the real scattered field is uniformly \(O(\xi^{-1})\), and \(d\cdot X/c=\xi\,d\cdot\omega+O(\xi^{-1})\) uniformly on the sphere. Pairing the incident exponential with a fixed angular function then tends to zero by rotating \(d\) to the polar direction and applying the one-variable Riemann–Lebesgue lemma to its azimuthal average. This contradicts the fact that the total field has \(L^2(S^2)\) norm tending to \(\sqrt{4\pi}\). Hence every such smooth wall patch lies on \(\Gamma_0\). [Oblate radial-potential bound in Lean](../InverseScattering/SpheroidalMeridian.lean)

There is also a uniform-norm proof of the last contradiction, with the angular cutoff step checked in Lean. In vector form the chart is
\[
 X(q,\omega)/c=\tfrac q2\omega+
       \tfrac{\sigma}{2q}(2\omega_3 e_3-\omega).
\]
Restrict the real angular sphere to \(\omega(\eta)=\eta d+\sqrt{1-\eta^2}\,v\) for a fixed real unit \(v\perp d\). Set \(t=\gamma q/2\). The incident phase is exactly \(t\eta+[\sigma\gamma^2/(4t)]g(\eta)\), where \(g(\eta)=d\cdot(2\omega_3 e_3-\omega)\) has modulus at most one by orthogonality of the reflection. The scattered correction is uniformly small there as \(t\to\infty\). A finite angular subspace on the sphere restricts to a finite-dimensional space of continuous profiles on this interval. The arbitrarily large frequencies where the pure profiles stay at least \(1/2\) away from any vector in that space contradict the small reciprocal phase error and scattered correction. [Lean reciprocal phase theorem](../InverseScattering/ProlateAngularCutoff.lean) · [Angular profile separation](../InverseScattering/OscillatoryIncidence.lean)

For the comparison obstacle, let \(E\) be the component containing infinity of \(\mathbb R^3\setminus(\overline D\cup K)\). Rellich and unique continuation identify the reference continuation with the physical comparison total field on \(E\). At a point of \(\partial E\setminus K\) the smooth local comparison exterior meets \(E\) and is connected, so the comparison boundary gives a nodal patch off \(K\). Thus \(\partial E\subseteq\Gamma_0\cup K\). The connected exterior of \(D_0\) lies entirely in \(E\). The open set \(D_0\setminus K\) is also connected, by moving along outward rays to a connected inner collar of \(\Gamma_0\). It cannot lie entirely in \(E\), since that would force the nonempty open \(D\) to lie in \(\Gamma_0\cup K\). Therefore \(E\) is exactly the exterior of \(D_0\), and \(\Gamma_0\subseteq\partial D\). The assumption that the comparison exterior is connected then rules out exterior points inside \(\Gamma_0\), because their path to infinity would cross that wall. Smooth regularity gives \(D=\operatorname{int}\overline D=D_0\). [Detailed exterior-component geometry](spheroidal-nodal-projection.md#arbitrary-comparison-obstacles)

The argument is specific to a separable reference with a common physical point on all the meridians and the complex growth bound (4). Its discrete factorial recurrence and the meridian coefficient and reciprocal bounds are kernel-checked in Lean. The full scattering and complex analytic proof above is at paper level.
