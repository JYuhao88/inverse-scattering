# An oblate spheroid and a polynomial radial wall have different axial data

Let one sound-soft obstacle be a nonspherical oblate spheroid and the other a smooth radial graph about a point on its axis, with positive radius \(R(\mu)\), where \(\mu\) is the direction cosine to that axis and \(R\) is a nonconstant real polynomial. For every \(k>0\) their full complex far fields under the same axial plane wave differ. The centers may differ along the axis, and the statement allows nesting, crossing, contact, and disjoint bodies. [Prolate counterpart](prolate-polynomial-wall.md)

## The physical zero and two independent square roots

Place the oblate center at zero. Let \(c>0\) be the oblate focal disk radius, \(\gamma=kc\), and use the oblate coordinates
\[
 \rho^2=c^2(1+\xi^2)(1-\eta^2),\qquad z=c\xi\eta,
 \qquad \xi>0,\quad -1\le\eta\le1 .
\]
On a putative match it suffices to find one real nodal meridian germ of the continued oblate total field. The oblate continuation is analytic outside its closed focal disk in \(z=0\). By Rellich it agrees with the physical polynomial-obstacle field near infinity, hence on the unbounded component of the polynomial exterior with that disk removed. Pick a comparison wall point of maximal height if that height is positive. If it is nonpositive, use a point of strictly negative minimal height. In the chosen half-space the outward vertical ray at the extremizer lies in that component. The smooth wall is a graph over the horizontal tangent plane near this point, so an exterior collar of a small wall patch in the same half-space also joins this ray. Continuity gives zero trace of the continued oblate field on the patch, which contains an off-axis real meridian interval. [Oblate continuation](spheroidal-focal-obstruction.md#continuation-from-a-spheroid)

Write \(z_0\in\mathbb R\) for the axial coordinate of the comparison radial center. On its complexified wall put \(z=z_0+\mu R(\mu)\), \(\rho^2=R(\mu)^2(1-\mu^2)\), and define
\[
 a_\pm=z_0\mp ic,\qquad Q_\pm=R^2+2a_\pm\mu R+a_\pm^2,
 \qquad r_\pm^2=Q_\pm,\qquad
 \xi=\frac{r_++r_-}{2c},\qquad
 \eta=\frac{r_--r_+}{2ic}.
\]
The physical branches are \(r_\pm=c(\xi\mp i\eta)\) on the actual wall germ. Their signs can be changed independently by continuation in the complex \(\mu\)-plane. At a common zero of \(Q_+\) and \(Q_-\) one has \(\mu R=-z_0\) and \(R^2=z_0^2+c^2\). These imply a real \(\mu\in(-1,1)\), and positivity of \(R\) there leaves at most one such point. Any common root is simple for each radicand: vanishing of the imaginary part of \(Q_\pm'\) there forces \((\mu R)'=0\), and then vanishing of the real part forces \(R'=0\). This contradicts \(R>0\).

For \(\deg R\ge2\), write \(A=R+a_\pm\mu\). A polynomial square root \(B\) of \(Q_\pm\) would satisfy
\[
                 (B-A)(B+A)=a_\pm^2(1-\mu^2).
\]
After adjusting the sign of \(B\), \(B+A\) has degree \(n=\deg R\ge2\). For \(n>2\) this is impossible. For \(n=2\), the factor \(B-A\) would be a nonzero constant and \(B+A\) proportional to \(1-\mu^2\). But \(B+A=2A+\mathrm{const}\) has a nonzero linear coefficient since the linear coefficient of \(R\) is real and \(a_\pm\) is nonreal. For \(R=a+b\mu\) of degree one, the quadratic coefficients \(b(b+2a_\pm)\) and discriminants \(4a_\pm^2(a^2-b^2-2a_\pm b)\) are nonzero, since \(a_\pm\) is nonreal and \(b\ne0\). Thus both radicands have even degree and are nonsquares. If a shared simple zero exists, even degree forces at least one other odd-multiplicity zero for each radicand. In every case each radicand has an odd-multiplicity zero disjoint from those of the other. Loops about those two zeros give the independent sign changes. Neither radicand vanishes at \(\mu=\pm1\).

Let \(\mu_0\) be any complex root of \(R\) of order \(m\ge1\). Positivity gives \(\mu_0\ne\pm1\). A path from the physical wall germ to a punctured neighborhood of \(\mu_0\) can avoid the finitely many zeros of \(R Q_+Q_- (1-\mu^2)\). Insert sign-changing loops if necessary to arrive with \(r_+\to-a_+\) and \(r_-\to a_-\). The Cartesian point tends to the comparison center, and the limiting coordinates on this lifted complex sheet are \(\xi=i,\eta=-iz_0/c\). When the centers coincide, this is the real focal-disk center approached on the complex sheet \((i,0)\). The identity \(\rho^2=c^2(\xi-i)(\xi+i)(1-\eta^2)\) shows that \(\xi-i\) vanishes to order exactly \(2m\), since the other two factors have nonzero limits and \(\rho^2=R^2(1-\mu^2)\). A small positive loop about \(\mu_0\) therefore winds \(2m\) times about \(\xi=i\). On all connecting paths and the loop, \(\rho^2\ne0\), so \(\xi\) avoids both radial singularities \(\pm i\).

## The logarithmic coefficient and its entire Cartesian field

Use the real orthonormal angular modes \(S_n(\eta)\) and eigenvalues \(\lambda_n\) of the oblate separated equations. The physical radial coefficient \(u_n\) of the total field vanishes at the oblate boundary \(\xi=b>0\), and satisfies
\[
 (p u_n')'=(\lambda_n-\gamma^2\xi^2)u_n,qquad p=1+\xi^2.
\]
Its wall derivative \(g_n=u_n'(b)\) is nonzero and satisfies \(|g_n|\le C e^{-d n\log(n+2)}\) for fixed \(k,c,b\). The nonzero incoming coefficient gives the first fact; the banded angular Legendre recurrence and the exterior Dirichlet-to-Neumann estimate give the second. [Physical modal coefficients and their decay](spheroidal-focal-obstruction.md#why-the-physical-cauchy-coefficients-decay-rapidly-enough)

Each angular function is entire in its argument. The angular ordinary differential equation has only the finite singularities \(\pm1\), where this solution is analytic, so continuations around both generators of the punctured plane have trivial monodromy. Set
\[
 F_n(\xi)=S_n(-i\xi)/S_n(1).
\]
The angular equation shows that \(F_n\) solves the radial equation, and \(F_n(i)=1\). It is entire in \(\xi\). On every compact complex subset, both \(S_n\) and \(F_n\) are bounded by \(C e^{C(n+1)}\). For the possible small denominator in \(F_n\), the regular endpoint Volterra equation bounds \(S_n/S_n(1)\) on a fixed small disk at \(1\) by \(e^{C(n+1)}\). Cauchy estimates give derivative control on a smaller disk. The rescaled first-order system from this disk down to \(0\) costs another \(e^{C(n+1)}\), and parity gives the bound on \([-1,1]\). Normalization in \(L^2(-1,1)\) therefore gives \(|S_n(1)|\ge C^{-1}e^{-C(n+1)}\). The same rescaled system, along fixed compact paths away from the singular endpoints and with the regular disks at the endpoints, gives the complex compact bounds. [Angular Volterra estimates](spheroidal-focal-obstruction.md#why-the-physical-cauchy-coefficients-decay-rapidly-enough)

The real Cartesian field corresponding to \(F_n(\xi)S_n(\eta)\) extends across the whole focal disk. To verify this, use the entire Herglotz wave with density \(S_n(\omega_z)\). Its off-mode radial projections are zero. The leading incoming and outgoing terms at large \(\xi\) are multiples of \(S_n(-\eta)\) and \(S_n(\eta)\), so each off-mode and its first radial derivative are \(O(\xi^{-2})\). The Liouville unknown \(y=\sqrt p\,w\) for any such projection satisfies \(y''+(\gamma^2+O(\xi^{-2}))y=0\). Both \(y,y'\to0\), whereas \(E=|y'|^2+\gamma^2|y|^2\) has \(|E'|\le C\xi^{-2}E\). A nonzero solution has energy bounded below at infinity, proving the claim. This is the [pure Herglotz mode argument](ellipsoidal-shell-radiation.md#confocal-shells-at-the-same-frequency).

The remaining radial factor has the same initial parity condition at \(\xi=0\) as \(F_n\). For an odd angular mode the Herglotz wave is odd in \(z\), so its radial factor vanishes at zero by evaluation on the disk at a fixed \(\eta\) with \(S_n(\eta)\ne0\). For the even mode the physical derivative in \(z\) vanishes there, and \(\partial_\xi X|_{\xi=0}\) is purely axial, so its radial derivative vanishes at zero. The ordinary differential equation is regular at zero. The two radial functions are thus proportional by uniqueness, with a nonzero proportionality factor since the Herglotz wave is nonzero. This proves the claimed Cartesian realization. Its meridional restriction is an entire function of \((\rho^2,z)\), by holomorphy and evenness in the signed transverse coordinate. In these arguments the coordinate formulas are polynomial in \((\xi,\eta)\); equality with \(F_n S_n\) thus extends to all complex \((\xi,\eta)\) by the identity theorem.

The Wronskian
\[
 W_n=p(F_n u_n'-F_n'u_n)=p(b)F_n(b)g_n
\]
is constant along every continuation of the physical radial germ. It is nonzero for all sufficiently high \(n\). After multiplication by a constant phase and sign, the regular radial function \(F_n\) on \([0,b]\) is real and satisfies either \(F_n(0)>0,F_n'(0)=0\) or \(F_n(0)=0,F_n'(0)>0\). Since \(\lambda_n>\gamma^2 b^2\) for large \(n\), integrating its radial equation gives \(F_n>0\) on \((0,b]\), in that normalization. Thus \(F_n(b)\ne0\), and \(g_n\ne0\) was already proved.

Consequently the Cartesian sum \(G=\sum_n W_nF_nS_n\) defines a **nonzero entire Helmholtz field**. The superexponential \(g_n\) bound and the compact exponential estimates above give locally uniform convergence on real space, including the disk by continuity of every summand. A locally uniform limit of solutions is a distributional Helmholtz solution, hence analytic. The extensions from arbitrarily large real balls yield a holomorphic function on \(\mathbb C^3\). Nonvanishing follows from angular orthogonality and a nonzero high-mode Wronskian. [Extension from real balls](polynomial-radius-solid-extension.md#holomorphic-extension-from-a-real-ball)

## Monodromy forces the entire field to vanish on the polynomial wall

The separated series of the physical total field continues along each chosen compact connecting path and around any fixed small loop about \(\mu_0\). The radial paths stay away from \(\pm i\), where the rescaled first-order system gives an \(e^{C(n+1)}\) bound times \(|g_n|\) on finitely many overlapping neighborhoods. The angular factors satisfy the same compact exponential estimate. These estimates justify normal convergence and termwise subtraction between the continued germs before and after the loop. The initial wall germ is zero, and so are its continuations.

Locally at \(\xi=i\), reduction of order gives
\[
 (u_n/F_n)'=\frac{W_n}{p F_n^2},\qquad
 \operatorname{Res}_{\xi=i}\frac{W_n}{p F_n^2}=\frac{W_n}{2i}.
\]
The radial monodromy around the lifted loop adds \(2\pi m\,W_n F_n\). This holds regardless of intermediate loops in the radial plane, because the Wronskian stays constant and the regular solution \(F_n\) is single-valued. For an individual mode the computation can use any sufficiently small circle around \(i\) with \(F_n\ne0\); other zeros of \(F_n\) are ordinary points of the radial equation and do not affect the deformation of that loop. Thus a separate small circle for each mode poses no problem for the compact fixed-loop normal convergence.

The two zero wall germs therefore differ by \(2\pi m\,G\) evaluated on the polynomial wall. The regular products represent the same entire Cartesian field on every sheet, by their identity in \((\rho^2,z)\). Hence \(G\) vanishes on the real polynomial wall by continuation in \(\mu\). The [entire-field obstruction for positive nonconstant polynomial radii](polynomial-radius-entire-fields.md), applied after translating to the comparison radial center, forces \(G=0\), contradicting the nonzero Wronskians. This excludes the putative match.

## Corollary for every incident direction, including shifted centers

The theorem holds for every plane-wave direction \(d\in S^2\). The rotationally averaged complex far fields already differ when computed in coordinates centered at the oblate center. In general coordinates, use \(x=x_c+Qx'\) with \(x_c\) the oblate center and \(Qe_z\) the common axis. Normalizing by the incident phase \(e^{ikd\cdot x_c}\) changes an original amplitude \(A\) into \(e^{ik(Q\omega'-d)\cdot x_c}A(Q\omega')\). Full far-field equality thus persists in the centered coordinates, where one can apply the angular average.

Average both physical total fields over rotations about the common axis. Both domains, including the shifted radial wall, are invariant under these rotations. The traces remain zero, and averaging the scattered fields preserves the uniform radiation condition and averages their far fields. The common averaged incidence is
\[
 I_d(\rho,z)=e^{ikd_z z}J_0(k|d_\perp|\rho).
\]
On a small complex \(\xi\)-disk at the oblate wall \(\xi=b\), this expression is entire of exponential type in \(\eta\), since \(J_0\) is even in its argument and \(\rho^2=c^2(1+\xi^2)(1-\eta^2)\). The same bound holds for the wall \(\xi\)-derivative by Cauchy's estimate. The [general-incidence coefficient argument](spheroid-polynomial-incidence.md#azimuthal-averaging-and-the-actual-prolate-or-oblate-coefficients) then gives the same superexponential bound on \(g_n\) as above.

The \(n\)-th averaged incident projection at large \(\xi\) has incoming coefficient proportional to \(S_n(-d_z)\). This follows by applying the spherical endpoint expansion to the smooth angular density \(S_n(\omega_z)\) at the vector \((\sqrt{1+\xi^2}\,d_\perp,\xi d_z)\). Infinitely many \(S_n(-d_z)\) are nonzero. Otherwise evaluation at \(-d_z\) on smooth zonal tests would be given by a finite linear combination of their angular \(L^2\) coefficients, by convergence of their smooth spectral expansions. A test of value one supported on a shrinking interval about \(-d_z\) contradicts that boundedness, also at an endpoint. The scattered correction is outgoing, so it cannot cancel these incoming coefficients. The zero boundary value and radial uniqueness give \(g_n\ne0\) at arbitrarily high indices.

This is enough for the nonzero Wronskian in the entire companion, since \(F_n(b)\ne0\) for every sufficiently large \(n\). The real wall anchor, shifted radicands, compact-loop summation and entire-field contradiction are then the same for the two averaged solutions. Thus the conclusion applies to axially shifted coaxial bodies in any relative position and at every \(k>0\).
