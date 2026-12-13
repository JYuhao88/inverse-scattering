---
fact_id: 0ca8abcc89d1f06c
problem_id: single-wave-uniqueness
author: audit-positive-sixty-three
predecessors: [8df1f2571781004d, 45e55b37532910d6]
glossary_introduces: {}
external_refs: []
---

## statement
A genuine two-wall separation example for the quantitative two-phase criterion 8df1f2571781004d, even on the strong-scattering side of 45e55b37532910d6. Take k=1, d=e3. There exist strictly nested, strictly convex real-analytic bounded domains I,O in R^3, with connected exteriors and shell, and with no common nonidentity Euclidean symmetry, such that:
(1) The full real shell Dirichlet eigenspace at 1 is exactly two-dimensional. Fix a real basis w_A,w_B. Use entity outward normals, real shell pressures q_j=partial_n w_j, and negative free single-layer far fields B_j(omega)=-(4pi)^(-1) integral_Gamma exp(-i omega.x) q_j on either wall. Their joint radiation map is injective.
(2) Set U=w_A+i w_B on the shell Q, q=q_A+i q_B, t=integral |B_A+i B_B|^2 on the unit sphere, P=integral n |q|^2 on a wall and L=L(w_A,w_B) as in 8df1f2571781004d. On both walls the usual flux covariance sign test is STRICTLY satisfied:
  L - sym(P tensor d) - P P^t/(4t) > 0.
Use rows W=(w_A,w_B), S=-S_I^+(q_A,q_B) the outgoing negative single-layer on the inner wall, F=W-S in Q, N=average_Q F^*F. The chamber strong-scattering inequality in 45e55b37532910d6 is also strict:
  integral_Q (S^* S - F^* F/2) > (4pi^4/15) N.
(3) Nevertheless for every real unit b,
 |b^t L b| < 2 sqrt(det [integral (b.omega)^2 conj(B_i) B_j]_{i,j=A,B}).
Consequently the quantitative test alone rules out an exact match in every real direction. No claim is made that the candidate U is an actual physical total field, or that other necessary equalities pass. The underlying geometry, modal data, and layer potentials are genuine.

## proof
Use the standard spherical Bessel j_l and Neumann y_l, h_l=j_l+i y_l. Take two consecutive sufficiently large positive zeros R,S0 of y_2. In the concentric shell the eigenvalue 1 has exactly the five modes y_2(r)Y, Y harmonic of degree 2. Indeed multiplication by r reduces each angular order l to the interval operator -partial_r^2+l(l+1)/r^2; l=2 has its ground state at 1, other first values strictly increase in l, and all second values exceed 1 since S0-R=pi+O(1/R)<2pi from the elementary formula for y_2. Put a=y_2'(R), c=y_2'(S0), both nonzero. Write sphere coordinates x,y,z and angular modes A=(3z^2-1)/2, B=x^2-y^2, C=xy, D=xz, E=yz.

First keep the inner sphere fixed and move the outer radius with first velocity H=H0+H1 on the unit sphere. All velocities and compensating controls are real polynomials even in x,y. With angle brackets for normalized sphere average choose H0 even in z satisfying
 <H0>=1, <H0 A>=0, <H0 B>=1, <H0 A^2>=<H0 AB>=<H0 B^2>=0 .
The six functions are independent since A,B vary on an open plane set, so the Gram matrix solves these constraints. H1 is odd in z, to be chosen. Hence each of HA,HB has zero degree-two projection. Moreover <H C^2>=1/9, <H D^2>=1/9+1/6, <H E^2>=1/9-1/6: substitute z^2=(1+2A)/3, x^2,y^2=(1-z^2 plus or minus B)/2. Thus all three are nonzero.

There are exact analytic-wall perturbations of radius S0+epsilon H+O(epsilon^2) retaining the A,B double eigenvalue at 1 while moving the other three off 1. Here and below smooth dependence on finitely many real domain parameters suffices. For clarity, pull back by smooth radial collar diffeomorphisms and multiply by the square root of the volume Jacobian. The Dirichlet operator on the fixed H^2 intersect H^1_0 domain depends smoothly as a map into L^2, so the resolvent and contour projection for this isolated cluster are smooth by Neumann series. Project a real orthonormal seed frame, then multiply by its positive inverse square root Gram matrix. By elliptic regularity in smooth coordinates the frame varies smoothly in each fixed Sobolev norm, including after taking boundary derivatives. The x,y mirror signs split the frame into the A,B two-block and three distinct one-blocks. In the normalized basis the derivative of the compressed operator in velocity H is the matrix of -S0^2 c^2 integral H Y_i Y_j divided by the two positive seed norms. Indeed fixed-point derivatives have boundary values zero on the inner wall and -c H Y_i on the outer, up to normalization, and Green pairing the differentiated eigencluster system with the seed gives this formula. With velocities A^2, AB, B^2 the derivative of the two-block is invertible onto symmetric matrices by independence. The implicit function theorem gives controls of order epsilon^2, and the three other first derivatives are nonzero. Return the two chosen frame columns to their unnormalized seed scales.

At the inner sphere the initial pressures are a A,a B. Their derivative for i=A,B is
 q_i' = -c sum_{l not 2} D_l Pi_l(H Y_i) + (degree-two term),
 D_l=1/u_l(S0),   u_l(r)=R^2(j_l(R)y_l(r)-y_l(R)j_l(r)).
