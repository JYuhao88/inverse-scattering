---
fact_id: 3d53f5d8fd86abcb
problem_id: single-wave-uniqueness
author: nested-audit-49-rigid-stress
predecessors: [61a3dbb0edd2975b, e280888e00bc0b10, 0f22026231117439, baa3956727f7d143]
glossary_introduces: {}
external_refs: []
---

## statement
Weighted control of the true comparison pressure in a thin double-zero gap without curvature control of the comparison wall. Use the fixed-reference boundary propagation input of e280888e00bc0b10. In R³ let D be a fixed bounded smooth convex body with strictly positive principal curvatures, and let O be smooth convex solids in a fixed ball. Consider a sequence of matches with D different from O, k->infinity, unit real d tending to d0: same complete complex scattered far field for p=exp(ik d.x), zero total Dirichlet traces, outgoing Sommerfeld corrections. In orthonormal coordinates (u,z) with origin the D support of -d and z direction -d, write z=g(u) for the D top on a sufficiently small fixed disk. Assume O has top z=h(u) on this disk with h->g in C¹ (difference tends to zero) and no other regularity bounds besides individual smoothness. Let H=g-h, rho=|u|, m=(-Dg,1)/(1+|Dg|²)^(1/2), c=m_z. Write Q=q_O/(-2ik), q_O the exterior total normal derivative with normal pointing out of the solid O. Let phi(u) in [0,1] be a fixed radial smooth nonincreasing cutoff, one on a smaller central disk, supported in the given disk, such that phi^a is smooth for every a>0 (e.g. a flat exponential cutoff). Put
    A = integral rho phi^(1.01) H du .
Then H >= (log k/k)^(2/3) for all sufficiently large indices, A tends to zero and is at least a fixed positive multiple of that same bound, and
 sup phi^.42 H <= C A^.4,     sup phi^.23 |DH| <= C A^.2,
 integral_{O top} phi^.8 |Q-c p|² dS <= C A^.4.
The incident plane in the moving frame is evaluated with its original phase constant. Uniform constants may use D, the containing ball, disk and cutoff. No lower thickness bound for O or local curvature bound on h is assumed.

## proof
On the fixed illuminated top patch the actual comparison field U=U_O equals U_D above D by Rellich and exterior continuation, and on the top of D from both sides by smoothness in the comparison exterior once there is a gap. Indeed H >= (log k/k)^(2/3) by part (i) of 0f22026231117439: with normal m at the D top, its support exceeds that of O by at least this amount, whereas (u,h(u)) has m-height lower than the D support by c H. Thus A has the claimed bounds. The fixed-reference reflected expansion in step 1 of e280888e00bc0b10 as used in baa3956727f7d143 gives
 q_D/(-2ik)=c p+O(1/k)
uniformly on this smaller central patch: differentiate the incident minus the reflected wave on the boundary, the leading reflected amplitude is one, its phase gradient has normal component opposite to the incident, and lower amplitudes and derivatives contribute O(1) before division. Only fixed D uses that propagation input. By 61a3dbb0edd2975b, ||U||_2+||grad U/k||_2<=C in bounded exterior regions, hence also in the open gap h<z<g. We also have ||Q||_2<=C locally on a buffered O patch. For this last fact integrate the divergence-free tensor
 S_ij=2 Re(partial_i U conjugate(partial_j U))-delta_ij (|grad U|²-k²|U|²)
against a fixed nonnegative smooth cutoff times the vertical unit vector in the epigraph over h, the cutoff equal to one on the requested patch. The wall flux is minus the cutoff times the positive vertical normal component times |q_O|², with the volume terms bounded by C k². No lower sheet enters.

