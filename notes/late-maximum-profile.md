# Exact meridian with its largest maximum after an ordinate dip

Set
\[
 D_c(t)=1+(10000t-c)^2,\qquad
 J(t)=1+\frac{1}{10D_{100}(t)}-\frac{4}{5D_{2500}(t)}
          +\frac{6}{5D_{4900}(t)},\qquad
 F(h)=\sqrt{1+h^2}\,J(h^2).
\]
Write \(x=F-h\), \(y=F+h\), \(E=F(0)\). The first local minimum \(a\) of \(x\) occurs before \(h=1/4\), its first local maximum \(c\) follows, and \(y(1/2)<a\). The unique largest maximum \(b\) occurs after \(h=1/2\). In particular \(0<a<E<c<b\), and \(x=b\) has no earlier occurrence, even at a regular point.

## Exact isolation

Write \(J=N/D\), where \(D=D_{100}D_{2500}D_{4900}>0\), and put
\[
 B=ND+2(1+t)(N'D-ND'),\qquad t=h^2.
\]
For \(h>0\) the equation \(x'=0\) is \(\sqrt{t}\,B=\sqrt{1+t}\,D^2\). The certificate isolates every positive real root of \(tB^2-(1+t)D^4\), exactly twelve simple roots of this degree-24 polynomial. It retains six with \(B>0\) using exact root counts for \(B\) on each refined bracket. The refinement and the radical bounds use rational arithmetic and integer square roots. A retained root is simple for \(x'\) because the other factor \(\sqrt t B+\sqrt{1+t}D^2\) is positive there. Since \(x'(0)=-1\), the types alternate beginning with a minimum.

| Type | \(10^9 h^2\) lies in | \(1000x\) lies in |
|---|---:|---:|
| First minimum \(a\) | \((9255537,9255538)\) | \((910,911)\) |
| First maximum \(c\) | \((9999778,9999779)\) | \((1005,1006)\) |
| Second minimum | \((250000005,250000006)\) | \((-277,-276)\) |
| Second maximum | \((253196433,253196434)\) | \((615,616)\) |
| Third minimum | \((485434850,485434851)\) | \((522,523)\) |
| Third maximum \(b\) | \((490000000,490000001)\) | \((1985,1986)\) |

In fact \(y(h)>7/10\) everywhere. For \(h\ge12/25\), use \(y(h)\ge h+\sqrt{1+h^2}/5>7/10\), with the strict inequality checked at \(12/25\). For \(0\le h\le12/25\), the negative term's denominator is at least \(1+196^2\), so \(y(h)\ge J(h^2)\ge 1-(4/5)/(1+196^2)>7/10\). Both endpoint comparisons are exact rational inequalities after squaring the positive radical bound.

The exact ordinate bound at the dip is \(723/1000<y(1/2)<724/1000\). The equator and all previous local extrema have abscissas below \(b\). Together with strict monotonicity between the isolated critical points, this proves that \(b\) is first attained at the last maximum. The tail is decreasing and \(x(h)\to0\), since \(J(h^2)=1+O(h^{-4})\). Thus \(b\) is attained only once. Run the linked Python script from the repository root with SymPy installed to reproduce the bounds. [Exact certificate](../experiments/late_maximum_profile.py)

## Separating the critical ordinates and abscissas

At a root of the same squared equation with \(B<0\), the ordinate derivative vanishes:
\[
  y'(h)=1+\frac{\sqrt{t}\,B(t)}{\sqrt{1+t}\,D(t)^2}=0,\qquad t=h^2 .
\]
Those are the other six isolated roots. They are simple for \(y'\) because the other factor \(\sqrt{t}B-\sqrt{1+t}D^2\) is nonzero there. Since \(y'(0)=1\), their types alternate beginning with a maximum.

| Type | \(10^9 h^2\) lies in | \(1000y\) lies in |
|---|---:|---:|
| First maximum | \((10000275,10000276)\) | \((1205,1206)\) |
| First minimum | \((10713287,10713288)\) | \((1110,1111)\) |
| Second maximum | \((247693792,247693793)\) | \((1613,1614)\) |
| Second minimum | \((249999993,249999994)\) | \((723,724)\) |
| Third maximum | \((490000005,490000006)\) | \((3385,3386)\) |
| Third minimum | \((492965500,492965501)\) | \((1925,1926)\) |

All twelve critical heights of the two coordinates lie below \(0.71\), and \(1<E<1.001\). Thus the tables exhaust the critical points on \([0,E]\) and on the full positive ray. The only ordinate critical value in \((0,E]\) lies in \((0.723,0.724)\). The three abscissa critical values in that range lie in \((0.522,0.523)\), \((0.615,0.616)\), and \((0.910,0.911)\). In particular the two sets are separated by more than \(1/10\). The coincidence \(x(0)=y(0)=E\) is at a regular point for both coordinates, whose derivatives there are \(-1\) and \(1\) respectively. The margin and both root counts are certified in the linked script. [Exact separation certificate](../experiments/late_maximum_profile.py)

## Physical wall

On \(-1\le z\le1\), the physical wall is the boundary of the solid with disk sections \(\rho^2<(1-z^2)J(-z^2)^2\). This radius squared is positive for \(-1<z<1\), vanishes simply at both poles, and is negative for \(|z|>1\). Indeed \(D_c>0\) and \(J\ge1/5\) on the real axis. For \(-1\le t\le0\), the positive-weight terms in \(J'\) are nonnegative and the negative-weight term is bounded below by \(-2\cdot10000(4/5)/2500^3\). The script verifies that \(J+2(1+t)J'>0\) throughout that interval, so \((1+t)J(t)^2\) is strictly increasing there. Hence the radius squared \(P(z)=(1-z^2)J(-z^2)^2\) strictly decreases with \(|z|\). The defining function \(\rho^2-P(z)\) is regular on the wall, including at its poles. Its scalar product with the position vector is \(2\rho^2-zP'(z)>0\) there, which gives strict star-shapedness. The positive analytic continuation from its equator along \(z=-ih\) is exactly \(F(h)\).

This certificate establishes the base geometry and the order of its events. A second wall and the joint continuation obstruction require separate arguments.
