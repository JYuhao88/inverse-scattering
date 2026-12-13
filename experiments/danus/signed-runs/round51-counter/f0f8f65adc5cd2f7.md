---
fact_id: f0f8f65adc5cd2f7
problem_id: single-wave-uniqueness
author: audit-counter-fiftyone
predecessors: []
glossary_introduces: {}
external_refs: []
---

## statement
A one-body transverse harmonic obstruction to locked pressure phases in the physical two-wall problem, at every frequency. Let I,O be nonempty smooth bounded connected domains in R^3 with connected exteriors, cl I contained in O. Fix k>0, a real unit vector d, p(x)=exp(ik d.x), and assume the sound-soft zero-Dirichlet total fields U_E=p+s_E (outgoing Sommerfeld corrections) have the same complete complex scattered far field A on the unit sphere, with exp(ikr)/r normalization. Put q_E=partial_{nu_E}U_E for the solid outward normals. Assume additionally that on each wall q_E/p takes values in a fixed real line through zero in C, allowing zeros and changes of sign and initially allowing different lines. No symmetry, multiplicity or curvature is assumed. The result therefore includes the shell multiplicity two case under the same extra condition.

Then A(d) is nonzero and both lines are gamma R with gamma=-A(d)/|A(d)|. Write a_E=q_E/(gamma p) real, M=integral_{boundary I} a_I>0 and x0=M^{-1} integral_{boundary I} x a_I. Define the finite number
 D = sup |integral_{boundary I} a_I (x-x0).grad h dS|
where h is real H^2(I), Delta h=partial_d h=0, ||Hess h||_{L^2(I)}<=1 (Frobenius). Write Q=O minus cl I and E=int_Q |U_I|^2. Then
                 D^2 > (2/3) E .
Moreover E has a strictly positive lower bound determined by I,k,d alone. Thus sufficiently small D excludes every such outer wall. This criterion uses only one body's physical data.

In particular no such match exists if I is rotationally invariant about a line parallel to d meeting I. More generally let P be orthogonal projection to d^perp. Suppose the nonempty fibers of I over PI are intervals, PI is a smooth bounded planar domain with connected exterior, y0 in PI, and for some real orthonormal basis b,c of d^perp the analytic far-field restriction satisfies
      A(d+lambda(b+i c)) = A(d) exp(-ik lambda (b+i c).y0)
for lambda near zero complex. Then such a match is also impossible. No assertion that the phase hypothesis is forced by physical matching is made.

## proof
The free-space outgoing representation gives s_E(x)=-int exp(ik|x-y|) q_E(y)/(4pi |x-y|) dS_y and hence A(omega)=-(4pi)^{-1} int exp(-ik omega.y) q_E(y) dS_y, holomorphically continued to omega.omega=1, including the indicated null line through d. This representation follows by extending the total field by zero through E, whose distributional Helmholtz source is q_E surface measure. A cannot vanish identically by Rellich and the nonzero incident trace. The flux identity k int |A|^2=4pi Im A(d) follows by putting the expansion into the zero imaginary Green flux of the total on a large sphere: the correction contributes k int |A|^2, the incident contributes zero and the mixed term is Im int (conj(p) partial_r s_E-s_E partial_r conj(p))=-4pi Im A(d) by Green's formula with the extended source. Thus A(d) is nonzero. Its formula at d fixes both lines and gives int a_E=4pi|A(d)|. The definition of x0 removes all affine h from the functional, so D is finite by the trace theorem and Poincare applied to the gradient minus its mean.

By Rellich and connectedness of the O exterior, U_I agrees with U_O there. In particular U_I is zero on both walls and its outer-wall derivative is q_O. Extend w=U_I/(gamma p) on Q by zero elsewhere and put f=Re w, g=Im w. These are compactly supported H^1 functions. In distributions
   Delta f-2k partial_d g=nu,   Delta g+2k partial_d f=0,
where nu=a_I dS_I-a_O dS_O. Indeed zero extension produces minus the outward normal derivative on each shell wall, and the first-order drift has no boundary measure. The second equation has no surface term exactly because of the additional hypothesis.

There is a real compactly supported H^3 function Phi with Delta Phi=f, -2k partial_d Phi=g. In coordinates x=(y,s), s=d.x, integrate the second equation over s: int g(y,s)ds is compactly supported harmonic in y, hence zero. Set Phi=-(2k)^{-1} int_{-infinity}^s g(y,t)dt. It has compact support, and partial_d(Delta Phi-f)=0 implies Delta Phi=f by compact support. H^3 follows by Fourier transform. In the connected exterior of O the harmonic Phi is therefore zero, including zero gradient trace on its boundary. Inside I, h=Phi|_I is transverse harmonic, with no presumption that it is affine.

