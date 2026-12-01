# Rational radial walls of entire Helmholtz fields

Let \(Q=\{w\in\mathbb C^3:w\cdot w=1\}\), with the complex bilinear dot product, and let \(R\) be a real rational function on \(Q\) that is regular and strictly positive at every point of \(S^2=Q(\mathbb R)\). For example, take a quotient of real polynomials whose denominator never vanishes on \(S^2\). Here regular means that the function has a local algebraic presentation without a vanishing denominator at each real point. Its radial wall is \(\{R(\omega)\omega:\omega\in S^2\}\).

If this wall is contained in the zero set of a nonzero entire solution of \((\Delta+k^2)U=0\) for any \(k>0\), then
\[
                      R(\omega)=\frac{1}{a+b\cdot\omega},
                      \qquad a>|b|,\quad b\in\mathbb R^3.
 \tag{1}
\]
These are centered spheres and prolate spheroids with the radial origin at a focus. Conversely each wall in (1) occurs at some positive wavenumber, for instance at the square root of its first interior Dirichlet eigenvalue. The necessity is independent of \(k\), and does not require a rotational or mirror symmetry assumption on the given rational radius.

## A harmonic polynomial cannot contain a definite factor

Given a complex entire solution \(U\), set \(U^\#(z)=\overline{U(\bar z)}\). The functions \((U+U^\#)/2\) and \((U-U^\#)/(2i)\) have real Taylor coefficients and satisfy the same Helmholtz equation since \(k\) is real. Both vanish on the real wall. At least one is nonzero since their complex combination is \(U\). Use this quadrature in what follows. Denote its first nonzero homogeneous Taylor term at the origin by \(H_m\). The Helmholtz equation implies that \(H_m\) is harmonic. The complex Taylor series exists globally even when the given entire solution was initially defined only on \(\mathbb R^3\): the Helmholtz Green formula on arbitrarily large balls extends it to concentric complex balls of radii growing without bound. [Entire extension by Green representation](algebraic-cusp-resonance.md#reaching-the-cusp-from-the-physical-scattering-problem)

If a nonconstant real homogeneous polynomial \(P\) with no zero on \(S^2\) divides \(H_m\), the real quotient \(J=H_m/P\) is homogeneous of degree strictly below \(m\). Harmonic orthogonality gives \(\int_{S^2}H_m J\,d\sigma=0\). For one direct proof, Green's second identity on the unit ball gives \((\ell-m)\int_{S^2}H_m J_\ell\,d\sigma=\int_{B_1}H_m\Delta J_\ell\,dx\) for \(J_\ell\) homogeneous of degree \(\ell<m\). The right side vanishes for \(\ell=0,1\). For higher \(\ell\), radial integration reduces it to \((m+\ell+1)^{-1}\int_{S^2}H_m\Delta J_\ell\,d\sigma\), which vanishes by induction on \(\ell\). On the other hand, the integral is \(\int_{S^2}P J^2\,d\sigma\). The factor has constant strict sign by connectedness, and the nonzero homogeneous quotient cannot vanish on the whole real sphere, since then it would vanish on all real rays. This gives a contradiction. [Spherical sign and orthogonality implication in Lean](../InverseScattering/PolynomialRadiusNodal.lean)

## An affine zero divisor is impossible

The holomorphic wall identity \(U(R(w)w)=0\) holds on the regular locus of the rational function \(R\) in \(Q\). Indeed the restriction holds first on \(S^2\), which is a totally real slice of real dimension two in local holomorphic coordinates on the complex surface. It then extends by the identity theorem on the regular locus, a nonempty Zariski open subset of the irreducible smooth complex quadric and hence connected in the analytic topology. For example, the quadric is rationally parametrized by stereographic coordinates on a dense open. In that coordinate domain, a Zariski open subset is connected by paths in complex affine lines bypassing finitely many excluded points. At any point of the regular locus outside this chart, a small connected complex neighborhood meets the chart and extends the identity.

Suppose there is an irreducible affine curve \(E\subset Q\) along which \(R\) has strictly positive order. A Zariski dense open subset of \(E\) lies in the regular locus of \(R\), where \(R\) is zero on \(E\). Dividing the wall identity by \(R(w)^m\) at nearby points with \(R(w)\ne0\) and taking the limit gives \(H_m(w)=0\) on this part of \(E\). Indeed the Taylor expansion locally has the form \(R(w)^m (H_m(w)+O(R(w)))\) with \(w\) bounded. Thus \(H_m\) vanishes on all of \(E\). The curve contains no real point. At each real \(w\), positivity and regularity make \(R\) a unit in the local ring, so no divisor passing through \(w\) can have positive order for this unit.

Write \(S(x)=x\cdot x\). The projectivization map
\[
                 Q\longrightarrow\mathbb P^2_{\mathbb C}\setminus\{S=0\},
                 \qquad w\longmapsto [w]
\]
is finite of degree two. In an affine projective chart \(x_j=1\) where \(S(x)\ne0\), its coordinate ring is obtained by adjoining \(w_j\) with \(w_j^2=1/S(x)\), with \(w=w_jx\). The image of \(E\) is therefore a closed irreducible curve in this open set. Let \(C\) be its projective closure. There are no new points of \(C\) in the open set, and every real projective point belongs to the open set. Over a real direction the two lifts to \(Q\) are both real, so \(C\) has no real projective point. Homogeneity shows that \(H_m\) vanishes on \(C\), so its homogeneous irreducible equation \(p_C\) divides \(H_m\).

The realness of \(H_m\) also gives divisibility by \(\overline{p_C}\). If the two factors are proportional, normalize a nonzero coefficient of \(p_C\) to one and it has real coefficients. Otherwise take the product \(p_C\overline{p_C}\) of the two distinct divisors. In both cases we obtain a nonconstant real homogeneous divisor of \(H_m\) without real spherical zeros. This is impossible by the harmonic argument.

## Escape to the null cone forces an affine reciprocal

The coordinate ring of \(Q\) is normal since \(Q\) is smooth. The inverse \(1/R\) has no poles at the codimension-one points, by the preceding argument. A normal affine domain is the intersection of its height-one localizations inside its fraction field, so \(1/R\) belongs to the coordinate ring. Since the rational function is real, averaging a polynomial representative with its coefficient conjugate gives a real polynomial representative \(P\). Choose one of least degree \(L\) among real representatives. Its top homogeneous term \(P_L\) is not divisible by \(S\): if it were, replacing \(P\) by \(P-(S-1)(P_L/S)\) would give a lower degree representative. As \(S\) is an irreducible quadratic form in three complex variables, \(P_L\) is therefore nonzero on a Zariski dense open part of the null cone. [Normal-domain intersection of height-one localizations](https://stacks.math.columbia.edu/tag/031T)

Suppose \(L\ge2\). For any nonzero null \(\xi\) with \(P_L(\xi)\ne0\), choose a null \(\eta\) with \(2\xi\cdot\eta=1\). Such an \(\eta\) is obtained from any vector \(v\) with \(2\xi\cdot v=1\) by setting \(\eta=v-(v\cdot v)\xi\). Put \(w(t)=t^{-1}\xi+t\eta\) for small \(t\ne0\), so \(S(w(t))=1\). Along this path the wall position satisfies
\[
 P(w(t))=t^{-L}(P_L(\xi)+O(t)),\qquad
 x(t)=\frac{w(t)}{P(w(t))}
      =t^{L-1}\left(\frac{\xi}{P_L(\xi)}+O(t)\right).
\]
For small nonzero \(t\), the point \(w(t)\) is in the regular locus of \(R=1/P\). The wall identity gives \(U(x(t))=0\), while \(x(t)\to0\). Dividing by \(t^{m(L-1)}\) and passing to the limit gives \(H_m(\xi)=0\) by homogeneity. Since this is true on a dense open part of the irreducible cone, \(S\) divides \(H_m\). The divisor \(S\) equals one on \(S^2\), which contradicts the same harmonic argument. Thus \(L\le1\), and positivity of \(P=a+b\cdot\omega\) on the entire real sphere is exactly \(a>|b|\).

## Geometry and realizability at a positive frequency

In Cartesian coordinates (1) says \(a|x|+b\cdot x=1\). With \(b\ne0\), put \(\beta=|b|\) and orient the axial coordinate \(z\) along \(b\). Completing the square in the equation obtained by squaring gives center \(z=-\beta/(a^2-\beta^2)\), axial semiaxis \(a/(a^2-\beta^2)\), and transverse semiaxis \(1/\sqrt{a^2-\beta^2}\). The squared equation introduces no extra real wall: on this ellipsoid \(z\le1/(a+\beta)\), so \(1-\beta z>0\). The focal distance from the center is \(\beta/(a^2-\beta^2)\), which places one focus at the origin. If \(b=0\), the wall is the sphere of radius \(1/a\), and \(\sin(kr)/(kr)\) with \(k=\pi a\) is an entire solution vanishing there.

For a prolate spheroid translate to its center and write it as \(\xi=b_*>1\) in prolate coordinates, with focal half-distance \(c>0\). Let \(U\) be the first interior Dirichlet eigenfunction and \(k^2\) its eigenvalue. The positive normalized ground state is rotation invariant by uniqueness of the first eigenspace. With \(\gamma=kc\), project the interior field onto the smooth real zonal angular eigenfunctions with angular eigenvalues \(\lambda_n\to+\infty\), as in the [prolate modal calculation](confocal-spheroids.md#prolate-coordinates-and-radial-coefficients). The coefficients \(u_n\) solve
\[
 ((\xi^2-1)u_n')'+(\gamma^2\xi^2-\lambda_n)u_n=0,
 \qquad 1<\xi<b_*,\quad u_n(b_*)=0.
\]
The focal segment lies strictly inside the solid. Smoothness of the eigenfunction there and the Cartesian coordinate formulas give \(u_n=O(1)\) and \(u_n'=O((\xi-1)^{-1/2})\) as \(\xi\downarrow1\). In particular \((\xi^2-1)u_n'\overline{u_n}\to0\) and \((\xi^2-1)|u_n'|^2\) is integrable. The energy identity obtained by sending the lower integration limit to 1 therefore gives
\[
 \int_1^{b_*}\bigl((\xi^2-1)|u_n'|^2+(\lambda_n-\gamma^2\xi^2)|u_n|^2\bigr)\,d\xi=0.
\]
For \(\lambda_n\ge\gamma^2 b_*^2\), nonnegativity and the wall value imply \(u_n=0\). Only finitely many coefficients remain. By completeness their sum represents the original field inside the spheroid away from the focal segment. Each coefficient extends uniquely for all \(\xi>1\) by its regular radial ODE. The resulting finite sum is smooth in Cartesian coordinates outside the focal segment, including at the axial directions \(\eta=\pm1\), since there \(\xi\) and \(\eta\) are smooth functions of the two distances to the foci. It solves Helmholtz there and agrees with the original smooth field near the focal segment. The two representations thus define a global real-entire Helmholtz field, and it is nonzero and vanishes on the original wall. [DLMF prolate coordinate equations and interior Dirichlet separation](https://dlmf.nist.gov/30.13)

## Scattering consequence

Outside the class (1), the outgoing far-field operator for a sound-soft rational radial wall is injective on entire incident solutions, at every \(k>0\). If two incident solutions had equal far field, the scattered field of their difference would vanish by Rellich. Its zero total wall trace would then make the incident difference an entire nodal field, covered by the necessity theorem. This includes injectivity on finite complex Herglotz measures by Fourier uniqueness. The exceptional spheres and spheroids really have non-scattering entire inputs at the frequencies just constructed. This single-wall classification does not establish that two arbitrary rational radial walls have different far fields for every individual input. The classification is a paper proof. The [spherical harmonic obstruction](../InverseScattering/HarmonicSphereOrthogonality.lean) is checked in Lean. The [finite enclosure version](rational-shell-radiation.md) characterizes when the shell radiation kernel can stay nontrivial for arbitrarily large enclosures.
