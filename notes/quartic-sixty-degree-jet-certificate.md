# Exact local coefficients at the sixty-degree reflected quartic

Take the quartic branches defined by \(F_\pm(\rho,z)=(\rho^2+z^2-1)^2\mp2z=\epsilon\). At the outer equatorial rim put \(R^2=1+\sqrt\epsilon\) and \(s=R^2-1\). The parameter under consideration is \(4s^2R^2=1/3\). Write \(m=2sR=1/\sqrt3\). In the meridional plane the tangents slope at angles \(\pm\pi/6\), so their wedge opens at \(\pi/3\).

Work in the rational quotient ring with variable \(R\) and modulus \(12(R^3-R)^2-1\), choosing its unique real root \(R>1\). The reciprocal polynomial \(X^6-12X^4+24X^2-12\) is Eisenstein at \(3\). Therefore the modulus is irreducible and \(1,R^2,R^4\) are linearly independent over \(\mathbb Q\).

## Conformal chart and angular defect

Use \(x+iz=\psi(\zeta)=\zeta+\sum_{j=2}^6 a_j\zeta^j\), with real coefficients, \(x=\rho-R\), and test the upper branch along \(\zeta=t(1+im)\). The linear residual is \(2m x-2z\). When the previous coefficients are fixed, at order \(j\) the boundary residual depends linearly on \(a_j\) with slope \(2m\Re(1+im)^j-2\Im(1+im)^j\). It is nonzero for \(2\le j\le6\), since it is proportional to \(\sin((1-j)\pi/6)\). Recursively setting the orders through six to zero gives
\[
\begin{aligned}
 a_2&=15R^5-21R^3+6R,&
 a_3&=21R^4-\tfrac{39}{2}R^2+3,\\
 a_4&=\tfrac{225}{8}R^5-\tfrac{555}{32}R^3+\tfrac{75}{32}R,&
 a_5&=\tfrac{711}{16}R^4-\tfrac{1473}{64}R^2-\tfrac38,\\
 a_6&=\tfrac{1503}{64}R^5+\tfrac{2223}{64}R^3-\tfrac{969}{32}R .
\end{aligned}
\]
The coefficient of \(t^7\) in \(F_+(R+\Re\psi,\Im\psi)-\epsilon\) is \(F_7=1560R^5-1323R^3+177R\). The slope for a new \(a_7\) vanishes, so this coefficient is independent of \(a_7\). For \(\zeta=\ell e^{i\varphi}\) with \(\ell=|\zeta|\), the leading angular derivative of the residual equals \(-2\sqrt{1+m^2}\,\ell\) at \(\varphi=\pi/6\). Thus the upper branch in this chart is \(\varphi=\pi/6+\beta\ell^6+O(\ell^7)\), with
\[
 \beta=\frac{F_7}{2(1+m^2)^4}=\frac{81 F_7}{512}>0 .
\]
Here \(F_7/R=1560R^4-1323R^2+177>0\) since \(R^2>1\). The lower branch is its reflection.

## Transformed potential

For \(\kappa=k^2\) the meridional potential is \(Q=|\psi'|^2[\kappa+1/(4(R+\Re\psi)^2)]\). Let \(U,V,B,D,E\) denote its coefficients of \(1,\ell\cos\varphi,\ell^2\cos(2\varphi),\ell^4\cos(2\varphi),\ell^4\cos(4\varphi)\), respectively. Coefficients are obtained by expanding in \(\zeta,\bar\zeta\) and doubling the coefficients of the nonconstant angular harmonics. The following are the rows needed for the resonance calculation.

| Coefficient | Multiplier of \(\kappa\) | Constant part |
|---|---:|---:|
| \(U\) | \(1\) | \(3R^4-6R^2+3\) |
| \(V\) | \(60R^5-84R^3+24R\) | \(9R^3-9R\) |
| \(B\) | \(126R^4-117R^2+18\) | \(27R^2/2-27/4\) |
| \(D\) | \(4905R^4/2-15195R^2/8+705/4\) | \(189R^4-837R^2/8-549/32\) |
| \(E\) | \(3555R^4/8-7365R^2/32-15/4\) | \(-945R^4/16+2565R^2/32-3195/128\) |

## Two distinct integer degrees are impossible

The order-\(n+6\) meridional recurrence gives
\[
 \frac{2\beta}{\sqrt3}
 =\frac{D}{32(n+2)(n+4)}+\frac{E}{10(n+1)(n+5)}
   -\frac{8UB+V^2}{256(n+1)(n+2)(n+4)(n+5)} .
\]
See the [recurrence and physical application](sixty-degree-meridian-resonance.md). Write \(\lambda=2m\beta\ne0\), \(J=(8UB+V^2)/256\), and \(X=(n+3)^2\). Then \(X\) must solve
\[
 \lambda(X-1)(X-4)=\frac{D}{32}(X-4)+\frac{E}{10}(X-1)-J .
\]
If two distinct positive integers \(n\) occurred for the same \(\kappa\), their transformed values would be the two roots, with rational sum \(S\ge6\) and rational product \(P\). Write \(D/32+E/10=h_0+h_1\kappa\), where \(h_1\ne0\). Vieta's formulas give
\[
 \kappa=\frac{\lambda(S-5)-h_0}{h_1},\qquad
 P=4+\frac{D/8+E/10+J}{\lambda}.
\]
Substituting the first expression into the second yields a polynomial in \(S\) with coefficients in \(\mathbb Q(R^2)\). Its \(R^4\) row in the basis \(1,R^2,R^4\) is
\[
 \frac{91041828659616}{1206836820556249}S^2
 +\frac{8234840724396560}{1206836820556249}S
 -\frac{95435067741949887861168}{2811527915234814939083}.
\]
The respective coefficients are greater than \(0,6,-35\), so this row is positive at every \(S\ge6\). Rationality of \(P\) and independence of the basis force it to be zero, a contradiction.

The [exact checker](../experiments/certify_quartic_sixty_degree_jet.py) computes the chart coefficients by successive straightening, verifies the free seventh coefficient has no effect, expands every potential row through order four and checks the stated product row by rational arithmetic. It uses python-flint, with no floating point dependence in the assertions.

[Verified exact run](../experiments/devcloud/20261201T191914Z-5ff46d20/run.log) · [Lean scalar implications](../InverseScattering/SixtyDegreeResonance.lean) · [Lean axiom audit](../experiments/devcloud/20261201T192024Z-26cb7629/lean-target-axioms.log)
