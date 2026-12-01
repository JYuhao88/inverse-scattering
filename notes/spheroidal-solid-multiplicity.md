# Algebraic spheroidal comparisons require multiple solid modes

Consider a prolate or oblate sound-soft spheroid, with focal half-distance \(c>0\), and take coordinates centered on it with axis \(e_z\). Use a single plane wave parallel to that axis at \(k>0\). Let \(D\) be a distinct bounded coaxial comparison solid with connected exterior and connected smooth real-analytic wall, with a regular algebraic meridian patch off the axis. The [normalized algebraic continuation](algebraic-meridian-monodromy.md) makes the entire companion \(L\) of the physical spheroidal total field vanish on \(\partial D\) if the far fields agree. It starts from an exposed wall patch with an escape path avoiding the reference focal set and then continues the entire zero trace on the connected wall. The two bodies may be nested in either order, disjoint, or crossing, with no condition on the relative axial centers or focal containment.

Under these hypotheses, a match forces at least **two independent real axisymmetric Dirichlet modes of the solid \(D\)** at \(k^2\). If \(D\) also has the spheroid's equatorial mirror, a match forces at least **two even and two odd independent real axisymmetric Dirichlet modes of \(D\)**. The conditions concern the ordinary Dirichlet spectrum of the comparison solid. For a strictly nested pair they are additional to the shell conditions, and a simple axisymmetric solid eigenvalue still excludes a match when the shell is multiply resonant.

## The companion weights on the real reference slice

