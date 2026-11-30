# Infinite spherical harmonic support for one standing or traveling incidence

Let \(D\subset\mathbb R^3\) be a nonempty bounded smooth sound-soft obstacle with connected exterior, and \(d\in S^2\), \(k>0\). For incidence \(e^{ikd\cdot x}\), \(\sin(kd\cdot x)\), or \(\cos(kd\cdot x)\), the outgoing far field about **every** center \(c\in\mathbb R^3\) has infinitely many nonzero spherical harmonic degrees. The traveling-wave proof uses only an algebraic relation from the boundary modulus. The standing-wave proof uses Ax's differential theorem on the exponential. Neither proof requires symmetry of the obstacle or assumes that the center lies inside it.

## The finite multipole and a real-analytic wall arc

Fix \(c\) and suppose the centered far field has finite angular degree. The outgoing field with that amplitude can be built as a finite sum of \(h^{(1)}_\ell(kr)Y_{\ell m}(\omega)\), where \(r=|x-c|\) and \(\omega=(x-c)/r\). Each \(h^{(1)}_\ell(kr)\) has a nonzero scalar leading outgoing coefficient, so each amplitude coefficient fixes its multipole coefficient uniquely. Rellich uniqueness identifies the physical field with the finite sum outside a ball, and unique continuation identifies them throughout the exterior with \(c\) removed. A connected open subset of \(\mathbb R^3\) stays connected after removing a point, by detouring any local path inside a small ball around that point. The sum is smooth in the ambient neighborhood of every wall point other than \(c\), so physical boundary continuity gives vanishing of the total finite-multipole field there. [Rellich and exterior continuation](rellich.md) · [DLMF, terminating outgoing spherical Hankel expansion](https://dlmf.nist.gov/10.49.E6)

Write \(z=d\cdot(x-c)\), and let \(\rho\) be the distance to the line \(c+\mathbb R d\). The maximum of \(\rho\) on \(\overline D\) is positive and realized at a wall point \(p\). The cylindrical radial direction at \(p\) is normal to the wall since the gradient of \(\rho\) is nonzero there and its tangential derivative vanishes at a maximum. Use the meridian containing the axis and this radial direction \(e\), with coordinates \(x=c+\rho e+z d\), \(\rho>0\). The wall intersects this half-plane in a smooth local graph \(\rho=f(z)>0\), by the implicit function theorem applied to a local smooth wall defining function. No rotation invariance is used.

On this half-plane set
\[
 r=(\rho^2+z^2)^{1/2},\qquad
 t=\frac{\rho}{r+z}>0,\qquad
 \omega=\frac{2t}{1+t^2}e+\frac{1-t^2}{1+t^2}d .
\]
The scattered field in the neighborhood of the graph is \(e^{ikr}B(r,t)\) for a complex rational function \(B\). Indeed the spherical harmonics are restrictions of homogeneous harmonic polynomials, so their restriction to this rationally parametrized meridian is rational in \(t\). The terminating spherical Hankel formula gives only inverse powers \(r^{-1},\ldots,r^{-\ell-1}\) after factoring out \(e^{ikr}\). Thus \(B\) is regular for real \(r,t>0\) and is \(O(r^{-1})\) as \(r\to+\infty\), uniformly over real meridian directions. [DLMF, spherical harmonics and their polynomial dependence](https://dlmf.nist.gov/14.30) · [DLMF, spherical Hankel formula](https://dlmf.nist.gov/10.49.E6)

There is a piece of this graph on which \(f\) is real analytic, even though only smoothness of the wall was assumed. To see this, use \(F(\rho,z)=\operatorname{Re}(I(z)+e^{ikr}B(r,t))\), a real-analytic function of \(\rho>0,z\) formed from the finite field. Choose an open subinterval \(J\) of graph heights on which \(\operatorname{Re} I(z)\ne0\). Such an interval exists for the listed incidences, including the constant phase \(k\,d\cdot c\) from translation. For every fixed \(z\in J\), the function \(F(\cdot,z)\) tends to \(\operatorname{Re} I(z)\) as \(\rho\to\infty\). It cannot have a zero of infinite order at \(f(z)\). Let \(m\ge1\) be the smallest finite order of its zeros at \(f(z)\) over \(z\in J\), and pick \(z_*\) at which this order is attained. Then \(\partial_\rho^{m-1}F(f(z),z)=0\) on \(J\) and \(\partial_\rho^m F(f(z_*),z_*)\ne0\). The analytic implicit function theorem makes \(f\) analytic near \(z_*\), by local uniqueness of the zero of \(\partial_\rho^{m-1}F\). In particular the meridian provides a holomorphic germ parametrized by the nonconstant height \(z\), with \(r,t\) given by the displayed formulas and positive on the real arc.

In the field of meromorphic germs at \(z_*\), put \(L=\mathbb C(r,t)\). The equality \(z=r(1-t^2)/(1+t^2)\) shows that \(z\in L\), and \(t^2=(r-z)/(r+z)\) makes \(L\) algebraic over \(\mathbb C(r,z)\). Use \(B^\#\) for the rational function obtained by conjugating the coefficients of \(B\), so \(B^\#=\overline B\) for real \(r,t\). Identities of holomorphic functions on the real graph extend to germ identities.

We use the elementary fact that for any nonconstant holomorphic germ \(g\) and nonzero \(\lambda\in\mathbb C\), \(\exp(\lambda g)\) is transcendental over \(\mathbb C(g)\). A polynomial relation after clearing denominators would yield an entire identity \(\sum_{j=0}^M p_j(s)e^{j\lambda s}=0\) by the open mapping and identity theorems. On the ray \(s=R/\lambda\), the highest nonzero term dominates all lower terms as \(R\to+\infty\), which is impossible.

## Traveling incidence

Write \(I(z)=\alpha e^{ikz}\) with \(|\alpha|=1\). The boundary equation is \(B=-\alpha e^{ik(z-r)}\). Its modulus gives \(BB^\#=1\) on the real arc. The rational function \(BB^\#-1\) is nonzero as a rational function of two independent variables because it tends to \(-1\) at fixed real \(t>0\) and \(r\to+\infty\). Its vanishing on the arc implies that the evaluated germs \(r,t\) are algebraically dependent. Hence \(L\) has transcendence degree one, since \(z\in L\) is nonconstant. If \(z-r\) were nonconstant, the field \(L\) would be algebraic over \(\mathbb C(z-r)\). The boundary equation would make \(e^{ik(z-r)}\) algebraic there, contrary to the elementary fact.

It follows that \(w=r-z\) is constant. It is positive on the off-axis real arc, and
\[
 r=\frac{w(1+t^2)}{2t^2}.
\]
Since \(z\) varies, \(t\) varies. Thus \(B(w(1+t^2)/(2t^2),t)=-\alpha e^{-ikw}\) is an identity of one-variable rational functions. Let \(t\downarrow0\) along the real axis. The direction remains real and \(r\to+\infty\), so the left side tends to zero and the right side has modulus one. This contradiction excludes finite angular support for a plane wave.

## Standing incidence

Write \(I(z)=a e^{ikz}+\bar a e^{-ikz}\) with \(a\ne0\), allowing the translated phase of either sine or cosine. It is nonzero on the chosen real arc, so \(B\) evaluated on the arc is also nonzero. Since \(-I=e^{ikr}B\) is real there, comparison with its conjugate gives
\[
 e^{2ikr}=\frac{B^\#}{B}.
\]
In particular \(e^{ikr}\) is algebraic over \(L\). Put \(E=e^{ikz}\). Multiplying the boundary equation by \(E\) gives
\[
 a E^2+(e^{ikr}B)E+\bar a=0.
\]
Hence \(e^{ikz}\) is also algebraic over \(L\), and the field generated by \(r,z,e^{ikr},e^{ikz}\) over \(\mathbb C\) has transcendence degree at most two.

Apply the one-derivation case of Ax's theorem in the ambient field of convergent Laurent germs in \(z-z_*\), with derivation \(d/dz\) and constant field \(\mathbb C\). The two additive germs are \(ikr,ikz\), and their respective exponential germs satisfy the logarithmic derivative equations in the theorem. If the additive germs were \(\mathbb Q\)-linearly independent modulo constants, Ax would give transcendence degree at least three, namely the number two of germs plus one from the rank of the derivative matrix. The rank is one since \(d(ikz)/dz=ik\ne0\). Therefore \(q_1r+q_2z\) is constant for rationals \(q_1,q_2\) not both zero. This is the proven differential result, equivalently applicable through Ax's formal-power-series result after subtracting the constant terms from the additive germs. [James Ax, *On Schanuel’s conjectures*, Theorem 3 and condition (SP)](https://annals.math.princeton.edu/1971/93-2/p03)

Since \(z\) is nonconstant, \(q_1\ne0\), and \(r\) is affine in \(z\). This includes the case of constant \(r\). The field \(L\) is then algebraic over \(\mathbb C(z)\), so the quadratic relation makes \(e^{ikz}\) algebraic over \(\mathbb C(z)\). The elementary exponential transcendence argument gives a contradiction.

The result rules out exact finite angular support of a physical amplitude. In a matching argument, it applies when independent reasoning forces the common amplitude itself to be a finite spherical harmonic sum about some center. A finite-dimensional span of arbitrary angular densities still allows each member to have infinitely many degrees.

The [finite-center extension](finite-point-sources.md) allows translated multipoles at any finite collection of distinct real centers.
