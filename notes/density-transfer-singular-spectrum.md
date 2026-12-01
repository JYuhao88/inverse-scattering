# Singular values of the two-wall density-transfer difference

Let \(D_i\Subset D_o\) be bounded connected smooth sound-soft solids in \(\mathbb R^3\) with connected exteriors. Fix \(k>0\), write \(\Gamma_j=\partial D_j\), and take \(X_j=H^{-1/2}(\Gamma_j)\) with any fixed Hilbert Sobolev norms. Let \(J=K^+-K^-:X_o\to X_i\) be the difference of the incoming and outgoing normal-density transfers, with the order \(K^+-K^-\). Write \(m=\dim\ker J\), which is the total complex Dirichlet eigenspace dimension of the shell at \(k^2\). List the nonzero singular values \(s_n(J)\) in descending order and with multiplicity.

For constants \(c,C>0\) and \(B_-,B_+>1\) depending on the fixed pair, the norms, and \(k\), put \(d_L=(L+1)^2\). Then, for every sufficiently large integer \(L\),
\[
 s_{d_L+1}(J)\le C\,\frac{B_+^L}{(L!)^2},
 \qquad
 s_{d_L-m}(J)\ge c\,\frac{B_-^{-L}}{(L!)^2}.
 \tag{1}
\]
In particular \(J\) has infinite rank and
\[
              \log s_n(J)=-\sqrt n\log n+O(\sqrt n).
 \tag{2}
\]
This holds for smooth nonanalytic walls as well as at arbitrary multiplicity. In the lower bound the exact shell nullspace removes at most \(m\) dimensions from a band of test harmonics.

## Two angular smoothing steps

Let \(A:X_o\to H^{1/2}(\Gamma_o)\) be the outgoing interface operator: solve for the field with surface source \(p\delta_{\Gamma_o}\) and zero inner Dirichlet value, then take its trace on \(\Gamma_o\). Let \(G:H^{1/2}(\Gamma_o)\to L^2(S^2)\) be the outgoing exterior Dirichlet-to-far-field map. The centered far-field convention uses \(x=c_0+r\omega\) for one fixed center \(c_0\in D_i\) throughout. On angular densities define \(M_i h=(P_i^-)^{-1}(H_h|_{D_i})\), where
\[
                      H_h(x)=\int_{S^2}e^{ik\omega\cdot(x-c_0)}h(\omega)\,dS_\omega.
\]
The inverse here is the incoming normal-jump construction using the incoming exterior Dirichlet-to-Neumann map on \(\Gamma_i\).

