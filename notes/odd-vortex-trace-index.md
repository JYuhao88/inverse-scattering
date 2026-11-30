# Vortex orientation from the outer Neumann trace

Fix a smooth strictly nested axisymmetric and mirror-symmetric sound-soft pair, axial incidence and \(k>0\). On a connected shell component \(G\) meeting the equator write \(G^+=G\cap\{z>0\}\), and assume its open off-axis meridian \(M\) is homeomorphic to a disk. Let \(r_-\) count the axisymmetric Dirichlet eigenvalues on \(G^+\) strictly below \(k^2\), and let \(m_-\) be the multiplicity at \(k^2\). The odd standing total field \(O\) with incident part \(\sin(kz)\) at a match has two independent real quadratures on \(G^+\), and hence \(m_-\ge2\). At exact double multiplicity these quadratures are a basis. The tests below target \(r_-=1\), the first admissible strict lower count. They also apply if the multiplicity is higher. [Odd sector and strict count](parity-spectral-count.md)

Write \(g=\partial_{\nu_o}O_o\) for the known physical outer odd Neumann trace, on smooth outer-wall meridian arcs away from the axis and equator. The normal points outward from the outer obstacle. If a match exists, \(O\) has zero Dirichlet value and this same normal derivative on the outer wall by exterior Cauchy matching. Orient each sampled wall arc by the unit tangent \(\tau\) for which \((\tau,\nu_{\rm in})\) is positively oriented in the \((\rho,z)\)-plane, where \(\nu_{\rm in}\) points into \(G^+\).

For a phase \(\vartheta\), call \(p\) an observed nodal end if the trace satisfies
\[
 \operatorname{Re}(e^{-i\vartheta}g(p))=0,\qquad
 \partial_\tau\operatorname{Re}(e^{-i\vartheta}g)(p)\ne0,\qquad
 \operatorname{Im}(e^{-i\vartheta}g(p))\ne0 .
\]
Define the signs
\[
 \epsilon_\vartheta(p)=-\operatorname{sgn}\partial_\tau
                   \operatorname{Re}(e^{-i\vartheta}g)(p),\qquad
 \beta_\vartheta(p)=-\operatorname{sgn}\operatorname{Im}(e^{-i\vartheta}g(p)).
\]
All tests use the observed points and the actual outer field, without identifying a shell eigentrace basis. A simple projected trace zero can be certified by a bracket with opposite endpoint signs and strict interval bounds for the projected derivative and the complementary quadrature.

If \(r_-=1\) and the data match, then for **every** phase with two distinct observed ends \(p,q\):
1. One of the \(\epsilon\)'s is \(+1\) and the other is \(-1\).
2. The number
   \[
       Q_\vartheta=-\frac{\epsilon_\vartheta(p)\beta_\vartheta(p)
                              +\epsilon_\vartheta(q)\beta_\vartheta(q)}{2}
   \]
   is the signed sum of the interior vortex degrees of \(O\) in \(M\). In particular it is independent of the phase and lies in \(\{-1,0,1\}\).

Thus two observed ends with the same orientation sign exclude a match at this strict count. So do two different phases, each with two observed ends, giving incompatible \(Q_\vartheta\). This is a trace-only test. It can compare signed charges even when both phases predict an odd number of interior vortices. [Physical normal trace equality](shell-matching.md)

## Proof at the lowest strict index

