# Axial scattering by nested confocal spheroids

Two distinct nested confocal sound-soft spheroids have different complex far fields for one plane wave incident along their common symmetry axis, at every positive wavenumber. The argument treats both prolate and oblate spheroids. It also gives a family of boundary tests for the [normal-trace criterion](trace-witness.md), without a bound on the multiplicity of the shell eigenvalue.

The [focal singularity argument](spheroidal-focal-obstruction.md#identifying-a-spheroid-among-all-axially-illuminated-spheroids) identifies the center, type and focal parameter before applying this calculation. It extends the comparison to any two balls or axially illuminated spheroids, including pairs that are not nested.

## Prolate coordinates and radial coefficients

Let the foci be \(\pm c e_3\), with \(c>0\). A prolate coordinate surface \(\xi=s>1\) is the spheroid with major semiaxis \(cs\) and transverse semiaxis \(c\sqrt{s^2-1}\). The coordinates can be written

\[
 X(\xi,\omega)=c\big(\sqrt{\xi^2-1}\,\omega_1,
                      \sqrt{\xi^2-1}\,\omega_2,\xi\omega_3\big),
 \qquad \omega\in S^2,\quad \eta=\omega_3 .
\]

Take \(1<a<b\) for the inner and outer surfaces and set \(\gamma=kc>0\). For incidence along \(+e_3\), the incident field in these coordinates is \(e^{i\gamma\xi\eta}\). The forward solution is axisymmetric by rotational invariance and forward uniqueness. The same projection argument can use its azimuthal average, since averaging preserves the incident wave and commutes with the PDE. [DLMF, prolate coordinates and Laplacian](https://dlmf.nist.gov/30.13) · [Adelman–Gumerov–Duraiswami, Eqs. (3)–(8)](https://doi.org/10.1121/1.4901318)

Define the angular operator on zonal functions by

\[
 A_\gamma=-\frac{d}{d\eta}\left((1-\eta^2)\frac{d}{d\eta}\right)+\gamma^2\eta^2 .
\]

Use its regular real eigenfunctions \(S_n\), orthonormal in \(L^2(-1,1;d\eta)\), with eigenvalues \(\lambda_n\). They form an orthonormal basis, extend analytically through the two endpoints, and \(\lambda_n\to+\infty\). In the DLMF convention the order is \(m=0\) and our eigenvalue is \(\lambda_n=\lambda_n^0(\gamma^2)+\gamma^2\). The shift accounts for writing the angular potential as \(\gamma^2\eta^2\). [DLMF, angular equation](https://dlmf.nist.gov/30.2.1) · [Regularity and eigenvalue growth](https://dlmf.nist.gov/30.3) · [Completeness](https://dlmf.nist.gov/30.4.9)

For an axisymmetric Helmholtz field \(u\), let \(U(\xi,\eta)=u(X(\xi,\omega))\) and put

\[
 R_n(\xi)=\int_{-1}^{1} U(\xi,\eta)S_n(\eta)\,d\eta .
\]

The Helmholtz equation multiplied by \(c^2(\xi^2-\eta^2)\) is

\[
 \partial_\xi((\xi^2-1)\partial_\xi U)+\gamma^2\xi^2 U-A_\gamma U=0 .
\]

Projecting it onto \(S_n\) gives

\[
 ((\xi^2-1)R_n')'+(\gamma^2\xi^2-\lambda_n)R_n=0. \tag{1}
\]

The projection uses smooth spherical slices. The pullback \(u(X(\xi,\omega))\) is smooth in \((\xi,\omega)\) even at the poles on every compact radial subinterval in the field domain. This permits differentiation under the integral. On zonal functions the derivative term of \(A_\gamma\) is \(-\Delta_{S^2}\), so integration by parts on the closed sphere transfers it to \(S_n\) without endpoint terms. The normalized spherical measure \(d\sigma/(2\pi)\) reduces to \(d\eta\) for zonal integrands. [DLMF, separated prolate radial and angular equations](https://dlmf.nist.gov/30.13.iv)

## Exclusion by the high radial modes

If the far fields agreed, Rellich uniqueness and continuation would give equality of the total fields on the outer exterior. The inner obstacle's total field \(u\), which is already defined across \(\xi=b\), would vanish at both \(\xi=a\) and \(\xi=b\). Consequently each radial coefficient would satisfy \(R_n(a)=R_n(b)=0\). Equation (1) is regular on every \(\xi>1\), including both finite shell endpoints. The coefficient extends as an ODE solution through \(a\) and agrees with its continuous boundary value there.

Multiply (1) by \(\overline{R_n}\), integrate over \((a,b)\), and use the two zero values. This gives

\[
 \int_a^b\left((\xi^2-1)|R_n'|^2+(\lambda_n-\gamma^2\xi^2)|R_n|^2\right)\,d\xi=0 .
\]

When \(\lambda_n\ge\gamma^2b^2\), both terms are nonnegative. Since \(\xi^2-1>0\), the derivative vanishes and the boundary values force \(R_n=0\) throughout the shell. Ordinary differential equation uniqueness propagates that zero to every \(\xi>a\). Thus all constant-\(\xi\) angular profiles of \(u\) would belong to the same finite-dimensional subspace \(V=\operatorname{span}\{S_n:\lambda_n<\gamma^2b^2\}\).

On the coordinate surfaces, \(|X|^2=c^2(\xi^2-1+\eta^2)\), so the outgoing correction is \(O(\xi^{-1})\) uniformly in \(\eta\). The distance of \(e^{i\gamma\xi\eta}\) from \(V\) would therefore tend to zero. Its squared norm is always \(2\), while its projection onto each fixed \(S_n\) tends to zero by the Riemann–Lebesgue lemma. One integration by parts gives the latter decay directly because \(S_n\) is smooth. Since \(V\) is finite-dimensional, the squared distance instead tends to \(2\), a contradiction.

## A boundary test for every sufficiently high degree

Let \(R_n^{\rm out}\) be the coefficient of the actual outer total field, which vanishes at \(b\). Every coefficient is nontrivial. To see this, the angular equation implies \(S_n(-1)\ne 0\). If \(S_n\) had a zero of order \(q\ge1\) at \(\eta=-1\), then writing \(t=\eta+1\) and \(S_n=s_q t^q+O(t^{q+1})\), its angular differential term \(((1-\eta^2)S_n')'\) would have leading coefficient \(2q^2s_q\) at order \(t^{q-1}\). The remaining terms are \(O(t^q)\). Analyticity and nontriviality exclude vanishing to infinite order. The same argument at \(+1\) gives \(S_n(1)\ne0\).

On setting \(r=|X|\), we have \(r=c\xi+O(\xi^{-1})\) and \(X/r=\omega+O(\xi^{-2})\), both uniformly. The uniform far-field expansion with continuous angular amplitude therefore gives the scattered coefficient

\[
 R_n^{\rm sc}(\xi)=C_n\frac{e^{i\gamma\xi}}{\xi}+o(\xi^{-1})
\]

for a complex constant \(C_n\). Two integrations by parts give the incident coefficient

\[
 R_n^{\rm inc}(\xi)=
   \frac{S_n(1)e^{i\gamma\xi}-S_n(-1)e^{-i\gamma\xi}}{i\gamma\xi}
   +O(\xi^{-2}).
\]

Thus the nonzero incoming coefficient of \(e^{-i\gamma\xi}/\xi\) persists in \(R_n^{\rm out}\). In particular \(R_n^{\rm out}\equiv0\) would, after multiplication by \(\xi e^{i\gamma\xi}\) and taking two sequences with \(e^{2i\gamma\xi}=1\) and \(-1\), force this incoming coefficient to vanish. Since \(R_n^{\rm out}(b)=0\), equation (1) then gives \((R_n^{\rm out})'(b)\ne0\) by uniqueness of its initial-value problem.

Take \(\phi(X(b,\omega))=S_n(\omega_3)\) with \(\lambda_n\ge\gamma^2b^2\). On the outer spheroid the metric factors satisfy \(h_\eta h_\varphi/h_\xi=c(b^2-1)\), so for any smooth \(v\)

\[
 \int_{\xi=b}\phi\,\partial_\nu v\,dS=2\pi c(b^2-1)R_{n,v}'(b),
\]

where \(R_{n,v}\) is the projection of the azimuthal average of \(v\). A shell Dirichlet eigenfunction has \(R_{n,v}=0\) by the same two-endpoint energy identity. The pairing with the actual outer total field is nonzero. Each such degree gives a shell-solvable test with a nonzero pairing in the [trace witness criterion](trace-witness.md#an-exterior-test-that-works-at-resonance). [DLMF, metric coefficients](https://dlmf.nist.gov/30.13.ii)

## Oblate spheroids

For nested oblate spheroids take \(0<a<b\) and replace \(\sqrt{\xi^2-1}\) by \(\sqrt{1+\xi^2}\) in \(X\). The Helmholtz equation now uses \(c^2(\xi^2+\eta^2)\) as its multiplier. The regular angular operator becomes \(-\Delta_{S^2}-\gamma^2\eta^2\) on zonal functions, with eigenvalues \(\lambda_n^0(-\gamma^2)-\gamma^2\). They still diverge to \(+\infty\). Equation (1) replaces \(\xi^2-1\) by \(1+\xi^2\), leaving \(\gamma^2\xi^2-\lambda_n\) unchanged. Its energy identity and high-degree cutoff are the same. Also \(r^2=c^2(\xi^2+1-\eta^2)\), giving the same uniform far-zone limits and the same nonzero incoming coefficient. The metric factor in the boundary pairing becomes \(c(b^2+1)\). Both the uniqueness and the explicit test therefore carry over. Reversing the axial plane wave interchanges the endpoints in the incoming coefficient and yields the same conclusions. [DLMF, oblate coordinates, Laplacian, and separation](https://dlmf.nist.gov/30.14)

This derivation is a mathematical note. Direct spheroidal scattering formulas are classical, including axial incidence for sound-soft spheroids. The proof uses a common confocal coordinate and a diagonal angular operator for both boundaries. General nested axisymmetric boundaries need not share such an operator. [Lekner–Boyack, axial spheroidal scattering](https://doi.org/10.1121/1.3575627)


## Transfer to perturbed boundaries

At fixed \(k\) and incidence, a confocal pair has positive far-field separation \(\delta=\|F_i-F_o\|\) in the angular norm of the forward shape map. For independently deformed smooth obstacles with far fields \(F_i',F_o'\), the triangle inequality gives \(\|F_i'-F_o'\|\ge\delta-\|F_i'-F_i\|-\|F_o'-F_o\|\). Continuous dependence of the sound-soft far field on smooth boundary deformations therefore gives an open neighborhood of each fixed confocal pair in which nonconfocal pairs are also separated. Strict nesting persists under sufficiently small deformations because the reference boundaries have positive separation. This argument gives no uniform neighborhood over wavenumbers or all shapes. [Kirsch, domain derivative for the Dirichlet far field](https://doi.org/10.1088/0266-5611/9/1/005)

For an arbitrary star-shaped meridian pair, one can flatten the shell by choosing \(r(\tau,\theta)=r_i(\theta)+\tau(r_o(\theta)-r_i(\theta))\). The physical angular derivative at fixed radius is \(\partial_\theta|_r=\partial_\theta|_\tau-(r_\theta/r_\tau)\partial_\tau\). In general the angular Laplacian introduces mixed radial and angular derivatives. High coefficients are then driven by other coefficients even when they vanish at both endpoints. The homogeneous high-mode argument above depends on exact separation. The [quantitative trace test](trace-witness.md#quantitative-tests-with-angular-coupling) states the strict bound a coupled problem would need.

## Lean coverage

The [prolate coordinate theorem](../InverseScattering/ProlateSeparation.lean) derives the two-boundary contradiction from explicit hypotheses giving the projected equation, continuity, angular eigenvalue growth, and complete biorthogonal tests. Its proof combines [radial uniqueness](../InverseScattering/SpheroidalRadial.lean), [the actual far-field bound on a prolate meridian](../InverseScattering/ProlateMeridian.lean), and [finite-dimensional angular separation](../InverseScattering/OscillatoryIncidence.lean). The last module uses uniform separation of oscillatory profiles on a compact interval. This is an alternative to the integral argument above. The [incoming-coefficient lemma](../InverseScattering/IncomingCoefficient.lean) verifies the noncancellation step of the individual trace test. The spheroidal chart-to-PDE projection, the spectral theory of its angular operator, the full metric pairing, and the oblate extension in this note are paper results.
