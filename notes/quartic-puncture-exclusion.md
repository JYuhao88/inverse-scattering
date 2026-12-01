# Finite real punctures cannot carry the quartic scattering field

Fix \(c>1/4\), real unit vectors \(e,d\), and \(k>0\). The two real walls of the [quartic pair](../experiments/danus/single-wave-uniqueness/benchmark-results/af5a7656bc615b94.md) are the positive and negative real-radius branches of
\[
 P(x)=(x\cdot x+e\cdot x-c)^2-x\cdot x=0 .
\]
The dot product is complex bilinear after complexification. Neither wall's physical total field for incident \(e^{ikd\cdot x}\) has a single-valued Helmholtz continuation to real \(\mathbb R^3\) minus a finite set of real points. Singular growth at a puncture is unrestricted. In particular this excludes the exceptional center \(a_*=-e/2\) of the single-puncture result at every positive frequency.

The same proof excludes layers supported in finitely many sufficiently small clusters. For each fixed compact center set \(B\subset\mathbb R^3\) and integer \(N\ge1\), there is a radius \(r_N>0\) such that no outgoing layer of finite complex measure supported in \(N\) balls of radius \(r_N\) centered in \(B\) can cancel the traveling plane wave on either quartic wall away from its support. The radius is uniform over positive \(k\) and real unit \(d\). This applies to any strictly contained smooth matching obstacle with such a source wall.

## Outgoing expansions at isolated punctures

