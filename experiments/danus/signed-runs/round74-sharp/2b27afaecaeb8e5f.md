---
fact_id: 2b27afaecaeb8e5f
problem_id: single-wave-uniqueness
author: audit-round74-sharp
predecessors: [a6247b687b954fa5]
glossary_introduces: {}
external_refs: []
---

## statement
A universal strict excess over twice the screened ball price for every component of a matched chamber.

Use the single real plane wave setting of a6247b687b954fa5 in R^3. Namely take any k>0 and rescale positions by k so that the wave number is one. X,Y are smooth bounded nonempty connected sound-soft solids with connected exteriors and closure Y not contained in closure X. E is the unbounded component of the common open exterior, Q=R³ minus (closure X union closure E), P=Q minus closure Y (the bounded common pockets). For bounded open G put u_G=(-Delta+1)_G^{-1}1 using H¹_0(G) and extend by zero. Write T=int(u_Q-u_P), V_Z=1 on solid Z and the decaying solution of (-Delta+1)V_Z=0 outside. Suppose one common incident exp(i d.x), d a real unit direction, has identical full complex scattered far fields for the two obstacles with outgoing corrections.

Set m=4 pi², D=pi/sinh(pi), L=4 pi (pi³/3−pi² coth(pi)+pi). Then the number M of Q components is finite positive, and
 ||(V_Y−V_X)_+||_{H¹(R³)}² >= T >= M (2L+m D²/90000) − int u_P .
For empty P the last term vanishes. In general it can be bounded above by |P|/(1+nu_1), with nu_1 the first Dirichlet eigenvalue on nonempty P. The right side can be nonpositive for large pockets. More generally any bounded connected open G in R³ having at least two independent real Dirichlet eigenmodes at eigenvalue 1 has
 int u_G >= 2L + m D²/90000,
without boundary regularity. The single-sign comparison L is attained by the ball of radius pi using its ground state. The uniform excess displayed for two independent modes is not claimed optimal.

## proof
By a6247b687b954fa5, under the stated physical hypotheses T is bounded above as claimed, Q has finitely many nonempty components, and every one of them has multiplicity at least two at 1. The torsion integral on Q is additive by the direct sum of the Dirichlet form spaces (first restrict smooth compactly supported functions, then use closure). T=int u_Q−int u_P exactly, including nonempty pockets; int u_P <= |P|/(1+nu_1) by the resolvent norm. Thus we prove the abstract assertion on G.

Let c be the real H¹ inner product. Every nonzero real eigenfunction at 1 changes sign on G since the first eigenvalue on a connected open set is simple with positive ground state and the eigenspace in question has dimension at least two. For f such an eigenfunction normalized to L² norm one put alpha_+=int f_+/m, alpha_−=int f_−/m with nonnegative parts. Define v_+=f_+/alpha_+, v_−=f_−/alpha_−, V=v_++v_−. Either v has integral m. Write b=sin(r)/r in B_pi, zero elsewhere, r=|x|. It has integral m and squared L² norm m/2.

Use the cumulative comparison in step 3 of the proof of a6247b687b954fa5. That argument for a normalized sign part uses just its H¹_0 membership and the signed eigenfunction equation, so applies to G and to the present rescaling. Explicitly, with F the integral from zero to s of the decreasing rearrangement of v and B the analogue for b, it gives F<=B on the whole volume half-line. Indeed coarea, testing above positive levels and isoperimetry give F''>=−F/[(36 pi)^(2/3)s^(4/3)], with locally absolutely continuous F' away from zero, and equality for B before the ball volume. Hence F'B−FB' increases there from zero, so F/B increases to at most one by the common mass. Later B=m. This gives 0<=v<=1 by taking s down to zero and int (v−t)_+<=int (b−t)_+ by maximizing F(s)−ts. Thus int A(v)>=int A(b) for every C² concave A on [0,1] with A(0)=0, by integrating those hinges against A'' and using equal integrals. In particular int v²<=m/2.

