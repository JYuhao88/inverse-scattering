# Two axial receivers for the outer quartic at six

Let \(D=\{r^2+z-1<r\}\), where \(r=|x|\) and \(z=x_3\). For \(\sigma=\pm1\), let \(U_\sigma\) be the physical sound-soft total field with incident wave \(e^{6i\sigma z}\). Put \(z_1=8/5\) and \(z_2=9/5\). For every \(\xi\in\mathbb C\) with \(|\xi|=1\), the strict bounds are
\[
  \max_{j=1,2}|\operatorname{Re}(\xi U_\sigma(z_j e_3))|
  >\begin{cases}19/500,&\sigma=1,\\23/100,&\sigma=-1.\end{cases}
\]
In particular \(19/500\) works for both signs. The two points have radii \(23/10\) and \(5/2\) about the shifted center \(-7e_3/10\). Both lie in the region of the [uniform physical point-error estimate](outer-quartic-confinement-at-six.md#the-entire-sphere-and-the-upstream-ray), which starts at shifted radius \(11/5\).

The [256-bit Arb checker](../experiments/certify_quartic_axial_phase.py) proposes the degree-36 outgoing trial from the existing barrier procedure and treats each coefficient as an exact binary64 dyadic. It rechecks the full wall residual with the periodic strip estimate and uses weighted reciprocal point-source testing to certify physical point error \(\epsilon<287/10^{12}\) at both receivers. The Legendre factors at these receivers equal one. Write \(a,b\) for the two trial totals and \(a',b'\) for the corresponding physical values. The determinant perturbation is bounded by \(\epsilon(|a|+|b|+\epsilon)\), using \(|a'-a|,|b'-b|\le\epsilon\). The real map from \((\operatorname{Re}\xi,\operatorname{Im}\xi)\) to \((\operatorname{Re}(\xi a'),\operatorname{Re}(\xi b'))\) has determinant of absolute value \(|\operatorname{Im}(\bar a' b')|\). Its adjugate has column lengths \(|a'|,|b'|\). Applying the triangle inequality after inversion bounds the maximum of the two outputs below by
\[
 \frac{|\operatorname{Im}(\bar a b)|-\epsilon(|a|+|b|+\epsilon)}{|a|+|b|+2\epsilon}.
\]
The verified interval lower endpoints exceed \(0.03857937\) and \(0.23204337\), respectively. The checker asserts the strict rational thresholds displayed above.

For a strictly nested matching comparison with \(\overline C\subset D\), the comparison total agrees with \(U_\sigma\) at these receivers by Rellich continuation. For the phase quadrature \(v=\operatorname{Re}(\xi U_C)\), the four-dimensional harmonic lift \(e^{6t}v(x)\) has normalized ball \(L^2\) norm at least \(|v(z_j e_3)|\) on every source-free ball centered at \((z_j e_3,0)\). This follows from the harmonic mean-value identity and Cauchy–Schwarz, so the larger of the two observed quadratures serves as a lower bound at the starting ball without requiring that its phase remain nearly constant there.

## A lower bound on comparison Neumann mass

At \(z=9/5\), the same point-error calculation, applied after subtracting the exact incident wave, certifies
\[
4\pi(z-1)|U_\sigma(ze_3)-e^{6i\sigma z}|
>\begin{cases}987/100,&\sigma=1,\\28/5,&\sigma=-1.\end{cases}
\]
Indeed \(D\subset\{x_3<1\}\), since \(z\ge1\) implies \(r\ge1\) and \(r^2-r+z-1\ge0\). For any strictly contained matching \(C\), its physical scattered field agrees with the reference scattered field at the receiver. Every source point on \(\partial C\) has distance at least \(z-1\) from this receiver. The physical single layer therefore bounds the displayed left side above by \(\|\partial_{\nu_C}U_C\|_{L^1(\partial C)}\). In particular a Neumann-mass budget for a nonempty class of such matches must exceed \(28/5\) even if it comes directly from measured fields. This necessary bound does not require star-shapedness or axis avoidance of the comparison.

```sh
python3 experiments/run_remote.py python experiments/certify_quartic_axial_phase.py
```

[Final DevCloud log](../experiments/devcloud/20261201T202206Z-279b35a0/run.log) · [Exit status](../experiments/devcloud/20261201T202206Z-279b35a0/exit-code) · [Source hashes](../experiments/devcloud/20261201T202206Z-279b35a0/source-sha256) · [Phase-only run](../experiments/devcloud/20261201T201904Z-b9c72d10/run.log)
