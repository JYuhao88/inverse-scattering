# Negative-energy Taylor certification of a spherical cavity channel

Consider the same strict pair as in the [impedance cavity example](impedance-cavity-spherical-channel.md): the measured obstacle is the ball of radius \(a=1\), the trial obstacle has radius \(b=1+\pi\), and the truncating sphere is at \(R=5\). The unit-wavenumber Robin condition is \((\partial_r-i)y=0\) at \(R\). In the degree-eight Legendre channel a finite negative-energy Taylor solve certifies that the correction at \(r=19/4\) has modulus \(>0.01177698\). The degree-zero channel for this pair remains blind.

## An actual repeated negative-energy equation

Write \(U_{a,8}(b)\) for the degree-eight coefficient of the measured total field evaluated at the trial inner cavity wall. On that wall the trial total must vanish, so the cavity discrepancy has datum \(-U_{a,8}(b)\). Set \(V(x)=72/x^2\) on \([b,R]\) and \(\beta=R^{-1}+i\). For a complex energy parameter \(\lambda\), let \(\varphi_\lambda\) solve
\[
 -\varphi_\lambda''+V\varphi_\lambda=\lambda\varphi_\lambda,
 \qquad \varphi_\lambda(b)=1,\qquad
 \varphi_\lambda'(R)=\beta\varphi_\lambda(R).
\]
The Robin condition here is held **fixed** as \(\lambda\) varies. It is the reduced radial condition obtained by multiplying the original spherical field by \(x\). At the physical energy \(\lambda=1\), the discrepancy coefficient at radius \(x\) is \(-bU_{a,8}(b)\varphi_1(x)/x\), and it equals the computed correction on the observation collar where the cutoff is one.

Write \(s=\lambda+1\) and \(\varphi_{-1+s}=\sum_{j\ge0}w_j s^j\). The zeroth term solves the normalized boundary problem at energy \(-1\). For \(j\ge1\), comparison of Taylor coefficients gives
\[
  (-\partial_x^2+V+1)w_j=w_{j-1},\qquad
  w_j(b)=0,\quad w_j'(R)=\beta w_j(R).
\]
Thus the degree-20 polynomial in the calculation below equals 20 iterations of the same negative-energy inverse applied after the seed solve. The implementation extracts its coefficients in closed form from negative-energy Hankel jets. It does not evaluate the cavity solve directly at \(\lambda=1\).

## A certified complex-energy disk

