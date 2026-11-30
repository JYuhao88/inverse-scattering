# Rational angular relations between the two standing-wave amplitudes

Let \(D\) be a smooth bounded nonempty sound-soft obstacle with connected exterior. Take the symmetry axis to be \(e_z\) and the mirror plane to be \(z=0\). Write \(E=\cos(kz)+E^s\), \(O=\sin(kz)+O^s\), with \(k>0\). Their outgoing amplitudes \(A_E,A_O\) are nonzero real-analytic functions of \(\mu=\omega\cdot e_z\) with even and odd parity, respectively. In the strictly nested comparison, the notation applies to the common actual fields on the outer exterior if a match occurs. The affine independence used below is proved for the actual physical fields in [mixed-parity jet rank](mixed-parity-jet-rank.md).

## Primitive relation and ranks at arbitrary finite order

Suppose \(A_O/A_E\) is rational on an open subinterval with \(A_E\ne0\). Clearing denominators gives coprime nonzero \(P,Q\in\mathbb C[\mu]\) with \(PA_E+QA_O=0\) identically. If \(\widetilde P A_E+\widetilde Q A_O=0\), then \((\widetilde P Q-\widetilde QP)A_E=0\), and hence \((\widetilde P,\widetilde Q)=S(P,Q)\) for a polynomial \(S\). Reflection produces the equally primitive relation \((P(-\mu),-Q(-\mu))\). Its multiplier is a scalar whose square is one, so \(P,Q\) have opposite parity. The degree \(d=\max(\deg P,\deg Q)\) is at least two by independence of \(\{A_E,\mu A_O\}\) and of \(\{A_O,\mu A_E\}\). At \(d=2\), the relation therefore has the form
\[
 (a+b\mu^2) A_E+c\mu A_O=0
 \quad\text{or}\quad
 c\mu A_E+(a+b\mu^2) A_O=0,\qquad abc\ne0 .
\]
In the first form \(A_E(0)=0\). In the second form \(\lim_{\mu\to0} A_O(\mu)/\mu=-cA_E(0)/a\), so a nonzero equatorial \(A_E\) fixes the first odd derivative. There is at most one outgoing complex relation, up to constant scale, among the six axial jets of orders zero through two.

The complete spatial jet count also follows. The symbol space for orders through \(N\) is the space of polynomials of degree at most \(N\) restricted to \(S^2\), since each spatial differentiation multiplies an outgoing amplitude by \(ik\omega_j\). Put \(u=\omega_1+i\omega_2\), \(v=\omega_1-i\omega_2\), so \(uv=1-\mu^2\). The azimuthal Fourier mode \(m\), \(-N\le m\le N\), consists of the factor \(e^{im\phi}(1-\mu^2)^{|m|/2}\) times a polynomial in \(\mu\) of degree at most \(N-|m|\). Reduction by \(uv=1-\mu^2\) gives these modes, and Fourier separation on the open latitudes proves they are independent. The complex rank of the outgoing amplitudes of the two spatial jets is consequently
\[
 r_N=2(N+1)^2-\bigl(\max(0,N-d+1)\bigr)^2 .
\]
Indeed the kernel in mode \(m\) consists of polynomial multiples of \((P,Q)\) of multiplier degree at most \(N-d-|m|\). If \(\ell=\max(0,N-d+1)\), the sum of these dimensions is \(\ell+2\sum_{j=1}^{\ell-1}(\ell-j)=\ell^2\) for \(\ell>0\), and is zero otherwise. For an irrational quotient the kernel is zero, which gives the same formula with \(d=\infty\). In particular \(r_N\ge N^2+6N+1\) for \(N\ge1\).

The corresponding real span of the real and imaginary parts of the actual total-field jets has dimension at least \(2r_N\) on every nonempty exterior open set. To see this, identify a real linear combination of real and imaginary parts with the real part of a complex combination. If it vanishes on the open set, unique continuation gives zero throughout the connected exterior. At fixed \(z\), transverse infinity then makes the real part of its incident term zero, since the outgoing jet has a uniform \(O(1/r)\) bound. A purely imaginary outgoing field has zero amplitude: along every ray, the real part of \(e^{ikr}A(\omega)+o(1)\) vanishes, and two sequences with phases \(1\) and \(i\) give \(A=0\). Thus a real relation must come from the complex outgoing kernel. In particular there are at least 34 independent real Helmholtz probes at \(N=2\).

