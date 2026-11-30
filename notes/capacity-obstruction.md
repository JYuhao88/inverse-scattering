# An outer capacity bound from the inner normal trace

Let \(D_i\Subset D_o\) be bounded smooth sound-soft obstacles in \(\mathbb R^3\) with connected exteriors. Fix a positive wavenumber \(k\) and unit incident direction \(d\). Let \(u_i\) be the inner obstacle's total field for the unit plane wave \(e^{ikd\cdot x}\), \(g_i=\partial_\nu u_i|_{\partial D_i}\) for the normal pointing out of the obstacle, and

\[
 M(k,d)=\frac{\|g_i\|_{L^1(\partial D_i)}}{4\pi}.
\]

Throughout, Newtonian capacity \(\operatorname{cap}\) is normalized for the kernel \(1/|x-y|\). In particular \(\operatorname{cap}(B_R)=R\). In the convention that defines capacity as the minimum Dirichlet energy of the capacitary potential, the capacity used here is that energy divided by \(4\pi\). The notation \(\operatorname{cap}(D)\) refers to the closure of the obstacle.

## The necessary capacity inequality

Equality of the complex far fields gives equality outside the outer obstacle by Rellich uniqueness. Hence \(u_i=0\) on \(\partial D_o\). The direct sound-soft single-layer representation and the unit modulus of the incident wave give

\[
 1\le P(x):=\int_{\partial D_i}\frac{|g_i(y)|}{4\pi|x-y|}\,dS_y,
 \qquad x\in\partial D_o .
\]

