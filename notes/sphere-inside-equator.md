# A certified inward equatorial ray for a sound-soft ball

Let \(U\) be the center-normalized total field of the ball \(B_a(c)\) for incidence \(e^{ikd\cdot(x-c)}\), with \(b=ka>0\) and \(|d|=1\). Multiplying the incident and scattered fields for both obstacles by \(e^{-ikd\cdot c}\) preserves equality of their far fields for any choice of center. Its [punctured continuation](sphere-all-frequency.md#an-all-frequency-spherical-continuation-obstruction) is real analytic away from \(c\). For each unit \(e\perp d\), the calculation below certifies
\[
  \operatorname{Re}U(c+ae x)<0
  \qquad (5\le b\le20,\ 0<x<1).
\]
Combined with the [noncrossing sphere-wall certificate](crossing-ball.md) and the [outward equatorial](sphere-inner.md) and [upstream](sphere-upstream-extension.md) escape rays, this proves that a bounded connected smooth comparison with connected exterior and the same full complex far field is the reference ball for \(0<ka\le20\). No rotation, mirror or convexity hypothesis is imposed on the comparison.

## Equatorial expansion and the omitted-mode sign

Write \(h_\ell=h_\ell^{(1)}\), \(x=r/a\), \(t=bx\), and set
\[
 w_\ell=(2\ell+1)|P_\ell(0)|j_\ell(b),\qquad
 T_\ell(x)=\frac{h_\ell(bx)}{h_\ell(b)},\qquad
 F(x)=\sum_{\ell\ {\rm even}} w_\ell\,\operatorname{Re}T_\ell(x).
\]
On the equator \(i^\ell P_\ell(0)=|P_\ell(0)|\) for even \(\ell\), and all odd terms vanish. Thus \(\operatorname{Re}U(c+ae x)=1-F(x)\) and \(F(1)=\sum_{\ell\ {\rm even}}w_\ell=1\). The even weights retain the sign of \(j_\ell(b)\). [Physical partial wave expansion](sphere-inner.md#exact-outgoing-expansion) · [DLMF plane-wave series](https://dlmf.nist.gov/10.60.E7)

Put \(q_\ell(t)=t h_\ell(t)\) and \(\mathcal F_\ell(t)=|q_\ell(t)|^2\). The positive inverse-power coefficients of \(\mathcal F_\ell\) show that it is nonincreasing for \(t>0\). Set \(Y_\ell(x)=x\operatorname{Re}T_\ell(x)=\operatorname{Re}(q_\ell(bx)/q_\ell(b))\). The real Riccati equation and its initial data are
\[
 Y_\ell''=\left(\frac{\ell(\ell+1)}{x^2}-b^2\right)Y_\ell,\qquad
 Y_\ell(1)=1,\qquad
 Y_\ell'(1)=\frac{b\mathcal F_\ell'(b)}{2\mathcal F_\ell(b)}\le0 .
\]
If \(\ell(\ell+1)\ge b^2\), run the equation backwards from \(x=1\). While \(Y_\ell>0\), the second derivative is nonnegative, so \(Y_\ell'(x)\le Y_\ell'(1)\le0\) and \(Y_\ell(x)\ge1\). These inequalities prevent a first zero at any \(x>0\). In particular
\[
 -(\operatorname{Re}T_\ell)'(x)
   =\frac{Y_\ell(x)-xY_\ell'(x)}{x^2}\ge x^{-2}>0.
\]
For \(\ell\ge1\) with \(\ell(\ell+1)\ge b^2\), the outward regular solution also has \(j_\ell(b)>0\). The regular solution \(t\,j_\ell(t)\) starts positive with positive derivative and is convex as long as it is positive below \(b\). It cannot reach a first zero in that interval. Thus every omitted even mode satisfying the barrier contributes a nonnegative difference \(w_\ell(\operatorname{Re}T_\ell(x)-1)\) for \(x\le1\), and a strictly positive difference for \(x<1\). [DLMF spherical Bessel equation](https://dlmf.nist.gov/10.47.E1) · [DLMF behavior at zero](https://dlmf.nist.gov/10.52.E1) · [DLMF positive Hankel square polynomial](https://dlmf.nist.gov/10.49.iv)

The backward ODE comparison and the derivative estimate for \(Y_\ell/x\) are proved in [InwardRadialODE.lean](../InverseScattering/InwardRadialODE.lean). The [inward-ray lemmas](../InverseScattering/InwardRay.lean) connect a strict inner comparison to a zero of a radial profile. The Bessel identities, arbitrary-location argument and Arb certificate below are mathematical and computational inputs.

On each compact interval \(x\in[\epsilon,1]\) the continued series converges absolutely and uniformly. Indeed the same positive coefficients give \(\mathcal F_\ell(bx)\le x^{-2\ell}\mathcal F_\ell(b)\), hence \(|T_\ell(x)|\le x^{-\ell-1}\), and \(j_\ell(b)\) has factorial decay in \(\ell\) for bounded \(b\). This argument also applies to the angular series on compact spatial annuli, giving the Helmholtz equation in distributions and then analyticity. The proof of the inward sign sums the nonnegative omitted differences at fixed \(x>0\), so the bound needs no differentiation of the infinite tail. [Bessel power series](https://dlmf.nist.gov/10.53.E1) · [Analytic continuation for the ball](sphere-all-frequency.md#an-all-frequency-spherical-continuation-obstruction)

## Finite derivative and the two endpoints

For a highest retained even degree \(N\), let \(F_N=\sum_{\ell\le N,\ \ell\ {\rm even}}w_\ell\operatorname{Re}T_\ell\). The Hankel polynomial and the retained coefficient sum are
\[
 D_\ell(t)=\sum_{p=0}^{\ell}d_{\ell p}(i/t)^p,\qquad
 d_{\ell p}=\frac{(\ell+p)!}{p!(\ell-p)!2^p},\qquad
 c_p=\sum_{\substack{p\le\ell\le N\\ \ell\ {\rm even}}}
          w_\ell\,\frac{d_{\ell p}(i/b)^p}{D_\ell(b)} .
\]
The exact identity \(h_\ell(t)=(-i)^{\ell+1}e^{it}D_\ell(t)/t\) gives
\[
 F_N(x)=\operatorname{Re}\left(e^{ib(x-1)}\sum_{p=0}^N c_p x^{-p-1}\right).
\]
Differentiation for \(x>0\) yields the quantity checked by the program
\[
 Q_N(b,x)=x^{N+2}(-F_N'(x))
 =\operatorname{Re}\left[
  e^{ib(x-1)}
  \sum_{p=0}^N c_p\left((p+1)x^{N-p}-ibx^{N+1-p}\right)\right].
\]
The right side defines a continuous function on the closed radial interval. Its value at \(x=0\) is \((N+1)\operatorname{Re}(e^{-ib}c_N)\), a limit of the scaled finite derivative. The physical continued field need not have a value at the center. At \(x=1\) the expression is \(-F_N'(1)\). [DLMF outgoing Hankel formula](https://dlmf.nist.gov/10.49.E6)

If \(Q_N>0\) on a closed frequency panel times \([0,1]\), it has some positive minimum \(\delta\) there. Integration over \(x\le s\le1\) and addition of the omitted nonnegative differences give
\[
 F(x)-1\ge F_N(x)-F_N(1)
       \ge \frac{\delta}{N+1}\left(x^{-N-1}-1\right)>0
       \qquad(0<x<1).
\]
This proves the inward sign. It also implies \(\partial_r\operatorname{Re}U(c+ae)\ge\delta/a>0\) by taking the inward difference quotient and using analyticity at the wall. The margin used in this argument can be the uniform positive lower bound supplied by the interval checker.

## Bernstein certification and frequency interpolation

Use integer frequency panels \([A,B]\), with \(A=5,\ldots,19\), \(B=A+1\), and \(N=2\lfloor B/2\rfloor\). The first omitted even degree is \(N+2\). The inequality \((N+2)(N+3)\ge B^2\) gives the omitted-mode sign across every panel.

For a retained degree \(\ell\ge1\) and \(j=\ell,\ell-1\), let
\[
 S_j(b,x)=x^{j+1}\frac{h_j(bx)}{h_\ell(b)} .
\]
For \(0<x\le1\), \(|S_j|^2=x^{2j}\mathcal F_j(bx)/\mathcal F_\ell(b)\le1\). The first inequality uses positive coefficients in \(\mathcal F_j\) to compare \(bx\) with \(b\). The comparison \(\mathcal F_j(b)\le\mathcal F_\ell(b)\) follows from their explicit coefficients \((2p)!(j+p)!/(4^p(p!)^2(j-p)!)\), which increase with degree for fixed \(p\), and from the extra nonnegative terms in the larger degree.

Define
\[
 H_\ell=1+\frac{\ell+1}{A},\qquad D=2H_\ell,\qquad
 E=2\left(1+\frac2A+\frac{(\ell+1)(\ell+2)}{A^2}\right)+4H_\ell^2 .
\]
Only in this section primes on \(S_j,G_\ell\) denote frequency derivatives. The log modulus derivative of \(h_j\) is bounded in magnitude by \((j+1)/t\) from the inverse-power square polynomial, and its phase derivative is \(1/\mathcal F_j(t)\le1\) by the Wronskian. Hence \(|h_j'/h_j|(t)\le 1+(j+1)/t\), where these primes on \(h_j\) refer to its argument. The two first derivatives of the quotient satisfy \(|S_j'|\le D\), \(|S_j''|\le E\). Indeed the numerator and denominator logarithmic derivatives in \(b\) have moduli at most \(H_\ell\). The spherical Bessel equation gives
\[
 \left|x^2\frac{h_j''(bx)}{h_j(bx)}\right|
 \le x^2+\frac{2x}{b}+\frac{(j+1)(j+2)}{b^2},
\]
and the denominator bound is the same with \(j=\ell,\ x=1\). In the second quotient derivative, the quadratic terms in the first logarithmic derivatives have combined bound \(4H_\ell^2\). All the scaled quotients extend at \(x=0\) by the explicit Hankel polynomial. [DLMF spherical Bessel equation](https://dlmf.nist.gov/10.47.E1) · [DLMF Wronskian](https://dlmf.nist.gov/10.50.E1)

Let \(G_\ell=-x^{N+2}\partial_x T_\ell\), the unweighted complex contribution. The recurrence \(h_\ell'=h_{\ell-1}-(\ell+1)h_\ell/t\) gives
\[
 G_\ell=(\ell+1)x^{N-\ell}S_\ell
             -b x^{N+2-\ell}S_{\ell-1}.
\]
Putting \(a_\ell=\ell+1+B\), the product rule gives
\[
 |G_\ell|\le a_\ell,\qquad |G_\ell'|\le a_\ell D+1,\qquad
 |G_\ell''|\le a_\ell E+2D.
\]
At \(\ell=0\), \(G_0=x^N(1-ibx)e^{ib(x-1)}\). Its first two frequency derivatives satisfy the same bounds, using \(|x-1|\le1\). Write \(\omega_\ell=(2\ell+1)|P_\ell(0)|\). Differentiating the Legendre integral for \(j_\ell\) gives \(|j_\ell|\le1\), \(|j_\ell'|\le1/2\), and \(|j_\ell''|\le1/3\). Thus a panel-wide bound for the second frequency derivative is
\[
 M_{bb}=\sum_{\substack{\ell\le N\\\ell\ {\rm even}}}
     \omega_\ell\left(a_\ell/3+a_\ell D+1+a_\ell E+2D\right).
\]
The \(D,E\) in each summand use its own \(\ell\). This bounds \(|\partial_b^2Q_N|\) uniformly in \(x\). [DLMF derivative recurrence](https://dlmf.nist.gov/10.51.E2) · [DLMF Legendre integral](https://dlmf.nist.gov/10.54)

At each exact frequency node replace the phase in \(Q_N\) by
\[
 e^{-ib}\sum_{m=0}^{85}\frac{(ibx)^m}{m!}.
\]
The integral remainder for \(e^{iy}\) at real \(y=bx\) gives uniform error at most \(B^{86}/86!\). The modulus of the exact unphased finite polynomial is bounded by \(\sum_\ell\omega_\ell a_\ell\), since multiplication by the original phase has unit modulus and \(|j_\ell|\le1\). Thus the phase replacement incurs scalar error bounded by
\[
 E_{\rm ph}=\frac{B^{86}}{86!}\sum_{\substack{\ell\le N\\\ell\ {\rm even}}}
                 \omega_\ell a_\ell.
\]

After taking the real part of the product with the phase polynomial, write it as \(\sum_{k=0}^M a_k x^k\). Its Bernstein coefficients on \([0,1]\) are
\[
 \beta_i=\sum_{k=0}^{i}a_k\frac{\binom{i}{k}}{\binom{M}{k}}
   =\frac{i!}{M!}[X^i]\left(\sum_{k=0}^{M}a_k(M-k)!X^k\right)
                         \left(\sum_{k=0}^{M}\frac{X^k}{k!}\right).
\]
The Bernstein basis is nonnegative and sums to one, so a lower bound on the minimum coefficient bounds the entire radial interval. The convolution computes all these coefficients in outward-rounded real ball arithmetic after evaluating the special functions and the phase product in complex balls.

The exact frequency nodes are spaced by \(h=1/1024\). At each fixed \(x\), the error of linear interpolation of \(Q_N\) between consecutive nodes is at most \(h^2 M_{bb}/8\). The bound follows from the second derivative remainder for linear interpolation and \((b-b_0)(b_1-b)\le h^2/4\). Hence a valid panel lower bound is the smallest lower endpoint of the node Bernstein minima minus \(E_{\rm ph}+h^2M_{bb}/8\). The [checker](../experiments/certify_sphere_interior.py) enforces that this bound exceed \(1/1000\) on each panel. [Johansson, rigorous Arb arithmetic](https://fredrikj.net/math/arbpaper.pdf)

The checker completed all fifteen panels, covering 15,360 frequency cells and the full radial interval \([0,1]\) in every cell. The smallest reported panel lower bound was \(0.0038075376\ldots\) on \([18,19]\), above the enforced \(1/1000\). In the integrated inward estimate one may therefore take \(\delta=1/1000\) on every panel.

Run from the repository root with \(\texttt{python-flint==0.6.0}\), the same dependency as the [upstream checker](sphere-upstream-certificate.md#interval-verification).

~~~sh
python3 experiments/certify_sphere_interior.py
~~~

## Exclusion of arbitrary comparison locations through \(ka=20\)

For \(5\le b\le20\), equal full far fields identify the comparison total field with the reference continuation in the connected comparison exterior with \(c\) removed. Removing a point from a connected open subset of \(\mathbb R^3\) preserves connectedness. Taking boundary limits gives \(U=0\) on the comparison boundary away from \(c\). [Punctured exterior equality](ball-reference.md#continuing-through-the-reference-sphere)

Fix an equatorial direction \(e\). By the inward sign, the connected segment \(c+re\), \(0<r<a\), avoids the comparison boundary. It lies entirely in the comparison domain or entirely in its exterior. In the exterior case, the physical comparison total field would have real part tending to \(-\infty\) along the segment as \(r\downarrow0\), by the integrated lower bound for \(F-1\). The segment makes \(c\) a point of the closed comparison exterior, where the physical total field is continuous. This contradiction puts the segment in the comparison domain, so its spherical endpoint belongs to the closure of that domain.

The [complex normal-trace certificate](crossing-ball.md) gives \(\partial_r U\ne0\) at every point of the reference sphere for \(b\le20\). Near a sphere point \(U=0\) only on the sphere, by factoring out \(r-a\) and using the nonzero normal derivative. Thus if the comparison boundary meets the sphere, the two boundaries agree in a neighborhood of each intersection. Their intersection is open and closed in both compact connected surfaces, so they coincide, as do the domains. For a bounded connected regular-open smooth comparison with connected exterior, boundary connectedness follows from Jordan–Brouwer separation. Each boundary component bounds an open bounded side disjoint from the connected exterior. That side lies in the closure of the domain and therefore in the domain by regular openness. The connected domain cannot cross the component, so the side is the whole domain.

If the comparison boundary misses the sphere, the spherical endpoint of the segment is an interior point of the comparison. The entire connected sphere then lies in the comparison, since it avoids the comparison boundary. For \(5\le b<6\) the outward equatorial ray from a sphere point is zero-free. The upstream ray is zero-free for \(6\le b\le12\) by the first upstream certificate and for \(12\le b\le20\) by its extension. The appropriate ray must exit the bounded comparison and meet its boundary away from \(c\), a contradiction. For \(0<b<5<a_{2,1}\), the clipped-mode variational bound forces the comparison to contain the reference ball. If the boundaries meet, the same wall-trace argument gives equality. Otherwise the outward equatorial ray excludes strict enclosure. The argument for \(5\le b\le20\) applies directly on the punctured exterior, including when \(c\) is initially allowed to be a boundary point. [Outward equatorial ray](sphere-inner.md) · [First upstream certificate](sphere-upstream-certificate.md) · [Upstream extension](sphere-upstream-extension.md) · [Unrestricted comparison at lower frequencies](ball-reference.md)
