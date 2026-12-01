# Alternating shell fluxes and the angular intensity of a standing wave

Fix a smooth strictly nested coaxial pair with mirror symmetry, connected exteriors and \(k>0\). Use cylindrical coordinates \((\rho,\varphi,z)\), a global Cartesian operator \(L=\partial_x+i\partial_y\), and one real parity subspace \(E\) of the axisymmetric shell Dirichlet eigenspace. For \(v\in E\) write on the outer wall
\[
 L^m v=e^{im\varphi} f_m(v),\qquad
 \partial_\nu L^m v=e^{im\varphi}h_m(v).
\]
The meridian coefficients are real: each operation on a coefficient of order \(j\) is \(\partial_\rho-j/\rho\). At the axis the differentiated Cartesian fields themselves are smooth. The traces can be obtained from the shell solution, or from its normal trace and the wall geometry by taking normal derivatives of the Helmholtz equation in a collar. Put
\[
 K_m(v,w)=\int_{\Gamma_o}\bigl[f_m(v)h_m(w)-f_m(w)h_m(v)\bigr]\,dS .
\]
These are alternating real forms on the actual eigenspace; no analytic continuation is required to define them. Green's identity between \(L^m v\) and \(L^m w\), conjugating one argument, gives the same \(K_m\) on the inner wall when both normals point out of their respective obstacles.

## A strict sequence of moment conditions intrinsic to an exact double

For the even standing wave use \(I=\cos(kz)\), and for the odd standing wave use \(I=\sin(kz)\). If this incidence matches, choose \(v,w\in E\) as the real and imaginary parts of its physical total field in the shell. For every \(m\ge1\), \(L^m I=0\). Hence \(L^m(v+iw)\) continues to the **outgoing** \(m\)-th derivative of the scattered field. Its far field is \((ik)^m(\omega_x+i\omega_y)^m A(\omega_z)\), as follows by differentiating the compact-source kernel at infinity. The outgoing flux identity yields
\[
 b_m:=k^{-(2m+1)}K_m(v,w)=2\pi\int_{-1}^1(1-\mu^2)^m|A(\mu)|^2\,d\mu .   \tag{1}
\]
The measured far field \(A\) is nonzero. An identically zero scattered field would force the incident standing wave to vanish on the wall of a bounded open solid, which is impossible by a horizontal line through an interior point of nonzero standing value. [Physical shell matching](shell-matching.md) · [Upper physical and lower shell fluxes for the two large-ring parities](transverse-ring-flux.md)

If the real dimension is two, calculate \(K_m\) in **any** real basis. Changing basis scales every \(K_m\) by the same nonzero real determinant. Thus \(K_1\ne0\) is necessary, and the intrinsic normalized numbers
\[
              r_j=\frac{K_{j+1}}{k^{2j}K_1},\qquad j\ge0
\]
must be Hausdorff moments of a probability measure with full support on \([0,1]\). Indeed push forward the integrand in \(b_1\) under \(t=1-\mu^2\), dividing by \(b_1\). Analyticity of \(A\) gives positive mass on every interior interval. For any \(l,h\ge0\) and nonzero real polynomial \(P(t)=\sum_{a=0}^M c_a t^a\), matching requires
\[
  \sum_{a,b=0}^M c_a c_b\sum_{s=0}^h(-1)^s{h\choose s}\,r_{a+b+l+s}>0.   \tag{2}
\]
This is the integral of \(P(t)^2t^l(1-t)^h\) against the probability measure. In particular \(1=r_0>r_1>r_2>\cdots>0\), the Hankel matrices and their indicated finite differences are positive definite in every size, and \(r_{j+1}^2<r_jr_{j+2}\). A violation at a finite order excludes the standing match, hence the physical axial traveling match, with both walls and the real frequency held fixed. No constant-coefficient recurrence can hold for the entire tail: it would force the integral of a shifted nonzero polynomial squared to vanish. At higher multiplicities one must test whether a *single* decomposable bivector \(v\wedge w\) on \(E\) satisfies all these inequalities and the measured right sides in (1). Independent choices of the bivector for different moments do not give the required match.

There is a parity-specific tail test. Since \(A\) is analytic and has the parity of the standing wave, let \(p\) be its finite vanishing order at \(\mu=0\), even in the cosine sector and odd in the sine sector. Put \(\alpha=p+1/2\). In the coordinate \(s=\mu^2\) the local density in (1) is \(2\pi |a_p|^2 s^{p-1/2}(1+O(s))\), where \(a_p\ne0\) is the leading amplitude coefficient. Integration against \((1-s)^m\) gives \(b_m\sim 2\pi|a_p|^2\Gamma(\alpha)m^{-\alpha}\). For \(b_m-b_{m+1}\) the extra factor \(s\) gives asymptotic \(2\pi|a_p|^2\Gamma(\alpha+1)m^{-\alpha-1}\); outside a small interval at zero the contributions are exponentially small. Thus necessarily
\[
       \lim_{m\to\infty} m\left(1-\frac{K_{m+1}}{k^2K_m}\right)
             \in
       \begin{cases}
          \{1/2,5/2,9/2,\ldots\},&\text{even sector},\\
          \{3/2,7/2,11/2,\ldots\},&\text{odd sector}.
       \end{cases}                                                    \tag{3}
\]
[TransverseModeMoments](../InverseScattering/TransverseModeMoments.lean) checks the strict moment tests and the full-support pushforward. The [mixed flux determinant](cross-parity-flux.md) compares the two standing sectors. This uses the reference frequency, physical flux and reflection parity. Knowing only that a moment sequence is positive would not give these disjoint sets.

