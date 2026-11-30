# An equatorial norm test for a rank-one standing match

Fix a strictly nested pair of smooth bounded sound-soft obstacles with connected exteriors, the same rotation axis and the same equatorial reflection. Let the incidence be axial, with \(k>0\). In one standing sector use \(I=\cos(kz)\) or \(I=\sin(kz)\). At a hypothetical match write \(u=I+u^s\) for the common total field in the outer exterior and \(A\) for the far field of \(u^s\), with \(u^s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\). This standing amplitude is obtained from the traveling axial data by reflection and the corresponding sum or difference.

Suppose the radiation map on real shell modes in the sector has rank one. In particular, one may test this case when the real shell dimension is exactly two and there is a nonzero nonradiating shell mode. The following necessary inequality depends on only the measured standing amplitude and the equatorial radii of the two prescribed walls.

## The physical Herglotz correction has a prescribed norm

Write \(p=\operatorname{Re}u\) and \(q=\operatorname{Im}u\) for the real shell modes of the matched total field. For a real shell mode \(v\) let \(t_v\) be its outer normal trace and set \(Pv(\omega)=\int_{\Gamma_o} e^{-ik\omega\cdot y}t_v(y)\,dS_y\). The optical identity gives \(Pq\ne0\), because the real standing wave scatters nontrivially. In rank one there is a unique real \(\beta\) such that \(Pp=-\beta Pq\), so
\[
 A=(\beta-i)Pq/(4\pi).
\]
The value of \(\beta\) can be recovered from \(A\) at rank one. For physical angular conjugation \(\mathcal C A(\omega)=\overline{A(-\omega)}\), define \(X=(A+\mathcal C A)/2\) and \(Y=(A-\mathcal C A)/(2i)\). Both belong to the real form fixed by \(\mathcal C\). Since \(Pq\) belongs to that real form, \(Y=-Pq/(4\pi)\ne0\) and \(X=-\beta Y\). Thus \(\beta=-\operatorname{Re}(X,Y)_{L^2}/\|Y\|_2^2\). [Standing optical identity](compressed-wall-test.md#how-many-additional-samples-suffice)

The nonradiating shell mode \(p+\beta q\) gives the entire, real corrected incidence \(W=I+H_g\) vanishing on both walls, with
\[
 H_g(x)=\int_{S^2} e^{ikx\cdot\omega}g(\omega)\,dS_\omega,\qquad
 g=\frac{k}{16\pi^2}(1+\beta^2)Pq=\frac{k}{4\pi}(\beta+i) A .
\]
In fact the sine-kernel part of the outgoing outer layer of \(t_q\) is the entire Herglotz wave of density \(kPq/(16\pi^2)\). Splitting \(S_o(t_p+i t_q)=I\) yields \(S_o(t_p+\beta t_q)=W\) in the outer solid. Its trace is zero on both walls by the two-wall nonradiating layer identity. Consequently the correction has a measured norm
\[
  E_A:=\|g\|_{L^2(S^2)}^2
      =\frac{k^2}{16\pi^2}(1+\beta^2)\,\|A\|_{L^2(S^2)}^2 .
\]
No arbitrary Herglotz correction can be selected in this necessary condition. [Rank-one physical layer identity](interface-spectral-budget.md#which-part-of-the-budget-is-used-by-a-physical-match)

## Two independent equatorial probes

Assume each wall meets the equatorial plane at a positive radius, and select distinct radii \(r_i,r_o\) there. For connected mirror-invariant bodies the outermost equatorial radii provide such a pair. Each body has an interior equatorial point by connectedness and reflection, and strict nesting puts the inner outermost equatorial point in the interior of \(D_o\).

Write \(\mu=\omega_z\) and use the real Hilbert space on \([-1,1]\) with measure \(2\pi\,d\mu\), corresponding to unnormalized sphere area. In the even sector \(g\) is real and even, while in the odd sector \(g=i h\) for a real odd \(h\). This follows from axial and equatorial symmetry together with \(\mathcal Cg=g\). Define the two types of real functions
\[
 B_r^+(\mu)=J_0(kr\sqrt{1-\mu^2}),\qquad
 B_r^-(\mu)=\mu J_0(kr\sqrt{1-\mu^2}).
\]
In the even sector, evaluating \(W=0\) on both equatorial circles gives
\[
 \langle B^+_{r_i},g\rangle=\langle B^+_{r_o},g\rangle=-1.
\]
For the odd sector the value \(W=0\) there is automatic, but \(e_z\) is tangent to each wall on its equator. Indeed reflection fixes its outward unit normal, forcing the vertical normal component to vanish. Differentiating the zero boundary trace in this tangent direction gives \(\partial_z W=0\) at the two circles. Azimuthal integration yields
\[
 \partial_z H_{ih}(r,0,0)=-k\langle B_r^-,h\rangle,\qquad
 \langle B^-_{r_i},h\rangle=\langle B^-_{r_o},h\rangle=1.
\]
Both formulas use the ordinary Bessel function of order zero, from the angular mean of \(e^{ikr\sqrt{1-\mu^2}\cos\varphi}\). [DLMF, Bessel's integral](https://dlmf.nist.gov/10.9.E1)

Let \(G\) be the real \(2\times2\) Gram matrix of the two probes in the chosen parity. It is positive definite. Indeed, a linear relation among the continuous probe functions is pointwise. Close to \(\mu=1\) divide by \(\mu\) in the odd case and set \(v=1-\mu^2\). The zeroth and first Taylor coefficients of \(J_0(kr\sqrt v)\) are \(1\) and \(-(kr)^2/4\). Since the two radii are distinct and positive, the two coefficients force the relation to be trivial. If more equatorial circles are available, the first \(m\) coefficients for \(m\) distinct radii give the same conclusion by Vandermonde in the squared radii. [DLMF, Bessel power series](https://dlmf.nist.gov/10.2.E2)

## Exclusion from the norm deficit

Among vectors having prescribed probes \((1,1)\), or \((-1,-1)\), the unique minimum squared norm is \(\mathbf 1^{\mathsf T}G^{-1}\mathbf 1\). The minimizer lies in the span of the probes, since the orthogonal component changes neither constraint. Hence a physical rank-one standing match requires
\[
 \boxed{\quad
 E_A \ \ge\ \frac{G_{11}+G_{22}-2G_{12}}{G_{11}G_{22}-G_{12}^2}.
 \quad}
\]
A strict reversed inequality excludes the pair at this frequency in the rank-one sector. A certified rank-one hypothesis can come from the [shell spectral budget](interface-spectral-budget.md). Full real radiation rank in the sector does not give this corrected-incidence test. If the full complex amplitude is available, one can also test the two interpolation equalities directly rather than first reducing to its norm. The norm test uses only its phase parameter and total \(L^2\) energy. [Lean sharp minimum and bound](../InverseScattering/EqualProbeEnergy.lean)

There is also a radius bound without a Gram calculation. The elementary estimate \(|J_0(t)|\le 3/\sqrt{t}\) holds for \(t>0\). For \(t\le1\) use \(|J_0|\le1\). For \(t\ge1\) split the oscillatory integral on \([0,\pi]\) at \(\delta=t^{-1/2}\) and \(\pi-\delta\). Integrating once by parts in the middle bounds its modulus by \(4/(t\sin\delta)\), and the two short pieces cost \(2\delta\); dividing by \(\pi\) and using \(\sin\delta\ge2\delta/\pi\) gives the estimate. In either sector this yields
\[
 \|B_r^\pm\|_2^2\le \frac{18\pi^2}{kr}.
\]
Cauchy–Schwarz at each available equatorial radius of a matching wall therefore gives \(r\le 18\pi^2 E_A/k\). This is uniform over walls with the same observed amplitude and rank-one hypothesis. The two-radius test can further improve the one-circle estimate by retaining their Gram correlation.
