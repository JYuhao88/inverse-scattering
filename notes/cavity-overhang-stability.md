# An explicit cavity estimate with a small overhang

Let \(G=B_R(0)\setminus\overline D\) in three dimensions, with \(D\) smooth and strictly inside the sphere and \(G\) connected. Use the outward solid normal \(\nu_i\) on the inner wall \(\Gamma_i=\partial D\). Solve
\[
 (-\Delta-k^2)u=f\quad\text{in }G,\qquad
 u=0\quad\text{on }\Gamma_i,\qquad
 \partial_ru=iku\quad\text{on }\partial B_R,qquad k>0.
\]
Write \(X^2=\|\nabla u\|_2^2+k^2\|u\|_2^2\) and \(\varepsilon=\|(-x\cdot\nu_i)_+\|_\infty\). Take \(a>0\) such that the outward inner normal coordinates are injective in the width-\(a\) collar, its closure is disjoint from the truncating sphere, and \(a\max_{\Gamma_i,j}|\kappa_j|<1\), where \(\kappa_j\) are the signed eigenvalues of \(D\nu_i\). Define
\[
           C=\frac1a+\sup_{\Gamma_i}(|\kappa_1|+|\kappa_2|).
\]
If \(\varepsilon C<1\), then
\[
 \boxed{\qquad
 X\le
 \frac{2\sqrt{(R+\varepsilon)^2+R^2+k^{-2}}}{1-\varepsilon C}
       \|f\|_2 .
 \qquad}
\]
The geometry enters only through the overhang size, collar width and curvature. At \(\varepsilon=0\) this recovers \(2\sqrt{2R^2+k^{-2}}\). The estimate is for volume sources and homogeneous impedance data on the enclosing sphere. [Morawetz–Ludwig multiplier and related wavenumber-explicit estimates, Spence](https://doi.org/10.1137/130932855)

## The two integration identities

The multiplier \(M=x\cdot\nabla+1-ikR\) gives
\[
 X^2+R\|\nabla_{\rm tan}u\|_{L^2(\partial B_R)}^2
             +\int_{\Gamma_i}(x\cdot\nu_i)|\partial_{\nu_i}u|^2
    =2\Re\int_G f\,\overline{M u}.
\]
To track the signs, put \(n\) for the outward normal of \(G\). The quadratic boundary term from twice the real integral of \((\Delta+k^2)u\,\overline{Mu}\) is
\[
 2\Re(\partial_nu\,\overline{Mu})-(x\cdot n)|\nabla u|^2
                           +k^2(x\cdot n)|u|^2.
\]
On \(\partial B_R\), the two imaginary terms in \(Mu\) cancel by the impedance condition, leaving \(-R|\nabla_{\rm tan}u|^2\). On the inner wall \(n=-\nu_i\), and Dirichlet data leave \(-(x\cdot\nu_i)|\partial_{\nu_i}u|^2\). The volume term is \(-X^2\).

For any real Lipschitz vector field \(A\) with \(A=n\) on the inner wall and \(A=0\) at the truncating wall, instead multiply by \(A\cdot\nabla\bar u\). The inner boundary term is now \(+\|\partial_{\nu_i}u\|_2^2\). The volume terms are
\[
 \int_G ((\operatorname{div}A)I-D A-D A^{\mathsf T})
                  \nabla u\cdot\overline{\nabla u}
          -k^2\int_G (\operatorname{div}A)|u|^2.
\]
These follow by differentiating the test once in Green's formula and integrating the transport derivatives of \(|\nabla u|^2\) and \(|u|^2\). Thus, with
\[
 C_A=\max\bigl(\|\operatorname{div}A\|_\infty,
        \|(\operatorname{div}A)I-D A-D A^{\mathsf T}\|_{\infty,\rm op}\bigr),
\]
one obtains
\[
 \|\partial_{\nu_i}u\|_{L^2(\Gamma_i)}^2
       \le 2\|f\|_2\|A\|_\infty\|\nabla u\|_2+C_A X^2 .
\]
Elliptic regularity on the disjoint smooth boundary components gives \(H^2\) for \(f\in L^2\), which suffices for both identities. A piecewise smooth collar field can also be handled by integrating on its two sides, where its value zero at the internal cut removes any extra flux.

## A collar field with explicit constants

On the outward inner collar, write \(x=p+s\nu_i(p)\), \(0\le s<a\), and take \(A(x)=-(1-s/a)\nu_i(p)\), extended by zero. It has \(\|A\|_\infty=1\), and in the normal and two principal directions its derivative has eigenvalues
\[
            \frac1a,\qquad
            -\frac{(1-s/a)\kappa_j(p)}{1+s\kappa_j(p)}
                  \quad (j=1,2).
\]
The latter have absolute value at most \(|\kappa_j(p)|\), since \(0\le1-s/a\le1+s\kappa_j(p)\) under the collar condition. Both \(|\operatorname{div}A|\) and the operator norm of \((\operatorname{div}A)I-D A-D A^{\mathsf T}\) are bounded by the sum of the absolute eigenvalues of \(D A\). Hence \(C_A\le C\).

Insert the collar estimate for the unfavorable wall term of the first identity and discard the outer tangential norm. This gives
\[
 (1-\varepsilon C)X^2
  \le 2\|f\|_2\big((R+\varepsilon)\|\nabla u\|_2+
                         \sqrt{1+k^2R^2}\,\|u\|_2\big).
\]
Use Cauchy–Schwarz against \((\|\nabla u\|_2,k\|u\|_2)\) and divide when \(X>0\).

## The geometry can be genuinely non-star-shaped

For a smooth weakly star-shaped reference with \(x\cdot\nu_i\ge0\), choose a sufficiently short collar and a strictly larger truncating sphere. Both the width and a curvature bound persist in a small \(C^2\) normal-graph neighborhood, while the negative normal support tends uniformly to zero. The displayed threshold therefore applies throughout a possibly smaller neighborhood.

Such a neighborhood can include obstacles with no star center. For example use a centrally symmetric surface of revolution with a meridian parametrized by
\[
             (\rho,z)=(r(t)\sin\theta(t),r(t)\cos\theta(t)),\qquad 0\le t\le\pi.
\]
Choose smooth \(\theta\) increasing from zero to \(\pi\), equal to \(t\) near the endpoints, with \(\theta'(t)\ge0\) and a pair of isolated symmetric zeros strictly between the endpoints. Choose a positive symmetric \(r\), constant near the poles, with \(r'\ne0\) at both marks. Require \(r(\pi-t)=r(t)\) and \(\theta(\pi-t)=\pi-\theta(t)\). The meridian is regular even at the marks and embedded by strict increase of \(\theta\). Its normal support is \(r^2\theta'/\sqrt{(r')^2+r^2(\theta')^2}\). A small symmetric smooth perturbation makes \(\theta'<0\) at the marks while preserving the embedding and the collars. At antipodal wall points \(x,-x\) with normals \(\nu,-\nu\), the support relative to a proposed center \(c\) sums to \((x-c)\cdot\nu+(-x-c)\cdot(-\nu)=2x\cdot\nu<0\). No center has nonnegative support everywhere. The multiplier estimate still applies for sufficiently small perturbations.
