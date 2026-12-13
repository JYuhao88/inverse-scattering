---
fact_id: 7ace09c1ef5c9ca2
problem_id: single-wave-uniqueness
author: nested-audit-49-rigid
predecessors: [ff5c9ba09ff917ae, 3d53f5d8fd86abcb, 7d3d97ac9c5bf19c, baa3956727f7d143, 61a3dbb0edd2975b, 72e97ac795ed59b4]
glossary_introduces: {}
external_refs: []
---

## statement
Uniform high-frequency uniqueness against arbitrary bounded smooth convex competitors. Let D be any nonempty fixed bounded smooth convex domain in R³ with strictly positive principal curvatures and let R>0. There exists a threshold k0(D,R) such that for EVERY k>=k0 and EVERY real unit d, no different nonempty bounded smooth convex domain O in B_R(0) has the same complete complex scattered far field as D for the single common incident exp(ikd.x). The total fields have zero Dirichlet traces and Sommerfeld outgoing corrections. No bounds on curvature, derivatives, curvature energy, field size, inradius, relative position, spectral multiplicity or size of local capacities are imposed on O. In particular O may vary arbitrarily with k,d within this class.

Precisely the following local propagation law is assumed as an external input only on the fixed reference D, as in 72e97ac795ed59b4. For distributions u locally H¹ with zero Dirichlet trace on the smooth fixed wall and smooth forcing (partial_t²-Delta)u up to that wall, energy b-wavefront lies on the compressed characteristic set and propagates in both directions along maximally continued generalized broken rays within the open spacetime region of the equation. Interior propagation is free, transverse reflection is specular preserving time frequency and tangential momentum, glancing continues along the free ray at strictly diffractive points and obeys the boundary geodesic law on intervals of tangency. Local absence of energy b-wavefront gives all tangential and time derivatives locally in H¹. Supply this law on all the local fixed-reference spacetime regions used in the cited results; the law is a hypothesis and is not proved here.

## proof
The explicit propagation assumption of 72e97ac795ed59b4 is used only through the fixed D results in the following predecessors. Assume a contrary sequence, k->infinity, d->d0, O varying; take a Hausdorff convergent subsequence of the closures in the fixed ball. By 7d3d97ac9c5bf19c the actual front tops of O in the moving frame with vertical -d centered at the support y_D(-d) converge in C¹ difference to the corresponding D graphs, on a fixed disk. Use coordinates (u,z), rho=|u| in this frame and write the graphs z=g(u) for D, z=h(u)=g(u)-H(u) for O. On this patch put m(u)=nu_D, c(u)=-d.m(u). Choose the fixed disk small so all slopes are as small as required by ff5c9ba09ff917ae, with buffers throughout. Denote the true plane by p, retaining its constant phase in the moving frame, and set Q_O=q_O/(-2ik) with outward solid normal pressure q_O; use Q_D analogously. Put phi a smooth nonnegative nonincreasing radial cutoff, one on a smaller central disk and zero outside a compact subdisk, with phi^a smooth for all a>0. Such cutoffs are obtained by a smooth monotone transition to a flat exp(-1/(r0-rho)) tail. Write
          A=integral rho phi(u)^1.01 H(u) du .
By 3d53f5d8fd86abcb, for all late indices,
 H>=(log k/k)^(2/3),   A=o(1),   A>=c1 (log k/k)^(2/3),
 sup phi^.42 H<=C A^.4,    sup phi^.23 |DH|<=C A^.2,
 integral_O phi^.8 |Q_O-c(u)p|² dS<=C A^.4 .                     (1)
We have local uniform bounds ||Q_O||_2<=C by ff5c9ba09ff917ae and Q_D=c p+O(k^-1) by the fixed-reference expansion used in 3d53f5d8fd86abcb.

Use the reflected coordinates from step 4 of baa3956727f7d143, writing y for the D horizontal label, Y(y)=(y,g(y)), v(y)=d+2c(y)m(y),
 X=Y(y)+t v(y),    psi(X)=d.Y(y)+t,   A0=det(I+t L_y)^(-1/2),
 L_y(P_v l)=D_l v on D tangents l, with P_v orthogonal projection to v-perp.
Here d.Y denotes the same absolute linear phase as p, with the chosen origin shift restored. On a fixed short signed tube grad psi=v, A0=1 at D and 2v.grad A0+A0 div v=0. Let eps=k^(-1/4) and take
      a(X)= A0(X) phi(y)(C0-sqrt(|y|²+eps²)),
with C0 larger than twice the graph radius plus one. All derivatives of order l>=1 obey C_l eps^(1-l). Let F=a(v-d).

We first prove, on each of the two actual patches E=O,D, the strengthened scalar identity
  integral_E q_E a exp(-ik psi) dS
    = ik integral_E a(d-v).nu_E exp(ik(d.X-psi)) dS + o(k A).     (2)