More precisely, let \(J(K)\) be the incident image of the complex outgoing kernel \(K\). Rellich shows that the total image of \(K\) is exactly its incident image. The excess real rank above \(2r_N\) is \(\dim_{\mathbb R}\Re J(K)\). Only the zero azimuthal mode contributes, since every nonzero azimuthal symbol contains a transverse derivative. The primitive law applied to the incident fields is a complex multiple of a single sine or cosine, by the opposite parities of \(P,Q\). If it vanishes, the excess is zero. If it does not, the excess is one at \(N=d\) and two at \(N\ge d+1\), since a further axial derivative exchanges sine and cosine. These are exterior Helmholtz probes without individually prescribed Dirichlet data.

## The second derivative on a curved Dirichlet wall

For a smooth Dirichlet total field \(U\), let \(g=\partial_\nu U\), where \(\nu\) points out of the obstacle. On the wall \(\Gamma\) write \(n=e_z\cdot\nu\), \(t=e_z-n\nu\), \(W=nt\), and let \(\mathrm{II}(a,b)=\langle D_a\nu,b\rangle\), \(\mathcal H=\operatorname{div}_\Gamma\nu\). Differentiating \(\nabla U=g\nu\) tangentially gives \(D^2U(a,b)=g\,\mathrm{II}(a,b)\) for tangential \(a,b\) and \(D^2U(a,\nu)=a(g)\). The Helmholtz equation gives \(D^2U(\nu,\nu)=-\mathcal H g\). Therefore
\[
 \partial_z^2U|_\Gamma
 =2n\,t\cdot\nabla_\Gamma g+
   \bigl(\mathrm{II}(t,t)-n^2\mathcal H\bigr)g
 =2W\cdot\nabla_\Gamma g+\operatorname{div}_\Gamma(W)g.
\]
The last equality uses \(t(n)=\mathrm{II}(t,t)\) and \(\operatorname{div}_\Gamma t=-n\mathcal H\). The displayed first-order operator \(L\) is formally skew-adjoint on a closed smooth wall with its surface measure.

For example, with \(D_z=\partial_z\), consider the degree-two orientation
\[
 D_z O^s=(\alpha+\beta D_z^2)E^s,\qquad \alpha\beta\ne0 .
\]
Its total-field equation and boundary consequence are
\[
 D_z O=(\alpha+\beta D_z^2)E+C\cos(kz),\qquad
 n g_O=\beta Lg_E+C\cos(kz),\qquad C=k-\alpha+\beta k^2 .
\]
The derivative is a transport equation between the two Neumann traces and includes the physical incident term. It gives no extra Dirichlet eigenfunction by itself.

At an equatorial wall circle where the outward normal is radial, \(n=0\) and \(t=e_z\). The scalar transport law reduces to
\[
 \beta\,\mathrm{II}(e_z,e_z)\,g_E=-C .
\]
Consequently a measured nonzero even Neumann trace and nonzero meridional curvature there exclude every relation of this orientation with \(C=0\). For \(C\ne0\), every such circle must have nonzero meridional curvature, and the complex products \(\mathrm{II}(e_z,e_z)g_E\) must agree across all the equatorial circles of both matching walls. This uses outward obstacle normals on both walls.

