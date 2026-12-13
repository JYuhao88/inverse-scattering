---
fact_id: 94dead0ca7b2da16
problem_id: single-wave-uniqueness
author: audit-flat-forty-nine
predecessors: [5b6309196dc8491c, dff6ffe589d82940, 7ace09c1ef5c9ca2, ff5c9ba09ff917ae]
glossary_introduces: {}
external_refs: []
---

## statement
No reference curvature restriction. Uniform high-frequency uniqueness against every smooth convex competitor, without a containing ball. Let D be any fixed nonempty smooth bounded convex domain in R³ with NO lower bound on either principal curvature (they may vanish). There is k0(D) such that at EVERY k>=k0 and for EVERY real unit d, no different nonempty bounded smooth convex domain O in R³ can have identical complete complex scattered far field for the single same exp(ikd.x), with Dirichlet-zero total fields and Sommerfeld outgoing corrections. Each O is bounded individually, but O may otherwise vary arbitrarily with k,d. No uniform size, curvature, energy, volume, inradius, field, nesting or multiplicity hypothesis on O.

Precisely the following local propagation law is assumed as an external input only on the fixed reference D, as in 72e97ac795ed59b4. For distributions u locally H¹ with zero Dirichlet trace on the smooth fixed wall and smooth forcing (partial_t²-Delta)u up to that wall, energy b-wavefront lies on the compressed characteristic set and propagates in both directions along maximally continued generalized broken rays within the open spacetime region of the equation. Interior propagation is free, transverse reflection is specular preserving time frequency and tangential momentum, glancing continues along the free ray at strictly diffractive points and obeys the boundary geodesic law on intervals of tangency. Local absence of energy b-wavefront gives all tangential and time derivatives locally in H¹. Supply this law on all the local fixed-reference spacetime regions used in the cited results; the law is a hypothesis and is not proved here.

## proof
Suppose there is a contrary sequence k tending to infinity. Pass to converging d and orthonormal frames with vertical -d and origins at the central support points. Use dff6ffe589d82940 and 5b6309196dc8491c, with the stated external propagation assumption only on D. Retain the horizontal coordinate u, upper graphs g for D and h for O, G=-g, H=g-h, m=c(-grad g,1), c=(1+|grad g|²)^(-1/2), p=exp(ik d.X) in absolute coordinates, Q=q_O/(-2ik). Use a small buffered disk with small slopes. For a sufficiently small fixed a1>0 put phi=chi(G), a fixed smooth nonincreasing profile one for G<=a1, zero for G>=2a1, all positive powers smooth (use flat exponential tails). Then with zeta=k^(-1/2), W=|grad G|²/sqrt(G+zeta), A=integral W phi^1.01 H du, we have
  c1 (log k/k)^(2/3)<=A=o(1),   sup phi^.42 H<=C A^.36,
  sup phi^.23 |grad H|<=C A^.18,   integral_Otop phi^.8 |Q-cp|² dS<=C A^.36 .
Also H tends to zero in C¹, H>0 and ||Q||_2<=C locally. No uniform comparison curvature bound is available.

Use the reflected phase and transport of 7ace09c1ef5c9ca2, which need only a short tube and transversality. For D surface label y, Y=(y,g(y)), v=d+2cm, set
 X=Y(y)+t v(y),   psi=d.Y(y)+t,   A0=det(I+t L_y)^(-1/2),
 L_y(P_v l)=D_l v on surface tangents l, P_v projection onto v-perp.
Use absolute incident phases including the origin shift. By the ray map and its volume Jacobian, grad psi=v and 2 v.grad A0+A0 div v=0. These functions are uniformly smooth on a short signed tube by smoothness and transversality. Put
  a=A0 phi(y)(C0-sqrt(G(y)+zeta)),   F=a(v-d),
with C0 sufficiently large fixed. Derivatives of a of order j>=1 are O_j(k^((j-1)/4)), by |grad G|<=C sqrt(G) and bounded higher derivatives in the chain rule. In the vertical gap h(u)<=z<=g(u),
 t<=0, |t|<=C (g(u)-z)=o(1), u=y+t v_h(y), v_h(y)=2c(y)² grad G(y).
The first bounds follow from monotone height along a ray. Taylor's theorem gives G(u)<=G(y), since the linear increment is 2t c² |grad G|² and the error is O(t² |grad G|²). Gradients have comparable lengths and G+zeta is comparable at both points. Thus W is comparable and phi(y)<=phi(u).

We prove on both true upper patches E=D,O that
 integral_E q_E a exp(-ik psi) dS
   = ik integral_E a(d-v).nu_E exp(ik(d.X-psi)) dS + o(k A).          (1)
For D this follows directly from q_D/(-2ik)=c p+O(1/k) as in 5b6309196dc8491c. For O apply the weighted short reflected construction of ff5c9ba09ff917ae with s=k^(-.999), L=ks=k^.001. Here and below only the scalar version is used. We detail the change of scale and size hypotheses. The local volume and pressure bounds and the polynomial mass bounds of the distance-cut source in the proof of dff6ffe589d82940 apply unchanged: O lies in a ball of radius C k, outside a fixed ball the field equals the D field on the O exterior with polynomial bounds, derivatives of the distance cutoff of order j cost O_j(s^(-j)). The proof of ff5c9ba09ff917ae uses the following properties for this scalar construction. In units s the graph smoothed at scale s differs from its tangent in fixed bounded charts by O_j(B), where
 B=s+|h_s-h|/s+|grad h_s-grad h|+s average_{|u'-u|<=C s} |Hess h(u')|.