For a density \(p\), its outer outgoing layer minus its transferred inner outgoing layer is exactly the outgoing field defining \(A p\). Indeed it vanishes in \(D_i\), has zero trace on \(\Gamma_i\) by layer continuity, and has exterior source \(p\delta_{\Gamma_o}\). Its far field is \(G A p\). The difference of the outgoing and incoming free kernels is the Herglotz kernel integrated over \(S^2\) with coefficient \(ik/(8\pi^2)\). The factorization with the far-field normalization \(e^{ikr}/r\) is therefore
\[
                          J=\frac{ik}{2\pi}\,M_i G A .
 \tag{3}
\]
The interface operator \(A\) is Fredholm of index zero. Its kernel is the shell normal trace space, of dimension \(m\), and its range has codimension \(m\). It has a bounded inverse on the orthogonal complement of its kernel onto that range. [Incoming and outgoing transfer identity](two-wall-density-transfer.md#far-field-identity-and-the-physical-incidence) · [Fredholm interface and exact kernel](relative-factorization.md)

Let \(\Pi_L\) project onto all angular harmonics of degree at most \(L\). The two angular tails individually satisfy
\[
 \|M_i(1-\Pi_L)\|_{L^2\to X_i}
       \le C_1D_1^L/L!,
 \qquad
 \|(1-\Pi_L)G\|_{H^{1/2}\to L^2}
       \le C_2D_2^L/L!.
 \tag{4}
\]
For the first inequality, approximate the exponential kernel defining \(H_h\) on the inner wall by its Taylor polynomial of degree \(L\) in \(\omega\). For any first spatial derivative, first take the factor \(ik\omega_j\) out and use the degree-\((L-1)\) Taylor polynomial on the remaining exponential. Each approximant is still an angular polynomial of degree at most \(L\). The scalar exponential remainder bounds the error in both the wall value and the spatial gradient by \(C_1D_1^L\|h\|_2/L!\) whenever \(\Pi_L h=0\). These \(C^1\) bounds control its Dirichlet trace in \(H^{1/2}(\Gamma_i)\) and its normal derivative in \(H^{-1/2}(\Gamma_i)\). The formula \(M_i h=\partial_{\nu_i}H_h-\Lambda_i^-(H_h|_{\Gamma_i})\) and boundedness of the incoming Dirichlet-to-Neumann map give (4).

For the second inequality use the exterior Green representation on a fixed enclosing sphere \(\Sigma\), where the exterior solution and its normal derivative are bounded in \(L^2(\Sigma)\) by a constant times the prescribed \(H^{1/2}(\Gamma_o)\) norm. These bounds follow from the direct Dirichlet solution estimate and absorbing a fixed collar of \(\Sigma\) by interior elliptic regularity. The angular kernels are \(e^{-ik\omega\cdot(y-c_0)}\) and its \(y\)-normal derivative. Taylor truncation in the same degrees approximates \(G\) into \(\operatorname{ran}\Pi_L\) with the second error in (4). Orthogonal projection attains at most that error. [Exterior representation and far-field convention](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

By (3), truncating \(J\) to \((ik/(2\pi))M_i\Pi_L G A\) gives a rank at most \(d_L\) approximation. Its remainder includes both tails because \(1-\Pi_L\) is a projection:
\[
          M_i(1-\Pi_L)G=M_i(1-\Pi_L)(1-\Pi_L)G .
\]
The product of (4) and the norm of \(A\) gives the first half of (1).

## Realizing a whole angular band

For every \(h=\sum_{\ell\le L,m'}h_{\ell m'}Y_{\ell m'}\) in the same angular band, form a finite outgoing multipole at \(c_0\) with radial factors \(k i^{\ell+1}h_\ell^{(1)}(k|x-c_0|)\) times \(h_{\ell m'}Y_{\ell m'}(\widehat{x-c_0})\). Its centered far field is exactly \(h\). Its outer Dirichlet trace \(f_h\) therefore satisfies \(G f_h=h\), by exterior uniqueness, and
\[
                  \|f_h\|_{H^{1/2}(\Gamma_o)}
                    \le C_3D_3^L L! \|h\|_2 .
 \tag{5}
\]
Indeed \(k|x-c_0|\) on \(\Gamma_o\) is bounded above and away from zero. The terminating Hankel formula bounds \(h_\ell^{(1)}\) and its first radial derivative on this compact interval by \(C D^\ell(\ell+1)(2\ell-1)!!\). For example the ratio of the coefficient of the inverse power \(\ell-j\) to the leading inverse power \(\ell\) coefficient is at most \(1/j!\). Reverse summation gives the modulus bound, and differentiating each finite term costs at most \(C(\ell+1)\). The addition theorem bounds each angular block and its first spatial derivatives by polynomial factors in \(\ell+1\) times its coefficient norm. To see the gradient bound, sum squared angular gradients over an orthonormal basis of degree \(\ell\): rotational invariance makes the sum constant and its integral is \((2\ell+1)\ell(\ell+1)\). Use \((2\ell-1)!!\le 2^\ell\ell!\) and absorb polynomial factors and finite summation by increasing \(D_3\). This proves the \(C^1\), hence \(H^{1/2}\), bound in (5). [NIST DLMF, terminating spherical Hankel formula](https://dlmf.nist.gov/10.49.E6) · [NIST DLMF, harmonic addition theorem](https://dlmf.nist.gov/14.30.E9)

On the inner side choose a sphere of radius \(r_0>0\) about \(c_0\) with its closure strictly inside \(D_i\) and \(x_0=kr_0\le1\). The restriction of \(P_i^-\) to this sphere, pulled back to the unit sphere, is bounded from \(X_i\) into \(L^2(S^2)\), since its kernel is smooth and separated. By the Herglotz harmonic expansion,
\[
 \|P_i^- M_i h(c_0+r_0\,\cdot)\|_2
                 =4\pi\left(\sum_{\ell\le L,m'}j_\ell(x_0)^2|h_{\ell m'}|^2\right)^{1/2}.
\]
The integral representation of \(j_\ell\) gives \(j_\ell(x_0)\ge\cos(1)x_0^\ell/(2\ell+1)!!\): bound the cosine in the integrand below and integrate the remaining sine power. Since \((2\ell+1)!!\le3^\ell\ell!\), this proves
\[
                      \|M_i h\|_{X_i}\ge c_4D_4^{-L}/L!\,\|h\|_2 .
 \tag{6}
\]
[NIST DLMF, plane-wave expansion](https://dlmf.nist.gov/10.60.E7) · [NIST DLMF, integral representation of \(j_\ell\)](https://dlmf.nist.gov/10.54.E1)

The subspace of \(\operatorname{ran}\Pi_L\) on which \(f_h\in\operatorname{ran} A\) has dimension at least \(d_L-m\), since the range of \(A\) has codimension \(m\). On that subspace lift \(f_h\) by the bounded inverse of \(A\) on \((\ker A)^\perp\), writing the lift as \(p_h\). The lift is injective because \(A p_h=f_h\) and \(G f_h=h\). Then (5) bounds \(\|p_h\|\) above by \(C D_3^L L!\|h\|_2\), while (3) and (6) bound \(\|Jp_h\|=(k/(2\pi))\|M_i h\|\) below by \(c D_4^{-L}\|h\|_2/L!\). The singular-value min–max principle on this lifted subspace gives the second half of (1). Choosing adjacent integers \(L=\sqrt n+O_m(1)\) for the two bounds and using \(\log L!=L\log L+O(L)\) proves (2).

For a rotation-invariant pair whose inner solid contains a point on the axis, use such a center and restrict both wall spaces to the axisymmetric subspaces. Every operator in the proof respects this restriction and the harmonic count becomes \(d_L=L+1\), with \(m\) now the axisymmetric shell dimension. It follows that \(\log s_n(J)=-2n\log n+O(n)\) in the axisymmetric class. If the pair also has an equatorial mirror and its intersection with the axis is inside \(D_i\), center there and restrict further to either mirror parity. The harmonic count is then \(L/2+O(1)\), yielding \(\log s_n(J)=-4n\log n+O(n)\) in each parity. The symmetry refinements use the indicated interior center for the lower bound. The unrestricted result has no such requirement.

## Scope of the residual

The upper bound in (1) rules out a coercive estimate of distance to the shell traces from an unweighted transferred residual, on the full complement, even for analytic walls. The lower bound identifies the sharp leading logarithmic scale of this loss. The corresponding outer interface norm is coercive on that complement by the Fredholm result. For an actual plane wave, \(J\) vanishes on its physical outer density exactly when the two far fields agree. Estimates (1) control the singular spectrum, and they do not determine whether a prescribed plane-wave density lies in the finite-dimensional exact kernel. The exact concentric formulas give an example where low physical rows settle that question despite the severe global loss. [Concentric density transfer and the physical low-row test](spherical-density-transfer.md)
