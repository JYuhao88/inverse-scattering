---
fact_id: 0daf5bda1d7f272f
problem_id: single-wave-uniqueness
author: audit-actual-twentyfour
predecessors: [41762b49a7456d40, 95171e06217dca2b, 812d0797798a29ae]
glossary_introduces: {}
external_refs: []
---

## statement
A two-contact derivative obstruction on one ordinary null leaf, for the actual nonlinear common zero graphs. No analytic parameter or local geometry is assumed on the physical wall.

Fix k>0, one real unit d, a nonempty bounded connected C∞ open sound-soft obstacle I in R³ with connected exterior, and its actual Dirichlet total U for exp(ikd·x) plus Sommerfeld outgoing correction. Let F,G lift U and its conjugate starting from positive exterior roots. For Z=X+iV its characteristic circle has center X, radius |V|, normal V (singleton when real); safety means it misses cl I and the bilinear squares (Z−z)² have continuous square roots on cl I recorded by one interior anchor. Keep the lift along paths and in closures.

At a real wall point y with outward normal ν and a real unit tangent t put L=ν+i t. An ordinary contact on this leaf is Z=y+cL, c≠0, where the circle meets cl I only at y and the exterior-positive signed distance along the unit-speed circle has strictly positive second derivative. Use the smooth limiting jets on a chosen local safety side. Suppose two such contacts c₁,c₂ are joined along a compact path of ordinary contacts on this leaf with the indicated lift continued throughout. At each end assume F=G=0, F_c=∂_L F≠0 and G vanishes on the local regular F-zero graph throughout its safety side. Assume
             r₁=G_c/F_c at c₁,   r₂=G_c/F_c at c₂,   r₁≠r₂.
Neither graph need be given analytically across the edge. Each ratio and each graph is calculated from these very fields.

Then on a relative open boundary neighborhood of this lifted path all ambient limiting derivatives of both fields satisfy a uniform Gevrey estimate of order 40:
        |∂_Z^α F|+|∂_Z^α G| ≤ C^{|α|+1} (|α|!)^{40}.
One may shrink the neighborhood to obtain this estimate also in the adjacent local safety side. In particular any failure of this bound on every edge neighborhood of a point of the path excludes the two contacts with differing ratios. This is a finite Gevrey order, not analyticity or general single-wave uniqueness.

## proof
1. Contact coordinates. Work locally on the real three-dimensional manifold of labels x=(y,t) near the given one, in a relatively compact smooth chart. Write b=ν×t, Z=y+cL. By 41762b49a7456d40, 95171e06217dca2b and the local ordinary geometry in the proof of 812d0797798a29ae, on a tube of small c-disks about the path these are smooth boundary charts, all ordinary contacts persist, and all ambient limiting jets obey the chain rule. Indeed the inverse chart recovers the unique minimizing circle point, its wall normal and the rotating frame from the radial and imaginary directions; the signed distance at this minimum has differential Re(L·dZ). The dependence of each limiting ambient jet on c with x fixed is holomorphic by uniform convergence on small disks from the offset y+εν+cL, ε>0. Use separate labels for nonadjacent disks if needed.

For each nearby x the two zeros continue to smooth contact sections c_i(x) by the real implicit theorem, since the c derivative is nonzero. They are still common, with differing ratios r_i(x) smooth. To see this and the jet identities used below, take a smooth ambient extension with holomorphic jets and apply the implicit theorem in the c variable. In coordinates y+cL+v bar L+s b at a contact the clearance differential is 2 Re dv, so on the regular graph the safety side is open and accumulates on the whole local edge. The assumed G identity extends with all derivatives to that edge. The implicit graph at fixed x has holomorphic formal jets in v,s. These arguments use only smooth jets, not a convergent Taylor series at the edge.

2. Fields and transport. For each of the two fields J take ambient constant-vector derivatives evaluated at Z:
 P_j=∂_{bar L}^j J  (j≥0),   R_j=∂_b ∂_{bar L}^{j−1} J  (j≥1).
