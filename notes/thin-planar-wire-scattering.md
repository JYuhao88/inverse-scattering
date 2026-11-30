# All-frequency separation for thin tubes about planar wires

Let \(\Gamma\subset\{z=0\}\subset\mathbb R^3\) be a smooth embedded closed curve of positive reach. Let \(O\) be any fixed bounded smooth sound-soft obstacle with connected exterior and \(\Gamma\subset O\). For \(a>0\) below the reach let
\[
                  D_a=\{X:\operatorname{dist}(X,\Gamma)<a\}.
\]
For all sufficiently small \(a>0\), \(D_a\Subset O\) and the two physical Dirichlet far fields differ for every \(k>0\) and every incident direction \(d\in S^2\). The same tube-width threshold works for all sufficiently small smooth outer normal-graph perturbations of \(O\), including non-axisymmetric perturbations. No circularity of the wire or the outer obstacle is required. The planar hypothesis is used to obtain a high-frequency estimate uniform in the positive tube width.

The tube boundary is smooth by the tubular neighborhood theorem. If \(P(X)\) is the nearest point on \(\Gamma\), its outward normal on that boundary is \((X-P(X))/a\). In particular \(z n_z=z^2/a\ge0\). Its exterior is connected: outside the tube, moving vertically in the direction of increasing \(|z|\) never decreases distance from the horizontal wire and reaches the common far exterior. This also works at \(z=0\) by choosing either vertical direction.

## A uniform estimate at high frequency

