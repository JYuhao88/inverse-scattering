# A complex wall loop forces a nonradiating standing quadrature

Let \(D\Subset O\) be strictly nested smooth sound-soft solids with connected exteriors and connected outer wall \(\Gamma_o\). Fix \(k>0\) and a real standing incident wave \(I=\cos(kz)\) or \(I=\sin(kz)\). At a putative far-field match write \(u\) for the common physical total field on the outer exterior and its continuation as the inner total field. Write \(g_i=\partial_{\nu_i}u|_{\Gamma_i}\), where \(\Gamma_i=\partial D\) and \(\nu_i\) points out of \(D\). Work with the analytic outer wall. At an actual strict match this analyticity follows by applying the smooth analytic-graph theorem to the nontrivial physical inner field near the outer wall. [Analyticity of a matching wall](analytic-boundary.md)

Suppose there is a connected complexified outer-wall chart, or compatible chain of charts on its normalization, with a closed loop \(\gamma\) starting and ending at the same ordinary real wall germ. Each point of the loop, including the base, has a chart in which the real wall embeds as a maximally real slice at ordinary real points. For a surface of revolution and axial data one can instead use only the complexified meridian curve, with an ordinary real meridian arc at the base. Let \(X(\gamma(t))\) be the complex spatial parametrization. Require that
\[
 Q_y(t)=(X(\gamma(t))-y)\cdot (X(\gamma(t))-y)\ne0
                 \qquad(t\in[0,1],\ y\in\Gamma_i) ,                 \tag{1}
\]
with bilinear dot product, and that each nonzero loop \(Q_y\) have odd winding about zero. If the inner wall is connected it suffices to verify the winding for one source point, since it is locally constant in \(y\) under (1). Starting at an ordinary real off-axis meridian arc avoids any need for a normalization at an axial pole.

**A match then forces the real physical standing quadrature to be nonradiating and to extend to an entire Dirichlet eigenwave on both solids.** In particular it requires a solid Dirichlet eigenvalue at \(k^2\) in this parity for each solid. At exact shell multiplicity two in the standing sector, the physical radiating trace map of that sector has rank exactly one.

## Following the physical layer

Let \(S_i^+\) and \(S_i^-\) use \(e^{\pm ikr}/(4\pi r)\) with the positive physical distance \(r\) on real space. The physical representation and the outer zero trace give \(S_i^+g_i=I\) on \(\Gamma_o\). The integral in the outer wall chart is holomorphic near the real base and equals the holomorphic restriction of \(I\) there by the identity theorem. Continue the square root of \(Q_y\) from its positive real value along \(\gamma\). Condition (1) is uniform by compactness of \([0,1]\times\Gamma_i\). Small overlapping chart neighborhoods give jointly continuous roots and locally uniform bounds for the kernel and its derivatives in the wall variables. Thus the integrated layer continues on these charts, and the identity with \(I\) continues with it. [Holomorphy of the parametrized layer integral](../InverseScattering/HolomorphicLayer.lean)

Odd winding changes the sign of the square root for every source. The outgoing kernel consequently returns as the **negative** incoming kernel. Since the incidence is entire and single-valued, after the loop one obtains
\[
                           -S_i^-g_i=I
                  \qquad\text{on a real open outer-wall germ}.      \tag{2}
\]
In the axial setting an open meridian arc suffices because rotating produces an open wall patch on which the equality holds. Both sides of (2) are real analytic as functions restricted to \(\Gamma_o\), since the two walls are strictly separated and the outer wall is analytic. Connectedness propagates (2) to every outer wall point.

Conjugating the original identity on \(\Gamma_o\) gives \(S_i^-\overline{g_i}=I\) there because the standing incident wave is real. Adding to (2) in the form \(S_i^-g_i=-I\) yields \(S_i^-(2\,\operatorname{Re}g_i)=0\) on \(\Gamma_o\). Incoming exterior uniqueness for \(O\), followed by continuation in the connected inner exterior, gives \(S_i^-\operatorname{Re}g_i=0\) throughout the latter exterior. Conjugating again shows that \(S_i^+\operatorname{Re}g_i=0\) there as well. This is nonradiation of the actual real physical density on the inner wall.

