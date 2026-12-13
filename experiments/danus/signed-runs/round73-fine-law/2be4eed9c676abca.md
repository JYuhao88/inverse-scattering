---
fact_id: 2be4eed9c676abca
problem_id: single-wave-uniqueness
author: audit-fine
predecessors: [197dc4afbbf9d865]
glossary_introduces: {}
external_refs: []
---

## statement
A common local effective potential for the actual chamber modes. Use the entire matched sequence, measure mu, w=1-V and subsequential frequency k_* of 197dc4afbbf9d865. Precisely, the two distinct smooth connected sound-soft obstacles with connected exteriors lie compactly in a fixed B_L in R³, their complete complex Dirichlet far fields agree at a single real unit plane-wave direction for each n with 0<k_n<=K, and both screened measures (-Delta+1)V_{i,n}/(4 pi) tend weakly to mu; V_{i,n}=1 in the closed body, decaying screened harmonic outside, V is the H¹ screened potential of 4 pi mu. No regularity of the limiting measure is imposed. Pass to k_n -> k_*.

Let W be the largest bounded part of w, meaning the largest nonnegative F in H¹ supported in cl B_L with 0<=F<=w and F(w-F)=0 a.e. On the real space of H¹ tests g with |g|<=C_g W define
 Q_a(f,g)=integral grad f.grad g + 4 pi integral (1+a) f g / w dmu
using Sobolev representatives for the measure and zero quotient where w=0. There exists ONE mu-measurable multiplier 0<=a<=1 and an orthonormal triple f_0,f_1,f_2 in this space such that for EVERY test g there,
 Q_a(f_j,g)=lambda_j integral f_j g,  j=0,1,2,
where f_0>=0 and 0<=lambda_0<=lambda_1=lambda_2=k_*^2. In particular for a limit with w=0 mu-a.e. there must be a genuine eigenvalue of multiplicity at least two of the ordinary gradient form on the H¹ closure of this test space. The conclusion does not assert simplicity of the limiting ground nor sufficiency for a physical match.

## proof
1. A nonnegative H^{-1} measure acts on H¹ by ordinary integration of its Sobolev representatives. Concretely define the representative as the L¹(mu) limit of smooth approximants: the inequality integral |u| dmu<=C||u||_{H¹} holds first for smooth compactly supported u by approximating |u| with smooth regularizations bounded in H¹, then by density. Positive parts and absolute values are preserved by H¹ continuity of these operations. Bounded H¹ functions can be smoothed with uniform bounds, so products of bounded functions and smooth compositions on their bounded ranges are preserved by the product and chain rules, dominated convergence after extraction, and uniqueness of L¹(mu) limits. These statements localize. In particular all the a.e. orders and disjointness used below hold also mu-a.e. If |g|<=C w and g has bounded support, the quotients g/(w+epsilon) are bounded H¹ functions for fixed epsilon>0 with uniform supremum bound. Products f g/(w+epsilon) with |f|<=C' w converge strongly in H¹ to f g/w by the derivative formula and dominated convergence, giving the same representative convention on mu.
The maximum W exists: finite maxima of admissible parts are admissible and their gradients agree with grad w where positive and vanish elsewhere. Maximize their integrals by an increasing sequence of finite maxima. Its limit is admissible by weak H¹ compactness and dominates every admissible part since otherwise another maximum increases the integral.

2. Use the construction and estimates in 197dc4afbbf9d865, on the subsequence tending to k_*. Write w_n=1-V_{i,n} on the chosen side i. The three real unit modes u_{j,n}, zero-extended from a component of Q_{i,n}, converge weakly in H¹, strongly in L² and a.e. to f_j and have eigenvalues tending to the stated lambda_j after extraction. The two physical modes have eigenvalue k_n² and the other one is their positive chamber ground. Write E_n for the union of agreed common exterior components, Q_{i,n}=(R³ minus closure E_n) minus the closed i-th body, m_n=min(1-V_{1,n},1-V_{2,n}), F_n=m_n off E_n and zero there. F_n converges weakly in H¹ and a.e. to an admissible part F<=W, and |f_j|<=C F. F_n is admissible for testing the modes' equations in Q_{i,n}: it is Lipschitz for each n, vanishes on the complement and has bounded support, so positive truncations above epsilon are compactly supported in the open set and converge in H¹. The equations hold throughout Q_{i,n} by zero extension from a component. Each F_n and each mode vanishes also on the i-th body, so may test the screened equation for w_n. We may take all required a.e. subsequences together.

For real constants c_j put u_n=sum c_j u_{j,n}, f=sum c_j f_j, l=sum c_j lambda_j f_j. For tests g dominated by F put
 R_c(g)=integral l g - integral grad f.grad g - 4 pi integral f g/w dmu.
For every smooth compactly supported eta>=0 we prove
 D_c(eta):=R_c(f eta)>=0,     |R_c(F eta)|² <= D_c(eta) 4 pi integral F eta dmu.       (1)

