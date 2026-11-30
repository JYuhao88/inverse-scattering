# Quantitative wall residuals of a fixed inner scattering field

Fix a bounded smooth sound-soft inner obstacle \(D\subset\mathbb R^3\) with connected exterior, a positive wavenumber and a unit incident plane wave. Let \(u\) be its physical total field. A trial outer obstacle \(O\) has smooth boundary, connected exterior and strictly encloses \(D\). Define its wall residual
\[
                         \mathcal R(O)=\sup_{\partial O}|u|.
\]
This evaluates the fixed inner field on the trial wall, without solving the trial outer direct problem. Exact full complex far-field equality is equivalent to \(\mathcal R(O)=0\), by Rellich, connected exterior continuation and direct uniqueness. The estimates below concern \(\mathcal R\); they give no modulus from a noisy far-field norm to this wall residual. [Shell and exterior matching](shell-matching.md)

For axial incidence in the common mirror class, one can instead put \(f=|E|^2+|O_{\mathrm{odd}}|^2\) for the two physical standing total fields and use \(\sup_{\partial O}\sqrt f\). The two fields are recoverable from the axial data by reflection, vanish on every matching outer wall, and satisfy \(f\to1\) uniformly at infinity. For the general statement below use \(f=|u|^2\), which has the same far-zone property.

## Volume stability without outer regularity bounds

Fix a compact semialgebraic collar \(P\) with \(\overline D\subset\operatorname{int}P\), and require \(P\subset O\). For some fixed \(R\), let \(W=B_R\setminus P\). There is a finite list of regular-open sets \(C_S\), depending only on the fixed field and \(P\), and numbers \(C,\alpha,\epsilon_0>0\), such that every trial wall with \(\mathcal R(O)\le\epsilon<\epsilon_0\) obeys
\[
                              \min_S|O\mathbin\triangle C_S|\le C\epsilon^\alpha .
\tag{1}
\]
The candidates \(C_S\) need not all have smooth boundary or connected exterior. In particular the result imposes no uniform area, curvature, derivative or parametrization bounds on the trial walls. If the fixed inner \(D\) is real analytic, the same statement holds with \(P=\overline D\), allowing arbitrary positive inner-to-outer clearances.

Choose \(R\) so that \(P\subset B_R\) and \(\sqrt f\ge 1/2\) on \(\mathbb R^3\setminus B_R\). Every small-residual trial wall lies in \(B_R\). Its whole bounded solid lies there too, because a point of \(O\) outside \(B_R\) could follow the outward radial ray to produce a boundary point outside \(B_R\). The function \(f\) is analytic in a neighborhood of \(\overline W\), since that set is separated from the fixed inner wall. For analytic \(D\), up-to-wall analytic Dirichlet regularity gives the same local analytic germs when \(\overline W\) touches \(D\). Finite analytic charts suffice both to define \(f\) in \(\mathbb R_{\mathrm{an}}\) on \(W\) and to bound the derivatives near the fixed boundary. No assumption on the shape of \(P\)'s boundary beyond the stated definability is needed. Any holes of \(P\) are simply included in \(W\). [Analytic extension at the fixed inner wall](exceptional-frequencies.md#analytic-inner-boundaries-and-unrestricted-separation)

