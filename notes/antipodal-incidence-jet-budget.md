# Antipodal jet budgets for a single traveling match

Fix strictly nested smooth sound-soft obstacles in \(\mathbb R^3\) with connected exteriors, and fix \(k_0>0\). Let \(F_i,F_o\) be the physical far-field operators acting on distributional incident densities on \(S^2\). Use the outgoing amplitude convention \(e^{ik_0r}A(\omega)/r\) and let
\[
 K=\ker(F_i-F_o),\qquad K_{\mathrm{sm}}=K\cap C^\infty(S^2),\qquad
 r=\dim_{\mathbb C}(K/K_{\mathrm{sm}}).
\]
The restriction of the inner physical total field to the shell injects \(K\) into the complex shell Dirichlet eigenspace at \(k_0^2\), of dimension \(m\). Indeed, a vanishing shell field continues as zero throughout the inner exterior. Its entire incident wave would then be outgoing, so it vanishes. The incident density is determined by the Fourier transform of its pushforward as a compactly supported distribution on the unit sphere. These arguments also show \(r+\dim K_{\mathrm{sm}}\le m\). [Distributional shell and jet restriction](frequency-jet-mismatch.md#the-shell-multiplicity-bounds-vanished-incident-jets)

Antipodal conjugation \(C\) acts on smooth functions by \(Ch(\omega)=\overline{h(-\omega)}\), and extends by the corresponding antilinear pairing to distributions. Corrected time reversal on \(K\) is
\[
             T g=Cg-\frac{ik_0}{2\pi}C(F_i g).
\]
It is an antilinear involution of \(K\), and its difference from \(C\) takes values in smooth densities. In particular the induced map on \(K/K_{\mathrm{sm}}\) is antipodal conjugation. This is the physical identity from native Danus fact `6ed82e79c568ec42`. [Time reversal and smooth correction](resonant-scattering-channel.md#time-reversal-and-the-non-scattering-overlap)

## The factor of two and the angular response

Let \(P\subset S^2\) be finite and disjoint from its antipodal image. Suppose \(W\subset K\) is a complex space of distributions supported on \(P\). Then
\[
                                2\dim W\le r.
\]
Indeed the images of \(W\) and \(TW\) in the quotient are individually injective and independent. Any relation modulo smooth densities reduces to a relation between distributions supported on \(P\) and on \(-P\). Localizing to either set forces that part to be smooth with finite support, hence zero.

In local incidence coordinates at a matching direction \(d_0\), let \(D(\lambda,d)\) denote the full complex far-field difference for the traveling incidence \(e^{i\sqrt\lambda d\cdot x}\), with \(D(\lambda_0,d_0)=0\) and \(\lambda_0=k_0^2\). The complexified angular derivative has a nullspace of dimension \(z\) satisfying
\[
                            2(1+z)\le r . \tag{1}
\]
The delta at \(d_0\) and the \(z\) independent first derivative distributions determined by that nullspace belong to \(K\). To see this, differentiation in the incidence variable commutes with the fixed-frequency linear scattering map, which has a smooth angular kernel. The delta and these first derivative distributions are independent by testing on local affine functions times a cutoff equal to one near \(d_0\). The factor of two then follows from the disjoint antipodal supports. The same proof charges \(q(q+1)\) singular dimensions if all angular partial derivatives of orders below \(q\) vanish at \(d_0\).

On an immersed smooth incident curve \(d(t)\) through the match, if the first \(q\) jets indexed \(0,\ldots,q-1\) vanish, their incident distributions at \(d_0\) are independent. A local coordinate with nonzero derivative on the curve, and its powers multiplied by a cutoff, give a triangular test matrix with nonzero diagonal. The resulting first nonzero far-field derivative has order at most \(\lfloor r/2\rfloor\). The budget also adds over several base directions in a set disjoint from its antipodal image. [Ordinary curve jet restriction](frequency-jet-mismatch.md#the-shell-multiplicity-bounds-vanished-incident-jets)

If \(r\le3\), (1) forces the full angular derivative to be injective, even over \(\mathbb C\). The [signed frequency mass row](frequency-jet-mismatch.md#frequency-detuning-cannot-be-canceled-by-changing-direction) annihilates the angular response at \(\lambda_0\) and maps its frequency derivative to the strictly positive mass of the matched shell field. Consequently the full derivative in the one frequency and two real angular coordinates is injective. Locally the full \(L^2(S^2)\) discrepancy is comparable to \(|k-k_0|+\operatorname{dist}_{S^2}(d,d_0)\). This applies in particular for \(m\le3\), and for \(m=4\) whenever a nonzero smooth common incidence is available.

If \(r\le5\), then the real angular derivative has rank one or two. In the rank-one case choose real local coordinates \((x,y)\) with \(D_x\ne0\) and \(D_y=0\) at the match, at fixed frequency \(\lambda_0\). Then \(D_{yy}\notin\mathbb C D_x\). Otherwise \(\delta_{d_0}\), \(\partial_y\delta_{d_0}\), and a second-order jet with highest term \(\partial_y^2\delta_{d_0}\) and a suitable first-order \(x\) correction would give three independent elements of \(K\) supported solely at \(d_0\). Signs on jet functionals are chosen so that they test the indicated derivatives. Their antipodal partners would imply \(r\ge6\). Taylor expansion now has independent leading angular columns \(xD_x+\tfrac12 y^2 D_{yy}\), with error \(o(|x|+y^2)\). The signed frequency mass row annihilates both columns and separates the frequency column. This gives the two-sided comparison
\[
               \|D(\lambda,d(x,y))\|_2\asymp |k-k_0|+|x|+y^2 . \tag{2}
\]
For any \(r\), a real rank-one derivative gives a variant of (2) in analytic angular coordinates with \(y^2\) replaced by \(|y|^q\), where \(2\le q\le\lfloor r/2\rfloor\). To construct them, choose a real continuous functional \(\ell\) with \(\ell(D_x)\ne0\), and take \(X=\ell(D(\lambda_0,d(x,y)))\) and \(y\) as the new coordinates. The curve \(X=0\) is immersed, stays in the kernel of \(\ell\), and its first nonzero response has order \(q\) with the curve bound above. Thus its leading column and the \(X\) column are real-linearly independent. The joint expansion follows by expanding first on \(X=0,\lambda=\lambda_0\), and then using continuity of the derivatives in \(X,\lambda\). At every rank considered here the angular and frequency columns are analytic functions of the receiver direction. Restriction to any open aperture is injective on their real span, and finitely many point evaluations in that aperture also separate it. Norm equivalence on this finite span and the same expansion yield (2), and its linear or higher-order variants, for the aperture \(L^2\) norm or the maximum over those receivers. [Fixed-pair frequency and angle separation](frequency-jet-mismatch.md#frequency-detuning-cannot-be-canceled-by-changing-direction)

## A uniform angular power bound at arbitrary rank

At a match put \(N=\lfloor r/2\rfloor\ge1\). On a neighborhood of \((k_0,d_0)\), there is a constant \(c>0\) such that
\[
 \|D(k^2,d)\|_{L^2(S^2)}\ge
               c\bigl(|k-k_0|+\operatorname{dist}_{S^2}(d,d_0)^N\bigr). \tag{3}
\]
This lower bound also holds for the \(L^2\) norm on any fixed open receiver aperture, or the maximum over a suitable finite set of receivers in that aperture. All constants and the receiver set may depend on the fixed pair and reference match.

To prove the angular bound, choose real incidence coordinates \(x\) centered at \(d_0\), and write \(F(x)=D(\lambda_0,d(x))\). The incident plane wave depends smoothly on \(x\) in the wall trace norms, and the fixed-frequency exterior solution and far-field maps are bounded linear maps there. Thus the degree-\(N\) Taylor polynomial \(P_N(x)\) of \(F\) has a remainder \(O(|x|^{N+1})\) in \(C(S^2)\). The squared \(L^2\) norm of \(P_N\) is a real polynomial in the two real coordinates, by its finite coefficient Gram matrix.

If \(\|F(x)\|_2/|x|^N\) tends to zero on a sequence of nonzero points tending to zero, the same is true for \(P_N\). Therefore \((0,0)\) is in the closure of the real algebraic graph equation \(b|x|^{2N}=\|P_N(x)\|_2^2\) intersected with the open polynomial condition \(|x|^2>0\). Algebraic curve selection gives a real analytic arc \((x(t),b(t))\) there for positive \(t\), with both coordinates tending to zero. If \(p\ge1\) is the order of \(x(t)\), then \(|x(t)|\asymp t^p\). Since \(b(t)\to0\), along this arc \(P_N(x(t))=o(t^{Np})\) in \(L^2\), and the Taylor remainder gives the same for \(F(x(t))\). [Milnor, *Singular Points of Complex Hypersurfaces*, Lemma 3.1](https://www.jstor.org/stable/j.ctt1bd6kvv)

At the parameter derivative orders \(jp\), \(0\le j\le N\), this vanishing produces \(N+1\) point-supported incident distributions in \(K\). They are independent even if the arc has zero first derivative. Choose a linear coordinate \(\xi(x)\) nonzero on the leading vector of \(x(t)\). Test against \(\xi^j\) times a cutoff equal to one near the base point. This test along the arc vanishes to order exactly \(jp\), so the matrix formed by these derivative orders is triangular with nonzero diagonal. Their antipodal partners force \(r\ge 2(N+1)\), a contradiction. Hence \(\|F(x)\|_2\ge c_1|x|^N\) locally.

Let \(s=\lambda-\lambda_0\). The same lower bound first gives the frequency contribution in the full norm by working in the span of the angular coefficients of \(P_N\) and \(D_\lambda(\lambda_0,d_0)\). The signed frequency functional annihilates all the angular coefficients and is nonzero on the frequency coefficient. Although that functional uses point evaluation, its restriction to this finite-dimensional span is continuous in the \(L^2\) norm. Consequently \(\|P_N(x)+sD_\lambda(\lambda_0,d_0)\|_2\) bounds \(\|P_N(x)\|_2+|s|\) from below by a fixed positive constant times that sum. Subtract the uniform remainder \(O(|x|^{N+1})+o(|s|)\). The same finite span consists of real-analytic receiver functions, so the corresponding aperture and finite-receiver norms are equivalent there. The remainder is small in the full uniform norm, hence also in either receiver norm. This proves (3), since \(s\) is comparable to \(k-k_0\) and the incidence coordinates are comparable to geodesic distance. [Signed frequency mass identity](frequency-jet-mismatch.md#frequency-detuning-cannot-be-canceled-by-changing-direction)

## Opposite jets whose incident waves are harmonic on transverse planes

Some overlapping antipodal spaces still cost two shell dimensions per prescribed jet. Fix an axis \(d_0\) and a real orthonormal transverse frame. At each of \(\pm d_0\), use the angular chart \((t_1,t_2)\mapsto(t_1,t_2,\pm\sqrt{1-t_1^2-t_2^2})\) in the associated frame. Consider the pure point jet functionals generated by the value and the derivatives \((\partial_{t_1}\pm i\partial_{t_2})^j\) at the chart origin, for finitely many \(j\ge1\). Their Herglotz waves are constant multiples of
\[
                (x_1\pm i x_2)^j e^{\pm ik_0 x_3},
\]
with the transverse sign independent of the axial pole. Indeed the exponential test is analytic in the local complex chart and along \((t_1,t_2)=(s,\pm is)\) its third coordinate is exactly the base pole. Each wave is harmonic in \((x_1,x_2)\) on every fixed real plane \(x_3=z\). The same holds for any finite linear combination, including the full order-one point jets at these two poles. The geodesic chart restrictions also show that antipodal conjugation preserves the class of these transverse harmonic jets.

No nonzero such combination can be non-scattering for a bounded smooth sound-soft solid. Zero far field gives zero scattered field by outgoing uniqueness. Its entire incident wave would therefore vanish on the wall. On each nonempty bounded horizontal section of the solid, the planar function is harmonic with zero boundary value: boundary points of that open planar section are on the three-dimensional wall, even at a tangential height. Apply the maximum principle separately to its real and imaginary parts on each section. This gives zero on the solid, and analyticity and Herglotz injectivity force the incident distribution to vanish.

Let \(W\subset K\) now be any finite complex span of these pure harmonic jets at the two opposite poles, and put \(W_0=W\cap CW\). The image of \(W+TW\) modulo smooth functions has dimension \(2\dim W-\dim W_0\), since its pure part is \(W+CW\) and point-supported distributions have zero intersection with smooth functions. Moreover the smooth distributions
\[
                 Tg-Cg=-\frac{ik_0}{2\pi}C(F_i g),\quad g\in W_0,
\]
belong to \(K_{\mathrm{sm}}\) and span a space of dimension \(\dim W_0\). This uses the just-proved exclusion of non-scattering combinations. Thus \(\dim K\ge2\dim W\), including when antipodal singular supports overlap. In particular, if the bare atoms at both \(\pm d_0\) match, then \(\dim K_{\mathrm{sm}}\ge2\). If also \(m\le5\), then \(r\le3\) and the angular derivative is injective at both directions. The same degree count covers paired higher harmonic jets without requiring a space symmetry of either obstacle.

These conditions quantify local incidence sensitivity at an actual single-atom equality. A single atom is compatible with the dimension bound at \(r=2\), where the two singular channels are its original and corrected antipodal partners. The known actual matching differentiated incidences in native Danus fact `dbd6e039a75ab4e5` include a smooth term as well as their paired atom derivatives. The last dimension argument requires pure harmonic jet incidences in \(K\), so those corrected examples do not supply its hypotheses. The single traveling atom remains open at the rank-two endpoint.
