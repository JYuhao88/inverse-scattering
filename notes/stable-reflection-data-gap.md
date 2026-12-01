# A stable single-wave data gap from all incidence-preserving mirror symmetries

Let \(E\) be a centered triaxial ellipsoid with three distinct principal semiaxes, and fix \(k>0\) and a unit incident direction \(d\) whose three components in the principal frame are nonzero. Let \(F(\omega)=A_E(\omega,d)\) be its full complex sound-soft far field in the convention \(u^s(r\omega)\sim e^{ikr}F(\omega)/r\). There are positive \(L^\infty(S^2)\) and \(L^2(S^2)\) distances from \(F\) to all data realized by bounded smooth sound-soft obstacles with connected exterior that have a reflection symmetry in some plane parallel to \(d\). In particular the gap covers **all bodies of revolution** with arbitrary location and axis. The comparison size and the reflection-plane offset are unrestricted.

Indeed, every body invariant under rotations about a line has every meridional mirror through that line, since each perpendicular circular orbit is preserved by each such mirror. One can choose the plane through the line parallel to \(d\), including when \(d\) is parallel to the line. This uses no convexity of the body or axial bound on its length.

## Forward cap and compact offsets in the uniform norm

Work in coordinates centered at \(E\). For \(n\perp d\), \(|n|=1\), let \(Q_n=I-2nn^T\). Reflection across the plane \(n\cdot x=h\) is \(x\mapsto Q_nx+2hn\). The far-field covariance at the unchanged incident direction is
\[
 R_{n,h}A(\omega)=e^{-2ikh\,\omega\cdot n}A(Q_n\omega).
\]
Invariance of a solid under that reflection gives \(A=R_{n,h}A\). The map \(R_{n,h}\) is an isometric involution in either norm. Its formula follows by applying the direct scattering problem to the reflected geometry and accounting for the translation phase. [Covariance and the optical theorem](data-symmetry.md#a-common-line-for-symmetries-that-preserve-incidence)

The far field of the ellipsoid is nonzero, since a zero far field leaves the incident wave alone on its Dirichlet wall by Rellich. Consequently the optical theorem gives
\[
 \Im F(d)=\frac{k}{4\pi}\|F\|_2^2>0 .
\]
Let \(m=|F(d)|\), and choose \(0<\theta_0<\pi/2\) such that \(|F(\omega)-F(d)|\le m/4\) whenever the angle to \(d\) is at most \(\theta_0\). If \(|h|\ge H_\infty=\pi/(2k\sin\theta_0)\), put
\[
 \omega=\cos\theta\,d+\sin\theta\,n,\qquad
 \sin\theta=\frac{\pi}{2k|h|}.
\]
Both \(\omega\) and \(Q_n\omega\) lie in the chosen cap, and the phase in \(R_{n,h}\) is \(-1\). Hence \(|F(\omega)-R_{n,h}F(\omega)|=|F(\omega)+F(Q_n\omega)|\ge 3m/2\). This bounds the offsets of any exact mirror symmetry of data sufficiently close to \(F\) in the uniform norm, using only the forward cap.

For \(|h|\le H_\infty\) the parameter set \(\{n\perp d,\ |n|=1\}\times[-H_\infty,H_\infty]\) is compact. Its residual \(\|F-R_{n,h}F\|_\infty\) is continuous and nowhere zero. In fact equality would give the same datum for \(E\) and its reflected congruent ellipsoid, so those two ellipsoids coincide by the pairwise ellipsoid theorem. A reflection preserving \(E\) fixes its center, hence \(h=0\), and preserves each of the distinct principal eigenspaces of its defining quadratic form. Its negative eigenspace \(\mathbb R n\) would thus be a principal line, contrary to \(n\perp d\) and the assumed nonzero principal components of \(d\). [Pairwise ellipsoid uniqueness via the focal disk](triaxial-focal-disk.md)

The compact minimum, combined with \(3m/2\), gives
\[
 \gamma_\infty:=\inf_{n\perp d,\ |n|=1,\ h\in\mathbb R}
                          \|F-R_{n,h}F\|_\infty>0 .
\]
For any reflection-invariant datum \(A=R_{n,h}A\), the isometry and triangle inequality give \(\|A-F\|_\infty\ge\gamma_\infty/2\).

## An \(L^2\) gap with no offset restriction

The uniform-norm cap argument evaluates a single offset-dependent direction. For an \(L^2\) conclusion use the correlation identity
\[
 \|F-R_{n,h}F\|_2^2
 =2\|F\|_2^2-2\Re\!\int_{S^2}
      F(\omega)\overline{F(Q_n\omega)}e^{2ikh\,\omega\cdot n}\,d\omega .
\]
Use \(\mu=\omega\cdot n\) and azimuth \(\varphi\) with transverse frame \(d,n\times d\), writing
\[
 \omega=\mu n+\sqrt{1-\mu^2}\bigl(\cos\varphi\,d+\sin\varphi(n\times d)\bigr).
\]
Then \(d\omega=d\mu\,d\varphi\). The azimuthal integral \(B_n(\mu)\) of \(F(\omega)\overline{F(Q_n\omega)}\) is jointly continuous on the compact set of \(n,\mu\), including \(\mu=\pm1\). It is uniformly bounded, say by \(M_B=2\pi\|F\|_\infty^2\). Let \(\omega_B(\Delta)\) bound its common modulus of continuity in \(\mu\). On an \(N\)-cell partition of \([-1,1]\) with maximum cell length \(\Delta\), approximate each \(B_n\) by its sampled step function. Integration of each step against the exponential gives, for \(h\ne0\),
\[
 \left|\int_{-1}^1 B_n(\mu)e^{2ikh\mu}\,d\mu\right|
       \le 2\omega_B(\Delta)+\frac{N M_B}{k|h|}.
\]
In particular a sufficiently fine fixed partition and then a sufficiently large \(|h|\) make the correlation at most \(\|F\|_2^2/2\), uniformly in \(n\). This is a derivative-free version of uniform Riemann–Lebesgue decay. On the remaining compact set of offsets the \(L^2\) residual has positive minimum by the same pairwise ellipsoid argument, since equality almost everywhere of the continuous patterns would be equality everywhere. We obtain
\[
 \gamma_2:=\inf_{n\perp d,\ |n|=1,\ h\in\mathbb R}
                            \|F-R_{n,h}F\|_2>0 .
\]
Again every invariant datum satisfies \(\|A-F\|_2\ge\gamma_2/2\).

## One forward value and finitely many cell averages

The optical theorem turns finitely many angular averages into a stability test without an angular derivative bound on the unknown comparison. Partition \(S^2\) into finitely many measurable angular cells and choose a complex step function \(\phi\) on them such that \(\|\phi-F\|_2\le\gamma_2/8\). This uses only the known continuous reference. Define from the measurements
\[
 \Delta_0=\bigl|\Im(A(d)-F(d))\bigr|,
 \qquad
 \Delta_1=\left|\Re\int_{S^2}(A-F)\overline{\phi}\,d\omega\right|.
\]
Besides the single forward point, this needs the complex averages of \(A\) over the finitely many cells, or just their specified weighted sum. If \(x=\|A-F\|_2\), the optical theorem for both physical fields and polarization give
\[
 x^2
 =\frac{4\pi}{k}\Im(A(d)-F(d))-2\Re\!\int_{S^2}(A-F)\overline F\,d\omega
 \le \frac{4\pi}{k}\Delta_0+2\Delta_1+\frac{\gamma_2}{4}x .
\]
Thus
\[
                     \frac{4\pi}{k}\Delta_0+2\Delta_1<\frac{\gamma_2^2}{8}
\]
implies \(x<\gamma_2/2\) and excludes all incidence-preserving mirrors and hence every body of revolution. The test uses genuine angular cells. To replace the cell averages by single samples per cell one would need a separate a priori error bound for that quadrature, which is not part of this argument.

## A nonspheroidal analytic reference above the third solid level

Take \(T=\operatorname{diag}(3,2,1)\), \(E=T B_1\), \(d=(1,1,1)/\sqrt3\), and \(k=5\). In physical coordinates let the boundary of \(D_\varepsilon\) be
\[
                  x=T\bigl((1+\varepsilon\omega_1^2\omega_2^2)\omega\bigr),
                   \qquad \omega\in S^2 .
\]
For small positive \(\varepsilon\) these are embedded real-analytic walls, converging smoothly to \(E\), and the solids are strictly convex by the positive curvatures of \(E\). They are nonquadric: reflection in each coordinate plane would force any ellipsoid realizing this wall to be centered with those axes, and its intercepts are unchanged from \(E\), while the wall differs from \(E\) away from the coordinate planes. Moreover \(B_1\subset E\subset D_\varepsilon\), so the third complete Dirichlet level of either \(E\) or \(D_\varepsilon\) is at most \(\lambda_3(B_1)=\alpha_1^2<(3\pi/2)^2<25=k^2\), where \(\alpha_1\) is the first dipole Bessel zero. [Ball third eigenvalue](axial-squeeze-uniqueness.md#explicit-interval-where-the-axial-level-improves-the-criterion)

By smooth direct scattering continuity, \(A_{D_\varepsilon}\to F\) in both angular norms. In particular for all sufficiently small positive \(\varepsilon\) the data are within \(\gamma_\infty/4\) and \(\gamma_2/4\) of \(F\) in the corresponding norms, and satisfy the finite-average test as well. Their distance from each reflection-invariant datum is then at least \(\gamma_\infty/4\) or \(\gamma_2/4\), respectively. The construction works for every fixed \(k>0\) and every fixed incident direction with three nonzero principal components, with tolerances depending on the experiment. It separates the stated symmetry class and makes no all-obstacle uniqueness claim for \(D_\varepsilon\). [Continuity of the direct field under smooth transport](perforated-collar-trace-decay.md#jointly-transported-walls-and-all-real-standing-quadratures)
