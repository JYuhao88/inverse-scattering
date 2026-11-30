# A lower bound on the angular factorial type of physical radiation

Fix \(k>0\), a center \(c\in\mathbb R^3\), and an incident direction \(d\in S^2\). Let \(D_o\) be a smooth bounded positive radial graph about \(c\). Suppose that on an open arc of a great circle in a plane spanned by \(d\) and a real unit vector \(e\perp d\), its radius agrees with a nonconstant rational function \(R(w)\), real and positive on \(|w|=1\) and without poles there. Write
\[
 \Theta(w)=\sigma(w)e+\mu(w)d,\qquad
 \sigma(w)=\frac{w-w^{-1}}{2i},\qquad
 \mu(w)=\frac{w+w^{-1}}2,\qquad X(w)=c+R(w)\Theta(w).
\]
The ambient radial graph can be nonsymmetric and need only agree with this expression on the indicated arc. In particular one may use a positive nonconstant rational axisymmetric radial profile \(R(\mu)\) and axial incidence.

For centered angular data \(F(\omega)\), let \(F_\ell\) be its orthogonal projection onto all spherical harmonics of degree \(\ell\) and define
\[
 \Lambda(F)=\limsup_{\ell\to\infty}
               \bigl(\ell!\,\|F_\ell\|_{L^2(S^2)}\bigr)^{1/\ell}.
\]
Here a centered outgoing amplitude uses \(e^{ikr}F(\omega)/r\) at \(x=c+r\omega\). Multiplication by a nonzero scalar does not affect \(\Lambda\). Translation generally does, so both walls and all angular data in a comparison use the same \(c\).

## A geometric radius from a complex meridian path

