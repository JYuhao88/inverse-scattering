# Testing the incident wave using resonant shell traces

Fix strictly nested smooth sound-soft obstacles \(D_i\Subset D_o\) with connected exteriors. Write \(\Omega=D_o\setminus\overline D_i\), \(\Gamma_o=\partial D_o\), and take the normal on \(\Gamma_o\) pointing out of \(D_o\). Assume \(D_o\) is connected when using an interior test on a single ball. For the exact-double discussion the domains share a rotation axis and the equatorial mirror, and the incidence is axial. Work in one axisymmetric mirror sector at a time. Write \(I(x)=\cos(kz)\) or \(\sin(kz)\), and let \(T\) be the real space of outer normal traces of real Dirichlet shell eigenfunctions in that sector at \(k^2\). The full axial measurement matches precisely when both standing incidences match. [Shell modes from one plane wave](shell-matching.md)

Use the outgoing fundamental solution \(\Phi_k(x,y)=e^{ik|x-y|}/(4\pi|x-y|)\) and write \(S_o t(x)=\int_{\Gamma_o}\Phi_k(x,y)t(y)\,dS_y\). All trace calculations use exact shell eigenspaces at the indicated \(k^2\).

## An exact interior test using only shell modes

In a sector, there is a match for the prescribed entire incident field \(I\) if and only if there exists \(t\in T\otimes_{\mathbb R}\mathbb C\) such that
\[
 S_o t=I\quad\text{in }D_o. \tag{1}
\]
This requires the entire incident field to be prescribed and the physical direct problem to use an outgoing scattered field. The analytic boundary assumption of the [meridional ODE test](meridian-trace-ode.md) is unnecessary for (1).

