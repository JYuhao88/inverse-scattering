# Boundary tests at a resonant wavenumber

Use the strictly nested smooth domains \(D_{\rm in}\Subset D_{\rm out}\) from the [uniqueness notes](uniqueness.md). Write \(\Omega=D_{\rm out}\setminus\overline{D_{\rm in}}\), \(\Gamma=\partial D_{\rm out}\), and \(L=\Delta+k^2\). Both the outer normal of \(D_{\rm out}\) and the outer normal of \(\Omega\) on \(\Gamma\) point into the exterior. Fix the incident direction \(d\) and let \(g_d\) be the total-field normal derivative on \(\Gamma\) for the outer obstacle.

## An exterior test that works at resonance

Let \(T=\{\partial_\nu v|_\Gamma : v\in E_\Omega(k^2)\}\) be the complex shell trace space. It is invariant under complex conjugation because the shell operator is real. For a smooth complex boundary value \(\phi\) on \(\Gamma\), these statements are equivalent:

1. There is a shell solution \(Lv=0\) with trace \(\phi\) on \(\Gamma\) and zero trace on \(\partial D_{\rm in}\).
2. \(\int_\Gamma \phi\,t\,dS=0\) for every \(t\in T\).

To see this, take a smooth extension \(F\) of the boundary data into the shell, vanishing on the inner boundary, and solve \(L(v-F)=-LF\) with zero trace. The Fredholm alternative requires \(LF\) to be \(L^2\)-orthogonal to every zero-boundary eigenfunction at \(k^2\). Green's identity gives \(\int_\Omega (LF)\overline h\,dx=-\int_\Gamma \phi\,\partial_\nu\overline h\,dS\) for such an eigenfunction \(h\). The conjugation invariance of \(T\) gives the stated bilinear condition. The result holds also when \(k^2\) is an eigenvalue with large multiplicity.

Let \(w_\phi\) solve the outgoing exterior Dirichlet problem for \(D_{\rm out}\) with trace \(\phi\). Normalize its far field by \(w_\phi(r\omega)=e^{ikr}w_\phi^\infty(\omega)/r+O(r^{-2})\). Then

\[
4\pi w_\phi^\infty(-d)=\int_\Gamma \phi\,g_d\,dS.
\]

Indeed, apply the bilinear Green identity to \(w_\phi\) and the outer total field in the region between \(\Gamma\) and a large sphere. The term from \(\Gamma\) is \(+\int_\Gamma\phi g_d\,dS\), since the outward normal of that region points into the obstacle. The Wronskian integral of the two outgoing parts on the sphere is zero, by applying Green's identity between spheres and the outgoing asymptotics. The remaining plane-wave term on the sphere is \(-4\pi w_\phi^\infty(-d)\), by the exterior Green representation. [Green representation and reciprocity](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

Consequently, **a single shell-solvable boundary value whose outgoing solution has nonzero far field at \(-d\) certifies that the two obstacles have different far fields under incidence \(d\)**. The converse also holds. If \(g_d\notin T\), the complex \(L^2\) projection gives a nonzero \(r=g_d-P_Tg_d\), and \(\phi=\overline r\) is shell-solvable with \(\int_\Gamma \phi g_d=\|r\|^2>0\). Smooth boundaries and data make this test function smooth. This converse identifies the target for constructing a witness. Its projection formula requires knowledge of the prescribed trace and the shell trace space.

There is a corresponding real norm certificate. For a real test \(\phi\) orthogonal to every trace in a real sector, a prescribed real component \(g\), and an attainable trace \(t\),

\[
|\langle g,\phi\rangle|
=|\langle g-t,\phi\rangle|
\le \|g-t\|\,\|\phi\|.
\]

If a certified computation proves the left-hand side is nonzero while certifying the annihilation identities, it gives a positive residual bound. Approximate eigenvalues and approximate annihilation alone give a numerical diagnostic. The [Lean trace lemmas](../InverseScattering/TraceWitness.lean) establish the abstract nonmembership and norm statements.

## A closed-form witness for concentric spheres

