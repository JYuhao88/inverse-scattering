# Quarter-turn meridians have an eight-mode matching requirement

Let \(C_i\Subset C_o\) be two bounded nonempty smooth planar sound-soft sections with connected exteriors, in coordinates \((x,z)\). Assume they share rotation by \(\pi/2\) about the origin and reflection in \(z=0\). If their planar far fields for the axial plane wave \(e^{ikz}\) coincide at some \(k>0\), then the real Dirichlet shell eigenspaces at \(k^2\), split by \(z\)-reflection, obey
\[
                         m_{\rm even}\ge6,\qquad m_{\rm odd}\ge2.   \tag{1}
\]
The real and complex dimensions agree after complexifying each eigenspace. This test uses the actual two real quadratures of the total field for each of four real standing incidences. It strengthens the dimension count from the four traveling inputs alone.

## Two nonparallel antipodal pairs give eight modes

The following boundary fact applies to any two nonparallel directions \(d_1,d_2\) in the plane. No nonzero real linear combination of \(\cos(kd_j\cdot x),\sin(kd_j\cdot x)\), \(j=1,2\), can vanish on the whole boundary of a bounded nonempty smooth region. Such a combination has the form
\[
                       a\cos u+b\cos v,\qquad
        u=kd_1\cdot x+\theta_1,\quad v=kd_2\cdot x+\theta_2
\]
in invertible affine coordinates, with \(a,b\ge0\) and not both zero. If \(a>b\), then at any zero \(|\cos u|\le b/a<1\), so the partial derivative in \(u\) is nonzero. A regular smooth zero curve must have nonzero tangential derivative in \(v\) at every point, but \(v\) has a maximum on each compact boundary component. The case \(b>a\) exchanges the coordinates. If \(a=b>0\), the zero set is the two families of parallel lines from \(2a\cos((u+v)/2)\cos((u-v)/2)=0\). The unoriented tangent of a regular \(C^1\) curve contained in this locally finite grid has one of the two permitted directions, also at crossings by taking a limit from nearby points. Continuity of the tangent on a connected component makes the direction constant. The component would then lie on one line and cannot be a smooth compact boundary curve. An invertible affine change preserves this argument.

It follows by Rellich that scattering by either section is injective on this four-dimensional real span of incident waves. Suppose the four traveling incidences \(\pm d_1,\pm d_2\) all match between the sections. Their linear combinations give matches for the four real standing waves \(I_j\), and each total field \(U_j\) of the inner section has zero Dirichlet trace on both walls. Its real and imaginary parts furnish eight linearly independent real shell modes. Indeed suppose
\[
                 \sum_j a_j\operatorname{Re}U_j+
                         b_j\operatorname{Im}U_j=0
\]
on the shell, with real coefficients. Unique continuation gives the same relation throughout the connected inner exterior. The real incident sum \(\sum_j a_j I_j\) would have to decay along every real exterior ray, since the scattered parts are \(O(r^{-1/2})\). Choose a direction whose projections of the four distinct plane-wave vectors are all different. The Cesàro mean square along this ray tends to the sum of squared Fourier coefficients, forcing all \(a_j=0\). Now \(\sum_j b_j U_j^{\rm sc}\) is a real outgoing field in the exterior, so it vanishes. For instance extracting its ray asymptotic on two radial phase sequences forces zero outgoing amplitude, then apply Rellich. The boundary fact applied to the real incident combination forces every \(b_j=0\).

For a planar quarter-turn symmetry an axial match gives the four traveling matches by rotation covariance. The real inputs \(\cos(kx),\sin(kx),\cos(kz)\) are even under \(z\)-reflection and \(\sin(kz)\) is odd. This proves (1). Without the mirror the total multiplicity lower bound eight still holds. The same total bound holds for any two nonparallel antipodal pairs known to match, including oblique pairs. For example, if reflection exchanges \(d_1\) with \(d_2\), it splits their real standing span into two even and two odd directions, so the shell then has at least four modes in each parity.

## A containing-disk refinement

