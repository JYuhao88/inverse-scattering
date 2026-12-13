---
fact_id: 7faa96de0fae9d48
problem_id: single-wave-uniqueness
author: audit-oscillation
predecessors: []
glossary_introduces: {}
external_refs: []
---

## statement
Exponential transverse reach on a whole axial interval, for arbitrary strictly enclosing comparison domains. Scale the positive wave number to one and write x=(X,t) in R^2 x R. Let D,O be bounded nonempty connected smooth open sets in R^3 with connected exteriors, cl D contained in O. For the same plane wave p=exp(i d.x), d=(d',d3) real unit, assume zero Dirichlet total traces, outgoing scattered waves and identical full complex far fields. Fix B>0, 0<eps<1. Assume cl D lies in |X|<=B and for every integer m the Newton capacity (kernel 1/r) of the wall of D in |t-m|<=2 is <=eta, with eta>0 sufficiently small depending only on B,eps.

Write U_D for the total field extended by zero in D, V=U_D on O and zero outside. Put M=sup_{|X|<=B+6,t in R} |V(X,t)|. Then M>0 and for a constant C_B
 |d'| + sup_{m integer} integral_{partial D, |t-m|<=1} |partial_nu U_D| dS <= C_B eta M.
Let e be the unit vector parallel to d' (arbitrary transverse unit vector if d'=0). There exist c>0 depending only on B,eps and a closed axial interval J of length pi-eps such that ALL points
   t in J,    B+1 <= |X| <= exp(c/eta),    |e.X| <= c/eta
lie in O and have |U_D(X,t)|>= c M. In particular this forces both transverse directions perpendicular to d' to extend exponentially, on all these slices. There is no convexity, shape family or diameter restriction on O. This is not a non-nesting assertion.

## proof
Write L=Delta+1. By Rellich and continuation the total fields coincide outside cl O, hence U_D vanishes on the outer wall. For Q_i the physical outward derivative times surface measure on i, zero extension gives L U_i=Q_i and V=U_D-U_O. In particular L V=Q_D-Q_O. With G=exp(ir)/(4 pi r), the outgoing representation gives U_D=p-F, F=G*Q_D, globally. The bounded continuous V is supported on cl O and is Helmholtz on the layer; M>0 by unique continuation in the connected exterior of D.

In distributions L|V|>=|Q_D|+|Q_O|. Indeed |V|+Re(alpha V) for any unit complex alpha is nonnegative and satisfies L>=0 on the layer by convexity of the modulus (regularize it by sqrt(|V|^2+delta^2)). Its zero extension retains the inequality. To see this, apply smooth convex nondecreasing truncations, zero below h with slope one above 2h and slopes in [0,1]. Their L is >=-2h by the chain rule since z phi'(z)-phi(z)<=2h for z>=0. This can first be applied to mollifications in the layer on compact subsets. The truncation has compact support inside the layer by continuity, so pass to the limit globally. Taking opposite phases then a countable dense set gives domination in variation, using disjointness of the walls.

Fix a wall segment E=partial D intersect |t-m|<=1. There is a potential H equal to one a.e. on an open neighborhood of E, 0<=H<=1, with -Delta H a positive measure of mass <=C eta, and H and its first derivatives of L^1 norm <=C_B eta on |X|<=B+3, |t-m|<=3. Here are details to avoid any regularity assumption on E. The Dirichlet integral characterization of Newton capacity (factor 4 pi) supplies a bounded open neighborhood with an admissible smooth cutoff of energy <=C eta. Minimize the gradient norm squared in the homogeneous H^1 space (embedded in L^6) under the constraint >=1 a.e. on this open neighborhood, using projection onto a closed convex set. Truncation gives the bounds and equality there. Testing by nonnegative increments proves positivity of -Delta H, supported on the compact closure of the neighborhood. Its mass equals the energy by varying toward a smooth cutoff identically one near that closure in both signs. H equals its Newton potential with kernel 1/(4 pi r), as the difference is entire harmonic and its absolute averages on expanding balls tend to zero by L^6 for H and the kernel bound for the potential. Local integrability of 1/r and 1/r^2 gives the assertions. Multiply H by a smooth cutoff supported in the indicated box, one near E with derivatives bounded uniformly in m. Test the distributional inequality by this product after nonnegative mollification of sufficiently small radius. It equals one on E and the total variation of its L is <= C_B eta, so
   q_* := sup_m |Q_D|{|t-m|<=1} <= C_B eta M.                  (1)