It follows from \(u=I-S_i^+g_i\) that its real part on the inner exterior agrees with the entire Helmholtz wave
\[
 \operatorname{Re}u=I+\operatorname{Im} S_i^+(\operatorname{Im}g_i)
      = I+H_h,\qquad
 h(\omega)=\frac{k}{16\pi^2}
      \int_{\Gamma_i}e^{-ik\omega\cdot y}\operatorname{Im}g_i(y)\,dS_y .
 \tag{3}
\]
Here \(H_h(x)=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,d\omega\). The normalization in (3) follows from the spherical average \(\int_{S^2}e^{ik\omega\cdot x}\,d\omega=4\pi\sin(k|x|)/(k|x|)\). The smooth Herglotz density cannot remove the nonzero standing atom. The entire wave therefore gives a nontrivial restriction to each solid by unique continuation. It vanishes on both walls by continuity, with the same rotation and mirror parity as the incident wave when those symmetries hold. Interior Green's identity on \(O\) against every plane wave gives zero far field of the outer normal trace of (3).

The imaginary quadrature must radiate on the outer wall. If it did not, both real and imaginary parts of the outgoing amplitude would vanish in the sense of the two real trace sources, forcing the physical scattered field to be zero by Rellich. The real standing wave itself cannot vanish on the boundary of a bounded open solid, since a horizontal line through any interior point with nonzero standing value has that same value on exiting its solid. The two physical quadratures are independent in the shell at a match. For example a relation makes the entire standing term vanish at infinity unless it involves only the imaginary quadrature. If the imaginary quadrature vanished everywhere, the real scattered field would be both incoming and outgoing and therefore zero. Hence at exact double the real and imaginary quadratures are a basis and the radiating rank is precisely one. [Two-wall radiation and the solid spectral kernel](interface-spectral-budget.md) · [The physical finite-source quotient](finite-source-quotient.md)

## An exact scattering eigenphase requirement

