---
fact_id: eeb8c2e6ba88bd81
problem_id: single-wave-uniqueness
author: audit-coupling-forty-nine
predecessors: [fb27acecc1648715, 70f0a8c1c9bcfd53, aa5b8f07c45e8026]
glossary_introduces: {}
external_refs: []
---

## statement
Exact covariance-and-flux test for ALL visible ranks and ALL interior Dirichlet resonances. Let D be any nonempty bounded connected smooth domain in R^3 with connected exterior, k>0, m>0. Let z in C^m map complex linearly and injectively to smooth functions f_z on the closed solid solving (Delta+k^2) f_z=0 in D. Use P=grad/(ik), interior value trace gamma and one complex-linear map R to a finite-dimensional Hilbert space, injective on the joint span of all gamma f_z and gamma P_j f_z. Set Bz=R gamma f_z, T_j z=R gamma P_j f_z.

The entire cone of Hermitian X>=0 satisfying
 (1)     sum_j T_j X T_j^*=B X B^*,        T_j X B^*=B X T_j^* (all j)
consists of sums of rank-one squares z_a z_a^* where each f_{z_a} is a nonzero scalar multiple of exp(ik d_a.x) for a real unit d_a. One can take exactly rank X terms and distinct directions. No hypothesis of injectivity of B, bounds on the dimension of the Dirichlet kernel or its gradient relations, symmetry or wall analyticity is made. We do not assert equality of the visible rank with rank X.

Consequently for the complete two-wall assembly of aa5b8f07c45e8026, take distinct nonempty bounded smooth connected sound-soft domains in R^3 with connected exteriors, connected filled interior, no common exposed open patch, and positive assembly dimension. Use either solid D and its actual assembled interior fields. The absence of any real unit direction giving equal complete complex scattered far fields for the SAME plane wave exp(ik d.x), zero Dirichlet total traces and Sommerfeld outgoing scattered corrections, is equivalent to existence of Hermitian reading weights W,G_1,G_2,G_3 for which
 sum_j T_j^* W T_j - B^* W B + i sum_j (B^* G_j T_j - T_j^* G_j B)
is strictly positive definite. This removes spurious witnesses of the reduced finite-dimensional test. It does not assert that rank-one physical matches never exist.

## proof
1. Use the column reduction of fb27acecc1648715. The zero solution is immediate; factor any other X=CC^* with r=rank X independent columns. Right unitarily choose BC=[U,0] with ell independent columns in U. Covariance gives range containment and T_j C=[U D_j,U E_j]; flux gives D_j=D_j^* and covariance gives sum(D_j^2+E_j E_j^*)=I. By the injectivity of R on the joint traces, the corresponding interior row [V,Z] of visible and dark fields satisfies
 (2)    P_j V=V D_j+ Z E_j^* + Y_j,      P_j Z=V E_j+L_j .
Here Z, Y_j, L_j have columns in the full Dirichlet nullspace H on D. The columns of [V,Z] are independent, the trace F=gamma V has independent columns, and ell>0 by Cauchy uniqueness. Recall P_j H is orthogonal to H in L^2(D) by Green's formula since 2 partial_j h=(Delta+k^2)(x_j h) with zero traces for h and x_j h. We use P.P=1 on Helmholtz solutions including all their derivatives. Expanding sum P_j^2 V=V gives
 (3)   sum P_j Y_j = -sum ((Z E_j^*+Y_j)D_j+L_j E_j^*) .
The two sides are orthogonal so both vanish. In particular the matrix Y with rows Y_j has solenoidal columns.

The case of a ball D has already been proved for all ranks in fb27acecc1648715, by the highest spherical degree of a finite cyclic span. In the rest assume D is not a ball.

2. Suppose Y is not zero. Set W1=(intersection_j ker Y_j)^perp in the visible input space, viewing Y_j as maps into functions. For cyclic triples (a,j,l) let
 A_a = i([D_j,D_l]+E_j E_l^*-E_l E_j^*),   A(n)=sum_a n_a A_a .
These are Hermitian for real inputs. At a boundary point with normal n put q_j=gamma partial_nu Y_j/(ik) and form the three-row matrix q. Commuting P_j,P_l on V in (2) and taking traces, and tracing the divergence in (3), give
 (4)       F A_a= -i (n cross q)_a,        n^t q=0.
