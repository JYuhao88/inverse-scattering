# Nonaxial incidence and a rotational discrepancy chamber

Let \(D_1,D_2\subset\mathbb R^3\) be bounded smooth sound-soft obstacles with connected physical exteriors \(X_i=\mathbb R^3\setminus\overline D_i\). Fix \(k>0\), a plane-wave direction \(d\), and an axis line \(\ell\) not parallel to \(d\). Let \(G\) be the unbounded component of \(X_1\cap X_2\), and let \(K=\mathbb R^3\setminus G\) be the filled union. If for either \(i\) a nonempty connected component \(\Omega\) of \(\operatorname{int}K\setminus\overline D_i\) is invariant under all rotations about \(\ell\), then the two full complex far fields at \((k,d)\) differ. The condition is on a single discrepancy chamber and permits a common nonrotational part of the solids. It applies to either containment order and to crossing walls.

Borges and Lai give single-measurement uniqueness when both obstacles are bodies of revolution about the same axis. Their theorem includes pairs without containment. The filled-union formulation below treats a bounded component of the common exterior separately from \(G\), the domain where Rellich's lemma directly identifies the fields. [Borges and Lai, Theorem 3.1, PDF p. 6](https://arxiv.org/pdf/2005.01541#page=6) · [Filled discrepancy regions and their Dirichlet fields](nonnested-signed-mass.md)

## The Dirichlet field in a filled chamber

Suppose the two far fields agree. Rellich's lemma and unique continuation identify the total fields in \(G\). For either \(i\), let \(u=u_i\) be the physical total field on \(X_i\). It vanishes on \(\partial D_i\). A point of \(\partial G\) is on at least one of the two walls, since a point in the open common exterior has a small free ball in a single component of the common exterior. At a point of \(\partial G\setminus\overline D_i\), approach from \(G\) to see that \(u\) takes the zero value of the other obstacle's total field. Thus \(u\) vanishes continuously on \(\partial\Omega\). The boundary traces at wall contacts use its own Dirichlet value. This inference uses equality on \(G\) alone. A bounded common exterior component can lie in \(\Omega\).

The restriction \(v=u|_\Omega\) belongs to \(H^1_0(\Omega)\) even if \(\partial\Omega\) has singularities. Indeed, each signed real component \(w\) is continuous on the closure and has finite \(H^1\) norm by boundedness of the chamber and smooth exterior regularity up to the physical wall. The truncation \(\operatorname{sgn}(w)(|w|-\epsilon)_+\) has compact support in \(\Omega\), belongs to \(H^1(\Omega)\), and tends to \(w\) in \(H^1(\Omega)\). The gradient convergence follows by the Sobolev chain rule and the vanishing of \(\nabla w\) almost everywhere on \(\{w=0\}\). Compactly supported mollification puts each truncation in \(H^1_0\). Hence \(v\) is a weak Dirichlet eigenfield at \(k^2\), and is nonzero by continuation on \(X_i\) and the incident wave at infinity. [Zero-extension argument on filled chambers](traveling-chamber-scattered-mass.md)

## Angular cutoff and continuation from one chamber

Take coordinates with \(\ell\) the \(z\)-axis and put \(\rho_* = \sup_\Omega \rho\), where \(\rho=(x_1^2+x_2^2)^{1/2}\). A translation to these coordinates multiplies both total fields by the same removable incident phase. For every integer \(m\), set
\[
 v_m(x)=\frac1{2\pi}\int_0^{2\pi}e^{-im\gamma}v(R_\gamma x)\,d\gamma.
\]
Rotation preserves \(H^1_0(\Omega)\) and its weak Dirichlet eigenproblem, so \(v_m\) solves the same eigenproblem. Away from the axis, \(\partial_\phi v_m=imv_m\). Since \(\rho<\rho_*\) at every point of the open chamber, a nonzero \(v_m\) with \(m\ne0\) satisfies
\[
 k^2\|v_m\|_2^2=\|\nabla v_m\|_2^2
 \ge \int_\Omega \frac{m^2}{\rho^2}|v_m|^2
 >\frac{m^2}{\rho_*^2}\|v_m\|_2^2.
\]
It follows that the Fourier expansion on each chamber circle has only the modes in \(M=\{m\in\mathbb Z:|m|<k\rho_*\}\). The projections have smooth representatives in \(\Omega\), so vanishing as an \(H^1\) function gives pointwise vanishing. Let \(L=x_1\partial_2-x_2\partial_1\) be the infinitesimal rotation generator. The finite angular expansion implies
\[
 \prod_{m\in M}(L-im)u=0\quad\text{in }\Omega.
\]
The operator in this identity commutes with the free Laplacian. The displayed combination therefore solves Helmholtz on the entire connected \(X_i\), where it vanishes by unique continuation. On any circle outside a sufficiently large ball, integration by parts in the periodic angle implies that the Fourier coefficients of the physical \(u\) outside \(M\) vanish there as well. The argument does not rotate the physical wall or require that \(X_i\) contain the orbit of every point. [Azimuthal cutoff for globally coaxial nested obstacles](incidence-jets.md)

