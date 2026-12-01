# Centered ellipsoids are the rational squared-radius nodal walls

Let \(Q=\{w\in\mathbb C^3:w\cdot w=1\}\) for the complex bilinear dot product. Let \(S\) be an even real rational function on \(Q\), regular and strictly positive at each real unit direction. Regularity means that a local algebraic quotient for \(S\) has denominator nonzero at the given real point. Set \(R(\omega)=\sqrt{S(\omega)}>0\) on the real sphere and \(\Gamma=\{R(\omega)\omega:\omega\in S^2\}\).

The wall \(\Gamma\) is a Dirichlet nodal wall of a nonzero entire Helmholtz field at some positive wavenumber **if and only if** it is an origin-centered ellipsoid. Equivalently, the necessary and sufficient geometric condition is
\[
 R(\omega)^{-2}=\omega^{\mathsf T}A\omega
 \quad\text{for a real symmetric positive-definite matrix }A.
\]
For every ellipsoid, at each of its positive interior Dirichlet eigenfrequencies, **every** eigenfunction extends to an entire Herglotz wave with smooth angular density. The ellipsoid may be triaxial. The extension statement is unchanged by translation.

## Necessity from the lowest harmonic term

Suppose an entire field vanishes on \(\Gamma\) at wavenumber \(k>0\). Since \(\Gamma\) is invariant under \(x\mapsto-x\), the real and imaginary parts and their even and odd projections also vanish there. Choose a nonzero real projection of definite parity, still denoted by \(U\). Its complex Taylor expansion is \(U(x)=\sum_{j\ge0}H_{m+2j}(x)\), with each term homogeneous of the indicated degree and \(H_m\ne0\). The Helmholtz equation makes \(H_m\) harmonic. A real-entire Helmholtz solution has a holomorphic extension to \(\mathbb C^3\), by the Helmholtz Green formula on arbitrarily large real balls. [Entire Helmholtz extension in the Green-kernel argument](algebraic-cusp-resonance.md#reaching-the-cusp-from-the-physical-scattering-problem)

Introduce the jointly entire function
\[
 G(w,s)=\sum_{j\ge0} H_{m+2j}(w)s^j.
\]
For normal convergence on any compact set in \((w,s)\), choose \(L\ge1\) with \(|s|\le L^2\). The terms are then bounded by \(L^{-m}|H_{m+2j}(Lw)|\), and the complex Taylor expansion converges absolutely on the resulting compact polydisk. For any complex \(r\), one has \(U(rw)=r^m G(w,r^2)\). Thus the physical zero trace gives \(G(\omega,S(\omega))=0\) on the real sphere, without a square-root choice in the expression being continued. The holomorphic identity extends to the regular locus of \(S\) in \(Q\), using the maximal totally real sphere in local charts and the connectedness of the regular locus. These are the same identity-theorem steps as for a [rational radius](rational-radius-entire-fields.md#an-affine-zero-divisor-is-impossible).

If \(S\) has an affine zero divisor \(E\subset Q\), then \(G(w,0)=H_m(w)=0\) at the generic regular points of \(E\), and hence on all of \(E\). Regularity and positivity make \(S\) a unit at every real point, so \(E\) has no real points. Under projectivization \(w\mapsto[w]\), the finite double covering \(Q\to\mathbb P^2_{\mathbb C}\setminus\{x\cdot x=0\}\) maps \(E\) onto a closed irreducible curve in that open set. Its projective closure has no real directions, since each real projective point belongs to the open set and has two real lifts. Homogeneity shows that the closure's irreducible equation divides \(H_m\). Choose a real scaling if the equation is conjugation invariant up to scalar, or take the product with the distinct conjugate divisor otherwise. This produces a real homogeneous divisor of positive degree, with no zero on the real sphere. The [harmonic orthogonality argument](rational-radius-entire-fields.md#a-harmonic-polynomial-cannot-contain-a-definite-factor) rules it out: if \(H_m=PJ\) for such a divisor, orthogonality of \(H_m\) to the lower-degree \(J\) contradicts the strict sign of \(\int_{S^2}P|J|^2\,d\sigma\).

The normal affine coordinate ring of \(Q\) is the intersection of its height-one localizations. The absence of affine zeros of \(S\) therefore makes \(1/S\) a regular function on all of \(Q\). It has a real even polynomial representative \(P\), by averaging any polynomial representative under conjugation and \(w\mapsto-w\). Choose one of least degree \(d\) among real even representatives. Its highest part \(P_d\) is not divisible by \(x\cdot x\), since subtracting a multiple of \(x\cdot x-1\) would reduce the degree while preserving evenness and reality. The same statement holds for complex divisibility, as the polynomial and the quadratic divisor have real coefficients. [Normal affine coordinate rings](https://stacks.math.columbia.edu/tag/031T)

If \(d>2\), let \(\xi\) be any nonzero null vector with \(P_d(\xi)\ne0\) and choose null \(\eta\) with \(2\xi\cdot\eta=1\). For example, from \(v\) with \(2\xi\cdot v=1\) take \(\eta=v-(v\cdot v)\xi\). Then \(w(t)=t^{-1}\xi+t\eta\) lies in \(Q\), and \(P(w(t))=t^{-d}(P_d(\xi)+O(t))\). Since \(d\) is even, on a small punctured disk choose
\[
 r(t)=\frac{t^{d/2}}{\sqrt{P_d(\xi)+O(t)}}
 \quad\text{with}\quad r(t)^2=S(w(t)).
\]
The denominator denotes a local holomorphic square root of the nonvanishing analytic factor at \(t=0\). We have \(U(r(t)w(t))=r(t)^mG(w(t),S(w(t)))=0\), while
\[
 r(t)w(t)=t^{d/2-1}\left(\frac{\xi}{\sqrt{P_d(\xi)}}+O(t)\right)\longrightarrow0.
\]
Divide by \(t^{m(d/2-1)}\) and pass to the limit to get \(H_m(\xi)=0\). The null cone is irreducible, and its subset with \(P_d\ne0\) is dense. Thus \(x\cdot x\) divides \(H_m\), again impossible by harmonic orthogonality. Consequently \(d\le2\). An even real polynomial of this degree restricted to the sphere is a quadratic form, since a constant is a multiple of \(\omega\cdot\omega\). Strict positivity gives positive definiteness. Its radial wall is exactly \(x^{\mathsf T}Ax=1\).

## Sufficiency by a symmetric linear change of variables and Green's identity

Let \(D=M B_1\), where \(M=A^{-1/2}\) is real symmetric positive definite, and fix \(k>0\). Denote by \(E_k\) the complex Dirichlet eigenspace of \(D\) at energy \(k^2\). For \(v\in E_k\), put \(g=\partial_\nu v\) on \(\partial D\), with \(\nu\) outward. The boundary is smooth, so elliptic regularity gives smooth \(g\). For every \(d\in S^2\), Green's second identity for \(v\) and \(e^{ikd\cdot x}\), together with \(v|_{\partial D}=0\), gives
\[
 \int_{\partial D}g(x)e^{ikd\cdot x}\,dS_x=0.
\]
Define the angular density \(h_v(\omega)=g(M\omega)J_M(\omega)\), where \(J_M(\omega)=\det(M)|M^{-\mathsf T}\omega|>0\) is the surface-area factor. The Herglotz wave \(\mathcal H h_v(x)=\int_{S^2}e^{ik\omega\cdot x}h_v(\omega)\,d\sigma(\omega)\) vanishes on the ellipsoid, since for \(d\in S^2\)
\[
 (\mathcal H h_v)(Md)
   =\int_{S^2} e^{ik d\cdot M\omega}g(M\omega)J_M(\omega)\,d\sigma(\omega)
   =\int_{\partial D}g(x)e^{ikd\cdot x}\,dS_x=0.
\]
The first equality uses symmetry of \(M\). Thus \(\mathcal T:v\mapsto (\mathcal H h_v)|_D\) is a linear endomorphism of \(E_k\). It is injective. If \(\mathcal T v=0\), unique continuation makes \(\mathcal H h_v\) identically zero, and Fourier uniqueness for the measure on \(kS^2\) gives \(h_v=0\). The positive surface factor gives \(g=0\); with the zero Dirichlet trace, the interior Green representation gives \(v=0\). As \(E_k\) is finite dimensional, \(\mathcal T\) is onto. Given any eigenfunction \(u\), take \(v=\mathcal T^{-1}u\) to get its smooth-density Herglotz extension. The extension is unique as an entire field by continuation. [Colton–Kress, Helmholtz Green representation (2.2)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=7)

For a translated ellipsoid \(c+D\), translate the entire solution by \(c\), which multiplies its angular density by \(e^{-ik\omega\cdot c}\). At a non-eigenfrequency the only entire field with zero trace is zero, by the interior Dirichlet problem and unique continuation. At an eigenfrequency the space of non-scattering entire incident fields is therefore identified with the full Dirichlet eigenspace, including multiplicities. Indeed outgoing uniqueness makes the scattered field zero for an incident field with zero trace, and Rellich gives the converse from zero far field.

For finite complex Herglotz measures, Fourier uniqueness also identifies the density of every non-scattering input with the smooth density of its entire extension on an ellipsoid. For every other wall in the stated rational squared-radius class, the non-scattering measure space is zero by necessity. On any wall in this class, a measure whose scattered far field agrees with that of a smooth angular density must itself have a smooth density, by applying the kernel statement to their difference. In particular a nonzero atomic part cannot be canceled by a smooth correction at a single wall.

The classification concerns one wall. It leaves the equality of two nonzero scattered far fields for the same incident plane wave as a separate problem. The complex algebraic and Green arguments are paper proofs. The definite-factor contradiction uses the same [Lean-verified spherical integral implication](../InverseScattering/PolynomialRadiusNodal.lean) as the polynomial-radius theorem.

The [Lean module on ellipsoid reciprocity](../InverseScattering/EllipsoidHerglotz.lean) verifies the plane-wave interchange and the Green-to-Herglotz wall identity. It also proves angular measure uniqueness at nonzero wavenumber. The [shell application](ellipsoidal-shell-radiation.md) includes unbounded sequences of confocal enclosures and the radiation kernel for a prescribed enclosing solid.
