# Excluding nonradiating shell modes by a finite interior ball

Let the inner sound-soft obstacle have positive spherical polynomial radius \(R(\omega)\), nonconstant on the real unit sphere. There exists a finite \(L_R\), depending on the radius alone, such that every strictly enclosing smooth outer solid containing the centered open ball \(B_{L_R}\) has trivial nonradiating shell kernel at every \(k>0\). This applies to the full shell, including nonaxisymmetric modes. With the [frozen inner profile](../experiments/baseline/refined_pair.json), one can take \(L_R=19.322\), also for independent perturbations of its five radius coefficients by at most \(10^{-5}\).

## Holomorphic extension from a real ball

For \(z\in\mathbb C^3\) set
\[
 \Lambda(z)=\sqrt{|z|^2+\sqrt{|z|^4-|z\cdot z|^2}},
\]
where \(|z|\) is Hermitian and \(z\cdot z\) is bilinear. Every regular solution of \((\Delta+k^2)u=0\) on the centered real ball \(B_L\) has a holomorphic extension to \(\{z:\Lambda(z)<L\}\).

To see the convergence directly, choose \(r<L\) where no \(j_l(kr)\) vanishes. A countable union of discrete sets is the only exclusion. Write \(a_{lm}\) for the orthonormal spherical-harmonic coefficients of \(u(r\omega)\), and \(Y_{lm}^{\mathrm{hom}}\) for the corresponding homogeneous harmonic polynomials. Separation of the radial ordinary differential equation and regularity at zero give the series
\[
 u(z)=\sum_{l,m} a_{lm}\,r^{-l}Y_{lm}^{\mathrm{hom}}(z)
 \frac{b_l(z\cdot z)}{b_l(r^2)},\qquad
 b_l(w)=\sum_{p\ge0}\frac{(-k^2w/2)^p}{p!}
                  \frac{(2l+1)!!}{(2l+2p+1)!!}.
\]
For bounded \(w\), \(|b_l(w)-1|\le \exp(k^2|w|/[2(2l+3)])-1\). The ratios are therefore uniformly bounded on compact sets as \(l\) varies, using the choice of \(r\) for the finitely many low degrees. The homogeneous extension of the spherical addition formula gives
\[
 \sum_m|Y_{lm}^{\mathrm{hom}}(z)|^2
 =\frac{2l+1}{4\pi}|z\cdot z|^l
       P_l\!\left(\frac{|z|^2}{|z\cdot z|}\right)
 \le \frac{2l+1}{4\pi}\Lambda(z)^{2l}.
\]
The identity is polynomial in \(z,\bar z\), by homogenizing the real addition formula in two independent variables and then setting the second variable to \(\bar z\). At \(z\cdot z=0\) use continuity. The bound follows from the Legendre integral at an argument \(s\ge1\), which gives \(P_l(s)\le(s+\sqrt{s^2-1})^l\). Since \((a_{lm})\in\ell^2\), the series converges normally wherever \(\Lambda(z)<r\). Given any compact subset of \(\{\Lambda<L\}\), one can take \(r\) larger than its maximum \(\Lambda\). The extensions for different \(r\) agree by uniqueness on their common centered, star-shaped domain and the real-ball identity. [Spherical Bessel power series](https://dlmf.nist.gov/10.53.E1) · [Spherical harmonics addition theorem](https://dlmf.nist.gov/14.30.E9) · [Legendre integral](https://dlmf.nist.gov/14.12.E7)

## A finite path criterion

Put \(Q=\{\omega\in\mathbb C^3:\omega\cdot\omega=1\}\) and \(X(\omega)=R(\omega)\omega\). In this paragraph suppose that \(u\) solves Helmholtz on a connected real open set containing \(B_L\) and the inner wall, and vanishes on the wall. Let \(\mathcal U=\{\omega\in Q:\Lambda(X(\omega))<L\}\). The function \(u(X(\omega))\) is holomorphic on \(\mathcal U\), using the extension from the ball. On any component meeting the real sphere it vanishes identically. Near a real point in that component the real sphere is a totally real coordinate patch of full real dimension, on which the physical and extended values agree, so the holomorphic identity theorem applies.

For a general spherical polynomial, pick a smooth point on each irreducible divisor of \(R\) in \(Q\), away from its other divisors, and join these finitely many points to a real base point by compact paths in the smooth connected affine quadric. Choose \(L_R\) strictly larger than the maximum of \(\Lambda(X)\) along their union. All the paths then lie in the same identity component. To see why this is enough, assume the field is nonzero, and let \(H_m\) be its first nonzero homogeneous Taylor polynomial at the origin. Helmholtz makes \(H_m\) harmonic. Near each selected divisor point the Taylor identity is
\[
 0=u(R(\omega)\omega)=R(\omega)^m
      \bigl(H_m(\omega)+R(\omega)G(\omega)\bigr)
\]
with \(G\) holomorphic. Cancelling gives vanishing order of \(H_m|_Q\) at least the full divisor multiplicity of \(R\) at each generic point. In particular \(H_m|_Q/R\) has nonnegative valuation at every prime divisor. The coordinate ring of the smooth affine quadric is normal and is the intersection of its height-one local rings in its fraction field, so the quotient is a regular function \(A\) on \(Q\). The local multiplicity assertion can also be checked by taking transverse coefficients near the selected smooth point: any nonzero lower-order algebraic leading coefficient would be nonzero on a dense open subset of that irreducible divisor, contradicting the analytic vanishing on a neighborhood.

Filter the coordinate ring by polynomial degree. Its associated graded ring is \(\mathbb C[x_1,x_2,x_3]/(x\cdot x)\), a domain because the rank-three quadratic form is irreducible. Thus degrees add under multiplication, and the same observation shows that the only units in the coordinate ring are constants. It follows from \(H_m|_Q=RA\) and \(\deg R>0\) that \(A\) has a polynomial representative of degree \(<m\). The real-sphere harmonic orthogonality then gives \(0=\int_{S^2}\overline A H_m=\int_{S^2}R|A|^2\), impossible since \(H_m\) is nonzero on the sphere. Hence the field vanishes on the ball, and unique continuation gives its vanishing on the connected real open set. The construction uses finite affine paths and does not require continuation through the projective closure of the zero locus.

## One latitude for a zonal profile

If \(R=R(\mu)\), one root \(\mu_*\notin[-1,1]\) is sufficient. Choose any bounded path in the \(\mu\)-plane from \(0\) to \(\mu_*\) avoiding \(\pm1\), lift \(\sigma^2=1-\mu^2\), and rotate \((\sigma,0,\mu)\) about the \(z\)-axis. Real rotations preserve \(\Lambda\), so a uniform strict \(L\) bound on one path suffices. If the path has \(|\mu|\le M\) and \(R(\mu)=\sum_j c_j\mu^j\), a sufficient choice is
\[
 L>\sqrt{2(1+2M^2)}\sum_j|c_j|M^j.
\]
The continued identity and leading Taylor term force \(H_m\) to vanish on the complex latitude \(\mu=\mu_*\) for every real azimuth. In degree \(m\), each Fourier coefficient of this restriction is the corresponding spherical-harmonic coefficient times a nonzero constant times \(\sigma^{|j|}P_m^{(|j|)}(\mu_*)\), where \(P_m^{(|j|)}\) is the ordinary \(|j|\)-th derivative of the Legendre polynomial. The derivative zeros lie in \((-1,1)\) by Rolle's theorem and the simple real zeros of \(P_m\). Thus every coefficient vanishes, contradicting \(H_m\ne0\). The rational parameter \(\mu=(t+t^{-1})/2\), \(\sigma=(t-t^{-1})/(2i)\), permits a path starting at the real pole \(t=1\) as well. Along \(t\ge1\),
\[
 \Lambda(X)=t\big|R((t+t^{-1})/2)\big|.
\]
This uses \(|\omega|^2=(t^2+t^{-2})/2\) and \(\omega\cdot\omega=1\).

## Fitted inner and the shell consequence

Take \(t\) from \(1\) to the first root of \(R((t+t^{-1})/2)\) in \((1,2)\). Its existence and the strict bound \(tR((t+t^{-1})/2)<19.322\) up to that root follow from the exact rational check below, run from the repository root. The inner radius is positive on the real sphere, including after the coefficient perturbations, by the simple triangle bound on its Legendre coefficients. In the complex parameter the perturbation envelope is \(\epsilon\sum_{j=0}^4t^{2j}\). Indeed the generating function \((1-ts)^{-1/2}(1-s/t)^{-1/2}\) of \(P_l((t+t^{-1})/2)\) has nonnegative Laurent coefficients for each degree \(l\); their sum is one at \(t=1\) and their exponents lie in \([-l,l]\).

```sh
PYTHONPATH=experiments python - <<'PY'
import json
from fractions import Fraction
from pathlib import Path
from sympy import Poly, Rational
from certify_refined_escape import X, positive_on_interval, radial_profile

data = Path("experiments/baseline/refined_pair.json").read_text()
coefficients = json.loads(data, parse_float=Fraction)["p"][:5]
radius = radial_profile(coefficients)
t = Poly(X, X)
den = 2*t
num = t*t + 1
numerator = sum(radius.nth(j)*num**j*den**(8-j) for j in range(9))
eps = Rational(1, 100000)
envelope = eps*sum(t**(2*j) for j in range(5))
assert coefficients[0] - sum(map(abs, coefficients[1:])) > 5*eps
assert radius.eval(Rational(5, 4)) + envelope.eval(2) < 0
margin = Rational("19.322")*den**8 - t*(numerator + envelope*den**8)
for j in range(32):
    assert positive_on_interval(margin, 1+Rational(j, 32), 1+Rational(j+1, 32))
PY
```

A nonradiating shell eigenfunction continues to a Dirichlet eigenfunction in the outer solid that vanishes on the inner wall, by the [interface kernel characterization](interface-spectral-budget.md#the-interface-kernel). If the outer solid contains the stated ball, the finite path argument forces that eigenfunction to vanish. Consequently the shell radiation map has its full spectral multiplicity as rank, so the interface bound reads \(r_o\ge r_i+r_s+m_i+m_s\) and the same full rank enters the exact spectral budget. Here the fitted inner conclusion concerns strictly enclosing comparisons containing \(B_{19.322}\). The fitted outer itself has axial pole radius about \(18.044\), below this sufficient ball radius.

For this exact fitted outer, a [characteristic-circle certificate](fitted-shell-interior-continuation.md) tests all complex azimuths and prevents a direct collapse by continuation of the original real-wall single layer. The [rational shell theorem](rational-shell-radiation.md) gives a sharp geometric classification when one allows arbitrarily large enclosures.
