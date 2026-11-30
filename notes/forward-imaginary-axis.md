# Forward scattering on the imaginary wavenumber axis

Let \(D\) be a nonempty bounded smooth sound-soft obstacle in \(\mathbb R^3\) with connected exterior. Use \(I_z(x)=e^{izd\cdot x}\), one fixed real unit direction \(d\), and the coefficient \(A_D(z;\omega,d)\) of \(e^{izr}/r\) in the scattered field. For \(\operatorname{Im}z>0\) this is the decaying solution, with boundary data \(-I_z\). The exterior Dirichlet resolvent and the outgoing kernel are holomorphic here (the decaying resolvent at negative energy is included). The amplitude continues locally across each positive real wavenumber by invertibility of the fixed-boundary direct problem. Write \(g_z=\partial_\nu u_D(z)\) with the normal pointing out of the obstacle. The single-layer representation of the scattered field has density \(-g_z\). [Direct representation](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

## A positive forward function in the entire upper half-plane

In the exterior put \(w_z=e^{-izd\cdot x}u_D^{\mathrm{sc}}(z,x)\); extend it as \(-1\) in \(D\). It has continuous trace and satisfies
\[
       (\Delta+2izd\cdot\nabla)w_z=e^{-izd\cdot x}g_z\delta_{\partial D}
\]
distributionally. The jump of its derivative is that of the total reduced field \(1+w_z\), which vanishes inside. Testing against \(\overline w_z\) and using \(w_z=-1\) on the wall gives
\[
 4\pi A_D(z;d,d)=-\int_{\mathbb R^3}|\nabla w_z|^2
                       +2iz\int_{\mathbb R^3}\overline w_z\,d\cdot\nabla w_z .
\]
The last integral is purely imaginary. Indeed the real part is the spatial integral of \(d\cdot\nabla|w_z|^2/2\), with vanishing flux at infinity. In particular
\[
 4\pi\operatorname{Im}\frac{A_D(z;d,d)}{z}
       =\frac{\operatorname{Im}z}{|z|^2}\int_{\mathbb R^3}|\nabla w_z|^2 .
                                                               \tag{1}
\]
For rigor at infinity set \(r=|x|,\ \omega=x/r,\ h=1-\omega\cdot d,\ \beta=\operatorname{Im}z>0\). The fixed-surface representation and its first derivatives bound \(w_z\) by \(Ce^{-\beta rh}/r\), \(\nabla w_z\) by \(Ce^{-\beta rh}(\sqrt h/r+r^{-2})\), and \(d\cdot\nabla w_z\) by \(Ce^{-\beta rh}(h/r+r^{-2})\). These follow by differentiating the leading radial phase and the uniformly differentiable angular amplitude; the constants may depend on \(z\). Integration on \(S^2\) uses \(2\pi\,dh\) for functions of \(h\). These bounds make both volume integrals absolutely convergent and the integration-by-parts sphere terms tend to zero, although \(w_z\) need not be in \(L^2\). The amplitude on the forward diagonal, divided by \(z\), is thus a Herglotz function, meaning a holomorphic function with nonnegative imaginary part. At positive real wavenumbers its boundary values satisfy the optical theorem in the sense \(4\pi\operatorname{Im}[A_D(k;d,d)/k]=\sigma_D(k)\). [Scattering normalization](data-symmetry.md)

## A downstream plane and the projected area

Take \(z=i\tau,\ \tau>0\), and write \(p_\tau=-w_{i\tau}\). This real function is one on the wall and solves \((\Delta-2\tau d\cdot\nabla)p_\tau=0\) outside. It tends to zero at spatial infinity for fixed \(\tau\), by the preceding outgoing kernel bound. The maximum principle gives \(0<p_\tau<1\) outside. Equivalently it is the probability that \(x-sd+\tau^{-1/2}B_s\), with standard three-dimensional Brownian motion \(B_s\), ever hits \(\overline D\). The generator of this process is \(\Delta/(2\tau)-d\cdot\nabla\). Apply Itô's formula to the bounded stopped function before hitting the wall and a large sphere, then send the sphere to infinity; the drifted path escapes to infinity on the no-hit event. This scattering interpretation of a hitting probability is due to Knessl and Keller. In particular \(u_D(i\tau)=e^{-\tau d\cdot x}(1-p_\tau)>0\) outside, and the Hopf lemma gives \(g_{i\tau}>0\) on the smooth boundary. [Knessl–Keller, *Probability of Brownian Motion Hitting an Obstacle*](https://doi.org/10.1137/S003613998346270)

Take \(L>\sup_{D} d\cdot x\). Integrate the single layer on \(x=\xi+Ld,\ \xi\in d^\perp\). Its Yukawa kernel with axial separation \(l=L-d\cdot y>0\) has transverse integral \(e^{-\tau l}/(2\tau)\), by polar integration and \(r=\sqrt{l^2+|\xi|^2}\). Fubini gives
\[
 \int_{d^\perp}p_\tau(\xi+Ld)\,d\xi
       =\frac1{2\tau}\int_{\partial D}e^{\tau d\cdot y}g_{i\tau}(y)\,dS_y
       =-\frac{2\pi}{\tau}A_D(i\tau;d,d).                       \tag{2}
\]
As \(\tau\to\infty\) the left side tends to the area \(P_D\) of the orthogonal projection of \(D\) onto \(d^\perp\). For \(\xi\) inside this open projection, the deterministic ray meets the interior at a finite time, and Brownian perturbations tend to zero on compact time intervals in a common coupling. For \(\xi\) outside its closure the ray stays a positive distance away. No late return is missed: almost surely \(B_s/s\to0\), so for all \(\tau\ge1\) the axial coordinate lies below the minimum obstacle height at all sufficiently large (sample-dependent) times. The projection boundary has planar measure zero. Each such projected point comes from \(\partial D\); a regular point of the wall projection would make the corresponding axial line cross the wall transversely into \(D\), giving a point in the open projection. Sard's theorem applies to the remaining critical values.

For a common integrable majorant, place \(\overline D\subset B_b(0)\). The positive decaying Yukawa field \(-u^{\mathrm{sc}}\) has boundary data \(e^{-\tau d\cdot x}\le e^{\tau b}\) and therefore is bounded by \(e^{\tau b}\) in the exterior. Outside \(B_b\), comparison with the decaying radial solution for constant boundary value \(e^{\tau b}\) gives \(p_\tau(x)\le (b/|x|)e^{-\tau(|x|-2b-L)}\) on the downstream plane. Use \(p_\tau\le1\) on the remaining bounded disk. Dominated convergence in (2) proves
\[
              \lim_{\tau\to\infty}\operatorname{Im}
                         [A_D(i\tau;d,d)/(i\tau)]=P_D/(2\pi).    \tag{3}
\]
If \(\overline D_i\subset D_o\), the maximum principle on the outer exterior gives \(p_{\tau,o}>p_{\tau,i}\) there, since the inequality is strict on the outer boundary. Equation (2) then orders the two signed forward amplitudes strictly at **every** positive imaginary wavenumber. This alone does not order them at a prescribed real wavenumber. [ImaginaryShadow](../InverseScattering/ImaginaryShadow.lean) checks the planar kernel integration and the dominated-limit steps from the stated hitting and geometric inputs.

## What the limit implies at real frequencies

The [positive-measure argument](forward-extinction-mean.md) gives a real-frequency mean cross section of \(2P_D\) and a positive proportion of wavenumbers on every sufficiently high fixed-ratio band where a nested pair already separates at the forward receiver. There is also a mean lower bound on the discrepancy of the two **complete** far fields. On \(J_K=[K,\Lambda K]\) use the probability measure \(dk/|J_K|\). The reverse triangle inequality in \(L^2(J_K\times S^2)\) gives
\[
 \liminf_{K\to\infty}\frac1{|J_K|}\int_{J_K}
       \|A_o(k;\cdot,d)-A_i(k;\cdot,d)\|_2^2\,dk
       \ \ge\ 2(\sqrt{P_o}-\sqrt{P_i})^2 .
\]
If the strict nesting has clearance \(\delta=\operatorname{dist}(\overline D_i,D_o^c)>0\), the planar Brunn–Minkowski inequality applied to the projected inner and a disk of radius less than \(\delta\), then taking the radius up to \(\delta\), bounds the right side below by \(2\pi\delta^2\). These bounds require no deformation between the obstacles and allow trapped rays. They bound band averages; a possible isolated prescribed real matching frequency requires a fixed-frequency test such as the [Yukawa trace iteration](yukawa-trace-iteration.md).