Indeed u_l vanishes at R with derivative 1 by the Wronskian, and cannot vanish at S0 for l not 2 by the spectrum. Separation of variables gives the formula since the A,B block derivative is zero. Pi_l is orthogonal harmonic projection.

For a real symmetric matrix T0 write f(theta)=theta^t T0 theta. On the fixed inner sphere,
 tr(T0 L)=-R/2 integral f (q_A Delta_S q_B-q_B Delta_S q_A)
by tangential integration by parts. Initially L=0. Differentiating, each varying column is hit by Delta_S+6. Only degrees 0,4 contribute because f Y_i has degrees 0,2,4. Consequently
 tr(T0 L')= (R a c/2) (6 D_0 +14 D_4) 4pi <f A>.
Indeed J_l=integral H[B Pi_l(f A)-A Pi_l(f B)] satisfies J0=4pi <f A>, J2=0, J4=-J0. The odd velocity H1 drops out.

Here 6 D_0 +14 D_4 is nonzero for sufficiently large R. Write V_l(r)=(j_l(r),y_l(r)), V_2(S0)=p V_2(R), V_1(S0)=g V_2(R)+b V_1(R). By det(V_2,V_1)=r^(-2) one has b=R^2/(p S0^2). Use V_0=3V_1/r-V_2 and V_4=(35/r^2-1)V_2-7V_1/r. Taking determinants with V_l(R) gives exactly
 u_0(S0)=3p/R-3b/S0-9g/(R S0),
 u_4(S0)=7b/S0-7p/R+[245(p/S0-b/R)-49g]/(R S0),
 u_4(S0)+(7/3)u_0(S0) = [-70 g+245(p/S0-b/R)]/(R S0).
With m(r)=Re(h_1/h_2)=3/r+(log |h_2|)' and |h_2|=r^(-1) sqrt(1+3/r^2+9/r^4), one has m=2/r+O(r^-3), p=-(R/S0)(1+O(R^-3)) (the real sign alternates at successive y_2 zeros), and g=p m(S0)-b m(R). Thus p/S0-b/R=pi/R^2+O(R^-3) and g=2(p/S0-b/R)+O(R^-3). The displayed numerator has nonzero leading coefficient. This proves L' is a nonzero multiple of diag(-1,-1,2); changing the sign of the second basis element makes it alpha diag(1,1,-2) with alpha>0.

Initially P=0; mirror symmetry keeps it vertical. To tune its vertical derivative use the same pressure formula. Only degrees 1 and 3 in zY_i contribute. Its derivative is
 -2 a c integral H1 [ A sum_{l=1,3}D_l Pi_l(z A) + B D_3 z B ] times R^2 .
Here zB is pure degree three, and the bracket is a nonzero odd polynomial (the first summand is zonal, the second has a nonzero fourth azimuthal harmonic). Taking H1 proportional to this bracket sets P'=-p0 d for any p0>2 alpha. This leaves L' and all spectral conditions unchanged. The same L,P hold on both walls by Green flux on the shell: pair U with partial_b U and pair partial_b U with itself, using conjugation. The two wall signs are opposite, U vanishes there, and Im of the second pairing at each entity wall is b^t L b as in 8df1f2571781004d. Likewise Green pairing with plane waves gives the same B_j on both.

At the seed the B_j are independent nonzero multiples of the spherical harmonics A,B since j_2(R) is nonzero (plane wave harmonic integration, or differentiate the sphere average sinc twice). Thus t stays bounded below. With epsilon>0 small the covariance matrix has first derivative diag(alpha,alpha,p0-2 alpha), positive definite; the term P P^t is second order. Meanwhile all transverse Gram determinants in (3) have a uniform positive lower bound by continuity and compactness, whereas L tends to zero. For the strong-scattering sign, at the seed y_2=-i h_2+i j_2, so F=i j_2(A,B), S=-i h_2(A,B) in Q. This is the actual splitting by Green representation: extend the regular part to the ball and the negative outgoing part outside the ball, with continuous value and interior-minus-exterior derivative equal to q. Hence S^* S>=F^* F, N>0 and |Q|/2>4pi^4/15 for large R. Strictness persists by continuity. For example F throughout the shell is the interior single-layer of the outer wall, by the two-wall Green formula, and layer traces and one-sided fields depend continuously under smooth deformations. Alternatively both single layers converge uniformly on bounded compact sets as surfaces and densities converge smoothly, using the uniform O(delta) integral bound of the inverse-distance kernel in a ball of radius delta near these surfaces.

Finally fix such a small positive epsilon. The double cluster is now isolated and the same three outer controls still give invertible differential of its compression by continuity from the seed (at the symmetric base the prior two-block is precisely that cluster; an orthogonal frame change at a scalar matrix acts by congruence on the differential). Thus arbitrary sufficiently small additional analytic changes of the inner wall can be compensated by those controls while keeping the exact double cluster and all strict inequalities. To kill every common symmetry choose the inner support function R+eta[f2(theta)+f3(theta)] for tiny nonzero eta, f2 a traceless quadratic with distinct eigenvalues, f3 the sum of the three cubics theta_j^3-3 theta_j/5 in its principal coordinates. This defines an analytic strictly convex body by positive spherical Hessian plus support times metric. A Euclidean symmetry must preserve each harmonic degree >=2 since translation only affects degree one. Degree two leaves only coordinate sign changes and degree three kills all of them. Hence only the identity remains. Both walls stay strictly convex and the outer was nonround (H0 has nonzero B moment and higher harmonics), which can be maintained by choosing eta sufficiently small. This finishes the example.
