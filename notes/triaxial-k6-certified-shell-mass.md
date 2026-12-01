# A lower bound on the physical confocal shell mass at six

Let \(E\) be the sound-soft ellipsoid with semiaxes \(3,2,1\), and let
\(U\) be its physical total field for \(k=6\) and
\(d=(1,1,1)/\sqrt3\), continued to the annulus inside its wall
above confocal radius \(r_0=9/25\). The radial parameter of the wall
is 1. The mass here is \(\int_{r_0<r<1}|U|^2\,dx\), with the
ordinary physical volume measure and with incident amplitude one.
This lower bound uses finite exact modal projections and makes no
smallness assumption on the omitted angular tail.
[Physical radial and angular conventions](triaxial-core-modal-tail.md)

## A finite dual test on each radial panel

Write \(D(r)=(r^2+8)(r^2+3)\). The physical Jacobian in confocal
coordinates is \(\sqrt{D(r)}\,w(r,\omega)\), where
\[
 w(r,\omega)=1-\frac{8}{r^2+8}\omega_1^2
               -\frac{3}{r^2+3}\omega_2^2 .
\]
Both positive factors increase in the radial parameter for fixed
\(\omega\). For a panel \([a,b]\) let \(U_{\mathrm{av}}\) be the
angular-valued unweighted radial mean of \(U\). Positivity and
Cauchy–Schwarz in the radial variable give
\[
 \int_a^b\int_{S^2}|U|^2\sqrt D\,w
    \ \ge (b-a)\sqrt{D(a)}
          \int_{S^2}|U_{\mathrm{av}}|^2 w(a,\omega)\,d\omega .
\]
The weight is invariant under coordinate reflections. Functions
from different real angular reflection sectors are orthogonal for
this weighted norm, also when their coefficients are complex. The
eight sectors are exactly the sine or cosine class, azimuthal
parity, and short-axis reflection parity used by the angular checker.

In one sector choose an arbitrary finite list of exact normalized
joint angular modes \(Y_i\), and let \(c_i\) be the true coefficients
of \(U_{\mathrm{av}}\) in those modes. For any test coefficients
\(t_i\), set \(T=\sum_i t_iY_i\). A weighted square gives
\[
 \int_{S^2}|U_{\mathrm{av}}|^2 w
        \ge 2\operatorname{Re}\sum_i c_i\overline{t_i}
                   -\int_{S^2}|T|^2/w .                    \tag{1}
\]
The pairing uses only the true \(c_i\), irrespective of how much
mass the other modes carry.

## Certifying the reciprocal weight penalty

An exact unit eigenvector is enclosed near its normalized Ritz
proposal, represented as a finite round spherical polynomial.
Let \(p\) be the same proposed combination of those Ritz
vectors. If \(d_i\) is the verified \(L^2(S^2)\) distance from the
\(i\)-th aligned Ritz vector to \(Y_i\), then
\(\|T-p\|_2\le e:=\sum_i|t_i|d_i\). Put
\(m=a^2/(a^2+8)\), a pointwise lower bound on \(w(a,\cdot)\).
For any spherical polynomial \(z\), completion of the square gives
\[
 \begin{split}
 \int |p|^2/w
 &=2\operatorname{Re}\langle p,z\rangle-\langle wz,z\rangle
     +\int |p-wz|^2/w\\
 &\le 2\operatorname{Re}\langle p,z\rangle-\langle wz,z\rangle
                              +\|p-wz\|_2^2/m=:G .
 \end{split}
\]
It follows from the triangle inequality in the reciprocal weight
that \(\int |T|^2/w\le(\sqrt G+e/\sqrt m)^2\).

The checker finds a floating-point proposal for \(z\) by solving the
finite-section system for multiplication by \(w\). Any finite proposal
is valid here. The inner products and the residual bound are evaluated
in Arb. Multiplication by each of \(\omega_1^2,\omega_2^2\) uses the exact
two successive spherical-coordinate recurrences of the angular checker.
The output list includes the two extra round degrees so that the computed
residual is the full spherical polynomial residual, including
components outside the finite solve. For the choice of \(t_i\) the
checker projects \(w\) times the approximate field back onto the
retained Ritz vectors. This choice is also only a proposal, and all its
real and imaginary parts are interpreted as exact binary rationals.
No spherical quadrature or condition-number assumption on the proposed
linear solve enters (1).

## Radial means and the computed bound

The true physical coefficient in each retained angular mode is
\(S_i(r)a_i\), with \(S_i(1)=0,S_i'(1)=1\).
The complex \(a_i\) is the actual incident derivative minus the
outgoing slope times the incident trace. These quantities use the
same interval enclosures and outgoing terminal disk at \(1+9i\)
as the [slit certificate](triaxial-core-k6-focal-slit.md).
The poles of the radial equation stay outside every Taylor disk in
the real transfer. On a step of length \(h\) its state grows by at
most \(\exp(3|h|M)\) on the complex Taylor disk of radius \(3|h|\),
where \(M\) bounds the coefficient matrix there. The recurrence
gives coefficients \(c_n\) at the starting point. The panel mean
polynomial is \(\sum_{n=0}^N c_n h^n/(n+1)\), with the same Cauchy
remainder valid for endpoints and the mean. Those means, multiplied
by the certified \(a_i\), enclose exactly the \(c_i\) in (1).
[Validated radial transfer and Taylor remainder](../experiments/certify_triaxial_radial_transfer.py)

The [mass driver](../experiments/certify_triaxial_k6_morawetz_mass.py)
uses round degree 44, 32 equal radial panels and Taylor order 34,
retaining joint modes with \(\tau<10\). The finite-section reciprocal
solve uses six additional round degrees. The full polynomial residual
adds its two output degrees. Run it from the repository root in a
Python environment with NumPy, SciPy and python-flint.

    python experiments/certify_triaxial_k6_morawetz_mass.py

The eight sectors retain 305 modes in total. At 128-bit precision
the summed lower endpoint is \(25.67424476798531\ldots\). The checker
requires that it exceed the rational threshold \(2567/100\), so
the physical complex mass on the specified shell is strictly
greater than \(25.67\). The comparison concerns the physical
annulus and the incident plane wave specified above. It neither
estimates the mass lost in a moving inner domain nor evaluates the
outer wall stress in a Rellich identity.