A prime on these quantities means c derivative, that is ∂_L on the field. The equation gives
            ∂_b² P_j=−P'_{j+1}−k²P_j,                                  (1)
where ∂_b here and below in ambient jets differentiates only the field. We also take combinations for G−r_i(x)F, holding r_i fixed for ambient derivatives.

Let W rotate t toward b at unit speed, H_b move along b parallel transporting t in the wall, κ=b·D_bν and σ=t·D_bν. Thus H_b t=−σν, H_b b=−κν, W b=−t. When evaluating jets on ANY smooth section c=c(x) in a disk use
      D=H_b+i(κ+1/c)W,       m=2c(κ+Re(1/c)),       h=2κ+1/c .
Here bar D conjugates the coefficients. The strict contact inequality is κ+Re(1/c)>0 by differentiating the circle twice. On compact charts m stays off zero. Direct differentiation gives
 D Z=η L,    bar D Z=m b+ζ L,    η=D c−icσ,  ζ=bar D c−icσ,
 D bar L=iσ bar L+h b,    bar D bar L=iσ bar L−b/bar c,
 D b=−h L/2+bar L/(2c),   bar D b=L/(2 bar c)−bar h bar L/2 .
All squares and geometric products are complex bilinear. We use ordinary absolute values in energy estimates.

For a large integer n use one of two pairs of jets:
     even: V=P_n,  S=R_n,
     odd:  V=R_n,  S=∂_b² P_{n−2}=−P'_{n−1}−k²P_{n−2}.
In either case
        m V'=−bar D S+ζ S'+E,          D V=η V'+J₀.                    (2)
Here are explicit rules to track all error terms. First apply them to each individual field. E is the sum of the derivatives of the frame slots in S by bar D, minus m k² P_{n−1} in the even case or m k² R_{n−1} in the odd case, by (1). J₀ is the sum of the derivatives of the slots in V by D. For the combinations subtract also (bar D r_i)S_F in E and (D r_i)V_F in J₀. Indeed differentiating S_G−r_i S_F produces −(bar D r_i)S_F, hence the subtraction in E when −bar D S is on the right.

Explicitly in the even case E has one same-order term −bar h V/2; the rest uses P_j,R_j for j≤n−1 and S=R_n, with at most one prime on the lower orders only and coefficients O(n). Here J₀=inσ V+n h R_n before the ratio correction. In the odd case the two b slots in E contribute R'_{n−1}/bar c−bar h V, and the bar L slots contribute (n−2)(iσ S−∂_b³P_{n−3}/bar c) with ∂_b³ P_{n−3}=−R'_{n−1}−k²R_{n−2}. Also
       J₀= P_n/(2c)−h P'_{n−1}/2+(n−1)(iσ R_n+h S)
before the ratio correction. Thus in odd E again the only same-order term is a bounded multiple of V; odd J₀ may contain P_n. This latter term is multiplied in energy by S, a lower-order jet.

3. Weighted norms. Use a finite chain of open c-disks with compact closures inside the ordinary charts, whose concentric open half-disks cover the path in order with successive overlaps there. Centers of overlap and the end sections can be taken in these half-disks uniformly after shrinking the label chart. Each disk has a weight ρ(c) between zero and one, smooth, one on its concentric half, positive inside, zero on its boundary, radial nonincreasing. Choose a smooth real cutoff 0≤χ(x)≤1 compactly supported in the label chart, one near the initial label. Let w=χρ. Integrate in x with fixed coordinate volume. Put
      e(P_j)=max(0,12j−40),     e(R_j)=max(0,12j−44).
Let A_j,B_j respectively be the suprema of the L² norms of w^{e(P_j)}P_j and w^{e(R_j)}R_j over both fields, all disks and all smooth sections x↦c(x) in the disk with first derivatives bounded by a fixed constant chosen larger than those of the two end sections. Include B_0=0. All are finite by smoothness on a compact tube. Put L_n=1+max_{j<n}(A_j+B_j).

