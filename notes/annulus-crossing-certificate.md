# A certified double crossing on a planar annulus

Consider the planar Dirichlet annuli \(t<r<1\). For angular order \(n\ge0\), write \(\lambda_{n,j}(t)\) for the eigenvalue of radial index \(j\) and \(k_{n,j}(t)=\sqrt{\lambda_{n,j}(t)}\). There is exactly one crossing
\[
 k_* = k_{1,2}(t_*)=k_{12,1}(t_*)\qquad(1/2\le t_*\le3/4),
\]
and the certified enclosure is
\[
 0.62824197052014<t_*<0.62824197052015,\qquad
 16.9362515295228<k_*<16.9362515295242 .
\]
This concerns the planar shell spectrum. It gives no matching three-dimensional far fields.

## Endpoint and radial-index checks

The [certificate](../experiments/certify_annulus_double_crossing.py) uses Arb through Python's \(\texttt{python-flint}\) package. Run it with \(\texttt{python experiments/certify_annulus_double_crossing.py}\). All decimal inputs are enclosed as exact rational values and all Bessel evaluations and comparisons use ball arithmetic. No floating-point root finder is required.

For \(k>0\) the radial Dirichlet determinant is
\[
 D_n(t,k)=J_n(kt)Y_n(k)-Y_n(kt)J_n(k).
\]
The independent radial solutions \(J_n(kr),Y_n(kr)\) give this determinant by enforcing the two zero boundary values. [Bessel-function Wronskian](https://dlmf.nist.gov/10.5.E2)

Write \(t_-,t_+,k_-,k_+\) for the displayed box endpoints. At \(t_-\), the determinant signs at the three frequencies \(k_-\), \(16.93625152952335\), \(k_+\) are \((-,+,+)\) for \(n=1\) and \((+,+,-)\) for \(n=12\). At \(t_+\), using \(16.93625152952360\) for the middle frequency, the signs are \((-,-,+)\) and \((+,-,-)\), respectively. The intermediate value theorem thus gives the opposite orders of the two roots at the two endpoints.

To identify those roots, set \(A_n=n^2-\tfrac14\). Multiplication of the original radial mode by \(\sqrt r\) gives the interval operator \(-\partial_r^2+A_n/r^2\) on \((t,1)\) with zero boundary values. Comparison with constant potentials gives \(\lambda_{1,1}<73.314\), \(\lambda_{12,2}>429.403\), and \(\lambda_{n,3}>642.086\) for every \(n\ge0\) throughout the \(t\)-box, as checked by the script. The first bound lies below \(k_-^2\), and the others lie above \(k_+^2\). The two roots in this frequency box are therefore exactly the requested radial indices. Their continuity in \(t\) and their opposite ordering give a crossing. Each branch is nondecreasing in \(t\) by zero extension and min–max on the varying radial intervals, so the two endpoint bounds keep the crossing frequency inside the displayed box.

## Transversality and isolation of its angular orders

On the fixed interval \(0<x<1\), put \(r=t+(1-t)x\) and write the transformed operator as
\[
 H_n(t)=-(1-t)^{-2}\partial_x^2+A_n/r^2.
\]
A radial eigenvalue is simple and differentiable in \(t\). For example, the solution started at the left wall with fixed nonzero initial derivative depends smoothly on \(t,\lambda\). At a Dirichlet root its \(\lambda\) derivative at the right endpoint is nonzero by the differentiated ODE and the Green identity, whose volume term is the positive squared mass of the mode. The implicit function theorem therefore applies. Differentiating the normalized quadratic form, with \(\langle\,\cdot\,\rangle_{n,j}\) the expectation against the squared normalized mode, gives
\[
 \lambda_{n,j}'(t)
 =\frac{2}{1-t}\left(\lambda_{n,j}(t)-A_n\langle r^{-3}\rangle_{n,j}\right).
\]
Here the identity \((1-t)\partial_t r=1-r\) combines the differentiated potential with the kinetic term. Consequently
\[
 \frac{d}{dt}\left[(1-t)^2(\lambda_{1,2}-\lambda_{12,1})\right]
 =2(1-t)\left(A_{12}\langle r^{-3}\rangle_{12,1}
                   -A_1\langle r^{-3}\rangle_{1,2}\right)>0
\]
on \([1/2,3/4]\), because \(r^{-3}\in[1,8]\) and \(A_{12}>8A_1\). This gives uniqueness and strict transversality. At the crossing the unscaled derivative \(\lambda_{1,2}'-\lambda_{12,1}'\) is at least \(551\).

For a fixed radial index the eigenvalue increases strictly with \(n\), by min–max and the strictly ordered positive difference of the radial potentials for distinct \(n\). Thus only orders \(12\) for index one and \(1\) for index two reach \(k_*^2\). The third-index lower bound excludes all further modes. Each order contributes one cosine and one sine, so the full real eigenspace has dimension four, with dimension two in each equatorial parity.

The same script evaluates the two physical disk moment matrices over the full certified \(k_*\) interval. In each parity it checks a lower bound greater than 5 on the least singular value, as used in the [three-dimensional trace estimate](double-ring-physical-traces.md).

## The leading adjustment of the outer wall

The interval code also encloses the leading coefficient of the second angular harmonic in the [tuned outer meridian](exact-double-ring-tuning.md). For \(y(r)=U_1(r)/U_1'(1)\), use \(y=-\tfrac\pi2[J_1(kr)Y_1(k)-Y_1(kr)J_1(k)]\), so that \(y(1)=0,y'(1)=1\) by the Wronskian. Put \(E=y'^2+(k^2-r^{-2})y^2\). The radial ODE gives \((r^2E)'=2rk^2y^2\), whence \(E(r)\le r^{-2}\) on the certified annulus. Since \(r>0.62\) and \(16<k<17\), this yields \(|y'|<2, |y|<1/8\); substitution in the ODE gives \(|y''|<42\). Consequently \(|(r^3y^2)''|<25\). The 512-panel composite trapezoid on the interval with interval-valued inner endpoint, evaluated at the certified frequency box, has an additional error at most \(25(1-t)^3/(12\cdot512^2)\). Multiplication by \(-3/8\) gives
\[
 -0.0001642 < \lim_{R\to\infty} R^4 p_{2,R} < -0.0001638 .
\]
This is a bound on the leading coefficient. A numerical upper bound for the finite-\(R\) Taylor remainder is still needed to turn it into a certified finite-radius wall profile.
