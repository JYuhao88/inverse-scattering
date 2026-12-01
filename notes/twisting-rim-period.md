# The period condition on a twisting orthogonal crossing

Suppose two bounded connected smooth sound-soft obstacles in three dimensions have connected exteriors, and their walls cross orthogonally along a smooth embedded closed curve of length \(L\). The open common wedge along the curve must belong to the unbounded common exterior. Choose an orientation of the curve and a smooth periodic orthonormal pair \(e_x,e_y\) normal to its unit tangent. Here \(e_y\) is the first wall's outward normal, and \(e_x\) lies in its tangent plane. In the transverse coordinates \(x e_x+y e_y\) write the two sections as \(y=a_1x^2+b_1x^3+O(x^4)\) and \(x=a_2y^2+b_2y^3+O(y^4)\). Put \(\tau=\langle e_x',e_y\rangle\), the rotation rate of this frame along arclength, and \(B=b_2-b_1\). Assume \(\tau\) has only simple zeros, allowing no zeros. Compactness makes their set \(Z\) finite.

**A necessary condition for equal full complex far fields at even one incident direction and positive wavenumber is**
\[
              \operatorname{PV}\int_0^L B/\tau\,ds=0 .
\]
Moreover some even \(n\ge2\) must give integers
\[
       m_j=(n+1)B(s_j)/\tau'(s_j)-1/2\ \ge0
       \quad (s_j\in Z),\qquad \sum_j m_j\equiv0\pmod2.
\]
The principal value uses symmetric arclength deletion at each zero. These conditions are together sufficient for a periodic real leading amplitude at that order in the cubic trace equation. Realization by a physical field imposes additional equations.

## Derivation and matching at the zeros

