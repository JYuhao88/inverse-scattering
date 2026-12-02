# Two physical phases must fit the same aperture-broadened cavity spectrum

Fix \(s>0\), a reference center \(c\), a pocket center \(p\) with \(|p-c|=2s\), and \(b=4s\). Write \(P=B_s(p)\). For \(0<t<1/4\) put
\[
 M_t=\operatorname{diag}(1-t,1-2t,1-3t),\qquad
 P_t=p+M_t B_s(0),\qquad n_*=(1,1,1)/\sqrt3,\qquad y_t=p+sM_t n_* .
\]
For the common incident traveling plane wave \(e^{ikd\cdot x}\), let \(A_D,A_C\) be the full complex outgoing far fields of bounded connected smooth sound-soft obstacles with connected exteriors. The pocket \(P_t\) is free space inside the physical exterior of \(C\). Let \(W=\partial P_t\setminus\overline C\) be the portion of its surface left open and \(a=|W|/s^2\) its dimensionless area.

There are positive \(\epsilon,t_0,\eta,\sigma\) such that, whenever
\[
 B_{b-\epsilon}(c)\subset D\subset B_{b+\epsilon}(c),\qquad
 \overline C\subset\{x:\operatorname{dist}(x,\partial P)<\epsilon\},\qquad
 P_t\subset\mathbb R^3\setminus\overline C,\qquad 0<t<t_0 ,
\]
one has \(\|A_D-A_C\|_{L^2(S^2)}\ge\sigma\) for every unit \(d\) and every \(0<ks\le23/4\), under either of the following aperture conditions.

* The total area satisfies \(a\le\eta t\); the locations and number of openings are arbitrary.
* For some \(0<h\le1\), all openings lie within Euclidean distance \(hs\) of \(y_t\) and \(a h\le\eta t\). In particular \(h^3\le\eta' t\) suffices with a suitable \(\eta'>0\), since areas of such patches are bounded by \(C s^2 h^2\).

The reference and comparison are strictly nested for small \(\epsilon\). The wavenumber may be tuned separately for every pair of shapes. All three nominal axes of the free pocket shrink, so the dipole energies all increase. No symmetry of the material, positive minimum size of an individual opening, or relation between \(\epsilon\) and \(t\) is used. The geometry includes smooth annular obstacles around \(P_t\) with one or several small apertures: take a thin outward normal layer with a hole through it and round its edges inside the designated open patch. The remaining inner face lies exactly on \(\partial P_t\); material can therefore enter the original spherical pocket on every principal axis. An aperture connects the free pocket to the exterior. For a finite collection of disjoint disk apertures the remaining three-dimensional layer is connected.

## Uniform physical bounds and the two-dimensional projection

Suppose uniform separation fails. By taking simultaneous tolerances \(1/j\) tending to zero, we obtain a sequence with reference squeeze and wall confinement tending to zero, \(t_j\downarrow0\) after extraction, and far-field discrepancies tending to zero. In the first case \(a_j=o(t_j)\); in the second \(a_jh_j=o(t_j)\). We may treat either case along a subsequence. Write \(\kappa\) for the first positive zero of \(j_1\), and \(\lambda_*=(\kappa/s)^2\). If the limiting \(k\) is positive, the [off-center pocket argument](near-ball-off-center-pocket-resonance.md) forces at least two real Dirichlet modes of \(P\) at that energy. Up to \(ks=23/4\) the only such energy is \(\lambda_*\): the next distinct ball level is strictly above this band. At a zero limiting frequency the uniform static capacity gap applies since \(s<b\). [Band and static inputs](pocket-dipole-capacity-density.md)

