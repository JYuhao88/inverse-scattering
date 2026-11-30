# Measuring two real radiation directions from one complex far field

Use the outgoing convention \(s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\) and write \(f=-4\pi A\). The obstacle is bounded, sound-soft and smooth with connected exterior. The normal \(\nu\) points out of the obstacle. For a prescribed incident wave \(I\), the physical layer representation \(u=I-S(\partial_\nu u)\) in the exterior gives \(f=P(\partial_\nu u)\), where
\[
 Pt(\omega)=\int_\Gamma e^{-ik\omega\cdot x}t(x)\,dS_x,\qquad
 \mathcal C f(\omega)=\overline{f(-\omega)}.
\]
The antiunitary involution \(\mathcal C\) fixes \(Pt\) for every real density \(t\). Consequently the two measured functions
\[
 \widehat p=\frac{f+\mathcal C f}{2},\qquad
 \widehat q=\frac{f-\mathcal C f}{2i}
\]
are exactly the radiations of \(\partial_\nu\operatorname{Re}u\) and \(\partial_\nu\operatorname{Im}u\). These identities hold for a complex traveling incident wave with no geometric symmetry. In that setting the real and imaginary parts describe two real quadratures of the total field. They do not separately impose the outgoing condition for real standing incidence. [Physical single-layer normalization](resonant-incidence-test.md#an-exact-interior-test-using-only-shell-modes)

## Splitting one traveling observation into two standing observations

Suppose the obstacle is invariant under reflection in an equatorial plane perpendicular to the incident unit direction \(d\). For a pair, use the common plane. Let \(c\) lie on that plane and express all fields in coordinates \(x'=x-c\). The input \(e^{ikd\cdot x}\) acquires the constant factor \(e^{ikd\cdot c}\) in these coordinates. Divide the total field by that factor to keep unit plane-wave incidence \(e^{ikd\cdot x'}\). The outgoing phase also changes, since \(|c+r\omega|=r+\omega\cdot c+O(r^{-1})\). Thus the normalized measured amplitude about \(c\) is
\[
 A_+(\omega)=e^{ik(\omega-d)\cdot c}A_{\rm original}(\omega).
\]
Let \(R\) be the now linear reflection, \(Rd=-d\). Reflecting the physical solution gives the field for the opposite incidence, whose amplitude is \(A_-(\omega)=A_+(R\omega)\). The amplitudes of the outgoing solutions for \(\cos(kd\cdot x')\) and \(\sin(kd\cdot x')\) are therefore
\[
 A_e=\frac{A_++A_+\circ R}{2},\qquad
 A_o=\frac{A_+-A_+\circ R}{2i}.
\]
Reflection suffices for this split. Without it the single traveling measurement still gives its two real quadratures by \(\mathcal C\), while the separate real standing scattering solutions require the opposite-incidence observation or another justified relation. [Mirror standing fields](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

When the obstacle is also invariant under rotation about the axis \(c+\mathbb R d\), take \(c\) at the axis-plane intersection. A half-turn about that axis already suffices in place of continuous axial symmetry. That half-turn composed with \(R\) is inversion through \(c\). The unit standing incidences are invariant under the half-turn, so each standing amplitude satisfies \(f(-\omega)=\varepsilon f(\omega)\), with \(\varepsilon=+1\) for the even sector and \(\varepsilon=-1\) for the odd sector. Here and below use \(f=-4\pi A_e\) or \(f=-4\pi A_o\) when testing a standing sector. Then \(\mathcal C f=\varepsilon\overline f\), and
\[
 (\widehat p,\widehat q)=
 \begin{cases}
 (\operatorname{Re}f,\operatorname{Im}f), &\varepsilon=+1,\\
 (i\operatorname{Im}f,-i\operatorname{Re}f), &\varepsilon=-1.
 \end{cases}
\]
The origin and phase convention thus matter for the pointwise identification with real and imaginary parts. For the full sphere, translating and re-normalizing a traveling wave preserves the eigenvalues of the radiation Gram matrix below. In fact its new \(f\) is \(e^{ik(\omega-d)\cdot c}f(\omega)\), so the angular norm is unchanged and the integral of \(f(\omega)f(-\omega)\) changes by the constant phase \(e^{-2ikd\cdot c}\).

## Exact Gram formula and two-angle rank witness

On the full sphere let \(G\) be the Gram matrix of \(\widehat p,\widehat q\) with real inner product \(\operatorname{Re}(\cdot,\cdot)_{L^2}\). Their complex inner product is already real by \(\mathcal C\)-invariance. Writing \(f=\widehat p+i\widehat q\) gives
\[
 \operatorname{tr}G=\|f\|^2,\qquad
 \int_{S^2} f(\omega)f(-\omega)\,d\omega
 =\|\widehat p\|^2-\|\widehat q\|^2+2i\,G_{12}.
\]
The eigenvalue formula for a real symmetric \(2\times2\) matrix therefore gives
\[
 \boxed{\quad
 \lambda_{\min}(G)=
 \frac{\|f\|^2-\left|\int_{S^2}f(\omega)f(-\omega)\,d\omega\right|}{2}.
 \quad} \tag{1}
\]
Equivalently \(\sqrt{\lambda_{\min}(G)}=\inf_\theta\|f-e^{2i\theta}\mathcal C f\|/2\). For a fixed phase the latter expression is the distance to the fixed real form rotated by that phase. This follows by orthogonally projecting in the underlying real Hilbert space onto the fixed real form of the antiunitary involution.

In a standing sector with the parity reduction, on any nonempty open aperture \(O\subset S^2\) define \(G_O\) to be the real \(L^2(O)\) Gram matrix of the restricted quadratures. Replacing the aperture matrix by the Gram matrix of \((\operatorname{Re}f,\operatorname{Im}f)\) preserves its eigenvalues. The exact formula is
\[
 \begin{aligned}
 d_O(f)^2
 &:=\inf_{\theta\in\mathbb R}\|\operatorname{Im}(e^{-i\theta}f)\|_{L^2(O)}^2\\
 &=\lambda_{\min}(G_O)
  =\frac{\|f\|_{L^2(O)}^2-\left|\int_O f(\omega)^2\,d\omega\right|}{2}.
 \end{aligned} \tag{2}
\]
The infimum is the squared distance from \(f|_O\) to functions taking all their values on a single real line through zero in \(\mathbb C\). Formula (2) uses no antipodal pairing inside \(O\). It uses the global symmetry to identify the measured quadratures pointwise on \(O\). A complementary determinant identity follows by expanding the square,
\[
 \det G_O=\frac12\int_O\!\int_O
      \left[\operatorname{Im}\bigl(\overline{f(\omega)} f(\eta)\bigr)\right]^2
      \,d\omega\,d\eta.
\]

The physical far field is real analytic on the sphere, as also follows by differentiating its compact-source Fourier representation. Hence rank two on the full sphere is equivalent, for **each** nonempty open \(O\), to rank two on \(O\), or to the existence of two points \(\omega_1,\omega_2\in O\) with
\[
 \operatorname{Im}\bigl(\overline{f(\omega_1)}f(\omega_2)\bigr)\ne0.
\]
Indeed if all pairs in \(O\) were collinear, either \(f\) would vanish there or any fixed nonzero value would set the phase of a real line containing the other values. The resulting real linear relation would extend to the sphere by analyticity. The converse follows immediately from a nonzero determinant. For rank two, the witnessing pairs form an open dense set of full product surface measure in \(O\times O\), since the determinant is a nonzero real-analytic function on the connected product of spheres. Without the parity reduction, the same existence assertion uses the complex determinant of two rows \((\widehat p(\omega_j),\widehat q(\omega_j))\). Global real independence implies complex independence because \(\mathcal C\) fixes both functions, and analytic continuation preserves independence on every open aperture. Computing those rows then requires the corresponding antipodal values of \(f\). [Mityagin, analytic zero sets and measure](https://arxiv.org/abs/1512.07276)

## What one noisy aperture certifies

If the standing field on \(O\) is already isolated and \(\|\widetilde f-f\|_{L^2(O)}\le\epsilon\), distance to the phase-collinear cone is \(1\)-Lipschitz. Moreover \(G-G_O\) is positive semidefinite. Thus
\[
 \sqrt{\lambda_{\min}(G)}\ \ge\ d_O(f)\
 \ge \bigl(d_O(\widetilde f)-\epsilon\bigr)_+.
\]
This gives a quantitative full-sphere rank certificate from an \(L^2\) error bound on one angular aperture. For raw traveling data on an aperture \(U\), the standing split can be made with controlled error on the reflection-invariant part \(U\cap R U\) by the symmetric or antisymmetric projection; those projections are \(L^2\) contractions there. Additional rotational symmetry may supply reflected values from other points of the same aperture. Analytic continuation of exact data can determine beyond an unpaired aperture, but this argument gives no corresponding continuation bound for noisy data.

If only two noisy values \(\widetilde f_1,\widetilde f_2\) are known with complex error bounds \(\epsilon_1,\epsilon_2\), their determinant differs from the true two-point determinant by at most
\[
 \epsilon_1|\widetilde f_2|+\epsilon_2|\widetilde f_1|+\epsilon_1\epsilon_2.
\]
A measured determinant exceeding this error in modulus certifies exact rank two. For the two-row matrix \(\widetilde M\) with rows \((\operatorname{Re}\widetilde f_j,\operatorname{Im}\widetilde f_j)\), the lower bound \(\bigl(\sigma_{\min}(\widetilde M)-\sqrt{\epsilon_1^2+\epsilon_2^2}\bigr)_+\) controls the actual smallest **discrete** singular value. Isolated point values alone give no quantitative \(L^2\) lower bound by this reasoning. Even analytic parity-constrained functions can take fixed noncollinear values at two prescribed polar angles while their \(L^2\) norms tend to zero. For the even case, let \(s=\mu^2\), take distinct \(s_1,s_2\in(0,1)\), and use real and imaginary parts
\[
 B_{j,n}(s)=\frac{s-s_{3-j}}{s_j-s_{3-j}}
             \bigl(1-(s-s_j)^2\bigr)^n,\quad j=1,2.
\]
Their values at \(s_1,s_2\) give \(f_1=1,f_2=i\) and their norms vanish by dominated convergence. Multiplying each term by \(\mu/\mu_j\) gives the odd version. These are examples about analytic interpolation, without a claim that they are physical scattering data.

A certified local modulus of continuity bridges this gap. Choose disjoint angular balls \(B_j\subset O\) about the two sample sites and suppose \(|f(\omega)-f(\omega_j)|\le L\delta_j\) for \(\omega\in B_j\), where \(\delta_j\) bounds the radius in Euclidean distance on the sphere. The matrix of complex averages, viewed as two real rows, differs from \(\widetilde M\) by Frobenius norm at most \(\bigl(\sum_j(\epsilon_j+L\delta_j)^2\bigr)^{1/2}\). Jensen's inequality on each ball then gives
\[
 \lambda_{\min}(G_O)\ \ge\
 \min_j |B_j|
   \left(\sigma_{\min}(\widetilde M)
         -\sqrt{\sum_j(\epsilon_j+L\delta_j)^2}\right)_+^{\,2}.
\]
Indeed for each unit coefficient vector, the sum of the unweighted squared projections of the two averaged rows is bounded below by the averaged-row matrix's smallest squared singular value. The continuous integral bounds the area-weighted sum by Jensen. For \(f=Pt\) one may take \(L=k B_0\|t\|_{L^1(\Gamma)}\) when \(\Gamma\subset\{|x|\le B_0\}\) in the chosen coordinates. This follows directly by bounding the difference of the two phases in the kernel.

## Consequences for a single obstacle and for a shell

There is a direct resonance inference from an exact rank deficiency even for a **single** obstacle. Write \(I=I_R+iI_I\), \(p=\operatorname{Re}u,\ q=\operatorname{Im}u\), and suppose \(a\widehat p+b\widehat q=0\) for a nonzero real pair \(a,b\). The radiating layer of its real normal trace vanishes in the exterior by Rellich. Taking real and imaginary parts of the physical layer representation then gives
\[
 a p+b q
   =a I_R+b I_I+\frac{k}{16\pi^2}H_{a\widehat q-b\widehat p}
        \quad\text{in the exterior},
 \qquad
 H_h(x)=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,d\omega .
\]
The right side is entire and vanishes on the wall. The real field \(a p+b q\) is nonzero for all nonzero \((a,b)\) under the stated traveling or pure standing incidences. For traveling incidence this follows from the two axial phases at infinity and the uniform decay of scattering. For a pure standing incidence the real part has the incident standing term, while the imaginary part decays. That imaginary part cannot vanish identically, since a real outgoing scattered field would vanish and the pure standing wave alone cannot vanish on the whole boundary of a bounded nonempty domain. Hence the displayed entire field restricts to a nonzero solid Dirichlet eigenfunction at \(k^2\), in the same sector when applicable. Exact rank one therefore certifies solid resonance, and nonresonance implies measured rank two. Two equal exact rank-one observations force both solids to resonate, whether or not their geometries are nested. The explicit entire field computed from the data must vanish on each candidate wall.

For a nested match, the measured quadratures are radiations of two actual shell modes. Any certified rank-two observation therefore puts at least two units into the radiation term of the spectral budget, without a polynomial-wall assumption or any use of an approximate far-field ansatz. At exact shell multiplicity two it forces the nonradiating kernel of that shell sector to vanish. Conversely, for geometries where a hypothetical match itself forces those two physical radiations to be independent, an exact rank-one observation excludes the match before any shell eigenmode computation. [Spectral budget](interface-spectral-budget.md) · [Polynomial-wall rank obstruction](polynomial-wall-trace-rank.md)
