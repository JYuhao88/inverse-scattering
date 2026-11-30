# Incidence derivatives and azimuthal modes for nested axial obstacles

Fix $k>0$ and two distinct bounded $C^2$ sound-soft obstacles $D_0,D_1$ with connected exteriors and $\overline D_0\subset D_1$. Write $G=D_1\setminus\overline D_0$ and let $A_j(\widehat x,d)$ be the complex far field for incidence $e^{ikd\cdot x}$. For the azimuthal results, both obstacles are invariant under rotations about the same known $z$-axis. No equatorial reflection is needed unless specified. Let
$$
d(\alpha,\beta)=(\alpha,\beta,\sqrt{1-\alpha^2-\beta^2}),\qquad
\rho_* = \sup_{x\in G}\sqrt{x_1^2+x_2^2}.
$$

For any integer $m\ge k\rho_*$, the full observation functions of the $m$-th axial incidence derivative $(\partial_\alpha+i\partial_\beta)^m A_j$ differ at $(0,0)$. Moreover, at every nonaxial incidence, the $m$-th **observation azimuthal Fourier coefficient**, as a function of observation polar angle, differs. These are exact discrimination tests with additional incidence data. The existing axial measurement directly determines a backscatter observation row of incidence derivatives via reciprocity.

## Which incidence derivatives follow from the axial measurement

Write $d_0=e_z$ and $\Delta A=A_0-A_1$. Rotational covariance means
$$
\Delta A(R_\gamma\widehat x,R_\gamma d)=\Delta A(\widehat x,d)
$$
for every rotation $R_\gamma$ about the axis. As $R_\gamma d_0=d_0$, the rotation orbit of the measured incidence is a single direction. Differentiating this covariance at axial incidence in the rotation parameter yields observation-axis invariance of the measured column.

The far-field reciprocity identity $A_j(\widehat x,d)=A_j(-d,-\widehat x)$ gives the measured incidence function
$$
A_j(-d_0,d)=A_j(-d,d_0).
$$
Thus a match at axial incidence forces equality of all incidence derivatives evaluated at the specific observation direction $-d_0$. With equatorial reflection symmetry, it also gives the corresponding information at observation direction $d_0$ using the reflected column for incidence $-d_0$. Away from these rows the covariance and reciprocity identities alone do not determine transverse incidence derivatives. For example, the analytic kernel $K(\widehat x,d)=\widehat x_1 d_1+\widehat x_2 d_2$ obeys both identities and vanishes for axial incidence, while its first transverse incidence derivatives are nonzero observation functions. This is an algebraic example for the two identities. [Colton and Kress, reciprocity eq. (3.4), PDF p. 20](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=20)

## A finite-rank bound on matching incidence jets

