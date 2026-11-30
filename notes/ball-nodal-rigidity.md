# A reference ball at every positive wavenumber

Let one of the two sound-soft obstacles be a ball of radius \(a>0\) and center \(c\). Let the other be a bounded smooth obstacle with connected exterior in three dimensions. The argument below gives equality of the obstacles if their *complex* far-field patterns agree over the whole observation sphere for one plane wave, at any fixed \(k>0\). The comparison wall can be nonanalytic, can cross the reference sphere and can have arbitrary orientation. For a strictly nested pair with one spherical wall, the shell matching equivalence therefore excludes the prescribed Neumann trace at every multiplicity. This is a written proof with individual Lean lemmas. [Shell matching](shell-matching.md) · [Earlier bounded-frequency ball estimates](crossing-ball.md)

## Two holomorphic fields from one measurement

Translate the center to zero and normalize the incident wave to \(e^{ikd\cdot x}\). Use independent complex coordinates \(r\ne0,\mu\in\mathbb C\), corresponding at real physical points to \(r=|x|,\mu=d\cdot x/r\). Let \(b=ka\). The outgoing ball solution is given by
\[
 U(r,\mu)=e^{ikr\mu}
 -\sum_{\ell=0}^{\infty}(2\ell+1)i^\ell j_\ell(b)
 \frac{h_\ell^{(1)}(kr)}{h_\ell^{(1)}(b)}P_\ell(\mu).
\]
It is jointly holomorphic on all of \(\mathbb C^*\times\mathbb C\). For clarity, the estimates used here are the locally normally convergent series and the following large-radius majorant for its scattered part:
\[
 |U^s(r,\mu)|\le\frac a{|r|}(1+2bM)
   \exp(b+b^2/6+bM-k\operatorname{Im}r),\qquad
 M=1+2|\mu|,\quad |r|\ge a .
 \tag{1}
\]
Indeed the coefficient bounds in the Mie series are \(|j_\ell(b)|\le e^{b^2/6}b^\ell/\ell!\), \(|P_\ell(\mu)|\le M^\ell\), and \(|h_\ell^{(1)}(kr)/h_\ell^{(1)}(b)|\le (a/|r|)e^{b-k\operatorname{Im}r}\) for \(|r|\ge a\). On \(\delta\le |kr|\le T,\ |\mu|\le L\), reversing the finite Hankel polynomial bounds the absolute value of the \(\ell\)-th summand by \(e^{2T+b^2/6}(b/\delta)(2\ell+1)[b^2(1+2L)/\delta]^\ell/\ell!\). This summable bound proves normal convergence. For real \(r\ge a\), projection of the incident plane wave gives the coefficient \((2\ell+1)i^\ell j_\ell(kr)\). The outgoing radial equation selects \(h_\ell^{(1)}\), and cancelling the boundary value at \(r=a\) fixes its multiplier. [Derivation of the Mie bounds](outer-sphere-continuation.md#the-ball-field-on-the-complex-radius-cover) · [DLMF Hankel formulas](https://dlmf.nist.gov/10.49) · [DLMF Bessel series](https://dlmf.nist.gov/10.53.E1)

Define \(U^\#(r,\mu)=\overline{U(\bar r,\bar\mu)}\). At a real nodal point both \(U\) and \(U^\#\) vanish. The second condition uses complex conjugation of the same field. Introduce \(w=(1-\mu)r\), which is a global change of coordinates when \(r\ne0\). At a zero of \(U\), divide (1) by the incident modulus \(e^{-k\operatorname{Im}(r\mu)}\). The result is
\[
 \log(|r|/a)+k\operatorname{Im} w\le b+b^2/6+\log(1+2bM)+bM .
\]
At a zero of \(U^\#\) the left side has the opposite sign on the imaginary part. Since \(M\le3+2|w|/|r|\) and \(\log(1+2bM)\le2bM\), both estimates at a common zero give, with \(A=6b+b^2/6\),
\[
 \log(|r|/a)+k|\operatorname{Im}w|\le A(2+|w|/|r|),\qquad |r|\ge a .
 \tag{2}
\]
If \(|r|\ge a\) and \(|r|>|w|\), (2) gives \(|r|\le a e^{3A}\). Over the imaginary \(w\)-axis, whenever \(|r|\ge\max(a,A/k)\), the last term on the right of (2) is at most \(k|\operatorname{Im}w|\), giving \(|r|\le a e^{2A}\). In particular there are \(K,R>0\) with
\[
 |r|\le K+|w|\quad\text{everywhere on the common zero set},\qquad
 |r|\le R\quad\text{there when }\operatorname{Re}w=0 .
 \tag{3}
\]
For fixed complex \(w\), take \(r\to+\infty\) on the real axis. Then \(\mu=1-w/r\) stays bounded, the scattered part tends to zero by (1), and the incident modulus is the positive constant \(e^{k\operatorname{Im} w}\). Thus even the zeros of \(U(r,1-w/r)\) in this fiber are discrete.

## Rigidity of a closed complex curve

Let \(C\subset\mathbb C^*\times\mathbb C\) be a nonempty closed irreducible analytic curve with coordinates \((r,w)\), nonconstant \(w\) and bounds (3). Then \(r\) is constant on \(C\). We give the maximum-modulus argument in full since it applies to curves with infinitely many sheets and allows ends at \(r=0\).

Suppose \(p\in C\) lies over the right half-plane and \(|r(p)|>R\). For every sufficiently small real \(\epsilon>0\) the holomorphic function
\[
 f_\epsilon=\frac{r}{(1+\epsilon w)^2}
\]
has modulus greater than \(R\) at \(p\). On the imaginary axis its modulus is at most \(R\). On the closed right half-plane, \(|1+\epsilon w|^2\ge1+\epsilon^2|w|^2\), hence \(|f_\epsilon|\to0\) uniformly as \(|w|\to\infty\) by (3). It also tends to zero uniformly as \(r\to0\). A superlevel above \(R\) containing \(p\) is consequently compact inside the domain of \(f_\epsilon\). Its maximum occurs on the curve over the open half-plane. On a local analytic branch through that point, normalize and apply maximum modulus. The resulting identity
\[
 r=c_\epsilon(1+\epsilon w)^2,\qquad c_\epsilon\ne0
\]
holds on the whole irreducible curve by the identity theorem. Choose two distinct sufficiently small values of \(\epsilon\). The two quadratics agree for infinitely many \(w\), because \(w\) is nonconstant. Their constant and linear coefficients force first their \(c_\epsilon\)'s and then their \(\epsilon\)'s to coincide, a contradiction. Using \(-w\) handles the left half-plane. This proves the global bound \(|r|\le R\). [Local parametrization and irreducible components, Demailly, §4](https://www-fourier.univ-grenoble-alpes.fr/~demailly/manuscripts/sheaves.pdf)

Choose \(p_0\in C\) and set \(w_0=w(p_0)\). The supremum \(M_0\) of \(|r|\) over \(|w-w_0|\le1\) is positive and attained. A maximizing sequence stays away from \(r=0\) and has a convergent subsequence in the closed curve. For each integer \(N\ge1\) consider the function \(r^N/(w-w_0)\) on \(|w-w_0|\ge1\). Its modulus tends to zero at infinity by the global bound, tends to zero at the puncture \(r=0\), and is at most \(M_0^N\) over the circle. Any greater value would again give an interior maximum and the identity \(r^N=c(w-w_0)\) on \(C\). This is impossible at \(p_0\). Thus outside the disk, \(|r|\le M_0 |w-w_0|^{1/N}\) for every \(N\). Let \(N\to\infty\). The global maximum of \(|r|\) is attained on \(C\), so maximum modulus and irreducibility give \(r\) constant.

## From the complex curve to the obstacle

The simultaneous zeros of the two holomorphic functions form a closed analytic set. Its dimension is at most one, since \(U\) is nonzero somewhere. Every nonisolated point belongs to a closed irreducible curve component by local finiteness of the irreducible decomposition. The fixed-\(w\) argument excludes constant \(w\) on any component. The rigidity result therefore places each curve component on a constant radius \(r=r_0\). Since \(w\) is nonconstant there, the one-variable identity theorem gives \(U(r_0,\mu)\equiv0\) for every \(\mu\).

Even for complex \(r_0\ne0\), the only possible radius is \(a\). Indeed all Legendre coefficients at \(r_0\) vanish, by orthogonality in the normally convergent series and the plane-wave expansion. Degree \(\ell\) has radial factor
\[
 j_\ell(kr)-j_\ell(b)h_\ell^{(1)}(kr)/h_\ell^{(1)}(b).
\]
Vanishing at \(r_0\) is equivalent to the two-radius determinant in \(j_\ell,y_\ell\) being zero. The determinants at degrees zero and one cannot both vanish at distinct nonzero complex radii. The sine–cosine identity and the determinant calculation work over \(\mathbb C\); the plane-wave expansion extends to each complex radius by the identity theorem. Thus the sphere line \(r=a\) is the entire positive-dimensional part of the common zero set. [Complex determinant lemma](../InverseScattering/SphericalShell.lean) [Two-degree calculation and Lean lemma](trace-witness.md#a-closed-form-witness-for-concentric-spheres) · [DLMF plane-wave expansion](https://dlmf.nist.gov/10.60.E7)

Finally, equality of the far fields gives equality of the physical fields on the common exterior tail. The positive real sheet of the ball field solves Helmholtz everywhere off \(c\), so unique continuation gives equality throughout the comparison exterior with \(c\) removed, which is still connected. Continuity up to the smooth comparison wall gives zero there away from \(c\). For any off-axis wall point, the fiber of \(x\mapsto (r,\mu)\) through it is a circle and cannot contain a two-dimensional surface patch. Arbitrarily nearby wall points thus give distinct real common-zero coordinates converging to its image. That image is nonisolated, so its positive radius is \(a\). The off-axis points are dense on the wall, hence the whole wall lies on the reference sphere. The inclusion of the nonempty compact embedded comparison surface in this sphere is open by equal dimension and closed by compactness. The comparison wall therefore equals the entire sphere, and boundedness and exterior connectedness identify the obstacle. This argument does not require an axisymmetric comparison. [Exterior field identification](rellich.md) · [Punctured continuation](ball-reference.md#continuing-through-the-reference-sphere)

The step specific to the ball is (1) on **all** complex angular values for every nonzero radius. For a general smooth wall, the physical real-source representation can encounter a complex characteristic before reaching those values. Equality of exterior fields and the parity multiplicities alone do not provide (1). [Fixed-source obstruction for a nonspherical pair](meridian-continuation-radius.md)
