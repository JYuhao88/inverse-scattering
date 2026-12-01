---
fact_id: 4856b1d1cbdbdbdd
problem_id: single-wave-uniqueness
author: rellich_projection
predecessors: []
glossary_introduces: {}
external_refs: []
---

## statement
Let smooth bounded regular sound-soft obstacles Di and Do in R³ have connected exteriors and cl(Di)⊂Do. For the same real k>0 and same incident plane wave p=exp(ik d·x), |d|=1, their physical total fields u=p+u_sc solve (Δ+k²)u=0 in the respective exteriors with zero Dirichlet data on their walls and Sommerfeld outgoing scattered parts. The far fields are the complex coefficients of exp(ikr)/r in all real observation directions. After a rigid coordinate change put ρ=sqrt(x1²+x2²). If 0<b<R, h>0, Do⊂{ρ<R, |z|<h}, and the planar disk {ρ<b,z=0} is contained in Di, then their complete complex far fields for any one prescribed unit traveling-wave incidence at k>0 differ if k²<π² min{h⁻²,1/(4h²)+1/(4(R−b)²)}. If the footprint is instead the rectangle {|x_j|<R_j,j=1,2} and the inner solid contains the planar rectangle {|x_j|<b_j,j=1,2,z=0}, 0<b_j<R_j, the same result holds with R−b replaced by max_j(R_j−b_j). In the centered subclass B_(R/3)(0)⊂Di and Do⊂B_R(0) there exist such smooth pairs with each wall having no nontrivial Euclidean symmetry and with nonconvex Do. With h=3R/8 and b=4R/5 the bound excludes equality for every kR<8π/3. For each prescribed 0<kR<3π there are also such pairs with b=41R/50 and R/3<h<min{3R/8,π/k}, excluding equality at that k for every unit d.

## proof
# A shell spectral gap from a planar disk inside the inner obstacle

Write $\rho=(x_1^2+x_2^2)^{1/2}$. Let $D_i,D_o$ be bounded smooth sound-soft obstacles with connected exteriors and $\overline{D_i}\subset D_o$. Assume that for some $0<b<R$ and $h>0$ one has
\[
  D_o\subset\{\rho<R,\ |z|<h\},\qquad
  \{\rho<b,\ z=0\}\subset D_i.
\]
The axis and plane may be translated and rotated. At any incident direction the complete plane-wave far fields differ whenever
\[
 k^2<\pi^2\min\left\{h^{-2},\ \frac1{4h^2}+\frac1{4(R-b)^2}\right\}.                 \tag{1}
\]
There are no symmetry, convexity or star-shape hypotheses. In this geometry the separator is a planar disk in the inner solid. It creates two short vertical intervals inside its cylindrical projection. Outside that projection the outer wall is close to the splitting cylinder, so transverse localization also costs energy.

## Proof

Put $W=D_o\setminus\overline{D_i}$. For $u\in C_c^\infty(W)$, extend $u$ by zero and split its energy and mass at $\rho=b$. On each line over $\rho<b$, $u$ vanishes at $z=-h,0,h$. The two-ended interval inequality on the two intervals of length $h$ therefore controls the mass in $\rho<b$ by $h^2/\pi^2$ times the vertical derivative energy.

On each line over $b<\rho<R$, the two-ended vertical interval has length $2h$. For the same portion of the mass, there is a separate estimate in the radial variable at fixed $z,\phi$. For any $s\in[b,R)$, even reflection across $s$ followed by the two-ended inequality on $[2s-R,R]$ gives
\[
 \int_s^R|f'|^2\,dr\ge \frac{\pi^2}{4(R-b)^2}\int_s^R|f|^2\,dr
 \qquad(f(R)=0).
\]
Multiply the inequality for $s=b$ by $b$, and add the integrals in $s$ over $[b,R]$. Fubini gives the same inequality with measure $r\,dr$ on $[b,R]$, since $r=b+\int_b^r ds$. The radial and vertical terms are orthogonal summands of the energy. Adding their lower bounds on the skirt and using the inner-cylinder bound gives
\[
 \int_W|\nabla u|^2\ge
 \pi^2\min\left\{h^{-2},\ \frac1{4h^2}+\frac1{4(R-b)^2}\right\}
 \int_W|u|^2 .
\]
It extends to $H^1_0(W)$ by density. If the far fields agree, Rellich and exterior unique continuation give equality of the total fields outside $D_o$. The total field of $D_i$ vanishes on both boundaries of $W$ and belongs to $H^1_0(W)$ there. It cannot vanish in an open shell component, by unique continuation in the connected inner exterior and its plane-wave behavior at infinity. Its energy quotient on $W$ is $k^2$. This contradicts (1).

