---
fact_id: 8baf0ceada62b7a8
problem_id: single-wave-uniqueness
author: audit-counter-fiftythree
predecessors: []
glossary_introduces: {}
external_refs: []
---

## statement
Passive synthesis by a remote angular cap at fixed wavelength. Work in R^3 at k=1, with prescribed unit real d and incident p(x)=exp(i d.x). Fix any open spherical cap V and a smooth spherical complex density g compactly supported in V. The construction is uniform for a continuously parametrized compact family of these densities with common compact support, bounded in C^1. An optional fixed background E is a smooth bounded sound-soft body with connected exterior, or empty. Write U^E_v for the total field with incident exp(i v.x), zero Dirichlet wall and outgoing Sommerfeld correction, taking the entire incident itself for empty E.

Choose a closed smooth rectangular coordinate patch P compactly contained in V, containing the supports in its interior (one may work with densities supported in any such prescribed patch). Divide its coordinate square into ceil(R²) by ceil(R²) equal squares. Let u_j be their mapped centers, w_j their actual sphere areas and
  b_j=R w_j [C+2 Re(exp(-iR(1+d.u_j)) g(u_j))]
for a fixed C greater than 2 sup|g|. To E add the disjoint closed balls of radii b_j at R u_j as separate sound-soft components. For sufficiently large R these are disjoint and b_j comparable to R^{-3}. The exact total field of this configuration for just p converges on bounded parts of the closed E exterior, in every fixed C^m order up to the original smooth wall, to
                 U^E_d(x) - integral_P U^E_{-u}(x) g(u) dS_u .
This remains valid uniformly when E varies in a small smooth finite-parameter deformation of a fixed E, with the obvious pullbacks on fixed compact neighborhoods. The construction is compatible with two nested configurations: use the same centers and take the larger offset C for the outer array sufficiently large to make its radii strictly larger than all inner radii at corresponding centers, with uniform gaps >=c R^{-3}, while specifying both densities independently. These are disconnected auxiliary geometries, not a matched pair.

## proof
1. Let G_E(x,y) be the outgoing Dirichlet Green function for -Delta-1 in the background exterior with free part exp(i|x-y|)/(4pi|x-y|). For both arguments far out at radii R+O(1), the smooth correction to the free part has absolute value O(R^{-2}) including fixed first derivatives. With x on a fixed bounded part of the exterior including the wall and y=R u+O(R^{-3}),
            4pi R exp(-iR) G_E(x,y)=U^E_{-u}(x)+O(1/R)
in any fixed C^m there. Indeed the free source on a fixed compact set has exactly this expansion with the corresponding incident wave. Its correction solves the outgoing exterior problem with negative free Dirichlet data, and preserves the expansion by continuity. For two far arguments, smallness of those data gives one inverse radius, and outgoing representation on a fixed enclosing sphere gives the second.

