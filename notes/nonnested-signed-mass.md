# Signed discrepancy masses for a nonnested far-field equality

Fix two bounded smooth sound-soft obstacles \(D_1,D_2\subset\mathbb R^3\) with connected exteriors. Write \(\lambda=k^2>0\), let \(G\) be the unbounded component of their common exterior, and put \(K=\mathbb R^3\setminus G\). For an incident sphere distribution \(g\), denote the physical total field by \(u_j^g\) and its outgoing far field by \(F_j(\lambda)g\), using amplitude convention \(e^{ikr}A(\omega)/r\). Fix \(\lambda_0=k_0^2\) and suppose \(g,h\) belong to the distributional equalizer \(\ker(F_1(\lambda_0)-F_2(\lambda_0))\). Use the notation
\[
 a_h=F_1(\lambda_0)h=F_2(\lambda_0)h,\qquad
 b_g=\partial_\lambda[(F_1-F_2)(\lambda)g]_{\lambda_0}.
\]
The distributions are held fixed when differentiating. Their entire incident fields are smooth in space and frequency. Fixed smooth-boundary combined-field inversion near a positive frequency gives differentiability of their physical total fields up to the walls and of their far fields. [Fixed-surface dependence and distributional incident derivatives](frequency-jet-mismatch.md)

For the two actual physical fields at the equality frequency, define the signed form
\[
 \mathfrak M(g,h)=\int_{K\setminus\overline D_1}u_1^g\overline{u_1^h}\,dx
                  -\int_{K\setminus\overline D_2}u_2^g\overline{u_2^h}\,dx .
\]
It is measured by
\[
 \boxed{\quad \mathfrak M(g,h)=4\pi\langle\overline h,b_g\rangle
                     -2ik_0\int_{S^2} b_g(\omega)\overline{a_h(\omega)}\,d\omega .\quad} \tag{1}
\]
The distribution pairing is bilinear and \(\overline h\) means conjugation without reflection. Neither integration region requires a regular boundary or equality of the two total fields in a bounded component of the common exterior. Such a component is part of both integrals and is retained with its own two physical fields.

## Subtract Green identities before restricting to the discrepancy

