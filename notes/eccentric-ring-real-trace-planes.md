# Real trace-plane separation for eccentric circular ring sections

Fix a compact positive frequency band \(I\) and the bounds
\[
 0<a_*\le a<b\le b^*,\qquad b-a-|h|\ge g>0
\]
on nominal planar disks \(B_a(0)\Subset B_b((h,0))\) in meridian coordinates \((x,z)\). Perturb both walls by independent small smooth radial graphs in \(C^{4,\gamma}\), \(0<\gamma<1\), and revolve about the axis with \(\rho=R+x\). Let \(g_E,g_O\) denote the **actual outer** physical Neumann traces for the real standing incidences \(\cos(kz),\sin(kz)\), respectively. Let \(T^{\mathbb R}_R\) be the full real shell Dirichlet eigentrace space at \(k^2\). There are a common perturbation tolerance, \(R_*\) and \(c>0\) such that for \(R\ge R_*\), \(k\in I\) and \(c_E,c_O\in\mathbb C\),
\[
 \operatorname{dist}_{L^2(\partial O_R;\mathbb R)}
       \bigl(\operatorname{Re}(c_Eg_E+c_Og_O),T^{\mathbb R}_R\bigr)
       \ \ge\ c\sqrt{2\pi R}\,(|c_E|^2+|c_O|^2)^{1/2}.
 \tag{1}
\]
This extends the [concentric trace-plane result](uniform-ring-parity-trace-gap.md) to arbitrary allowed eccentricity within the meridian plane. The estimates are uniform as \(h\to0\) and at moving resonances of any multiplicity. The perturbed surfaces need rotational symmetry for the ring comparison. Their mirror symmetry is optional in this compact-band statement.

## A real quadrature as an outgoing problem with a modified incidence

The following identity holds in two and three dimensions. For a real incident \(I_E\) or \(I_O\) let \(u_E,u_O\) be the physical outer solutions. Put
\[
 u=c_Eu_E+c_Ou_O,\quad
 I=c_EI_E+c_OI_O,\quad g=\partial_\nu u.
\]
The sound-soft representation is \(u=I-S_k g\) in the outer exterior. For the real-valued quadrature it gives the exact decomposition
\[
 \operatorname{Re}u
  = I_{\rm eff}- S_k(\operatorname{Re}g),\qquad
 I_{\rm eff}
  =\operatorname{Re}I+i\,(\operatorname{Im}S_k)\bar g.
 \tag{2}
\]
Here \(\operatorname{Im}S_k\) means the layer with the imaginary part of the fundamental-solution kernel, before applying it to the complex density. The second term in \(I_{\rm eff}\) is an entire Herglotz wave with smooth density proportional to \(\int_{\partial O}e^{-ik\omega\cdot y}\overline{g(y)}\,dS_y\). Indeed in the plane \(\operatorname{Im}\Phi_k(X)=J_0(k|X|)/4=(8\pi)^{-1}\int_{S^1}e^{ik\omega\cdot X}\,d\omega\). In space \(\operatorname{Im}\Phi_k(X)=\sin(k|X|)/(4\pi|X|)=k(16\pi^2)^{-1}\int_{S^2}e^{ik\omega\cdot X}\,d\omega\). This density is nonzero if the original scattered field is nonzero, since it is a nonzero constant times its conjugated reversed far-field pattern.

For nonzero \((c_E,c_O)\), \(I\) cannot have zero trace on an entire sound-soft wall. It depends on height alone, and at a height with \(I\ne0\) in the height range of an open ball inside the obstacle, a horizontal line from that ball hits the wall with the same nonzero value. Therefore \(I\) scatters, by Rellich and the zero total trace. If the atomic part \(\operatorname{Re}I\) vanishes, the smooth part of \(I_{\rm eff}\) is nonzero. Otherwise its two axial atoms cannot be canceled by a smooth density. Fourier uniqueness for finite measures, or the decay of smooth Herglotz waves along a horizontal ray of fixed height, gives nontriviality of the resulting effective wave.

