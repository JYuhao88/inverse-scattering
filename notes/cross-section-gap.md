# Separating sound-soft obstacles by total cross section

Use the three-dimensional normalization \(u^s(r\omega)=e^{ikr}A_D(k,\omega;d)/r+O(r^{-2})\) for unit plane-wave incidence \(e^{ikd\cdot x}\). The total cross section is
\[
 \sigma_D(k,d)=\int_{S^2}|A_D(k,\omega;d)|^2\,dS_\omega
              =\frac{4\pi}{k}\operatorname{Im}A_D(k,d;d).
 \tag{1}
\]
Thus a strict cross-section inequality separates even the forward imaginary parts of the data. [Colton–Coyle–Monk, optical identity (4.7)](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf)

## Uniform high-frequency separation of strictly nested convex walls

Let \(D\) be bounded with a smooth strictly convex wall and everywhere positive principal curvatures. Put \(\Theta_D(d)=|\operatorname{proj}_{d^\perp}D|_2\). The convex diffraction asymptotics give
\[
 \lim_{k\to\infty}\sigma_D(k,d)=2\Theta_D(d),
 \tag{2}
\]
uniformly in \(d\) for this fixed obstacle. Here is a way to check the normalization and uniformity from the normal derivative. Write \(g_D=\partial_\nu u_D\) for the outward normal derivative of the **total** field. The outgoing Dirichlet layer representation gives
\[
 4\pi A_D(k,d;d)=-\int_{\partial D}e^{-ikd\cdot x} g_D(x;k,d)\,dS_x .
\]
Away from glancing the corrected Kirchhoff asymptotics yield, for any fixed \(\eta>0\),
\[
 k^{-1}e^{-ikd\cdot x}g_D=
 \begin{cases}
 2i(d\cdot\nu)+o(1),&d\cdot\nu\le-\eta,\\
 o(1),&d\cdot\nu\ge\eta .
 \end{cases}
\]
The remainders are uniform on these compact subsets of \(\partial D\times S^2\) by the local parameter-dependent expansions. The strictly convex wall is strictly star-shaped about an interior point. The Morawetz normal bound below gives a uniform \(L^2(\partial D)\) bound for \(g_D/k\) for \(k\ge1\). The Gauss map of the positively curved wall is a diffeomorphism with bounded inverse area density, so the glancing strip \(|d\cdot\nu|<\eta\) has area \(O(\eta)\) independently of \(d\). Cauchy–Schwarz makes its contribution \(O(\sqrt\eta)\). Finally \(-\int_{d\cdot\nu<0}d\cdot\nu\,dS=\Theta_D(d)\) by projection of the illuminated face. Substituting into (1) gives (2). [Majda–Taylor, *The asymptotic behavior of the diffraction peak in classical scattering*](https://doi.org/10.1002/cpa.3160300507) · [Melrose–Taylor, corrected Kirchhoff approximation](https://www.sciencedirect.com/science/article/pii/0001870885900933) · [Taylor, *Diffraction Effects in the Scattering of Waves*, §§4–5](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/diffscat.pdf)

For a fixed strictly nested pair \(\overline D_i\subset D_o\) of this convex class, choose \(\delta>0\) so that \(\overline D_i+B_\delta\subset D_o\). The same inclusion holds after projection onto every \(d^\perp\). The planar Brunn–Minkowski inequality gives
\[
 \sqrt{\Theta_{D_o}(d)}\ge \sqrt{\Theta_{D_i}(d)}+\sqrt{\pi}\delta.
\]
In particular \(\Theta_{D_o}-\Theta_{D_i}\ge\pi\delta^2\) uniformly in \(d\). Equation (2) gives a positive cross-section gap for all sufficiently large \(k\), uniformly in the direction of the single incidence. This comparison uses one real scalar per obstacle. [Brunn–Minkowski inequality](https://doi.org/10.1090/S0273-0979-02-00941-2)

## All-frequency separation of small templates from a fixed convex body

For a single fixed \(D\) of the above convex class,
\[
 m_D:=\inf_{k>0,\ d\in S^2}\sigma_D(k,d)>0 .
 \tag{3}
\]
At every positive \(k\), vanishing of \(\sigma_D\) would force the scattered field to be zero by Rellich, leaving the nowhere-zero incident field on the Dirichlet wall. On each closed positive-frequency band the direct problem depends continuously on \((k,d)\), so compactness gives a positive minimum. In the static limit the far field converges uniformly in \((\omega,d)\) to \(-\operatorname{cap}(D)\), with capacity normalized by \(\operatorname{cap}(B_r)=r\). This follows from the single-layer formula and the uniformly convergent static density for the data \(e^{ikd\cdot x}\to1\). Thus \(\sigma_D\to4\pi\operatorname{cap}(D)^2>0\) as \(k\downarrow0\). At large \(k\), (2) is uniform, and an inscribed ball \(B_r\subset D\) gives \(\Theta_D(d)\ge\pi r^2\) in every direction. These three bounds prove (3). [Static normal density and the capacity normalization](capacity-obstruction.md#low-frequency-for-a-fixed-inner-obstacle) · [Dalla Riva–Luzzini–Musolino, Theorem 4.5](https://arxiv.org/pdf/2110.05393#page=12)

Let \(K\) now be any fixed bounded smooth domain strictly star-shaped about some origin, with \(h_K=\min_{\partial K}x\cdot\nu>0\) and \(R_K=\max_{\partial K}|x|\). It can be nonconvex. The outgoing Morawetz multiplier \(x\cdot\nabla-ikr+1\), applied to the scattered field with boundary value \(-e^{ikd\cdot x}\), gives
\[
 \|g_K\|_{L^2(\partial K)}
 \le \frac{2\sqrt{|\partial K|}}{h_K}
        \sqrt{1+4k^2R_K^2}.
\]
Using the layer formula and (1),
\[
 \sigma_K(k,d)\le k^{-1}\|g_K\|_{L^1(\partial K)}
 \le\frac{2|\partial K|}{h_K}\sqrt{k^{-2}+4R_K^2}.
 \tag{4}
\]
The estimate gives a uniform high-frequency upper bound. The static limit and compact-band continuity therefore give a finite \(M_K=\sup_{k>0,d}\sigma_K(k,d)\). For fixed \(d\), strict star-shapedness can also be replaced with smooth nontrapping geometry using the pointwise high-frequency upper bound \(\limsup_{k\to\infty}\sigma_K(k,d)\le 4\Theta_K(d)\). The cited result only gives an averaged bound in the general trapping case. [Morawetz–Ludwig multiplier and its boundary application](refined-farfield-certificate.md) · [Lakshtanov–Vainberg, Theorem 4](https://arxiv.org/pdf/1011.5261#page=5)

For any translation \(b\), rotation \(Q\), and scale \(\lambda>0\), direct-problem covariance gives
\[
 \sigma_{b+\lambda QK}(k,d)=\lambda^2\sigma_K(\lambda k,Q^{-1}d).
\]
Indeed translation multiplies \(A\) by a unit-modulus phase, rotation changes its arguments, and dilation multiplies \(A\) by \(\lambda\) with frequency changed to \(\lambda k\). Consequently any \(\lambda\) with \(\lambda^2 M_K<m_D\) gives the uniform bound
\[
 \|A_D(k,\cdot;d)-A_{b+\lambda QK}(k,\cdot;d)\|_{L^2(S^2)}
 \ge \sqrt{m_D}-\lambda\sqrt{M_K}>0
\]
for every positive \(k\) and every \(d\). No nesting is needed for this estimate. In particular it excludes all sufficiently small scaled copies of a fixed nonspherical shape inside a fixed convex outer obstacle, despite arbitrary position and orientation.

Formulas (2) and the static limit give bounds involving an inscribed ball at the two frequency ends. The intermediate positive lower bound in (3) is for the prescribed \(D\). The estimate (4) needs the wall area and the star support. These arguments leave open a universal all-frequency bound depending only on enclosing and inscribed radii and a frequency-by-frequency monotonicity law under nesting.

## Scope for the fitted nonconvex walls

The convex asymptotic does not apply to the frozen fitted pair. The two radius profiles do satisfy a simple axial one-reflection geometry, which is weaker than the wave asymptotic. Set \(\mu=\cos\theta\), \(t=\mu^2\), \(R(\mu)=P(t)\), \(z=\mu R(\mu)\) and \(\rho=\sqrt{1-\mu^2}R(\mu)\). Write
\[
 A=P+2tP',\quad \beta=2(1-t)P'-P,\qquad
 C=A[\beta+2t(1-t)\beta']-2t(1-t)\beta A'.
\]
The sign of \(z'\) in \(\mu\) is the sign of \(A\). For \(\mu<0\) the sign of \(\rho'\) is opposite to \(\beta\). Where \(A>0\) and \(|\mu|<1\), the meridian curvature sign \(\operatorname{sgn}(d^2\rho/dz^2)\) equals \(\operatorname{sgn}(C)\).

For the exact decimal coefficients, the following signs have rational Bernstein certificates using 64 equal subdivisions of each indicated interval and the power-to-Bernstein conversion from the [frequency-band check](refined-frequency-band.md#the-low-frequency-interval-from-the-radial-gap). The table gives conservative bounds on the respective Bernstein extrema. The [exact geometry checker](../experiments/certify_refined_escape.py) verifies each bound on the stated subintervals.

| Wall and root bracket \([l,r]\) | \(\min_{[0,1]} A\) | \(\min_{[0,l]}\beta\) | \(\max_{[r,1]}\beta\) | \(\max_{[l,r]}\beta'\) | \(\max_{[l,1]} C\) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Inner, \([1/200,3/500]\) | \(>1.99\) | \(>0.076\) | \(<-0.080\) | \(<-157\) | \(<-24\) |
| Outer, \([3/50,7/100]\) | \(>4.58\) | \(>1.18\) | \(<-0.774\) | \(<-190\) | \(<-82\) |

Thus \(\beta\) has a unique root \(t_*\in(l,r)\), and the front graph of \(\rho(z)\) rises strictly concavely from the upstream pole to a global radial maximum at \(\mu=-\sqrt{t_*}\). The other maximum follows by reflection. Also \(C(0)=A(0)\beta(0)>0\), so the meridian is nonconvex at the waist.

For an ordinary axial ray striking the front where \(q=d\rho/dz>0\), its reflected meridional velocity is \((v_\rho,v_z)=(2q,1-q^2)/(1+q^2)\). If \(v_z\le0\), the outgoing ray increases \(\rho\) with nonincreasing \(z\) and clears the front. If \(v_z>0\), its slope \(v_\rho/v_z>q\) and front concavity keep it outside. By the \(z\)-level of the first radial maximum it is outside the entire radial cylinder of the obstacle. The upstream axial pole ray reflects directly backward; the maximal-impact axial lines touch the wall tangentially and are outside this ordinary-ray calculation.

The one-reflection geometry is compatible with literature on nonconvex geometrical optics, but the \(2\Theta_D\) limit for this pair would need the corresponding forward and glancing wave estimates. The nontrapping upper bound alone cannot distinguish the two fitted cross sections. [Alber–Ramm, nonconvex one-reflection class](https://doi.org/10.1016/0022-247X(86)90241-6) · [Lakshtanov–Vainberg, Theorem 4](https://arxiv.org/pdf/1011.5261#page=5)