The representation used here is \(u_i=e^{ikd\cdot x}-\int_{\partial D_i}\Phi_k(x,y)g_i(y)\,dS_y\) with \(\Phi_k(x,y)=e^{ik|x-y|}/(4\pi|x-y|)\). [Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

Let \(V_o\) denote the exterior capacitary potential, harmonic outside \(D_o\), equal to one on its boundary and decaying at infinity. Extending it as one inside gives

\[
 V_o(y)=\int_{\partial D_o}\frac{d\mu_o(x)}{|x-y|},
 \qquad d\mu_o=-\frac{\partial_\nu V_o^+}{4\pi}\,dS .
\]

Indeed the extended potential satisfies \(-\Delta V_o=4\pi\mu_o\) distributionally. Subtracting the Newtonian potential of \(\mu_o\) leaves an entire harmonic function decaying at infinity, hence zero. The maximum principle and Hopf boundary lemma give positive density on the smooth outer boundary. Green's identity shows that \(4\pi\mu_o(\partial D_o)\) is the Dirichlet energy, so \(\mu_o(\partial D_o)=\operatorname{cap}(D_o)\). For a ball the exterior potential is \(R/|x|\), which verifies the normalization. [De Philippis–Marini–Mukoseeva, variational capacity and capacitary potential in §1.1](https://arxiv.org/pdf/1901.11309)

Integrate \(1\le P\) against \(\mu_o\). The two surfaces are separated by a positive distance and the kernel under the double integral is nonnegative. Tonelli's theorem and \(V_o=1\) on \(\partial D_i\) give

\[
 \begin{aligned}
 \operatorname{cap}(D_o)
 &\le\int_{\partial D_o}P(x)\,d\mu_o(x)\\
 &=\int_{\partial D_i}\frac{|g_i(y)|}{4\pi}
               \left(\int_{\partial D_o}\frac{d\mu_o(x)}{|x-y|}\right)dS_y
 =M(k,d).
 \end{aligned}
\]

If \(\partial D_o\) is connected, the inequality is strict. Equality of the integrals would imply \(P=1\) at every outer boundary point by continuity and the positive density of \(\mu_o\). For each such observation point the triangle inequality for the Helmholtz single layer would be saturated. Rotate the integrand by the phase of the nonzero integral. The real part then equals the magnitude at every source point with \(g_i\ne0\), since their nonnegative continuous difference integrates to zero. For two distinct such source points \(y_1,y_2\), this requires

\[
 e^{ik(|x-y_1|-|x-y_2|)}
 =\frac{g_i(y_2)/|g_i(y_2)|}{g_i(y_1)/|g_i(y_1)|}
 \quad\text{for every }x\in\partial D_o.
\]

Connectedness makes the continuous distance difference constant, since \(k>0\) and the allowed real values form a discrete set. The line through \(y_1,y_2\) reaches the outer boundary beyond each end by boundedness. The distance differences there are \(\pm|y_1-y_2|\), a contradiction.

## Combining the capacity and spectral inequalities

The isocapacitary inequality says that a ball minimizes capacity at fixed volume. Thus

\[
 |D_o|\le\frac{4\pi}{3}\operatorname{cap}(D_o)^3
         \le\frac{4\pi}{3}M(k,d)^3 .
\]

This is a volume upper bound independent of the outer shape. [De Philippis–Marini–Mukoseeva, Eq. (1.3)](https://arxiv.org/pdf/1901.11309)

There is also a lower bound on the shell volume. Without symmetry, \(\operatorname{Re}u_i\) and \(\operatorname{Im}u_i\) give two independent real eigenfunctions of the Dirichlet shell at \(k^2\). Any nontrivial real linear dependence on the shell continues to the connected inner exterior and, on the ray \(x=td\) for large \(t\), would force a nonzero sinusoid \(a\cos(kt)+b\sin(kt)\) to be \(O(t^{-1})\). This is impossible. The second Dirichlet eigenvalue of the shell is therefore at most \(k^2\). Krahn–Szegő gives the lower volume bound \(2|B_{\pi/k}|\). In the [mirror-symmetric axial case](analytic-boundary.md#shell-volume-in-the-mirror-symmetric-axial-case), the same argument on the upper half-shell with the two odd modes gives \(4|B_{\pi/k}|\) for the full shell. [Brasco–Pratelli, Krahn–Szegő inequality](https://cvgmt.sns.it/media/doc/paper/1034/brascopratelli_SI_revised.pdf)

Consequently matching requires

\[
 M(k,d)^3\ge\frac{3|D_i|}{4\pi}+c_\Omega\left(\frac{\pi}{k}\right)^3,
 \qquad
 c_\Omega=
 \begin{cases}
 2&\text{without symmetry assumptions},\\
 4&\text{under the mirror-symmetric axial assumptions}.
 \end{cases}
\]

The inequality is strict when the outer boundary is connected. Every quantity needed for the upper bound and for this exclusion, including \(M(k,d)\), uses only the inner geometry and its direct solution.

## Low frequency for a fixed inner obstacle

For the fixed smooth surface \(\Gamma_i=\partial D_i\), let \(S_k\) be the single-layer boundary operator with kernel \(\Phi_k\). The exterior representation implies \(S_k g_i=e^{ikd\cdot x}|_{\Gamma_i}\). In three dimensions \(S_0:L^2(\Gamma_i)\to H^1(\Gamma_i)\) is an isomorphism. [Verchota, Theorem 5.1](https://doi.org/10.1016/0022-1236(84)90066-1) · [Chandler-Wilde–Spence, Lemma A.1](https://link.springer.com/article/10.1007/s00211-024-01424-9)

For \(s=|x-y|\), the difference kernel satisfies

\[
 K_k(s)=\frac{e^{iks}-1}{4\pi s}
       =\frac{ik}{4\pi}\int_0^1e^{ikts}\,dt ,
 \qquad
 |K_k(s)|\le\frac{k}{4\pi},\qquad
 |K_k'(s)|\le\frac{k^2}{8\pi}.
\]

The extension to \(s=0\) is continuous and Lipschitz. The tangential observation derivative of \(K_k(|x-y|)\) is bounded almost everywhere by \(k^2/(8\pi)\). On the compact smooth boundary these bounds give \(\|S_k-S_0\|_{L^2\to H^1}=O(k)\). Therefore the small-\(k\) inverses exist and stay bounded by the Neumann series for \(I+S_0^{-1}(S_k-S_0)\). In addition \(g_i\to g_0=S_0^{-1}1\) in \(L^2\), and hence in \(L^1\), since the incident boundary data converge to one in \(H^1\). The estimates are uniform over unit incident directions for this fixed inner surface. This is the regular perturbation of the static Dirichlet problem. [Colton–Kress, low-frequency chapter](https://doi.org/10.1137/1.9781611973167.ch5)

The static density is \(g_0=-\partial_\nu V_i^+>0\), where \(V_i\) is the inner capacitary potential. Thus \(M(k,d)\to\operatorname{cap}(D_i)\). More precisely, \(S_k=S_0+ik T+O(k^2)\) in the same operator norm with \(T\) the real constant-kernel operator of kernel \(1/(4\pi)\). This follows from the bound on \(K_k'\) and the integral formula for \(K_k\). Expanding the incident boundary data in \(H^1\) then gives \(g_i=g_0+ikg_1+O(k^2)\) in \(L^2\), with \(g_1\) real. The smooth positive density \(g_0\) has a positive minimum. For any complex \(w\), the inequalities

\[
 0\le |g_0+w|-g_0-\operatorname{Re}w
    \le \frac{|w|^2}{2g_0}
\]

show after integration that \(M(k,d)=\operatorname{cap}(D_i)+O(k^2)\). In particular \(M(k,d)\) stays bounded as \(k\downarrow0\), whereas the necessary shell volume diverges like \(k^{-3}\). For each fixed smooth inner obstacle, this rules out all strictly enclosing outer obstacles at sufficiently small positive wavenumbers, even if their sizes are allowed to vary without an a priori bound. These are mathematical consequences of the capacity and spectral estimates.

The [layer proof](../InverseScattering/LayerCapacity.lean) connects the equal far fields to the mass inequality using the single-layer representation and the normalized equilibrium potential. The [volume and frequency proof](../InverseScattering/CapacityVolume.lean) verifies the combination with the geometric volume bounds and the uniform small-frequency cutoff under a uniform bound on the inner pressure. The existence of the equilibrium measure, the spectral and isocapacitary estimates, strictness, and the static layer perturbation are analytical parts of the derivation above.
