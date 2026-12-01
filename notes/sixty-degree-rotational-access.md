# The sixty-degree quartic test on two local rotational bands

Let \(D,\widetilde D\) be bounded smooth sound-soft obstacles with connected exteriors. Suppose their walls and their respective exterior sides are rotationally invariant in a full tube about the same circle \(\rho=R>0,\ z=z_0\). Take \(R>1\) to be the physical root of \(12(R^3-R)^2=1\). Assume the open outward wedge between their meridian arcs in this tube meets the unbounded common exterior. Its lift to three dimensions is connected, so the whole wedge belongs to that exterior.

In coordinates \(x=\rho-R,\ y=z-z_0\), use the real-coefficient chart \(x+iy=\psi(\zeta)\) of the [exact sixty-degree quartic certificate](quartic-sixty-degree-jet-certificate.md). Assume the two arcs have the same angular jets as the two quartic arcs, namely
\[
 \varphi_\pm(\ell)=\pm(\pi/6+\beta\ell^6)+O(\ell^7),
 \qquad \ell=|\zeta|,
 \qquad
 \beta=\frac{81}{512}(1560R^5-1323R^3+177R)>0 .
\]
Then \(D,\widetilde D\) give different full complex far fields for every \(k>0\) and every single real plane-wave incident direction. Outside the tube both walls may be asymmetric. Only the local common wedge needs to be exposed.

## Local Fourier modes and the high-order sign

Suppose the data match and let \(u\) be the physical reference total. Rellich and continuation identify the totals on the lifted wedge. On full circles on the first physical side of the tube define the \(m\)-th azimuthal coefficient \(u_m\) by integrating against \(e^{-im\phi}/(2\pi)\). Both faces of the wedge have zero coefficients, by the homogeneous Dirichlet condition on the reference wall and by the common field limit on the second wall. The latter is in the closure of the first physical side. The coefficients are smooth there up to the first wall because the first side is rotational in the entire tube. This uses genuine full wall bands, as in the [orthogonal local-band argument](annular-crossing-without-global-rotations.md).