At \(k_j\to\kappa/s\) the same physical argument gives two real linear combinations \(v_{1j},v_{2j}\) of the real and imaginary parts of the **one** total field of \(C_j\), zero-extended through the solid. They are orthonormal in \(L^2\) on a fixed large ball, bounded in \(H^1\) there, and converge strongly in \(L^2\) to two orthonormal elements of the first real dipole space, supported in \(\overline P\). This uses that \(c\) lies outside \(\overline P\) and that no nonzero phase of the limiting ball total admits regular continuation through \(c\). The unnormalized physical fields can be unbounded. [Physical normalization](near-ball-missing-cap-gap.md#real-phases-of-the-physical-fields) · [Pocket limits](near-ball-off-center-pocket-resonance.md#the-two-phases-cannot-reach-the-center-from-the-common-exterior)

There is a common \(L^\infty\) bound near \(\partial P_t\) for every \(v_\xi=\xi_1v_{1j}+\xi_2v_{2j}\) with \(|\xi|=1\). In a fixed neighborhood the zero extension of \(|v_\xi|\) satisfies \((\Delta+k_j^2)|v_\xi|\ge0\) distributionally. To see this, approximate the absolute value by \(\sqrt{v_\xi^2+\delta^2}-\delta\) in the exterior, zero on the solid. Its first derivative with respect to \(v_\xi\) is zero at \(v_\xi=0\), so no wall distribution occurs. Convexity gives an error bounded below by \(-k_j^2\delta\), and passage to the limit proves the claim. The nonnegative function \(e^{k_j z}|v_\xi(x)|\) of \((x,z)\) is then subharmonic. The interior mean-value inequality on four-dimensional balls of one fixed small radius and the normalized volume \(L^2\) bound give the required \(L^\infty\) bound, independently of the obstacle geometry.

Let \(\lambda_i(t),\phi_i(t)\), \(i=1,2,3\), be the three Dirichlet eigenpairs on \(P_t\) converging to the dipole cluster, labeled by their odd coordinate and normalized in \(L^2(P_t)\). Write \(q_i=\partial_\nu\phi_i\), \(m_i(\xi)=\int_{P_t}v_\xi\phi_i\). The functions \(q_i\) and their surface derivatives are uniformly bounded. The matrix \(\xi\mapsto (m_i(\xi))_{i=1}^3\) has smallest singular value bounded below by a fixed positive constant along this subsequence. Indeed the three normalized eigenfunctions converge after choosing signs and pulling back to the ball. Their zero extensions converge in \(L^2\), and the two physical limits are orthonormal in the three-dimensional limiting eigenspace. The limiting two-column Gram matrix is the identity.

## Green's identity and a concentrated aperture

The pocket \(P_t\) contains no material. Every point of \(\partial P_t\setminus W\) that meets the comparison solid lies on its Dirichlet boundary by the open pocket condition. The physical trace is zero there. Green's identity with a real Dirichlet eigenfunction therefore gives
\[
       (k_j^2-\lambda_i(t))m_i(\xi)=\int_W v_\xi q_i\,dS .             \tag{1}
\]
The weak identity follows as well by testing the free interior equation with \(\phi_i\in H^1_0(P_t)\) and integrating its smooth Laplacian against the \(H^1\) function \(v_\xi\). It requires no estimates on the rim of \(W\). Every right side is bounded by \(C a|\xi|\), with fixed dimensional factors absorbed in \(C\).

It follows that at least **two** of the three actual \(\lambda_i(t_j)\) lie within \(C'a_j\) of the **same measured** \(k_j^2\). Discard a closest row and choose a unit \(\xi\) killing its mass coordinate \(m_i\); such a direction always exists in two real dimensions. The lower singular-value bound then forces one of the remaining coordinates to have absolute value bounded below. Equation (1) bounds the second-smallest distance. The closest distance is at most that bound as well.

For openings clustered about \(y_t\) there is a stronger estimate. Write \(T(\xi)=\int_W v_\xi\,dS\). Uniform smoothness of \(q_i\) gives
\[
    (k_j^2-\lambda_i)m_i(\xi)=q_i(y_t)T(\xi)+O(a h)|\xi|.              \tag{2}
\]
Each \(|q_i(y_t)|\) is bounded below for all sufficiently small \(t\) because at \(t=0\) it is a fixed nonzero multiple of \(|(n_*)_i|\). First choose a unit \(\xi_0\) in the kernel of the single real functional \(T\). At least one mass coordinate, say \(m_i(\xi_0)\), has size bounded below, so \(|k_j^2-\lambda_i|\le C a h\). Now use this same row in (2) for **all** phase vectors. Since the row norm of \(m_i\) is bounded and \(|q_i(y_t)|\) stays positive, \(|T(\xi)|\le C'a h|\xi|\). Substituting this into all three rows and repeating the preceding two-dimensional argument places at least two energies within \(C''a_j h_j\) of \(k_j^2\). When \(W\) is empty the identities remain valid with zero integrals. The uniform surface Lipschitz estimate used in (2) holds in Euclidean chord distance on these uniformly smooth ellipsoids, also by their parametrization from the unit sphere.

## First-order separation of the three physical pocket levels

On the fixed ball in coordinates \(x=p+M_t y\), a constant Jacobian normalization makes the pulled-back Dirichlet form \(\sum_{j=1}^3(1-jt)^{-2}\|\partial_j u\|_2^2\) with fixed \(L^2\) mass. Reflections in the three coordinate planes commute with this form. At \(t=0\) the three dipoles lie in distinct parity sectors, with a simple isolated level in each sector. The min-max principle and the uniform convergence of the form coefficients preserve this cluster, its spectral isolation, and one eigenfunction in each indicated sector. In each sector the pulled-back normalized eigenfunction converges with a fixed sign in \(H^1\): compactness gives the limiting simple eigenfunction and convergence of its energy upgrades weak convergence to strong. Smooth boundary elliptic estimates on the fixed ball for these uniformly elliptic constant-coefficient operators give uniform higher Sobolev norms and \(C^2\) convergence, hence the asserted normal trace bounds.

Test the perturbed equation against the unperturbed normalized mode \(u_i\) and subtract its unperturbed equation tested against the perturbed mode. Dividing by \(t\) and using the strong \(H^1\) convergence gives
\[
 \lim_{t\downarrow0}\frac{\lambda_i(t)-\lambda_*}{t}
       = 2\sum_{j=1}^3 j\,\|\partial_j u_i\|_2^2
       = \frac{2\lambda_*}{5}(6+2i).
\]
The fractions \(\|\partial_j u_i\|_2^2/\lambda_*=(1+2\mathbf1_{j=i})/5\) follow from the ball Rellich identity and fourth spherical moments. [Directional energy calculation](oblate-free-core-dipole-gap.md#three-actual-dirichlet-trials-on-the-free-ellipsoid) Thus the slopes are \(16\lambda_*/5,4\lambda_*,24\lambda_*/5\). Every two of the three levels have a separation bounded below by a positive constant times \(t\) for small \(t>0\). They cannot both lie in one interval of radius \(o(t)\), as (1) or (2) requires in the two cases. This contradiction proves the uniform claims, including all choices of frequency in the specified band.

With only a smooth two-sided squeeze of the outer reference, a generic comparison need not contain any specified free \(P_t\) with almost all of \(\partial P_t\) covered by its actual Dirichlet wall. Axial deformations can also leave two equal first-order shifts, and a centered aperture at a zero of a mode's normal derivative need not satisfy the lower bound used in (2). The area test (1) itself requires no choice of aperture center.

[Native Danus review and archived proposal](../experiments/danus/signed-runs/pocket-aperture-spectral-splitting/receipt.json)
