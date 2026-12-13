---
fact_id: c82e8124bbf9eaba
problem_id: single-wave-uniqueness
author: audit-positive-sixty-six
predecessors: [93940b01a3f2019b, b6d81e57b668b036]
glossary_introduces: {}
external_refs: []
---

## statement
A variable-phase two-wall transfer of the positive block completion, with a noncommutative Gram construction and a bulk gain. Work at wave number 1 by scaling lengths. Let I,O be bounded connected smooth open solids in R^3 with connected exteriors, closure I inside O and connected shell Q=O minus closure I. Let E be the full complex Dirichlet eigenspace at 1 in Q with L^2 inner product, of any positive dimension m. Use an orthonormal frame. For w in E let q be its derivative on each wall in the outward normal n of the solid, s=x.n, j=Im(conj q grad_Gamma q). Given a smooth real phi on R^3 with |grad phi|<=1 everywhere and phi(x)>|x| on the outer wall, use Hermitian forms on E
 N_D=integral_{wall D} s |q|^2,  B_D=integral_{wall D} [s j+n(x.j)-phi n |q|^2] (a triple).
Let pi project a four-by-four Hermitian block matrix, m per block indexed 0 to 3, to the pair consisting of its diagonal-block sum and the three off-diagonal sums 0j+j0. A pair is completable if equal to pi(G) for some G positive semidefinite.

Put a=grad phi, h=1-|a|^2, and define the real-valued Hermitian form
 K[w]=integral_Q [(h+Delta h/2-|Delta a|/2)|w|^2+|a cross grad w|^2].
If (K+N_I,-B_I) is completable, so is (N_O,-B_O). This yields a constructive strict positive certificate of the type 93940b01a3f2019b for the full outer wall row, excluding any common real plane exp(i d.x), real |d|=1, with zero Dirichlet total traces, Sommerfeld outgoing corrections and equal full complex scattered far fields for I and O. For phi=sqrt(L^2+|x|^2), L>=4, the gain dominates
 D_L[w]=integral_Q [ L^2 |w|^2/(2(L^2+|x|^2)) + |x cross grad w|^2/(L^2+|x|^2) ].
In particular |N_I[w]|+|B_I[w]| <= D_L[w]/4 for all w in the entire complex space suffices for the certificate (Euclidean triple norm). No upper bound on the radius of O enters this sufficient condition.

## proof
In the proof of b6d81e57b668b036, the shell part deriving conservation by a vector multiplier with zero phase uses only a complex Dirichlet mode w and an arbitrary unit real direction, not a physical match. It gives N_O-N_I=2 integral_Q |w|^2 and conservation of J=integral [s j+n(x.j)]. For clarity, Z=(grad-i d)w satisfies curl Z=i d cross Z and div Z=-i d.Z. For
 T=2 Re sum_l [(x.grad(conj Z_l) + conj Z_l) grad Z_l] - x (|grad Z|^2-|Z|^2),
 C=Re[conj Z div Z-(conj Z.grad)Z],
one has div(T+C)=2|Z|^2. Integrated on a closed zero wall along the solid normal the flux is 2(N_D-d.J_D) by the wall computation in that fact, the curvature terms of T and C canceling. The shell integral of |Z|^2 equals 2 integral |w|^2 by the commutator with x_j and zero traces. Opposite d give both assertions.

The divergence-free real stress tensor H=2Re(grad w tensor grad conjugate w)+(|w|^2-|grad w|^2)Id has H n=n|q|^2 on each wall. Therefore
  -B_O=-B_I+integral_Q H a.
All identities are of Hermitian forms by polarization. For the bulk pair (2 Id,integral H a), first use the row of four maps into L^2(Q)
  [a.grad w, partial_1 w, partial_2 w, partial_3 w].
Its positive Gram has diagonal sum integral (|a.grad w|^2+|grad w|^2) and 0j+j0 sums giving the triple integral of 2Re[(a.grad w) grad conjugate w]. The missing off-diagonals are integral a(|w|^2-|grad w|^2)=-integral (Delta a)|w|^2/2. Indeed Delta|w|^2=2(|grad w|^2-|w|^2), and |w|^2 has zero value and normal derivative. The missing diagonal sum is integral [h|grad w|^2+|a cross grad w|^2], since integral |grad w|^2=integral |w|^2. This equals integral [(h+Delta h/2)|w|^2+|a cross grad w|^2] by the same integration by parts.
Set v=-Delta a/2. A second Gram comes from the row of four multiplication maps
 [sqrt(|v|/2) w,(v_j w/sqrt(2|v|))_j],
