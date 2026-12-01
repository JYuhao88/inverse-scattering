# Testing an analytic polar spike at wavenumber six

The [full uniqueness proof](exponential-spike-uniqueness.md) now covers the original axial benchmark against every smooth competitor. This note records the earlier annular spectral and flux tests used to narrow that comparison class.

Use \(R=1\), axial incident wave \(e^{6ix_3}\), and the real-analytic radial reference \(r_n(\omega)=1+\exp[-n(1-\omega_3)]\). Its Hausdorff distance from the unit ball is exactly one. For all sufficiently large \(n\), any distinct same-data competitor is **strictly inside the reference and misses part of the centered open \(1/3\)-ball**. The interior region sampled by this test contains more low modes than the threshold in the all-direction analytic-spike theorem.

Indeed the [ball-core confinement argument](arbitrary-ball-core-and-thin-branches.md) forces containment, and nested contact rigidity makes it strict. Rotational symmetry about the incident axis is inherited by every comparator from equality of the measured data. This follows, for example, because the orbit of the comparison under rotations is connected, preserves the measured data, and belongs to the finite same-data fiber. The generator argument gives the same conclusion. [Symmetry from the measured data](data-symmetry.md) · [Finite fiber for connected walls](single-wave-finite-fiber.md)

On any connected discrepancy chamber the inner total field yields two independent real quadratures at \(k^2\). Indeed, a real linear relation \(a\operatorname{Re}u_C+b\operatorname{Im}u_C=0\) on the chamber would extend to the whole connected exterior of \(C\) by unique continuation. At each fixed height \(z\), let the horizontal position go to infinity. The scattered part then tends to zero, so \(a\cos(6z)+b\sin(6z)=0\) for every real \(z\). Taking \(z=0\) and \(z=\pi/12\) gives \(a=b=0\).

Both quadratures are axisymmetric by rotation covariance and uniqueness of the direct problem. The connected rotation group preserves each chamber component. The positive Dirichlet ground state of a connected chamber is simple, is axisymmetric for the same reason, and has eigenvalue strictly below \(k^2\) since the two quadratures are independent. Zero extension gives three independent axisymmetric trials with Rayleigh quotients at most \(k^2\) throughout their span. Thus if \(B_{1/3}\subseteq C\), the third axisymmetric Dirichlet eigenvalue of \(D_n\setminus\overline B_{1/3}\) is at most 36. The [axial three-trial argument](axial-squeeze-uniqueness.md) allows arbitrary multiplicity.

For \(n\to\infty\) this third eigenvalue converges to that of the concentric annulus \(A=\{1/3<|x|<1\}\). Inclusion gives the upper bound. For the lower bound use zero extensions, bounded \(H^1\) norms, and strong \(L^2\) compactness of the first three normalized axisymmetric modes in a fixed containing ball. The limiting orthonormal functions are axisymmetric and supported a.e. in \(\overline A\), since the attached segment has volume zero. The annulus has smooth boundary, so these limits are in \(H_0^1(A)\). Apply weak lower semicontinuity on their span and min–max.

In the annulus each angular degree \(l\) contributes exactly one axisymmetric angular mode per radial index. After multiplying the radial function by \(r\), the Dirichlet operator on \((1/3,1)\) is \(-d^2/dr^2+l(l+1)/r^2\). Its second eigenvalue is at least \((3\pi)^2>36\). Potentials are ordered in \(l\). It suffices to show the first eigenvalue in degree two exceeds 36, since then at most the first modes of degrees zero and one can be at or below 36.

The real degree-two solution at energy 36 satisfying the left endpoint condition is proportional (with positive normalization near that endpoint) to
\[
 r\big[j_2(2)y_2(6r)-y_2(2)j_2(6r)\big].
\]
Its initial derivative is positive by the Wronskian. To evaluate its right-endpoint value \(\Delta\), write \(A(x)=3-x^2\), \(B(x)=3x\), so \(x^3j_2(x)=A(x)\sin x-B(x)\cos x\) and \(x^3y_2(x)=-A(x)\cos x-B(x)\sin x\). Substituting \(x=2,6\) and using the angle-difference identities gives \(\Delta=(47\sin4-60\cos4)/576\). At argument four the absolute values of the sine and cosine Taylor terms decrease after the truncations below, since the ratios of successive terms are \(16/((2j+2)(2j+3))\) and \(16/((2j+1)(2j+2))\), respectively. The alternating remainders give
\[
 \sin 4>\sum_{j=0}^{9}\frac{(-1)^j4^{2j+1}}{(2j+1)!}
 =-\frac{2205250156}{2913904125}>-\frac{75681}{100000},\qquad
 \cos 4<\sum_{j=0}^{10}\frac{(-1)^j4^{2j}}{(2j)!}
 =-\frac{866617933453}{1325826376875}<-\frac{65364}{100000}.
\]
Consequently \(\Delta>40537/6400000=633/100000+1/256000>0.00633\). [Spherical Bessel formulas](https://dlmf.nist.gov/10.49) · [Independent 128-bit Arb receipt](../experiments/devcloud/20261201T162445Z-5af29e3c/run.log)

An interior zero is simple. Starting positive and ending positive would require at least two interior zeros. Two would already give two independent Dirichlet trials of quotient 36 supported on the first two zero intervals, contradicting the strict lower bound on the second radial eigenvalue. The solution therefore has no zero up to and including the right endpoint. Sturm oscillation gives first degree-two eigenvalue \(>36\). Hence the limiting third axisymmetric eigenvalue is strictly above 36, contradicting the proposed comparator for large \(n\).

The same reasoning without excising a ball covers any compact axial band with \(k_+<\alpha_2\), the first positive zero of \(j_2\) (about 5.763459): the third axisymmetric level of \(B_1\) is \(\alpha_2^2\). This holds without a symmetry assumption on the competitor. At \(k=6\) the test above leaves the strictly nested case in which the inner misses part of \(B_{1/3}\). The annulus calculation by itself tests inclusion. The [three-trial compactness argument](analytic-spike-limit-cavity.md) strengthens it to a uniform positive lower bound on the missing volume. The later reflection and compactness argument excludes the class left by these annular tests.


The [two-phase physical flux test](supercritical-unit-ball-flux-gap.md) gives the other radial restriction. For all sufficiently large \(n\), a match must extend outside the closed centered \(11/15\)-ball. This follows from a positive \(L^2\) gap between unit-ball data and the data of **every** obstacle confined to that ball. The [physical tip-access theorem](polar-spike-tip-access.md) further locates a point of its boundary within \(6/n\) of the specific north tip. Every sequence of such matches has a [resonant cavity in each Hausdorff limit](analytic-spike-limit-cavity.md). In particular, all star-shaped smooth competitors are excluded for sufficiently large \(n\) at this axial frequency.