Take an enclosing sphere \(S_R\) outside both solids. Rellich makes the total fields for each matched incidence agree on \(G\). The derivative difference \(W_g=\partial_\lambda(u_1^g-u_2^g)|_{\lambda_0}\) is homogeneous outside the sphere since the undifferentiated difference vanishes there. It is outgoing with amplitude \(b_g\): differentiate the fixed-sphere outgoing representation of the difference and use that its undifferentiated Cauchy data vanish on the sphere. This removes every term involving the differentiated Green kernel. In each separate smooth truncated exterior, \(\dot u_j^g=\partial_\lambda u_j^g\) has zero wall value and solves \((\Delta+\lambda_0)\dot u_j^g=-u_j^g\). Green's identity with \(\overline{u_j^h}\) therefore gives
\[
 \int_{S_R}\bigl(\overline{u_j^h}\,\partial_r\dot u_j^g
            -\dot u_j^g\partial_r\overline{u_j^h}\bigr)
             =-\int_{B_R\setminus\overline D_j} u_j^g\overline{u_j^h}\,dx .
\]
Subtract the two equalities. On the right the identical fields in \(G\) cancel, leaving \(-\mathfrak M(g,h)\). On the left the common test field pairs with \(W_g\). The incident part gives exactly \(-4\pi\langle\overline h,b_g\rangle\). Indeed the fixed-sphere representation for \(W_g\) gives this for each test exponential \(e^{-ik_0\theta\cdot x}\), then one pairs with \(\overline h\) in \(\theta\). All angular dependence of the sphere integrals is smooth. The scattered test contribution is \(2ik_0\int b_g\overline{a_h}\) by the incoming and outgoing asymptotics on an expanding sphere. This flux can be evaluated on any enclosing sphere because both fields are homogeneous in the common exterior annulus. This proves (1). [Nested Green pairing and sphere normalization](frequency-jet-mismatch.md#frequency-detuning-cannot-be-canceled-by-changing-direction)

For mutually noncontained solids each discrepancy contains a nonempty open chamber, and restriction to that chamber is injective on the equalizer by connected-exterior continuation and Herglotz injectivity. To justify the Dirichlet interpretation on \(\operatorname{int}K\setminus\overline D_j\), note that \(\partial G\subset\partial D_1\cup\partial D_2\): outside the two walls, a free ball either lies in one interior or is contained in a single component of the common exterior. The matched field of \(D_j\) vanishes on its own wall, and on the part of \(\partial G\) away from its wall it inherits zero trace from the other obstacle through \(G\). The value truncations of each real component therefore lie in \(H^1_0(\operatorname{int}K\setminus\overline D_j)\) and converge to that component in \(H^1\). Each restriction is a Dirichlet eigenfield at \(\lambda_0\). The two terms of \(\mathfrak M\) are genuine positive mass forms on the equalizer in this case, with independent signs in their difference. [Discrepancy chambers and zero-extension tests](traveling-chamber-scattered-mass.md)

## The traveling-wave quadrature matrix from two pairings

Take \(g=\delta_d\) at a single traveling match and put \(a=a_g\), \(b=b_g\). Corrected physical time reversal gives another matched incidence
\[
 Tg=\delta_{-d}-\frac{ik_0}{2\pi}\overline{a(-\,\cdot)},\qquad
 u_j^{Tg}=\overline{u_j^g},\qquad F_jTg=\overline{a(-\,\cdot)} .
\]
When \(h=Tg\) is inserted in (1), its smooth incoming correction cancels the outgoing-product term. Hence
\[
 \mathfrak M(g,g)=4\pi b(d)-2ik_0\int b\bar a,
 \qquad \mathfrak M(g,Tg)=4\pi b(-d).                              \tag{2}
\]
Write \(u_j^g=p_j+iq_j\), and let \(Q\) be the difference of the two real \(2\times2\) Gram matrices of \((p_j,q_j)\) on the two discrepancy regions. Then \(\mathfrak M(g,g)=\operatorname{tr}Q\) and \(\mathfrak M(g,Tg)=Q_{11}-Q_{22}+2iQ_{12}\). In particular the forward/optical pairing and the backward derivative recover every entry. Since \(2\|Q\|_{\mathrm{op}}=|\operatorname{tr}Q|+|Q_{11}-Q_{22}+2iQ_{12}|\), one obtains the conditional quantitative test
\[
    \|b\|_{L^\infty(S^2)}\ge
              \frac{2\|Q\|_{\mathrm{op}}}{8\pi+2k_0\|a\|_{L^1(S^2)}}. \tag{3}
\]
A nonzero signed quadrature matrix therefore forces linear frequency separation near the fixed equality frequency. A stationary full far-field equality forces both discrepancy quadrature Gram matrices to agree, including the mixed entry. The matrix uses the filled discrepancy domains even in geometries with inaccessible pockets. [Physical time reversal](time-reversal.md#the-corrected-incidence-is-an-involution)

## Exact cancellation of the compressed mass for physical Herglotz waves

There are smooth nonnested examples in which \(\mathfrak M\) vanishes on two independent common channels, with actual real and imaginary total fields independent on every open set. One can arrange this with finite atomless angular measures by making the nodal-torus construction of native Danus fact `b20e0c77fd59387b` periodic in the axial coordinate. Its finite-jet interpolation uses the finite-dimensional space of prescribed compatible meridional jets of bounded entire weight-one Helmholtz waves. Choose a finite set of latitude amplitudes \(J_1(\sqrt{k_0^2-\beta_j^2}\,\rho)e^{i\beta_j z}\) whose evaluation columns span that jet space. This is possible by the interpolation theorem in fact `ac5ccbd19e5718e5`. They may be chosen with \(|\beta_j|<k_0\) because polar weight-one projections are zero. Replace each \(\beta_j\) by a close rational multiple of the grid parameter \(\beta=k_0/\sqrt2\). The columns still span the same compatible jet space by continuity of a nonzero rank minor. The targets can therefore still be imposed exactly. Taking the real part of the meridional amplitude preserves the real jet values and the commensurability of the finite axial frequencies. The Bessel-sine grid at frequency \(\beta\) and its interpolant now have a common axial period.

The same exact corner and noncorner jets give a smooth closed analytic nodal torus for the resulting entire wave \(U=e^{i\theta}v(\rho,z)\). Choose this solid and a translate by an integer multiple of the period large enough that their enclosing balls are disjoint. Both have connected exterior, and their common exterior is connected: in either enclosing ball any exterior point can reach its sphere using a path in the exterior of that one solid, while outside both enclosing balls the ambient complement is connected. Both torus walls are Dirichlet nodal walls of \(U\) and of \(\overline U\), so each incoming measure produces zero scattered field on both obstacles. The two physical fields are independent because of the azimuthal factors \(e^{i\theta}\) and \(e^{-i\theta}\) multiplying the same nonzero real amplitude. Here the two discrepancy regions are the two solid interiors in reversed order. Axial periodic translation identifies their full mass Gram matrices for the two common fields. Thus \(\mathfrak M\) vanishes on their two-dimensional channel space. This construction concerns the compressed detector (1) for a pair of atomless Herglotz channels. The full frequency derivative may still be nonzero. For a single pure traveling wave, the existence of a nonnested equality satisfying the simultaneous Gram cancellations remains open.