Three elementary estimates follow. Throughout, constants may depend on fixed B. On |X|<=B+9 in every unit axial slab the integral of |grad_X F| is <=C q_*. This follows from local integrability of the gradient for nearby sources, while distant axial cells at distance n give O_B(q_*/n^2) by the transverse derivative formula. On |X|>=B+1/2 one has |grad_X F|<=C q_* pointwise; for |X| large sum C q_* |X|/(|X|+n)^2. Also if |X_0| in [B+2,B+3], |X|>=B+1 and t is the same, then
  |F(X,t)-F(X_0,t)| <= C q_* log(2+|X|).                      (2)
Up to axial distance C_B(1+|X|)^2 use the separate 1/(1+n) bounds. Beyond it, rationalizing the two distances bounds the kernel difference by C_B(1+|X|)^2/n^2, summable.

If O lay in |X|<=B+3, take a transverse unit n perpendicular to d'. On the layer partial_n V=-partial_n F, elsewhere it is zero a.e., with no jump in the value. Integrating along n from outside the cylinder gives the L^1 norm of V on every unit slab <=C q_*. But |V| times exp(u) in one extra real variable u is distributionally subharmonic in R^4. The unit ball submean gives M<=C q_*, impossible by (1). Thus some height has a point of cl O at radius >B+3. At that height maximize a transverse linear functional whose unit direction is obtained from that radial direction by either rotation by a fixed small angle theta_B of either sign. Both maximizing points have radius >B+1 since (B+3)cos(theta_B)>B+1. The corresponding transverse perpendiculars are tangent to the smooth wall of O by constrained maximization (if height is critical every transverse vector is tangent). Choose the sign giving absolute projection of d' on that perpendicular at least sin(theta_B)|d'|. There F=p and their tangential derivatives agree. The pointwise gradient estimate gives |d'|<=C q_*.

Fix smooth nonnegative phi of mass one supported in B+2<|X|<B+3 and let w(t)=integral phi(X)|V(X,t)|dX. For every unit axial slab in |X|<=B+8 the integral of |grad_X V| is <=C q_* by the preceding estimates. Thus the integral of |V| there is <=C(sup w + q_*) by transverse L^1 Poincare with weighted mean, applied to |V|. The same four-dimensional submean gives M<=C(sup w + q_*), so sup w>=c0 M by (1). Moreover in distributions
   w''+w >= -C q_*,
by testing L|V|>=0 with phi in X and integrating by parts once in X, since |grad_X V|<=C q_* a.e. there. Hence at a maximum t0 we have
   w(t0+s) >= (sup w) cos(s) - C q_*(1-cos(s)),  |s|<=pi.
For instance mollify w, use variation of constants from a maximum of each mollification and nonnegativity of sin on [0,pi], then pass to a converging subsequence of maxima (w is continuous compactly supported). Thus w>=c_eps M on the centered closed interval J of length pi-eps by smallness of eta.

At any such t some X_0 on the test annulus has |V|>=c_eps M, hence is in O. Compare U_D at X_0 with any X in the asserted transverse set via (2) and the incident difference <= |d'| (|e.X|+B+3). By (1) the error is <=C_B (eta+c) M. Choose c and then eta small enough, also taking c<=c_eps/2 and c/eta>B+3. The connected transverse set (join radially to the inner circle) contains X_0 and has no zero of U_D. It lies entirely in O since the outer wall has zero trace. This proves all claims.