Multiplication by \(\sqrt{\rho}\) followed by pullback through \(\psi\) gives a planar equation with potential
\[
 Q_m=|\psi'|^2\left[k^2+\frac{1/4-m^2}{(R+\Re\psi)^2}\right].
\]
If \(u_m\) is nonzero on the wedge, one of its real quadratures is nontrivial. Multiplying this real quadrature of \(u_m\) by \(\cos(m\phi)\) gives a real three-dimensional Helmholtz solution on the first side of the tube. It vanishes on the first wall. Its harmonic lift in one more coordinate, obtained by multiplying by \(e^{kt}\), has finite order at a rim point by the local homogeneous Dirichlet expansion. Hence the chosen meridian quadrature also has finite order, preserved by the gauge and conformal change. [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

Its leading harmonic has one fixed reflection parity and a one-dimensional leading line at each admissible degree. Indeed the two tangent values at \(\pm\pi/6\) require the cosine when \(n\equiv3\pmod6\) and the sine when \(n\equiv0\pmod6\), for positive \(n\). Reflect and project its finite Taylor jet to that parity. The potential is reflection-even, and the reflected arc differs from its counterpart by \(O(\ell^8)\) in Cartesian chart coordinates. The degree-\(n\) jet changes under this error by \(O(\ell^{n+7})\), so the projection preserves both zero boundary equations through order \(n+6\). It retains the leading harmonic. The [degree-six recurrence](sixty-degree-meridian-resonance.md#the-degree-six-recurrence) therefore gives
\[
 \lambda(X-1)(X-4)
   =\frac{D_m}{32}(X-4)+\frac{E_m}{10}(X-1)-J_m,\qquad
 X=(n+3)^2,\quad
 \lambda=2\beta/\sqrt3,\quad
 J_m=(8U_mB_m+V_m^2)/256 .
\]
Here \(U_m,V_m,B_m,D_m,E_m\) denote the same five angular coefficient rows as in the quartic table. If a row in that table has value \(a k^2+b\), its value here is \(a k^2+q b\) with \(q=1-4m^2\).

Write \(H_m=D_m/32+E_m/10\), the slope of the right-hand side as a polynomial in \(X\). Its coefficient of \(q\) is
\[
 H_0^{\rm stat}
   =\frac{4860R^2-3105}{1024}>0 .
\]
For the intercept, the coefficient of \(q^2\) in \(J_m\) is \((8U_0^{\rm stat} B_0^{\rm stat}+(V_0^{\rm stat})^2)/256>0\), since \(U_0^{\rm stat}=1/(4R^2)>0\) and \(B_0^{\rm stat}=27R^2/2-27/4>0\). These signs are exact consequences of \(R>1\) and the coefficient table. At a fixed \(k\), as \(|m|\to\infty\), the slope \(H_m\) tends to \(-\infty\) and the intercept \(-D_m/8-E_m/10-J_m\) tends to \(-\infty\). Thus the right-hand side is negative for all \(X\ge0\) when \(|m|\) is sufficiently large. The left-hand side is positive for every admissible \(n\). Hence every sufficiently high azimuthal coefficient vanishes on the common wedge.

## Transfer to the full exterior

Let \(L=x_1\partial_{x_2}-x_2\partial_{x_1}\) in coordinates about the axis. For some \(M\ge0\), the operator \(\prod_{m=-M}^M(L-im)\) annihilates \(u\) on the open wedge by the finite Fourier spectrum. It commutes with \(\Delta+k^2\), so unique continuation gives the same identity in the connected reference exterior. In particular every far full circle has only the modes \(|m|\le M\). The argument uses Cartesian differentiation inside the open exterior, so no path of full exterior circles from the wedge to infinity is required.

If the incident direction has a nonzero transverse part, along circles of fixed \(\rho>0\) with \(z\to+\infty\) the demodulated total tends uniformly in angle to \(e^{ik\rho |d_\perp|\cos(\phi-\phi_d)}\). The outgoing correction is \(O(1/|z|)\). The limiting profile cannot have a finite Fourier spectrum since, expressed in \(t=e^{i(\phi-\phi_d)}\), it is \(\exp(ik\rho |d_\perp|(t+t^{-1})/2)\), with an essential singularity at \(t=0\).

For axial incidence the globally defined real differential operator \(\prod_{j=1}^M(1+L^2/j^2)\) isolates the angular mean both on the wedge and on all sufficiently distant circles. It produces a Helmholtz solution in the reference exterior, and its real and imaginary parts are independent there: a relation propagates to the far zone, where axial sequences with incident phases \(1\) and \(i\) force both coefficients to vanish. Near the rim it is \(u_0\). Every nonzero real combination of its two quadratures has a nonflat jet on the wedge by continuation and the boundary finite-order argument. At \(m=0\) the [exact arithmetic elimination](quartic-sixty-degree-jet-certificate.md#two-distinct-integer-degrees-are-impossible) permits at most one integer leading degree at the fixed \(k\). Its leading space is a real line, so a nonzero real combination of the two independent quadratures cancels the leading term and gives a second degree. This contradicts the elimination.

## Direct mean argument with full-circle access

A shorter alternative uses only the mean when the projected wedge belongs to the component, containing the distant region, of the meridian set of full exterior circles of \(D\). This set is open for \(\rho>0\) by compactness of each circle. The mean solves the axisymmetric equation there and the mean incident wave is \(J_0(k\rho|d_\perp|)e^{ikd_z z}\), where the azimuthal integral defining \(J_0\) is entire and \(J_0(0)=1\).

If \(d_z\ne0\), use two phase sequences on a fixed far cylinder with \(J_0(k\rho|d_\perp|)\ne0\). If \(d_z=0\), a real linear relation between the quadratures first forces the coefficient of the real part to vanish, by the nonzero real incident limit along such a cylinder. The mean scattered field would then be real and outgoing outside a containing sphere, because averaging preserves Sommerfeld radiation there. A real outgoing Helmholtz field is zero by Rellich, since the imaginary part of its Sommerfeld condition gives \(o(1/|x|)\) decay. Continuation on the full-circle component would make the mean total equal to the incident \(J_0\) all the way to the wedge. Its zero trace along the reference arc is impossible because the tangent has nonzero \(\rho\)-component and this analytic \(J_0\) is nonzero as a function. Thus the mean quadratures are independent at every incidence under this additional access condition, and the same \(m=0\) elimination excludes the match directly.
