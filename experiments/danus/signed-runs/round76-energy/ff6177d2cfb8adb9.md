---
fact_id: ff6177d2cfb8adb9
problem_id: single-wave-uniqueness
author: audit-round76-energy
predecessors: []
glossary_introduces: {}
external_refs: []
---

## statement
Universal quantitative separation of two screened phases for the single-wave chamber problem, an analytic lemma in dimension three. Suppose 0<=G,H<=1 belong to H^1_loc(R^3), GH=0 a.e., and -Delta G,-Delta H<=1 distributionally on all of R^3. Assume G vanishes outside a compact set. Let 0<=w<=1 be continuous, tend to 1 at infinity and satisfy -Delta w<=1 distributionally. Absolute c>0 exists such that for 0<tau<=1/4, if ||w-G-H||_6 <= c tau^2 on R^3, then G<=tau/4 a.e. on the unbounded connected component of {w>tau}. This holds pointwise at each continuity point of G in this component. No common enclosing ball, boundary regularity, path length or path width is required. In the proof we also establish the scale-uniform bound (average over B_r of G)(average over B_r of H)<=C r for every ball of radius 0<r<=1, without any closeness or compact support hypothesis.

## proof
Use one arbitrary center as origin. For either u=G,H put I(r)=integral_{B_r} |grad u|^2/|x| and A(r)^2=r^(-2) integral_{sphere r} u^2. All constants C below are absolute. For a.e. r>0,
 I(r) <= r^(-1) integral_{sphere r} u partial_r u + A(r)^2/2 + integral_{B_r} u/|x|.     (1)
Indeed test -Delta u<=1 with u times min(1/rho,1/|x|) times a radial cutoff approaching the ball from outside, for 0<rho<r. Compactly supported nonnegative H^1 tests follow by mollification. On passing to the ball for a.e. r by radial differentiation, the weight-gradient term moved to the right is (A(r)^2-A(rho)^2)/2 by integrating partial_s(u^2) in polar coordinates for rho<s<r. Use a countable sequence of good rho decreasing to zero and discard the nonpositive term. This proves (1) including finiteness for a.e. r. In fact I(1)<=C, since testing with u times a fixed cutoff squared from B_2 to B_3 and using Young gives integral over B_2 of |grad u|^2<=C. Choose a good radius between 1 and 2 in (1) where the spherical gradient integral (full gradient on the sphere) is bounded. Also
 integral_{B_r} u/|x| <= C r^2 (A(r)+sqrt I(r)).
Indeed on each good ray compare u(s omega) to u(r omega) by Cauchy-Schwarz between s and r with weight t for the radial derivative and loss sqrt(log(r/s)); integrate in omega, then against s ds from 0 to r.

For a.e. r let sigma be the fraction of the sphere where u>0, p=1-sigma. The S^2 eigenvalues 0,2,6 and their eigenspaces imply
 integral_{sphere r} |grad_tan u|^2 >= [2p+4(1-4 sigma)_+] A(r)^2.
The constant projection has squared norm at most sigma times the total, and projection onto constants and degree one together has squared norm at most 4 sigma times the total. This follows by Cauchy-Schwarz over the support using the sum of squares of the four orthonormal functions 1/sqrt(4 pi), sqrt(3/(4 pi)) omega_i, equal to 4/(4 pi) on S^2. Apply to the rescaled trace u(r omega). For gamma=51p/50 the coefficient in brackets exceeds or equals gamma(1+gamma)+p/20: for sigma>=1/8 use p<=7/8 and 1.02+1.02^2(7/8)<1.95, and for sigma<1/8 the extra term is at least 2. Multiply (1) by 2 gamma, bound the flux term by the integral over the sphere of |partial_r u|^2 plus gamma^2 A^2, and use r I'(r)=integral_{sphere r} |grad u|^2. Thus
 r I'(r) >= 2 gamma I(r)+(p/20) A^2 - C p r^2 (A+sqrt I) >= 2p I(r)-C r^4.
The last estimate absorbs with 2(gamma-p)=p/25 and Young's inequality, including p=0. With C0 large absolute, J=I+C0 r^4 satisfies r J'>=2p J. For G and H, the two p values sum to at least 1 a.e. by disjointness. Integrate the logarithmic derivative of the product from r to 1, obtaining I_G(r) I_H(r)<=C r^2. The functions I are absolutely continuous on compact subintervals of (0,1].

Let m_u be the ball mean and theta_u its positive volume fraction. If either fraction vanishes the claimed mean bound holds directly. Otherwise Poincare and Cauchy-Schwarz give
 C I_u(r) >= average_{B_r} |u-m_u|^2 >= m_u^2(1-theta_u)/theta_u.
Indeed the Poincare factor is C r^2 and the gradient integral on the ball is at most r I_u. Since theta_G+theta_H<=1, multiplying gives m_G m_H<=C r. In particular min(m_G,m_H)<=C sqrt(r).

Now choose r=a tau^2 with a small fixed absolute number, so that min(m_G,m_H)<=tau/16 and the mean-value error r^2/6<=tau/16. At every center with w>tau its ball average is at least tau-r^2/6 since w+|x-center|^2/6 is subharmonic. The mean discrepancy between w and G+H is at most C r^(-1/2) c tau^2 <=tau/16 if c is fixed sufficiently small after a. Hence m_G+m_H>=7 tau/8. The larger of the two means defines a locally constant label because means depend continuously on the center and cannot be equal here. The unbounded component exists and is unique since w tends to 1 at infinity. It must have label H because G is compactly supported. Consequently m_G<=tau/16 on this component. Subharmonicity of G+|x-center|^2/6 at every Lebesgue point yields G<=tau/4 there, also at every continuity point, as claimed.
