# An oblate free core opens a far-field gap below and above the first dipole

Let \(s>0\), let \(c,p\in\mathbb R^3\) satisfy \(|c-p|=2s\), and set
\[
 b=4s,\qquad R=\frac{9s}{8},\qquad
 a=\frac{11}{10},\qquad
 M=\operatorname{diag}(a,a,a^{-2}),\qquad
 \Omega=p+M B_s(0).
\]
Here the coordinate axes can have any common orientation in physical space. Let \(\kappa\) be the first positive zero of the spherical Bessel function \(j_1\). There exist \(\epsilon,\sigma>0\) such that smooth bounded sound-soft solids \(D,C\) with connected exteriors satisfying
\[
 B_{b-\epsilon}(c)\subset D\subset B_{b+\epsilon}(c),\qquad
 \overline C\subset B_R(p),\qquad
 \Omega\subset\mathbb R^3\setminus\overline C
\]
have complete far-field patterns separated by
\[
 \|A_D(\cdot;k,d)-A_C(\cdot;k,d)\|_{L^2(S^2)}\ge \sigma
 \quad\text{for}\quad
 \frac{49}{50}\kappa\le ks\le\frac{101}{100}\kappa,\qquad d\in S^2 .
\]
Both patterns are for the same individual incident plane wave \(e^{ikd\cdot x}\), with outgoing coefficient convention \(e^{ikr}A(\omega)/r\). No comparison symmetry, trapping bound, or wall derivative bound is required. The geometry is strictly internal to the reference for sufficiently small \(\epsilon\), since \(2s+9s/8<4s\). It leaves room for comparison material inside \(B_s(p)\).

## The enclosing index is four throughout the band