Define g(0)=0 and g(b(r))=1−D sinh(r)/r for 0<=r<=pi, with the values at r=0 by continuity. The radial function g(b) on the ball is u_{B_pi} by direct substitution, so its integral is L. The function g is C² up to both endpoints, using r² as parameter near zero. We have g'>=D, g''<=0, g+s g'<=1. In fact g'(b(r))=D (r cosh r−sinh r)/(sin r−r cos r), the ratio following D being the quotient of the integrals from 0 to r of t sinh t and t sin t. It increases from one since sinh t/sin t is increasing (the numerator of its derivative starts at zero with derivative 2 sinh t sin t). The last inequality reduces to cot r+coth r<=2/r. Equivalently sin r sinh r/r² is decreasing on (0,pi), immediate from the Euler product prod_{j>=1}(1−r^4/(j pi)^4) using the sine and hyperbolic sine products.

Put J(s)=int_0^s g'(z)² dz. Testing the signed rescaled eigenfunction with J(v) yields int |grad g(v)|²=int v J(v). These tests have zero trace in the H¹_0 sense by Lipschitz composition with value zero at zero. The signs have disjoint supports up to their common zero region where the gradients vanish a.e. The identical calculation holds for b alone. Write
 A(s)=2g(s)−g(s)²−s J(s).
Then A''=2(1−g−s g')g''−4(g')²<=−4D². Apply the previous concave comparison to A(s)+2D² s². The ball gives int A(b)=L by testing its torsion equation with itself. Since c(u_G,w)=int w on H¹_0(G), the variational identity with w=g(V) gives
 Delta := int u_G−2L
   = ||u_G−g(V)||_{H¹}² + sum_{v=v_+,v_−} (int A(v)−L)
   >= ||u_G−g(V)||_{H¹}² + 2D² (m−int V²).
In particular Delta>=0. This argument applies to every unit real eigenfunction in our eigenspace and on the single sign of the ball integrals agree exactly.

We now force a uniform gap using two modes rather than just disjoint nodal parts. Let e=sqrt(Delta)/(D sqrt m). It suffices to consider e<=1/10. Fix orthonormal modes f_1,f_2, write F=(f_1,f_2)^t (reusing the letter F), and let phi be V for f_1. In the following estimates take any real unit a and f=a^t F with its own v_+,v_−,V. Since g'>=D, the last inequality and the triangle inequality give
 ||V−phi||_2<=2e sqrt m,    ||V||²_2>=m(1−e²/2),    ||V||²_2<=m.
Each sign squared norm is between m(1−e²)/2 and m/2. Set W=v_+−v_−, A0=(alpha_+−alpha_−)/2, B0=(alpha_++alpha_−)/2. Then f=A0 V+B0 W, |W|=V. Also
 |A0|<=B0,   1/sqrt(2m)<=B0<=1.1/sqrt m.
Indeed 1=alpha_+² int v_+²+alpha_−² int v_−² gives 2/m<=alpha_+²+alpha_−²<=2/[m(1−e²)].

Let Pi be L² projection onto phi and Z=(I−Pi)F componentwise. We have
 ||Pi W||_2 = |int W phi|/||phi||_2 <= (2e+e²/2)m/||phi||_2 <= 2.1e sqrt m
by int W V=int(v_+²−v_−²). Also ||(I−Pi)V||_2<=2e sqrt m. Hence
 || |a^t Z|−B0 phi ||_2
 <= |A0| ||(I−Pi)V||_2 + B0 ||Pi W||_2 + B0 ||V−phi||_2 <= 7e.
By Cauchy and ||a^t Z||_2<=1 this implies
 || (a^t Z)²−B0² phi² ||_1 <=15e.

Write K=int Z Z^t and p=phi²/||phi||²_2. Integration gives a^t K a>=0.49−15e, simultaneously for all a. Moreover for H=Z Z^t−p K,
 int |a^t H a|<=30e
by adding and subtracting B0² phi² and using int p=1. Taking the two coordinate directions gives int |H_ii|<=30e. Taking their normalized sum then gives int |H_12|<=60e. Thus int ||H||_op<=120e by the sum of the diagonal absolute values and one off-diagonal absolute value. At each point Z Z^t has rank at most one, so ||H||_op>=p lambda_min(K) by evaluation on a unit perpendicular vector. Integrating gives 120e>=0.49−15e, whence e>1/300. This proves the asserted excess uniformly.
