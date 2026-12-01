# Joint two-wall quadratic probes at an exact double resonance

Suppose two fixed smooth strictly nested sound-soft obstacles share an axis and an equatorial mirror, their exteriors are connected, and the shell has exactly two real axisymmetric Dirichlet modes in each parity at the tested \(k^2\). Let \(\Gamma_o,\Gamma_i\) be the outer and inner boundaries. For the axial traveling incidence, use reflection to obtain the complex standing-wave fields of both obstacles. On each boundary let \(g_j=(x_{j,+},y_{j,+},x_{j,-},y_{j,-})\) be the real and imaginary parts of those physical normal traces, using normals pointing out of the respective solids. The criterion below uses both walls at their given shapes. A common quadratic relation on the two walls is tested against **one** shared set of coefficients. Each wall can have its own additional relations.

## A direct lower bound on the outer trace error

Use the disjoint union \(\Gamma_o\sqcup\Gamma_i\) with measure \(d\mu=dS_o\oplus\gamma^2dS_i\), where \(\gamma>0\). Write \(g\) for the combined four-vector and \(G=\|g\|_{L^2(\mu;\mathbb R^4)}\). For six real bounded probes \(w\) on the union let \(W=\operatorname{ess\,sup}|w|_2\). Use the same six quadratic coordinates on both walls,
\[
 Q(x_+,y_+,x_-,y_-)=(x_+^2,\sqrt2 x_+y_+,y_+^2,x_-^2,\sqrt2 x_-y_-,y_-^2) .
\]
Let \(A=\int wQ(g)^{\mathsf T}d\mu\). Let \(B\) denote this matrix with physical traces replaced by joint shell traces, using one orthonormal frame of the joint trace space in each parity. The frame identifies both boundary restrictions of the **same** shell mode. The joint trace map is injective by the zero-extension argument, and \(\sigma_{\min}(B)\) is independent of orthonormal frame choice.

Let \(\delta_o\) be the root sum of squared distances of the four real outer physical quadratures to the respective outer trace planes. Put \(K=K^+_{i\leftarrow o}\), the outgoing outer-to-inner transfer operator. Then
\[
 \boxed{\displaystyle
 \delta_o\ge
 \frac{[\sigma_{\min}(A)-G^2\sigma_{\min}(B)]_+}
      {2 W G \sqrt{1+\gamma^2\|K\|_{L^2(\Gamma_o)\to L^2(\Gamma_i)}^2}} }
 \qquad(W>0).
\]
The norm is finite by the smooth separated transfer formula. [Outgoing density transfer](two-wall-density-transfer.md#the-transfer-maps) · [Single-space quadratic moment inequality](physical-quadratic-trace-moments.md#a-lower-bound-using-bounded-probes)

Indeed, let \(\delta_{\rm j}\) be the four-quadrature distance to the two joint shell trace planes in the weighted direct sum. First project the two **complex** outer standing traces onto their complexified outer shell planes and transfer the projections by \(K\). The actual complex physical traces transfer exactly, since both interior outgoing single layers reproduce the corresponding entire standing incidence. The transferred shell traces are precisely the two restrictions of the respective shell modes and the transfer commutes with conjugation *on the shell space*. Thus the squared real-quadrature error is the squared complex error in each sector, and \(\delta_{\rm j}\le\sqrt{1+\gamma^2\|K\|^2}\,\delta_o\). Applying the quadratic moment inequality on the weighted direct sum gives the displayed bound. That inequality uses orthogonal projection onto the **joint** spaces, whose projected norm is at most \(G\). In particular it does not assume a real outgoing transfer on arbitrary densities.

If the fixed-frequency two-wall Hadamard derivative fails to be onto the two real symmetric \(2\times2\) blocks, its annihilator supplies one nonzero pair of symmetric matrices \(H_+,H_-\). For every \(p\) on either wall the associated quadratic form of the shell trace coordinates sums to zero. This follows by choosing the two independent smooth velocities in the Hadamard formula, whose signs on the two walls do not affect vanishing. Converting the shell eigenbasis to the joint orthonormal trace frames preserves the existence of **one common** nonzero coefficient vector. Hence \(\sigma_{\min}(B)=0\). In this case any full-rank \(A\) gives a quantitative exclusion from the two prescribed geometries and their direct scattering traces. More generally the displayed estimate applies with any upper bound on \(\sigma_{\min}(B)\), including nearly deficient blocks. [Hadamard rank at double resonance](resonant-trace-constraint-rank.md) · [Consequences of an actual common quadratic relation](abnormal-shell-stress.md)

The exact observational rank in this variant is the rank of the six product functions on the disjoint union. Its nullspace is the intersection of the two wallwise nullspaces. One may take separate probes supported on either wall, find their joint row span, and retain any six independent rows. The intersection can be zero even when each separate nullspace is nontrivial. The criterion is sufficient, and the text supplies no physical example where both single-wall tests fail while this one succeeds. A singular matching configuration therefore requires joint physical rank at most five, even when its abnormal coefficients are unknown.

## Why retesting the first corrected time reverse is different

For a single real standing incidence \(f\), write \(A_j=F_jf\), \(\Delta F=F_i-F_o\), \(\kappa=k/(2\pi)\), and \(h_i=-i\kappa\mathcal C A_i\), with the antipodal conjugation \(\mathcal C\). The tested smooth Herglotz incidence \(h_i\) is the regular part of the inner corrected time reverse. The outer unitary scattering operator is \(S_o=I+i\kappa F_o\). For every prescribed pair, without any match assumption,
\[
     \Delta F h_i=(S_o\mathcal C-I)(A_i-A_o).
\]
Indeed \(F_j h_j=\mathcal C A_j-A_j\) and \(h_i-h_o=-i\kappa\mathcal C(A_i-A_o)\). Thus the first corrected-incidence discrepancy has norm at most \(2\|A_i-A_o\|_2\). It provides a necessary consequence of matching rather than an algebraically independent obstruction. By contrast, the two-wall probe above tests the physical compatibility with one common geometric quadratic relation. Neither argument excludes all regular exact-double matches. [Corrected time reversal](time-reversal.md) · [An independent second illumination at exact double](rank-deficient-spectral-threshold.md#a-quantitative-second-illumination-test-at-exact-double)