Use the far-field convention \(S_j=\mathbf1+i\kappa F_j\), \(\kappa=k/(2\pi)\), for each solid \(j=i,o\). Write \(f\) for the axial standing atomic density and \(A=F_i f=F_o f\ne0\) for its common amplitude. With \(\mathcal C h(\omega)=\overline{h(-\omega)}\), the standing atom has \(\mathcal C f=f\). Nonradiation of the real density proves \(\mathcal C A=-A\), because the angular transform of each real trace is fixed by \(\mathcal C\). Reciprocity \(F_j^*=\mathcal C F_j\mathcal C\) gives \(F_j^*f=-A\). The optical relation \(F_j-F_j^*=i\kappa F_j^*F_j\) then gives
\[
                 F_j^*A=-\frac{2i}{\kappa}A .
\]
All these compositions are valid on the atom because the far-field amplitudes and the operator kernels are smooth. The operators \(F_j\) on \(L^2(S^2)\) are normal by the unitarity of \(S_j\), so \(F_j A=(2i/\kappa)A\). In particular
\[
                         S_i A=S_o A=-A.                         \tag{4}
\]
The measured amplitude itself is a common smooth scattering eigenvector of exact eigenphase \(-1\). This is stronger than simply requiring both solids to resonate. In a mirror setting it must hold in each sector. For a fixed smooth solid the positive frequencies with this eigenphase are locally finite. The operator \((S_j(k)+\mathbf1)/2=\mathbf1+(ik/(4\pi))F_j(k)\) is compactly perturbed identity and analytic locally about every nonnegative real frequency. The free-space combined-field equations give the analytic dependence and give a bounded \(F_j(k)\) near zero by using a fixed real nonzero coupling. Thus the operator is invertible near zero, and analytic Fredholm theory applies on the connected union of the local continuation neighborhoods. [Scattering normalization and optical identity](resonant-scattering-channel.md#time-reversal-and-the-non-scattering-overlap) · [Analytic combined-field inverse](relative-factorization.md#a-bounded-interface-operator-at-resonance)

As a concrete spectral check, a three-dimensional ball has no positive frequency with both a solid Dirichlet eigenvalue and scattering eigenphase \(-1\), even in different angular orders. For \(b=ka>0\), where \(a\) is the ball radius, these conditions require \(j_\ell(b)=0\) and \(y_m(b)=0\): the scattering multiplier in degree \(m\) is \(-h_m^{(2)}(b)/h_m^{(1)}(b)\). At such a point \(h_\ell^{(1)}/h_\ell^{(2)}=-1\) and \(h_m^{(1)}/h_m^{(2)}=1\). When the orders agree the Wronskian gives the contradiction. For distinct orders the quotient of these two Hankel ratios is rational over \(\mathbb Q(i)\), since the exponential phases cancel in the exact finite Hankel formulas. This quotient is nonconstant: the \(1/b\) coefficient relative to its limit at infinity is \(i[\ell(\ell+1)-m(m+1)]\). Equality of the quotient to \(-1\) would therefore make \(b\) algebraic, while either individual Hankel ratio then gives algebraic \(e^{2ib}\), contrary to Hermite–Lindemann. The compact-band noncoexistence persists under small smooth deformations of the ball by Dirichlet eigenvalue continuity and operator-norm continuity of \(F_j(k)\). In this application ball uniqueness is already known. The phase and solid-spectrum tests in (4) apply to general obstacles under the accessible-loop hypothesis. [Spherical Hankel formulas and Wronskians](https://dlmf.nist.gov/10.49.E6) · [Spherical Bessel Wronskian](https://dlmf.nist.gov/10.50.E1)

## Scope and a geometric check

For a **traveling** plane wave the [opposed-atom projection theorem](opposed-atomic-projection.md#complete-exclusion-under-an-accessible-odd-winding-loop) now excludes every match admitting this loop, at any multiplicity and without a mirror assumption. [Small inner obstacles near an arbitrary analytic outer patch](opposed-atomic-projection.md#inner-obstacles-localized-near-a-wall-point-are-excluded-at-all-frequencies) give a geometric application. For a single **standing** wave the following weaker tests remain relevant. The same loop works for both mirror standing waves when it is determined purely by the nested geometry. Thus a loop of this type, together with either a missing solid eigenvalue in one parity or a physical rank-two certificate in one parity, excludes a single axial traveling-wave match. Without the loop, or with both solid resonances and rank one, this argument gives no exclusion. In particular it does not assume that the continued layer is single-valued on an arbitrary complexified wall.

An elementary situation realizing the loop is a circular outer torus with meridian \((\rho-R)^2+z^2=b^2\) and \(R>b>0\), when every equatorial inner source has cylindrical radius strictly less than \(R\). Use \(w\in\mathbb C^*\) with \(\rho=R+b(w+w^{-1})/2\) and \(z=b(w-w^{-1})/(2i)\), based at \(w=1\). For a real source \(y\), its distance polynomial on the azimuth-zero meridian is
\[
 Q_y(w)=C_y+b(R-y_1+iy_3)w+b(R-y_1-iy_3)/w,\qquad
 C_y=(R-y_1)^2+y_2^2+y_3^2+b^2 .
\]
On the positive real \(w\)-interval from \(1\) toward \(0\), its imaginary part is nonzero if \(y_3\ne0\) and \(w<1\). If \(y_3=0\) the real part is positive by \(y_1<R\). The coefficient \(R-y_1-iy_3\) is uniformly separated from zero on the compact source wall. On a sufficiently small circle \(|w|=\epsilon\) the \(1/w\) term dominates uniformly, giving winding \(-1\) for every source. The stem from \(1\) to \(\epsilon\) followed by the small circle and reversed stem therefore satisfies (1). For this circular example there is already an independent all-frequency exclusion by an equatorial section test. The present loop criterion applies to general accessible loops and does not require an escaping tail. [Elliptic ring sections and the focal-disk test](elliptic-wall-sections.md#equatorial-sections-of-ring-tori)

One cannot replace the outer-wall loop by a real-exterior-based loop that avoids the source cones of **both** walls and give the two layers different signs by that device. For \(X=p+iq\), the real incidence set \(Q_y(X)=0\) is the circle with center \(p\), radius \(|q|\) and plane perpendicular to \(q\), degenerating to the point \(p\) at \(q=0\). Along a path these compact connected sets vary continuously, including at that degeneration. If they start at a point outside \(O\) and never meet \(\Gamma_o\), they stay outside \(O\). Consequently \(Q_y\) stays nonzero for every \(y\in\overline O\). For connected \(\overline O\), the winding is constant throughout \(\overline O\), including both source walls. The differing-sign argument from common-exterior data therefore cannot arise in that domain of the integral representation.

[WallLoopRadiation](../InverseScattering/WallLoopRadiation.lean) verifies the sign change from Mathlib’s circle winding number and an angle lift, the resulting outgoing-to-incoming kernel sign, and the algebra from the optical and inverse-scattering identities to the eigenphase in (4). Existence of an accessible complex wall loop and the physical layer continuation remain geometric and PDE inputs.

For a traveling plane wave, a [separate patch-rank and scattering-phase argument](traveling-layer-trace-rank.md) treats partial sign changes for several connected source supports under an admissible complex wall loop.
