# An outgoing terminal enclosure for the triaxial core test

At the reference geometry and wave of the [core test](confocal-core-index-test.md), the outgoing radial solution has an explicit, uniform logarithmic-derivative enclosure on the upper ray. The [high-mode sign](triaxial-core-modal-tail.md) leaves only joint modes with angular eigenvalue \(\tau<25\) for numerical treatment. The following proof covers that entire set, including repeated eigenvalues.

Write \(D(z)=(z^2+8)(z^2+3)\) and \(y=D^{1/4}v\) for a radial solution \(v\), using a branch along \(z=1+it\). The [separated equation](triaxial-confocal-input-audit.md) gives
\[
 y''+(25-U)y=0,\qquad
 U=\frac{(275+4\tau)z^2+600-4\eta}{D}
       +\frac{D''}{4D}-\frac{3(D')^2}{16D^2}.
\]
The angular energy identity gives \(0\le275+4\tau\le375\) and \(\|\nabla Y\|_2^2\le375\) for a normalized mode. From
\(4\eta=-8\|L_1Y\|^2-3\|L_2Y\|^2+600\|\omega_3Y\|^2\), it follows that \(-3000\le4\eta\le600\). For \(t\ge8\), put \(s=|z|\ge8\). Then \(|D|\ge (1-8/64)(1-3/64)s^4>(4/5)s^4\), \(|D'|<(35/8)s^3\), and \(|D''|<(25/2)s^2\). In particular
\[
 |U|\le {5\over4}\left({375\over64}+{3600\over4096}\right)
      +{(25/2)5\over4\cdot4\cdot64}
      +{3(35/8)^2\,25\over16\cdot16\cdot64}<9 .
\]
Keeping \(s\) in these bounds also gives \(U=O(t^{-2})\).

Define \(p=y'/y-5i\). On the upper ray the equation for the outgoing branch is
\[
 p(1+it)=-i\int_t^\infty e^{-10(s-t)}
        \bigl(U(1+is)-p(1+is)^2\bigr)\,ds .
\]
On the closed unit ball of bounded continuous functions on \([8,\infty)\) the integral maps the ball into itself and has Lipschitz constant at most \(1/5\). The solution decays as \(O(t^{-2})\). Indeed, for \(P_t=\sup_{s\ge t}|p(1+is)|\le1\) we have \(10P_t\le\sup_{s\ge t}|U|+P_t^2\le\sup|U|+P_t\). Integration of \(5i+p\) constructs a nonvanishing solution normalized by \(y/e^{5iz}\to1\) up to a nonzero constant. The physical outgoing branch has this logarithmic derivative. Its normalized mode has the outgoing analytic expansion at complex infinity from the [physical Green layer](triaxial-confocal-input-audit.md#outgoing-normalization-on-the-radial-exterior). The nonzero leading coefficient follows from real-axis outgoing uniqueness for a separated mode with nonzero boundary datum, since a vanishing leading coefficient gives zero far field. Alternatively the Wronskian of two solutions with this decaying asymptotic is constant and tends to zero at the upper endpoint.

Thus at any \(H\ge8\) the exact initial slope satisfies
\[
        v'/v=5i-D'/(4D)+p,\qquad |p|\le1.
\]
There is a sharper finite initialization. Solve the Riccati equation backwards from \(H>8\) with any \(|p_H|\le1\). The closed disk is invariant under backwards propagation since the real radial derivative of its squared norm at the boundary points inwards in backwards time (the damping has coefficient 10 and the forcing has norm at most 10). For the difference of this solution and the true one, the linear equation in \(t\) has coefficient \(10-i(p_1+p_2)\), of real part at least eight. Hence at height \(t\in[8,H]\),
\[
        |p_{\rm approx}(1+it)-p_{\rm out}(1+it)|
                          \le 2e^{-8(H-t)} .
\]
The floating screen uses \(v'/v=5i-1/z\) at its starting height. Its transformed initial \(p_H=D'/(4D)-1/z\) is in the unit disk, since its numerator after combination is \(-22z^2-96\) over \(4zD\). A start at 12 therefore has terminal error at most \(2e^{-32}\) at height 8, before errors in integrating the finite interval.

For a validated continuation from height 8 to the wall, propagate ordinary linear radial Cauchy data. Intermediate zeros of individual solutions can make Riccati coordinates singular. The transfer of an initial slope \(a\) by a matrix \(M\) is \((M_{21}+M_{22}a)/(M_{11}+M_{12}a)\). For two slopes its difference has numerator \(\det M\,(a-b)\) over the product of the two denominators. The radial Wronskian gives \(|\det M|=|D(z_{\rm start})/D(z_{\rm end})|^{1/2}\), independent of the angular eigenvalues. Enclosing these denominators can turn a coarse initial disk into a narrow enclosure at the wall. The estimate on the upper ray certifies the outgoing boundary condition. Bounds for the finite transfer, for the exact low angular spectrum and for the paired plane-wave coefficients must also enter a certificate for the sign of the physical matrix.