Put \(t=R\sigma\) and \(z=R\mu\). If \(R\) has a pole in \(\mathbb C^\times\), choose one of those poles \(w_*\). Otherwise \(R\) is a nonconstant Laurent polynomial. Since \(R(w)=\overline{R(1/\bar w)}\), it has poles at zero and infinity of equal positive order. In this case choose either as \(w_*\). These choices give a pole of \(t\), since the only zeros of \(\sigma\) in \(\mathbb C^\times\) are \(\pm1\). Near \(w_*\), local inversion of a root of \(1/t\) gives a branch \(w(t)\) for large real \(t>0\). Connect one of its points to a point of the given real arc along a compact path that avoids \(0,\infty\) and the zeros and poles of \(R\). Together with the branch tail this is a path \(\mathscr P\). Define
\[
 M(w)=\max(|w|,|w|^{-1}),\qquad
 r_{\mathscr P}=\inf_{w\in\mathscr P}\frac{|R(w)|}{M(w)}>0.                \tag{1}
\]
On the connector the ratio has a positive minimum. If the chosen pole is finite and nonzero, \(M\) stays bounded and \(|R|\to\infty\) there. At zero or infinity \(|R|\asymp M^j\) with integer \(j\ge1\). The inverse branch also has
\[
 z(t)/t\longrightarrow \alpha=i\frac{w_*^2+1}{w_*^2-1},\qquad
 \operatorname{Im}\alpha\ne0,\qquad R(t)^2/t^2\longrightarrow 1+\alpha^2.  \tag{2}
\]
Use \(\alpha=-i,i\) at zero and infinity, respectively. The slope formula is \(\mu/\sigma\), whose imaginary part can vanish only on the unit circle. The last limit follows from \(R^2=t^2+z^2\). For \(\tau=|\operatorname{Im}z|\), there is a strict limiting speed deficit \(\lim|\operatorname{Im}R|/t<\lim\tau/t\). Indeed any square root \(\beta\) of \(1+\alpha^2\) satisfies \(|\operatorname{Im}\beta|<|\operatorname{Im}\alpha|\), and \(2(\operatorname{Im}R/t)^2=|R^2/t^2|-\operatorname{Re}(R^2/t^2)\) is insensitive to the root sign. At zero or infinity one has the stronger \(|R|=o(t)\). [Complex slope and speed calculation](rational-wall-atomic-escape.md#escaping-with-a-real-transverse-coordinate)

## The factorial obstruction

Write \(p=\operatorname{Re}u\), \(q=\operatorname{Im}u\) for the physical total field, and for a real combination \(v=a p+b q\) let \(P_o v(\omega)=\int_{\partial D_o} e^{-ik\omega\cdot(y-c)}\partial_\nu v(y)\,dS_y\). For traveling incidence \(e^{ikd\cdot x}\), every nonzero real pair \((a,b)\) satisfies
\[
 \boxed{\qquad \Lambda(P_o v)\ \ge\ \frac{k r_{\mathscr P}}2 .\qquad}      \tag{3}
\]
For sine or cosine standing incidence the same estimate holds for \(a\ne0\). The estimate also holds for the full scattered amplitude of each of the three incidences. It excludes every bound \(O(C^\ell/(\ell!)^{1+\epsilon})\) with \(\epsilon>0\) under the stated hypotheses, and still excludes certain tails of exact factorial order.

To prove (3), let \(S_v\) be the physical outgoing single layer for the real normal trace of \(v\), whose centered far field is \(P_o v/(4\pi)\). The identity \(u=I-S_p-iS_q\) in the exterior, and its continuous limit at the wall, give
\[
 \operatorname{Re}S_v=a\operatorname{Re}I+b\operatorname{Im}I+H
 \quad\text{on }\partial D_o ,
 \tag{4}
\]
where \(H=\operatorname{Im}S_{a q-b p}\) is an entire Herglotz wave with a smooth density. The latter assertion follows from the kernel \(\sin(k|x-y|)/(4\pi|x-y|)\), which is \(k/(16\pi^2)\) times the unnormalized sphere integral \(\int_{S^2}e^{ik\omega\cdot(x-y)}\,dS_\omega\). The traveling atomic term in (4) is a nonzero real combination of sine and cosine precisely when \((a,b)\ne(0,0)\). For a pure standing incident field it is \(aI\). [Physical wall identity and smooth correction](rational-wall-atomic-escape.md#identifying-the-atomic-coefficient-on-the-wall)

Use an orthonormal **real** basis \(Y_{\ell m}\) on the sphere. Write the outgoing expansion in the exterior of a containing sphere as
\[
 S_v(c+r\omega)=\sum_{\ell,m} C_{\ell m}h_\ell^{(1)}(kr)Y_{\ell m}(\omega).
\]
The norm of the block \(C_\ell=(C_{\ell m})_m\) is \(k/(4\pi)\) times \(\|(P_o v)_\ell\|_2\), since \(h_\ell^{(1)}(kr)\sim(-i)^{\ell+1}e^{ikr}/(kr)\). For fixed \(\ell\), restriction to \(\Theta(w)\) makes \(\sum_m C_{\ell m}Y_{\ell m}(\Theta(w))\) a Laurent polynomial with powers from \(-\ell\) to \(\ell\). Each Laurent coefficient is bounded by the supremum on the unit circle, which is at most \(\sqrt{(2\ell+1)/(4\pi)}\|C_\ell\|\) by the addition theorem. Therefore the absolute value of the restricted block is at most \((2\ell+1)^{3/2}(4\pi)^{-1/2}\|C_\ell\|M(w)^\ell\). The same holds with the coefficients conjugated. [DLMF, spherical harmonic addition theorem](https://dlmf.nist.gov/14.30.E9) · [Exterior outgoing coefficients](finite-standing-multipoles.md#the-finite-multipole-and-a-real-analytic-wall-arc)

Two bounds from the terminating Hankel formula will be useful for complex \(\zeta\ne0\), for each of the outgoing and incoming functions:
\[
\begin{split}
 |h_\ell^{(1,2)}(\zeta)|
 &\le \frac{e^{|\operatorname{Im}\zeta|+|\zeta|}}{|\zeta|}
                  \frac{(2\ell-1)!!}{|\zeta|^\ell},\\
 |h_\ell^{(1,2)}(\zeta)|
 &\le \frac{e^{|\operatorname{Im}\zeta|}}{|\zeta|}
                  \left(1+\frac{\ell}{|\zeta|}\right)^\ell .
\end{split}                                                           \tag{5}
\]
In the first formula use \((-1)!!=1\). The coefficient at power \(\zeta^{-s}\) after taking out the exponential and \(1/\zeta\) has modulus \(a_{\ell,s}=(\ell+s)!/(2^s s!(\ell-s)!)\). For \(0\le j\le\ell\) the ratio \(a_{\ell,\ell-j}/a_{\ell,\ell}\) is \(1/j!\) times \(\prod_{\nu=0}^{j-1} 2(\ell-\nu)/(2\ell-\nu)\), hence at most \(1/j!\). Summing in reverse order proves the first bound. For the second use \(a_{\ell,s}\le\binom{\ell}{s}\ell^s\). [DLMF, coefficients](https://dlmf.nist.gov/10.49.E1) · [Outgoing Hankel formula](https://dlmf.nist.gov/10.49.E6) · [Incoming Hankel formula](https://dlmf.nist.gov/10.49.E7)

Suppose contrary to (3) that \(\Lambda(P_o v)<k r_{\mathscr P}/2\), and choose \(\eta\) strictly between them. The block coefficients after including the Laurent polynomial prefactor \((2\ell+1)^{3/2}(4\pi)^{-1/2}\) are bounded by \(C\eta^\ell/\ell!\), with \(C\) independent of \(\ell,w\). This follows by first choosing a smaller exponential constant strictly above the limsup. By \((2\ell-1)!!/\ell!=2^{-\ell}\binom{2\ell}{\ell}\le2^\ell\), the first bound of (5) gives locally uniform absolute convergence for the outgoing sum on the open set
\[
 w\in\mathbb C^\times,\qquad R(w)\ \text{finite},\qquad
 \frac{|R(w)|}{M(w)}>2\eta/k .                                          \tag{6}
\]
This also holds for the sum with \(h^{(2)}\) and conjugated coefficients. The real radial graph ensures that each real ray of the starting arc stays exterior for \(r>R(w)\). The same estimates with real radial variable \(r\) replacing \(R(w)\) show convergence and analyticity for all \(r>R(w)\) on a sufficiently small starting arc in (6). There the outgoing expansion agrees near infinity with the actual layer, so the real radial identity theorem gives agreement along the entire exterior radial interval. Continuity extends the equality to the wall. On that arc the incoming expansion represents the complex conjugate of the outgoing value, as the basis and \(R\) are real. Thus their half-sum represents \(\operatorname{Re}S_v\) on the arc, and its analytic continuation satisfies (4) in the component of (6) containing \(\mathscr P\).

On the terminal branch at zero or infinity, the first bound of (5) sums to \(O(e^{k|\operatorname{Im}R|+k|R|}/|R|)\) by (1) and the strict choice of \(\eta\). This is \(o(e^{k\tau})\) by \(|R|=o(t)\) and (2). At a finite nonzero pole, use the second bound of (5) and
\[
 (1+\ell/|\zeta|)^\ell\le2^\ell\bigl[1+(\ell/|\zeta|)^\ell\bigr],
 \qquad \ell^\ell\le e^\ell\ell!.
\]
The first contribution now sums with \(e^{2\eta M(w)}=O(1)\), and the second is bounded by a geometric sum with ratio \(2e\eta M(w)/(k|R(w)|)\to0\). The total is \(O(e^{k|\operatorname{Im}R|}/|R|)=o(e^{k\tau})\) by the strict speed deficit. These estimates cover the continued half-sum in (4).

For a smooth angular density, its Herglotz wave divided by \(e^{k\tau}\) tends to zero by dominated convergence. The center and transverse coordinate are real, so the modulus of the normalized integrand apart from the density is \(\exp[-k\tau(1+\operatorname{sgn}(\operatorname{Im}z)\,\omega\cdot d)]\). The sign is eventually fixed by (2), and the sole exceptional pole has zero surface measure. The normalized modulus of the atomic term in (4) tends to \(\sqrt{a^2+b^2}/2\) for traveling incidence and to \(|a|/2\) for a pure sine or cosine incident wave. In each case the growing exponential has modulus \(e^{k\tau}\), and the opposite exponential has modulus \(e^{-k\tau}\). This contradicts (4). For the **full** scattered amplitude, use its outgoing expansion alone and the equation \(u^s=-I\) on the wall. If necessary, conjugate the terminal path by \(w\mapsto1/\bar w\) to make \(\operatorname{Im}z<0\) for traveling incidence \(e^{ikd\cdot x}\). This preserves \(M\), the starting real arc and \(r_{\mathscr P}\). The standing amplitudes need no such choice. [Normalized Herglotz and atomic limits](rational-wall-atomic-escape.md#a-smooth-correction-cannot-cancel-the-atomic-term)

## A fixed-pair consequence with no frequency cutoff

If a smooth bounded sound-soft obstacle with connected exterior \(D_i\) lies strictly inside \(D_o\) and \(\overline D_i\subset\overline B(c,R_i)\), its centered far field satisfies
\[
 \Lambda(A_i)\le k R_i/2 .                                               \tag{7}
\]
The inner layer and the plane-wave expansion bound its coefficient block by a constant times \(\sqrt{2\ell+1}\,(kR_i)^\ell/(2\ell+1)!!\), using \(|j_\ell(s)|\le s^\ell/(2\ell+1)!!\) for \(s\ge0\) and the addition theorem. Since \((\ell!/(2\ell+1)!!)^{1/\ell}\to 1/2\), (7) follows. The same bound applies to its real trace quadratures. At a match the full amplitudes agree. For either wall, in the notation \(P v(\omega)=\int e^{-ik\omega\cdot(y-c)}\partial_\nu v(y)\,dS_y\), the full amplitude is \(-(P p+iP q)/(4\pi)\). Because \(p,q\) have real normal densities, \(P p(-\omega)=\overline{P p(\omega)}\) and \(P q(-\omega)=\overline{P q(\omega)}\). Hence the full amplitude and its antipodal conjugate determine \(P p,P q\) separately, so the corresponding quadrature amplitudes also agree. Consequently every match requires
\[
 \boxed{\qquad R_i\ge r_{\mathscr P}.\qquad}                             \tag{8}
\]
This is a geometric exclusion for this class at every \(k>0\), with no hypothesis on inner curvature, symmetry, moments, trapping, or Dirichlet multiplicities. It requires the same specified incidence as the rational great circle and does not address pairs satisfying (8). [Upper factorial bound from the inner layer](fixed-frequency-scattering.md#a-factorial-test-with-an-explicit-inner-radius) · [DLMF, spherical Bessel integral](https://dlmf.nist.gov/10.54.E1)

For an explicit example let the outer radial function be \(a_0[1-(u_0\cdot\omega)^2/4]\), with \(a_0>0\) and fixed unit \(u_0\). For **any** incidence \(d\), choose a great-circle plane containing \(d\) and \(u_0\). Then \(u_0\cdot\Theta(w)=(\lambda w+\bar\lambda/w)/2\) with \(|\lambda|=1\). Start the path along \(w=i\bar\lambda s,\ s\ge1\). Here
\[
 M=s,\qquad \frac{|R|}{M}=a_0[1+(s-s^{-1})^2/16]/s .
\]
For \(1\le s\le2\) this is at least \(a_0/2\), and for \(s\ge2\) it is at least \(a_0(1/s+9s/256)\ge3a_0/8\). Since the leading coefficient of \(R\) at infinity has modulus \(a_0/16\), the ratio \(|R|/M\) tends to infinity uniformly in \(\arg w\). At sufficiently large modulus one may therefore connect from the initial ray to the selected real-transverse terminal branch near infinity without lowering the bound \(3a_0/8\). Hence any smooth inner obstacle with connected exterior contained in a centered closed ball of radius less than \(3a_0/8\) has different full traveling far field for **every** incident direction at **every** positive frequency.

The lower bound here concerns a single center and an infinite angular tail, while the [finite-source obstruction](rational-wall-atomic-escape.md) allows arbitrary finite real source centers. The [finite far-field tail comparisons](finite-farfield-tail.md) treat an exact *difference* with finite angular support, such as a comparison to a ball. Here a strict inequality \(R_i<r_{\mathscr P}\) actually forces \(\Lambda(A_o-A_i)=\Lambda(A_o)>0\). Indeed \(\Lambda\) of a sum is at most the maximum of the two types by the triangle inequality on each coefficient block, and this gives equality when the two types differ. In particular the measured difference then has infinitely many nonzero spherical harmonic degrees about \(c\). If the two individual types coincide this argument gives no lower bound for their difference. At an exact-double standing match (3) constrains the atomic-bearing line modulo the pure imaginary standing mode. The type of the pure imaginary standing mode and exclusion of all compatible double resonances remain open here.
