---
fact_id: a7ec0c6aef7bfbc4
problem_id: single-wave-uniqueness
author: audit-oscillation
predecessors: [da74bca6005d6842, 57a9a90a435d6692, 1e520273b871eb01, d6b9f00cb021abd1]
glossary_introduces: {}
external_refs: []
---

## statement
Logarithmic axial loss and all-direction spectral exclusion. Use dimensions k=1 by scaling with the prescribed positive k. Fix B>0, 0<alpha<=1. Take a bounded nonempty connected smooth sound-soft domain D with connected exterior in a straight tube |X|<=B in coordinates (X,t), axial span L, Newton capacity (kernel 1/r) of each wall portion |t-m|<=2 at most eta, m integer, eta sufficiently small. For a real unit plane incidence d=(d',d3), zero total Dirichlet data and outgoing correction, put b=|d'|, R=min(2+L,b^{-2}) with R=2+L if b=0, and H=1+eta log R. Even without matching, the physical normal charge Q of D satisfies
 ||Q||_{H^{-1}(R^3)}^2 <= C (2+L) eta/H.
If a different bounded nonempty connected smooth sound-soft O with connected exterior has the identical full complex far field for the same wave, with no restrictions on its shape, put K=R^3 minus the closure of the unbounded common exterior, and extend U_D,U_O by zero in their respective solids. Then the conclusion of da74bca6005d6842 holds with the power loss R^{-C eta} REPLACED by H^{-C}: for E=exp(c/eta), every subinterval of length >=alpha L in the projection of closure D contains >=tau L integers j at which, for J=B_{4E}((0,j)),
 ||U_O||_{L²(J intersect K)} >= exp(c E) (H^{-C}+||U_D||_{L²(J)}).
In particular for every bounded smooth open set A containing the closed ball of radius 8(2+L) about the axial midpoint, O is inside that ball and
 dist(1,spec(-Delta_Dirichlet on A minus closure O)) <= H^C exp(-c' E).
All positive constants and thresholds depend only on B,alpha. Thus larger spectral gaps exclude matching. This is a whole-sphere far-field, single-incidence necessity, not a uniform claim of a gap for every obstacle.

## proof
Here is a signed moment improvement to the descent in da74bca6005d6842. Reflect so d3>=0 and write i for the imaginary unit. For any smooth wall charge Y let Z(Y)=Re integral (Phi*Y)dYbar, Phi=e^{ir}/(4pi r). Use the partition of 57a9a90a435d6692, Y_m=chi_m Y, and z_m^sigma(Y)=integral exp(-i sigma s)dY_m(X,s), sigma=+1,-1. On the Fourier circle [-pi,pi] write w(theta)=1+log_+(1/|theta|). Then
 ||Y||_{-1}²+sum_sigma integral w |sum_m z_m^sigma(Y) exp(-im theta)|² dtheta <=C Z(Y).              (1)
Indeed Z controls ||Y||_{-1}² by 57a9a90a435d6692. As in step 1 of 1e520273b871eb01 the form differs by O(||Y||_{-1}²) from the sum of the two forms with kernel (1+(j-m)²)^(-1/2) on z^sigma, divided by 8pi. Near pairs use the fixed truncated kernel H^{-1} to H¹ bound; on far pairs the cosine and denominator approximation errors including one derivative in each argument are O(|j-m|^{-2}), and the partition negative norm square sum is controlled. The Fourier symbol is -2 log|2 sin(theta/2)| plus a bounded function, by summable difference from 1/|j-m| on nonzero indices. It is >= c w-C. The unweighted moment square sum is bounded by C eta ||Y||_{-1}² by capacity testing; this proves (1).

Set d_n=eta/(1+eta log n) for real n>=1. On any interval of at most C n integers, testing z_m^sigma(Y) by a sequence of supremum plus total variation <=V costs
 C V sqrt(n d_n Z(Y)).                                                 (2)
Indeed testing separately costs C V sqrt(n eta Z(Y)). For the other bound, the weight polynomial has magnitude <=C V min(n,1/|theta|) by summation by parts including endpoints. Its squared integral against 1/w is <=C V² n/log(2+n), by splitting at n^{-1/2} (the outer tail costs O(sqrt n)). Use (1) and Cauchy-Schwarz, then the better of the two bounds. The same estimate with d_n replaced by d_R applies on the whole support of O(2+L) cells, n=2+L, to the pure multiplier exp(i(d3-1)m). For large R its Fourier peak is within b²<=1/R of zero, so split at 2/sqrt R and bound the shifted outer tail by O(sqrt R)<=C n/log(2+R); bounded R needs only capacity. The actual incident p differs from exp(it) exp(i(d3-1)m) in C¹ on cell m by O_B(b), costing C b sqrt(n eta Z(Y))<=C sqrt(n d_R Z(Y)), since b² log R is bounded. For the physical charge F=Phi*Q=p on the wall. Testing by Q itself gives Z(Q)<=C(2+L)d_R and proves the first assertion.

For the matching assertion we sharpen only the small-angle iteration (1) in the proof of da74bca6005d6842. We detail the new good-row selection, so no intersection of arbitrary positive-density sets is presumed. Use that proof's contradiction sequence c tending to zero, eta<=c³, E=exp(c/eta), L growing faster than every power of E. Consider b tending to zero, the only situation where H can grow. Let P be the first dyadic >=2L if b=0 or L<=64pi/(alpha b²), otherwise take P dyadic in [8pi/b²,16pi/b²]. Thus P comparable to R and b²P bounded. Put u_m=||chi_m Q||_{-1}, A_n(j)²=n^{-1} sum_{|m-j|<=n}u_m² for dyadic n>=1. The improved global bound provides A_N(j)<=C1 sqrt(d_P) for ALL N outside an arbitrarily small fixed fraction of L rows by the weak maximal estimate. These rows are good in the earlier proof since d_P<=eta. Keep rows in the middle half of the given subinterval. Define the two tail coefficients and residual
 c_n^sigma(j)=sum_{sigma(j-m)>=n} z_m^sigma(Q)/(4pi |j-m|), W_n=(exp(i(d3-1)j)-c_n^+,-c_n^-).
In the empty-tail case |W_P|=1. Otherwise pairing at the integer nearest pi/(1-d3) changes the incident coefficient by 2-o(1), and each tail by O(eta) by dyadic summation and the good averages. This yields a positive fraction of L good rows with |W_P|>=1/4, just as before. The weighted maximal selection there can later discard o(L) of these.

Fix such a row. For n_*<=n<=P, with n_* a large fixed dyadic, choose an integer l between n+3 and 2n and Y(n)=sum_{|m-j|<=l} chi_m Q. Put e_n=sqrt(Z(Y(n))/n). For a suitable such l one has
 A_n <= C e_n,
 e_n <= C sqrt(d_n)(|W_n|+(n/P)^{1/4}) + C( sqrt(eta)+n^{-1/2}) A_{8n}
             + C eta sum_{N>=8n dyadic}(n/N) A_{2N}.                     (3)
For the first bound use chi_m Y(n)=chi_m Q on the inner n cells, (1) and the partition bound. For the second, test p-F_far by Y(n) with F_far the layer of |m-j|>8n. As in 57a9a90a435d6692, the remaining crossing of the cut costs at most C(eta+1/n)n A_{8n}² for some l: separated pairs cost C eta u_m u_s/|m-s| and bounded gaps cost C u_m u_s. Averaging the cut over l gives a factor O(|m-s|/n), and use Cauchy-Schwarz on the 8n cells. The following bounds for the first term are uniform in l. On |t-j|<=4n the difference between the far kernel and its signed axial carrier has norm O(n/|m-j|²) including one source and one target derivative. Its sum costs C sqrt(eta) sum_{N>=8n}(n/N) A_{2N} in C¹ on the tube box; applying ordinary capacity testing to Y(n) costs a further C sqrt(n eta Z(Y(n))). The change of carrier cutoff from >8n to >=n costs C sqrt(eta) A_{8n} before this last test. The remaining incident minus carrier term uses (2) applied to each moment column of Y(n), for the constant vector W_n and also the multiplier exp(i(d3-1)m)-exp(i(d3-1)j) on these cells, of supremum plus total variation O(b² n). The residual C¹ plane error O(b) costs C b sqrt(n eta Z(Y(n))). Both b² n and b sqrt(eta/d_n) are <=C (n/P)^{1/4}, since b<=C/sqrt P and log n<=log P. Divide by n, absorb the linear terms in e_n and take square roots. This proves (3).

Crucially the signed shell change satisfies
 |W_{2n}-W_n|<=C sqrt(d_{2n}) e_{2n}   for n<P.                       (4)
Apply (2) to Y(2n), whose inner 2n cells coincide with the full ones, with multiplier 1/|j-m| on each signed shell. Its supremum plus variation is O(1/n). This step would fail if one used absolute charges in place of the signed moment.

For n>=n_* put D_n=sup_{n<=N<=P dyadic}(n/N)^{1/4} e_N/sqrt(d_N). Multiply (3) at N by (n/N)^{1/4}/sqrt(d_N). In the terms involving A_M with M<=P use A_M<=C e_M and monotonicity d_M<=d_N for M>=N (the tail converges with exponent 3/4). For M>P use the improved good bound C1 sqrt(d_P), giving at most C(n/P)^{1/4} after weighting, by summing the geometric tail or taking M=8N>P. By (4),
 (n/N)^{1/4}|W_N-W_n|<=C d_n D_n
by summing the increasing geometric weights. Taking n_* large, then eta small, absorbs the D_n terms and yields
 D_n<=C(|W_n|+(n/P)^{1/4}).
Consequently
 |W_n|>=(1-C d_{2n})|W_{2n}|-C d_{2n}(2n/P)^{1/4}.
Every factor is >=2^{-1/8} for small eta. Dividing by the product of factors from n to P, the total error is O(eta) because the geometric ratio is at most 2^{-1/8} in the downward direction. Moreover sum_{n<=N<=P dyadic}d_N <= C eta+C log((1+eta log P)/(1+eta log n)) by integral comparison. We conclude
 |W_n|>=c2 ((1+eta log n)/(1+eta log P))^{C2}.                         (5)

To see exactly where the gain enters, the selected rows still meet every hypothesis for the original recurrence, and the weighted estimate there is imposed after their selection. In Case A of da74bca6005d6842 the proof takes M=|W_S| at S comparable to E^{12} below P, and its only use of the final absolute loss for the small hidden-field contradiction is M>=c R^{-C eta}. Now (5) gives M>=c H^{-C2}. All relative error estimates and the nonzero paths are unchanged. In Case B it takes M=1+b+|W_{n_*}|>=1, requiring no such gain. Therefore the contradiction to local norms <=exp(o(E))M in that proof applies verbatim when the failed target uses H^{-C} with C tending to infinity, proving the modified estimate. The proof of that predecessor already covers subsequences b bounded below, where H is bounded and R^{-C eta} is bounded away from zero.

Finally summation over heights gives ||V_O||_2>=sqrt(L) H^{-C} exp(c'' E). As in the cutoff argument of d6b9f00cb021abd1 use the axial midpoint as origin. For |x|>=3(2+L) ordinary cell testing and Cauchy-Schwarz give |F|+|grad F|<=C eta; B is fixed and L tends to infinity. Hence K and closure O are inside the ball of radius 4(2+L), and the comparison field and gradient are bounded on the surrounding annulus. Cut U_O off smoothly from that ball to radius 7(2+L), with derivative costs C/(2+L), C/(2+L)^2. This Dirichlet trial function on A minus closure O has norm at least ||V_O||_2 and (-Delta-1) residual at most C sqrt(L). The self-adjoint spectral theorem gives the claimed bound after reducing c'. No estimate of a hidden-field amplitude away from the actual physical solutions or from arbitrary unweighted trial charges was assumed.
