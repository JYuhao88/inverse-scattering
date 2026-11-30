# Time reversal of a matching sound-soft field

Fix \(k>0\) and smooth bounded sound-soft obstacles \(D_i\Subset D_o\) with connected exteriors. For each obstacle let \(F_j\) be the far-field operator with kernel \(A_j(\omega,\theta)\), using the convention \(s_j(r\omega;\theta)=r^{-1}e^{ikr}A_j(\omega,\theta)+O(r^{-2})\). A density \(g\) gives incident field \(H_g(x)=\int_{S^2} e^{ikx\cdot\theta}g(\theta)\,dS_\theta\). A point mass \(\delta_d\) gives the plane wave. We use densities in
\[
 {\cal V}=C^\infty(S^2)+\operatorname{span}_{\mathbb C}\{\delta_d,\delta_{-d}\},
 \qquad {\cal K}=\{g\in{\cal V}:F_i g=F_o g\}.
\]
The far-field kernel is smooth, so \(F_j\) maps \({\cal V}\) into smooth functions and the formula on \({\cal V}\) is just superposition. On \(L^2(S^2)\) the operators \(F_j\) are compact and normal and
\[
 S_j=I+\frac{ik}{2\pi}F_j
\]
is unitary. Reciprocity gives \({\cal C}S_j{\cal C}=S_j^*\), with \(({\cal C}g)(\theta)=\overline{g(-\theta)}\). All these identities involving the identity and smooth kernels extend to \({\cal V}\) by their kernel formulas. [Colton–Coyle–Monk, Theorems 4.3–4.5](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf#page=24) · [Colton–Kress, reciprocity and kernel analyticity](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=20)

## The corrected incidence is an involution

Put \(c=2\pi/(ik)\). For a smooth density \(h\),
\[
 H_h(r\omega)=\frac{c}{r}
 \bigl(e^{ikr}h(\omega)-e^{-ikr}h(-\omega)\bigr)+O(r^{-2}).
\]
The expansion and its radial derivative follow by integrating in \(t=\omega\cdot\theta\) and integrating by parts twice. The azimuthal average of a smooth density has smooth endpoint values at \(t=\pm1\), equal to \(2\pi h(\pm\omega)\) in the unnormalized integral. The error is uniform in \(\omega\). When a density also has atoms, keep their plane waves separate and apply the expansion to the smooth part.

Write \(g=g_{\rm atom}+h\). Apart from \(H_{g_{\rm atom}}\), the total field for obstacle \(j\) has outgoing coefficient \(c(h+c^{-1}F_jg)\) and incoming coefficient \(-c h(-\omega)\). For the complex conjugate of the total field, the atomic incident field is \(H_{{\cal C}g_{\rm atom}}\). The incoming spherical coefficient of the conjugate is supplied exactly by a Herglotz correction of smooth density \({\cal C}(h+c^{-1}F_j g)\), since \(\overline c=-c\). Subtracting these two incident fields leaves an outgoing solution at \(k\), by the expansion and its radial derivative. The conjugated field still vanishes on the same boundary. Direct uniqueness therefore identifies it as the total field for
\[
 T_j g={\cal C}S_j g,\qquad S_j T_j g={\cal C}g,\qquad T_j^2 g=g .
\]
The second identity also follows by comparing the outgoing coefficient after conjugation.

If \(g\in{\cal K}\), then \(S_i g=S_o g\), hence \(T_i g=T_o g\). The two new scattered fields have the same far field since \(S_i T_i g=S_o T_o g={\cal C}g\). Therefore \(T_j{\cal K}={\cal K}\). Equivalently,
\[
 S_i{\cal K}=S_o{\cal K}={\cal C}{\cal K}
    =\ker_{\cal V}(S_i^*-S_o^*).
\]
The new common incoming data are produced by an anti-linear involution. The full matching space is \(S_i\)-invariant exactly when it is \({\cal C}\)-invariant.

Suppose now the obstacles share the equatorial reflection and \(d\) is axial. Reflection takes a match for \(\delta_d\) to a match for \(\delta_{-d}\). Under the original hypothetical match the smooth density
\[
 h=T_j\delta_d-\delta_{-d}
   =-\frac{ik}{2\pi}\,{\cal C}(A_j(\,\cdot\,,d))
\]
is thus a nonzero common Herglotz incidence. Its nonvanishing follows because a plane wave of unit modulus cannot by itself satisfy the zero Dirichlet condition of a bounded obstacle. In each mirror parity one can use the real standing incidence \(f=(\delta_d+\delta_{-d})/2\) or \(f=(\delta_d-\delta_{-d})/(2i)\). Both satisfy \({\cal C}f=f\). In that sector \(h_f=T_j f-f\) is smooth and the total field it produces is \(\overline{u_j[f]}-u_j[f]=-2i\operatorname{Im}u_j[f]\). The standing incident field is nonzero on some boundary point, by following a horizontal ray from an interior point at a height where that standing wave is nonzero. Thus \(h_f\ne0\). The two corrections have opposite mirror parity, and \(T_j h_f=-h_f\). This recovers the two imaginary standing modes and explains precisely why repeated corrected conjugation yields no further modes. [Standing-mode independence](uniqueness.md)

## The regular matching line at exact multiplicity two

The matching space \({\cal K}\) is finite dimensional. By exterior Rellich and continuation the inner total field for \(g\in{\cal K}\) restricts to a Dirichlet eigenfunction on \(D_o\setminus\overline{D_i}\). This restriction is injective in \(g\). A zero restriction implies a zero total field in the connected inner exterior. Then its incident field must be \(O(r^{-1})\), forcing both coefficients of the atomic plane waves to vanish, for instance by evaluating at two phases on \(x=rd\). The remaining smooth Herglotz field must be outgoing, so its incoming coefficient and hence its density vanish. The shell Dirichlet eigenspace is finite dimensional. [Shell reduction](shell-matching.md)

In the axial, mirror-symmetric setting, restrict to one rotation-invariant mirror sector and let \(f\) be its real standing datum. In that sector the quotient of the incidence space by its smooth densities is the one-dimensional line of the atomic class of \(f\). Suppose the standing field matches and the real shell eigenspace in the sector has dimension exactly two. Its complexification has complex dimension two, so the injective shell restriction bounds the complex matching dimension by two. The matching datum \(f\) and its nonzero smooth correction \(h_f=T_j f-f\) are independent because only \(f\) has an atomic part. They therefore span the sector's matching space, and the smooth common densities are exactly \(\mathbb C h_f\). [Lean quotient and saturation theorem](../InverseScattering/ResonantIncidences.lean)

The physical injectivity and the exact shell dimension are inputs to that Lean statement. This determines the regular matching line at a hypothetical exact-double match. The [interior incidence and incoming-wave tests](resonant-incidence-test.md) give additional conditions for the actual standing wave to match on a prescribed pair.

## Why ordinary scattering iteration needs another hypothesis

Even losslessness, reciprocity and compact perturbations of the identity do not give \(S_i{\cal K}\subseteq{\cal K}\) algebraically. Use ordinary conjugation for \({\cal C}\) in a real basis. Let
\[
 U=\operatorname{diag}(1,i,-1),\qquad
 z=3^{-1/2}(1,e^{-i\pi/4},-i)^{\mathsf T},\qquad
 V=U(I-2zz^*).
\]
Both are unitary. They are symmetric because \(Uz=\overline z\) makes \(Uzz^*=\overline z\,\overline z^{\mathsf T}\) symmetric. Their coincidence space is \(z^\perp\). The real vector \(p=(1,-\sqrt2,1)^{\mathsf T}\) lies in it, but \(z^*Up=(2-2i)/\sqrt3\ne0\). On an infinite Hilbert space append two diagonal unitary tails whose diagonal entries differ at every index and converge to one. This keeps the coincidence space finite and both differences from the identity compact. This is an operator-level test of the inference, with no claim that these matrices are realized by obstacles.

## When a plane wave has an infinite cyclic space

For an individual obstacle, suppose \(\operatorname{span}\{S^n\delta_d:n\ge0\}\) is finite dimensional. Since \(S=I+c^{-1}F\), the smooth space \(W=\operatorname{span}\{F^n\delta_d:n\ge1\}\) is finite dimensional and \(F\)-invariant. Every vector in \(W\) is orthogonal to \(\ker_{L^2} F\). For the first vector this follows from
\(\langle F\delta_d,\phi\rangle=\overline{(F^*\phi)(d)}\) with the inner product linear in its first variable. Here \(F^*\phi\) is smooth and is zero pointwise for \(\phi\in\ker F=\ker F^*\). For the subsequent vectors the usual adjoint identity applies. Thus \(F:W\to W\) is injective and onto. There exists a smooth \(h\in W\) such that \(F(\delta_d-h)=0\).

By Rellich the entire incident field \(e^{ikd\cdot x}-H_h(x)\) vanishes on the obstacle boundary. Its real and imaginary parts are linearly independent on every nonempty open set. Any relation would hold throughout \(\mathbb R^3\) by analytic continuation, and \(H_h=O(r^{-1})\) then lets us evaluate two phases on \(x=rd\) to force both real coefficients to vanish. Hence a finite cyclic space for the plane wave requires interior Dirichlet multiplicity at least two at \(k^2\). In particular, neither a nonresonant nor a simply resonant obstacle has such a finite cyclic space. Under the axial mirror symmetry, the even and odd projections of this entire incident field yield nonzero interior eigenmodes in the two respective rotation-invariant parity sectors. [Far-field kernel and interior Dirichlet data for ordinary Herglotz waves](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf#page=24)

The [proper projection of the common zeros of the two corrected traveling waves](opposed-atomic-projection.md) now rules out the entire corrected plane wave on any bounded wall. The cyclic space is therefore infinite for every obstacle, including at arbitrary solid multiplicity. Commuting far-field operators exclude a traveling match for any strict pair: their commutator has a smooth kernel, commutation extends to the atom, and the common incidence space would contain its entire infinite orbit although shell restriction bounds its dimension. Invariance of the common incidence space under \(\mathcal C\) also suffices. Neither invariance follows from the time-reversal construction. At exact double in both mirror sectors the [first commutator on the original atom](opposed-atomic-projection.md#a-single-commutator-test-at-an-exact-double-in-both-parities) must already be nonzero at a hypothetical match.

Interior resonance can allow genuine singular incident densities in the kernel. For example
\[
 P_\epsilon(x)=\frac{\sin(k|x|)}{k|x|}+\epsilon\cos(kz)
\]
is an entire Helmholtz wave with Herglotz density \((4\pi)^{-1}+\epsilon(\delta_d+\delta_{-d})/2\). The radial derivative of the first term is nonzero on each sphere of radius \(m\pi/k\), \(m\ge1\). For small real \(\epsilon\ne0\), the implicit function theorem uniformly in angle gives closed smooth analytic nodal radial graphs near the first two such spheres. Their bounded interiors are strictly nested, axially and mirror symmetric, and each has a connected exterior. The physical scattered field for \(P_\epsilon\) is zero for both by direct uniqueness. This verifies a resonant obstruction for atomic standing-wave data with a smooth correction. The example uses a different incident wave from the single plane wave in the uniqueness question.

The [Lean operator results](../InverseScattering/RelativeScattering.lean) verify the anti-linear involution, coincidence-space identity and finite-dimensional cyclic obstruction under commutation. The obstacle-specific radiation, smoothing and injective shell restriction are mathematical arguments supplied here.
