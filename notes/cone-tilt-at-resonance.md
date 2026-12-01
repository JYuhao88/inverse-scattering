# Cone tilt at an axial shell resonance

Let \(D_i\Subset D_o\) be bounded smooth sound-soft solids with connected exteriors, invariant under rotations about the same \(z\)-axis and under \(z\mapsto-z\). Take the origin on the mirror plane and the axis. Write \(\rho=\sqrt{x^2+y^2}\), \(k>0\), and let \(d(t)=e_z\cos t+e_x\sin t\) be the tilted direction. All far fields below are complex amplitudes at this fixed \(k\). Let \(m_E,m_O\) be the real dimensions of the axisymmetric, equatorially even and odd eigenspaces of the Dirichlet shell at \(k^2\).

## The second cone derivatives

Averaging the incident plane wave around the axis gives
\[
  e^{ikz\cos t}J_0(k\rho\sin t).
\]
Its real even and real odd standing inputs are \(\cos(kz\cos t)J_0(k\rho\sin t)\) and \(\sin(kz\cos t)J_0(k\rho\sin t)\). Let \(I_E=\cos(kz)\), \(I_O=\sin(kz)\). Their second derivatives at zero are
\[
\begin{aligned}
 J_E&=kz\sin(kz)-\tfrac12 k^2\rho^2\cos(kz),\\
 J_O&=-kz\cos(kz)-\tfrac12 k^2\rho^2\sin(kz).
\end{aligned}
\]
Rotational covariance identifies the far field of the cone-averaged source with the azimuthal average in the receiver variable of the far field for \(d(t)\). The even receiver projection gives the even-input response. The odd projection divided by \(i\) gives the odd-input response. At fixed \(k\), the outgoing exterior solution and far-field maps are continuous linear maps of the prescribed Dirichlet data on the wall. They commute with these averages and with tilt derivatives. In particular \(J_E,J_O\) are entire Helmholtz inputs, even and odd respectively. [Colton–Kress, exterior scattering](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf), [boundary-value conventions](uniqueness.md), [Lean monotonicity and upper-axis test](../InverseScattering/ConeTiltEnvelope.lean)

## Non-scattering injectivity of the two inputs in each parity

For either parity \(s\), a real combination \(\alpha I_s+\beta J_s\) vanishing on the whole boundary of a nonempty bounded smooth solid must have \(\alpha=\beta=0\). If \(\beta=0\), a nonzero input has zeros on isolated horizontal planes, and these planes cannot contain the entire boundary of a bounded solid. For example, in each nonempty interior horizontal slice, a horizontal ray has a boundary point at the same height.

Suppose \(\beta\ne0\) and take a point at maximal wall height \(z_*>0\), reflecting the solid first if it lies in the nonpositive half-space. Reflection preserves the boundary-zero condition by parity. In the even case \(\cos(kz_*)=0\) leaves the nonzero term \(\beta kz_*\sin(kz_*)\), and in the odd case \(\sin(kz_*)=0\) leaves \(-\beta kz_*\cos(kz_*)\). Near \(z_*\) the wall equation therefore reads \(\rho^2=f(z)\), where
\[
 f_E(z)=\frac{2}{k^2}\left(\frac{\alpha}{\beta}+kz\tan(kz)\right),
 \qquad
 f_O(z)=\frac{2}{k^2}\left(\frac{\alpha}{\beta}-kz\cot(kz)\right).
\]
Both are strictly increasing for \(z>0\) where defined. In the respective derivative numerators, \(w+\sin w\cos w=\int_0^w 2\cos^2 v\,dv\) and \(w-\sin w\cos w=\int_0^w 2\sin^2 v\,dv\) are strictly positive for \(w=kz>0\).

At a highest point off the axis the gradient of \(\rho^2-f(z)\) has a nonzero horizontal component. Since the wall is smooth and locally contained in this regular level set, its tangent plane equals the level tangent plane, whereas maximal height requires the horizontal tangent plane. At a highest point on the axis, \(f(z_*)=0\), so strict increase precludes wall points with \(z<z_*\) in a small neighborhood. At height \(z_*\) the same equation permits only the axis point. This contradicts the local existence of a two-dimensional wall patch.

