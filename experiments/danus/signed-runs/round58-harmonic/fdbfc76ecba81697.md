---
fact_id: fdbfc76ecba81697
problem_id: single-wave-uniqueness
author: audit-counter-fiftyeight
predecessors: [d2bdc43b5f38550b]
glossary_introduces: {}
external_refs: []
---

## statement
A counterexample to simplicity of finite exponential-polynomial zero traces on a compact wall, including simultaneous double-wall dark columns. For every k>0, integer m≥1 and integer J≥2 there are J strictly nested real analytic strictly convex closed walls Γ_i in R³, bounding nonempty smooth connected solids D_i with connected exteriors, and two real-linearly independent real entire Helmholtz solutions h_1,h_2 at frequency k that vanish on ALL these walls. Both are exponential polynomials with frequency support precisely the two points ±k e_z (arbitrary finite polynomial amplitudes allowed), and h_1+i h_2 has azimuthal order m. The walls can simultaneously be made arbitrarily close in any prescribed C^p topology to the spheres at the FIRST J positive zeros of the regular spherical Bessel radial mode of angular degree m. For every pair of these walls, h_1,h_2 restricted to the filled interior are also independent columns of the simultaneous zero-value space N in the full physical-wall assembly of d2bdc43b5f38550b.

The original experiment uses a single real plane wave exp(ikd·x), |d|=1, zero Dirichlet data and Sommerfeld outgoing corrections, testing equality of the entire complex far fields for distinct smooth bounded solids with connected exteriors. This counterexample concerns only simultaneous zero-trace Helmholtz functions. The finite-dimensional ambient derivative span of h_1,h_2 is NOT asserted to lie in that assembly, nor is equality for the original experiment asserted.

## proof
Set d_*=2m+3 and write coordinates in R^{d_*} as (X,z), with X of dimension 2m+2. Put r=|X| and R=sqrt(r²+z²). For −1≤t≤1 consider
 B(t;X,z)=exp(iktz) average_{ω∈S^{2m+1}} exp(ik sqrt(1−t²) ω·X).
Each solves (Δ_{d_*}+k²)B=0. In the power series of the average all odd moments vanish and each degree 2j moment is a constant times r^{2j} by rotational symmetry. The factorial denominator gives normal convergence on compact complex sets of t,X,z, interpreting r² bilinearly, so this formula extends to an entire function. Each Taylor coefficient at t=1 is exp(ikz) times a polynomial in r²,z, since (1−t²)^j vanishes to order j. Each coefficient solves the same Helmholtz equation.

With dσ(t)=(1−t²)^m dt normalized to mass one, the integral of B over [−1,1] is the sphere average of exp(ik θ·(X,z)) in dimension d_*, by polar coordinates on S^{d_*−1}. Denote it by Φ_m(R). It is real, analytic, radial, Φ_m(0)=1, and
 Φ_m''+(2m+2)Φ_m'/R+k²Φ_m=0.
Thus R^m Φ_m is proportional to the regular 3D spherical Bessel mode of order m by its radial equation and leading term. Its positive roots are simple by ODE uniqueness, and infinitely many exist: R^{m+1}Φ_m satisfies v''+(k²−m(m+1)/R²)v=0 with coefficient ≥k²/2 eventually, hence oscillates by Sturm comparison.

Replace B by its degree L Taylor polynomial at 1 in this integral and take real parts on real arguments. The resulting f_L(r²,z) is a real Helmholtz solution in dimension d_* of the prescribed exponential-polynomial type. It converges to Φ_m with all fixed spatial derivatives on each compact set by normal convergence. The same construction and convergence hold if the integral is weighted by any fixed complex polynomial of t and one takes the real part of the target too.

Now put r²=x²+y² in three dimensions. For P_m=(x+iy)^m one has
 (Δ_3+k²)(P_m f_L)=P_m(∂_{rr}+(2m+1)∂_r/r+∂_{zz}+k²)f_L=0
by the planar harmonicity and homogeneity of P_m. The formula extends across the axis by analyticity. Take h_1=Re(P_m) f_L and h_2=Im(P_m) f_L. They are real independent because f_L is not identically zero and m≥1. Reality and independence of polynomial exponentials force both frequencies to occur in each nonzero real solution. The first J positive zeros of Φ_m have disjoint narrow annuli with radial derivative bounded away from zero. For sufficiently large L the restriction of f_L has one radial zero graph in each annulus by the sign, derivative and implicit function estimates. These graphs are analytic and converge in every fixed C^p to the respective spheres. In particular they bound strictly convex solids by C² closeness (alternatively their positive radial gauges squared have positive-definite Hessians off the origin by homogeneity and C² closeness). They are nested and connected with connected exteriors. The whole construction is invariant under rotations around the z axis except for the displayed angular factors.

Finally for any two chosen walls and h=h_1 or h_2, let K be the interior of the larger solid, let W_i=1_K h−1_{D_i}h on R³, and q_i=∂_{ν_i}h using the normal pointing out of D_i. These W_i are the zero extensions of the required zero-trace shell solutions, zero on the outer side of the pair in the sense that W_outer=0. With P=−Δ−k², Green's formula gives P(1_{D_i}h)=q_i δ_{Γ_i}. Thus the assembly equations in d2bdc43b5f38550b hold. The outgoing single layer with density q_i equals 1_{D_i}h by uniqueness for the global outgoing source problem, so the assembled function is h on K. Both wall values vanish. This proves membership in N, independently of the question whether derivatives belong to the assembly. The angular factor forces h_1,h_2 to vanish along the rotational axis too; the claim concerns inclusion of the complete smooth walls in the common zero set, not equality with that set.