all zero where v=0. Its projection is exactly (integral |v| |w|^2, integral v |w|^2). What remains for the outer pair is precisely the hypothesized completable inner pair, proving the first assertion without assuming any commutation of the block entries.

For the indicated square root phase, put u=sqrt(L^2+|x|^2). Then a=x/u, h=L^2/u^2 and Delta h/2=-3L^2/u^4+4L^2|x|^2/u^6. Also Delta a=grad(2/u+L^2/u^3), so |Delta a|<=5/u^2. Thus K dominates D_L for L>=4. If the smallness test holds, work by congruence in the positive D_L metric, where K+N_I>=3 Id/4 and each B_I component has operator norm <=1/4. The Gram of [Id/sqrt(2),(-B_{I,j}/sqrt(2))_j] uses diagonal sum at most (1/2+3/32)Id and gives the required off-diagonal sums. Put the leftover positive diagonal form in block 00 and undo the congruence.

We detail the variable-phase step connecting this to 93940b01a3f2019b, since its statement used a constant boundary phase. Its proof works on D=O with the injective density row q (Cauchy uniqueness). For a general mode take the outgoing vector solution Y with boundary value n q. Use exterior phase psi(x)=min_{y on wall O}(phi(y)+|x-y|). It has trace phi by the Lipschitz bound, |grad psi|=1 a.e. by comparison with a minimizing cone, psi(r omega)=r-h_inf(omega)+O(1/r) and grad psi=omega+O(1/r) a.e. at infinity, where h_inf(omega)=max_y (omega.y-phi(y))<0. The multiplier flux
 V=2 Re sum_l [(x.grad(conj Y_l) + conj Y_l) grad Y_l] - x(|grad Y|^2-|Y|^2)-2 psi Im sum_l [(conj Y_l) grad Y_l]
has divergence |grad(exp(-i psi)Y)|^2 by the Helmholtz equation and the Lipschitz product rule. The large-sphere flux tends to 2 integral h_inf |Y^infinity|^2 as in the cited proof. This is negative for each nonzero mode by Rellich and injectivity. Hence minus the integrated solid-normal wall flux strictly exceeds integral_wall Hmean |q|^2, where Hmean=div_Gamma n: indeed for W=exp(-i psi)Y, its boundary value is n exp(-i phi)q, and the div-curl identity used in the proof of b6d81e57b668b036 gives integral_exterior |grad W|^2 >= integral_wall Hmean |q|^2. The identity holds by approximation or directly since W is smooth near the boundary up to the scalar Lipschitz phase, with tangential phase terms canceling on a normal trace; one may approximate W by smooth vectors preserving its smooth trace in H^1 on bounded annuli, cutting it off at infinity with energy error tending to zero because W=O(1/r), grad W=O(1/r^2).

In the wall algebra of 93940b01a3f2019b replace R by the wall function phi, only in the term 2 R Im(conj(n q).g), g the normal derivative of Y. The real-linear part in the formal variable t with g=grad_Gamma q-Hmean n q-i t defines its same maps L_j by 2 Re sum <L_j w,t_j>. Substituting t=d q for arbitrary real unit d gives the flux integral Hmean |q|^2 -2 N_O +2 d.B_O, with no derivative of phi since that term contains no tangential derivative of t. The polarized off-diagonal identity is therefore L_j^* q + q^* L_j=2 B_{O,j}, writing q also for the row map. In the strict lift use P=N_O, dropping the optional nonnegative static form. The same block calculation in that proof now gives E equal to minus the integrated wall flux less integral Hmean |q|^2, strictly positive as just shown. All other steps are unchanged: the density Gram perturbation is strictly positive with identical pi; the volume and far-field transfers in that proof depend only on the column maps, not the phase. Explicitly for F the positive outgoing single layer of this pressure row restricted to O, the result is a positive definite matrix Z_far with pi equal to the projection of the Gram of the far fields obtained by using the interior traces of [F,(-partial_j F/i)_j] as exterior outgoing Dirichlet data. In a real match the inner total on Q would supply a nonzero coefficient z with Fz the incident plane by the outer Green representation and exterior uniqueness. The positive semidefinite nonzero arrow with diagonal zz* in all four blocks and 0j,j0 entries d_j zz* only would then pair to zero with that projection, impossible.
