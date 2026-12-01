# Reflection parity excludes some rational crossing angles

Let \(D_1,D_2\) be bounded connected smooth sound-soft domains in \(\mathbb R^3\) with connected exteriors. Suppose an ambient reflection \(S\) exchanges the two solids. Fix any one wavenumber \(k>0\) and one traveling incidence \(e^{ikd\cdot x}\) with \(d\in S^2\). Assume the two full complex far fields agree for this experiment. Let \(p\) be a transverse common boundary point fixed by \(S\), at which the local common exterior wedge belongs to the unbounded common exterior \(G\). If \(\theta\in(0,\pi)\) is the angle between the outward normals, the common exterior tangent wedge has opening \(\omega=\pi-\theta\).

**The reduced numerator of \(\omega/\pi\) must be odd.** In particular if \(\theta/\pi=j/q\) in lowest terms, then \(q-j\) is odd. This excludes a subset of the rational angles left by the [ordinary crossing-angle theorem](exposed-crossing-angle.md), with no analyticity, symmetry of the incident direction, or shell multiplicity assumption. If the reflection changes the incident direction, the first nonzero spatial Taylor degree of any nontrivial real quadrature of the odd difference of the two incident fields' physical totals is at least \(2q\) at \(p\).

## The measured match supplies both parities on the common wedge

Choose an origin in the reflecting plane, so that \(S\) also denotes its linear orthogonal map. A change of origin multiplies observed amplitudes for the same incidence by the same direction-dependent unimodular factors, preserving equality. Denote the physical total of \(D_i\) for direction \(e\) by \(u_{i,e}\). Reflection covariance gives \(u_{1,d}(Sx)=u_{2,Sd}(x)\) in the latter field's exterior. The original match therefore gives a match at \(Sd\) by reflection, with the corresponding observation arguments reflected. Rellich and continuation identify the two totals for each direction on \(G\). The reflection preserves \(G\), so the combinations
\[
                         U_\pm=u_{1,d}\pm u_{1,Sd}
\]
satisfy \(U_\pm(Sx)=\pm U_\pm(x)\) there. By linearity of the direct problem they have zero Dirichlet data on the first wall, and agree on \(G\) with the corresponding combinations for the second wall. [Scattering covariance and Rellich](data-symmetry.md)

The even incident sum is nonzero, with value \(2\) at the origin. More directly it cannot be canceled in the far zone by an outgoing field, since on real rays in the mirror plane its modulus is \(2\). If \(Sd\ne d\), the odd difference is also a nonzero physical total. On a real ray whose direction has distinct scalar products with \(d,Sd\), the mean squared modulus of its incident part tends to \(2\) on long intervals, because the two projected frequencies differ. The outgoing correction tends to zero. For each nonzero combination at least one real quadrature is nontrivial.

## The leading harmonic term

The two realizations of each combination have matching smooth Taylor jets at \(p\), by taking limits of their derivatives from the open common wedge. The first nonzero term \(P\) for a nontrivial real quadrature is a nonzero homogeneous harmonic polynomial, by the Helmholtz equation and the finite boundary order of the harmonic lift \(e^{kt}v(x)\). It vanishes on both wall tangent planes. It has the same mirror parity as its field: the equality under reflection on the open exterior wedge gives the corresponding equality for the leading polynomial on an open set of tangent directions and hence identically. [Boundary finite order, Kenig–Zhao Theorem 1.1](https://arxiv.org/abs/2107.06324) · [Physical Taylor jets at exposed crossings](exposed-crossing-angle.md)

In the normal plane of the rim, put the first coordinate along \(\nu_1+\nu_2\) and the second along \(\nu_1-\nu_2\). The reflection fixes the first and flips the second. The rim tangent lies in the mirror plane and is fixed. The inequalities \(x\cdot\nu_i>0\) give the tangent wedge centered on the positive first coordinate with boundary angles \(\varphi=\pm\omega/2\). Extract from \(P\) the coefficient of the highest power of the coordinate along the rim. It is a nonzero planar homogeneous harmonic polynomial of some degree \(n\ge1\): no higher longitudinal power can contribute to that coefficient in the Laplace equation, and degree zero cannot vanish on the two transverse boundary lines. Its parity under \(\varphi\mapsto-\varphi\) is that of \(P\). Its degree \(n\) is no greater than the full Taylor degree.

For the even field this coefficient is a nonzero multiple of \(r^n\cos(n\varphi)\). Its boundary value gives \(\cos(n\omega/2)=0\), so \(n\omega/\pi\) is an odd integer. Writing \(\omega/\pi=a/q\) in lowest terms, this gives \(q\mid n\) and forces \(a\) odd. For any nontrivial odd quadrature the analogous coefficient is a multiple of \(r^n\sin(n\varphi)\), so \(n\omega/\pi\) is an even integer. The already established odd numerator now gives \(2q\mid n\). These are necessary conditions for the given match, including when both real quadratures of a parity vanish to different orders.

## A new algebraic parameter in the pinching quartic family

For the [pinching pair](bare-overlap-contact-ball.md#exact-separation-in-the-quartic-family-with-a-pinching-overlap), \(D_\pm(\epsilon)=\{(r^2-1)^2\mp2z<\epsilon\}\), horizontal reflection exchanges the solids and fixes the exposed outer equatorial rim. There \(T=4\epsilon(1+\sqrt\epsilon)\) gives \(\cos\theta=(T-1)/(T+1)\). The angle \(\theta=3\pi/5\) is attained at the unique \(\epsilon\in(0,1/4)\) solving
\[
                       4\epsilon(1+\sqrt\epsilon)
                            =\frac{1+\cos(3\pi/5)}{1-\cos(3\pi/5)}.
\]
Indeed the left side increases from zero to \(3/2\), and the right side lies in \((0,1)\). The parameter is algebraic by this equation, and it is irrational. If \(\epsilon\) were rational, the conjugates of \(\cos\theta\) would come from replacing \(\sqrt\epsilon\) by its two signs, so each would be at most \(1/5\). The value \(\cos(3\pi/5)=(1-\sqrt5)/4\) has the conjugate \((1+\sqrt5)/4>1/5\). Here \(\omega/\pi=2/5\) has even numerator. The mirrored-angle test therefore excludes equality of the full complex far fields at this parameter for every positive frequency and each individual incidence. This leaves the remaining finite algebraic candidates subject to the earlier tests.
