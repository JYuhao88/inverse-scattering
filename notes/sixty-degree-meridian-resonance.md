# The sixty-degree exterior opening of the pinching quartics

The reflected pinching pair is
\[
D_\pm(\epsilon)=\{(|x|^2-1)^2\mp2x_3<\epsilon\},\qquad 0<\epsilon\le1/4 .
\]
Its exposed outer equatorial rim has exterior opening \(\pi/3\) at the unique parameter
\[
                          4\epsilon(1+\sqrt\epsilon)=1/3 .
\]
At this parameter the two full complex far fields differ for every \(k>0\) and every individual real incident direction. This is a second exact exclusion beyond the [orthogonal parameter](orthogonal-quartic-fourth-resonance.md). The family geometry, including smooth connected exteriors and accessibility of the outer rim by outward rays, is established in the [pinching-overlap proof](bare-overlap-contact-ball.md#exact-separation-in-the-quartic-family-with-a-pinching-overlap). In its notation \(T=1/3\) gives \(\cos\theta=-1/2\) for the outward-normal angle, hence \(\omega=\pi-\theta=\pi/3\). Common-axis nonaxial illumination already separates the two shapes. [Borges–Lai, Theorem 3.1](https://arxiv.org/pdf/2005.01541#page=6)

## The degree-six recurrence

Consider a planar meridian equation \(\Delta v+Vv=0\) with real smooth reflection-even potential. In polar coordinates \(\zeta=r e^{i\varphi}\) write
\[
 V=A+a r\cos\varphi+r^2(b+c\cos2\varphi)
       +V_3+r^4(d+e\cos2\varphi+f\cos4\varphi)+O(r^5),
\]
where \(V_3\) is homogeneous of degree three. Suppose the Dirichlet arcs have angular expansions
\[
               \varphi_\pm(r)=\pm(\varphi_0+\beta r^6)+O(r^7),
                            \qquad \varphi_0=\pi/6.
\]
Work with a nonflat formal real solution jet of a fixed mirror parity, satisfying the equation and both zeros to the orders used here. Write \(H_j(\varphi)=\cos(j\varphi)\) in even parity and \(H_j(\varphi)=\sin(j\varphi)\) in odd parity, allowing signed integer \(j\). The first term, normalized to \(r^n H_n\), is harmonic. Its zero at \(\varphi_0\) forces \(n\equiv 3\pmod6\) in even parity or \(n\equiv0\pmod6\) in odd parity. In the latter case \(n\ge6\). At the boundary angle write \(h=H'_n(\varphi_0)/n\ne0\). For either parity,
\[
                         H_{n+j}(\varphi_0)=h\sin(j\pi/6).
\]

The terms of degrees \(n+1,n+2\) are \(0\) and \(-A r^{n+2}H_n/[4(n+1)]\), respectively. At these degrees the free parity harmonics have nonzero value on the tangent ray, and the walls still give zero there. At degrees \(n+3,n+4\), list only the terms which will contribute angular frequencies other than \(H_n\) to the later resonance:
\[
\begin{aligned}
 r^{-n-3}v_{n+3}&=D H_{n+3}+P_+H_{n+1}+P_-H_{n-1},\\
 r^{-n-4}v_{n+4}&=E H_{n+4}+Q_+H_{n+2}+Q_-H_{n-2}
                             +Q_0 H_n,\\
 P_+&=-\frac a{8(n+2)},& P_-&=-\frac a{16(n+1)},&
 D&=\frac{a n}{32(n+1)(n+2)},\\
 Q_+&=-\frac c{8(n+3)},& Q_-&=-\frac c{24(n+1)},&
 E&=\frac{c n}{12(n+1)(n+3)}.
\end{aligned}
\]
Here \(v_j\) denotes the homogeneous term of degree \(j\). These formulas follow from \(\Delta(r^pH_j)=(p^2-j^2) r^{p-2}H_j\) and \(2\cos(\ell\varphi)H_j=H_{j+\ell}+H_{j-\ell}\). The determined particular solutions have the displayed coefficients \(P_\pm,Q_\pm\). Requiring their sums with the homogeneous additions to vanish at \(\varphi_0\) gives \(D=-(P_+-P_-)/2\) and \(E=-Q_++Q_-\). The \(Q_0\) term will contribute only \(H_n\) at the last step.

At degree \(n+6\) divide the forcing for the Laplacian by \(-r^{n+4}\). Its coefficients at \(H_{n+4},H_{n+2},H_{n-2},H_{n-4}\) are
\[
\begin{aligned}
 U_{+4}&=AE+aD/2+f/2,\\
 U_{+2}&=A Q_++a(D+P_+)/2-Ac/[8(n+1)]+e/2,\\
 U_{-2}&=A Q_-+aP_-/2-Ac/[8(n+1)]+e/2,\\
 U_{-4}&=f/2 .
\end{aligned}
\]
Indeed these are the products of the four even-degree contributions \(A v_{n+4}\), \(a r\cos\varphi\,v_{n+3}\), \(r^2(b+c\cos2\varphi)\,v_{n+2}\), and the quartic potential times \(v_n\). The term \(V_3v_{n+1}\) vanishes and \(v_{n+5}\) does not enter. The remaining frequency \(H_n\) has zero value on the ray after taking its radial primitive. For even \(n=3\), \(H_{n-4}=H_{-1}\) is valid by \(\cos(-\varphi)=\cos\varphi\), with the same Laplace denominator.

The free harmonic \(H_{n+6}\) vanishes on the tangent ray. The leading term at the displaced angle contributes \(\beta n h\,r^{n+6}\); displacement of any higher term costs at least one more degree. At order \(n+6\), the four displayed angular frequencies contribute
\[
 -r^{n+6}\frac{\sqrt3}{2}h
 \left(\frac{U_{+4}}{4(n+5)}+\frac{U_{+2}}{8(n+4)}
       -\frac{U_{-2}}{16(n+2)}-\frac{U_{-4}}{20(n+1)}\right).
\]
Thus, after substitution and collection, with \(X=(n+3)^2\),
\[
 \boxed{\quad
       \frac{2\beta}{\sqrt3}(X-4)(X-1)
       =\frac f{10}(X-1)+\frac e{32}(X-4)-\frac{8Ac+a^2}{256}.
       \quad}                                                    \tag{1}
\]
In particular, for any fixed \(V\), \(\beta\ne0\) permits at most two leading degrees across the two parities. The identity also gives at most one degree if \(\beta=0\) and the right-hand side is a nonconstant affine polynomial, and no degrees if that polynomial is constant nonzero.

## Exact defect of the conformal meridian

At \(T=1/3\), put \(s=\sqrt\epsilon\), \(R=\sqrt{1+s}>1\), so \(sR=1/(2\sqrt3)\). In meridian coordinates \(x=\rho-R\), \(z=x_3\), a defining function of the upper solid's wall is
\[
 F(x,z)=((R+x)^2+z^2-1)^2-s^2-2z .
\]
Its gradient at the origin is \((2/\sqrt3,-2)\), and the wall has tangent \(x=\sqrt3 z\). Use a real-coefficient conformal change
\[
                   x+iz=\psi(\zeta)=\zeta+\sum_{j=2}^6 A_j\zeta^j .
\]
Its derivative at zero is one, and it commutes with the real reflection \(z\mapsto-z\). Evaluate \(F\) at \(\zeta=(\sqrt3+i)t\), whose polar radius is \(r=2t\) and angle is \(\varphi_0\). At step \(j=2,\ldots,6\), the coefficient of \(t^j\) in this composition is affine in \(A_j\), with multiplier
\[
 \frac{2}{\sqrt3}
       \left(\Re(\sqrt3+i)^j-\sqrt3\,\Im(\sqrt3+i)^j\right).
\]
These multipliers are nonzero for \(j=2,\ldots,6\) since the parentheses equal \(-2^{j+1}\sin((j-1)\pi/6)\). Determine \(A_j\) successively by setting the coefficient to zero. In the quotient with \(R^6=2R^4-R^2+1/12\) and \(\sqrt3=6(R^3-R)\), this triangular calculation gives
\[
\begin{aligned}
 A_2&=15R^5-21R^3+6R,\\
 A_3&=21R^4-\tfrac{39}{2}R^2+3,\\
 A_4&=\tfrac{225}{8}R^5-\tfrac{555}{32}R^3+\tfrac{75}{32}R,\\
 A_5&=\tfrac{711}{16}R^4-\tfrac{1473}{64}R^2-\tfrac38,\\
 A_6&=\tfrac{1503}{64}R^5+\tfrac{2223}{64}R^3-\tfrac{969}{32}R .
\end{aligned}
\]
For a direct check, write \(X(t)=R+\Re\psi((\sqrt3+i)t)\) and \(Z(t)=\Im\psi((\sqrt3+i)t)\). Convolve the coefficient sequences to get \(Q_j=[t^j](X^2+Z^2-1)\). The remaining coefficients are \([t^j]F=\sum_{\ell=0}^j Q_\ell Q_{j-\ell}-2[t^j]Z-\mathbf1_{j=0}s^2\). With the displayed \(A_j\) these vanish for \(j\le6\), and the seventh is
\[
                         F_7=\tfrac{6399}{2}-46008R^2+67068R^4.
\]
These identities use rational polynomial reduction only. [Exact arithmetic checker](../experiments/certify_quartic_sixty_degree_jet.py)

The angular derivative of the linear defining function along \(\varphi_0\) is \(-4r/\sqrt3\). Divide the transformed defining function by \(r\) and apply the implicit function theorem for the angle. Since \(t=r/2\), the upper branch has first angle defect
\[
 \beta=\frac{\sqrt3 F_7}{512}
       =\frac{81R}{512}(1560R^4-1323R^2+177)>0 .
\]
The two expressions coincide by the same quotient rule. Positivity follows from \(R^4\ge R^2>1\). The lower branch is its reflection. Thus the geometric coefficient in (1) is strictly nonzero for the actual walls.

## The two physical quadratures in each parity

Suppose the two shapes have identical full complex far fields for one axial wave. Reflection exchanges the domains, so covariance gives a match at the opposite axial direction too. By Rellich and linearity, the physical cosine and sine totals on the reference agree with those of the other solid on the unbounded common exterior. They are respectively even and odd under vertical reflection there. They therefore have the stated parity in their smooth exterior Taylor jets at the fixed exposed rim, and their common jets vanish on both meridian walls. Rotational covariance of each axial experiment makes each field independent of azimuth.

Each real standing incident wave has two independent real quadratures of its physical total, even on any open subset of the connected reference exterior. A real relation would hold everywhere by unique continuation. Along a far horizontal ray at a fixed nonnodal height the incident standing part is a nonzero real constant and the outgoing correction decays, forcing the coefficient of the real part to be zero. If the imaginary part vanished, the scattered field would be real and outgoing, hence zero by radiation uniqueness. The incident standing wave cannot vanish on the whole wall: take a horizontal line through a nonnodal interior height and follow it to a wall point at the same height. This proves independence. Every nonzero real combination of these two quadratures has finite order at the Dirichlet wall by the harmonic boundary lift. At this off-axis point a flat meridian jet of an azimuthally invariant field would give a flat spatial jet. [Boundary finite order, Kenig–Zhao Theorem 1.1](https://arxiv.org/abs/2107.06324)

For each total multiply by \(\sqrt{R+x}\) in the actual meridian to obtain
\[
 \Delta_2 v+\left(k^2+\frac1{4(R+x)^2}\right)v=0 .
\]
Pull back by \(\psi\). The resulting potential is
\[
 |\psi'(\zeta)|^2\left(k^2+\frac1{4(R+\Re\psi(\zeta))^2}\right).
\]
It is real and reflection-even, and has the same Taylor coefficients for both standing parities and both real quadratures at this \(k\). The formal jets meet (1), since equality on the open common wedge identifies their derivatives up to both smooth physical walls at the rim. No analytic continuation into an obstacle is needed.

In a fixed parity the leading harmonic line for a given admissible degree is one dimensional over \(\mathbb R\). If both independent quadratures have the same degree, a nonzero real combination cancels that term and has a strictly higher finite degree. Thus there must be at least two distinct admissible degrees **per parity**, in the disjoint classes \(n\equiv3\) and \(n\equiv0\pmod6\). Equation (1) permits at most two degrees in total because the geometric \(\beta\) is positive. This contradiction excludes an axial match at every positive frequency, regardless of multiplicity. Together with nonaxial uniqueness for the same-axis pair it proves the stated all-direction result at this parameter.