Let \(D_{\rm in}=B_{r_0}\) and \(D_{\rm out}=B_R\) with the same center and \(0<r_0<R\). Write \(a=kr_0\), \(b=kR\), and choose the polar axis along \(d\). At least one of the surface functions \(\phi(\theta)=1\) and \(\phi(\theta)=\cos\theta\) is a witness for **every** \(k>0\). This gives an explicit trace-space proof of concentric-ball uniqueness using only the first two degrees. [Plane-wave expansion and spherical Bessel functions](https://dlmf.nist.gov/10.60#E7)

For spherical harmonic degree \(\ell\), the zero-boundary shell radial solutions have the form \(A j_\ell(kr)+B y_\ell(kr)\). A nonzero solution exists precisely when the determinant with rows \((j_\ell(a),y_\ell(a))\) and \((j_\ell(b),y_\ell(b))\) vanishes. Otherwise every shell eigenfunction has zero coefficient of degree \(\ell\), and so does its outer normal trace. The corresponding Legendre boundary function is then orthogonal to \(T\) by angular orthogonality.

The two determinants cannot both vanish. After multiplying their rows by \(a,b\) for degree zero and by \(a^2,b^2\) for degree one, the rows at a scaled radius \(z\) are

\[
(\sin z,-\cos z),\qquad
(\sin z-z\cos z,-\cos z-z\sin z).
\]

If the first determinant vanishes, the sine-cosine pairs at \(a\) and \(b\) differ by a sign. The second determinant is therefore \(\pm(a-b)\ne0\). The [Lean radial determinant lemma](../InverseScattering/SphericalShell.lean) proves the algebraic implication using only the unit-circle identities. [Explicit spherical Bessel formulas](https://dlmf.nist.gov/10.49)

Choose a nonresonant degree \(\ell\in\{0,1\}\). The outgoing exterior field with trace \(\phi=P_\ell(\cos\theta)\) is

\[
w_\phi(r,\theta)=\frac{h_\ell^{(1)}(kr)}{h_\ell^{(1)}(kR)}P_\ell(\cos\theta).
\]

Its far field at \(-d\) is \((-i)^{\ell+1}(-1)^\ell/(k h_\ell^{(1)}(kR))\ne0\). Here the spherical Hankel function has no zero at positive real argument by the Wronskian of \(j_\ell\) and \(y_\ell\). Thus this \(\phi\) is a witness, irrespective of any resonances in higher degrees. [Wronskians](https://dlmf.nist.gov/10.50#E1) · [Far-field asymptotics](https://dlmf.nist.gov/10.52#E4)

For unit incident amplitude, the same witness gives the explicit lower bound

\[
\operatorname{dist}_{L^2(\Gamma)}(g_d,T)\ \ge\
\frac{\sqrt{4\pi(2\ell+1)}}{b\,|h_\ell^{(1)}(b)|}.
\]

The numerator before normalization is \(4\pi|w_\phi^\infty(-d)|\), and \(\|\phi\|_{L^2(\Gamma)}=R\sqrt{4\pi/(2\ell+1)}\). This applies also to the complex trace by taking the modulus of the pairing with the real \(\phi\).

## Quantitative tests with angular coupling

For an approximate test function \(\phi\) in the boundary Hilbert space, let \(P_T\) be orthogonal projection and use the exact test \(\phi-P_T\phi\). Orthogonality of the decompositions gives

\[
 |\langle g,\phi\rangle|
 \le \|g\|\,\|P_T\phi\|
   + \|g-P_Tg\|\,\|\phi-P_T\phi\|.
\]

In particular, a verified strict inequality \( |\langle g,\phi\rangle|>\|g\|\,\|P_T\phi\| \) excludes membership. For confocal spheroids the high-degree tests have \(P_T\phi=0\) exactly. For a coupled geometry the projection term needs a bound on the actual eigentraces at the prescribed frequency. Analyticity by itself supplies no comparison between the two sides. For example, in an orthonormal sequence take \(T=\operatorname{span}\{e_0\}\), \(g=e_0\), and \(\phi_n=e_n+\epsilon_ne_0\), where \(0<\epsilon_n\to0\) and \(n\ge1\). Both the measured pairing and the projection error equal \(\epsilon_n\). [Lean estimate](../InverseScattering/TraceWitness.lean) · [Confocal witnesses](confocal-spheroids.md)

## What remains for the general axial pair

On general axisymmetric shells, separation in the azimuthal angle and reflection still give the axisymmetric even and odd sectors, but individual spherical harmonic degrees within a sector can couple. Thus the two explicit Legendre tests above need not annihilate the general shell trace space. Fredholm compatibility describes a finite-codimension class of allowed tests. It does not show that the directional far-field functional is nonzero on this class. Doing so for every strictly nested, mirror-symmetric pair, including when each parity is at least two-dimensional at \(k^2\), is the remaining mathematical step. The spherical example does not assert that simultaneous twofold resonance in both axisymmetric parity sectors exists for concentric shells.