For detail on continuity, the exterior Dirichlet solution operator for smooth compact walls is bounded from H^{1/2} boundary data to local H¹, and locally in higher orders with the corresponding data, by the standard exterior Dirichlet problem. One can see the uniformity here on a fixed enclosing ball with exact outgoing spherical Dirichlet-to-Neumann condition. The degree l multiplier h_l^{(1)'}(r)/h_l^{(1)}(r) has nonpositive real part and magnitude O_r(l+1): the squared modulus of z h_l^{(1)}(z) is a polynomial in z^{-2} of degree l with constant term 1 and positive coefficients. Indeed its successive coefficients have ratio (2j+1)(l(l+1)-j(j+1))/(2j+2) by substituting in F'''+4(1-l(l+1)/z²)F'+4l(l+1)F/z³=0, using the finite outgoing polynomial and Wronskian also for the imaginary part. The variational form on functions of zero solid trace is coercive after adding twice the mass. Compact embedding, outgoing uniqueness and a data lift give bounded inverse. Smooth pullbacks close to the identity preserve that inverse bound, and ordinary local interior and zero-trace boundary estimates with smooth lifts give the higher orders. This also gives smooth dependence on u through the incident data. Empty background needs no correction.

2. A small-norm interaction estimate. On L²(P) the operator with kernel K_R(u,v)=exp(iR|u-v|)/|u-v| has norm tending to zero. Cutting off |u-v|<epsilon costs O(epsilon) by Schur (a smooth cutoff may be used). At fixed epsilon the kernel of the truncated operator times its adjoint tends to zero for each distinct u,u'. It is an integral in v with phase |u-v|-|u'-v|, real analytic off u,u' and nonconstant on the connected punctured sphere, as seen by limits near these two points. Its tangential gradient is therefore nonzero almost everywhere. Removing a set of arbitrarily small area including the patch edges and the critical set, then integrating by parts with smooth cutoffs proves decay. The truncated product kernels are uniformly bounded at fixed epsilon, so dominated convergence in Hilbert-Schmidt norm suffices, and then let epsilon decrease.

The discrete matrix K_R(u_i,u_j) w_j with diagonal removed has norm o(1) on sequences with squared norm sum w_i |f_i|². Identify with piecewise constant functions. The step kernel replacing u,v by cell centers, zero for the same cell, has the same norm conclusion. Indeed the angular mesh h is comparable to R^{-2}, chord distances of distinct centers are >= c h, and for each center the number in a radius rho>=h is <=C(rho/h)^2 by packing. The near-diagonal row and column integrals thus cost O(epsilon+h) by geometric annuli. Separated from the diagonal the replacement error is O_epsilon((1+R)h) uniformly, using the smooth cutoff there. This justifies the norm estimate even for arbitrarily oscillating bounded multiplication weights applied to the input.

3. Solve the actual multiple scattering equations. Use layer corrections to subtract from U^E_d of the form
      sum_j b_j integral_{S²} 4pi G_E(x,R u_j+b_j z) sigma_j(z) dmu(z),
with dmu probability area. They vanish on E and are outgoing. On each sphere equate their sum to U^E_d. Use the Hilbert norm sum_i w_i ||sigma_i||²_{L²(dmu)} for the squared input norm. Precondition each row by the inverse of the static unit-sphere kernel 1/|z-z'| with measure dmu, bounded H¹->L² because its harmonic eigenvalues are 1/(2l+1). It fixes constants. The free self block after this operation is identity plus O(b_i), since the kernel difference (exp(i b_i |z-z'|)-1)/|z-z'| is O(b_i) with bounded first output derivative O(b_i²). All smooth background corrections together have norm O(1/R) by step 1, b_j<=C R w_j and Schur.

Write D_ij=R|u_i-u_j|. For i different from j the leading free block before or after preconditioning is
       b_j exp(iD_ij)/D_ij times spherical averaging onto constants.
This has operator norm o(1) as an entire off-diagonal matrix by step 2 because b_j/(R w_j) is uniformly bounded. Replacing the actual kernel by these constants costs at most
       C b_j (b_i+b_j)(1+1/D_ij)/D_ij
per block, also for one output derivative before preconditioning, by differentiating the radial kernel at distances comparable to D_ij. Since D_ij>=c/R this is O(R^{-2}) times w_j/|u_i-u_j|; the latter absolute matrix is uniformly bounded by packing and Schur. The preconditioned right sides are exp(iR d.u_i)+O(R^{-1}) in L²(dmu), by the incident formula and far decay of the fixed background correction. Hence the full system is identity plus o(1) in operator norm, invertible, and
     sum_i w_i ||sigma_i-exp(iR d.u_i)||² -> 0.
Single-layer continuity and exterior uniqueness verify the physical field. No first-order single-scattering approximation is assumed.

4. At the target compact set the subtracted field consequently equals, up to o(1) in C^m,
  sum_i w_i U^E_{-u_i}(x) [ C exp(iR(1+d.u_i)) + g(u_i) + exp(2iR(1+d.u_i)) conjugate(g(u_i)) ].
The errors are uniform by step 1, the weighted Cauchy-Schwarz inequality and bounded total area. The quadrature costs O((R+1)h) by smooth angular dependence. The oscillatory integral terms vanish by the same elementary nonstationary argument as in step 2, as the phase has only the poles as critical points. Uniformity including parameters and target derivatives follows from uniform C¹ bounds of the factored amplitudes in u, locally up to the fixed smooth wall. The remaining term is as claimed. Finally adding a larger constant to the outer weight changes only the vanishing oscillatory part and enforces the claimed strict nesting.