Here the cross product acts on each column. In particular F A(n)=0. The A_a vanish on W1-perp by independence of the trace columns and thus restrict to endomorphisms of W1. The restricted pencil is singular for every real unit n. Otherwise on a nonempty open patch F would vanish on W1, because normals attain every sphere direction by support maximization. Then (4) would give q=0 on W1 there. Local Cauchy uniqueness for zero Dirichlet solutions (extend by zero across the patch and continue) would force Y=0 on W1, a contradiction.

It follows that the determinant of the restricted pencil is identically zero as a polynomial. Linear algebra over the rational function field followed by clearing denominators and taking a nonzero homogeneous piece gives a nonzero homogeneous W1-valued polynomial b(t) of degree r0>=0 in three real variables with A(t)b(t)=0 identically. Denote the resulting vector field by y(t,x)=Y(x)b(t); it is not identically zero by definition of W1. Its components are polynomials in t of degree r0 with coefficients in H. We have
             P.y=0,           t.(P cross y)=0.                         (5)
For the second identity, its boundary trace is t.(n cross q)b(t)=i F A(t)b(t)=0 by (4). It is a Helmholtz solution, hence in H, and orthogonal to H since its terms are derivatives of elements of H. Thus it vanishes in the solid. The dots and cross products in these identities are bilinear, not sesquilinear.

3. A polynomial division with commuting differential operators. Write P_t=sum t_i P_i, L=sum P_i partial_{t_i}, and define Btilde_i=t_i-P_i P_t on polynomials with Helmholtz coefficients. All differential symbols P_i commute, with sum P_i^2=1 on this module. From (5) we have Btilde cross y=0. Indeed the dot product of that cross product with P vanishes by (5), and its cross product with P vanishes by the vector triple product identity and P.y=P.Btilde=0. Applying P cross once more proves the assertion.

For any homogeneous polynomial y of degree s with Helmholtz coefficients satisfying Btilde cross y=0 and P.y=0, differentiating Btilde_i y_j-Btilde_j y_i with respect to t_i and summing yields
         (s+1)y=Btilde div_t y+P_t L y.
In detail, differentiating the first product gives 2y_j+s y_j-P_t L y_j. Differentiating the second gives y_j-P_j(P.y)+Btilde_j div_t y. In this calculation P.y=0, which we retain as an additional hypothesis throughout the induction. L commutes with Btilde_i because [L,t_i]=P_i and [L,P_t]=1, and it preserves P.y=0. Degree zero thus gives y=0. For s>=1, applying the induction to L y of degree s-1 gives L y=Btilde phi0 (take phi0=0 if L y=0). Therefore
          y=Btilde phi,    phi=(div_t y+P_t phi0)/(s+1),
a homogeneous scalar polynomial phi of degree s-1 with smooth Helmholtz coefficients. In particular for our nonzero y we have s=r0>=1. Set h=P_t phi, of degree r0. The zero Dirichlet data of y give on the wall
                  gamma P_i h=t_i gamma phi.                            (6)

4. Consequences of (6) on a smooth patch. Take a connected surface chart x=x(u_1,u_2), with x_a=partial_{u_a}x, and write s_t=t.x. Let h0=gamma h, h1=gamma phi. Equation (6) gives
   partial_{u_a} h0=ik (t.x_a) h1 .
Commuting chart derivatives cancels the second derivatives of the chart. Thus
   (t.x_1) partial_{u_2} h1=(t.x_2) partial_{u_1} h1 .
The two linear forms in t are independent, hence relatively prime, so the derivatives of h1 are ik(t.x_a) times a common homogeneous polynomial h2 one degree lower, or zero when h1 has degree zero. Its coefficients are smooth: locally make t.x_1, t.x_2 and t.n an invertible moving linear coordinate system, and division by one coordinate just removes one power. The quotients agree on overlaps by uniqueness. Repeating gives h_j of degree r0-j for j<=r0 satisfying partial_{u_a}h_j=ik(t.x_a)h_{j+1}, with h_{r0+1}=0. The constant-in-x last term can be integrated down on the connected chart without any global topology: each
     c_j(t)=sum_{l=0}^{r0-j} (-ik s_t)^l h_{j+l}/l!