At a real center \(a\), write \(r^2=(x-a)\cdot(x-a)\) and \(\omega=(x-a)/r\). Use a real orthonormal spherical harmonic basis \(Y_{\ell m}\). A Helmholtz solution \(s\) on the complement of one point, outgoing at infinity, has expansion
\[
 s(x)=\sum_{\ell,m}A_{\ell m}h_\ell^{(1)}(kr)Y_{\ell m}(\omega).
\]
Real-sphere projection gives the radial ODE on \(r>0\); the radiation condition at infinity selects \(h_\ell^{(1)}\). On each real sphere of radius \(b>0\), the harmonic coefficient vector \(A_\ell=(A_{\ell m})_m\) satisfies
\[
 \|A_\ell\|_2|h_\ell^{(1)}(kb)|\le\|s(a+b\,\cdot)\|_{L^2(S^2)},\qquad
 |h_\ell^{(1)}(kb)|\ge(2\ell-1)!!/(kb)^{\ell+1}.
\]
The second inequality is the top term of the positive modulus polynomial. Thus \(M_\ell=(2\ell-1)!!\,\|A_\ell\|_2/k^\ell\) has root limit zero since \(b>0\) is arbitrary. [Positive modulus polynomial](https://dlmf.nist.gov/10.49.E18)

For finitely many punctures apply the same analysis locally, decomposing projected modes near each puncture into \(h_\ell^{(1)}\) and \(j_\ell\). At arbitrarily small radius \(b>0\), the outgoing coefficient is extracted from the projected values and derivatives by the Wronskian \(j_\ell(z)(h_\ell^{(1)})'(z)-j_\ell'(z)h_\ell^{(1)}(z)=i/z^2\). The power series bounds \(j_\ell(kb)\) and \(j_\ell'(kb)\) by \(C_{k,b}(\ell+1)(kb)^{\ell-1}/(2\ell+1)!!\); hence the outgoing coefficients still satisfy the same root limit. After subtracting the outgoing series, the regular \(j_\ell\) series extends at the puncture. Indeed for fixed \(b\), the ratio \(|j_\ell(kr)/j_\ell(kb)|\) is \(O((r/b)^\ell)\) on \(0\le r\le b/2\) for large \(\ell\), by the power series with leading term \(z^\ell/(2\ell+1)!!\). Its relative error is bounded by \(\exp(z^2/(2(2\ell+3)))-1\). The fixed-sphere coefficient bound and addition theorem show boundedness at the puncture. Bounded Helmholtz solutions are removable there: local elliptic estimates give gradient \(O(1/r)\), so the boundary terms in the distributional equation on shrinking spheres tend to zero. Contributions centered at different points are smooth there. The remainder after subtraction at every point is entire and outgoing, hence zero. [Spherical Bessel power series](https://dlmf.nist.gov/10.53.E1) · [Wronskian](https://dlmf.nist.gov/10.50.E1)

Each singular series converges normally on the complex square-root cover \(r\ne0\). The explicit finite Hankel formula gives
\[
 |h_\ell^{(1)}(kr)|
 \le \frac{e^{-k\operatorname{Im}r+k|r|}}{k|r|}
      \frac{(2\ell-1)!!}{(k|r|)^\ell}.
\]
The ratio of the coefficient \(j\) places back to the highest inverse-radius coefficient is \((1/j!)\prod_{v=0}^{j-1}2(\ell-v)/(2\ell-v)\le1/j!\). For the angular block, extend the addition theorem bilinearly to the complex unit quadric and take the second argument equal to \(\bar\omega\). Then the evaluation-vector norm is at most \(\sqrt{(2\ell+1)/(4\pi)}(2\,\omega\cdot\bar\omega)^{\ell/2}\), using \(P_\ell(t)\le(2t)^\ell\) for \(t\ge1\) by the Legendre integral. The root limit for \(M_\ell\) gives a summable compact majorant. On a real tail, bound the Hankel inverse-radius polynomial termwise at a fixed positive lower radius, also after differentiation. An additional factor at most \(\ell+1\) is summable and gives \(s=O(1/r)\), \((\partial_r-ik)s=O(1/r^2)\). This verifies outgoingness of each translated series used above. [Finite Hankel formula](https://dlmf.nist.gov/10.49.E6) · [Spherical harmonic addition theorem](https://dlmf.nist.gov/14.30.E9)

Under \(r\mapsto-r\), one has \(\omega\mapsto-\omega\), \(Y_{\ell m}(-\omega)=(-1)^\ell Y_{\ell m}(\omega)\), and \(h_\ell^{(1)}(-z)=(-1)^\ell h_\ell^{(2)}(z)\). The sheet average therefore replaces \(h_\ell^{(1)}\) by \(j_\ell\). This is an entire Herglotz wave with smooth angular coefficients \(A_{\ell m}/(4\pi i^\ell)\) in centered coordinates by the plane-wave expansion. Real translation multiplies its angular density by a smooth phase. For an outgoing layer kernel \(e^{ikr}/(4\pi r)\), the sheet average is \(i\sin(kr)/(4\pi r)\). The spherical plane-wave average gives a smooth Herglotz density after integration against any finite compactly supported source measure. The original plane wave is unchanged in these averages.

## The sign characters of real centers

Take \(e=e_3\), put \(y=x+e/2\), \(q=y\cdot y\), and set \(u=y_1+iy_2,\ v=y_1-iy_2\). The quartic is
\[
 y_3=L(q)=-q^2+\beta q-\gamma,\qquad uv=J(q)=q-L(q)^2,\qquad
 \beta=2c+3/2,\quad\gamma=(c+1/4)^2-1/4 .
\]
Its open part \(u\ne0\) is the smooth connected surface with independent complex coordinates \((q,u)\in\mathbb C\times\mathbb C^*\). A real off-axis patch is parametrized by real \((q,\varphi)\) with \(u=\sqrt{J(q)}e^{i\varphi}\) and \(J(q)>0\). This coordinate system complexifies locally with nonzero Jacobian. Such patches occur on both real walls since the original radial functions vary strictly with latitude. Vanishing on a real patch gives a complex zero germ by one-variable identity successively in the two coordinates.

For center offset \(b=a-a_*\), the squared distance is
\[
 Q_b=q-2b_3L(q)+|b|^2-(b_1-ib_2)u-(b_1+ib_2)J(q)/u .
\]
Delete all finitely many center distance divisors. The remaining surface is path connected: across overlapping coordinate balls, choose free intermediate points and join along complex lines with detours around the discrete zeros of the finite product of radicands. Each \(Q_b\) gives a sign character on based loops by the parity of its winding. If the center is nonaxial, the large \(u\)-circle at fixed generic \(q\) sees a simple pole at \(u=\infty\) and odd winding. For \(b=0\) the radicand is \(q\) and has odd winding about zero. For \(b=(0,0,h)\) with \(h\ne0\),
\[
 Q_b=2h q^2+(1-2\beta h)q+2\gamma h+h^2,\qquad
 \operatorname{disc}_q Q_b=(1-2h)\bigl(1-(8c+4)h+4h^2\bigr).
\]
A simple root has an odd loop, with other divisors avoided by choosing the loop radius and the other coordinate. A double root makes \(Q_b\) a square up to a nonzero constant, so its character is even on every loop. Consequently only the three nonzero axial offsets solving the discriminant equation can have even character.

Choose one based loop for each element of the finite image of the simultaneous sign characters. Continue the wall-zero germ around those loops and average the resulting zero germs. Each nontrivial character is odd on exactly half of this group whether or not the characters are independent. So each odd center contributes only its entire Herglotz part, while each even center retains the original outgoing germ. For the singleton \(a_*\) this already makes a traveling wave plus a smooth Herglotz correction vanish on a closed wall, which the [opposed-atom projection theorem](opposed-atomic-projection.md) excludes. The argument below also excludes the mixed case.

## A complex tail of the averaged germ

On either original-radius branch take
\[
 x_3=c\pm r-r^2,\qquad x_1+ix_2=\lambda r^2,\qquad
 x_1-ix_2=(r^2-x_3^2)/(\lambda r^2).
\]
Choose a real unit \(\alpha\perp d\) with \(V_3\ne0\), where \(V=\alpha-id\). When \(d_3=0\) take \(\alpha=e\). The vector \(V\) is null. Set \(r=\zeta t\), \(t\to+\infty\), with \(\zeta^2=-V_3\) and \(\lambda=(V_1+iV_2)/\zeta^2\ne0\). Then \(x(t)=t^2V+O(t)\). This tail is reachable in the open chart from the averaged germ by a path avoiding the retained center divisors. For each even center \(a=a_*+he\) with \(h\ne0\),
\[
 (x-a)\cdot(x-a)=2h r^2+O(r).
\]
Thus each continued square root \(r_a\) has modulus comparable to \(t\) on either sheet and \(|x-a|=O(t^2)\) in Hermitian norm. The Hankel-angular majorant above has a bounded geometric base in \(\ell\), since \(|\omega|/|r_a|=|x-a|/|r_a|^2\) is bounded. The retained outgoing terms are \(O(e^{C_k t}/t)\).

In contrast \(|e^{ikd\cdot x(t)}|=\exp(kt^2+O(t))\). Write \(I_t=\operatorname{Im}x(t)=-t^2d+O(t)\). The excess in the isotropic exponential bound is bounded:
\[
 |I_t|+d\cdot I_t=
 \frac{|I_t-(d\cdot I_t)d|^2}{|I_t|-d\cdot I_t}=O(1).
\]
After division by the incident modulus the Herglotz integrand has modulus at most \(C_k|g(\omega)|\) for its smooth density \(g\), and tends to zero at every \(\omega\ne d\) since \(k(d-\omega)\cdot I_t\to-\infty\). Dominated convergence makes the whole divided Herglotz correction tend to zero. All retained outgoing corrections likewise vanish after division, which contradicts the zero germ on the tail. This completes the finite-puncture proof.

## Stability for actual layer sources in small clusters

For any fixed center tuple and direction choose the real seed patch away from all centers, and finitely many based loops realizing their sign group. The compact loops have positive radicand margins, so those sign vectors persist for every source in a sufficiently small ball around its assigned center. Split a finite source measure into its cluster parts, merging repeated centers if needed. The continued source integral exists uniformly on the compact loops and nearby chart pieces because the radicands have a positive modulus lower bound. The average replaces all odd layers by entire smooth Herglotz waves. The even layers retain their original outgoing germs.

For sources near an even center the leading coefficient \(2h\) in the squared-distance tail stays away from zero. The elementary layer kernel is \(O(e^{C_k t}/t)\) on either sign uniformly there. Join the seed to a sufficiently far point on the tail by a compact stem avoiding the even-center divisors, and shrink the source balls to preserve the radicand margin along it. For nearby \(d'\), choose \(\alpha(d')\) as the normalized projection of \(\alpha\) on \(d'^\perp\). The null direction still has nonzero third component, so the tail parameters and its initial endpoint vary continuously. A short terminal connection to the perturbed endpoint preserves all margins, as does continuity of the leading even-center coefficients. The geometric choices are independent of \(k\). A finite subcover of \(B^N\times S^2\) now gives a common positive radius, taking the smaller bound for the two walls. Each divided correction still tends to zero for the fixed finite measure, whatever its size.

For a strict contained match the inner physical total field vanishes on the corresponding quartic wall by Rellich and continuation. Its actual single-layer representation with the physical normal measure is therefore covered by this exclusion. Spatially extended source supports and unrestricted matching remain open.