For necessity, write \(u_o=I+s_o\) for the outer total field and \(t=\partial_\nu u_o\) on \(\Gamma_o\). At a match the inner total field restricts to a shell eigenfunction with the same outer normal trace. If \(u_o^{\rm ext}\) is \(u_o\) outside the obstacle and zero inside it, then
\[
 (-\Delta-k^2)u_o^{\rm ext}=-t\,\delta_{\Gamma_o}.
\]
The sign comes from the normal of the exterior domain pointing into the obstacle. Adding \(S_o t\) produces an entire solution whose difference from \(I\) is outgoing near infinity, so that difference vanishes by free-space outgoing uniqueness. Inside \(D_o\) this gives (1). Equivalently, exterior Green representation gives \(u_o=I-S_o t\) outside and its companion interior identity gives (1). [Colton–Kress, Theorem 2.6 and formula (2.20)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

Conversely choose a shell eigenfunction with complex outer trace \(t\) satisfying (1). On the outer exterior define \(w=I-S_o t\). Continuity of the layer gives zero Dirichlet data for \(w\). The interior minus exterior normal derivative of \(S_o t\), both measured in the direction out of \(D_o\), equals \(t\). The interior derivative is \(\partial_\nu I\) by (1), hence the exterior normal derivative of \(w\) equals \(t\). Direct uniqueness identifies \(w\) with the outer physical total field. Gluing the shell eigenfunction to \(w\) gives the inner total field by weak Green's identity and direct uniqueness. This proves the test in both directions, including at an interior eigenvalue of the solid outer domain. [Colton–Kress, single-layer jump and sound-soft uniqueness](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

The map \(t\mapsto S_o t|_{D_o}\) is injective. If its value is zero, continuity gives zero exterior Dirichlet data, outgoing uniqueness gives zero in the exterior, and the jump gives \(t=0\). Since both sides of (1) are analytic inside connected \(D_o\), equality on any nonempty interior ball suffices. In particular, for a basis \(t_1,\ldots,t_m\), nonmembership of \(I\) is detected by a nonzero determinant with columns \(S_o t_1,\ldots,S_o t_m,I\) sampled at at most \(m+1\) interior points. Evaluations separate their finite-dimensional span, so any independent family has a full-rank evaluation matrix at some such points.

The [Lean sampling theorem](../InverseScattering/InteriorSamples.lean) proves the equivalence between nonmembership and a nonzero augmented sampling determinant for any independent family of fields. Projecting the layer equation onto the boundary trace space first reduces the number of interior samples needed to one plus the dimension of its nonradiating part. [Projected wall equations](compressed-wall-test.md)

There is also an explicit angular implementation. Pick \(x_0\in D_o\) and use an orthonormal complex spherical harmonic basis \(Y_{\ell n}\). For \(|x-x_0|<\operatorname{dist}(x_0,\Gamma_o)\), the regular spherical-wave coefficient of \(S_o t\) multiplying \(j_\ell(k|x-x_0|)Y_{\ell n}(\widehat{x-x_0})\) is
\[
 C_{\ell n}(t)=ik\int_{\Gamma_o}h_\ell^{(1)}(k|y-x_0|)
          \overline{Y_{\ell n}(\widehat{y-x_0})}\,t(y)\,dS_y.
\]
This is the separated-source addition theorem. On the same ball the coefficient of a plane wave in direction \(d\) is \(4\pi i^\ell e^{ikd\cdot x_0}\overline{Y_{\ell n}(d)}\). Take the prescribed standing combination of the two coefficients for \(d\) and \(-d\). The countable coefficient functionals separate analytic Helmholtz fields on the ball by completeness and the regular radial equation. Therefore if (1) fails, some \(m+1\) coefficient rows have a nonzero augmented determinant. Only shell traces and separated kernel integrals enter this calculation. One can choose any interior center, including for a toroidal outer domain. [DLMF, cosine and sine addition formulas (10.60.1–2) and plane-wave expansion (10.60.7)](https://dlmf.nist.gov/10.60)

## What exact multiplicity two forces at infinity

Suppose the real sector eigenspace has dimension exactly two and the standing incidence matches. Let \(u=I+s\) be the common physical total field restricted from the inner exterior. Its real and imaginary parts restrict to a real shell basis by the standing-phase independence argument. Every real shell mode therefore has a unique continuation \(w_v\) to the entire outer exterior, and for fixed real coefficients \(a,b\) in this basis,
\[
 w_v=aI+a\operatorname{Re}s+b\operatorname{Im}s.
\]
Uniqueness here is Cauchy continuation across an outer wall patch and interior continuation in the connected outer exterior. The latter continuation would also preserve all the symmetries of the original shell mode. Every nonzero mode outside the line spanned by \(\operatorname{Im}u\) has a nonzero standing-wave term. The incident standing wave has nonzero values along a sequence tending to infinity, and the remainder is uniformly \(O(r^{-1})\). Thus the real modes with uniformly \(O(r^{-1})\) exterior continuation form exactly one line. Its nonzero elements fail to be uniformly \(o(r^{-1})\), since the physical outgoing far field is nonzero and the imaginary part of \(e^{ikr}A(\omega)\) has nonzero oscillation in a direction with \(A(\omega)\ne0\). A real outgoing total continuation with decay would vanish, so the decay line consists of real fields with both radial phases. [Standing-phase independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane) · [Time reversal and the smooth correction](time-reversal.md)

In particular any shell mode whose Cauchy continuation has an unavoidable singularity in the physical outer exterior, lacks the growth \(aI+O(r^{-1})\) for every real \(a\), or violates the one-dimensional decay test rules out a match in that sector. To certify a singularity, for example, a continuation on a connected exterior subregion must agree with the shell germ, and its singular behavior must preclude extension at the proposed exterior point. A failed numerical continuation is inconclusive.

Even when every mode passes the growth test, there remains an exact angular cancellation test. Suppose all modes have global matching Cauchy continuations, each of the form \(a(v)I+O(r^{-1})\), with \(a\) a nonzero real linear functional. Pick continuations \(w_R,w_I\) with \(a(w_R)=1\) and \(w_I\) spanning its kernel. Outside a sphere enclosing the obstacles, expand the angular projections of \(w_R-I\) and \(w_I\) in incoming and outgoing spherical Hankel functions. The individual incoming coefficients \(B_R(\ell,n),B_I(\ell,n)\) are fixed by the two radial Cauchy values of each projection at the sphere. The radial Wronskian is nonzero, so these coefficients can be tested without assuming a uniform angular asymptotic expansion for an arbitrary continuation. The vector \(B_I\) is nonzero, because vanishing of all incoming coefficients would make this nonzero real field outgoing. Indeed, a field with all incoming coefficients zero agrees with the outgoing solution for its Dirichlet trace on the enclosing sphere by the harmonic projections and outgoing radial uniqueness.

Matching under these continuation and growth assumptions is equivalent to
\[
 B_R+\zeta B_I=0\quad\text{for some }\zeta\in\mathbb C. \tag{2}
\]
A physical match has exactly such an outgoing correction. Conversely the continuation \(w_R+\zeta w_I\) has the prescribed incident wave and outgoing correction, and its shell Cauchy match gives equality of both physical fields by direct uniqueness. A single nonzero two-row minor in (2) excludes equality. This test still requires the exterior continuations. The interior test (1) avoids constructing them. [DLMF, spherical Hankel Wronskian (10.50.1)](https://dlmf.nist.gov/10.50)

There is a related angular restriction on the *entire* continuation of the incident part. For a real shell mode with real outer trace \(t_v\) and global real exterior continuation \(w_v\), the function \(J_v=w_v^{\rm ext}+\operatorname{Re} S_o t_v\), where \(w_v^{\rm ext}\) is zero inside \(D_o\), is real and entire by the same distribution identity. Let \(t_R,t_I\) be the real and imaginary physical trace basis at a putative exact-double match, and put \(v=a\operatorname{Re}u+b\operatorname{Im}u\) on the shell. Directly splitting \(u=I-S_o(t_R+it_I)\) gives the entire identity
\[
 J_v=aI+a\,\operatorname{Im}S_o t_I-b\,\operatorname{Im}S_o t_R.
\]
For any real density \(t\) on \(\Gamma_o\), \(\operatorname{Im}S_o t\) is an entire Herglotz wave with real-analytic angular density
\[
 \frac{k}{16\pi^2}P_o t(\omega),\qquad
 P_o t(\omega)=\int_{\Gamma_o}e^{-ik\omega\cdot y}t(y)\,dS_y.
\]
This follows by integrating \(e^{ik\omega\cdot(x-y)}\) over the unit sphere. Thus the singular part of any Herglotz angular distribution for \(J_v\) must be the specified axial standing atomic measure times \(a\). Fourier injectivity for distributions supported on the sphere makes this a definite obstruction if an independently constructed incident continuation has different singular angular support. In particular rotation-invariant singular data supported on a nonpolar latitude are also excluded. Global Helmholtz continuation by itself gives no such Herglotz representation. [Time reversal and the standing atomic inputs](time-reversal.md#the-corrected-incidence-is-an-involution)

The [finite-dimensional Lean proof](../InverseScattering/ResonantIncidences.lean) shows that when the complex matching-data space in one sector has dimension two and its ambient regular-data quotient has dimension one, the regular matching data equal the line generated by the nonzero time-reversal correction. At a match with real shell multiplicity two, complex restriction into the shell is injective and the atom and its regular correction are independent, giving exactly this dimension.

The same restriction can be checked entirely on the regular coefficients of the shell layer. Inside \(D_o\), \(S_o t_v=J_v+i\operatorname{Im}S_o t_v\). At an exact-double match the latter expression is \(aI\) plus an entire Herglotz wave with smooth angular density. Therefore for the interior coefficients defined above, each real shell mode must admit some real \(a\) such that
\[
 \left(\sum_{n=-\ell}^{\ell}
   |C_{\ell n}(t_v)-a C_{\ell n}(I)|^2\right)^{1/2}
   =O_N((1+\ell)^{-N})\quad\text{for every }N.
\]
Here \(C_{\ell n}(I)\) denotes the regular coefficient of the prescribed standing field itself. Translating the center to \(x_0\) multiplies a smooth Herglotz density by \(e^{ikx_0\cdot\omega}\), so it remains smooth. The plane-wave expansion identifies the regular coefficient block of the smooth remainder with its spherical harmonic coefficient block times \(4\pi i^\ell\). Repeated integration against the spherical Laplacian gives the rapid bound. A violation for every real \(a\) is an obstruction using only a single shell mode and separated kernel integrals. The decay line must have \(a=0\).

## What the outgoing layer coefficients detect

For a shell eigenfunction \(v\), write \(t_o,t_i\) for its two normal derivatives with the normals **out of the shell**. Extend \(v\) by zero across both walls. Its distributional equation is
\[
 (-\Delta-k^2)\widetilde v=t_o\delta_{\Gamma_o}+t_i\delta_{\Gamma_i},
 \qquad
 \widetilde v=S_o t_o+S_i t_i .
\]
The second identity follows by subtracting the two outgoing layer potentials and using entire outgoing uniqueness. On the sphere \(|\xi|=k\), Fourier transforming the equation gives
\[
 P_o t_o(\omega)+P_i t_i(\omega)=0.
\]
The same identity follows by comparing the outgoing coefficients of the layer representation outside \(D_o\), or by Green's identity against plane waves. It holds for every Dirichlet shell eigenfunction and therefore imposes no additional matching condition on its own.

For the physical outer field \(s_o\), its outgoing angular coefficient is \(A_o=-P_o t_o^{\rm phys}/(4\pi)\). If \(k^2\) is outside the Dirichlet spectrum of the **solid** outer domain \(D_o\), \(P_o\) is injective on boundary densities. A density in its kernel yields a layer with zero outgoing far field and hence zero outside. Continuity gives zero interior Dirichlet data, the nonresonant interior problem gives zero inside, and the jump kills the density. Consequently in this case a match is exactly the angular condition \(-4\pi A_o\in P_o(T\otimes_{\mathbb R}\mathbb C)\). Sampling angular coefficients or directions gives finite augmented determinant witnesses for nonmembership. At solid outer resonance the kernel of \(P_o\) consists precisely of the normal traces of solid-outer Dirichlet eigenfunctions, by the same argument and the zero extension of each such eigenfunction. Then outgoing layer equality determines the density only up to that kernel. Test (1) captures the missing interior information. [Colton–Kress, outgoing far field of the normal layer (2.21)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

If \(t_o\in T\) is nonzero and \(P_o t_o=0\), the zero-extension identity also forces \(P_i t_i=0\). Both layers then vanish outside their respective solid domains. On the shell \(v=S_o t_o\), and inside \(D_i\) one has \(S_o t_o=-S_i t_i\). The common continuous value on \(\Gamma_i\) is zero. Thus \(S_o t_o\) is a Dirichlet eigenfunction on each solid domain, nonzero on each by continuation inside connected \(D_o\). In particular \(P_o|_T\) is injective when either solid domain is nonresonant. This assertion concerns injectivity on the shell trace space. Comparing a sampled physical far field to \(P_o(T)\) alone still requires controlling the nonradiating kernel on the full boundary space when \(D_o\) is resonant.

These criteria test a prescribed shell and incidence. They do not yet show that the standing incident field misses the interior layer image of one sector for every doubly resonant axial pair. The angular cancellation of the two zero-extension sources and the mere existence of a one-dimensional decay line provide no universal contradiction.

## Two-stage angular test at arbitrary finite multiplicity

Keep one standing sector and its prescribed nonzero real incidence \(I\). Let \(T\) be the finite-dimensional real space of shell normal traces on \(\Gamma_o\) in that sector. For \(v\in T\) put \(R_v=\operatorname{Re}S_o v\) in \(D_o\), and write
\[
 H_h(x)=\int_{S^2}e^{ikx\cdot\omega}h(\omega)\,dS_\omega .
\]
Fix \(x_0\in D_o\) and use regular spherical waves centered at \(x_0\), now with a real orthonormal basis \(Y_{\ell n}\) of spherical harmonics so that the coefficients of \(R_v\) are the real parts of the coefficients of \(S_o v\). Define \(\mathcal A\subset T\) by the following condition on \(v\): for some \(a\in\mathbb R\), the regular coefficient block \(\gamma_\ell\) of \(R_v-aI\) satisfies
\[
 \|\gamma_\ell\|_{\ell^2}=O_M((1+\ell)^{-M})\qquad\text{for every }M .
\]
This is equivalent to \(R_v=aI+H_h\) on \(D_o\) for a smooth density \(h\) on \(S^2\). In fact the regular coefficient of \(H_h\) at \((\ell,n)\) is
\[
 4\pi i^\ell\int_{S^2} e^{ikx_0\cdot\omega}h(\omega)
                   Y_{\ell n}(\omega)\,dS_\omega .
\]
A smooth density gives rapid block decay by applying powers of the spherical Laplacian. Conversely, assign the centered density the coefficients \(\gamma_{\ell n}/(4\pi i^\ell)\). Rapid decay and the eigenvalues \(\ell(\ell+1)\) give convergence in every spherical Sobolev space and hence a smooth centered density. Multiplication by \(e^{-ikx_0\cdot\omega}\) gives \(h\). Equality of the regular expansions gives the identity on an interior ball, and analytic continuation gives it throughout connected \(D_o\). This also makes the criterion independent of the center. [DLMF, plane-wave normalization (10.60.7)](https://dlmf.nist.gov/10.60.E7)

For a given \(v\in\mathcal A\) the coefficient \(a(v)\) and the smooth density \(h_v\) are unique. Two decompositions would give an equality of entire waves on an open set and therefore on \(\mathbb R^3\). Fourier injectivity then gives equality of the corresponding measures on the sphere \(|\xi|=k\). The nonzero atomic standing measure at \(\pm kd\) is singular with respect to surface area, so its scalar coefficient and the smooth remainder are determined separately. Thus \(\mathcal A\) is a real subspace and \(a\) and \(h_v\) are real-linear. With \(g_v=(k/16\pi^2)P_o v\) as above and \(\eta_v=h_v+i g_v\), we have
\[
 S_o v=a(v)I+H_{\eta_v}\quad\text{in }D_o\qquad(v\in\mathcal A).
\]

If \(a(\mathcal A)=\{0\}\), the pair cannot match in this sector. Otherwise choose \(v_0\in\mathcal A\) with \(a(v_0)=1\), and let \(\mathcal N=\ker(a:\mathcal A\to\mathbb R)\). The exact second-stage test is
\[
 \boxed{\quad
 \text{a match in the sector}
 \ \Longleftrightarrow\
 -\eta_{v_0}\in\operatorname{span}_{\mathbb C}
          \{\eta_n:n\in\mathcal N\}.
 \quad} \tag{3}
\]
To prove this, write the trace in the interior layer criterion (1) as \(p+iq\), with \(p,q\in T\) real. Its real and imaginary equations are \(R_p=I+H_{g_q}\) and \(R_q=-H_{g_p}\). Consequently \(p,q\in\mathcal A\), \(a(p)=1\), \(a(q)=0\), and \(\eta_p+i\eta_q=0\). In particular \(p=v_0+n_1\) and \(q=n_2\) for real \(n_1,n_2\in\mathcal N\). Conversely, split the coefficients in a complex span representation in (3) into real and imaginary parts to obtain \(-\eta_{v_0}=\eta_{n_1}+i\eta_{n_2}\). Then \(S_o(v_0+n_1+i n_2)=I\) on \(D_o\), as required by (1). Changing \(v_0\) changes the residual by an element of \(\eta(\mathcal N)\). The argument also applies at solid outer Dirichlet resonance. For the complexification of \(\mathcal A\), the [Lean residual theorem](../InverseScattering/AtomicResidual.lean) proves the normalized equation and independence of the chosen \(v_0\) in the quotient.

At a physical match \(q\ne0\). Indeed its shell field is the imaginary part of the standing total field, which is nonzero by standing-phase independence. Its Dirichlet trace is already zero on \(\Gamma_o\), so a zero normal trace there would force that imaginary shell field to vanish by boundary Cauchy uniqueness. Since \(a(p)=1\) and \(a(q)=0\), this gives \(\dim_{\mathbb R}\mathcal A\ge2\). In particular, at exact real multiplicity two a match requires \(\mathcal A=T\) and \(\dim_{\mathbb R}\mathcal N=1\). At larger multiplicity the test uses only the subspace \(\mathcal A\). [Standing-phase independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

For the second stage, choose a real basis \(v_1,\dots,v_s\) of \(\mathcal N\). The smooth densities \(\eta_{v_j}\) are complex linearly independent. A dependence would give an interior layer with zero field and, by injectivity in (1), zero trace density. Spherical harmonic coefficient functionals separate smooth densities. Thus failure of (3) has a finite witness consisting of \(s+1\) coefficient rows with nonzero augmented determinant for \(\eta_{v_1},\dots,\eta_{v_s},\eta_{v_0}\). In the exact-double case this is a two-row minor. This witness presupposes the exact first-stage spaces and densities. Establishing rapid decay remains an infinite-order test, and these conditions leave open whether all eligible pairs can be excluded.