For l=1,2 the weighted L² norm of a primed jet of order j≤n, differentiated l times in c, with exponent e+l+1, is bounded by C(n+1)^l times its original supremum. Indeed partition the labels by 2^{−k−1}<ρ(c(x))≤2^{−k}. Apply Cauchy on circles of a small constant times 2^{-k}/(n+1) using constant translations. The translated sections might not lie in the disk for other x. For this use the following extension convention: the same suprema can be taken on arbitrary open label subsets for the estimates of integrands on those subsets, with the bounds justified as follows. For a translation of a section into a disk on a subset, compose the globally translated section with smooth 1-Lipschitz retractions into that disk equal to identity on successively larger compact subdisks. Such maps are radial about the center, with output radius equal to the input up to the smaller radius and thereafter smoothly increasing with derivative between zero and one, tending to a limit strictly below the outer radius. Thus the global supremum bounds the restricted norm by exhaustion without increasing the derivative bound. The weight ρ changes by at most a relative O(1/(n+1)) on the designated stratum, costing only a constant after exponentiation. The spare power gives 2^{-k} for summation. This proves the derivative estimate; the same argument applies to linear combinations with bounded label coefficients.

4. A real energy inequality along a moving segment. In one disk move from a section c₀(x) in its half-disk to any allowed section c₁(x), using c=c₀+τ v, 0≤τ≤1, v=c₁−c₀. The weight never increases along this segment: up to leaving the half-disk it is constant and afterwards the radius can only increase. All intermediate sections are allowed. In (2) use for the moment the combination G−r_i(x)F, taking i fixed. Set e=e(V) and N(τ)=∫w^{2e}|V|² dx. Differentiation gives
 N'≤2 Re ∫ w^{2e} (v/m)(−bar D S+ζ S'+E) bar V dx.