has zero chart derivatives by cancellation. Inverting this finite Taylor translation gives
     h0=p(s_t;t),     h1=p'(s_t;t)/(ik),    p(s;t)=sum_{j=0}^{r0} (ik s)^j c_j(t)/j! ,
where prime differentiates s alone. The coefficients are polynomials in t. This derivation uses smoothness, not analyticity of the boundary.

At a point where the real vector t is tangent to the wall, the defining relation h=P_t phi gives the ADDITIONAL pointwise constraint
            p(s_t;t)= |t|^2 p''(s_t;t)/(ik)^2 .                           (7)
Indeed one takes the wall directional derivative of h1 along that tangent vector, with the parameter t held fixed, and divides by ik.

5. There is a point with positive definite shape operator d nu and unequal principal curvatures. To see this, a farthest point from a fixed interior point is elliptic with d nu at least the reciprocal radius by the support sphere test. If every positive definite point were umbilic, on a connected component of this open set we would have d nu=lambda I with lambda>0. Commuting derivatives of nu in a chart gives both derivatives of lambda zero. This component would also be closed in the wall by the same strictly positive value at its limit points and local connectedness. The wall is connected by separation of compact embedded surfaces and connectedness of solid and exterior, so nu-lambda x is constant on it and it is a sphere. This contradicts the case under consideration.

Take our chart about such a nonumbilic elliptic point. Choose a nonzero real tangent t0 there which is not a principal direction. At this point the map
           x -> (t0.nu(x), t0.x)
on the wall has independent differentials: their tangent gradients are (d nu)t0 and t0. By the inverse function theorem with parameter, for every real t in an open neighborhood of t0 the image of x -> (t.nu(x),t.x) on this same chart contains (0,s) for all s in a common open interval around the initial height. Hence (7) holds on that interval for each such t. A polynomial in s equal to a constant times its second derivative on an interval is zero, by comparing degrees. Thus p vanishes identically for that open set of t and then for every t by polynomial dependence. Both h0 and h1 vanish on the patch for every t. By (6) h has zero Cauchy data, giving h=P_t phi=0 throughout D by unique continuation. Finally [L,P_t]=1 implies
        0=L^a P_t phi=P_t L^a phi+a L^{a-1} phi   (a>=1).
Since high powers of L annihilate phi, descending gives phi=0. Thus y=0, a contradiction. We have proved Y=0 for every case under consideration.

6. Completing the derivative blocks. Commutation on V in (2) with Y=0, using independence of F to kill the coefficient of V, gives
 Z(E_i^*D_j-E_j^*D_i)+L_i E_j^*-L_j E_i^*=0.
Modulo the span of the dark columns Z, denote the reduced maps by L'_i. Then
     L'_i E_j^*=L'_j E_i^*,       sum L'_i E_i^*=0
by (3). For an arbitrary common adjoint test on this finite-dimensional quotient the columns a_i=(L'_i)^* b satisfy E_j a_i=E_i a_j and sum E_i a_i=0. For ANY such columns the vector u_i=Z a_i has curl and divergence in H by (2) and also perpendicular to H by derivative orthogonality. Both vanish. Helmholtz with k>0 implies u=0, hence each a_i=0 by the independent columns of Z. Thus L_i=Z N_i for square matrices N_i. On [V,Z], P_i now acts by
            M_i=[[D_i,E_i],[E_i^*,N_i]].
The matrices commute and sum M_i^2=I by independence. The upper-right identities and the adjoints from the lower-left give after subtraction
 E_i(N_j-N_j^*)=E_j(N_i-N_i^*),   sum E_i(N_i-N_i^*)=0.
Applying the same vector argument on each column proves N_i=N_i^*. This includes empty dark blocks with the corresponding equations vacuous. Simultaneous unitary diagonalization therefore gives rank X independent plane-wave columns with real unit eigenvalue triples on the connected domain. The unitary column changes preserve X and independence implies distinct directions. Conversely each asserted rank-one square satisfies (1) by substitution.

Finally aa5b8f07c45e8026 gives the physical interior injection and identifies plane-wave columns with matching directions for the complete assembly. The real linear separation of 70f0a8c1c9bcfd53 identifies failure of the strict reading inequality with existence of nonzero X in (1). This proves precisely the stated physical consequence.