If \(\operatorname{Re}g\) were an actual real shell eigentrace, glue the corresponding zero-wall eigenfunction across the outer boundary to \(\operatorname{Re}u\). The zero value and the given normal derivative agree, so this solves Helmholtz weakly throughout the inner exterior and has zero inner trace. By (2) its correction to \(I_{\rm eff}\) is outgoing. Direct uniqueness thus makes it the inner total field for \(I_{\rm eff}\), and the inner and outer scattered fields agree. The converse also follows by restriction, although only the forward implication is used here. [Cauchy shell gluing](shell-matching.md) · [Corrected time reversal](time-reversal.md#the-corrected-incidence-is-an-involution)

## Exact eccentric disks share no nonzero finite angular measure

In fact two disks with distinct centers cannot have matching data for any nonzero entire incidence \(I_f(X)=\int_{S^1}e^{ik\omega\cdot X}\,df(\omega)\) with \(f\) a finite complex measure. In the outgoing Fourier series centered on a disk \(B_a(c)\), the mode \(n\) has coefficient
\[
 -i^n\left(\int_{S^1}e^{ikc\cdot\omega}e^{-in\theta}\,df(\omega)\right)
       \frac{J_n(ka)}{H_n^{(1)}(ka)}.
\]
The parenthesized coefficients are bounded by the total variation of \(f\). The scattered series extends across all positive radii about \(c\). On a compact interval \(r\ge r_{\min}>0\), Nicholson's monotonicity bounds \(|H_n^{(1)}(kr)|\) by its value at \(kr_{\min}\). The fixed-argument large-order estimates at \(r_{\min}\) and \(a\) then bound each full mode by \(CB^{|n|}/|n|!\). The derivative recurrences give the same bound, with a larger \(B\), after two spatial derivatives on compact annuli. If the data matched, continuation in the plane punctured at both centers would identify the two scattered fields. Their isolated singularities would be removable by the other centered representation, making the common scattered field entire and outgoing, hence zero. [Hankel modulus, Nicholson's formula](https://dlmf.nist.gov/10.9.E30) · [Fixed-argument large-order formulas](https://dlmf.nist.gov/10.19)

Zero incident trace on a circle of radius \(a\) about \(c\) implies
\[
 J_n(ka)\int_{S^1}e^{ikc\cdot\omega}e^{-in\theta}\,df(\omega)=0
 \qquad(n\in\mathbb Z).
\]
Only finitely many \(n\) can have \(J_n(ka)=0\), again by the large-order asymptotic. Consequently the centered measure \(e^{ikc\cdot\omega}f\) has a Laurent-polynomial density in \(t=e^{i\theta}\), by uniqueness of Fourier coefficients of finite measures. If this happened at two distinct centers, rotate coordinates so their difference is \((D,0)\), \(D>0\). The two Laurent polynomials \(P_i,P_o\) would satisfy
\[
                         P_o(t)=e^{ikD(t+t^{-1})/2}P_i(t).
\]
The circle identity extends holomorphically to \(t\ne0\). On \(t=-is\), \(s\to+\infty\), the multiplier grows as \(e^{kD(s-1/s)/2}\). A nonzero Laurent polynomial has algebraic leading order on this ray, so the identity is impossible. Hence \(f=0\). In particular the effective data in (2) cannot match the eccentric planar disks, so every nonzero real quadrature misses their full real shell eigentrace space.

## Uniformity on the compact band

The concentric limit has the same real-plane injectivity by the [two absent Fourier orders per parity](uniform-ring-parity-trace-gap.md#two-fourier-orders-absent-from-all-disk-annulus-eigentraces). To transfer both facts it suffices to argue by contradiction with \(R_j\to\infty\), graph perturbations tending to zero, \(k_j\to k\in I\), nominal radii and center shifts converging, and unit coefficient vectors converging. Failure to have common constants in (1) supplies such a sequence with normalized trace residual tending to zero. Axisymmetric averaging of trial eigentraces cannot increase the distance to the rotationally invariant physical target. No parity projection at the perturbed walls is needed.

In the meridian, use measure \(dS/(2\pi R_j)=(1+x/R_j)\,ds\). The gauge \(\sqrt{1+x/R_j}\) gives Dirichlet operator \(-\Delta-1/[4(R_j+x)^2]\). Identify the moving shell with the limiting eccentric or concentric annulus by two disjoint normal collars, interpolating each small boundary graph displacement with a cutoff. The resulting maps tend to the identity in \(C^3\) and yield uniform Dirichlet \(H^2\) estimates for the pulled-back modes. Bounded normalized meridian mass then gives compactness of the modes in \(L^2\) and of their outer normal traces in \(L^2(ds)\). Bounded normalized trace implies bounded mass along the sequence. Otherwise division by mass would yield a unit limiting eigenmode with zero Dirichlet and zero outer Neumann data, contrary to Cauchy uniqueness on the connected limiting annulus. Thus the limiting normalized trace of any sequence with bounded trace belongs to the actual limiting eigentrace space at \(k^2\).

The actual outer Neumann traces converge strongly in the same charts. The [azimuthal layer comparison](large-ring-kernel.md#operator-and-physical-trace-convergence) is uniform in these convergent wall charts. On a fixed thin collar with an observation curve outside all moving outer walls, the gauged fields converge on the observation curve by the interior elliptic estimate. The boundary data on their inner edge are zero. Choose the collar thin enough that its first Dirichlet eigenvalue exceeds \(\max(I)^2+1\), then use the uniform coercive Dirichlet estimate after pulling back the moving collar. This gives strong normal-trace convergence. For eccentric limits the same collar construction applies to the individual limiting outer circle. These compactness arguments are independent of multiplicity and cluster isolation. [Near-wall convergence and moving eigentraces](uniform-ring-parity-trace-gap.md#compactness-at-moving-shell-eigenvalues)

A vanishing normalized residual would now put the limiting nonzero quadrature in the actual limiting planar trace space. This contradicts eccentric injectivity when \(h\ne0\) and the two-probe test when \(h=0\). Multiplying the normalized norm by \(\sqrt{2\pi R}\) gives (1).

## An exact all-frequency restriction for the circular torus seeds

For unperturbed circular meridians with any admissible major radii, a real combination as in (2) cannot match if at least one of \(\operatorname{Re}c_E,\operatorname{Re}c_O\) is nonzero. The effective wave then has a nonzero atomic standing contribution. The [monotone Schwarz-meridian argument](monotone-schwarz-meridians.md) already treats the corresponding geometric branches of both exact circular walls. It continues to apply with an additional arbitrary smooth angular density.

To see this, on the Schwarz slice \(s=ix,\ t=-iy\), the physical radius \((x+y)/2\) is real and \(z=i(x-y)/2\). For a smooth Herglotz density \(A\), divide the absolute wave value by \(e^{k(y-x)/2}\). Its integral is bounded in modulus by
\[
       \|A\|_\infty\int_{S^2}e^{-k(y-x)(1-\omega_z)/2}\,d\omega
                   =O((y-x)^{-1})
 \qquad (y-x\to+\infty).
\]
A \(y\) derivative inserts only a bounded multiple of the components of \(\omega\) at fixed \(k\) and obeys the same estimate. The \(\sqrt{(x+y)/2}\) gauge is accounted for by the normalization \(\sqrt{1+y}\) already used in the Schwarz proof. The bounds are uniform in each bounded horizontal interval and also give the upper bound needed on the inner characteristic wall in the Volterra formula. Align the complex phase so the growing atomic coefficient is positive, exchanging axial signs by reflection if needed. The normalized derivative of the incident's real part then retains its strictly positive limiting lower bound, while the smooth Herglotz term and the opposite atomic exponential have vanishing normalized derivative and value. The same strict monotonicity and exterior tail contradiction exclude the match. All outgoing source estimates concern a fixed physical \(k\) and continue to hold for the smooth effective incident.

Thus any real matching trace on an exact circular pair must come from the purely imaginary standing combinations. The argument leaves those combinations at general \(k,R\) open. Estimate (1) proves their separation, together with all other quadratures, on each prescribed compact band for sufficiently large rings.
