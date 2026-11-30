# Finite point sources and a two-dimensional standing shell sector

Fix smooth sound-soft \(D_i\Subset D_o\) with connected exteriors, wavenumber \(k>0\), a common rotation axis and equatorial reflection, and one rotation-invariant real mirror sector. Use the pure standing incidence \(I=\cos(kz)\) in the even sector or \(I=\sin(kz)\) in the odd sector. Suppose the real Dirichlet shell eigenspace \(E\) in this sector at \(k^2\) has dimension two. Define \(\mathcal F\) to be the complex linear subspace of smooth angular functions consisting of finite sums of \(e^{-ik\omega\cdot y}P_y(\omega)\), where \(y\) is a real point and \(P_y\) is a polynomial restricted to \(S^2\). This is exactly the far-field class of finite outgoing point multipoles, with harmless normalization constants. Arbitrary finite sums and polynomial degrees are allowed. Put \(\mathcal C h(\omega)=\overline{h(-\omega)}\). The class \(\mathcal F\) is invariant under \(\mathcal C\), and \(\mathcal F_{\mathbb R}\) denotes its fixed real form.

For \(v\in E\), use the shell outward normals on both walls and write \(S_v=S_o t_o(v)\) and
\[
 g_v=\frac{k}{16\pi^2}P_ot_o(v),\qquad
 P_o t(\omega)=\int_{\Gamma_o}e^{-ik\omega\cdot y}t(y)\,dS_y.
\]
The trace densities are real, so \(\mathcal Cg_v=g_v\). The factor is chosen so that \(\operatorname{Im}S_v=H_{g_v}\), with \(H_g(x)=\int_{S^2}e^{ik\omega\cdot x}g(\omega)\,dS_\omega\), on both sides of the wall and with entire continuation. We consider the real rank of \(v\mapsto[g_v]\) in the quotient of the angular real form by \(\mathcal F_{\mathbb R}\). [Shell layer identities](resonant-incidence-test.md#what-the-outgoing-layer-coefficients-detect)

## What a single finite quadrature implies

Assume temporarily that \(I\) matches on the pair. Write \(p=\operatorname{Re}u\), \(q=\operatorname{Im}u\) for the real and imaginary parts of the common physical total field in the shell, and use the same symbols for their continuations through the outer exterior. They form a real basis of \(E\). Their physical outgoing amplitude is \(A=-4\pi(g_p+i g_q)/k\). Thus the two \(\mathcal C\)-quadratures of \(A\) are the radiations of \(p,q\) up to real constants. The [full finite-source obstruction](finite-point-sources.md) gives \(A\notin\mathcal F\). In particular \(g_p,g_q\) cannot both belong to \(\mathcal F_{\mathbb R}\), and the real quotient rank is at least one.

Let \(Jp=q\), \(Jq=-p\) and \(v=a p+b q\) for real \(a,b\). The physical representation \(u=I-S_p-iS_q\) gives, in the outer exterior,
\[
 v=aI+H_{g_{Jv}+i g_v}-S_v . \tag{1}
\]
The continuation of \(v\) from the inner total field has zero Dirichlet values on both walls at a match. Subtracting the entire incident part in (1) leaves an outgoing field at large radius, so direct uniqueness identifies (1) as a common physical scattering solution for that **modified** incidence.

If \(v\ne0\) and \(g_v\in\mathcal F_{\mathbb R}\), then \(g_{Jv}\notin\mathcal F_{\mathbb R}\). Otherwise the basis \(v,Jv\) would put \(g_p+i g_q\) in \(\mathcal F\). Hence the quotient rank is exactly one, and (1) gives an incident correction with a nonfinite angular density, even though its scattered field is finite-source. The real field \(Jv=-b p+a q\) has the complementary incident part \(-b I+H_{-g_v+i g_{Jv}}\). A finite correction in one real part alone gives no non-scattering result.

If \(g_v=0\), then \(S_v\) vanishes in the outer exterior by Rellich. Formula (1) makes \(aI+H_{g_{Jv}}\) itself a non-scattering incidence on both walls. Here \(a\ne0\): the wall optical identity
\[
 -\int_{\Gamma_o}I\,t_o(q)\,dS=k\|A\|_{L^2(S^2)}^2>0
\]
implies \(g_q\ne0\), since a nonradiating trace pairs to zero with \(I\) by the interior Green identity. Normalizing the nonradiating direction as \(v=p+\beta q\) gives \(g_p=-\beta g_q\), so its corrected incidence is \(I+(1+\beta^2)H_{g_q}\). This is the actual radiation-rank-one case. Its regular correction is nonfinite by the full-amplitude obstruction. The explicit regular-corrected nodal examples show why the mere existence of a standing atom with a smooth non-scattering correction is insufficient. Those examples do not establish the required relation between correction and physical radiation here. [Spectral budget and optical identity](interface-spectral-budget.md#which-part-of-the-budget-is-used-by-a-physical-match) · [Odd corrected nodal examples](standing-corrected-nodes.md)

## A finite quadrature gives an independent illumination test

Formula (1) complexifies. For \(w=c p+d q\) with \(c,d\in\mathbb C\), the entire incident wave and outgoing amplitude are, respectively,
\[
 c I+H_{(c+i d)\eta},\qquad
 -\frac{4\pi}{k}(c g_p+d g_q),\qquad \eta=g_q+i g_p .
\]
The density \(\eta\) does not belong to \(\mathcal F\) because it is a nonzero complex scalar times \(\mathcal C A\). Its coefficient vanishes exactly when \(d=i c\), which gives the original pure-standing solution line. Thus every nonzero common total field in \(E\otimes\mathbb C\) whose scattered amplitude belongs to \(\mathcal F\) has a regular incident correction outside \(\mathcal F\). Taking a complex linear combination of the two real modes cannot simultaneously make that correction finite and make the outgoing amplitude finite.

The smooth common incidence space in the sector is exactly \(\mathbb C\eta\). Indeed any smooth common incidence restricts to \(E\otimes\mathbb C\). The incident field producing that restriction is unique, by continuation and uniqueness of the incoming angular coefficients. An atomic standing component cannot occur in a smooth incident density. Conversely \(q\) alone is produced by the smooth incident density \(i\eta\). It follows that **every nonzero incident Herglotz density in \(\mathcal F\) in the sector separates the two obstacles**, conditional on the hypothetical exact-double pure-standing match. Specifically, if \(g_v\in\mathcal F_{\mathbb R}\setminus\{0\}\) for one quadrature, one obtains the separating illumination \(H_{g_v}\). Such an illumination is a finite superposition of translates and derivatives of \(\sin(k|x|)/(k|x|)\), by the spherical average of a plane wave. A mismatch for this new illumination is compatible with equality for the original standing incidence. [Exact-double incidence saturation](time-reversal.md#the-regular-matching-line-at-exact-multiplicity-two)

## Localization of finite multipole centers

Independently of a scattering match, if \(g_v\in\mathcal F\) for a shell mode \(v\), every genuine center of its representing multipole field lies in \(D_i\). To show this, let \(M\) be a finite outgoing multipole field with the far field of \(S_v\), absorbing the factor relating \(g_v\) to the far field. Merge terms at each center and discard any removable singularities. The two-wall zero-extension identity identifies the far field of \(S_v\) with that of \(-S_i t_i(v)\). Thus \(M=-S_i t_i(v)\) throughout the inner exterior away from the finitely many centers, by Rellich and unique continuation. The exterior with finitely many points removed is connected. An exterior center is impossible since the inner-wall layer is regular at every exterior point. A wall center is also impossible. The layer is continuous and bounded near a smooth wall point. A nonzero finite multipole at that point has leading singular term \(r^{-\ell-1}\) times a nonzero spherical harmonic of its highest surviving degree \(\ell\). It cannot remain bounded in an open cone of exterior directions. Such a cone exists at a smooth wall point, and a nonzero spherical harmonic has some nonzero value in it. The other centers contribute regular functions near the point.

The genuine centers of a finite-source amplitude are unique. Two finite outgoing representations agree near infinity by Rellich and off both center sets by unique continuation. Hence their singular centers are identical. Rotating an invariant angular amplitude rotates this center set into itself. A finite set invariant under all rotations about the common axis can only consist of axial points, and mirror parity takes every center to its reflected partner. Thus a genuine finite-source component of \(g_v\) can only have centers on the part of the axis lying inside \(D_i\).

As a consequence, if \(D_i\) is disjoint from the axis, the finite-source quotient rank equals the ordinary radiating rank for all rotation-invariant shell modes. If in addition \(k^2\) is outside the solid Dirichlet spectrum of either obstacle in the chosen sector, then \(P_ot_o\) is injective on that shell sector. In that case an exactly two-dimensional shell sector has quotient rank two, even without assuming a pure-standing match. The nonradiating alternative at simultaneous solid resonance remains possible by this argument. [Nonradiating kernel and solid resonances](resonant-incidence-test.md#what-the-outgoing-layer-coefficients-detect)

## Exact double resonance alone cannot impose any quotient rank

Concentric spheres give exact-double rotation-invariant shell spectra in either parity while all mode radiations in that sector belong to \(\mathcal F\). To see this, use radii \(a,1\), with \(0<a<1\), and let \(\lambda_{\ell,n}(a)\) be the \(n\)-th Dirichlet eigenvalue of
\[
 -v''+\frac{\ell(\ell+1)}{r^2}v=\lambda v,\qquad a<r<1.
\]
Each radial eigenvalue is simple. For fixed \(n\), the eigenvalues strictly increase with \(\ell\) by the Rayleigh quotient and the uniform positive difference of centrifugal potentials. Rescaling the interval to \((0,1)\) also gives continuity in \(a\) by min–max. In fact
\[
 \frac{n^2\pi^2}{(1-a)^2}+\ell(\ell+1)
 \ \le\ \lambda_{\ell,n}(a)\
 \le\ \frac{n^2\pi^2}{(1-a)^2}+\ell(\ell+1)/a^2.
\]
Take \((\ell_0,L)=(0,8)\) in the even sector and \((1,9)\) in the odd sector. The bounds give \(\lambda_{L,1}>\lambda_{\ell_0,2}\) at \(a=1/4\) and \(\lambda_{L,1}<\lambda_{\ell_0,2}\) at \(a=9/10\). At an intermediate equality the only modes in the specified sector are \((L,1)\) and \((\ell_0,2)\), by strict ordering in \(\ell\) for each \(n\) and in radial index for each \(\ell\). On the outer sphere their traces are multiples of their zonal harmonics, so the Fourier sphere transform preserves the two harmonic degrees. These amplitudes belong to the point-source class at the common center. [Plane-wave spherical harmonic expansion](https://dlmf.nist.gov/10.60.E7)

These exact-double shells have quotient rank zero and are excluded as pure-standing matches by the full-amplitude obstruction. They show why the shell spectrum and the two-wall source cancellation alone cannot prove even a positive quotient rank. Under a putative pure-standing match, outside the axis-disjoint nonresonant case above, the argument forces at least one quotient direction and gives the independent illumination test for a finite quadrature. It does not exclude a single finite-source quadrature with nonfinite companion at arbitrary geometry. No physical pair matching the pure standing incidence is supplied here.