Use one nontrivial real quadrature of the physical total field of the first obstacle. It is nontrivial by its incident phase at infinity. If the data agree, both physical jets agree from the common wedge by Rellich and continuation. Finite boundary vanishing order of the quadrature follows by the harmonic lift \(e^{kt}u\) at the smooth first wall. Choose the smallest transverse degree \(n\) whose coefficient somewhere on the whole rim is nonzero. Such a degree exists because identically vanishing transverse coefficients around the whole rim would have all tangential derivatives zero there too. The lower degrees vanish everywhere on the rim. The two Dirichlet traces give \(A(s)\operatorname{Im}(x+iy)^n\) with \(A\) smooth, real, periodic, not identically zero, and \(n\ge2\) even. The cubic calculation applies without dividing by \(A\), so at every point of this rim
\[
               2\tau A'+\tau' A=2(n+1)B A .                       \tag{1}
\]
For details, conjugate by the square root of the tube Jacobian and straighten the first trace by its cubic planar polynomial. At degree \(n\) the cosine forcing coefficient for the degree \(n+2\) equation is \(n(2\tau A'+\tau' A)\). The cubic displacement of the other trace gives the right hand side of (1). This is a finite smooth jet identity also at zeros of \(A\). [Cubic calculation](orthogonal-edge-flux-phase.md#the-finite-jet-resonance) · [Reviewed physical jet argument](../experiments/danus/single-wave-uniqueness/orthogonal-edge-flux-phase-review/cb3ea26eea9e08c7.md) · [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

Off \(Z\) the logarithmic derivative dictated by (1) is \(G=(n+1)B/\tau-\tau'/(2\tau)\). At a simple zero \(s_j\), \(G=m_j/(s-s_j)+h_j(s)\) with \(h_j\) smooth. On a side where the solution is nonzero it has the exact form \(C_\pm|s-s_j|^{m_j}\exp(\int_{s_j}^s h_j)\). A nonzero side can extend smoothly to the point only for \(m_j\in\mathbb N_0\), and has precisely that finite order. Its \(m_j\)-th derivative forces a unique nonzero continuation on the other side, with the sign factor \((-1)^{m_j}\). Starting in one nonzero component and going around the rim proves the integer and even-sum conditions and rules out a leading amplitude supported on only part of it.

Cut the circle at a regular point. Integrate \(A'/A=(\log|A|)'\) off symmetric holes. The outer endpoint values cancel by periodicity. Across each hole the two logarithmic values differ by \(o(1)\) because the first nonzero derivatives on the two sides agree. The same argument applied to \(\log|\tau|\) gives \(\operatorname{PV}\int \tau'/\tau=0\). This proves the displayed period condition, including the case \(Z=\varnothing\).

For the converse for (1), let \(q(s)=\prod_j \sin(\pi(s-s_j)/L)^{m_j}\) on the real line. It is \(L\)-periodic by the even-sum condition, and \(G-q'/q\) extends smoothly and periodically across every zero. The principal value of \(q'/q\) is zero by the same logarithm argument. Thus \(G-q'/q\) has zero mean, and \(q(s)\exp(\int_{s_*}^s (G-q'/q))\) is a nonzero smooth periodic solution. The empty product covers nowhere-zero twist.

## Consequences and a smooth realization

* In a family with the same periodic frame and cubic jump \(B_t=B+t\tau\), at most **one real offset** \(t\) passes the period test, namely \(-L^{-1}\operatorname{PV}\int B/\tau\). Every other offset separates the obstacles at all individual waves. The perturbation preserves the local ratios at every torsion zero. A perturbation \(B+t\tau\chi\) with smooth \(\chi\) supported away from the zeros and nonzero integral gives the same conclusion. A wall change supported in the same arclength region leaves the walls unchanged near the zeros.
* If there are exactly two simple zeros and the respective ratios \(2B/\tau'\) are \(1\) and \(3\), each separate point allows every even \(n\). Their required orders sum to \(2n+1\), so the full rim excludes a match for all \(k,d\). Both conclusions allow arbitrary quadratic section coefficients and all transverse derivatives above three.

For an example take the unit circle of arclength period \(2\pi\). Its radial and vertical unit vectors form a periodic parallel normal frame. Rotate that pair through angle \(\epsilon\sin s\) for any \(0<\epsilon<1\), so \(\tau=\epsilon\cos s\). Prescribe \(b_1=0,\ b_2=\tau'(2-\sin s)/2\). The ratios are \(1\) and \(3\) at \(s=\pi/2,3\pi/2\). This example passes the principal-value test: \(B/\tau=-\tan s+(\sec s-\cos s)/2\), and each term has zero integral in the symmetric principal-value convention. For the tangent this follows from the periodic primitive \(-\log|\cos s|\); the secant changes sign under translation by \(\pi\), and the cosine has ordinary mean zero. These graphs can occur on actual bounded smooth obstacles. In a thin tube with the rotating coordinates, sweep around the circle two small smooth closed disk sections, the first lying in \(y\le0\) with a straight boundary segment \(y=0\) through the origin, and the second in \(x\le0\) with \(x=0\) there. Use a cutoff transverse deformation near the straight segment of the second disk to impose \(x=b_2(s)y^3\) there. At sufficiently small scale its \(C^1\) size is small uniformly in \(s\); each resulting obstacle is a smoothly embedded solid torus with connected exterior. The wedge near the common rim is accessible up the diagonal \(x=y>0\), then through the free outer annulus of the tube into the connected exterior of the tube. A cutoff cubic dislocation for an arbitrary fixed smooth jump uses the same construction. Thus the incompatible pair of local ratios is geometrically realizable and includes a twisting frame even though the marked curve itself is planar.

The independent native review checked the cubic recurrence at vanishing leading coefficients, the symmetric principal value and parity, and the exposed solid-torus construction. [Danus receipt](../experiments/danus/signed-runs/twisting-rim-period/receipt.json)

The [finite-order and one-sided extension](flat-twist-endpoint.md) treats multiple zeros and some infinitely flat endpoints. The [two Lean lemmas](../InverseScattering/TwistingRimPeriod.lean) check the arithmetic parity contradiction and uniqueness of the offset.
