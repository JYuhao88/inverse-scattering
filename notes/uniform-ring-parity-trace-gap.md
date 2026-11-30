# Uniform separation of the full physical trace planes near circular rings

Fix \(I=[k_-,k_+]\Subset(0,\infty)\), \(a_*>0\), \(b^*<\infty\), and \(d_*>0\). Let the nominal inner and outer meridian radii satisfy
\[
                  a_*\le a<b\le b^*,\qquad b-a\ge d_*.
\]
Use meridional coordinates \((x,z)=(r\cos\alpha,r\sin\alpha)\). Independently perturb the circle graphs to \(r=a+f_i(\alpha)\), \(r=b+f_o(\alpha)\), with smooth mirror-even \(f_i,f_o\), and revolve at physical cylindrical radius \(R+x\). Write \(g_{\pm,R}\) for the actual outer sound-soft physical Neumann traces for the axial standing incidents \(\cos(kz)\), \(\sin(kz)\). Let \(T_R(k)\) be the entire real outer Neumann trace space of the three-dimensional Dirichlet shell at \(k^2\). There exist \(\epsilon>0\), \(R_0<\infty\), and \(c>0\) such that if \(\|f_i\|_{C^{4,\gamma}}+\|f_o\|_{C^{4,\gamma}}<\epsilon\), \(R\ge R_0\), and \(k\in I\), then for either parity and all \(v=(v_1,v_2)\in\mathbb R^2\),
\[
 \operatorname{dist}_{L^2(\partial O_R)}
 \big(v_1\operatorname{Re}g_{\pm,R}+v_2\operatorname{Im}g_{\pm,R},T_R(k)\big)
                 \ \ge\ c\sqrt{2\pi R}\,|v| .                   \tag{1}
\]
Here \(O_R\) is the outer solid torus and \(0<\gamma<1\) can be fixed. The statement is for the eigenspace at the tested frequency, with any multiplicity and even when the multiplicity changes on the band. The two parity components are orthogonal, so their squared distances add. Thus (1) also gives the same lower bound for any real combination of all four quadratures with the Euclidean norm of its four coefficients. The necessary shell trace match fails for the traveling plane wave throughout the band. This extends the [seed-local two-probe gap](double-ring-physical-traces.md) to a whole compact band and family of near-circular meridians. The threshold \(R_0\) is finite and implicit.

## Two Fourier orders absent from all disk-annulus eigentraces