For \(j_1(x)=(\sin x-x\cos x)/x^2\), the numerator has derivative \(x\sin x\). It is positive on \((0,\pi]\), decreases strictly on \((\pi,3\pi/2]\), is positive at \(4\pi/3\) because \(2\pi/3>\sqrt{3}/2\), and is negative at \(3\pi/2\). Thus \(4\pi/3<\kappa<3\pi/2\). For the larger enclosing ball the dimensionless frequency satisfies
\[
 kR \ \ge \frac{441}{400}\,\kappa>\kappa,\qquad
 kR \ \le \frac98\frac{101}{100}\,\kappa
          < \frac{2727\pi}{1600}<\frac{23}{4}.
\]
The last rational comparison follows already from \(\pi<22/7\). The next distinct Dirichlet wavenumber of the unit ball exceeds \(23/4\). The proof in signed fact 516fa3b54dee846f gives the \(j_2\) bound by the sign at \(23/4\), and centrifugal comparison puts second radial indices above \(23/4\) and higher angular degrees no lower than \(j_2\). Thus exactly the simple radial ground state and the three first dipoles lie below \(k^2\) on \(B_R(p)\), and \(k^2\) is outside its spectrum. [Spherical root calculation](pocket-dipole-capacity-density.md#a-nonsymmetric-crossing-class-through-the-first-dipole) · [NIST explicit formulas](https://dlmf.nist.gov/10.49)

## Three actual Dirichlet trials on the free ellipsoid

Let \(u_0\) be the radial first Dirichlet eigenfunction on \(B_s(0)\), of eigenvalue \(\pi^2/s^2\). Take the real first dipoles
\[
 u_x(y)=j_1(\kappa |y|/s)y_1/|y|,
 \qquad
 u_y(y)=j_1(\kappa |y|/s)y_2/|y|,
\]
of eigenvalue \(\kappa^2/s^2\), with their smooth definitions at zero. Pull each forward to \(\Omega\) by \(x=p+My\). The mass is unchanged because \(\det M=1\). The Dirichlet energy is
\[
 a^{-2}\int_{B_s} \big(|\partial_1 u|^2+|\partial_2 u|^2\big)
      +a^4\int_{B_s}|\partial_3 u|^2 .
\]
These three trials have mutually zero mass and energy cross terms. For each pair choose a coordinate reflection under which their parities differ. Both the mass and the diagonal anisotropic energy form are invariant under that reflection.

For \(u_0\) the three directional energies are equal. For \(u_x\) their fractions of the total energy are \((3,1,1)/5\), and those for \(u_y\) are \((1,3,1)/5\). To verify this, take a real Dirichlet eigenfunction \(u\) on \(B_s\) at eigenvalue \(\lambda\). Its stress tensor is
\[
 T=\nabla u\otimes\nabla u-\tfrac12(|\nabla u|^2-\lambda u^2)I.
\]
It has divergence zero by the equation. Test against the linear vector field \(y_i e_i\). Since \(\nabla u=\partial_\nu u\,\nu\) at the wall, the boundary flux is \(\frac12 y_i\nu_i(\partial_\nu u)^2\). The integrated scalar energy term \(\int(|\nabla u|^2-\lambda u^2)\) vanishes. Consequently
\[
 \int_{B_s}|\partial_i u|^2
       =\tfrac12\int_{\partial B_s} y_i\nu_i(\partial_\nu u)^2 .
\]
For \(u_x\), \(\partial_\nu u_x\) is a nonzero common constant times \(\nu_1\). The angular fourth moments on the sphere are \(\mathbb E(\nu_i^4)=1/5\), by integrating a polar cosine uniformly on \([-1,1]\), and \(\mathbb E(\nu_i^2\nu_j^2)=1/15\) for \(i\ne j\), by symmetry and \(\sum_i\nu_i^2=1\). These give the stated fractions, also for \(u_y\) after swapping axes.

The two transverse trials each have Rayleigh quotient
\[
 \frac{\kappa^2}{s^2}\frac{4/a^2+a^4}{5}
 =\frac{\kappa^2}{s^2}\frac{5771561}{6050000}
 <\frac{\kappa^2}{s^2}\left(\frac{49}{50}\right)^2 ,
\]
where the right rational numerator on denominator \(6050000\) is \(5810420\). The radial trial has quotient
\[
 \frac{\pi^2}{s^2}\frac{2/a^2+a^4}{3}
 < \frac{\pi^2}{s^2}\frac76
 <\frac{\pi^2}{s^2}\left(\frac{49}{50}\frac43\right)^2
 <\frac{\kappa^2}{s^2}\left(\frac{49}{50}\right)^2 .
\]
For the first inequality use \(a^4<3/2\) and \(2/a^2<2\). Hence the whole three-dimensional span in \(H^1_0(\Omega)\) is strictly negative at every frequency of the claimed band.

We now apply only the general free-core index theorem of signed fact 53d1b8c25cdfc1c6. Its hypotheses are \(R<|c-p|\), absence of enclosing-ball eigenvalues on the positive compact band, and a free core with a nonpositive Dirichlet subspace of dimension at least \(m_R(k)-1\). Here all hold, with \(m_R(k)=4\) and three strictly negative independent trials. That signed theorem uses the physical two-quadrature flux defect and yields the uniform full-pattern gap for squeezed references at all individual incident directions. [Free-core index and finite modal witness](off-center-pocket-core-index-gap.md)

## Material inside the original spherical pocket

For a concrete comparison, the point \(q=p+(17/20)s e_3\) lies outside \(\overline\Omega\), since the short semiaxis is \(a^{-2}s=(100/121)s<(17/20)s\). Put a sufficiently small open material ball about \(q\); it remains in \(B_R(p)\) and disjoint from \(\overline\Omega\). If an open ball of radius \(s\) is contained in \(B_R(p)\), its center \(e\) satisfies \(|e-p|\le R-s=s/8\). Thus \(|e-q|\le(1/8+17/20)s=39s/40<s\), so that ball contains a comparison point. The free-core theorem applies even though there is no free ball of radius \(s\) in \(B_R(p)\).

A smooth nearly closed shell example can also eliminate every such radius-\(s\) ball. Use coordinates \(x=p+sM(r\omega)\), with \(\omega\in S^2,\ r>0\), and choose \(\tau\in(-1,0)\) and a unit vector \(v\) with \(v\cdot e_3>1/2\), which may be tilted off the short axis. Take the open solid
\[
 C=\left\{p+sM(r\omega):
  \left(r-\frac{203}{200}\right)^2<\frac{\omega\cdot v-\tau}{250^2}\right\}.
\]
As \(\tau\downarrow-1\), the omitted angular cap \(\omega\cdot v\le\tau\) can be arbitrarily small. The equation defines a smooth wall: the radial derivative is nonzero away from the locus \(r=203/200\), where \(\omega\cdot v=\tau\) has nonzero sphere gradient. Radial intervals vary continuously over the connected cap \(\omega\cdot v>\tau\) and contain the common radius \(203/200\), giving a connected solid. For any point exterior to its closure, its radial ray reaches the inner region or the outer region without meeting the solid, and the two regions communicate on the free ray \(\omega=-v\), so the exterior is connected. The radial width on either side of \(203/200\) is bounded above by \(\sqrt2/250<3/500\). Hence the closure stays in \(1<r<1021/1000\), so misses \(\overline\Omega\) and stays strictly in \(B_R(p)\) because \(a(1021/1000)<9/8\). The point \(q'=p+(21/25)s e_3\) has \(r=2541/2500\), differing from \(203/200\) by \(7/5000\), less than the interval half-width there because \(e_3\cdot v-\tau>1/2\). Thus \(q'\in C\) and its distance to any radius-\(s\) ball center in \(B_R(p)\) is at most \((21/25+1/8)s<s\). This realizes the inward penetration while keeping the whole oblate free core.

Lean checks the transverse rational factor and strict lower-edge trial inequalities, and places the full scaled enclosing band between the dipole and the next rational cutoff, given the stated Bessel-root bounds. [Lean declarations](../InverseScattering/OblateDipoleBounds.lean) · [Linux axiom audit](../experiments/devcloud/20261201T234907Z-cc93b174/lean-target-axioms.log)

Native Danus accepted the spectral count, directional trial calculation, and explicit smooth inward-penetrating comparison. [Signed fact 2ab7b2632238f930](../experiments/danus/signed-runs/oblate-free-core-dipole-gap/2ab7b2632238f930.md) · [Verification report](../experiments/danus/signed-runs/oblate-free-core-dipole-gap/verification.json)