The radial step also follows by a direct positive comparison. For $q\ge0$, $q(R-b)<\pi/2$, set $p=-q\tan(q(r-b))$. The identity
\[
 r(|f'|^2-q^2|f|^2)
 =r|f'-pf|^2+(rp|f|^2)'-p|f|^2
\]
has a zero integrated boundary term since $p(b)=f(R)=0$. The remaining terms are nonnegative. Send $q$ up to $\pi/[2(R-b)]$.

## A nonsymmetric benchmark and a rectangular version

Take $h=3R/8$ and $b=4R/5$. The two constants in (1), with $\pi^2/R^2$ factored out, are $64/9$ and $289/36$. The resulting cutoff is $kR<8\pi/3$, in particular $kR\le 8$. This remains applicable with the common-ball ratio $a/R=1/3$. For example take concentric triaxial ellipsoids with inner semiaxes $R(81/100,17/20,17/50)$ and outer semiaxes $R(19/20,99/100,37/100)$, with the shortest axes along $z$. Each outer semiaxis exceeds the corresponding inner one. The inequalities for the cap heights, tangential radii, and the common ball are all strict. The same bounds give genuinely nonsymmetric and nonconvex examples. On each ellipsoid choose a small patch about a point where all three coordinates are nonzero. Choose the patch disjoint from its images under the seven nonidentity coordinate sign changes and apply a nonzero smooth normal displacement supported inside it. Use a small enough patch and displacement in $C^1$ that the unchanged open part has more than half the area of the perturbed wall. Any Euclidean symmetry must map some open part of the unchanged ellipsoid into another unchanged part, by intersecting these two sets of area greater than half the total. Two ellipsoids sharing an open wall patch coincide. The symmetry must then preserve the original triaxial ellipsoid and is one of its coordinate sign changes. Only the identity preserves the single displaced patch.

One can choose the outer displacement as an inward dimple of amplitude $\epsilon$ and tangential width $\epsilon^{2/3}$, with a fixed smooth profile having negative definite Hessian at its maximum. Its $C^1$ size tends to zero while the normal graph Hessian in an outward chart acquires a positive direction of size comparable to $\epsilon^{-1/3}$. A convex solid lying below the graph would require a negative semidefinite Hessian. Thus the outer wall can be nonconvex as well as free of all Euclidean symmetries. Tubular normal graphs preserve smoothness and exterior connectedness, and the strict geometric margins preserve the estimates. The cutoff concerns this specific geometry of available shell width. The general containing-ball annular bounds in [full annular resonance threshold](full-annular-resonance-threshold.md) use no planar separator.

The cutoff can approach $3\pi$ at the same common-ball ratio. Fix $b=41R/50$. Then $R-b<h/\sqrt3$ for every $h>R/3$, so the first term in (1) is smaller. At any prescribed $kR<3\pi$, choose $h/R$ strictly between $1/3$ and $\min(3/8,\pi/(kR))$. Use the horizontal semiaxes of the preceding example only after increasing the smaller inner horizontal semiaxis to $83R/100$. Choose the two vertical semiaxes strictly between $R/3$ and $h$ in increasing order. This gives strict geometric margins and the cutoff $k<\pi/h$.

The same proof also gives an asymmetric box version. Assume the outer solid is in $\{|x_j|<R_j,\ j=1,2,\ |z|<h\}$, and the inner solid contains $\{|x_j|<b_j,\ j=1,2,\ z=0\}$ with $0<b_j<R_j$. The central rectangle uses the shorter vertical intervals. Partition the remaining footprint into the two strips where $|x_1|>b_1$ and the two strips where $|x_1|\le b_1,\ |x_2|>b_2$. On each strip the mixed estimate is applied in the direction of that strip's finite width, with flat measure. Formula (1) holds with $R-b$ replaced by $\max_j(R_j-b_j)$.

The weighted interval estimate is formalized as `screenSkirt_poincare_mixed` in [ScreenSkirtEnergy.lean](../InverseScattering/ScreenSkirtEnergy.lean). The [DevCloud build](../experiments/devcloud/20261201T211907Z-397d07a0/run.log) and [axiom audit](../experiments/devcloud/20261201T211907Z-397d07a0/lean-target-axioms.log) cover the interval comparison. The cylindrical slicing and scattering reduction are the arguments above.

Here the two-ended inequality applies to H¹ functions in the reflected radial step even though their derivative need not be continuous at the reflecting end. Reflection preserves H¹ by matching the function traces. Extending each shell test by zero is valid since it starts in C_c^∞(W). For the symmetry-breaking assertion, the symmetric difference of the new and old walls lies in a thin normal tube over one patch. This tube can be taken disjoint from all its nontrivial images by the finite triaxial symmetry group. A sufficiently small-width inward dimple can be made in a Cartesian graph over the tangent plane; at a strict smooth profile maximum the dimple adds a positive-definite term of order ε⁻¹/³ to the upper-wall graph Hessian. Its C¹ norm goes to zero, so neither area dominance of the untouched ellipsoidal wall nor the strict geometric bounds are affected. The true ratio a/R=1/3 uses containment of B_(R/3), and Do remains within B_R for the examples by its strict initial spherical clearance. On the rectangle decomposition, the two strips in the second variable are restricted to |x1|≤b1; their radial-bound counterpart is a straight one-ended estimate in x2 with no restriction at |x2|=b2, so they do not double count the first-variable strips.
