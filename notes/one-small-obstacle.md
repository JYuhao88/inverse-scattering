# An explicit one-obstacle size criterion at a single frequency

**Update.** [Round twelve](audit-20261212/round-twelve-double.md) proves the same one-sided statement up to \(kR\le2\) by testing the second radial derivative at the farthest point of any matching wall. This note keeps the earlier proof and constants.

Let \(D\) be any nonempty bounded smooth sound-soft solid with connected exterior, contained in some ball of radius \(R>0\) in three dimensions. Fix any one unit plane-wave direction and \(k>0\). If
\[
                              kR\le\tfrac12 ,
\]
then **no distinct bounded smooth sound-soft obstacle with connected exterior has the same full complex far field** at this experiment. The comparison can have any location, shape and diameter. In a strictly nested pair this excludes the physical outer Neumann trace from the shell trace space even when both axisymmetric parity eigenspaces have dimension at least two. The proof obtains its own common containing ball from the actual scattered field of the small body. For the classical common-ball eigenvalue argument, see [Ikehata’s formulation of the Colton–Sleeman theorem](https://arxiv.org/abs/1912.05139).

The first calculation proves the criterion for \(kR\le1/4\) by one uniform angular bound. The last section proves \(kR\le1/2\) by using the exact first three angular multipliers.

Translate the containing center to zero, divide lengths by \(R\), and absorb the common constant incident phase into the two fields. Write \(k\) for the new dimensionless frequency and use \(R=1\) below. The argument confines any matching wall using the actual inner field, before estimating a hypothetical difference chamber.

## From the lifted Dirichlet energy to the observation sphere

Use \(s=2\), \(p(x)=e^{ikd\cdot x}\), and the real Lipschitz cutoff \(\chi=1\) on \(B_1\), \(\chi=2-r\) on \(1\le r\le2\), and zero beyond. On \(B_s\setminus\overline D\) put \(w=u_D^s+\chi p\), where \(u_D^s\) is the actual outgoing scattered field. Its zero boundary value permits \(H^1\) extension by zero across \(D\). On the enclosing sphere it agrees with \(u_D^s\). For functions of zero trace on the obstacle set
\[
 N(w)^2=\|\nabla w\|_{L^2(B_s)}^2+s^{-1}\|w\|_{L^2(\partial B_s)}^2.
\]
Integration of \(\operatorname{div}(x|w|^2)\) on the full ball and \(2s\|w\|_2\|\nabla w\|_2\le\|w\|_2^2+s^2\|\nabla w\|_2^2\) gives \(2\|w\|_2^2\le s^2N(w)^2\). Approximation gives this calculation for the zero extension in \(H^1(B_s)\).

Let \(a_k(v,w)=\int(\nabla v\cdot\overline{\nabla w}-k^2v\bar w)-\langle T_k v,w\rangle_{\partial B_s}\) on the punctured ball, where \(T_k\) is the exact outgoing spherical Dirichlet-to-Neumann map. Its degree-\(\ell\) multiplier has real part at most \(-1/s\): \(r^2|h_\ell^{(1)}(kr)|^2\) is a polynomial with nonnegative coefficients in \(r^{-2}\), up to a positive constant. Consequently \(\operatorname{Re}a_k(w,w)\ge(1-2k^2)N(w)^2\). Integration of the actual scattering equation gives \(a_k(w,w)=a_k(\chi p,w)\), since \(w\) is an admissible zero-wall test, even though \(u_D^s\) has nonhomogeneous boundary data. The lift has zero trace on the observation sphere, so its DtN term vanishes. Its squared norms on the punctured ball are bounded by the norms on the full ball,
\[
 \|\chi p\|_2^2\le4\pi\,13/15,\qquad
 \|\nabla(\chi p)\|_2^2\le4\pi(7/3+13k^2/15).
\]
Indeed \(\int_0^2\chi^2r^2dr=1/3+8/15\) and \(\int_1^2r^2dr=7/3\). In the complex norm the real cutoff derivative is orthogonal to the purely imaginary phase derivative. Cauchy–Schwarz and the ball inequality now give, with probability sphere measure \(d\omega/(4\pi)\),
\[
 H:=\|u_D^s(2\omega)\|_{L^2_{\rm prob}}
 \le \frac{N(w)}{\sqrt{8\pi}}
 \le \frac{\sqrt{7/3+13k^2/15}+\sqrt{26/15}\,k^2}
             {\sqrt2(1-2k^2)} < 7/5 .
\]
If \(N(w)=0\) the estimate is immediate. For \(0<k\le1/4\) the two numerator terms are bounded by \(25/16\) and \(1/10\), respectively, and the denominator exceeds \(6/5\). [Spherical DtN estimate](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze) · [DLMF spherical Bessel formulas](https://dlmf.nist.gov/10.49)

## A radius bound for every possible matching obstacle

For \(r\ge4\) the outgoing multiplier from \(s=2\) obeys
\[
 \left|h_\ell^{(1)}(kr)/h_\ell^{(1)}(2k)\right|
                  \le (2/r)e^{4k}\,2^{-\ell}.
\]
First use monotonicity of \(r|h_\ell^{(1)}(kr)|\) from radius \(4\) to \(r\). At radius \(4\) reverse the finite Hankel polynomial in \(1/z\) and factor out its leading term \(C_\ell z^{-\ell-1}\) in modulus. Coefficient \(j\) from that end, divided by the leading coefficient, has modulus \(2^j(\ell)_j/((2\ell)_j j!)\le1/j!\), with falling factorials. Thus at \(4k\) its upper bound is \(C_\ell(4k)^{-\ell-1}e^{4k}\). At \(2k\) the positive squared-modulus formula gives \(|h_\ell^{(1)}(2k)|\ge C_\ell(2k)^{-\ell-1}\), including degree zero. [Finite polynomial and positive square](outer-sphere-continuation.md#the-ball-field-on-the-complex-radius-cover)

The addition theorem on the probability sphere bounds each degree at a point by \(\sqrt{2\ell+1}\) times its \(L^2_{\rm prob}\) norm. Apply Cauchy–Schwarz over degrees to the outgoing expansion and use Parseval. Since \(\sum_{\ell\ge0}(2\ell+1)4^{-\ell}=20/9\), one obtains
\[
       |u_D^s(r\omega)|\le (2/r)e^{4k}(\sqrt{20}/3)H
                              <12/r\qquad(r\ge4).
\]
The final inequality follows from \(e<11/4,\ \sqrt{20}/3<3/2,\ H<7/5\). The physical total field has no zeros on or outside \(\partial B_{12}\), since its incident term has unit modulus.

If a matching comparison had a farthest wall point \(x\) with \(|x|\ge12\), the outward radial ray immediately beyond \(x\) would belong to the unbounded common exterior. Rellich gives equality of the total fields there. At \(x\), the sound-soft condition and continuity would give \(u_D(x)=0\). Hence every realizing comparison is strictly inside \(B_{12}\).

## The discrepancy chamber

For strict nesting, the inner total field restricts to a nonzero Dirichlet solution on the shell. Its Rayleigh quotient would be \(k^2\le1/16<(\pi/12)^2=\lambda_1(B_{12})\). The shell is contained in that ball and the Dirichlet gap excludes the match. [Physical shell mode and normal matching](shell-matching.md)

Here the outer trace space of a strict smooth shell is the image, under \(v\mapsto\partial_\nu v|_{\partial D_o}\), of its complex classical Dirichlet eigenspace at \(k^2\), with one-sided \(C^1\) boundary regularity. Use the same normal \(\nu\) directed from shell to exterior on both sides. If the prescribed exterior total-field derivative belonged to this space, paste the corresponding eigenfield inside the shell to the actual total field outside \(D_o\). The values are zero on both sides and the normal derivatives agree, so integration by parts across the smooth interface cancels both interface terms. The pasted function solves Helmholtz weakly, and elliptic regularity makes it a classical solution in the exterior of \(D_i\). Its inner wall is sound-soft and it is the given incident plane wave plus an outgoing correction. Exterior Dirichlet uniqueness identifies it with the physical inner total. Its far field would equal the outer one, already excluded under the size criterion. No parity dimension bound is needed for this implication.

For general distinct regular-open solids in \(B_{12}\), let \(G\) be the unbounded component of their common exterior and put \(K=\mathbb R^3\setminus G\). Then \(K\) is bounded and contains both obstacles. At least one solid, say \(D_j\), has a nonempty open chamber in \(\operatorname{int}K\setminus\overline{D_j}\). Indeed the other solid has an open point outside \(\overline{D_j}\) in at least one ordering, by regular openness. The boundary of such a component lies on \(\partial D_j\) or \(\partial K=\partial G\). At a point of \(\partial G\) outside \(\overline{D_j}\), sequences in \(G\) approaching the point and the other physical wall's zero data force \(u_j=0\). This gives continuous zero data everywhere on the chamber boundary. A nonzero field there follows by unique continuation in the connected exterior of \(D_j\) and the incident wave at infinity. The Dirichlet energy gap applies even to nonsmooth chambers, for example by compact positive-part tests on a nonzero real quadrature. The chamber closure is compactly contained in \(B_{12}\) since both walls are and any point beyond their maximal radius belongs to \(G\). This contradicts the same ball eigenvalue bound. [Local discrepancy-domain argument of Stefanov and Uhlmann](https://www.math.purdue.edu/~stefanop/publications/obst.pdf) · [Lean weak Dirichlet chamber gap](../InverseScattering/NodalChamberTruncation.lean)

## The half-wavenumber bound using three exact spherical multipliers

For \(1/4<k\le1/2\), keep the same unit containing ball, variational formulation and ball mass inequality. Use \(s=3/2\), with a harmonic lift in the annulus: \(\chi=1\) on \(r\le1\), \(\chi=(s/r-1)/(s-1)\) for \(1\le r\le s\), and zero outside. Direct radial integration gives \(\int_0^s r^2\chi^2dr=s/3=1/2\) and \(\int_0^s r^2|\chi'|^2dr=s/(s-1)=3\). The earlier test with \(\operatorname{Re}a_k(w,w)\ge(1-k^2s^2/2)N(w)^2\) yields
\[
 H=\|u_D^s(s\omega)\|_{L^2_{\rm prob}}
 \le\frac{\sqrt{3+k^2/2}+(3/4)k^2}{\sqrt{3/2}\,(1-9k^2/8)}
 <9/4 .
\]
Indeed \(H\le N/\sqrt{4\pi s}\); the mass term in the source bound is \(k^2(s/\sqrt2)\|\chi\|_2\). All these estimates also hold for \(0<k\le1/4\).

Set \(t=3s=9/2,\ b_\ell(z)=z|h_\ell^{(1)}(z)|,\ y=(ks)^2\le9/16\), and \(q_\ell=b_\ell(kt)/b_\ell(ks)\). The outward radial multiplier for \(r\ge t\) is bounded by \((s/r)q_\ell\). Here \(q_0=1\). For degrees \(1,2,3\) the squared reduced Hankel polynomials in \(x=z^{-2}\) are \(1+x,\ 1+3x+9x^2,\ 1+6x+45x^2+225x^3\), respectively. This gives
\[
 \begin{aligned}
 q_1^2 &= (y+1/9)/(y+1) &&\le 4/9,\\
 q_2^2 &= (y^2+y/3+1/9)/(y^2+3y+9) &&\le1/12,\\
 q_3^2 &= (y^3+2y^2/3+5y/9+25/81)/(y^3+6y^2+45y+225) &&\le1/100 .
 \end{aligned}
\]
The first bound follows from \(5y\le3\). For the next two, insert \(y=9/16\) in the numerators and retain just the last denominator term. For \(\ell\ge4\), the reversed polynomial estimate above gives \(q_\ell\le e^{9/4}3^{-\ell}<10\,3^{-\ell}\), using \(k t\le9/4\) and \(e<11/4\). Cauchy–Schwarz and the geometric-series tail now give
\[
 Q^2:=\sum_{\ell\ge0}(2\ell+1)q_\ell^2
 \le 1+3(4/9)+5/12+7/100+100\sum_{\ell=4}^{\infty}(2\ell+1)9^{-\ell}
 <1+4/3+5/12+7/100+1/6<(7/4)^2 .
\]
For the tail, shift \(\ell=4+j\); its unscaled sum is \((9\cdot9/8+2\cdot9/64)/9^4\). Therefore \(|u_D^s(r\omega)|\le sHQ/r<6/r\) on \(r\ge9/2\), by the same angular addition and Parseval argument. Every matching body is inside \(B_6\), and \(6k\le3<\pi\) excludes the discrepancy chamber. Restoring dimensions proves the \(kR\le1/2\) assertion. The constants and the sums of angular weights have [Lean checks](../InverseScattering/OneSmallObstacleBound.lean). [Angular transfer estimates](../InverseScattering/HarmonicReceiverTail.lean) · [Radial trace-mass inequality on smooth rays](../InverseScattering/RadialBallTraceEnergy.lean)

The corresponding [test using only the measured coefficients](measured-containing-balls.md) is \(M_c(9R/2)<4/3\) at some center \(c\) with \(kR\le1/2\). The estimate for the sum of the norms of the angular blocks gives \(M_c(9R/2)\le sHQ/t=HQ/3<21/16<4/3\) for each obstacle in the present size class. The data test can also be applied without presupposing such a small realization.

## Lean scope

The [physical comparison](../InverseScattering/OneSmallObstacleUniqueness.lean) starts with two actual sound-soft plane-wave fields on the two obstacles. A scattered modulus below one on a spherical exterior gives confinement by the [farthest wall point](../InverseScattering/FarthestWallConfinement.lean). Lean then constructs the difference chamber and applies the [sharp ball inequality in Cartesian volume](../InverseScattering/BallDirichletGap.lean) to prove obstacle equality. For \(kR\le1/2\) the explicit corollary uses the derived lifted-energy estimate for the physical trace and the outgoing spherical expansion with its individual degree bounds as inputs. The paper argument above supplies those inputs. The full theorem from only smoothness, sound-soft data and the size condition is therefore still a paper proof.