Concavity gives integral B<=C s and B<=C(s+oscillation of grad h on this neighborhood) by the same integral Taylor and divergence argument. Small slopes therefore still yield the same uniform inversion and positive cutoff at distance >=c2 s above the supporting plane. The scaled phase differs from its linear part by O_j(s); bounds on physical amplitude derivatives by C_j s^(1-j) hold. Transport through arbitrary fixed order J has residual O_J(s^-2 L^-J). The cutoff derivative terms paired with the outgoing potential still gain L^-1 per integration by parts in scaled coordinates since the phase gradient is bounded away from zero by supporting separation, with polynomial prefactors of fixed exponent independent of the number of integrations (positive scaled distance derivatives are uniformly bounded). Thus both errors can still be taken O(k^-4), increasing the fixed orders since L is a positive power of k. On the true wall the scaled phase mismatch is O(B), yielding the same factor L B without requiring pointwise small L B.

More explicitly, sup phi^.23 B<=C(A^.18+s) by splitting grad h=grad g-grad H, using the previous oscillation estimate and Lipschitz continuity of phi^.23. In the true wall errors e0,e1 of ff5c9ba09ff917ae the weight version gives
             |e0|+|e1|<=C L B (phi(u)^.99+s^4).
Indeed on the wall phi(y)<=phi(u), and within distance C s the ray label changes by O(s). Every fixed derivative of phi is O_j(phi^.99), by writing phi as many smooth small powers before differentiating. Use that phi^(.99/4) is Lipschitz to bound the resulting local weights by C(phi(u)^.99+s^4). Normalize weights by a constant if necessary. The exact wall error of that construction divided by k is thus bounded by O(k^-5) plus
 C integral (1+|Q|) L B (phi^.99+s^4) du
 <= C (L s+L s^4+L A^.18 (integral phi^1.18 B² du)^(1/2))
 <= C (L s+L s^4+L sqrt(s) A^.27).
Use the pressure comparison for Q-cp and the preceding bounds on B. The last term divided by A is O(k^(-.4985) A^(-.73))=o(1) by the lower bound on A. This proves (1).

Test each total field by a exp(-ik psi) with a common longitudinal cutoff dying on a small fixed positive t band, on the epigraph over its upper patch. As in 7ace09c1ef5c9ca2, the band is in the common unbounded exterior and the two band contributions agree by Rellich and continuation. More explicitly, the rays are transverse to both nearby graphs, and beyond them escape by convexity. The test is supported away from lateral edges, and below the epigraph is unnecessary. The off-cutoff residual is exp(-ik psi) Delta a by transport. Local L² bounds and |Delta a|<=C k^(1/4) give a difference of the wall pairings of size O(k^(1/4))=o(k A) by Green. Since the phase difference at D is zero and F.nu_O=2c a m.nu_O>=0, (1) and the triangle inequality yield
           integral_D F.nu_D dS - integral_O F.nu_O dS <= o(A).       (2)

We give the lower bound without any strictly positive curvature. By transport div(A0(v-d))=-(v+d).grad A0. Here v+d is tangent at Y, has magnitude <=C |grad G(y)| and is constant along its ray; A0 is one on the wall. Thus this divergence is O(|t| |grad G(y)|). The derivative of the ray label in direction d satisfies
       D_X y [d] = 2c(y)² grad G(y)+O(|t| |grad G(y)|).
Indeed at t=0 solve 0=dy+v_h dt, -1=grad g.dy+v_z dt with v_z-grad g.v_h=1. For nonzero t the first equation becomes 0=(I+t Dv_h)dy+v_h dt and the second gains t Dv_z dy. Uniform inversion gives the claimed error. Since v differentiates y to zero and chi is nonincreasing, the contribution of the differentiated weight has favorable sign, giving
        div F >= phi(y) [c3 W(y)-C |t| |grad G(y)|].
Where G(u)>=a1/2 the loss is absorbed pointwise by half the positive part, since W(y) is bounded below. Else phi(u)=1. The integral of the possible loss there is at most
 C integral_{G(u)<a1/2} |grad G(u)| H(u)² du
 <= C sqrt(A) (sup_{G<a1/2} H)^(3/2) <= C A^1.04=o(A),
by Cauchy-Schwarz and bounded G+zeta. The positive term integrated on the upper subcolumns 0<=g(u)-z<=delta phi(u)^.01 H(u) contributes at least c4 A for small fixed delta, by comparable W and phi(y)>=c5 phi(u) there (use Lipschitz continuity of phi^.01 and |y-u|<=C (g-z)). There is no lateral flux since phi(y)<=phi(u). The divergence theorem therefore contradicts (2). This rules out every contrary sequence and proves the claimed uniformity in d and O.