Pair nu with X.grad Phi, X=x-x0. These operations are legitimate using H^3 and the compact support (or smooth test approximation). The O term vanishes. The part from Delta f is int f(2+X.grad)f=||f||^2/2, and the drift gives 2k int g(1+X.grad)partial_d Phi=-int g(1+X.grad)g=||g||^2/2, in dimension three. Consequently
             int_{boundary I} a_I X.grad h=E/2>0 .
Nonzero E follows by continuation of U_I from any interior ball in Q through the exterior of I.

For the strict constant, first int |grad f|^2=int |grad g|^2 by testing the two equations with f and g (the measure pairs to zero with f) and integrating by parts. Also int_Q conj(U_I) partial_d U_I=0 by Green's formula against (d.x)U_I with both zero Dirichlet and Helmholtz forcing 2 partial_d U_I. Thus ||grad w||^2=2k^2 E, using ||grad U_I||^2=k^2 E on Q. In particular ||grad partial_d Phi||^2=E/4. The squared norm of the trace-free transverse 2 by 2 block of Hess Phi on all space is, by Plancherel with unitary convention,
     (1/2) int |xi_perp|^4 |Phi_hat|^2
   <=(1/2) int |xi_perp|^2 |xi|^2 |Phi_hat|^2
    =(1/2)(||f||^2-E/4) < 3E/8.
Here g is nonzero since ||grad g||^2=k^2 E. Inside I that block is the entire Hessian of h. Combining with the positive work E/2 gives D^2>2E/3.

A fixed large ball contains O: outside it |U_I|>=1/2 by the outgoing asymptotics and the O wall is a zero set. Faber-Krahn on Q and the shell eigenfunction give vol Q >= (4pi/3)(pi/k)^3=:V. Since U_I is real analytic and nonzero as a function on its connected exterior, its zero set has measure zero there. In that fixed ball choose delta>0 so that the exterior subset with |U_I|<=delta has volume less than V/2. Then E>=delta^2 V/2 uniformly.

For rotation symmetry about the specified line, put the origin on the line. Uniqueness of the I scattering solution makes a_I invariant and x0 axial. Averaging any admissible h under rotations does not change the functional. The average is transverse harmonic and smooth in I, hence constant near any interior axis point by radial planar harmonicity and regularity at radius zero. It is then constant on I. This gives D=0 without any condition on O.

Finally under the projection and null-line hypothesis, write mu=P_*(a_I dS_I). The far-field formula and Taylor expansion give vanishing of every centered positive complex moment int [(b+ic).(y-y0)]^j dmu(y), j>=1. Their conjugates also vanish since mu is real. In particular P x0=y0. The logarithmic potential of mu-M delta_{y0} vanishes outside a large disk by the convergent logarithm expansion and equal masses, then in the whole exterior of cl PI by harmonic continuation. Thus the measure difference annihilates every function harmonic on PI and C^2 up to its closure in the sense of having a C^2 extension: integrate the distributional Laplacian of the potential against a compactly supported extension. The locally integrable potential is zero outside cl PI and the smooth boundary has planar measure zero.

Apply this to the specific function h=Phi|_I. Here a small regularity detail can be avoided as follows. Phi is H^3 so grad Phi is continuous on all of R^3. By connected vertical fibers and partial_d h=0 the function T=(x-x0).grad h descends to a planar harmonic T0 on PI (commute Euler with Delta). To ensure continuous boundary values without any assumption on fibers of cl I, one needs the following clarification: for a boundary projection y and any two lifts x,x' in cl I, their limiting values agree. Indeed every sufficiently small neighborhood of y in PI is locally connected through a smaller one, by smoothness of the planar boundary. The continuous function T0 cannot have two different cluster values if its oscillation tends to zero. Its oscillation does tend to zero: Hess Phi is bounded on all space, since f is globally Lipschitz with compact support (zero extension from smooth shell data) and Delta Phi=f. For example subtract f(x) on a unit ball when differentiating the Newton kernel twice, leaving an absolutely integrable O(|x-y|^{-2}) singularity, with bounded local term. Consequently grad T0 is bounded on PI by evaluating at any interior lift, with transverse differentiation on a small ball of interior lifts. A smooth bounded planar domain has uniformly short local paths, so T0 extends continuously with identical values on all lifts by limits.

Continuous harmonic functions on this smooth planar closure are uniformly approximated by harmonic functions smooth on the closure: approximate their boundary values uniformly by smooth ones, solve the smooth Dirichlet problems, and use the maximum principle. Those solutions admit C^2 extensions. Thus the measure annihilation applies also to T0 by passage to the limit. This gives int_{boundary I} a_I X.grad h = M T0(y0)=0, contradicting E/2.
