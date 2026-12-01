# A reference ball and a real-algebraic comparison wall

Let one sound-soft obstacle be a ball of radius \(a>0\) and center \(c\). Suppose the other is a bounded smooth obstacle whose entire boundary is a connected nonsingular component of a real-algebraic surface. If the two full complex far fields agree for one plane wave at one \(k>0\), the comparison is the same ball. The obstacles may be in any relative position. This is an independent algebraic proof in a class covered by the broader [ball nodal rigidity argument](ball-nodal-rigidity.md). The key local statement is that a regular real-algebraic patch on which the continued ball total field vanishes has constant distance from \(c\).

## A growth bound after removing the outgoing exponential

Translate \(c\) to zero and absorb the common nonzero incident phase. Let \(d\) be the incident unit direction, \(v=d\cdot x\), and \(r=|x|\), with \(s=v/r\) for real \(x\ne0\). Use independent complex variables \(r\ne0\) and \(s\) in the partial-wave expansion. Write \(b=ka\). The physical total field has the representation
\[
 U(r,s)=e^{ikr s}+\frac{e^{ikr}}r B(r,s),\qquad
 B(r,s)=-r e^{-ikr}\sum_{\ell\ge0}(2\ell+1)i^\ell
          \frac{j_\ell(b)}{h_\ell^{(1)}(b)}h_\ell^{(1)}(kr)P_\ell(s).
 \tag{1}
\]
The coefficients come from the plane-wave expansion and the Dirichlet condition on \(r=a\), using the outgoing radial solution in each degree. We will show that \(B\) is holomorphic on \(\mathbb C^\times\times\mathbb C\) and, for constants depending only on the fixed ball and \(k\), satisfies
\[
 |B(r,s)|\le C\exp\left(C\sqrt{1+|s|}+C\frac{1+|s|}{|r|}\right).
 \tag{2}
\]
[Plane-wave expansion](https://dlmf.nist.gov/10.60.E7)

The Bessel series at the fixed \(b>0\) gives
\[
 |j_\ell(b)|\le e^{b^2/6}\frac{b^\ell}{(2\ell+1)!!}.
\]
The positive squared-modulus sum for \(h_\ell^{(1)}(b)\), retaining just its highest inverse power, gives
\[
 |h_\ell^{(1)}(b)|\ge (2\ell-1)!!\, b^{-\ell-1}.
\]
For \(\ell=0\) the empty double factorial is one. Both double factorials dominate \(\ell!\), so after absorbing \(2\ell+1\) into a geometric factor, the coefficients in (1) are bounded by \(C_0 C_1^\ell/(\ell!)^2\) before inserting the outgoing Hankel and angular factors. [Bessel power series](https://dlmf.nist.gov/10.53.E1) · [Hankel positive square sum](https://dlmf.nist.gov/10.49.iv)

The explicit outgoing Hankel polynomial is
\[
 kr e^{-ikr}h_\ell^{(1)}(kr)
   =(-i)^{\ell+1}\sum_{j=0}^{\ell}
     \frac{i^j(\ell+j)!}{j!(\ell-j)!(2kr)^j}.
\]
For \(j\le\ell\), \((\ell+j)!/\ell!\le(2\ell)^j\). Hence the absolute sum is bounded by \((1+\ell/(k|r|))^\ell\) by the binomial theorem. Also \(|P_\ell(s)|\le(1+2|s|)^\ell\); induction in the Legendre recurrence gives this bound, since for \(D=1+2|s|\) one has \(2|s|D+1\le D^2\). [Explicit Hankel formula](https://dlmf.nist.gov/10.49.E6)

It follows that the \(\ell\)-th term of \(B\) is bounded by
\[
 C_0\frac{[C_1(1+|s|)]^\ell}{(\ell!)^2}
       (1+\ell/(k|r|))^\ell.
\]
For \(\ell\ge1\), use \((1+t)^\ell\le 2^\ell(1+t^\ell)\) and \(\ell^\ell/\ell!\le e^\ell\). The first part sums using \(\sum_{\ell\ge0}Y^\ell/(\ell!)^2\le e^{2\sqrt Y}\), obtained by retaining the diagonal terms in the square of the exponential series. The second part sums by the ordinary exponential series with argument \(C(1+|s|)/|r|\). This proves (2) and normal convergence on every compact set with \(r\ne0\).

For real \(x\ne0\) take the positive \(r\). The same expansion gives a Helmholtz continuation on \(\mathbb R^3\setminus\{0\}\), by local uniform convergence on real annuli of the separated Helmholtz terms. It agrees with the physical solution on the ball exterior. At equal far fields, Rellich identifies this continuation with the comparison total field on the comparison exterior minus the center, by unique continuation from the far zone. That exterior is connected for a bounded smooth obstacle with one connected boundary, and removing a point from a connected open subset of \(\mathbb R^3\) preserves connectedness. One way to see the first assertion is that each connected exterior component having nonempty frontier has a relatively open frontier subset of the smooth wall, since locally the exterior lies on one connected side. These subsets partition the connected wall, so the unbounded component is the only exterior component. Boundary continuity now makes \(U\) zero at every comparison wall point away from the center. [Rellich and physical field identification](rellich.md)

## A varying-radius algebraic arc is impossible

Suppose a nonsingular algebraic wall patch on which \(U=0\) has nonconstant radius. On a smaller patch there is a real wall point with nonzero derivative of \(r^2=x\cdot x\) along some tangent direction. This point is away from the center. Choose a real affine plane through it, transverse to the wall and containing this tangent direction. The slice has a nonsingular algebraic curve germ whose real arc lies on the patch and along which \(r^2\) varies. More explicitly, locally the smooth wall has a polynomial defining equation with nonzero spatial gradient, and its restriction to the transverse plane has nonzero gradient there. Take the irreducible complex curve component of the slice through the germ. Lift the germ by adjoining the algebraic function \(r\) with \(r^2=x\cdot x\), choosing the component carrying the physical positive square root. If the square root is already in the function field, this simply selects its sign. Taking the nonsingular projective model gives a compact connected Riemann surface \(C\) on which both \(r\) and \(v=d\cdot x\) are meromorphic, and \(r\) is nonconstant. [Nonsingular projective model of a curve](https://stacks.math.columbia.edu/tag/0BY1)

On \(C\) minus the finitely many poles of \(r,v\) and zeros of \(r\), both sides of the identity
\[
                    e^{ik(v-r)}=-\frac{B(r,v/r)}{r}
 \tag{3}
\]
are holomorphic. They agree on the real arc by (1), hence on the punctured surface, which is connected. The nonconstant meromorphic \(r\) has a pole \(P\), since a holomorphic function on compact \(C\) is constant. Work in a punctured disk there with \(|r|\to\infty\).

- If \(v/r\) is bounded near \(P\), (2) makes the right side of (3) tend to zero. If \(v-r\) is holomorphic at \(P\), the left side has a nonzero limit. If \(v-r\) has a pole, choose a ray in the local complex parameter on which the real part of \(ik(v-r)\) tends to \(+\infty\). Such a ray exists by the leading nonzero Laurent coefficient. Either possibility contradicts (3).
- If \(v/r\) has a pole, \(|v|/|r|\to\infty\). Choose a ray on which \(\operatorname{Re}(ikv)\ge (k/2)|v|\) near the puncture, using the leading Laurent coefficient of \(v\). The contribution \(-ikr\) is \(o(|v|)\), so the logarithm of the left-hand modulus in (3) grows at least as a positive constant times \(|v|\). By (2), that of the right side is bounded above by
  \[
    C+C\sqrt{1+|v|/|r|}+C\frac{1+|v|/|r|}{|r|}-\log|r|=o(|v|).
  \]
  This too contradicts (3).

Thus any such algebraic patch has constant radius. This proof uses only one holomorphic total field and its outgoing growth, without imposing a second conjugate equation along the curve.

## Recovering the wall and radius

In the matching case the argument applies at every point of the algebraic comparison wall away from the center. The differential of \(r^2\) along that wall must vanish everywhere, including at a possible center point where the ambient differential vanishes automatically. Connectedness now gives a constant radius \(R>0\). The embedded two-dimensional wall is open as a subset of its concentric sphere and closed by compactness, so it is that whole sphere. Boundedness and the smooth connected boundary identify the comparison solid as its interior. The continued ball total field already vanishes at \(r=a\); it cannot vanish on the different concentric sphere \(r=R\). In degrees zero and one each radial mode is nontrivial, because its incident regular Bessel wave is independent of the outgoing Hankel wave. If both modes had zero values at both radii, their two Dirichlet radial determinants would vanish together. For distinct positive radii this is impossible by the [first two radial determinants](trace-witness.md#a-closed-form-witness-for-concentric-spheres), with the algebraic implication [checked in Lean](../InverseScattering/SphericalShell.lean). Hence \(R=a\).

The conclusion for a single open algebraic nodal patch is local equality with the original sphere. Indeed constant radius on the patch makes the analytic ball trace zero on its whole concentric sphere, and the same determinant argument fixes that radius. The whole-wall theorem uses algebraicity to treat every possible nonconstant-radius patch. The complex growth and compact-curve steps above are paper arguments.