Write \(b\) for the reference spheroid's radial coordinate, \(\gamma=kc\), and \(p(\xi)=\xi^2-\sigma\), with \(\sigma=1\) for prolate and \(\sigma=-1\) for oblate. Let \(S_j\) be real orthonormal zonal angular eigenfunctions on \([-1,1]\), with parity \(\epsilon_j\in\{0,1\}\) and \(\lambda_j\to+\infty\). They are entire as scalar functions: the only finite singularities of the angular equation are \(\pm1\), through which the regular angular eigenfunctions are analytic. The separated physical coefficients \(u_j\) satisfy
\[
 (p u_j')'=(\lambda_j-\gamma^2\xi^2)u_j,\qquad u_j(b)=0,\quad u_j'(b)=g_j .
\]
The physical estimates give nonzero \(g_j\) and sufficient decay for normally convergent continuation on compact paths. Write \(F_j\) for the real regular radial function on the real chart and put \(W_j=p(b)F_j(b)g_j\), the conserved Wronskian \(p(F_j u_j'-F_j'u_j)\). [Prolate and oblate separation](https://dlmf.nist.gov/30.13.iv) · [Oblate equation](https://dlmf.nist.gov/30.14.iv) · [Physical coefficients and their decay](spheroidal-focal-obstruction.md#continuation-from-a-spheroid)

In the prolate case use \(F_j(\xi)=S_j(\xi)/S_j(1)\). Reduction of order at \(\xi=1\) gives the logarithmic coefficient \(W_jF_j(\xi)/2\). In the oblate case take
\[
 F_j(\xi)=i^{-\epsilon_j}S_j(i\xi)/S_j(1).
\]
Parity and real Taylor coefficients make this function real at real \(\xi\). The substitution \(s=i\xi\) in the angular equation gives the stated oblate radial equation. Also \(F_j(i)=i^{\epsilon_j}\), so \((u_j/F_j)'=W_j/(p F_j^2)\) has residue \((-1)^{\epsilon_j}W_j/(2i)\) at \(i\). Multiplying the resulting oblate companion by \(i\) fixes a common phase. The residues at the opposite radial singularities have the opposite sign in both cases, which merely replaces the companion by its negative.

With this normalization the companion has angular coefficients on \(\xi=b\)
\[
 L_j(b)= m_j g_j,\qquad
 m_j=\frac{p(b)}2 F_j(b)^2
 \begin{cases}
  1 & \text{prolate},\\
  (-1)^{\epsilon_j} & \text{oblate}.
 \end{cases}
 \tag{1}
\]
These multipliers are real and nonzero for all sufficiently high \(j\). In the prolate case the regular solution with \(F_j(1)=1\) remains at least one up to \(b\) when \(\lambda_j>\gamma^2 b^2\), by the positive Volterra equation. In the oblate case the equation is ordinary at zero. Parity gives either \(F_j'(0)=0\) with \(F_j(0)\ne0\), or \(F_j(0)=0\) with \(F_j'(0)\ne0\), by uniqueness. After a possible real sign change the nonzero initial value or slope is positive. For high \(j\), the integrated radial equation then gives \(F_j(\xi)>0\) on \(0<\xi\le b\): while \(F_j>0\), \(pF_j'\) is increasing, so a first zero is impossible. [Prolate Wronskian and entire companion](prolate-polynomial-wall.md#the-physical-prolate-continuation-and-its-logarithmic-companion)

## The traveling companion has two independent real components

If the real and imaginary parts of \(L\) had a nontrivial real relation, there would be a nonzero constant \(\alpha\in\mathbb C\) with \(\operatorname{Re}(\alpha L)=0\). By (1) the corresponding real quadrature \(\operatorname{Re}(\alpha u)\) of the physical field has zero \(j\)-th radial derivative at \(b\) for all sufficiently high modes. Its Dirichlet data at \(b\) are already zero. Real radial ODE uniqueness makes every high coefficient of the quadrature vanish on the whole radial exterior. It is therefore in one fixed finite-dimensional angular span at every \(\xi>b\).

The incident part of that quadrature is exactly \(\operatorname{Re}(\alpha e^{i\gamma\xi\eta})\). On \([-1,1]\) its \(L^2(d\eta)\) norm tends to \(|\alpha|>0\), by direct integration of the sine and cosine products, while each fixed angular pairing tends to zero by the Riemann–Lebesgue lemma. The scattered part tends uniformly to zero on the spheroidal slices, since \(|X(\xi,\eta)|=c\xi+O(\xi^{-1})\) uniformly. Thus every coefficient in the fixed finite angular span tends to zero although the norm has a nonzero limit. This contradiction proves independence. Independence of the two restrictions to \(D\) follows by unique continuation for the entire real solutions. Zero boundary trace and smoothness give \(H^1_0(D)\) membership, so the restrictions are two actual real solid eigenfunctions.

A translation of the reference center changes the centered plane wave only by a constant phase. Equation (1) and the real-span argument are unchanged after dividing out that phase. The coefficient test is on the ambient spheroidal slice \(\xi=b\), regardless of its position relative to \(D\), since \(L\) is entire. The axisymmetric eigenspace in the conclusion is taken about the reference axis.

## The two standing companions each have real rank two

Suppose now that \(D\) has the mirror through the reference equator. Taking even and odd parts of \(L\), with the odd part divided by \(i\), gives two entire companions vanishing separately on \(\partial D\). Linearity and the matching reference parity imply that their coefficients in (1) are those of the reference standing total fields with incidents \(\cos(kz)\) and \(\sin(kz)\), respectively. Use centered coordinates and first remove the constant phase of the traveling incident if necessary. Reflection in a parallel plane at a different height does not furnish this splitting.

Fix one of the two standing fields and assume a real relation in its companion. The same zero-Cauchy argument gives finite angular support for \(\operatorname{Re}(\alpha u^{\rm st})\) on the real exterior. If \(\operatorname{Re}\alpha\ne0\), its incident part is a nonzero real multiple of the corresponding sine or cosine, and the preceding large-slice argument is unchanged. It remains to treat the imaginary quadrature, which has zero incidence.

In that case every sufficiently high scattered radial coefficient in the chosen parity is real, since the incident coefficient is real and the imaginary part of the total coefficient vanishes on \(\xi>b\). Each reconstructed scattered mode is outgoing. One can see this by projecting the physical far-field expansion with its first derivative on the fixed \(S_j\): the spheroidal chart has \(|X|=c\xi+O(\xi^{-1})\), \(\partial_r\xi=c^{-1}+O(r^{-2})\), and \(\partial_r\eta=O(r^{-3})\) in fixed physical directions, so the reconstructed separated mode satisfies the physical Sommerfeld condition. A real outgoing mode is zero by Rellich, since the imaginary part of \(r(\partial_r-ik)v\) equals \(-krv\) for real \(v\). Thus all sufficiently high scattered radial coefficients in that parity would be zero. [Outgoing character of each reconstructed mode](spheroidal-focal-obstruction.md#why-the-physical-cauchy-coefficients-decay-rapidly-enough)

For completeness, each incident radial coefficient in its occupied parity is a nonzero multiple of \(F_j\). The coefficient of the traveling wave is \(\int_{-1}^1 e^{i\gamma\xi\eta}S_j(\eta)\,d\eta\), an entire function of \(\xi\) satisfying the radial equation by separation. In the prolate case its regularity at \(\xi=1\) forces the Wronskian with \(F_j\) to vanish there, since \(p(1)=0\), and hence it is proportional to \(F_j\). In the oblate case the coefficient has the same \(\xi\)-parity as \(F_j\) by changing \(\eta\) to \(-\eta\) in the integral. This forces the Wronskian to vanish at \(\xi=0\), by the ordinary radial equation. Two integrations by parts as \(\xi\to+\infty\) give
\[
 \int_{-1}^1 e^{i\gamma\xi\eta}S_j(\eta)\,d\eta
 =\frac{S_j(1)e^{i\gamma\xi}-S_j(-1)e^{-i\gamma\xi}}
 {i\gamma\xi}+O_j(\xi^{-2}).
\]
The leading oscillatory function is nonzero because the regular angular functions satisfy \(S_j(\pm1)\ne0\). Taking \(\gamma\xi\) along a sequence where its numerator is nonzero proves the coefficient is nontrivial. By parity this is exactly the cosine coefficient for even \(S_j\), and \(i\) times the sine coefficient for odd \(S_j\). Both angular parity spaces are infinite-dimensional, so they contain arbitrarily high modes. For those modes \(F_j(b)\ne0\). Their nonzero incident trace at \(b\) cannot obey sound-soft cancellation with zero scattered coefficient. This rules out the remaining imaginary-quadrature relation.

Each standing companion consequently supplies two independent real modes on \(D\). Their even and odd spaces intersect only at zero under the common reflection, which gives the four-mode claim. The normalized-curve continuation and this interior spectral test apply to genuine algebraic meridians. They do not make a statement about unrestricted smooth meridians, or about high resonances when the comparison solid already has the required eigenspaces.
