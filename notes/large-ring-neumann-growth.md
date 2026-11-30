# A high-frequency Neumann trace gap of order \(\sqrt{kR}\) for large rings

Use the [near-circular ring hypotheses](all-frequency-large-rings.md), with fixed compact bounds on the nominal radii and a fixed positive minimum section gap. Take the outer perturbation small in \(C^8\), and the mirror-symmetric inner perturbation small in \(C^7\). There are \(R_*,K,c>0\) such that for \(R\ge R_*\) and \(k\ge K\),
\[
 \operatorname{dist}_{L^2(\partial O_R)}
   \bigl(\partial_\nu u_{O_R},T_R(k)\bigr)\ \ge\ c\sqrt{kR}.
 \tag{1}
\]
Here \(T_R(k)\) is the full complex shell Dirichlet eigentrace space and \(L^2\) uses physical surface measure. No restriction on its dimension is needed. The assertion concerns the physical complex trace for \(e^{ikz}\).

## The free layer and the normalization

Use the right support graph \(p(z)=(H(z),z)\) in the translated meridian. Write \(\rho_p=R+H(z)\) and \(X(z,\phi)=(\rho_p\cos\phi,\rho_p\sin\phi,z)\). Use a fixed nonnegative smooth \(\chi\), of unit integral, supported in the clearance patch. The [all-frequency support test](all-frequency-large-rings.md#uniformity-for-unbounded-major-radius) gives
\[
     \left|J_R\right|=\left|\int\chi(z)e^{-ikz}u_{D_R}(X(z,0))\,dz\right|
       \ge\tfrac12
\]
uniformly after increasing \(K,R_*\). In physical area measure the averaged test density is \(\chi(z)e^{-ikz}/[2\pi\rho_p\sqrt{1+H'(z)^2}]\). Its testing kernel for the inner outgoing Dirichlet Green function is \(L+v\) on the outer boundary, where
\[
 L(Y)=\int \chi(z)e^{-ikz}\frac1{2\pi}
        \int_0^{2\pi}\Phi_k(Y-X(z,\phi))\,d\phi\,dz,
 \qquad \Phi_k(X)=\frac{e^{ik|X|}}{4\pi |X|},
\]
and \(v\) solves the outgoing inner exterior problem with Dirichlet value \(-L\). This follows from Green reciprocity \(G_D^+(X,Y)=G_D^+(Y,X)\), with no conjugation, then the outgoing uniqueness of the smooth correction. Reciprocity follows by the second Green identity on a truncated exterior with small balls around the sources removed. Both kernels are outgoing, so the two boundary terms at infinity cancel in the limit. The [local Green residual identity](local-neumann-trace-distance.md#the-signed-source-and-the-local-testing-kernel) and Cauchy–Schwarz therefore give \(|J_R|\le\|L+v\|_{L^2(\partial O_R)}\operatorname{dist}(\partial_\nu u_{O_R},T_R)\).

For \(Y\) in a bounded translated meridian set, put \(\rho_Y=R+y\), \(q=(y,w)\), \(s=|p-q|\), and \(\ell=2\sqrt{\rho_p\rho_Y}\asymp R\). In the normalization of the [integrated ring kernels](large-ring-kernel.md#exact-kernels-and-the-outgoing-planar-limit),
\[
 \frac1{2\pi}\int_0^{2\pi}\Phi_k(Y-X(z,\phi))\,d\phi
       =\frac{K_R(p,q)}{2\pi\sqrt{\rho_p\rho_Y}},
 \qquad K_R=I_\ell/(2\pi),\qquad \Phi_2=I_\infty/(2\pi).
 \tag{2}
\]
The source azimuth average has no \(\rho_p\) area factor. For \(0<s\le S\), \(k\ge1\), there is the uniform estimate
\[
                    |I_\ell-I_\infty|\le C(k\ell)^{-1/2}.
 \tag{3}
\]
To sharpen the first bound of the [expanding-band kernel proof](large-ring-expanding-band.md#frequency-tracking-in-the-integrated-kernels), write \(r(t)=\sqrt{s^2+t^2}\), \(d(t)=(1-t^2/\ell^2)^{-1/2}-1\). On \([0,\ell/2]\), one integration by parts uses \(r'(t)=t/r(t)\), so the quotient of the difference amplitude \(d(t)/r(t)\) by this derivative is \(d(t)/t\). It is zero at \(t=0\), with size \(O(t/\ell^2)\) and derivative \(O(\ell^{-2})\) on the whole interval. This part therefore costs \(O((k\ell)^{-1})\), uniformly as \(s\downarrow0\). The distant unweighted tail costs the same. On the finite distant tail integrate by parts up to \(\ell-1/k\) and bound the last interval absolutely. The amplitude and its derivative there are bounded by \(C\ell^{-1/2}(\ell-t)^{-1/2}\) and \(C\ell^{-1/2}(\ell-t)^{-3/2}\), respectively. This gives (3).

For \(Y\) on the outer wall, \(s\ge|z-w|\). The planar Hankel bound is \(C(1+|\log(ks)|)\) at \(ks\le1\) and \(C(ks)^{-1/2}\) at \(ks\ge1\). On \(|z-w|\le1/k\), the integral of its envelope is \(O(1/k)\) using the log of \(k|z-w|\). Outside that strip integrate \(C(k|z-w|)^{-1/2}\) on the fixed support. These estimates and (2)–(3) give \(\sup_{\partial O_R}|L|\le C/(R\sqrt{k})\). The single singular parameter \(s=0\), if present, is immaterial to the integrals. Since \(|\partial O_R|\le C R\), the free layer satisfies
\[
                   \|L\|_{L^2(\partial O_R)}\le\frac{C}{\sqrt{kR}}.
 \tag{4}
\]
[Small- and large-argument Hankel bounds, DLMF §10.7 and §10.17](https://dlmf.nist.gov/10.7)

## Controlling the actual outgoing correction

**When \(K\le k\le c_0R\).** On the inner wall the source clearance is bounded below and the planar demodulated phase is nonstationary. In (2) replace \(K_R\) by \(\Phi_2\). One \(z\) integration by parts bounds the planar contribution to \(L|_{\partial D_R}\) by \(C k^{-3/2}/R\). The factor \(1/\sqrt{\rho_p\rho_Y}\) and its first \(z\)-derivative are bounded by \(C/R\) throughout the patch. The remainder (3) costs \(C/[R\sqrt{kR}]\). Since \(k\le c_0R\), this proves \(\sup_{\partial D_R}|L|\le C/(Rk)\). The inner combined field with coupling \(k\) has uniformly bounded inverse on the gauged meridian \(L^2(ds)\) in this frequency range. Its gauged datum is \(-\sqrt{1+y/R}\,L|_{\partial D_R}\). Bounded meridian length gives a density of \(L^2(ds)\) norm \(O(1/(Rk))\). From that density to a separated target on the outer wall the combined potential has norm \(O(\sqrt{k})\) into the supremum norm. This follows from the separated planar \(O(\sqrt{k})\) Hankel estimate and the \(O(\sqrt{k/R})\) difference estimate. Gauging back is uniformly bounded. The resulting correction therefore has supremum \(O(1/(R\sqrt{k}))\) and physical \(L^2\) norm bounded as in (4). [Uniform inverse and observation potential](large-ring-expanding-band.md#uniform-inverses-and-absolute-physical-field-error)

**When \(k\ge c_0R\).** Choose a fixed-width meridional collar of the inner wall with positive clearance from the source patch, and a smooth rotated cutoff \(\eta=1\) near the inner wall, zero near the outer wall. Its changing part is in the collar, of physical volume \(O(R)\), with uniformly bounded derivatives through order two. The outgoing \(w=v+\eta L\) has zero inner data and forcing \(f=-[\Delta,\eta]L\) for \(-\Delta-k^2\). On this collar the \(z\) phase stays uniformly nonstationary at every azimuth, using the fixed transverse distance and the uniformly small graph slope. For \(|\beta|\le1\), one Cartesian observation derivative of the free kernel costs at most \(C k^{|\beta|}\) relative to inverse distance. The same amplitude bound holds after fixed \(z\)-derivatives, after removing its outgoing phase. The graph derivatives and positive separation bound the differentiated phase denominators. Seven \(z\) integrations by parts therefore give
\[
     \sup_{\rm collar}|\partial^\beta L|
          \le C k^{|\beta|-7}\frac{\log(2+R)}{R}.
\]
The angular absolute integral is \(O(\log(2+R)/R)\) by the squared-distance formula \(s^2+4\rho_p\rho_Y\sin^2(\phi/2)\) and \(s\ge d>0\). This step requires through eight outer chart derivatives. As a result \(\|f\|_{L^2}\le C R^{-1/2} k^{-6}\log(2+R)\).

Rescale space by \(R\). The [uniform parabolic-trapping estimate](large-ring-high-frequency.md#a-common-parabolic-trapping-bound-after-rescaling) applies to this general interior forcing with its \(O((kR)^2)\) bound in the scaled \(H^1_{kR}\) norm. The lifting source can lie in the inner part of the observation ball. The general-source bound from (3.21) and (3.29) of the published multiplier proof applies there. [General-source threshold and constants](transverse-green-correction.md) Rescaling the forcing and solution norms gives
\[
                   \|w\|_{H^1_k}\le C R^3 k^2\|f\|_{L^2}.
\]
Here the norm is on the fixed-multiple ball in the physical inner exterior. The physical outer collar admits the uniform multiplicative trace bound
\[
   \|w|_{\partial O_R}\|_{L^2}^2
    \le C\bigl(\|w\|_{L^2}\|\nabla w\|_{L^2}+\|w\|_{L^2}^2\bigr).
\]
It follows by integrating the normal derivative of a cutoff times \(|w|^2\) along collar normals. Both the collar width and Jacobian bounds are uniform by the planar graph bounds and positive separation, with the azimuthal curvature bounded for large \(R\). Since \(\|w\|_2\le k^{-1}\|w\|_{H^1_k}\) and \(w=v\) on the outer wall,
\[
       \|v\|_{L^2(\partial O_R)}
         \le C R^{5/2}k^{-9/2}\log(2+R)
         \le\frac{C'}{\sqrt{kR}}
         \qquad(k\ge c_0R).
\]
The final comparison uses \(R^3 k^{-4}\log(2+R)\le c_0^{-3}\log(2+R)/k\), which is uniformly bounded. [General-forcing scaled resolvent, Chandler-Wilde–Spence–Gibbs–Smyshlyaev, Theorem 1.10 and Lemma 3.5](https://arxiv.org/pdf/1708.08415#page=24)

The two correction estimates and (4) give \(\|L+v\|_{L^2(\partial O_R)}\le C/\sqrt{kR}\) in the complete high-frequency range. Inserting this into the local Green bound proves (1). With the trace measure rescaled by \(1/(2\pi R)\), the same bound has order \(\sqrt{k}\). The estimate controls the full physical complex trace distance even at a shell eigenfrequency.

## Uniform distance at every possible shell resonance

Fix the four geometry bounds in the [all-major-radius theorem](all-frequency-large-rings.md), including the inner and outer clearances from the rotation axis and the positive reference gap. Let the two circular meridian disks have centers displaced by the allowed horizontal offset \(h\), and admit sufficiently small smooth \(C^8\) outer and mirror-preserving \(C^7\) inner perturbations. For any \(k_0>0\) there are one such perturbation tolerance and one constant \(c>0\) for which, at **every** allowed major radius and **every** \(k\ge k_0\),
\[
 \operatorname{dist}_{L^2(\partial O)}\!
 \left(\partial_\nu u_O^{A,B},T(k)\right)
 \ \ge\ c\sqrt{(1+k)R}\, (|A|^2+|B|^2)^{1/2} .
 \tag{3}
\]
Here the incident field is \(A e^{ikz}+B e^{-ikz}\). All modes of the complex shell are permitted in \(T(k)\). In particular take \(k_0=\pi/W\), where \(W\) is the common vertical enclosing slab width on the initial graph neighborhood. This single lower bound then applies at **every possible resonant frequency**, including all exact double resonances in both axisymmetric parities. Frequencies below it have zero shell eigenspace. The slab is chosen before the final shrink of the neighborhood.

For large \(R,k\), normalize the coefficients to Euclidean norm one and test with the sign of the larger coefficient. The demodulated incident average is that coefficient plus the other times \(\widehat\chi(\pm2k)\). The latter tends uniformly to zero, and the scattered test is uniformly small for each component by the same estimates as for the plane wave. The Green correction uses only the chosen test sign. Both are available by reflecting the support patch, or by using the two strict radial-gap phase bounds with the opposite modulation. Thus the preceding growing-distance bound holds uniformly in the normalized coefficients.

For \(R\) large and \(k\) in the remaining compact positive band, the planar eccentric disk pairs separate every normalized coherent input, including when the eccentricity goes to zero. [Coherent-input separation](coherent-axial-ring-illuminations.md) On a fixed surrounding planar curve, the positive outgoing flux of the difference of the two planar fields is continuous in the disk and normalized input parameters. Compactness gives a positive minimum. For nearby meridians and sufficiently large \(R\), the physical flux on the corresponding surrounding torus divided by \(2\pi R\) stays bounded below, and \(\|u_D\|_{L^2(\partial O)}/\sqrt R\) stays bounded above. The flux converges by separated layer convergence and interior elliptic estimates on a neighborhood of the surrounding curve. Green's identity on the shell and on the exterior gives \(k\|F_D-F_O\|^2\le\|u_D\|_{L^2(\partial O)}\operatorname{dist}(g,T(k))\), so the distance is at least \(c'\sqrt R\) uniformly on this band. For a formal uniformity argument take a sequence of shrinking graph neighborhoods and increasing radii violating the bound; a subsequence of geometries, frequencies and unit inputs converges to a separated planar seed with positive flux. This contradiction permits a fixed tolerance and radius threshold. [Normalized flux and trace inequality](large-ring-trace-gap.md#passing-the-lower-bound-to-the-physical-tori)

For the remaining compact range of major radii, first take the [fixed-wall square-root growth proof](transverse-farfield-trace-growth.md) at high frequency. The observation ball, surface graph charts, tube cutoffs, radial gap and resolvent multiplier are uniform on this parameter range; the finite number of integrations needed for the parabolic bound uses only the stated finite regularity. The same choice of demodulation works for normalized inputs. Then use [exact circular seed separation on bounded positive bands](coherent-axial-ring-illuminations.md) and continuity of the three-dimensional physical fields and flux on a surrounding sphere. As above the minimum of the flux at the seeds is positive, the inner field on the outer wall is bounded in norm, and these estimates persist after a further uniform shrink. Since \(R\) is bounded above and below here, these bounds give (3).

Formula (3) controls all normalized **complex incident combinations**. For a mirror-symmetric outer wall it applies separately to the complex cosine and sine channels. A real projection of one of their complex outgoing fields generally introduces an incoming scattered wave. The all-frequency combination estimate does not determine both singular values of the real quadrature-plane test. [Real quadratures on compact bands](uniform-ring-parity-trace-gap.md)
