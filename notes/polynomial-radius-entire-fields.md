# A positive nonconstant polynomial radius excludes an entire Dirichlet field

Let \(R\) be the restriction of a real polynomial in three variables to the real unit sphere. Assume \(R>0\) and \(R\) takes at least two distinct values there. At every \(k>0\), the only solution of \((\Delta+k^2)U=0\) on **all** of \(\mathbb R^3\) satisfying \(U(R(\omega)\omega)=0\) for every \(\omega\in S^2\) is zero. The result applies to complex fields and requires neither rotational nor reflection symmetry. It concerns a fixed wall at a single frequency. On a sphere of radius \(a\), the regular field \(\sin(k|x|)/(k|x|)\) gives the contrasting case when \(ka\in\pi\mathbb N_{>0}\).

In particular this theorem applies to **each unchanged wall** in the [Guo-initialized fit](../experiments/baseline/refined_pair.json). Both radii are positive zonal polynomials with nonzero degree-eight coefficient. These two properties persist in the [certified coefficient box](polynomial-wall-trace-rank.md#the-explicit-complex-path-for-each-wall). No numerical scattering solve enters this argument.

## The first nonzero Taylor term at the center

An entire real-space solution has a single-valued holomorphic extension to \(\mathbb C^3\). Indeed, apply the interior Green representation on a real ball of radius \(B\) centered at the origin, using the actual values and outward derivatives of \(U\). For complex \(x\) with Hermitian norm less than \(B/4\), the squared distance \((x-y)\cdot(x-y)\) to every real \(y\) on its boundary has positive real part. The free Helmholtz kernel with its principal square root and its boundary derivative are holomorphic there. The representations agree on overlaps by their real values, and \(B\) is arbitrary.

Write \(s(x)=x\cdot x\), with the bilinear dot product, and \(Q=\{w:s(w)=1\}\). The complex surface \(Q\) is a connected smooth affine quadric. Near each real direction one solves for a coordinate whose real value is nonzero, exhibiting the sphere as a real slice of a complex chart. The identity theorem in these charts and then on \(Q\) gives
\[
                      U(R(w)w)=0\qquad(w\in Q).
\]
If \(U\ne0\), let \(H_m\) be its first nonzero homogeneous Taylor term at zero. The Helmholtz equation makes \(H_m\) harmonic by comparison of the terms of degree \(m-2\), including the automatic cases \(m=0,1\). Near any \(w_0\in Q\) with \(R(w_0)=0\), the Taylor expansion of \(U\) gives a holomorphic factorization
\[
        U(R(w)w)=R(w)^m\big[H_m(w)+R(w)B(w)\big].
\]
The bracket vanishes wherever \(R\ne0\), so \(H_m(w_0)=0\). This works for multiple zeros of \(R\).

## A positive homogeneous divisor

Choose an ambient polynomial representative of degree \(L\), and form
\[
       J(x)=s(x)^L R(x/\sqrt{s(x)})\,R(-x/\sqrt{s(x)}).
\]
The product is even in the choice of square root. Its homogeneous terms before multiplication have total degrees \(2j\le 2L\) in the numerator and denominators \(s^j\). Thus \(J\) is a real homogeneous polynomial of degree \(2L\), positive on \(\mathbb R^3\setminus\{0\}\).

At least one irreducible factor of \(J\) over \(\mathbb C\) differs from \(s\) up to a scalar. To see this, choose a real great circle on which \(R\) is nonconstant. For orthonormal real spanning vectors \(e,f\) use the parametrization
\[
              w(t)=\tfrac12(t+t^{-1})e+\tfrac1{2i}(t-t^{-1})f,
              \qquad t\in\mathbb C^\times .
\]
The nonconstant Laurent polynomial \(R(w(t))\) is real on the unit circle. Its lowest and highest exponents are \(-d,d\) with \(d>0\) and nonzero conjugate coefficients. Hence \(t^dR(w(t))\) has positive degree and nonzero constant term. At any root \(t_*\), \(s(w(t_*))=1\) and \(J(w(t_*))=0\).

If \(J(x)=0\) and \(s(x)\ne0\), one of \(w=\pm x/\sqrt{s(x)}\) has \(R(w)=0\). Homogeneity and the Taylor argument imply \(H_m(x)=0\). For every complex irreducible factor \(p\) of \(J\) distinct from \(s\), this vanishing holds on a dense open subset of the hypersurface \(p=0\), since \(s\) is irreducible in three variables and \(p\) does not divide \(s\). It holds on that entire hypersurface. The Nullstellensatz and primality of \((p)\) give \(p\mid H_m\).

Take each of these non-\(s\) factors **once** and form their product \(P\). One may normalize a real representative for each conjugation-stable factor and multiply the remaining conjugate factors in pairs. Then \(P\) is real, homogeneous of positive degree, and divides \(H_m\). Since \(P\) divides \(J\) up to scalar, it has no real zero on the sphere. By connectedness choose its sign so \(P>0\) there.

## Harmonic orthogonality gives the contradiction

Write \(H_m=P T\) with \(T\) homogeneous of degree \(\ell<m\). If \(\deg P>m\), divisibility already contradicts \(H_m\ne0\). On the unit sphere every homogeneous harmonic polynomial of degree \(m\) is orthogonal to every homogeneous polynomial of lower degree. One direct proof uses Green's identity on the unit ball. For homogeneous \(T_\ell\), Euler's formula and radial integration give, for \(\ell\ge2\),
\[
  (\ell-m)\int_{S^2} H_m\overline{T_\ell}\,dS
     =\int_{B^3} H_m\Delta\overline{T_\ell}\,dx
     =\frac1{m+\ell+1}\int_{S^2}H_m\Delta\overline{T_\ell}\,dS .
\]
The ball integral is zero for \(\ell=0,1\). Induction in steps of two proves the assertion for all \(\ell<m\). See also the harmonic polynomial decomposition in [Axler, Bourdon and Ramey, Chapter 5](https://www.axler.net/HFT.pdf).

We now have \(0=\int_{S^2}H_m\overline T\,dS=\int_{S^2}P|T|^2\,dS\). Positivity gives \(T=0\) on the sphere and homogeneity gives \(T=0\) identically. This contradicts the choice of \(H_m\). The final sign-definite integral implication uses the [actual sphere measure in Lean](../InverseScattering/PolynomialRadiusNodal.lean). The [harmonic orthogonality theorem](../InverseScattering/HarmonicSphereOrthogonality.lean) also derives the vanishing of all lower-degree polynomial moments from Euclidean harmonicity and homogeneity, then applies it to the factorization. Lean uses the radial projection identity at zero wavenumber. The argument above gives the independent Green identity proof. The precursor analytic continuation and algebraic construction of the divisor are paper proofs.

## What this implies for the matched outer Neumann traces

For a finite complex angular measure \(\mu\), set \(H_\mu(x)=\int_{S^2} e^{ikd\cdot x}\,d\mu(d)\). Write \(F_D\mu\) for the far field of the radiating sound-soft response. If \(F_D\mu=0\), exterior Rellich uniqueness gives zero scattered field and hence \(H_\mu=0\) on the wall. The theorem gives \(H_\mu=0\) everywhere. Injectivity of the Fourier transform of finite measures, applied to the pushforward onto \(kS^2\), gives \(\mu=0\). Thus \(F_D\) is injective on **all finite angular measures**, even at a solid Dirichlet eigenfrequency. The [rational-radius classification](rational-radius-entire-fields.md) extends this conclusion to every real rational radius regular on the real sphere outside a reciprocal-affine family. In particular, no different finite measure produces the same far field as one specified incident atom on this obstacle.

For two nested walls let \(K=\{\mu:F_i\mu=F_o\mu\}\). If either wall has a positive nonconstant polynomial radius, its far-field map carries \(K\) injectively into the radiation of the outer normal traces of shell Dirichlet modes. Indeed the common-exterior identity gives the actual shell mode \(H_\mu+s_i\) and its outer Neumann trace equals that of \(H_\mu+s_o\). The exterior single-layer representation radiates the latter's scattered far field up to a fixed nonzero normalization. The same argument works after restriction to a common symmetry sector. Thus \(\dim_{\mathbb C}K\le\operatorname{rank}_{\mathbb C}P_o\), where \(P_o\) acts on the shell modes. In particular \(K\) is finite dimensional. [Shell matching](shell-matching.md) · [Boundary representation and rank budget](interface-spectral-budget.md)

For the zonal degree-eight profiles one can also quotient out every finite real-point multipole amplitude, for arbitrary illumination. [All-incidence finite-source exclusion](polynomial-wall-all-incident-multipoles.md) · [Axial shell budget](polynomial-wall-finite-source.md) An interior solution on a sufficiently large enclosing solid is already excluded by a bounded version of the same continuation argument. [Finite-ball extension](polynomial-radius-solid-extension.md)

For a [spheroid versus this polynomial radial class](spheroid-polynomial-incidence.md), the actual scattered field supplies the missing entire nodal field through its focal monodromy. This proves direct separation of the two physical responses.

For an arbitrary given pair, individual injectivity leaves open equality of the two **nonzero** responses to the same incident atom. The [injective reciprocal unitary model](injective-atomic-optical-model.md) realizes such an equality with the required rank two in each parity at the level of operators. To exclude a physical pair by this argument one still needs information about which shell traces its exterior field actually realizes.

## Why the source-avoiding Green continuation cannot reach an interior center

The Taylor proof at the radial origin uses a field holomorphic there. In a matching nested pair, if that origin lies inside the inner solid \(D\), the pointwise source-avoiding continuation of the inner Green layer cannot supply such a germ. For \(X=p+iq\) with real \(p,q\), the real sources with zero bilinear squared distance are exactly
\[
 C_X=\{p+v:v\cdot q=0,\ |v|=|q|\}.
\]
This is a compact connected circle for \(q\ne0\), and a singleton for \(q=0\). It depends continuously on \(X\) in Hausdorff distance: for \(q\ne0\), choose a local continuously varying orthonormal basis of \(q^\perp\) to parametrize the circle, and for \(q\to0\) its radius tends to zero. If every circle along a continuous path avoided \(\partial D\), connectedness would put each circle wholly in \(D\) or wholly outside \(\overline D\). Each of these alternatives is open along the path, by compactness of the circle and Hausdorff continuity. A real exterior start and a real interior endpoint give opposite alternatives, a contradiction. Thus some point of the actual inner boundary is characteristic along any such path, even if different local square-root sheets are allowed.

In a complexified real meridian, one can instead follow the single real source \(y=(\operatorname{Re}z_1-\operatorname{Im}z_2,\operatorname{Re}z_2+\operatorname{Im}z_1)\). It depends continuously on \((z_1,z_2)\), is characteristic, and agrees with the path at real endpoints. Crossing the frontier of the open meridian section gives a source on the ambient boundary. This version is [checked in Lean](../InverseScattering/MeridianCharacteristicCrossing.lean). The same obstruction applies to the [rational-radius origin argument](rational-radius-entire-fields.md#escape-to-the-null-cone-forces-an-affine-reciprocal). It limits a continuation method that requires every pointwise kernel to stay nonsingular. It leaves open continuation by cancellation in the integral or by other methods.
