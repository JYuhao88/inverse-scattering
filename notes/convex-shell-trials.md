# Four exact even trials outside a coaxial cylinder

Let \(B_b\) be the three-dimensional ball centered at the origin, let \(\rho=(x_1^2+x_2^2)^{1/2}\), and write \(V_{b,c}\) for the real axisymmetric subspace of \(H^1_0(B_b\cap\{\rho>c\})\) even in \(z=x_3\). There is a four-dimensional subspace of \(V_{b,c}\) on which the Dirichlet Rayleigh quotient is strictly below \(81\) for \(b=97/100\), \(c=1/50\), and strictly below \(413/5\) for \(b=97/100\), \(c=3/100\). Both ceilings lie below the squared second positive zero \(\alpha^2\) of \(j_2\). The certificates use exact rational arithmetic. [Standalone checker](../experiments/certify_convex_shell_trials.py)

## A shifted half-ellipse contained in the clipped ball

Put \(L=b-c\), \(Z^2=bL\), and introduce \(t=(\rho-c)/L\), \(v=z/Z\). Use the unit half-disk \(D_+=\{t>0,\ t^2+v^2<1\}\). Its image is contained in the clipped ball because for \(0\le t\le1\)
\[
 b^2-(c+Lt)^2-bL(1-t^2)=cL(1-t)^2\ge0 .
\]
The trial basis is
\[
  u_{ij}=t^{i+1}v^j(1-t^2-v^2),\qquad i,j\ge0,\quad
  j\ \mathrm{even},\quad i+j\le8 .
\]
There are 25 such functions. They vanish on both straight and circular boundaries of the half-disk. After taking the axisymmetric lift and extending by zero, they belong to \(V_{b,c}\). They are linearly independent since the common factor is nonzero in the half-disk and the distinct monomials are independent there. In the cylindrical axial integral, after canceling the common factor \(2\pi L^2 Z\), the mass and energy forms become
\[
 M(u,w)=\int_{D_+}(t+c/L)\,uw\,dt\,dv,\qquad
 K(u,w)=\int_{D_+}(t+c/L)\bigl(L^{-2}u_t w_t+(bL)^{-1}u_v w_v\bigr)\,dt\,dv .
\]

## Rational verification

Odd \(v\)-moments vanish. The remaining moments are
\[
 \int_{D_+}t^m v^{2j}\,dt\,dv
    =\frac{2}{2j+1}\sum_{a=0}^j(-1)^a\binom ja J_{m+2a},
 \qquad
 J_n=\int_0^1 t^n\sqrt{1-t^2}\,dt.
\]
Here \(J_0=\pi/4\), \(J_1=1/3\), and for \(n\ge2\),
\(J_n=(n-1)J_{n-2}/(n+2)\), by integrating the derivative of \(t^{n-1}(1-t^2)^{3/2}\). Thus every entry of \(Q=\Lambda M-K\) is rational affine in \(\pi\).

The verifier encloses \(\pi=16\arctan(1/5)-4\arctan(1/239)\) by exact alternating-series bounds. At the rational midpoint of the enclosing interval, let \(\epsilon\) be the largest entrywise error bound for \(Q\). A quadratic form in 25 variables with entries bounded in modulus by \(\epsilon\) is bounded in absolute value by \(25\epsilon\|a\|_2^2\). Hence subtracting \(25\epsilon I\) at the midpoint yields a rational matrix bounded above by the physical \(Q\). Exact symmetric elimination by congruence gives the following diagonal signs.

| Cylinder radius \(c\) | Ceiling \(\Lambda\) | Rational pivot signs |
| --- | --- | --- |
| \(1/50\) | \(81\) | `++---+------------+------` |
| \(3/100\) | \(413/5\) | `++---+--------------+----` |

Each form is positive on a four-dimensional coefficient subspace, by Sylvester inertia. There the physical form is also positive, which gives the claimed strict Rayleigh bound. The verifier uses no numerical eigenvalue test.

To compare these ceilings with \(\alpha^2\), set \(F(x)=x^3j_2(x)=(3-x^2)\sin x-3x\cos x\). Since \(F'=x(\sin x-x\cos x)\), \(F>0\) until the first root in \((3\pi/2,2\pi)\), and \(F<0\) from that root until the second root in \((5\pi/2,3\pi)\). For the intervals where the sine and cosine have the same sign, the sign of \(F\) follows directly for \(x>\pi\). On \((0,\pi)\), \(\sin x-x\cos x\) is positive since its derivative is \(x\sin x>0\). On the two root intervals the derivative has fixed strict sign, and endpoint signs alternate. At \(x=909/100\), put \(\delta=3\pi-x\in(0,\pi/2)\). The rational series enclosure verifies \(\delta+\delta^3/3>3x/(x^2-3)\). Since \(\tan\delta\ge\delta+\delta^3/3\), this implies \(F(x)<0\) on the second root interval. Thus \(\alpha>909/100\) and \(\alpha^2>413/5\).