There are finitely many components \(\Omega_j\) of \(\{x\in W:f(x)>0\}\). For some \(\eta>0\), definable triviality of \(f:W\to\mathbb R\) provides a product homeomorphism over \(0<f<\eta\). If there are no such values, the following retraction is the identity. For \(0<h<\eta\), slide every point of \(0<f<h\) along its product fiber coordinate to the same fiber point at level \(h\), fixing all points with \(f\ge h\). The map is continuous at \(f=h\) by the product homeomorphism. Every moved point follows a path in \(0<f\) and stays in its original component. Thus \(\Omega_j\cap\{f\ge h\}\) is a nonempty connected image of \(\Omega_j\), including components lying in a hole of \(P\). [Definable Hardt triviality, Coste, Theorem 5.22](https://arxiv.org/pdf/2611.32426#page=63)

Take \(h=2\epsilon^2<\eta\). Each such connected core is disjoint from \(\partial O\) and hence lies wholly inside \(O\) or in its exterior. Let \(S\) be the labels of the inside cores and define the fixed list by
\[
                   C_S=\operatorname{int}\overline{P\cup\bigcup_{j\in S}\Omega_j}.
\]
Inside any \(\Omega_j\), the regular-open hull contains the whole component if selected and is disjoint from it otherwise. For the latter, each point of an unselected open component has a neighborhood there disjoint from all selected components and \(P\). Thus \(O\) and \(C_S\) agree where \(f\ge h\) in \(W\). Both contain \(\operatorname{int}P\) and lie in \(\overline B_R\). The boundaries of \(P\) and \(B_R\) have measure zero, so
\[
                          |O\triangle C_S|\le |\{x\in W:f(x)<h\}| .
\tag{2}
\]
At zero residual an exact smooth obstruction is recovered by its component labels as in the original nodal reconstruction. The small-residual statement only needs the fixed, possibly irregular list. [Exact reconstruction](nodal-count.md#recovering-an-enclosing-obstacle-from-its-components) · [Connected-core labelling in Lean](../InverseScattering/NodalResidualCores.lean)

Here is an explicit power in (2) once lower bounds on finitely many local derivatives are known. At each zero in the compact layer \(\overline W\), the nontrivial analytic germ of \(f\) has a nonzero directional derivative of some finite order \(m\ge1\). An analytic germ cannot vanish identically there by interior unique continuation, including germs based on the analytic inner wall. Take finitely many small rotated boxes covering the zeros so that in box \(i\), one directional derivative of order \(m_i\) has modulus at least \(\sigma_i>0\); on the compact remainder \(f\) has a positive minimum. In a line interval of any box, if the sublevel \(|f|<h\) has length \(\ell>0\), choose \(m_i+1\) points of the sublevel pairwise separated by more than \(\ell/(4m_i)\). This is possible greedily because a maximal family with at most \(m_i\) such points would cover the sublevel by intervals of total length at most \(\ell/2\). The divided difference at these points is at most \((m_i+1)h(4m_i/\ell)^{m_i}\) in modulus, while its mean-value formula makes it at least \(\sigma_i/m_i!\). Fubini bounds the sublevel in each box by the cross-sectional area of the box times
\[
                          4m_i\left(\frac{(m_i+1)m_i!\,h}{\sigma_i}\right)^{1/m_i}.
\]
Summing gives (1) with \(\alpha=2/\max_i m_i\), after shrinking the threshold. If there are no zeros on \(\overline W\), the small sublevel is empty. Thus any prescribed positive volume distance from this finite list provides a positive wall-residual bound even when the trial wall can oscillate arbitrarily rapidly. In particular a family of trial walls each with residual at most \(\epsilon\) and pairwise symmetric-difference volumes greater than \(2C\epsilon^\alpha\) has at most \(2^M\) members, where \(M\) is the number of component labels. This follows from the triangle inequality for symmetric-difference volume.

## The optimal wall residual for a fixed connected collar

Fix a connected compact \(P\) with \(\overline D\subset\operatorname{int}P\). It need not be semialgebraic for this part. Write \(F=\sqrt f\) on the fixed exterior and let
\[
 A_s=\{x\in\mathbb R^3\setminus\overline D:F(x)\ge s\},\qquad
 \beta=\sup\bigl(\{0\}\cup
    \{s\in(0,1): \text{the component of }P\cup A_s\text{ containing }P
                   \text{ is unbounded}\}\bigr).
\]
Then
\[
       \boxed{\displaystyle
          \inf_{\substack{O\text{ smooth and bounded}\\
                           P\subset O,\ O\text{ has connected exterior}}}
                       \ \sup_{\partial O}F=\beta .}
\tag{3}
\]
If desired the infimum can require \(O\) connected as well. When \(P\) and \(F\) are rotation or mirror invariant, it can require the same symmetries of \(O\).

Indeed any unbounded connected component containing \(P\) meets \(\partial O\), because it contains a point of the bounded \(O\) and a point outside \(\overline O\). The intersection is off \(P\) and lies in \(A_s\), showing the lower bound. To prove the reverse for \(\beta<s<1\), note that \(A_s\) is closed in \(\mathbb R^3\). It stays a positive distance outside the fixed inner wall where \(F=0\), and contains the whole complement of some ball by the uniform far-zone limit. It has finitely many components. To check this without any analytic boundary assumption on \(D\), cover its bounded portion by finitely many compact boxes in the fixed exterior, on which \(f\) is analytic. The resulting bounded set is definable, and attaching the connected outer region adds only one more component. Each component of the closed \(A_s\) is closed. The union \(K\) of \(P\) and all components of \(A_s\) meeting \(P\) is compact and connected, and is positively separated from the remaining components. In fact this finite closed decomposition makes \(K\) the component containing \(P\), which is bounded by the definition of \(\beta\).

Choose a smooth bounded open neighborhood \(U\) of \(K\) inside less than half its clearance from the remaining components. One construction convolves distance to \(K\) with a compact radial smooth mollifier and uses a small regular positive sublevel. Its boundary misses \(K\) and all components of \(A_s\) disjoint from \(K\), and thus has \(F<s\). Keep the component containing \(K\) and fill its bounded complementary cavities. Filling means taking the interior of the complement of the unbounded exterior component of its closure. Because the retained \(U\) has compact smooth boundary, the filled boundary consists of exposed components of that boundary and is still smooth. Its exterior is connected, and the new boundary is a subset of the old one, so the strict residual bound survives. If \(P,F\) have the prescribed symmetries, \(K\), its smoothed distance sublevel and its filled component have them as well. This proves the upper bound by taking \(s\downarrow\beta\). When \(\beta=1\), large spheres instead give the upper bound by the far-zone limit.

The value \(\beta>0\) is exactly a positive residual obstruction against all smooth enclosures of \(P\), including those with singular spectral constraints. If \(\beta=0\), smooth enclosures with arbitrarily small wall residual exist. This conclusion about an infimum does not force a smooth exact matching wall to exist.

## The zero-level dichotomy and the canonical variational enclosure

Let \(U_\infty\) be the unique unbounded connected component of \(\{x\in\mathbb R^3\setminus\overline D:F(x)>0\}\). The far-zone bound gives uniqueness, since the whole exterior of a sufficiently large ball belongs to one positive component. For the connected collar \(P\) in (3),
\[
                              \beta>0\quad\Longleftrightarrow\quad
                                   P\cap U_\infty\ne\varnothing .
\tag{4}
\]
If \(p\in P\cap U_\infty\), join \(p\) to a point in the far zone by a path in \(U_\infty\), possible because \(U_\infty\) is open and connected. The path is compact and has positive minimum \(F\). At any level \(s>0\) smaller than this minimum and the far-zone bound, the path joins \(P\) to the unbounded part of \(A_s\). Conversely, if the component of \(P\cup A_s\) containing \(P\) is unbounded at some \(s>0\), the finite closed-component decomposition used in (3) implies that \(P\) meets the unique unbounded component of \(A_s\). That component lies in \(U_\infty\), since \(A_s\subset\{F>0\}\).

Suppose \(\beta=0\), so \(P\subset\mathbb R^3\setminus U_\infty\). Define
\[
     K=\mathbb R^3\setminus U_\infty,\qquad
     O_*=\operatorname{int}K,\qquad
     X_*=\mathbb R^3\setminus\overline{O_*}=\operatorname{int}\overline{U_\infty}.
\tag{5}
\]
The set \(O_*\) is bounded and regular open because it is the interior of a closed set. Every compact \(P'\subset\operatorname{int}P\) is enclosed by \(O_*\), including a smaller collar of positive thickness about \(\overline D\). The equality for the exterior follows by taking complements, and \(X_*\) is connected. It contains \(U_\infty\) as a dense connected subset. Its boundary equals \(\partial O_*\), which lies in \(\partial U_\infty\). This boundary is contained in the fixed inner exterior because \(\overline D\subset\operatorname{int}P\subset O_*\). There \(F=0\) at every boundary point. Otherwise a positive ball about a boundary point of \(U_\infty\) would belong to \(U_\infty\) as soon as it meets it. The regularization in (5) allows open exterior neighborhoods of interior zero cracks. It preserves the zero-boundary assertion by taking a subset of the original frontier. This construction gives a possibly disconnected bounded open solid with connected exterior; connectedness of its interior is not needed for the scattering statement.

The enclosure is maximal among bounded open solids with nodal boundary in the fixed inner exterior. If an open solid \(V\) has such a boundary, \(U_\infty\) does not meet \(\partial V\). Since it is unbounded and connected, \(U_\infty\) lies outside \(V\), and then \(V\subset\operatorname{int}K\). Rotation or reflection invariance of \(F\) also passes to (5), by uniqueness of \(U_\infty\).

The physical inner total field restricts to a variational sound-soft solution on \(X_*\). For this assertion the Dirichlet condition means
\[
                        \chi u\in H^1_0(X_*)\qquad
                              (\chi\in C_c^\infty(\mathbb R^3)).
\tag{6}
\]
The compact new boundary is separated from the fixed inner obstacle. On a neighborhood of it, \(u\) has bounded first derivatives and vanishes on \(\partial X_*\). For a point of \(X_*\) close enough to the boundary, its segment to a nearest boundary point stays in the fixed inner exterior. Thus \(|u(x)|\le C\,\operatorname{dist}(x,\partial X_*)\) there. Both \(u\) and its gradient are bounded on every relevant bounded region of the fixed inner exterior, including the support of \(\chi\) in \(X_*\). Multiply \(\chi u\) by a Lipschitz cutoff in distance to \(X_*^c\), zero within distance \(\epsilon\) and one beyond \(2\epsilon\). The cutoff derivative is at most \(1/\epsilon\), so the resulting gradient error is bounded on a shrinking interior collar of measure tending to zero. The cutoffs converge to \(\chi u\) in \(H^1(X_*)\), and their support stays compactly inside \(X_*\), where they can be mollified. This proves (6) without a trace theorem for the new wall. The weak equation holds since \(X_*\) is contained in the original exterior. The scattered correction is outgoing and has the original far field.

This variational outgoing solution is unique in its usual locally \(H^1\) class with (6). For an outgoing difference \(w\) of two such solutions, use \(\chi w\) as a compactly supported Dirichlet test, where the real radial \(\chi\) equals one inside a large ball and falls to zero on a far annulus. The imaginary part of the weak equation gives zero flux through the far annulus against \(\chi'\). In the free exterior the imaginary Helmholtz flux \(\operatorname{Im}\int_{\partial B_r}\overline w\,\partial_r w\) is independent of \(r\), so it vanishes. The outgoing asymptotic makes this flux \(k\) times the squared far-field norm. Rellich and continuation on connected \(X_*\) give \(w=0\). Thus (5) is an actual same-data obstacle in this variational class. [Rellich and connected propagation](shell-matching.md)

One can locate the remaining smoothness issue. At a point of \(\partial O_*\) where a real physical quadrature has nonzero spatial gradient, its zero set is a regular analytic hypersurface. In a small graph neighborhood its two open sides both have \(F>0\), and each is either contained in \(U_\infty\) or disjoint from it. If both sides were contained in \(U_\infty\), regularization would make the entire neighborhood exterior. If neither were contained, \(U_\infty\) could not meet the neighborhood, since an open set cannot lie in the hypersurface alone. A genuine boundary point therefore has precisely one side in \(U_\infty\). Continuity implies that the entire local separating sheet is nodal, and it is the new boundary there. Possible nonsmooth points are consequently confined to simultaneous critical zeros of the real quadratures. Axisymmetry and reflection preserve that set, but the local Helmholtz equation with those symmetries permits intersecting zero sheets. For example a product of a regular cylindrical \(J_0\) radial mode and an axial sine mode has crossing sheets at their simultaneous zeros. That local example is not a physical plane-wave scattering construction. The dichotomy does not establish that the canonical variational enclosure is smooth or that \(\beta=0\) gives a counterexample within the original smooth class.

For an axisymmetric inner obstacle under axial incidence, the possible nonsmooth set is contained in finitely many circular rings and axial points. Choose any one nontrivial axisymmetric real quadrature \(v\). Every possible nonsmooth point is a critical zero of \(v\). Away from the axis, the first nonzero meridional Taylor term of \(v\) at such a point is planar harmonic, since the cylindrical first-order term has lower differential order. It is \(\operatorname{Re}(C(\rho+iz)^m)\) in coordinates translated to that point, with \(C\ne0\) and \(m\ge2\). Its gradient has constant positive modulus on the meridional unit circle. The Taylor remainder thus excludes other meridional critical zeros in a sufficiently small punctured disk. At an axial critical zero the first homogeneous term in three dimensions is a nonzero zonal harmonic \(c r^m P_m(z/r)\) in coordinates centered there. Its gradient also has no zero on the unit sphere. At a pole \(P_m(\pm1)=(\pm1)^m\) gives a nonzero radial derivative, and away from the poles a simultaneous radial and angular zero would require \(P_m\) and \(P_m'\) to vanish together, impossible by the Legendre equation. Here too the Taylor remainder rules out further critical points nearby. Intersect the critical zero set with the compact wall and a fixed closed half-meridian. This is a compact set of isolated points, hence finite. Revolving back gives precisely the stated finite cover of the possible nonsmooth set. This reduces the regularity question to finitely many sites for a fixed axial experiment, while allowing genuine local zero-sheet intersections at those sites.

## What a vanishing infimum forces in the shell spectrum

For a symmetric trial wall the one-wave residual and the paired residual used in the axial analysis are equivalent uniformly. Indeed reflection \(S\) in the equatorial plane gives
\[
 |E(x)|^2+|O_{\rm odd}(x)|^2
       =\tfrac12\bigl(|u(x)|^2+|u(Sx)|^2\bigr).
\]
Their suprema after taking square roots differ by at most a factor \(\sqrt2\), and have the same zero-threshold alternative. For the four-field jet tests use the paired positive set to define \(U_\infty\) and the canonical enclosure.

In that alternative, restrict the four real physical standing fields to \(\Omega_*=O_*\setminus\overline D\). Each belongs to \(H^1_0(\Omega_*)\): use the same interior distance cutoffs on the outer nodal boundary as in (6), and use the smooth homogeneous Dirichlet condition on the inner wall. No boundary smoothness of \(O_*\) is required. The restrictions are independent, since a real combination vanishing throughout a nonempty open part of the shell would vanish in the full connected inner exterior. They solve the weak Dirichlet eigenproblem at \(k^2\), two independent real eigenfunctions in each axisymmetric parity. Hence even an **infimum of zero** over smooth trial walls with a fixed positive collar forces an exact double-or-higher resonance in each sector on the bounded canonical shell.

For example, let \(B_R\) be a centered ball whose exterior has strictly positive paired field throughout, with \(R\) large enough to contain the collar and the entire nodal set. Then \(\Omega_*\subset B_R\setminus\overline D\). If the second eigenvalue of this latter Dirichlet shell in either axisymmetric parity is greater than \(k^2\), the minimax principle applied to the two zero-extended physical modes rules out \(\beta=0\). The optimal residual is then strictly positive against all smooth enclosures of the collar. This obtains a positive-gap implication from a spectral test on a fixed bounding region without computing or assuming existence of a smooth minimizing enclosure.

If the canonical boundary is smooth and the connected inner obstacle is required to have a connected comparison, retain the component of \(O_*\) containing \(\overline D\) and fill its bounded complementary cavities. It still strictly encloses \(\overline D\), has connected exterior, and its boundary consists of smooth exposed components of the old nodal boundary. The original physical total field solves its exterior Dirichlet problem. The [finite jet regularity tests](canonical-enclosure-jet-regularity.md) describe verifiable sufficient conditions for smoothness.