Rotate the transverse coordinate basis so \(d=(s,0,d_z)\) with \(s>0\). Choose a forbidden \(m\) and fix \(\rho_0>0\) with \(J_m(ks\rho_0)\ne0\). At fixed radius \(\rho_0\), the azimuthal coefficient of the incident wave is \(i^m J_m(ks\rho_0)e^{ikd_z z}\) at azimuth zero. Its modulus is constant in \(z\). For large positive \(z\) the whole circle lies in the physical exterior, and the outgoing scattered coefficient is \(O(z^{-1})\) uniformly around the circle. Their sum cannot be zero there. This proves the assertion. The fixed transverse radius yields nondecay without a large-argument estimate for Bessel functions. [Jacobi–Anger expansion](https://dlmf.nist.gov/10.12)

When both walls share the axis, \(G\), \(K\) and each of the discrepancy regions are rotation invariant, and each connected component is invariant by connectedness of the rotation group. Distinct smooth solids are regular open and at least one of the two discrepancy regions is nonempty. Moreover, in this globally coaxial case any one observation azimuthal Fourier coefficient with \(|m|\ge k\rho_*\) already distinguishes the two obstacles, as a function of observation polar angle. Indeed equality of that coefficient would give a match for the corresponding projected incident and total fields by global covariance and Rellich, and the same Dirichlet test gives the contradiction. This extends the single-sector measurement test to crossing pairs.

For an example where only the discrepancy is rotational, take two positive smooth radial graphs about the same origin. Start with a common nonaxisymmetric perturbation supported in a southern patch, and place separate zonal radial perturbations in a disjoint northern latitude band with a sign-changing radial difference. Both graphs can be kept arbitrarily close to the unit sphere in \(C^2\). Their union has connected exterior because it is radial, and each open region where one northern radial graph strictly exceeds the other is rotationally invariant. The sign change can be simple to give a transverse wall intersection in the band. One can arrange the common southern perturbation to depend on azimuth and hence break the rotation group used in the chamber test.

## One prescribed derivative of axial incidence

The local chamber argument also bounds the order to which two axial scattering columns can agree as incidence varies. At the positive axial direction use \(d(\alpha,\beta)=(\alpha,\beta,\sqrt{1-\alpha^2-\beta^2})\) in the coordinates above. For an integer \(m\ge k\rho_*\), the derivative \((\partial_\alpha+i\partial_\beta)^m\) of the incident wave at the chart center is
\[
 (ik)^m(x_1+ix_2)^m e^{ikz}.
\]
For each obstacle the corresponding derivative of the far field is its response to this entire incident wave, by differentiability of the fixed-obstacle outgoing boundary solver. If the full derivative functions agreed, the derived total field would give a Dirichlet eigenfield on \(\Omega\). The same angular polynomial would then force its \(m\)-th mode to vanish on exterior circles far up the axis. The displayed incident derivative has constant positive modulus at any fixed \(\rho_0>0\), where the outgoing correction still decays. Hence these two full derivative functions differ. Neither physical obstacle needs to be invariant under rotation, and the claim leaves equality of the undifferentiated axial data open. The same proof with the order-\(m\) character applies in the finite cyclic setting below when \(m\equiv j\pmod N\) and \(j\) is forbidden. [Incident derivatives and the outgoing solver](incidence-jets.md)

## Finite rotations with an exterior access condition

Suppose a filled discrepancy chamber \(\Omega\subset X_i\) is invariant under \(R\), the rotation through \(2\pi/N\) about \(\ell\), for \(N\ge2\). Let \(X_*\) be the unbounded component of \(\bigcap_{a=0}^{N-1}R^{-a}X_i\), and assume \(\Omega\cap X_*\ne\varnothing\). If \(\lfloor N/2\rfloor\ge k\rho_*\), then equality of the far fields at the nonaxial incidence is impossible. The access assumption is automatic if \(D_i\) is invariant under \(R\).

For \(j\) modulo \(N\), let
\[
 v_j^N(x)=\frac1N\sum_{a=0}^{N-1}e^{-2\pi ija/N}v(R^a x),
 \qquad m_j=\min_{m\equiv j\ (\mathrm{mod}\ N)} |m|.
\]
The character projection again yields a weak Dirichlet eigenfield on \(\Omega\). Its zero extension to \(\mathbb R^3\) belongs to \(H^1\) and has this character since \(\Omega\) is invariant. On almost every full cylindrical circle its Fourier support lies in \(j+N\mathbb Z\). The circle's Fourier energy inequality, integrated with weight \(\rho^{-2}\), gives
\[
 \|\nabla v_j^N\|_2^2\ge m_j^2\int_\Omega\rho^{-2}|v_j^N|^2
 >m_j^2\rho_*^{-2}\|v_j^N\|_2^2
\]
if \(m_j>0\) and the field is nonzero. The estimates can first be made on cylinders bounded away from the axis and then exhausted to that axis. Choose \(j=\lfloor N/2\rfloor\), so \(v_j^N=0\). The finite sum with \(u\) in place of \(v\) is a Helmholtz solution on \(X_*\), and the open overlap with \(\Omega\) makes it zero on \(X_*\) by continuation. At fixed \(\rho_0\) and large \(z\), take the ordinary \(j\)-th angular Fourier coefficient of this finite sum. It equals that coefficient of \(u\) because the finite character projection is the identity on angular frequency \(j\). The fixed-radius incident coefficient again contradicts outgoing decay.

For finite rotations, invariance of \(\Omega\) puts it in the intersection of the rotated exteriors. The continuation just proved requires access to the unbounded component of that intersection. The continuous-rotation proof avoids this condition by using a differential operator defined on a single physical exterior. [Finite rotation estimates for globally invariant nested pairs](complex-escape.md)