At fixed $k$, the outgoing solution and its far field depend continuously and linearly on the imposed Dirichlet trace. For example, a combined layer potential solves the exterior problem by an invertible boundary operator independent of incidence. Its density and associated outgoing field can therefore be differentiated using the analytic dependence of the incident boundary trace. Each derivative of a plane-wave total field is the total field for the differentiated entire Helmholtz incident wave. [Borges and Lai, §2.1, combined-layer construction](https://arxiv.org/pdf/2005.01541#page=4)

Suppose all partial incidence derivatives of $\Delta A(\cdot,d(\alpha,\beta))$ through order $q$ vanish at the axial chart origin, as full observation functions. By Rellich and continuation, the inner total field for each derivative agrees with the corresponding outer field on the outer exterior. Its restriction to $G$ solves the Dirichlet eigenfunction equation at $k^2$. All these restrictions are linearly independent over $\mathbb C$. Indeed, if a combination vanished on $G$, continuation would give a vanishing combination on the entire inner exterior. On the plane $z=0$ the corresponding combination of differentiated incident waves is a polynomial in $(x_1,x_2)$, since
$$
\left.\partial_\alpha^a\partial_\beta^b e^{ikd(\alpha,\beta)\cdot x}
\right|_{(\alpha,\beta)=(0,0),\,z=0}=(ik)^{a+b}x_1^a x_2^b.
$$
A nonzero such polynomial cannot equal an $O(|x|^{-1})$ outgoing scattered-field combination on the plane outside a disk. Thus every coefficient vanishes. In particular matching the jets requires
$$
\dim_{\mathbb C}\ker(-\Delta_G^{\rm D}-k^2)\ge\frac{(q+1)(q+2)}2.
$$
The proof of this rank bound needs only strict nesting, and also works in a tangent-plane chart about any incidence direction after a rotation of coordinates.

## A single derivative from the forbidden azimuthal sector

For $L=\partial_\alpha+i\partial_\beta$, differentiate the analytic incident wave along $(\alpha,\beta)=(t,it)$. The square root stays $1$, giving
$$
\left.L^m e^{ikd(\alpha,\beta)\cdot x}\right|_0
=(ik)^m (x_1+i x_2)^m e^{ikz}.
$$
By rotational covariance and uniqueness of the outgoing boundary problem, this incident field and its total response transform by the factor $e^{im\gamma}$ under $x\mapsto R_\gamma x$. If the derivative far fields matched, the inner total derivative would restrict to an eigenfunction $v\in H^1_0(G)$ in that sector. It is nonzero because otherwise continuation would cancel the incident field by the outgoing scattered field on the whole inner exterior. Along a vertical line with fixed $\rho>0$, the incident field has positive constant modulus while the scattered field tends to zero.

The azimuthal derivative of $v$ is $imv$. Off the axis, $|\nabla v|^2\ge \rho^{-2}|\partial_\phi v|^2$. The axis itself has three-dimensional measure zero. Since $G$ is open and bounded, $\rho<\rho_*$ at each point of $G$, and the radial weight gives a strict inequality on the positive-measure nonzero set of $v$ for $m>0$. Testing the shell equation by $v$ yields
$$
k^2\int_G |v|^2=\int_G |\nabla v|^2
\ge \int_G \frac{m^2}{\rho^2}|v|^2 > \frac{m^2}{\rho_*^2}\int_G |v|^2.
$$
Therefore $m\ge k\rho_*$ rules out matching this derivative. In particular at least one partial derivative of the far-field difference of order $\lceil k\rho_*\rceil$ is nonzero. Rotational covariance forces the single pure derivative used here to vanish at axial observation directions, since its azimuthal weight is $m>0$ and those points are fixed by rotation. This explains why its nonvanishing as an observation function does not contradict the fixed-row identity from axial data.

## One Fourier coefficient of one tilted far field

Let $0<\theta<\pi$ and $d_\theta=(\sin\theta,0,\cos\theta)$. On either the spatial field or its observation-direction far field use the azimuthal projection
$$
(P_m f)(x)=\frac{1}{2\pi}\int_0^{2\pi} e^{-im\gamma}f(R_\gamma x)\,d\gamma.
$$
This is obtained from one tilted far-field measurement by integrating along each observation latitude. Projection commutes with the differential equation, the Dirichlet boundary condition on either rotation-invariant obstacle, and the outgoing asymptotics. By the Jacobi–Anger expansion the projected incident wave is
$$
P_m e^{ikd_\theta\cdot x}
=i^m J_m(k\rho\sin\theta)e^{im\phi}e^{ikz\cos\theta}.
$$
It has positive constant modulus along any vertical line with $J_m(k\rho\sin\theta)\ne0$, and such a line exists since $k\sin\theta>0$. If the two projected far fields matched, their common shell eigenfunction would again be nonzero and have azimuthal weight $m$. The same energy estimate rules this out for $m\ge k\rho_*$.

The link with the axial derivative is explicit. For $s=\sin\theta$ near the positive axial direction, the Bessel series on each bounded obstacle boundary gives
$$
P_m A_j(\cdot,(s,0,\sqrt{1-s^2}))
=\frac{s^m}{2^m m!}\, \left.L^m A_j(\cdot,d(\alpha,\beta))\right|_0+O(s^{m+2}).
$$
The expansion holds uniformly in the observation direction by continuous dependence of the far field on boundary data. Hence the first coefficient in this projected difference is at the predicted order and is nonzero for $m\ge k\rho_*$. The expansion identifies the order of vanishing and does not supply a shape-uniform lower bound on its coefficient.

Borges and Lai already prove that a full far field for any one nonaxial incidence determines a sound-soft axisymmetric obstacle of known axis. Their proof uses the same azimuthal decomposition and infinitely many independent shell modes. The explicit cutoff above gives a test with a single projected observation function for nested candidates, and the jet bound quantifies the failure of matching as incidence moves away from the axis. [Borges and Lai, Theorem 3.1 and its proof, pp. 6–7](https://arxiv.org/pdf/2005.01541#page=6)