Let \(f_\vartheta=\operatorname{Re}(e^{-i\vartheta}O)\), \(h_\vartheta=\operatorname{Im}(e^{-i\vartheta}O)\). The strict index \(r_-=1\) forces each \(f_\vartheta\) to have two nodal domains and no interior critical zero. The upper meridian projection does not merge distinct open sign components through the rotation axis, by the compact-path shift described in the [vortex nodal count](axial-phase-vortices.md#nodal-domains-and-the-strict-spectral-index). There is one regular nodal component in \(M\), either a properly embedded line or a compact circle. There are at most two zeros of \(O\) in \(M\), each transverse. These claims use the full pencil and the local sign-domain bound, and do not assume regular boundary endpoints elsewhere. [One nodal component and at most two zeros](axial-phase-vortices.md#three-simple-vortices-at-the-lowest-possible-strict-count)

Near an observed \(p\) take arclength \(s\) along the oriented wall and inward normal distance \(t\). Write \(f_\vartheta=tA_\vartheta\), \(h_\vartheta=tB_\vartheta\) by their zero wall values. Their values after division by \(t\) on the wall are the negatives of the corresponding outer normal derivatives. At \(p\) one has \(A_\vartheta=0\), \(\partial_s A_\vartheta\ne0\) and \(B_\vartheta\ne0\). The implicit function theorem gives exactly one local nodal branch in \(t>0\) reaching \(p\), transverse to the wall. It is an end of the proper line since a compact circle cannot approach the boundary. Distinct observed points give distinct ends. Indeed in a proper parametrization by \(\mathbb R\) any connected tail approaching one boundary point has unbounded parameter and contains a full terminal parameter interval. Two disjoint local branches approaching distinct points cannot occupy the same such interval.

Orient the nodal curve by \(T={\cal J}\nabla f_\vartheta/|\nabla f_\vartheta|\), where \({\cal J}\) is the positive quarter-turn. On the local zero branch \(\nabla f_\vartheta=t\nabla A_\vartheta\), and \({\cal J}\tau=\nu_{\rm in}\) at the boundary point. Therefore the sign of \(T\cdot\nu_{\rm in}\) there is the sign of \(\partial_s A_\vartheta\), namely \(\epsilon_\vartheta(p)\). It is \(+1\) at an entry and \(-1\) at an exit. The sign of \(h_\vartheta\) along the branch near this end is \(\beta_\vartheta(p)\) by the divided value \(B_\vartheta\ne0\). When two ends are observed they are the entry and exit of the same oriented line.

All zeros of \(O\) lie on this line. At each,
\[
       \partial_T h_\vartheta
       =\frac{\det(\nabla f_\vartheta,\nabla h_\vartheta)}{|\nabla f_\vartheta|}.
\]
Multiplication of \(O\) by a constant phase preserves the determinant, and its sign is the local degree of this simple vortex. Thus each positive vortex flips the sign of \(h_\vartheta\) from negative to positive along the orientation, and each negative one flips it the other way. Summing the sign jumps gives
\[
     \sum_{\text{vortices}}\deg(O)
       =\tfrac12(\beta_\vartheta(\text{exit})-\beta_\vartheta(\text{entry}))
       =Q_\vartheta .
\]
This proof uses no extension across the axis or equator and no identification of unobserved wall endpoints.

Even without a measured endpoint pair, **two observed simple vortices of the same orientation** force \(r_-\ge2\). If \(r_-=1\), they would be the only two common zeros. The complementary projection has successive simple zeros at them on the single proper line or circle, and their sign jumps must alternate. Hence their degrees are opposite. The orientation comparison is independent of an overall constant phase, and at exact double multiplicity it is also independent of the choice of the real eigenbasis up to simultaneous reversal of all degrees.

A single phase with two observed ends also combines with interior data. If \(Q_\vartheta=-1\), an observed positive vortex is impossible at \(r_-=1\), since the potential second vortex could lower the total only to zero. Likewise \(Q_\vartheta=1\) excludes an observed negative vortex. If \(Q_\vartheta=0\), the presence of even one simple vortex forces exactly two, with opposite signs. Thus one endpoint pair can be used together with one signed interior zero, without finding all zeros of the field.

## A partial-trace budget with more strict lower modes

There is a conditional extension for \(r_-\) arbitrary. Assume the common zeros of \(O\) in \(M\) form a finite set of transverse vortices. For each phase used in the test assume its nodal set is regular throughout \(M\). It may have several components. As \(M\) is a disk, each is a circle or proper line and separates \(M\). Any finite family of \(b\) disjoint such curves has at least \(b+1\) open complementary regions by repeated Jordan separation. Extra curves cannot make two such regions become connected in the full complement, and each region contains a nonzero point by unique continuation. The strict nodal-domain bound therefore allows at most \(r_-\) nodal components. A circle has net signed vortex charge zero, by the same sign-jump calculation on its periodic parametrization.

For a tested phase let \(b_\vartheta\) count the distinct observed ends, and \(Q_\vartheta^{\rm obs}=-\frac12\sum_p\epsilon_\vartheta(p)\beta_\vartheta(p)\), summed over those ends. The total charge \(Q\) is an integer satisfying
\[
       \big|Q-Q_\vartheta^{\rm obs}\big|\le r_- - b_\vartheta/2.
\]
Indeed every nodal line has two ends and no more than \(r_-\) lines are available. Each unobserved end contributes either \(1/2\) or \(-1/2\) to the charge calculation, since the complementary projection has no zero sufficiently far toward that end by finiteness of the vortices. No limit value of its modulus or physical boundary point is required. Also the number of observed entries and the number of observed exits are each at most \(r_-\). Empty intersection of these charge intervals with the integers excludes the match at the hypothesized strict count. This extension requires all the stated finiteness and regularity hypotheses. At \(r_-=1\) they follow from the nodal count, so the two-end test needs no such added assumptions.

The conditions do not imply that actual resonance traces must produce the requisite sample points or mismatched signs. They provide a fixed-frequency test with measured real-space data, in particular when both parity eigenspaces are exactly double and the odd strict count is one.
