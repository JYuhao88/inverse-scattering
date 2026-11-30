# A strictly nested pair with one shared positive minimum and disjoint maxima

Use the disk-section body with real wall radius
\[
 r(z)=\sqrt{1-z^2}\,J(-z^2),\qquad |z|<1,
 \qquad
 J(t)=1+\frac{1}{10D_{100}(t)}+\frac{1}{10D_{400}(t)}
                 -\frac{4}{5D_{2500}(t)},\qquad
 D_c(t)=1+(10000t-c)^2 .
\]
Let \(F(h)=\sqrt{1+h^2}J(h^2)\), \(x(h)=F(h)-h\), and \(y(h)=F(h)+h\). Write \(a_1>a_2>0\) for the first two positive minima of \(x\), defined exactly below. Set
\[
              s=\frac{a_1}{a_2}>1,\qquad D_i=D,\qquad D_o=sD.
\]
The pair shares the positive first-hit minimum \(a_1\), but has disjoint positive local-maximum values. **Their full complex far fields differ at every positive frequency for one axial incident wave** by the [two-extremum obstruction](double-critical-obstruction.md). The [exact checker](../experiments/shared_minimum_example.py) identifies all critical values by rational intervals and defines the algebraic dilation without rounding.

## Physical walls and the common first-hit minimum

All \(D_c(t)>0\) for real \(t\), and \(J(t)\ge1/5\). The analytic squared radius has simple zeros at the two poles, giving a smooth closed wall and connected exterior. For \(t\le0\) the derivatives of the positive terms are nonnegative. The remaining derivative is bounded below by \(-16000/2500^3\). Hence
\[
 J(-z^2)+2(1-z^2)J'(-z^2)\ \ge\
 \frac15-\frac{32000}{2500^3}\ >0.
\]
Differentiation of \(r\) shows that its radius decreases strictly for \(0<z<1\). Radial contraction therefore takes the closed solid into its interior, so \(\overline{D_i}\subset D_o\). Both bodies have mirror and rotation symmetry. Their positive imaginary profiles are complete and algebraic.

The first two minima have the following exact defining intervals for \(t=h^2\), in increasing height order:
\[
 t_1\in(9255,9256)\,10^{-6},\qquad
 t_2\in(39007,39008)\,10^{-6},\qquad
 a_j=\sqrt{1+t_j}\,J(t_j)-\sqrt{t_j}.
\]
Each interval contains exactly one root of the critical polynomial below, with the physical sign. The first scaled minimum is \(sa_1>a_1\), and the second is \(sa_2=a_1\). Since \(x\) begins decreasing and the critical points alternate between minima and maxima, these are the first hits of \(a_1\) on the inner and outer profiles, respectively. Their heights \(\sqrt{t_1}\) and \(s\sqrt{t_2}\) are distinct. At \(h=1/2\), the positive quantity \(J(1/4)\) satisfies \(20J(1/4)^2<1\), giving \(y(1/2)<3/4<a_1\). Under dilation the minimal ordinate also scales by \(s>1\), so \(m_*=\min y_i<3/4\). The initial decreasing leg of either wall ends above \(m_*\). The shared minimum therefore satisfies the necessary first-minimum test, and neither wall meets the initial-leg seed criterion.

## Exact critical-value comparison

Write \(J=N/D\) with \(D=10D_{100}D_{400}D_{2500}\) and \(N\in\mathbb Z[t]\). Put
\[
 B=N D+2(1+t)(N'D-ND'),\qquad
 P=tB^2-(1+t)D^4 .
\]
At \(h=\sqrt t>0\),
\[
 F'(h)=\sqrt{\frac{t}{1+t}}\,
               \frac{B(t)}{D(t)^2}.
\]
Thus \(x'=0\) is equivalent to \(P(t)=0\) and \(B(t)>0\). The checker isolates all positive roots of \(P\), which has degree 24 and twelve simple positive roots. Signed rational evaluation on the isolating intervals rejects six roots from squaring. At each retained simple root the sign of \(x'\) changes, so starting from \(x'(0)=-1\) fixes the types shown here. All interval endpoints in the table are exact integers in units of \(1/1000\).

| In height order | Type | Interval for \(x(h)\) |
| --- | --- | --- |
| 1 | minimum | \((910,911)\) |
| 2 | maximum | \((1005,1006)\) |
| 3 | minimum | \((822,823)\) |
| 4 | maximum | \((921,922)\) |
| 5 | minimum | \((-277,-276)\) |
| 6 | maximum | \((615,616)\) |

These intervals give \(1.105<s<1.109\). With the same units as the table, the outer maxima lie in \((1110,1116)\), \((1017,1023)\) and \((679,684)\), respectively. None intersects an inner maximum interval. There is only one shared positive minimum, \(a_1\); the second unscaled positive minimum is strictly smaller and the first scaled one is strictly larger. The first-even and second-even conditions under matching would require both a shared positive minimum and a shared positive maximum, so this pair is excluded at every positive frequency.

Reproduce the certificate from the repository root with SymPy installed.

```sh
python3 experiments/shared_minimum_example.py
```