If \(C=0\), optical flux yields a further necessary restriction on \(\eta=k\beta\). In the convention \(U^s=e^{ikr}A(\omega)/r+O(r^{-2})\), the layer formula is \(A(\omega)=-(4\pi)^{-1}\int_\Gamma e^{-ik\omega\cdot y}g(y)\,dS_y\). For an incident field \(I(x)=\int e^{ik\omega\cdot x}\,df(\omega)\) with finitely atomic \(f\), outgoing Green flux and \(U^s=-I\) on \(\Gamma\) give
\[
 k\|A\|_{L^2(S^2)}^2=-\operatorname{Im}\int_\Gamma\overline I\,g\,dS
   =4\pi\operatorname{Im}\int_{S^2} A\,d\overline f.
\]
The interior flux of the entire \(I\) has zero imaginary part, which removes the term containing \(\partial_\nu I\) in the first equality. For \(E,O\), the angular pairings are \(A_E(1),iA_O(1)\) by parity. The homogeneous law forces \(iA_O(1)=A_E(1)\), so the two norms agree. [Colton, *Inverse Acoustic and Electromagnetic Scattering Theory*, §2](https://library.slmath.org/books/Book47/files/colton.pdf).

By the angular symbol of the same law,
\[
 iA_O(\mu)=\frac{1+\eta(1-\mu^2)}{\mu}\, A_E(\mu),\qquad
 \left|\frac{1+\eta(1-\mu^2)}{\mu}\right|^2-1
 =\frac{1-\mu^2}{\mu^2}
    \bigl(1+2\operatorname{Re}\eta+|\eta|^2(1-\mu^2)\bigr).
\]
If \(\operatorname{Re}\eta\ge-1/2\), the difference is strictly positive for \(0<|\mu|<1\). The analyticity and nonvanishing of \(A_E\) make this incompatible with equal norms. The exceptional homogeneous law in this orientation thus requires \(\operatorname{Re}(k\beta)<-1/2\). The argument uses \(C=0\).

## A planar wall patch rules out every rational quotient

Suppose one wall admitting the actual standing fields contains an open planar patch, with unit normal \(\nu\) satisfying \(e_z\cdot\nu\ne0\). Then \(A_O/A_E\) cannot be rational. This applies to a smooth obstacle with a flat cap whose remaining meridian can be curved. For a putative strict nested match, a patch on either wall suffices, since the two actual amplitudes agree for each standing wave by symmetry and linearity.

For the proof, rescale the primitive polynomials from the angular variable to the differential variable so that the same letters \(P,Q\) now denote polynomials with \(P(ik\mu)A_E+Q(ik\mu)A_O=0\). The constant-coefficient differentiated outgoing combination is itself outgoing, as follows by differentiating the classical compact-wall layer representation, and Rellich gives
\[
 P(D_z)E+Q(D_z)O=J(z),\qquad
 J(z)=P(D_z)\cos(kz)+Q(D_z)\sin(kz).
\]
Let \(r(x)=Rx+b\) be affine reflection in the cap plane and \(e'=Re_z\). In a small ball centered on the patch, both total fields extend by odd reflection as Helmholtz solutions. The tangential derivatives of the Dirichlet value vanish, and the second normal derivative vanishes by Helmholtz, so the reflected fields are \(C^2\) across the plane. Local unique continuation extends the displayed equation across the plane. Reflecting it gives on an open piece of the exterior
\[
 P(\partial_{e'})E+Q(\partial_{e'})O=-J\circ r .
\]
By unique continuation this is true throughout the exterior. The difference between its right side and the differentiated incident terms is an entire finite sum of real-direction plane waves. It equals an outgoing \(O(1/r)\) combination in the exterior and is therefore zero. In detail, combine coincident wavevectors and choose a ray on which the dot products of the finitely many remaining wavevectors are distinct. The Cesàro mean of the squared modulus on this ray tends to the sum of squared coefficients, and the decay forces this sum to vanish. As a result
\[
 P(ik\,\omega\cdot e')A_E(\omega)+Q(ik\,\omega\cdot e')A_O(\omega)=0 .
\]

If \(e'\) is not parallel to \(e_z\), take a latitude \(\mu\in(-1,1)\) where \(A_E\ne0\) and \(Q(ik\mu)\ne0\). Varying the azimuth makes \(\omega\cdot e'\) range over an interval of positive length. The rational function \(-P(ik\,\cdot)/Q(ik\,\cdot)\) equals the same constant \(A_O(\mu)/A_E(\mu)\) on that interval away from its poles. It is then globally constant, which contradicts the two nonzero opposite parities. In the parallel case the assumption \(e_z\cdot\nu\ne0\) forces \(e'=-e_z\). The original and reflected outgoing relations, together with opposite polynomial parity, imply \(P(ik\mu)A_E=Q(ik\mu)A_O=0\), again impossible.

The planar-patch proof uses actual reflection of exterior solutions through a flat Dirichlet wall. A curved wall generally produces variable coefficients after reflection, so the rotated constant-coefficient angular relation is unavailable by this argument.
