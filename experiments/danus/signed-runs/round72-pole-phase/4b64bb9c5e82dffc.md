---
fact_id: 4b64bb9c5e82dffc
problem_id: single-wave-uniqueness
author: audit-cauchy
predecessors: [79a77688b4eaa3ed, 062e9614aad7d851, 9b94add94ea1cd6c, e2a17f5d80e69bb7]
glossary_introduces: {}
external_refs: []
---

## statement
Forward/backward phase and a lower obstruction to excessively narrow poles at a critical match. Let D,I_n,J_n in R^3 be nonempty smooth bounded connected domains with connected exteriors, closures in B_L and cl J_n inside I_n. Suppose mu_{I_n}->mu_D weakly on cl B_L, where mu_X=(-Delta+1)V_X/(4 pi), V_X=1 on cl X, (-Delta+1)V_X=0 outside with decay. Write lambda=lambda_2(D)=lambda_3(D)<lambda_4(D) with Dirichlet eigenvalues from 1. At one incident exp(ik_n d_n.x), k_n>0, real unit d_n, limsup k_n²<=lambda, assume equal full complex scattered far fields A_n of I_n,J_n, with outgoing exp(ik_n r)/r normalization and zero Dirichlet totals U. Put Q_n=I_n minus cl J_n and M_n=inf_{|b|=1}||Re(b U_{J_n})||_{L²(Q_n)}->infinity. Choose a real orthonormal physical phase frame f_i, i=1,2, there, extended by zero. Put gamma_i=integral_{Q_n} f_i U_{J_n}.

In the fixed small positive-energy neighborhood of 79a77688b4eaa3ed take any actual outgoing pole tau of the J_n exterior problem, any corresponding resonant eigenstate u on B_R (fixed R>L) normalized so its L² projection on the complex frame span has coefficient vector a of complex norm one, and set
 chi=k_n²-Re tau, eta=-Im tau, P=(|gamma^t a|²+|conjugate(gamma)^t a|²)^{1/2}.
Let B be the far amplitude of the free OUTGOING solution outside B_R at the REAL k_n with the same sphere trace as u. Then uniformly for all these choices, P>=sqrt(2) M_n, chi P²->0, and
  4 pi B(-d_n) = (tau-k_n²) gamma^t a + O(chi^{3/2}),
  4 pi B(d_n) - 2 i k_n integral_{S²} B conjugate(A_n)
                     = (tau-k_n²) conjugate(gamma)^t a + O(chi^{3/2}).
Further, with L0(t)=1+log(2+t)/log(2+log(2+t)), there is c>0 such that
  eta=(1+o(1)) k_n ||B||_{L²(S²)}² >= c chi² P² / L0(1/(sqrt(chi) P))².
In particular a pole with eta=o(chi² M_n²/L0(1/(sqrt(chi) M_n))²) cannot supply even one of the required resonant eigenstates. At an order-two pole this claim applies to eigenstates, not arbitrary generalized vectors.

## proof
Suppress n. From 062e9614aad7d851 and 79a77688b4eaa3ed, with tau0=k² the experimental energy, u=f_a+y, f_a=sum a_i f_i, y orthogonal to the two-frame, and
 chi>0, 0<eta=o(chi), ||y||_{H^1(B_R)}=O(sqrt(chi)), ||Tr_R y||_2=o(sqrt(chi)).
The sphere trace of f_a is zero. The shell columns have Dirichlet value zero at both walls and actual U_J=sum gamma_i f_i in Q. The latter is an identity of smooth solutions up to the walls, so with nu pointing out of I and r_i=partial_nu f_i on Gamma=boundary I,
                 q_I=sum gamma_i r_i
by equality of the exterior totals and smooth continuation of U_J across Gamma. For any unit b, the coordinate vector of Re(b U_J) is Re(b gamma). Thus the real two-by-two matrix with columns Re gamma, Im gamma has smallest singular value M. The same lower bound holds for its transpose on complex vectors, giving P²>=2M².

Test the resonant equation against the real f_i. Integration by parts on the shell on the test side gives
        integral_Gamma y r_i=(tau-tau0) a_i.
