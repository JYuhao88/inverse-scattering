# Strict parity ordering in a matched axial shell

Suppose bounded smooth sound-soft obstacles have connected exteriors and are strictly nested. Assume both are invariant under a common rotation axis and the reflection through its equatorial plane, and use incidence \(e^{ikz}\). Assume the shell meets the equatorial plane, which is automatic when the outer obstacle is connected. If the full far fields match, any ball of radius \(R\) enclosing the outer obstacle must satisfy
\[
 kR>a_{2,2}=9.095011330\ldots,
\]
where \(a_{2,2}\) is the second positive zero of the spherical Bessel function \(j_2\). This improves the [odd-sector second-eigenvalue estimate](analytic-boundary.md#a-sharper-circumscribing-radius-under-both-symmetries). A count on the actual shell gives a stronger test when it is available.

## Work on an equatorial component

For a containing ball centered on the axis and equatorial plane, the fifth mode also charges the part of the ball missing from the shell. The resulting inequalities apply at multiple resonances and give an explicitly certified strict improvement for convex pairs. [Fifth-mode localization](fifth-mode-localization.md)

Write \(\Omega=D_o\setminus\overline D_i\). Choose a connected component \(G\) of \(\Omega\) meeting the mirror plane. Reflection fixes some point of \(G\), so it preserves \(G\). Rotations preserve \(G\) because they are connected to the identity by a path of rotations. If the outer obstacle is connected, a path to the reflection of any point off the plane shows that it meets the plane. Its bounded nonempty relatively open planar slice has a boundary point in \(\partial D_o\), a positive distance from \(\overline D_i\) by strict enclosure. Planar interior points approaching this point belong to \(\Omega\) once they are sufficiently close, so some \(G\) as above exists.

The upper part \(G^+=G\cap\{z>0\}\) is connected. Fold a path in \(G\) between any two of its upper points by \((x_1,x_2,z)\mapsto(x_1,x_2,|z|)\). The folded compact path is still in \(G\). Shift it by a sufficiently small distance upward, keeping it inside \(G\), and connect its shifted endpoints back to the original upper endpoints by vertical segments.

Let \(\lambda_j^+(G)\) and \(\lambda_j^-(G)\) be the ordered Dirichlet eigenvalues, with multiplicity, in the real axisymmetric even and odd sectors. A sector eigenfunction also satisfies the usual weak equation against arbitrary tests, because averaging the test over rotations and projecting to the eigenfunction's parity preserves the weak pairing. For each sign, the two physical shell fields at a match are linearly independent even after restriction to \(G\), since any dependence on that open set propagates to the whole inner exterior by unique continuation. Their restrictions are Dirichlet eigenfunctions on \(G\). One can justify membership in \(H^1_0(G)\) by truncating real function values near zero before taking the limit, as in the nodal-domain counting argument. [Standing-wave independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane) · [Dirichlet truncation](nodal-count.md)

## Strict comparison and index count

For any \(j\ge1\),
\[
 \lambda_j^+(G)<\lambda_j^-(G).
\]
Indeed, the linear map \(Tu=\operatorname{sgn}(z)u\) sends odd Dirichlet functions to even Dirichlet functions and preserves the \(L^2\) and energy inner products. This follows by gluing the two half-domain functions with zero common trace on the plane. Equivalently, extend odd \(u\) by zero outside \(G\) and apply the half-space zero-trace gluing in \(H^1(\mathbb R^3)\). For membership in \(H^1_0(G)\), one can first approximate \(u\) by smooth compactly supported test functions projected to odd parity, glue those approximants, then mollify inside \(G\). Applying min–max to the image of the first \(j\) odd eigenfunctions gives the non-strict comparison. If equality held, take a nonzero vector in that image orthogonal in \(L^2\) to the first \(j-1\) even eigenfunctions. Write \(v=T\sum_{i=1}^j c_i e_i^-\) in the transported orthonormal odd eigenbasis. Its Rayleigh quotient is the weighted average of \(\lambda_i^-\) with weights \(|c_i|^2\), hence is at most \(\lambda_j^-\). Its even expansion has indices \(n\ge j\) by the selected orthogonality, so its quotient is at least \(\lambda_j^+\). Under the hypothesized equality both bounds equal \(\lambda\). For the even coefficients \(b_n\), the energy identity now gives \(\sum_{n\ge j}(\lambda_n^+-\lambda)|b_n|^2=0\). Every summand is nonnegative, so each coefficient at an eigenvalue strictly above \(\lambda\) vanishes. The nonzero vector \(v\) therefore belongs to the even \(\lambda\)-eigenspace. [Lean verification of the equality of spectral weights](../InverseScattering/SpectralWeights.lean) The original odd sum is continuous on any interior ball centered on the plane, by interior regularity of each odd eigenfunction, and vanishes on its equatorial disk. The even eigenfunction equals the odd sum almost everywhere on the open upper half-ball, so their continuous representatives coincide there and have the same zero values on the disk. Its normal derivative is zero by evenness. Cauchy uniqueness on that disk and connectedness of \(G\) make it identically zero, a contradiction.

The lowest odd eigenvalue is simple. Identification with the Dirichlet problem on \(G^+\) uses restriction and odd extension of zero-trace functions. In the restriction direction one may again use odd smooth compactly supported approximants on \(G\). Each approximant vanishes on the plane and can be cut off in a thin planar collar, with \(H^1\) error tending to zero. The positive Dirichlet ground state on connected \(G^+\) is simple and invariant under rotations by positivity and uniqueness, so its simplicity also holds in the axisymmetric sector.

At a match let \(r_-\) count odd eigenvalues strictly below \(k^2\), and let \(m_-,m_+\) count odd and even eigenvalues precisely at \(k^2\). Then \(r_-\ge1\), since \(m_-\ge2\) and the odd ground state is simple. Strict comparison puts at least \(r_-+m_-\) even eigenvalues strictly below \(k^2\). Adding the \(m_+\) eigenvalues precisely at \(k^2\) gives
\[
 \lambda^+_{r_-+m_-+m_+}(G)\le k^2,qquad
 \lambda^-_{r_-+m_-}(G)\le k^2.
\]
In particular the fifth even eigenvalue and third odd eigenvalue must both lie at or below \(k^2\). The same argument uses larger actual multiplicities if the shell has them. Counts alone leave the matching of the actual normal traces to be tested.

## Ball comparison and the fifth even eigenvalue

Choose the origin at the intersection of the mirror and the axis. Central inversion preserves the geometry, so any circumscribing ball of radius \(R\) can be replaced by the origin-centered \(B_R\) by the triangle inequality applied to opposite points of the outer obstacle. Extend Dirichlet eigenfunctions of \(G\) by zero. Zero extension preserves energy, inner products, parity and rotational invariance. Thus min–max puts the fifth axisymmetric even eigenvalue of \(B_R\) at or below \(k^2\). The inequality is strict. In the equality case a nonzero extension in the five-dimensional trial space orthogonal to the first four ball modes would be a ball eigenfunction. It vanishes on the open inner obstacle, contrary to interior unique continuation.

The axisymmetric even spectrum on \(B_R\) has one radial family \(a_{\ell,n}^2/R^2\) for each even \(\ell\), where \(a_{\ell,n}\) is the \(n\)-th positive zero of \(j_\ell\). The radial Sturm min–max form after multiplication by \(r\) has potential \(\ell(\ell+1)/r^2\), so \(a_{\ell,n}\) strictly increases with \(\ell\) for fixed \(n\). Precisely five such roots are at most \(a_{2,2}\), and this root is the largest among the five. To see this, \(j_0\) has positive zeros \(n\pi\), and \(j_1\) has its \(n\)-th positive zero in \((n\pi,n\pi+\pi/2)\) for \(n\ge1\). The explicit recurrence gives \(j_2(2\pi)<0<j_2(3\pi)\), hence \(\pi<a_{2,1}<2\pi\) and \(a_{1,2}<a_{2,2}<3\pi\). At \(x=a_{2,2}\) one has \(j_1(x)>0\), and recurrence gives
\[
 j_4(x)=-7j_1(x)/x<0,\qquad
 j_6(x)=(18x^2-693)j_1(x)/x^3>0 .
\]
The last sign uses \(x>2\pi\). Thus \(a_{4,1}<a_{2,2}\). The second positive zeros of \(j_4,j_6\) are strictly above \(a_{2,2}\) by Sturm comparison, and \(j_6\) has positive sign near zero with simple positive zeros. Its positive sign at \(a_{2,2}\) forces \(a_{6,1}>a_{2,2}\); all higher even angular orders are likewise excluded. The five roots are \(a_{0,1},a_{0,2},a_{2,1},a_{4,1},a_{2,2}\). Therefore the strict ball inequality is \(kR>a_{2,2}\). The decimal is the numerical root of \(j_2(x)=(3/x^3-1/x)\sin x-3\cos x/x^2\) in \((a_{1,2},3\pi)\). [DLMF, spherical Bessel recurrences and zeros](https://dlmf.nist.gov/10.51) · [DLMF, positive zeros](https://dlmf.nist.gov/10.58)

The same spectral counts apply to an axisymmetric, reflection-symmetric container. For example, if \(D_o\) fits inside a cylinder \(\rho<L,\,|z|<H\), its even and odd comparison eigenvalues are respectively
\[
 \frac{b_n^2}{L^2}+\frac{(j-1/2)^2\pi^2}{H^2},\qquad
 \frac{b_n^2}{L^2}+\frac{j^2\pi^2}{H^2},\qquad n,j\ge1 ,
\]
where \(b_n\) are the positive zeros of \(J_0\). Separation follows by choosing regular radial solutions at the axis and Dirichlet modes at the two ends. There must be at least five even and three odd cylinder eigenvalues **strictly** below \(k^2\), by the same zero-extension argument. This gives an explicit test when vertical or radial confinement makes the ball bound weak. [DLMF, positive zeros of \(J_0\)](https://dlmf.nist.gov/10.21)

## The even index from compatible equatorial values

Fix \(\lambda=k^2\) and keep the same connected mirror-invariant component \(G\), with nonempty interior equatorial cut. Work with real axisymmetric functions. On \(G^+\), let \(V\) be the restriction of the even Dirichlet form domain on \(G\), and \(V_0\subset V\) the restriction of the odd domain. The latter inclusion is the sign-folding map above. Let
\[
 Q(u,v)=\int_{G^+}(\nabla u\cdot\nabla v-\lambda uv)\,dx .
\]
Write \(a,b\) for the numbers of even and odd axisymmetric eigenvalues strictly below \(\lambda\). They are the negative indices of \(Q\) on \(V,V_0\). Put \(K=\ker(Q|_{V_0})\), \(d=\dim K\). Represent an equatorial value by a class in the quotient \(V/V_0\). This restricts attention to values admitting a lift with the correct wall conditions. When written in the usual Sobolev trace space, the kernel of the equatorial restriction on \(V\) is \(V_0\), since imposing zero on the cut as well as the physical wall gives the half-shell Dirichlet domain. The compatible classes are those of \(v\in Z=\{v\in V:Q(v,K)=0\}\). For smooth data \(Q(v,K)=0\) is exactly annihilation of the upper half-shell outward normal traces of the odd resonant eigenfunctions, by Green's formula. The variational definition also applies at the edge of the equatorial cut.

Every compatible class \(\tau=[v]\in Z/V_0\) has a Helmholtz lift \(h\in[v]\) with \(Q(h,V_0)=0\). Indeed, set \(V_0'=V_0\cap K^{\perp_{L^2}}\). On this subspace the shifted odd Dirichlet form is invertible as a bounded map to its form dual. Using the form inner product \(\int_{G^+}(\nabla u\cdot\nabla v+uv)\), the representing operator is the identity minus a compact self-adjoint operator through the compact \(L^2\) embedding. The \(L^2\)-orthogonal complement of \(K\) in \(V_0\) is also its form-orthogonal complement, since \(Q(K,V_0)=0\), so the restricted operator has no kernel and is invertible by Fredholm. Solve \(Q(w,\cdot)=Q(v,\cdot)\) on \(V_0'\) and take \(h=v-w\). Any two such lifts differ by an element of \(K\). Thus \(q_D(\tau,\tau')=Q(h,h')\) is well defined on compatible classes, and equals the compatible Dirichlet-to-Neumann form with the outward normal of \(G^+\).

The exact index identity is
\[
 a=b+d+\operatorname{ind}_{-}(q_D),
 \qquad
 \operatorname{ind}_{-}(q_D)=\sup\{\dim M:q_D|_M\text{ is negative definite}\}.
\]
To prove it, first note that \(V\to K^*\), \(v\mapsto Q(v,\cdot)|_K\), is onto. Otherwise some nonzero \(f\in K\) would satisfy \(Q(f,V)=0\). Its even reflection would be a weak eigenfunction on \(G\) by rotation and parity averaging of the tests. Interior regularity gives a classical solution. Its equatorial value is zero since \(f\in V_0\), and its normal derivative there is zero by evenness. Cauchy uniqueness on an interior planar disk and continuation in \(G\) give a contradiction.

Split off \(V_0'\) by \(Q\)-orthogonality, using its invertibility. Its negative index is \(b\). In the remaining space \(F=(V_0')^{\perp_Q}\), use a basis \(f_i\) of \(K\) and choose \(y_j\in F\) with \(Q(f_i,y_j)=\delta_{ij}\). Replace \(y_j\) by \(y_j-\tfrac12\sum_iQ(y_j,y_i)f_i\). The resulting \(2d\)-dimensional span of the \(f_i,y_i\) is nondegenerate, with matrix \(\left(\begin{smallmatrix}0&I\\I&0\end{smallmatrix}\right)\) and negative index \(d\). Its \(Q\)-orthogonal complement in \(F\) represents \(Z/V_0\) with the form \(q_D\). Indeed, within the \(2d\)-dimensional span the annihilator of \(K\) is \(K\) itself, and quotienting by \(V_0=V_0'\oplus K\) removes both previously split pieces. The negative index adds across these orthogonal summands. This gives the equatorial form-domain version of the resonant counting identity. [Friedlander, Dirichlet–Neumann counting](https://doi.org/10.1007/BF00375590) · [Cox–Jakobson–Karpukhin–Sire, resonant identity, Theorem 6.1](https://ems.press/content/serial-article-files/33790?nt=1)

If \(q_D(\tau,\tau)<0\) for one compatible value, the even strict count is at least \(b+d+1\). One can check this without computing the lift by finding \(v\in V\) with \(Q(v,v)<0\) and \(Q(v,e)=0\) for every odd eigenfunction with eigenvalue at most \(\lambda\). The correction \(w\) above then has zero \(L^2\) projection on all the lower odd eigenspaces, hence \(Q(w,w)\ge0\) and \(q_D([v],[v])=Q(v,v)-Q(w,w)<0\). Conversely, a negative compatible value supplies such a \(v\) by taking its Helmholtz lift. At a match \(b\ge1\), \(d\ge2\), and the even eigenspace at \(\lambda\) has dimension at least two. A negative compatible value therefore gives \(\lambda_6^+(G)\le k^2\). The available matching conditions do not yet give the required negative value for every geometry.

## Alternating measured signs on a meridian

There is another conditional way to increase the count using only signs of a physical outer trace. Suppose the upper half-meridian section of the selected shell component, away from the rotation axis, is a Jordan disk. Along its boundary take four distinct regular points of the physical outer wall in cyclic order. If one constant real combination of the two prescribed odd standing Neumann traces has strict alternating signs there, matching would imply
\[
   \lambda^-_4(G)\le k^2,\qquad \lambda^+_6(G)\le k^2 .
\]
In particular, the count rules out a match if either of those two known candidate eigenvalues exceeds the measured $k^2$. Pointwise local independence by itself does not prescribe this cyclic sign pattern.

Indeed, on a matched outer wall the sign of the same real odd shell field just inside each sampled point is the negative of its nonzero exterior normal derivative. Small interior arcs in these sign sets approach the four boundary points. If the two positive samples belong to one sign domain and the two negative samples also belong to one sign domain, join each like-signed pair in its domain. These paths can be chosen to be simple crosscuts with the four prescribed boundary ends. In a Jordan disk crosscuts with interleaved ends meet, which is impossible for strict opposite signs. Thus the upper half has at least three nodal domains. Rotation lifts meridional sign components to three-dimensional ones. A sign path through the axis would also have a positive-radius meridional path by an arbitrarily small perturbation in the same open sign set.

The three restrictions of that field to its sign components are nonzero axisymmetric Dirichlet trial vectors at Rayleigh quotient $k^2$ on the upper half. They belong to its Dirichlet form domain by value truncation. Drop one component to get two trial vectors vanishing on its nonempty interior. If the second upper Dirichlet eigenvalue were exactly $k^2$, a nonzero linear combination orthogonal to the ground state would attain that eigenvalue and vanish on this open region. Unique continuation forbids this. Hence at least two odd eigenvalues are strictly below $k^2$. Adding the two odd modes at resonance gives the fourth odd count, and strict parity ordering plus the two even modes at resonance give the sixth even count. [Dirichlet value truncation](nodal-count.md#dirichlet-modes-on-each-bounded-nonzero-component) · [Boundary sign from the matched trace](shell-matching.md)
