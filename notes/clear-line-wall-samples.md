# Counting outer-wall intersections on a clear axial line

Fix one real wavenumber \(k>0\), a unit direction \(d\), and a smooth inner obstacle \(D\). Let \(u\) be its total field for the unit plane wave and \(M=\|\partial_\nu u\|_{L^1(\partial D)}/(4\pi)\). Take a line \(p+\mathbb R d\) at transverse distance at least \(\delta>0\) from \(\overline D\). A strictly enclosing outer obstacle with the same far field must have \(u=0\) at every intersection of its boundary with this line. The number of such intersections in a fixed bounded window is bounded in terms of the inner wall, the line and \(k\), independently of the outer wall and of both shell multiplicities. The bound below grows at most linearly with \(k\) plus logarithmically with \(1+M\) for fixed geometry. The [classical shell theorem](../InverseScattering/ShellMatching.lean) supplies the first implication. The [gluing converse](../InverseScattering/ShellGluing.lean) identifies the corresponding failure of physical Neumann matching.

## Holomorphic line field and its two normalizations

For \(y\in\partial D\), put \(a_y=d\cdot(y-p)\), \(b_y=|(y-p)-a_y d|\), and \(Q_y(z)=(z-a_y)^2+b_y^2\). On the real line set \(F(z)=e^{-ik(d\cdot p+z)}u(p+zd)\). Its analytic representation is one minus the single-layer integral with kernel
\[
 e^{-ikd\cdot p}\,\frac{\exp(ik(R_y(z)-z))}{R_y(z)},\qquad R_y^2=Q_y ,
\]
integrated against \(\partial_\nu u(y)\,dS_y/(4\pi)\). Here the outward normal points out of \(D\). In the strip \(|\Im z|\le h<\delta\), take the principal root. Indeed \(\Re Q_y\ge(\Re z-a_y)^2+\delta^2-h^2>0\). With \(R_y=S+iT\) and \(z=x+iv\), one has \(ST=(x-a_y)v\) and \(S^2\ge(x-a_y)^2+b_y^2-v^2\). Thus \(S>|x-a_y|\), \(|T|\le|v|\) and \(|R_y|\ge\sqrt{\delta^2-h^2}\). The uniform bounds and integration against a finite density give holomorphy by Morera's theorem. In particular, throughout the strip
\[
 |F|\le B_s=1+M e^{2kh}/\sqrt{\delta^2-h^2}.
 \tag{1}
\]
On the *lower* edge the exponential modulus is at most one. The [Lean kernel estimates](../InverseScattering/ClearLineKernel.lean) check the imaginary-part bound and a quantitative lower-half-plane attenuation.

Put \(R_0=\sup_{\partial D}|y-p|\) and take \(L>4R_0\). Independently on \(|z|>L\) take
\[
 R_y(z)=(z-a_y)\sqrt{1+b_y^2/(z-a_y)^2}.
\]
This branch agrees with the strip one on the downstream real ray \(z>L\) and hence on its connected overlap neighborhood. No identity on the upstream overlap is required. The principal root in the last formula has positive real part, so rationalizing gives \(|R_y-(z-a_y)|\le R_0^2/(L-R_0)\). Also \(|R_y|\ge\sqrt{(L-R_0)^2-R_0^2}\). The resulting exterior function is bounded by
\[
 B_e=1+M\,\exp\!\left(kR_0^2/(L-R_0)\right)/\sqrt{(L-R_0)^2-R_0^2}.
\]
It is holomorphic at infinity with value one: the kernel is uniformly \(O(1/|z|)\) there after demodulation.

## Count and mass required by exact zeros

Take \(N\) distinct real zeros \(z_j\in[-Z,Z]\). Use \(c=\pi/(4h)\), \(r=\min(h/2,L/4)\), \(s=r/(4L)\), and
\[
 \alpha^2=\frac{\cosh(2c(2L+r+Z))-\cos(2cr)}
                 {\cosh(2c(2L+r+Z))+\cos(2cr)},\qquad
 \theta=\frac{\log 2}{\log(1/s)}.
\]
Both \(\alpha,\theta\) lie strictly between zero and one. Map the strip to the disk by \(\phi(z)=\tanh(cz)\). On the disk \(K=\{|z-2L|\le r\}\), the Blaschke factor of the real node \(z_j\) has modulus \(|\tanh(c(z-z_j))|\le\alpha\), by the real formula for \(|\tanh(X+iY)|^2\). Removing the zeros of the bounded holomorphic function gives \(\sup_K|F|\le B_s\alpha^N\). For a direct proof divide by the finite product of the factors. Every zero is removable in the quotient, since the distinct factors have simple zeros at their nodes. On circles of disk radius tending to one the minimum modulus of the finite product tends uniformly to one. The maximum principle on these expanding closed disks bounds the quotient by the original supremum. This finite-product bound on the *open* unit disk is [proved in Lean](../InverseScattering/StripSampleBudget.lean).

Inversion identifies the exterior domain, with infinity filled in, with the unit disk. The following disk automorphism then preserves the entire disk, including a neighborhood of the image of infinity. For the exterior branch put \(w=L/z\) and \(v=(w-1/2)/(1-w/2)\). The disk \(|v|\le s\) maps into \(K\) because \(z-2L=-3Lv/(1+2v)\). The point \(z=\infty\) corresponds to \(v=-1/2\). Hadamard's three-circle theorem at radii \(s,1/2,1\), taking the outer radius to one from below, yields
\[
 1\le (B_s\alpha^N)^\theta B_e^{1-\theta}.
 \tag{2}
\]
In particular, with \(C=\max((B_s-1)/M,(B_e-1)/M)\) interpreted by the displayed geometric coefficients even at \(M=0\),
\[
 M\ge \frac{\alpha^{-\theta N}-1}{C},\qquad
 N\le\frac{\log(1+CM)}{\theta\log(1/\alpha)} .
 \tag{3}
\]
Far downstream there is a shorter test. Real nodes \(z_j>L\) on the exterior branch become zeros \(L/z_j\) in the unit disk. Evaluating the disk product at zero gives \(\sum_j\log(z_j/L)\le\log B_e\). A simpler count for a compact family with known mass bound can use a positive downstream real point where the scattered field has modulus at most \(1/2\). The [analytic torus construction](cylindrical-double-resonance-example.md) realizes arbitrarily many crossings at the same exact double eigenvalue in both parities.