Integrate the −bar D S term by parts in x. The vector-field divergence and first label derivatives of v/m are uniformly bounded. A weight derivative costs at most C n w^{2e−1}. The term differentiating bar V gives, besides the term with bar J₀,
        ∫ w^{2e} (v/m) bar η S overline{V'} dx .
In the energy inequality integrated from 0 to any terminal time, integrate this term once by parts in τ, writing v overline{V'}=(v/bar v)∂_τ bar V, with the multiplier defined to be zero at v=0. Its modulus is bounded and it is independent of τ. There are endpoint products of S and bar V. Derivatives on η,m are bounded, the weight costs C n w^{2e−1}, and ∂_τ S=v S'. No second label derivative of a section and no estimate of V' are needed.

Write P=A_n, R=B_n, L_*=L_n. By Cauchy-Schwarz the resulting bounds, for sufficiently large n, are
 N(τ)≤N(0)+C∫_0^τ N(l)dl +
   { C n^4 (R+L_*)(P+R+L_*)      in the even case,
     C n^4 L_*(P+R+L_*)          in the odd case. }                    (3)
To detail the bookkeeping, the bounded multiple of V in E contributes the displayed integral of N. Every remaining product is of S or S' with V, S with J₀, or a lower term from E with V. Endpoint terms use S,V. In the even case the only top factors outside N are P_n paired with R_n or with lower jets; n R_n in J₀ pairs with R_n. In the odd case even the P_n in J₀ pairs with S, and all R_n factors except the term in N pair with lower jets. Weights suffice: for even V the exponent of R_n is four less, allowing the two powers for its first c derivative and one power for a weight derivative. In odd V the exponent of P_{n−1} is eight less, so that even S' costs only three extra powers. For the pair S with P_n one has 2e(R_n)−e(P_{n−1})−e(P_n)=4, enough for the prime in S. All other pairs have at least these margins or more. Coefficients of slot corrections cost at most C n, one weight derivative at most C n, and at most two c derivatives occur in total in any pair of lower jets. The crude n^4 thus suffices.

For each i start at its end section and use this estimate along a chain of segments through fixed overlaps to every allowed final section, going in either direction through the chain. Weights are one in the c variable at the changes of disk. Gronwall and the fixed finite chain multiply constants independently of n. Define a_n,b_n to be the maxima over i of the corresponding initial L² norms (weights χ^{e(V)}) of the combinations at c_i(x), even and odd respectively. Since r₁−r₂ is bounded away from zero, at any final section the two combinations control both fields. We obtain
      P²≤C a_n²+C n^4(R+L_*)(P+R+L_*),
      R²≤C b_n²+C n^4 L_*(P+R+L_*).
Consequently
              A_n+B_n ≤ C n^{12}(a_n+b_n+L_n).                         (4)
Indeed the first gives P≤C a_n+C n^4(R+L_*). Substitute in the second, use Young's inequality on the term involving R and take square roots. The resulting bound R≤C b_n+C n^8 L_*+C a_n suffices.

5. Nonlinear implicit equation at an end section. For a fixed x,i take the pair J=F,G in the coordinates y+(c_i+u)L+v bar L+s b. Here u is on a fixed small complex disk such that each of these u-disks lies well inside the corresponding half-disk. Use formal series in v,s at zero with coefficients holomorphic in u. In the Banach space of pairs of bounded holomorphic functions on that disk the map
           (f,g)↦g(the unique root of f close to u=0)
is analytic near the initial pair at v=s=0, uniformly in x,i. Indeed f(0)=0 and |f'(0)| has a fixed positive lower bound, so on a smaller common circle f stays off zero with one root inside, also for all small perturbations. Use the contour formula ∫g f'/f divided by 2πi and Cauchy bounds on that circle. Coefficients of degree l are bounded multilinear forms of norm ≤C^l, directly by expanding the reciprocal. The linear term is Δg(0)−r_i Δf(0). The formal composition with our v,s jets is zero by Step 1 (at each finite jet order one may use Taylor truncation and ordinary implicit differentiation).

Let T_j(x) denote the supremum over that u-disk and both fields of the magnitudes of P_j or R_j as needed. The coefficient v^n for the even case and v^{n−1}s for the odd case imply the pointwise bound on the initial combination by sums over ordered j₁+...+j_l=n, j_i≥1, 2≤l≤n of
                C^l [n!/(j₁!...j_l!)] ∏ T_{j_i}(x).                   (5)
All factors are even jets except that exactly one is odd in the odd case. For the odd factor of order j the factorial correction is j/n≤1 and summing over its possible positions costs at most l, absorbed in C^l. No terms from a free root-displacement function remain.

We specify the weighted estimates of the factors in (5). For the largest-order factor use L² with its own exponent e and bound C(A_j+B_j), by the submean bound in u on a larger disk still in the half-disk, integrating also in x. The other factors use the L∞ estimate
  ‖χ^{12j−4d} T_j‖∞ ≤ C(j+1)^4 max_{p≤j+2}(1+A_p+B_p),                 (6)
where d=0 for even and 1 for odd. To check it, differentiate the weighted jet in the three real label coordinates up to twice at fixed u, then use H² embedding (the label cutoff has compact support). Each derivative may hit the evaluation point or one slot or the weight. Express every new vector in L,bar L,b. At most two derivatives add slots and at most two change slots, so the resulting order is at most j+2 with at most two L slots and at most three b slots. Apply (1) when there are two or three b slots. This gives original jets of index ≤j+2 and up to two c derivatives (a pair of b slots can be replaced by one L and one bar L, and producing that pair already required at least one of the two differentiations). All fixed charts and the end sections have bounded derivatives up to order two. Slot and weight differentiations cost at most C(j+1)^2 altogether. The c derivatives cost only a fixed constant by the larger u-disk. For j large the largest required exponent is e(P_{j+2})=12j−16, at most 12j−4d−2. The same inequality holds with the nonnegative truncation at small j≥1. The u supremum can be taken before the label estimate by applying the u submean to the differentiated terms on the larger disk and integrating in x, or by using the H² estimate for each u with the same uniform bound. This proves (6). For n large, e of the largest-order factor plus the other exponents in (6) is exactly e of the target if the largest exponent was not truncated. If all orders are small, there may be a deficit from truncating it at zero. In that case use ordinary unweighted sup norms on all factors, bounded by C^l since their derivative orders are bounded, and the finite label volume. Thus (5) controls a_n,b_n.

6. Factorial majorant. With D_j=1+A_j+B_j, choose a fixed M≥1 bounding the first four D_j. We prove for some sufficiently large K≥1
              D_j ≤ M K^{(j−3)_+}(j!)^{40},                            (7)
where x_+=max(x,0). Take n large and assume this below n. The L_n term of (4), divided by the desired bound, costs O(n^{12−40}) for K≥1. In (5) choose one largest j_*. Use (7) at j_* for that factor, and at j_i+2<n for every other factor via (6). The unweighted bounded-order case fits the same majorant with a larger fixed constant. For n sufficiently large the total power of K obeys
      (j_*−3)_+ + Σ_{i≠*}(j_i−1) ≤ n−3−(l−1)/2.
Indeed when j_*≥3 the saving is l−1, and otherwise l≥n/2. After division by the target the contribution per composition including (4) is bounded by
 C n^{12} C_*^l K^{−(l−1)/2}
       [n!/∏ j_i!]^{−39} ∏_{i≠*}(j_i+2)^{84}.                         (8)
Here C_* is independent of K,n and absorbs M. Put m=n−j_*. The multinomial is at least n and at least 2^m: add the other parts successively to the largest one and use binom(a+b,b)≥2^b whenever a≥b. Also (j+2)^{84}≤C' 2^j. For fixed m there are at most (m+1)2^m choices (choose a composition of m and insert the largest part). Choose K large enough to absorb all constant powers per factor. Splitting the exponent 39 into 19 and 20 bounds the sum of (8) by
                C n^{12−19} Σ_{m≥1}(m+1)2^{−18m}.
This is small for all large n, uniformly for larger K. Increase K for the finitely many initial indices j>3, completing induction.

7. Ambient conclusion. On smaller label charts χ=1 and on smaller c disks inside the half-disks, (6) and (7) give bounds C^{j+1}(j!)^{40} on P_j,R_j; the same proof of (6) applies to arbitrary fixed interior c with a uniform margin. Cover the path by finitely many such subdisks. A c derivative of order h costs at most C^{h+1}h! by Cauchy. Any ambient derivative of total order N expands in the L,bar L,b slots with exponentially bounded coefficient sums. Replace pairs of b slots by (1). A term then has p remaining bar L slots, h L slots, and d=0 or 1 b slots with p+h+d≤N. It is a c derivative of a jet of index p+d. Since (p+d)! h!≤N!, this proves the claimed ambient jet estimate.

For completeness these bounds imply the same in a smaller adjacent safety side. In a boundary chart take complex one-dimensional disks of a small fixed radius centered on the smooth boundary, along the real inward normal, uniformly transverse at both ends of their boundary-side arcs. Such disks follow by the smooth defining function with unit real normal derivative and vanishing imaginary normal derivative at the center; on the bounding circles the two crossings are simple for small radius. The interior arcs have clearance ≥c times distance to the nearer crossing. For any ambient holomorphic derivative of order N its bound on these arcs is C^{N+1} N! times that distance to the power −N by interior Cauchy estimates and boundedness of the fields. Multiply by the Nth power of the product of the two coordinate differences from the crossing points. This removes the loss there, and on the safety-boundary segment the preceding jet estimate applies. The maximum principle on the disk portion in safety, then division on its concentric half-disk, gives C^{N+1}(N!)^{40}. All sufficiently close interior points arise on such real inward segments by the smooth collar coordinates. This proves the stated local result.