In the disk \(|s|\le7/2\), \(\Re\lambda\le5/2\) and \(|\lambda|\le9/2\). Set \(L=R-b<1\). For tests \(v\) with \(v(b)=0\), the radial form satisfies
\[
 \begin{split}
 \Re a_\lambda(v,v)
  &=\int_b^R (|v'|^2+(V-\Re\lambda)|v|^2)\,dx-R^{-1}|v(R)|^2\\
  &\ge \frac bR\|v'\|_2^2+
              \left(\frac{72}{25}-\frac52\right)\|v\|_2^2 .
 \end{split}
\]
Here \(|v(R)|^2\le L\|v'\|_2^2\). This proves unique solvability and holomorphic dependence on an open neighborhood of the closed disk, by the coercive form plus local inverse differentiation. For the constant lift \(1\), the difference \(v=\varphi_\lambda-1\) satisfies \(a_\lambda(v,v)=-a_\lambda(1,v)\). The estimate \(\sup|v|\le\sqrt{L}\|v'\|_2\) gives
\[
  |a_\lambda(1,v)|
    \le \big[(72/b^2+9/2)L^{3/2}+|\beta|\sqrt L\big]\|v'\|_2
    < 11\|v'\|_2.
\]
Since \(b/R>4/5\), this yields \(\sup|\varphi_\lambda|<16\) uniformly on that disk and over the whole interval in \(x\). Point evaluation is continuous on this one-dimensional \(H^1\) form domain. Cauchy's coefficient bound therefore gives
\[
  \sup_x\left|\varphi_1(x)-\sum_{j=0}^{20}2^j w_j(x)\right|
   \le 16\frac{(4/7)^{21}}{1-4/7}<0.000294.
\]

## Reproducible Arb calculation

The finite Hankel expressions
\[
 W_\pm(x)=e^{\pm i\zeta x}\sum_{j=0}^8
       \frac{(8+j)!}{2^j j!(8-j)!}
       \left(\frac{\pm i}{\zeta x}\right)^j
\]
give two reduced radial solutions with \(\zeta^2=\lambda\). Near \(s=0\) use \(\zeta=i\sqrt{1-s}\). Form the Robin combination
\(F(x)=W_+(x)(\partial_x-\beta)W_-(R)-W_-(x)(\partial_x-\beta)W_+(R)\), where each operator is applied before taking its value at \(R\). The formal power series of \(F(x)/F(b)\) computes precisely the Taylor coefficients at \(-1\). The branch for \(\zeta\) is needed only there. The analytic disk bound follows from the operator equation, including across \(\lambda=0\). The physical wall datum is computed separately by the measured ball's usual incident and outgoing Legendre expansion. [Finite spherical Hankel expansion](https://dlmf.nist.gov/10.49.E6) · [Physical spherical-wave normalization](cylinder-side-mie.md#physical-amplitude-and-integral)

```python
from math import factorial
from flint import acb, acb_series, arb, fmpq, ctx

ctx.prec = 192
ell, N = 8, 20
ctx.cap = N + 1

a, R, r = arb(1), arb(5), arb(fmpq(19, 4))
b = a + arb.pi()
i = acb(0, 1)
robin = 1/R + i
zeta = i * acb_series([1, -1], prec=N+1).sqrt()
coefficients = [
    fmpq(factorial(ell+j), 2**j * factorial(j) * factorial(ell-j))
    for j in range(ell+1)
]

def wave(sign, x):
    t = sign*i/(zeta*x)
    terms = [acb(c)*t**j for j,c in enumerate(coefficients)]
    exp = (sign*i*zeta*x).exp()
    value = exp * sum(terms)
    robin_value = exp * (
        (sign*i*zeta-robin)*sum(terms) - sum(j*term for j,term in enumerate(terms))/x
    )
    return value, robin_value

rp = wave(1, R)[1]
rm = wave(-1, R)[1]
def fundamental(x):
    return wave(1, x)[0] * rm - wave(-1, x)[0] * rp

denom = fundamental(b)
assert abs(denom[0]) > 0
phi = fundamental(r)/denom
evaluation = sum(phi[j]*2**j for j in range(N+1))
ratio = fmpq(4, 7)
error = arb(16 * ratio**(N+1)/(1-ratio))
assert error < arb(fmpq(3, 10000))
assert abs(evaluation) > error
order = arb(ell) + arb(1)/2
def bessel(x):
    scale = (arb.pi()/(2*x)).sqrt()
    j = scale * x.bessel_j(order)
    return j, acb(j, scale*x.bessel_y(order))
ja, ha = bessel(a)
jb, hb = bessel(b)
wall = (2*ell+1)*i**ell*(jb-ja*hb/ha)
y_poly = -b/r*wall*evaluation
y_error = b/r*abs(wall)*error
lower = (abs(y_poly)-y_error).lower()
assert lower > arb(fmpq(1177698, 10**8))
print("coercive norm tail", error)
print("phi polynomial", evaluation)
print("wall coefficient", wall)
print("collar coefficient", y_poly, "error", y_error, "modulus lower", lower)
```

The truncated collar coefficient is approximately \(-0.0111279053985-0.00387679353465i\). The tail in the physical coefficient is below \(6.899\times10^{-6}\), giving the stated strict lower bound. The nonvanishing uses a single high channel and an exact-energy error estimate from the negative-energy series. It certifies this fixed pair without discretizing the full cavity or assuming that a resonant shell Dirichlet inverse exists.

## A hand-checkable analytic lower bound

The same physical channel has \(|Y_8(19/4)|>1/1000\) by elementary comparisons. For positive \(x\le b<9/2\), the spherical \(j_8\) series is alternating with decreasing term sizes: its term ratio in absolute value from index \(s-1\) to \(s\) is \(x^2/[2s(17+2s)]\), strictly less than one. Hence
\[
 j_8(b)\ge \frac{b^8}{17!!}(1-b^2/38),\qquad
                 |j_8(1)|\le 1/17!!.
\]
Also \(|h_8^{(1)}(b)/h_8^{(1)}(1)|\le1\), since \(x^2|h_8^{(1)}(x)|^2\) is a polynomial with positive coefficients in \(x^{-2}\), hence nonincreasing for positive \(x\). The wall coefficient is \(17[j_8(b)-j_8(1)h_8^{(1)}(b)/h_8^{(1)}(1)]\). With \(4<b<9/2\), this gives
\[
 |U_{a,8}(b)|
   > \frac{17}{34459425}\left(4^8\frac{71}{152}-1\right)
   > \frac7{500}.
\]
The radius bounds use \(3<\pi<7/2\), for instance from the inscribed and circumscribed regular hexagons of the unit circle. [Spherical Bessel series](https://dlmf.nist.gov/10.53.E1) · [Positive Hankel sum of squares](https://dlmf.nist.gov/10.49.iv)

For the normalization at the outer Robin wall, let \(\psi(5)=1\), \(\psi'(5)=\beta=1/5+i\) in the reduced radial equation at energy one. In reverse coordinate \(t=5-x\), write \(\psi(5-t)=p(t)-\beta q(t)\), where \((p(0),p'(0))=(1,0)\), \((q(0),q'(0))=(0,1)\), and both solve \(w''=(72/(5-t)^2-1)w\). On \(0\le t\le5-b<1\), the coefficient is between zero and four. Integrating twice gives a nonnegative Volterra kernel. Iterating from the respective nonnegative seeds \(1,t\), each iterate is bounded above by the corresponding iterate for the constant coefficient four. The iteration converges by the factorial bounds for successive double integrations, giving
\[
        1\le p(t)\le\cosh(2t),\qquad
        t\le q(t)\le\tfrac12\sinh(2t).
\]
In particular \(\psi(b)\ne0\), since \(q(5-b)>0\) and \(\operatorname{Im}\beta=1\). We have \(e<11/4\) by summing its series through degree three and bounding the remaining sum by \((1/24)/(1-1/5)\). Thus \(e^2<8\), \(|\beta|<11/10\), and \(|\psi(b)|<(8+1)/2+(11/10)\cdot2<7\). At \(t=1/4\), \(e^{1/2}<5/3\) implies \(\tfrac12\sinh(1/2)<4/15\), so \(|\psi(19/4)|>1-(11/10)(4/15)>13/20\). Finally \(\varphi_1(x)=\psi(x)/\psi(b)\), and
\[
 |Y_8(19/4)|
   =\frac{b}{19/4}|U_{a,8}(b)|\frac{|\psi(19/4)|}{|\psi(b)|}
   >\frac{16}{19}\frac7{500}\frac{13}{20}\frac17
   >\frac1{1000}.
\]
This corroborates nonvanishing of the physical correction independently of the tighter Taylor certificate.