## Near misses and the outer Neumann distance

For distinct nodes put \(\gamma_j=\prod_{\ell\ne j}|\tanh(c(z_j-z_\ell))|\) and \(H_N=\sum_j1/\gamma_j\). Let \(\epsilon_0=\max_j|F(z_j)|\). In the unit disk use the cardinal function equal to the product of all Blaschke factors other than \(j\), divided by its value at node \(j\). It has norm at most \(1/\gamma_j\). Subtract the interpolant with coefficients \(F(z_j)\), remove the zeros, and add back the interpolant. On \(K\) this gives \(B_s\alpha^N+(1+\alpha^N)H_N\epsilon_0\). Three circles therefore gives the lower bound
\[
 \epsilon_0\ge
 \frac{B_e^{-(1-\theta)/\theta}-B_s\alpha^N}{(1+\alpha^N)H_N}.
 \tag{4}
\]
For actual wall samples \(p_j=p+z_jd+e_j\) with \(e_j\perp d\) and \(|e_j|\le\epsilon<\delta/2\), the incident wave is constant on each transverse segment. Differentiating the real layer on that segment bounds the change by \(\epsilon M(2k/\delta+4/\delta^2)\). Subtract this from the right side of (4) to obtain a lower bound \(\ell\) for \(\max_j|u(p_j)|\). At axial incidence on coaxial obstacles, off-axis sampling rings give
\[
 \operatorname{dist}_{L^2(\partial O)}(\partial_\nu u_O,T)
 \ \ge\ \ell/\max_j\|K_{p_j}\|_2
\]
when \(\ell>0\), with \(T\) the full shell Neumann trace space. Here the orbit-averaged inner Green kernel \(K_{p_j}\) lies in \(L^2\) for each fixed wall. [Ring observation formula](local-neumann-trace-distance.md#direct-point-evaluation-away-from-the-axis)

For fixed geometry the two coefficients making up \(C\) have the form \(c_j e^{d_j k}\) with \(c_j>0,d_j>0\). Thus \(1+CM\le\max(1,c_1,c_2)e^{k\max(d_1,d_2)}(1+M)\), giving the stated growth with frequency. The exact-zero count tolerates clustering. The stability bound deteriorates when the sampled heights coalesce. Convex walls only give at most two distinct intersections with a single line unless they have a straight boundary segment. A [curved probe and order of contact](convex-single-contact-probe.md) addresses one such setting. Neither count supplies a violation for an arbitrary prescribed resonant enclosure.

## A sharper anchor using attenuation below the real axis

Take \(z_*=-it\), \(0<t<h\), relative to the chosen line origin, and \(U=\sup_y|a_y|\), \(d_0=\sqrt{\delta^2-t^2}\). The root calculation gives
\[
 \Im(R_y-z_*)\ge g=t\left(1-\frac{U}{\sqrt{U^2+d_0^2}}\right).
\]
Indeed \(|T|\le t|a_y|/\sqrt{a_y^2+d_0^2}\). Hence \(|F(z_*)|\ge m=1-M e^{-kg}/d_0\). When \(m>0\) this anchor avoids propagation from infinity. Use the separate lower and upper edge bounds
\[
 B_-=1+M/\sqrt{\delta^2-h^2},\qquad
 B_+=1+M e^{2kh}/\sqrt{\delta^2-h^2},\qquad
 B_* = B_-^{(h+t)/(2h)} B_+^{(h-t)/(2h)} .
\]
Divide \(F\) by a zero-free exponential \(E\) with \(\log|E|\) the affine interpolant of the two edge logarithms. Explicitly take \(E(z)=B_0 e^{-i\ell z}\), where \(B_0=\sqrt{B_-B_+}\) and \(\ell=\log(B_+/B_-)/(2h)\). The quotient is holomorphic, bounded in the strip since \(|E|\ge B_->0\), and continuous on its edges by the positive clearance. Hadamard's three-lines theorem gives \(|F/E|\le1\) throughout the strip. On the two edges \(E\) has constant respective moduli \(B_-,B_+\), at real nodes it has modulus \(B_0=\sqrt{B_-B_+}\), and at the anchor it has modulus \(B_*\). For \(|z_j|\le Z\) set
\[
 \alpha_*^2=\frac{\cosh(2c Z)-\cos(2c t)}{\cosh(2c Z)+\cos(2c t)} .
\]
Each disk factor there has modulus at most \(\alpha_*\). The count is now \(N\le \log(B_*/m)/\log(1/\alpha_*)\). Cardinal interpolation, applied to \(F/E\) at the anchor as above, gives the more precise near-zero estimate
\[
 \max_j|F(z_j)|\ \ge\
 B_0\frac{m/B_*-\alpha_*^N}{(1+\alpha_*^N)H_N}.
 \tag{5}
\]
This bound uses only an upper bound for \(M\) and measured or prescribed node locations. A [fully specified spheroid example](clear-line-spheroid-certificate.md) evaluates it by interval arithmetic.