For D the fixed second-order test in baa3956727f7d143 gives an O(k^(1/3)) error, sufficient by (1). We detail the rough O estimate. Use s=k^(-.99), L=k s=k^.01 and B(u) of ff5c9ba09ff917ae for the true O graph h. Then ||B||_1<=Cs, sup B<=C and
                     sup phi^.23 B<=C(A^.2+s).                    (3)
Indeed B is bounded by s plus the oscillation of Dh over a fixed multiple of s by that proof. Split Dh=Dg-DH, use the smooth reference and (1), and use that phi^.23 is Lipschitz so changing its argument by O(s) costs O(s) times the bounded slopes.

The weight version of the short trial there gives amplitude errors e0,e1, both bounded by
                C L B(u)(phi(u)^.99 + s^4).                      (4)
Here is the localization check. At any true point X=(u,h(u)), the corresponding D ray parameter t is negative, since the height relative to g increases in the direction v uniformly. The reflected label y has |y|>=|u|: u=y+t v_horiz(y), v_horiz(0)=0 and v_horiz(y).y>=c2|y|² by the strictly positive shape at the center; expand |u|² with t small negative. For points within C s of X the label changes by O(s) since the inverse is smooth. For any derivative order, D^l phi is bounded by C_l phi^.99: write phi as a product of sufficiently many copies of a smooth small positive power and differentiate, leaving a total undifferentiated exponent at least .99. Also phi^(.99/4) is Lipschitz, so phi(label)^.99<=C(phi(u)^.99+s^4) in that neighborhood. Applying product and chain rules to a gives the required local weighted bounds with the same constants independent of u and k, since eps>=s. Normalize the weight by a fixed constant to be <=1. Thus (4) holds even across the cutoff edge.

Use the exact error formula in ff5c9ba09ff917ae and divide by k. The terms with p or with the bounded part c(u)p of Q_O cost O(L s) by the L¹ bound. For the term with Q_O-cp, use (1) with weight phi^.8 to get an upper bound
 C L A^.2 (integral phi^1.18 B² du)^(1/2) + C L s^4
       <= C L sqrt(s) A^.3 + C L s^4 ,
by (3), ||B||_1<=Cs, and s<=A^.2. The term L sqrt(s) A^.3 divided by A is O(k^(-.485) A^(-.7))=o(1) by (1); the other terms are o(A) as well. This proves (2).

Now test both exterior totals with a exp(-ik psi) cut off at a common small positive t band, as in step 4 of baa3956727f7d143. Rays are transverse to both walls and continue to infinity by convexity, and the graph difference is C¹ small, so the same band is in the common unbounded exterior. The lateral cutoff is already in a. The two wall pairings differ by O(eps^-1): the longitudinal derivative terms agree by Rellich, the remaining residual is exp(-ik psi) Delta a by transport, and the exterior volume L² bounds of 61a3dbb0edd2975b are uniform. As 1/(k eps)=o(A), (2) and the triangle inequality give
                   integral_D F.nu_D - integral_O F.nu_O <= o(A).  (5)
In fact d.X-psi vanishes at D, whereas at O the unimodular phase can only reduce the absolute value since F.nu_O=2c a m.nu_O>=0.

We need a weighted lower bound for (5), not just a lower bound by the minimum thickness. In the whole vertical gap h(u)<=z<=g(u) on the buffered patch, the D label y and t obey
    t<=0, |t|<=C H(u)=o(1),    rho<=|y|<=2 rho,   |y-u|<=C |t| rho.
These follow by the same monotonicity and horizontal ray formulas used above. The computation of step 5 of baa3956727f7d143 gives
  div F >= phi(y) [ c3 |y|²/sqrt(|y|²+eps²) - C|t| |y| ] .
Indeed div(A0(v-d))=-(v+d).grad A0 vanishes at t=0 and on y=0. The horizontal pullback of d acting on functions constant along v vanishes at y=0 for all t, and its derivative at t=0,y=0 is twice the positive shape operator; the radial cutoff derivative has favorable sign. Thus for rho>=eps the lower bound is >=c4 phi(y) rho for all late indices, while on rho<eps the possible integrated loss is O(eps³).

On the upper part of each vertical column, namely
         0<=g(u)-z<=delta phi(u)^.01 H(u)
with fixed delta sufficiently small, phi(y)>=c5 phi(u), by Lipschitz continuity of phi^.01, |y-u|<=C (g(u)-z), and bounded H. Integrating the lower bound only on these portions for rho>=eps gives at least c6 A - C eps³, because the omitted part of A over rho<eps costs O(eps³). The top and bottom outward normals in the gap are nu_D and -nu_O; there is no side term since the cutoff vanishes near the edge by |y|>=rho. The divergence theorem therefore bounds the left of (5) below by c6 A-C eps³. As eps³=k^(-3/4)=o(A), this contradicts (5), completing the proof.