Indeed y has zero trace on J and is orthogonal to the frame, and the shell traces of f_a are zero. Hence the two bilinear integrals of y against q_I and conjugate(q_I) are EXACTLY (tau-tau0) times gamma^t a and conjugate(gamma)^t a, respectively. By Step 1 of the proof of 79a77688b4eaa3ed every bounded sequence in the ball H^1 vanishing on J_n has all its weak limits zero in trace on boundary D. Apply this to y/sqrt(chi). The distributions q_I dS=(Delta+tau0)U_I converge strongly in the dual of H^1(B_R) along subsequences of convergent experiments, using zero extension, a fixed cutoff and 9b94add94ea1cd6c. Their limits are supported as smooth densities on boundary D. The same holds upon conjugation. Both bilinear pairings are therefore o(sqrt(chi)), uniformly by subsequences. Since |tau-tau0|>=chi, this proves sqrt(chi) P->0 without a conditioning assumption.

For phi=U_I or its complex conjugate, Green's formula on B_R outside I, where u=y solves (-Delta-tau)y=0, gives
 integral_Gamma y partial_nu phi
  = integral_{partial B_R} (y partial_r phi-phi partial_r y)
       - (tau-tau0) integral_{B_R outside I} y phi .
The last term is O(chi^{3/2}) by 9b94add94ea1cd6c. In the sphere term replace partial_r y=T(tau)h by T(tau0)h for h=Tr_R y, T the exact outgoing sphere map. This costs O(chi^{3/2}) since T is analytic between the trace spaces by 062e9614aad7d851, h=O(sqrt(chi)) in H^{1/2}, and phi is uniformly bounded in H^1 there. This replaces y at the sphere by the real-frequency outgoing solution defining B. With the convention of the claim, its bilinear spherical flux integral (y partial_r p-p partial_r y) against exp(ik d.x) is 4 pi B(-d) by the exterior Green representation. Against the opposite plane it is 4 pi B(d). Two outgoing corrections give zero by the radiation condition, whereas the conjugate correction is incoming and gives -2ik integral B conjugate(A_n), by moving the sphere to infinity. This proves both phase identities.

Since the combined leading terms have Euclidean size at least chi P, and ||A_n||_2 stays bounded by physical-center stability 9b94add94ea1cd6c, the identities imply
   chi P <= C (|B(d)|+|B(-d)|+||B||_2).
The following pointwise control is included to avoid using point evaluation on unrestricted L². In orthonormal spherical harmonics, the coefficient relating B to h divides by k i^{l+1} h_l^{(1)}(kR), by the outgoing radial formula. Its modulus is bounded by C (C/l)^l at large l by the finite Hankel expansion in e2a17f5d80e69bb7, uniformly in the present compact positive frequency range. The addition formula and Cauchy-Schwarz thus give for large integers N
 ||B||_infinity <= C (N+1) ||B||_2 + C sqrt(chi) (C'/N)^N.
Indeed the low-order point norm is (N+1)/sqrt(4 pi) and the high-order sum of squared multipliers with factors (2l+1)/(4 pi) has the stated square-root bound after enlarging C'. Put t=1/(sqrt(chi) P)->infinity, N=ceil(4 L0(t)). Then (C'/N)^N=o(1/t), so the error is o(chi P) and
                 ||B||_2 >= c1 chi P/L0(t).

Finally take the imaginary part of the homogeneous form on u. With tau'=Re tau and k'=sqrt(tau') we get
 eta ||u||²_{L²(B_R)}=Im <T(tau)h,h>= k' ||B'||²_2 + O(eta chi),
where B' uses the SAME h but k', using analytic continuity of T and outgoing flux for real frequency. Also ||u||²=1+O(chi). The map from fixed sphere trace to real-frequency outgoing far field varies Lipschitzly from H^{1/2} to L² here (use the above harmonic multipliers, locally analytic and uniformly bounded on a complex neighborhood by that same finite Hankel expansion). Thus ||B'-B||_2<=C chi^{3/2}, which is o(||B||_2) by the lower bound, since P>=1 eventually and L0(t)<=L0(1/sqrt(chi)). This proves the width law. The weaker test follows from monotonicity of L0 and P>=sqrt(2) M_n. The proof uses the actual eigenstate at each pole without projecting onto individual Laurent residues.