Choose a fixed ball \(B_{R_0}\) containing an outer neighborhood, all sufficiently small tubes and a fixed tubular cutoff neighborhood about \(\Gamma\). For the multiplier construction choose \(R_1=2R_0\), fix a cutoff \(\chi\) as in Definition 1.4, and use observation ball \(B_{5R_0}\). On every tube the multiplier is \(Z=z e_z\), so \(Z\cdot n\ge0\) for all the widths. In the proof of Theorem 1.10, Lemma 3.5 has a fixed high-frequency threshold (3.20) because its coefficients and intermediate radius depend only on \(\chi,R_0,R_1\). In particular \(\chi(2R_0)=1\), and \(5R_0>\max(R_1,\sqrt{13}R_0)\) as required by (3.30). These estimates have no lower inradius or boundary chart factor. [Chandler-Wilde–Spence–Gibbs–Smyshlyaev, Definition 1.4, Lemma 3.5 and (3.30)](https://www.personal.reading.ac.uk/~sms03snc/sima_trapping2020.pdf#page=28)

For the incident wave \(p_{k,d}=e^{ikd\cdot X}\), lift the inner scattered field by adding \(\psi p_{k,d}\), where \(\psi=1\) on \(B_{(5/2)R_0}\) and zero outside \(B_{(7/2)R_0}\). The lift satisfies zero Dirichlet data and its volume forcing is supported where \(\chi=1\), with \(L^2\) norm \(O(1+k)\) independent of the tube width and \(d\). Equation (3.30) then gives the uniform \(H^1_k\) bound \(C(1+k)^2\) on the scattered field in the observation ball for all sufficiently high \(k\), after subtracting the lift. This is the fixed-radius version of the [large-ring estimate](large-ring-high-frequency.md#a-common-parabolic-trapping-bound-after-rescaling).

Let \(0<\eta<\operatorname{dist}(\Gamma,O^c)\), also small relative to the reach. Pick a smooth cutoff equal to zero near \(\Gamma\) and one at distance \(\eta/4\) and beyond, with transition contained in the fixed tubular region of radius \(\eta/4\). Multiplying the scattered field by this cutoff and extending by zero gives a free outgoing field whose compact commutator source \(f_{a,k,d}\) satisfies \(\|f_{a,k,d}\|_1\le C(1+k)^2\). The constant is uniform because the transition stays outside all the small tubes and the source region has fixed volume. The outgoing free potential of this source represents the true scattered field outside the cutoff region.

To test the outer wall for an arbitrary direction \(d\), choose any unit \(n\perp d\). The support height of \(O\) in that direction exceeds the support height of \(\Gamma\) by at least \(\eta\), since the \(\eta\)-neighborhood of \(\Gamma\) lies inside \(O\). Every source point has support height at most \(h_\Gamma(n)+\eta/4\). At a smooth outer support point take a local curve \(X(t)\) on the wall with tangent \(X'(0)=d\). All source-to-target directions there satisfy
\[
   n\cdot\frac{X(0)-Y}{|X(0)-Y|}\ge\frac{3\eta}{4L}>0
\]
for a fixed upper bound \(L\) on the distances. Since \(n\perp d\), the tangential derivative of the demodulated phase \(|X(t)-Y|-d\cdot X(t)\) at zero is uniformly negative. Shrink the curve interval to retain that sign and use a nonnegative smooth compactly supported test of integral one. The same chosen chart, support gap and phase bound persist for nearby directions and nearby outer walls in a smooth normal-graph chart. A finite direction cover then gives common constants. Three integrations by parts along the curve give a tested demodulated scattered field of size \(O(k^{-3}\|f_{a,k,d}\|_1)=O(k^{-1})\), with constants uniform over the tube widths and directions. The tested incident wave is one. At a match the inner total field would vanish on the outer wall by Rellich, continuation on its connected exterior, and continuity of the inner field there. This excludes all \(k\ge K\) for one fixed \(K\). Four uniform chart derivatives on the selected outer curves suffice for this argument. [Transverse support and phase separation](transverse-support-frequencies.md)

## The positive-width tube disappears on bounded frequency intervals

Fix a ball \(B_S\) containing the outer neighborhood and the chosen tubular cutoffs. Write \(T_k\) for the outgoing exterior Dirichlet-to-Neumann map on its sphere, using the normal pointing outward from \(B_S\). Define \(T_0\) by the decaying exterior Laplace solution. For \(0\le k\le K\), the modes of this map in spherical harmonics have eigenvalues
\[
 t_\ell(k)=k\frac{(h_\ell^{(1)})'(kS)}{h_\ell^{(1)}(kS)}\quad(k>0),
 \qquad t_\ell(0)=-(\ell+1)/S .
\]
For completeness, put \(F_\ell(x)=x^2|h_\ell^{(1)}(x)|^2\). It is a polynomial in \(x^{-2}\) of degree \(\ell\), with nonnegative coefficients and constant term one. Therefore \(-xF_\ell'/F_\ell\in[0,2\ell]\). The spherical Bessel Wronskian gives \(\operatorname{Im}t_\ell(k)=k/F_\ell(kS)\). It follows that
\[
  -\frac{\ell+1}{S}\le\operatorname{Re}t_\ell(k)\le-\frac1S,qquad
               0\le\operatorname{Im}t_\ell(k)\le k .
\]
These statements also hold at zero, and each fixed \(t_\ell\) is continuous there, by taking the top term of \(F_\ell\) in the real logarithmic derivative. Thus \(T_k\) is uniformly bounded from \(H^{1/2}\) to \(H^{-1/2}\) on this band; continuity of each coefficient gives strong continuity on each fixed input by approximation with finite harmonic sums. The same argument applies to its adjoint. [Spherical Hankel modulus identity, NIST DLMF §10.49(iv)](https://dlmf.nist.gov/10.49.iv) · [Spherical Wronskians](https://dlmf.nist.gov/10.50)

Use the form on \(H^1(B_S)\)
\[
 B_k(u,v)=\int_{B_S}(\nabla u\cdot\nabla\overline v-k^2u\overline v)
              -\langle T_k\gamma u,\gamma v\rangle ,
\]
where \(\gamma\) is the boundary trace. In particular it is uniformly bounded and satisfies the Gårding estimate \(\operatorname{Re}B_k(v,v)+(K^2+1)\|v\|_2^2\ge\|v\|_{H^1}^2\), with no shape-dependent constant. Let \(V_a=\{v\in H^1(B_S):v=0\text{ a.e. on }D_a\}\). By smoothness this is the zero-extended space with zero inner Dirichlet trace.

The wire has zero \(H^1\) capacity. In fact for \(s=\operatorname{dist}(X,\Gamma)\), take \(\eta_a=1\) at \(s\le2a\), zero at \(s\ge r_a=\sqrt{2a r_*}\) for fixed tubular radius \(r_*\), and logarithmic interpolation \(\log(r_a/s)/\log(r_a/(2a))\) between the two. The tube volume element in normal polar coordinates is bounded by a constant times \(s\,ds\) times arclength and angular measure. Thus \(\|\eta_a\|_2^2=O(r_a^2)\) and \(\|\nabla\eta_a\|_2^2=O(1/\log(r_a/(2a)))\). In particular \((1-\eta_a)v\in V_a\) tends to any fixed smooth \(v\) in \(H^1\).

The restrictions of the forms to these spaces satisfy a common stability estimate for sufficiently small \(a\):
\[
      \|w\|_{H^1(B_S)}\le C\sup_{v\in V_a,\,\|v\|_{H^1}=1}|B_k(w,v)|,
                         \quad w\in V_a,\quad 0\le k\le K.            \tag{1}
\]
Otherwise there are \(a_j\to0\), \(k_j\to k_*\in[0,K]\), and unit \(w_j\in V_{a_j}\) with the residual tending to zero. Pass to a weak \(H^1\) and strong \(L^2\) limit \(w\). For smooth \(v\), test against \((1-\eta_{a_j})v\to v\). The forms are uniformly bounded and their DtN adjoints converge strongly on the trace of fixed \(v\). Hence \(B_{k_*}(w,v)=0\) for all smooth tests and then all \(H^1\) tests. Glue to the exact outgoing spherical exterior solution, using continuity of trace and the normal equality encoded by the form. This is an entire outgoing homogeneous Helmholtz field, hence zero by the radiation uniqueness theorem. At \(k_*=0\) it is an entire harmonic function decaying at infinity, also zero. Gårding and strong \(L^2\) convergence now contradict \(\|w_j\|_{H^1}=1\). This proves (1).

Write \(u_{a,k,d}\) for the physical total field, extended by zero into \(D_a\). On \(V_a\) its weak boundary forcing at the outer sphere is exactly \(B_k(p_{k,d},v)\): the scattered part satisfies the outgoing DtN relation there, and the incident wave solves the free equation throughout the ball. Thus
\[
   q_a=u_{a,k,d}-(1-\eta_a)p_{k,d}\in V_a,qquad
                  B_k(q_a,v)=B_k(\eta_a p_{k,d},v) .
\]
On \(0<k\le K\), \(d\in S^2\), the right-hand side has uniform dual norm \(O(1/\sqrt{\log(r_*/a)})\) by the explicit cutoff estimate. Equation (1) gives the same bound for \(u_{a,k,d}-p_{k,d}\) in \(H^1(B_S)\). On a fixed neighborhood of the outer wall separated from the wire the difference solves the homogeneous constant-coefficient equation for all small \(a\). Local \(H^2\) estimates, followed by the three-dimensional Sobolev embedding into continuous functions, give that bound also in the supremum norm on the wall and on nearby outer walls. The incident modulus equals one. Thus for sufficiently small \(a\), the physical inner total field cannot vanish on those outer walls at any \(0<k\le K\). Together with the high-frequency test this proves the all-frequency statement.

The [logarithmic cutoff energy](../InverseScattering/WireCutoffEnergy.lean) and its limit have formal Lean proofs. A [capacity comparison with a fixed observation wall](small-inner-capacity.md) also applies to smoothly bounded inner obstacles of other shapes.