For the geometric bounds H is semiconvex: D²H>=-C I because h is concave and g fixed up to the compact family of frames. At any point with phi>0 take a disk about that point of radius delta sqrt(H) phi^.01, delta a small fixed positive constant. Throughout it phi is at least a fixed multiple of the central phi by the Lipschitz bound for phi^.01. It stays inside the buffered graph. On the half-disk with displacement having nonnegative product with DH at the center, H is at least half its central value by semiconvexity. Integral of rho on any such half-disk of radius t is >=c' t³, by area outside a sufficiently small disk about the origin. Thus A>=c' H^(5/2) phi^1.04 pointwise at the center, proving the first supremum bound (1.04/2.5=.416). For the gradient take a forward step in direction DH of length delta |DH| phi^.01, using the uniform gradient bound and reducing delta. Again phi stays comparable from below. At its endpoint H is at least c' |DH|² phi^.01, by the same semiconvexity. The first bound yields the second (use (.42+.01)/2<.23). In particular phi^.46 |DH|²<=C A^.4.

We next derive two weighted identities by integrating S in the gap, using smooth vector fields V supported horizontally in this patch with uniform first and second derivatives. Its upper flux is V.m |q_D|² and its lower flux is -V.nu_O |q_O|², as U vanishes on both. The scalar term involving div V in the volume integral is O(k): integrate (|grad U|²-k²|U|²) div V by parts using Helmholtz and the zero wall values, then use the volume bounds. Thus after division by k² the stress pairing equals
   2 Re integral sum_{ij}(partial_i U/k) conjugate(partial_j U/k) partial_i V_j  + O(k^-1).
All integrals are local, with no lateral term. First use V=phi^.7 (z-g)m, where m is extended vertically. The leading quadratic term is
   2 integral phi^.7 |m.grad U/k|² /c
since grad(z-g)=m/c. All remaining matrix coefficients are bounded by C H phi^.6<=C A^.4, using bounded derivatives of positive powers of phi. The upper flux vanishes, and the lower flux divided by k² is bounded by C A^.4 by the pressure estimate. Hence
       integral_gap phi^.7 |m.grad U/k|² <= C A^.4,
where 1/k<=C A^.4.

Use next V=phi^.8 m. On vectors tangent to the D graph, the derivative of m extended vertically has strictly positive quadratic form with a uniform lower bound from D. The tangent-tangent contribution is thus at least a fixed positive multiple of phi^.8 times the squared tangential part of grad U/k. Mixed coefficients cost at most C phi^.75 since D(phi^.05) is bounded, and the normal-normal coefficient has the same bound. By Young's inequality the full quadratic expression is bounded below by -C phi^.7 |m.grad U/k|² (2*.75-.8=.7). The two fluxes then imply
  integral_O phi^.8 m.nu_O |Q|² dS <= integral_D phi^.8 c² dS + C A^.4 .
Because 1-m.nu_O <= C|DH|², the dot product on the left can be removed at cost O(A^.4). Also
   integral_O phi^.8 c² dS = integral_D phi^.8 c² dS + O(A^.4).
Indeed Taylor expand sqrt(1+|Dh|²) about Dg. Integrate the coefficient of DH by parts for an O(integral phi^.7 H) bound and use the gradient supremum estimate for the quadratic remainder.

To identify the cross term use the test F=phi^.8 c conjugate(p) cut off at a fixed height well above the patch, in the epigraph over h. The cross derivatives with the incident vanish because phi and c are constant vertically. In the longitudinal cutoff band the pairing of w=U-p against the Helmholtz residual is rapidly small. For detail choose a smooth cutoff of w which is zero within a fixed small distance of O, one outside twice that distance, with uniformly bounded derivatives by convolution. It gives an outgoing volume potential of polynomial L¹ source mass by the volume estimates of 61a3dbb0edd2975b. In the high cutoff band all sources lie below by a uniform margin, so the vertical derivative of the total phase -d.x+|x-source| is at least one; integrate by parts vertically arbitrarily often. All other residual terms cost O(1) paired with w by the volume bounds. Bilinear Green identity on the epigraph gives
   integral_O F q_O = integral_O (F partial_nu p - p partial_nu F) + O(1)
where the right side is the incident volume pairing reduced to the wall. Dividing by -2ik gives
   integral_O phi^.8 c Q conjugate(p) dS
       = integral_O phi^.8 c (-d.nu_O) dS+O(k^-1)
       = integral phi^.8 c du + O(k^-1)
       = integral_D phi^.8 c² dS + O(k^-1).
Combining these three estimates and expanding the nonnegative square proves the result. No derivatives of the oscillating comparison normals were taken.