If \(C_o\subset B_L(0)\), an axial match under these symmetries also requires
\[
                           kL>\min(j_{2,2},j_{6,1}),                 \tag{2}
\]
where \(j_{m,r}\) is the \(r\)-th positive zero of \(J_m\). In fact the standing input \(\cos(kx)-\cos(kz)\) is invariant under the coordinate-axis reflections and changes sign under the quarter-turn. Its two independent real quadratures live in that same character. Extend them by zero from the shell into \(B_L\). Their two-dimensional span has constant Dirichlet Rayleigh quotient \(k^2\), and its disk angular expansion uses just \(\cos(n\varphi)\), \(n=2,6,10,\ldots\). The second disk eigenvalue in this character is \(\min(j_{2,2},j_{6,1})^2/L^2\): the next radial level at order two and the first at order six are the only candidates, by monotonicity in angular order. Min–max gives the weak inequality. At equality, select a nonzero linear combination orthogonal to all disk eigenfunctions below this level within the character. Its Rayleigh quotient attains the next spectral minimum, so it is a disk eigenfunction. It vanishes on the nonempty inner open set, contradicting unique continuation. This improves the [one-mode quarter-turn cutoff](rotational-ring-sections.md), which uses the first level at order two. [Bessel zero ordering](https://dlmf.nist.gov/10.21.iv)

## A uniform generator gap for varying large rings

Let \(R\to\infty\), translate planar sections by \(\rho=R+x\), and revolve them about \(z\). Allow the sections to vary smoothly, with strict smooth meridian limits \(C_i,C_o\) as above, and assume common \(z\)-reflection at each \(R\) so that the [parity generator pencil](parity-generator-pencil.md) is defined. Quarter-turn symmetry is only required of the planar limit. Assume the outer sections are connected, both the planar and revolved exteriors are connected, and \(k_R\to k_*>0\). If at \(k_*\) the limiting planar even multiplicity is less than six or the odd multiplicity is less than two, then
\[
                       s_R\le 1-\delta
\]
for some \(\delta>0\) and all sufficiently large \(R\). The same conclusion holds if \(k_*\) falls under (2)'s exclusion. In particular this applies to ring families approaching a quarter-turn pair with a planar even or odd dimension obstruction, without requiring constancy of the actual three-dimensional shell multiplicities.

For precision, form the planar pencil using the two constant-direction boundary generators \({\cal D}_x^P,{\cal D}_z^P\) on its full planar shell trace spaces. The boundary jump calculation for these operators applies in two dimensions with the outgoing Hankel kernel. Positivity of the two residuals for \(\pm e_z\) gives a planar contraction \(s_*\le1\). If \(s_*=1\), a nonzero trace realizes \({\cal D}_x^P g=0\) and \({\cal D}_z^P g=\pm ik_* g\). Its interior single layer is a multiple of \(e^{\pm ik_*z}\), by the two first-order equations. Exterior Dirichlet gluing and the planar shell trace criterion would then give a forbidden planar match. Hence \(s_*<1\). Set the contraction to zero if either limiting trace space is empty.

To pass to the limit, use the [fixed-azimuthal DtN convergence and trace compactness](ring-generator-gap.md#the-order-one-dtn-convergence). The proof there uses only the smooth meridian kernel bounds and a thin smooth outer collar, so it applies to general smoothly varying sections here. In a general collar the Dirichlet gap follows from one-dimensional Poincaré on normal fibers, with uniformly comparable Jacobians. The two horizontal generator norms together become the planar \(x\)-generator norm in the normalized area \(dS/(2\pi R)\), because their cosine and sine azimuthal factors have squared means summing to one. The axial generator becomes the planar \(z\)-generator. Bounded normalized wall traces of shell eigenfunctions have smoothly convergent subsequences after pullback and gauge. To see the reverse normal-trace bound used for this compactness, a sequence of unit-mass eigenfunctions with vanishing outer trace of their normal derivatives would converge to a nonzero planar Dirichlet eigenfunction with zero outer Cauchy data. Every shell component reaches an outer wall patch, by a path to infinity in the connected inner exterior, so boundary continuation excludes this.

If \(s_R\) has a positive limsup, choose actual traces of both parities which are unit vectors for the respective positive diagonal forms and asymptotically attain it. Their normalized surface norms are bounded since \(k_R\) stays positive. Subsequential compactness and generator convergence keep the limiting diagonal-form norms equal to one and send their mixed pairings to the planar mixed form. Therefore \(\limsup s_R\le s_*<1\). If a limiting sector is empty, this argument instead forces \(s_R\to0\). It also gives one uniform \(\delta\) over compact families of such smooth, strictly separated limits and positive frequencies when the planar obstruction holds at every limiting pair and frequency. The onset radius is qualitative.