At every \(k\in I\), a Fourier order \(n>k_+b^*\) is absent in the Dirichlet disk-annulus eigenspace. Its projected radial equation would imply
\[
 0=\int_a^b\left(r|w'(r)|^2+(n^2/r-k^2r)|w(r)|^2\right)\,dr
\]
with both endpoint values zero. Both terms are nonnegative and the coefficient of \(|w|^2\) is strictly positive. The radial function and its outer trace thus vanish in that order.

In the even sector choose one fixed positive even \(n>k_+b^*\) and test by \(\cos(n\alpha),\cos((n+2)\alpha)\). In the odd sector choose a fixed positive odd \(n>k_+b^*\) and test by the corresponding sines. These two tests in each sector annihilate the complete eigentrace space, regardless of spectral coincidences. Let \(P_b\) be their pairing map with outer arclength measure \(b\,d\alpha\), and let \(G_{b,k}v\) denote the real linear combination of the two quadratures of the outer disk's physical Neumann data in the chosen parity.

Put \(t=kb\), \(H_n^{(1)}=J_n+iY_n\), and \(M_n=|H_n^{(1)}|\). The standing plane-wave incident coefficient in each chosen order has absolute value 2 by the Jacobi–Anger expansion. The disk Neumann coefficient at the wall is \(-2ic_n/(\pi b H_n^{(1)}(t))\), where \(c_n\) is the signed real incident coefficient. The arclength pairing cancels the factor \(b^{-1}\). Up to row signs, the two real rows of \(P_b G_{b,k}\) are
\[
             \frac{4}{M_j(t)^2}\big(-Y_j(t),-J_j(t)\big),
                                \qquad j=n,n+2.
\]
The recurrence and adjacent Wronskian give \(J_{n+2}(t)Y_n(t)-J_n(t)Y_{n+2}(t)=4(n+1)/(\pi t^2)\). Thus the rows are independent for every \(t>0\). On the compact positive range of \(t\), the smallest singular value has positive minimum \(s_0\), uniformly for both chosen parities. Since these test functions are orthogonal with squared norm \(\pi b\), the planar trace residual is at least \(s_0|v|/\sqrt{\pi b^*}\). [Disk trace and Wronskian normalization](double-ring-physical-traces.md#four-explicit-poloidal-moments-at-the-planar-seed) · [Bessel Wronskians and cross-products, NIST DLMF](https://dlmf.nist.gov/10.5) · [Order recurrence](https://dlmf.nist.gov/10.6)

## Compactness at moving shell eigenvalues

Use normalized physical area \(dS/(2\pi R)\) for axisymmetric traces, or equivalently \((1+x/R)\,ds\) on the meridian. Orthogonal projection by rotation averaging and mirror parity commutes with the shell equation, the Dirichlet data and the normal trace, so the distance to the full \(T_R(k)\) for a target in one sector equals the distance to its trace subspace in that sector.

Consider any sequence \(R_j\to\infty\), \(k_j\to k\in I\), \((a_j,b_j)\to(a,b)\) satisfying the nominal radius bounds, and \(f_{i,j},f_{o,j}\to0\) in \(C^{4,\gamma}\). For an axisymmetric eigenfunction multiply its meridian field by \(\sqrt{1+x/R_j}\). The gauged function solves the planar Dirichlet eigen-equation with operator \(-\Delta-1/[4(R_j+x)^2]\). Pull back both walls to the fixed limiting annulus by a radial interpolation diffeomorphism, preserving angle and reflection, which tends to the identity in \(C^3\). The resulting operators converge in their coefficients to the planar Dirichlet Laplacian and satisfy uniform global \(H^2\) estimates with \(L^2\) norm and equation as right hand side. Thus modes with bounded normalized meridian mass have subsequences converging in \(L^2\), weakly in \(H^2\), and with strongly convergent outer physical Neumann data in \(L^2(d\alpha)\). The last step uses the \(H^{1/2}\) trace bound on first derivatives and the compact embedding of \(H^{1/2}\) into \(L^2\) on the circle. Pullback normal factors converge smoothly, and differentiation of the gauge factor contributes zero at the wall because of the Dirichlet condition. The limiting mode solves the limiting annular Dirichlet equation at \(k^2\), with its original mirror parity.

Bounded normalized Neumann data imply bounded normalized meridian mass along these sequences. Otherwise divide the modes by their diverging masses. The preceding compactness gives a limiting mode of unit mass whose outer Dirichlet and normal traces both vanish. Extending by zero across the outer circle gives a weak Helmholtz solution in a neighborhood of it, and unique continuation contradicts unit mass in the connected annulus. Hence bounded sequences of shell traces can only limit to actual limiting eigentraces. This argument requires neither constant cluster dimension nor a uniform spectral gap between distinct shell frequencies.

In particular, for the two fixed raw trigonometric probes in each parity, their pairing map \(P_j\), using normalized area \((1+x/R_j)|\partial_\alpha p_{o,j}|\,d\alpha\), satisfies
\[
                              \|P_j|_{T_{\pm,R_j}(k_j)}\|\longrightarrow0. \tag{2}
\]
Otherwise take normalized traces witnessing a positive leakage, extract a limit as above, and pair with the limiting probes, which annihilate the whole annular eigentrace space. The normalized observation norms satisfy \(\|P_j\|\to\sqrt{\pi b}\).

The actual outer physical Neumann fields converge in the same normalized boundary charts to those of the limiting disk. The integrated ring layer estimates are uniform in this convergent sequence: near the boundary diagonal the uniformly smooth parametrizations have chord lengths uniformly comparable to arclength, and the limiting disk combined-field inverse remains bounded under operator-norm perturbations. The layer potentials converge uniformly on an annular neighborhood of a fixed circle \(r=b+\eta\) outside all moving walls, for small fixed \(\eta>0\). The gauged equation and interior estimates upgrade this convergence on the circle to \(H^{3/2}\). On the thin collar between the deformed outer wall and this circle, impose zero Dirichlet data on the wall and those physical values on the circle. The collar's first Dirichlet eigenvalue stays above \(k_+^2+1\) by choosing \(\eta\) small and using the radial Poincaré estimate and pullback. The gauge potential tends uniformly to zero. Pullback to the fixed collar, lift the boundary-value difference and use the uniform \(H^2\) Dirichlet estimate and coercive spectral bound on the remaining homogeneous-boundary difference. This gives \(H^2\) convergence on the collar and hence the claimed Neumann convergence. It applies to both standing incidences by linearity. [Large-ring layer kernels](large-ring-kernel.md) · [Near-wall convergence for moving outer sections](double-ring-physical-traces.md#transferring-the-probes-and-the-lower-bound)

Let \(G_j\) take a coefficient vector to the corresponding moving physical real trace. Along the sequence \(\|G_j\|\) stays bounded and \(P_jG_j\to P_bG_{b,k}\). For any projected shell trace \(w\), write \(\delta_j=\|P_j|_{T_{\pm,R_j}(k_j)}\|\). Then
\[
 |P_jG_jv|\le (\|P_j\|+\delta_j)\|G_jv-w\|+\delta_j\|G_j\||v|.
\]
This gives a limiting lower bound \(s_0/\sqrt{\pi b^*}\) on the normalized distances per unit coefficient vector. If (1) with half this bound failed for every joint choice of \(\epsilon,R_0\), take violations for \(\epsilon=1/j\), \(R_0=j\). The compact parameter ranges give a sequence of the type just treated, a contradiction. Restoring physical area proves (1).

## A uniform high-frequency planar margin and angular-order gaps

For the exactly circular **planar** model, a constant lower bound for the gap per \(b^{-1/2}|v|\) holds at every \(t=kb\ge1\). At each \(t\) choose \(n\) to be the least positive integer of the required parity strictly greater than \(t\). Both missing orders lie in \([t,t+4]\). The positive integral for \(K_0\) and \(\cosh u\ge1+u^2/2\) give \(K_0(s)\le \sqrt{\pi/(2s)}e^{-s}\). By Nicholson's formula and \(\sinh y\ge y+y^3/6\), for \(t\ge1\) and \(t\le j\le t+4\),
\[
 M_j(t)^2\le C t^{-1/2}\int_0^\infty y^{-1/2} e^{-ty^3/3+8y}\,dy
              \le C_1 t^{-2/3}.
\]
The second inequality uses \(y=t^{-1/3}u\), and the resulting integrable majorant is independent of \(t\). From the two-row determinant and Frobenius norm,
\[
 s_{\min}(P_bG_{b,k})\ge
       \frac{16(n+1)}
       {\pi t^2 M_n(t)M_{n+2}(t)\sqrt{M_n(t)^2+M_{n+2}(t)^2}}
       \ge \frac{16}{\pi\sqrt2\,C_1^{3/2}} .
\]
Dividing by \(\sqrt{\pi b}\) gives the claimed planar margin. The three-dimensional transfer above is on compact bands. In particular this calculation does not give a radius threshold or shape tolerance uniform up to infinite wavenumber. [Nicholson's formula](https://dlmf.nist.gov/10.9.E30) · [Positive integral for \(K_0\)](https://dlmf.nist.gov/10.32.E9)

Finally, distinct angular orders at a common planar annulus eigenvalue are at least three apart. Indeed the unwrapped Bessel phase \(\theta_m\) has \(\theta_m(0+)=-\pi/2\), \(\theta_m(x)=x-m\pi/2-\pi/4+o(1)\) at infinity, and \(\theta_m'=2/(\pi xM_m^2)\). Nicholson's formula makes \(M_n(x)>M_m(x)\) for \(n>m\), so \(\theta_m-\theta_n\) strictly increases from zero to \((n-m)\pi/2\). The difference of its values at \(ka<kb\) must be a positive integer multiple of \(\pi\) if both angular orders satisfy the radial Dirichlet condition. That is impossible when \(n-m\le2\). This argument also applies to the shifted Bessel orders of higher-dimensional concentric shells. [Normalized Bessel phase for the annulus, Filonov et al., §4](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.70425) · [Unwrapped phase asymptotic](https://dlmf.nist.gov/10.18.E18)