A zero scattered far field gives a zero scattered field in the connected exterior by Rellich. Thus it gives an incident input vanishing on the entire wall. The outgoing scattered-field map is consequently injective over \(\mathbb R\) on each two-input span above.

## Independent real shell modes

Fix a parity \(s\) and suppose that the two solids match for \(I_s\) and \(J_s\). This follows, for example, from a full axial match and the vanishing of the second cone-averaged mismatch in parity \(s\). In both incidences Rellich and exterior continuation make the inner total field vanish on the outer wall. The real and imaginary parts of the two inner total fields consequently lie in the same real axisymmetric shell eigenspace of parity \(s\).

Suppose a real linear combination of those four modes vanishes in the shell. By real unique continuation it vanishes in the whole inner exterior. The coefficient of each real part then vanishes: at a fixed \(z\) with \(I_s(z)\ne 0\), the incident real combination is a polynomial in \(\rho^2\) of degree at most one, with leading term from \(J_s\) when its coefficient is nonzero, and the real parts of the scattered fields decay as \(\rho\to\infty\). The remaining combination says that the outgoing scattered field of a real input in \(\operatorname{span}_{\mathbb R}\{I_s,J_s\}\) is real on the whole exterior. It is therefore also incoming and must vanish. Injectivity on the span gives zero coefficients for the imaginary parts as well. Hence the two matching incidences force
\[
 m_s\ge4.
\]
The same argument with \(I_s\) alone gives \(m_s\ge2\) at the axial match.

## Rates for physical tilt data

Let \(\Delta(t)\) be the full far-field difference for \(d(t)\), and \(\mathcal P_0\) the azimuthal receiver average, a contraction in \(L^2(S^2)\) and in the supremum norm. At an axial match \(\Delta(0)=0\). The function \(\mathcal P_0\Delta(t)\) is even in \(t\), since the change \(t\mapsto-t\) rotates the input direction by \(\pi\) about the common axis. The fixed-\(k\) data depend analytically on \(t\), as follows from the analytic dependence of the incident trace and the bounded linear exterior solution and far-field maps.

If at least one parity has dimension at most three, that parity of \((\mathcal P_0\Delta)''(0)\) is nonzero. Consequently, in either observation norm,
\[
 \|\mathcal P_0\Delta(t)\|=\Theta(t^2),
 \qquad
 c|t|^2\le\|\Delta(t)\|\le C|t|
\]
for sufficiently small nonzero \(t\), with positive constants allowed to depend on the fixed geometry and frequency. The full norm is \(\Theta(|t|)\) when \(\Delta'(0)\ne0\) and \(\Theta(t^2)\) when \(\Delta'(0)=0\). This applies in particular when both parities have multiplicities two or three, including exact \((2,2)\). It is a statement about complex coherent data under nearby directions.

## Higher even cone jets

For \(0\le j\le N\), let \(I_{s,j}\) be the \(2j\)-th cone derivative at zero in parity \(s\). As a polynomial in \(\rho^2\), it has degree \(j\) at any height with \(I_s(z)\ne0\), with leading coefficient
\[
 I_s(z)\frac{(-1)^j(2j)! k^{2j}}{4^j(j!)^2}.
\]
This follows from the power series of \(J_0\) since any \(z\)-factor derivative or any higher-order correction in \(\sin t\) contributes to lower radial degree. Hence those \(N+1\) incident inputs are independent by the horizontal-ray test. [DLMF, Bessel series](https://dlmf.nist.gov/10.2.E2)

If all their same-parity far-field differences vanish, let \(r_s(N)\) be the real rank of the inner scattered-field map on their real span. The real parts of the \(N+1\) totals supply \(N+1\) independent modes and have trivial intersection with the span of their imaginary parts, by the same polynomial-versus-decay test. The dimension of the latter span is \(r_s(N)\): its kernel consists of inputs whose outgoing field is real, which are exactly the non-scattering inputs. Thus
\[
 m_s\ge N+1+r_s(N)\ge N+3\qquad(N\ge1).
\]
Here \(r_s(N)\ge2\) follows from injectivity on the first two cone jets. The argument allows a non-scattering subspace among higher jets. For finite \(m_s\ge3\) at an axial match, some same-parity even cone derivative of order at most \(2(m_s-2)\) must detect the pair. For \(m_s=2\), the detecting order is exactly two in that parity.