3. We detail the gradient calculations. Use the notation [s,t] for the limiting integral of eta times (grad s_n-grad s).(grad t_n-grad t), where s,t on the right are weak limits. Extract along a common subsequence as needed, for each fixed eta and the finitely many sequences below; inequalities concern quantities independent of this extraction. For s_n equal to u_n, F_n or w_n and any fixed bounded compactly supported H¹ function b,
 [s,w b]=4 pi integral eta s b dmu,                         (2)
where w b denotes the sequence w_n b. Indeed terms with w_n grad b converge strongly in L² by dominated convergence. For the other terms test (-Delta+1)w_n=1 on the exterior by eta b s_n. This gives
 integral eta b grad s_n.grad w_n
   = integral (1-w_n)eta b s_n - integral s_n grad(eta b).grad w_n.
All s_n are uniformly bounded by 197dc4afbbf9d865 and converge a.e.; the right side passes to the limit. Subtract the limit pairing integral eta b grad s.grad w and use (-Delta+1)w=1-4 pi mu. This gives (2). Products used as exterior tests have zero trace by boundedness and the zero factor. In particular [w b,w b']=4 pi integral eta w b b' dmu, using the same calculation for s_n=w_n b or moving b onto the weight. The two deficits have equal diagonal defects [w,w]=4 pi integral eta w dmu. Thus
 [F,F] <= 8 pi integral eta w dmu.                         (3)
Indeed the squared gradient sums for min and max equal the original sum, and partition of min into F_n and m_n-F_n preserves that sum again. Their weak limits are respectively w for max and F,w-F for the partition, so the same equality holds for the sum of squared gradient norms of the limits. Nonnegative remaining defects give (3).
Testing the chamber equation by eta u_n and eta F_n gives respectively
 [u,u]=integral l eta f - integral grad f.grad(eta f),
 [u,F]=integral l eta F - integral grad f.grad(eta F),
where [u,u] denotes the sequence u_n. Indeed the lower order terms pass by strong L².

Subtract w_n f/(w+epsilon) from u_n and w_n F/(w+epsilon) from F_n. Take the defects at fixed epsilon, then epsilon down to zero. By (2) and dominated convergence on mu the first diagonal defect becomes D_c(eta), the mixed one R_c(F eta), and the second diagonal defect is bounded by
  4 pi integral eta (2w-F) dmu.
Here F²/w=F. Cauchy-Schwarz gives (1) initially with 2w-F in place of F. To localize exactly, repeat the calculations with eta replaced by eta F/(w+delta) for fixed delta>0. The calculations hold for this bounded H¹ weight: all lower order terms with a gradient of the weight pass by dominated convergence of the uniformly bounded multiplying factors times that fixed gradient, and weighted gradient defects are positive semidefinite by the square-root weight. In D_c and R_c(F times weight) the test arguments tend strongly in H¹ to f eta and F eta respectively as delta tends to zero, by the product observation in Step 1 and support on F. The mu integrals converge by dominated convergence. Since F(2w-F)/w=F, this proves (1).

4. Write nu=4 pi F mu. The positive functional D_c on smooth tests is a finite positive measure, supported in the closed ball. Inequality (1) implies R_c(F eta) is a signed measure absolutely continuous with respect to nu. Indeed it holds also for signed smooth eta with absolute value on both right-side weights by smooth approximation of positive and negative parts (or by applying Cauchy-Schwarz to their sum of bounds); on each fixed compact it implies a supremum norm bound. Approximation of indicators by continuous cutoffs using regularity of the finite measures yields the same inequality on Borel sets. Denote the density by r_c, chosen linearly in c. For |g|<=C F, test the resulting identity with eta=g/(w+epsilon) and let epsilon decrease. This is legitimate by bounded mollification and H¹ convergence for fixed epsilon, extracting a.e. convergence for Lebesgue and mu and using the product rule with F. Then F eta -> g strongly in H¹. Consequently
 R_c(g)=integral (g/F) r_c dnu,     D_c=(f/F) r_c nu .
In particular the setwise inequality implies |r_c|²<=(f/F)r_c nu-a.e., by averaging over Borel sets or by partitioning the two densities into small value intervals. Taking rational c and then continuity gives this simultaneously for every real c. The linear form c -> r_c must vanish on the kernel of c -> f/F, so it is a scalar multiple a of that form, with 0<=a<=1. Take the ratio using the first nonzero coordinate and zero when all vanish, giving a measurable choice. Extend by zero off {F>0}. Thus R_c(g)=4 pi integral a f g/w dmu for all these tests.

Finally any test g dominated by W may be replaced by g F/w, which is dominated by F and in H¹ by Step 1. The remainder is disjoint from F almost everywhere and mu-a.e.; its gradient has zero pairing with grad f by locality of Sobolev gradients. Neither side of the desired identity changes. This proves it on the maximal part. In the zero-cost case w=0 mu-a.e. all the measure terms vanish, so continuity extends the gradient identity to the H¹ closure. The two orthonormal phases give the asserted multiplicity of at least two.
