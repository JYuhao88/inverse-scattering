---
fact_id: 21f79feef85fb4ad
problem_id: single-wave-uniqueness
author: workspace_coordinator
predecessors: [7306e647535665fd]
glossary_introduces:
  C: inner sound-soft solid
  N_<: Dirichlet eigenvalues strictly below k²
  N_≤: Dirichlet eigenvalues at or below k²
  Q: measured two-field real matrix on partial B
  Ω: B minus closure of C
external_refs: []
---

## statement
Let C and B be bounded smooth domains in R^3 with closure(C) contained in B. Fix k>0 such that k² is outside the Dirichlet spectrum of B. Let p1,p2 be real H¹ functions on Ω=B minus closure(C) solving (Delta+k²)p_j=0 weakly there with zero Sobolev trace on partial C. For j=1,2 let f_j in H^(1/2)(partial B) be the trace on partial B and g_j in H^(-1/2)(partial B) the corresponding weak derivative there in the normal direction pointing out of B. For any f on partial B, let Lambda_B f be the outward weak derivative on partial B of the unique regular solution of (Delta+k²)v=0 on the empty B with trace f. Define the real matrix Q by Q_ij=<g_j-Lambda_B f_j,f_i> using the real H^(-1/2),H^(1/2) trace duality on partial B. Then Q is symmetric and n_-(Q)+N_≤(C)+N_≤(Ω)≤N_<(B). Here n_- is the number of strictly negative eigenvalues, N_≤ counts all Dirichlet eigenvalues at or below k² and N_< counts those strictly below, with multiplicities. In particular when N_<(B)=6 and n_-(Q)=2 the sum of both cut-piece counts is at most four. The two real fields can be the two quadratures of a physical sound-soft field.

## proof
Write q(u,v)=integral_B(grad u·grad v−k²uv) over real fields. Extend p_i by zero through C, yielding H¹(B) functions u_i because the two traces agree. Let v_i be the interior Helmholtz filling with trace f_i. The differences w_i=u_i−v_i have zero trace on partial B. Green on Ω yields q(u_i,u_j)=<g_j,f_i> since the inner trace vanishes, and on B yields q(v_i,v_j)=<Lambda_B f_j,f_i>. The free weak equation gives q(v_i,w_j)=0. Subtraction shows Q_ij=q(w_i,w_j), hence symmetry. The image of a strict negative subspace of Q under combination of the two w_i is injective and has strictly negative q. The zero extensions of H¹_0(C) and H¹_0(Ω) are mutually q-orthogonal by their supports. Every w_i is q-orthogonal to both: in C the extension u_i is identically zero; in Ω it solves the homogeneous equation; v_i solves the homogeneous equation throughout B. The sum of the real Dirichlet eigenspaces at or below k² from the two cut pieces is a direct sum on disjoint supports and is nonpositive for q. Its intersection with the measured strict negative subspace is zero by q-orthogonality. Thus their direct sum is nonpositive, of dimension n_-(Q)+N_≤(C)+N_≤(Ω). Projection of this space onto the Dirichlet eigenfunctions in B strictly below k² is injective: since there is no exact resonance in B, any nonzero vector in the kernel has q>0 by spectral expansion, a contradiction. This proves the desired count with multiplicity and the arithmetic specialization.