## Entire intensity and a forbidden class of moment sequences

The full sequence determines the angular intensity up to the common positive normalization. There is additional information beyond positivity. The axisymmetric far-field layer integrates \(e^{-ik\mu y_z} J_0(k\rho_y\sqrt{1-\mu^2})\) against the physical meridian density. The even Bessel series removes the square-root ambiguity and gives an entire function \(A(\mu)\) of exponential type in \(\mu\), since \(|J_0(z)|\le e^{|\operatorname{Im}z|}\) by its real-angle integral and the wall is compact. Its entire intensity \(J(\mu)=A(\mu)\overline{A(\bar\mu)}\) is even. In fact \(J\) has infinitely many complex zeros. Otherwise \(A\) would be an entire function of exponential type with only finitely many zeros and hence \(A(\mu)=e^{a\mu+b}P(\mu)\) with a polynomial \(P\). For this last step factor the finite polynomial out, take an entire logarithm of the zero-free factor, and apply the Borel–Carathéodory bound to this logarithm on twice a large disk. Its real part is bounded above by \(O(R+1)\), hence its modulus on the disk of radius \(R\) is \(O(R+1)\); the Cauchy estimates eliminate all derivatives of order at least two at zero. The exponential factor must be constant by the known parity: otherwise \(e^{2a\mu}\) would be rational. A polynomial far field would be realized by finitely many axial multipoles at the origin, which is impossible for a physical standing wave at a smooth bounded obstacle. [Physical finite multipole exclusion](finite-point-sources.md)

Consequently in an exact double, the normalized shell moments cannot eventually equal any fixed finite linear combination of \(\mathrm B(m+1,l+1/2)\) at nonnegative integer \(l\), after using the index \(m\) and normalization in (1). Such agreement would give all large moments of a polynomial model for \(J(\sqrt s)\) in the \(s\)-variable. After multiplying the measures by a fixed power of \(1-s\), polynomial approximation on \([0,1]\) gives equality; the endpoint carries no atom. Equality of the two densities on an interval and analytic continuation would then make \(J\) polynomial. This last obstruction can detect cases in which every finite positivity condition is strict. Conversely the conditions above do not establish compatibility with the exterior Cauchy data. [Exact boundary-generator test](boundary-generators.md)

## A low-order condition using the exterior Dirichlet solver

Let \(W_m(f)\) denote the outgoing exterior solution with Dirichlet value \(e^{im\varphi}f\), and \(G_m(f)\) its far field. For real meridian profiles define
\[
 B_m(v,w)=k\operatorname{Re}\int_{S^2}\overline{G_m(f_m(v))}G_m(f_m(w)) .
\]
The full angular pairing is real on these real profiles. Pair the \(+m\) field in Green's bilinear reciprocity with the \(-m\) solution for the other profile, obtained by azimuthal reflection. This makes the meridian Dirichlet-to-Neumann operator complex symmetric in the real surface measure. Its Hermitian imaginary part is a real symmetric operator; the angular pairing times \(k\) is exactly this form. At a match the flux on \(v+iw\) equals \(B_m(v,v)+B_m(w,w)\). In any real basis of an exact double this implies
\[
                   |K_m|\ge 2\sqrt{\det B_m}.
\]
Here \(B_m\) in the determinant is its real \(2\times2\) matrix; the inequality follows from the arithmetic–geometric mean after the change to the physical basis. In fact for a fixed basis and a fixed matching standing wave there is **one and the same** definite real symmetric \(2\times2\) matrix \(H_0\), with determinant one, such that \(K_m=\operatorname{tr}(H_0B_m)\) for every \(m\). If \(S\) changes from this basis to the physical pair, take \(H_0=SS^{\mathsf T}/\det S\). Changing the orientation can make \(H_0\) positive definite. For \(m=1\), \(f_1(v)=\nu_\rho\,\partial_\nu v\); it cannot vanish identically for a nonzero mode, since the smooth bounded outer wall has an open patch of \(\nu_\rho\ne0\) and both Cauchy data would vanish there. Trace injectivity at this point uses connected shell, or equivalently continuation after extension by zero as in the shell matching argument when every component reaches its outer wall. The [exact doubly resonant tori](transverse-ring-flux.md) violate this first determinant inequality in each parity independently.
