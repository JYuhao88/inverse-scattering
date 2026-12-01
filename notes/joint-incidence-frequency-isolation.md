# A multiplicity bound for joint frequency and incidence resolution

Fix two smooth bounded sound-soft obstacles \(D_i\Subset D_o\) with connected exteriors. Write
\(\Delta(k,d)=A_i(\cdot,d;k)-A_o(\cdot,d;k)\) for their full complex far-field difference. Suppose \(\Delta(k_0,d_0)=0\), with \(k_0>0\), and let \(m\) be the complex dimension of the Dirichlet eigenspace of \(D_o\setminus\overline{D_i}\) at \(k_0^2\). Put \(p=\lfloor m/2\rfloor\). Then \(p\ge1\), and there are \(c>0\) and a neighborhood of \((k_0,d_0)\) on which
\[
 \|\Delta(k,d)\|_{L^2(S^2)}
 \ \ge\ c\bigl(|k-k_0|+|d-d_0|^p\bigr).
 \tag{1}
\]
There is no symmetry assumption. The walls and incident-wave normalization are fixed. The same lower bound holds for any fixed nonempty open observation aperture, with an aperture-dependent constant. This result bounds how rapidly the mismatch can vanish near a hypothetical exact match, including approaches along curved paths in the joint parameter space.

## The two orders on an analytic parameter arc

Use \(\lambda=k^2\) as the frequency parameter, and a real analytic tangent chart \(d=d(\alpha)\) based at \(d_0\), \(\alpha\in\mathbb R^2\). The far-field difference is analytic in the finite-dimensional parameters with values in \(C(S^2)\) and \(L^2(S^2)\). The incident trace \(e^{i\sqrt{\lambda}d(\alpha)\cdot x}\) is analytic in the same parameters in the boundary norms, and the fixed-obstacle outgoing solution maps and the far-field maps depend analytically on \(\lambda>0\). [Dalla Riva–Luzzini–Musolino, Theorems 4.3 and 4.5](https://arxiv.org/pdf/2110.05393#page=11)

If (1) fails, the real semianalytic set of triples \((\lambda,\alpha,e)\), with \(e>0\) and \((\lambda-\lambda_0,\alpha)\ne0\), defined by
\[
 \|\Delta(\sqrt{\lambda},d(\alpha))\|_2^2
       < e^2\bigl((\lambda-\lambda_0)^2 + (|\alpha|^2)^p\bigr),
\]
has \((\lambda_0,0,0)\) in its closure. The squared norm is real analytic by the continuous real inner product on \(L^2\). Analytic curve selection supplies a real analytic arc there, lying in the strict inequality for small positive parameter \(t\). Let \(r,q\) be the respective orders of \(\lambda(t)-\lambda_0\) and \(\alpha(t)\), taking order \(+\infty\) for an identically vanishing component. The coefficients of \(\Delta\) through order \(\min(r,pq)\) along the arc vanish, since \(e(t)\to0\) and a nonzero leading coefficient of an analytic Hilbert-space function controls its norm. [Real analytic curve selection, Massey, Appendix Lemma 5.1](https://arxiv.org/pdf/1410.3312#page=28)

If \(r\le pq\), use the relative factorization \(\Delta=G(\lambda)A(\lambda)Q(\lambda,\alpha)\), where \(Q\) is the actual outer total Neumann trace for the plane incidence. In the boundary Riesz coordinates, \(\ker A_0=\ker A_0^*\), and the positive crossing form on this kernel is the shell mass. Also \(G_0\) is injective. Induction on coefficients of the identity \(\Delta=G\,A Q\) therefore makes every coefficient of \(A Q\) through order \(r\) vanish: at each first possible order only \(G_0\) times that coefficient remains. The order-\(r\) equation is
\[
   A_0 Q_r+\lambda_r A'_0 Q_0=0.
\]
Pair with \(Q_0\in\ker A_0^*\). The second term gives \(\lambda_r\|u_i(k_0,d_0)\|_{L^2(D_o\setminus\overline{D_i})}^2\ne0\). The shell field is nonzero by unique continuation and its nonzero incident part at infinity. This contradicts the equation. In particular an incidence curve, including one with lower-order directional motion, cannot cancel the first nonzero frequency coefficient of a matching residual. [Relative interface factorization and the mass crossing form](relative-factorization.md)

## The shell cost of a curved incidence jet

In the remaining case \(r>pq\), the wavenumber can be replaced by \(k_0\) up to order \(pq\). Write \(d(t)=d_0+t^q a+O(t^{q+1})\) with \(a\ne0\). For \(j=0,\ldots,p\), the incident coefficient of order \(jq\) is \(e^{ik_0d_0\cdot x}\) times a polynomial of degree \(j\) whose homogeneous degree-\(j\) part is \((ik_0a\cdot x)^j/j!\). Indeed, the \(j\)-th term of the exponential series gives that part, while all lower powers have lower polynomial degree. Analyticity and linearity of the direct boundary problem at \(k_0\) identify the coefficient total field with the field for this entire incident coefficient. Its correction is outgoing and decays. Equality of its full far fields puts its inner restriction in the common Dirichlet shell eigenspace by Rellich. The conjugate restriction is in the same eigenspace because the equation and boundary condition there are real. This step includes \(j=0\), for which the same argument gives \(m\ge2\).

These \(2(p+1)\) modes are complex-linearly independent. Any vanishing combination on the shell continues to the connected inner exterior. On a ray \(x=s v\) with \(a\cdot v\ne0\) and \(\omega=k_0d_0\cdot v\ne0\), the incident terms then give
\[
                   e^{i\omega s}P(s)+e^{-i\omega s}Q(s)=O(s^{-1})
\]
for two polynomials \(P,Q\). Evaluate on sequences \(s\to+\infty\) where \(e^{2i\omega s}=1\) and where it is \(-1\). The polynomials \(P+Q\) and \(-P+Q\), respectively, tend to zero on the sequences and are thus identically zero. Within either phase group the leading polynomial degrees \(0,\ldots,p\) are distinct, so all coefficients in the original relation vanish. This gives \(m\ge2(p+1)\), a contradiction. The proof for \(j=0\) uses only \(d_0\cdot v\ne0\). [Differentiated incidence and the shell reduction](incidence-jets.md) · [Opposite polynomial phases in Lean](../InverseScattering/OppositePolynomialPhases.lean)

## Finitely many observations with the same exponent

The expansion, in \(C(S^2)\), at \((k_0,0)\) has the form
\[
 \Delta(k,d(\alpha))
 =(k-k_0)\partial_k\Delta(k_0,d_0)
     +\sum_{1\le|\beta|\le p} \alpha^\beta F_\beta
     +o(|k-k_0|+|\alpha|^p).
\]
Indeed the mixed and higher frequency terms are \(O(|k-k_0|^2+|k-k_0||\alpha|)\), and the angular remainder is \(O(|\alpha|^{p+1})\). Every displayed coefficient is real analytic in the observation direction. This follows by differentiating the compact-support far-field layer formula in the input parameters, since its observation dependence is through an entire exponential kernel. Restriction to any nonempty open aperture is therefore injective on their finite-dimensional complex span. Its aperture \(L^2\) norm is equivalent to the full \(L^2\) norm on that span. Point evaluations in the aperture also separate it, and at most its dimension many make the maximum of the sampled moduli a norm there. Applying norm equivalence and absorbing the small remainder proves (1) with the left side replaced by either the aperture norm or that finite maximum. The number of directions needed is at most \(1+p(p+3)/2\); their locations and the margin may depend on the fixed pair and the hypothetical match.

In particular every match of these fixed nested walls is isolated jointly in \((k,d)\). The matching set on any compact positive frequency band times \(S^2\) is finite. This estimate leaves open whether the set is empty. It strengthens the known input-jet rank test by controlling the mismatch uniformly over nonlinear approaches to the matched parameters.

## A stronger exponent at the axis of a body of revolution

For coaxial walls and an axial incident direction, replace \(p\) in (1) by the **least positive integer** satisfying \((p+1)(p+2)>m\). Thus a putative axial match with full complex multiplicity four or five separates *linearly* under joint small variations of frequency and direction. If only the two axisymmetric parity multiplicities are known, extra nonaxisymmetric eigenfunctions may contribute to \(m\).

Here is the additional rank argument. The full far-field difference transforms under a transverse rotation by the same unitary rotation on the observation sphere. Its full \(L^2\) norm depends on \(\alpha\) only through its radius. We may therefore prove (1) on a single signed meridian \(\alpha=(s,0)\) and use curve selection in the two real parameters \((\lambda,s)\). The case \(r\le pq\) is unchanged. If \(r>pq\), vanishing of the fixed-frequency difference along an arc \(s(t)=s_qt^q+\cdots\) through order \(pq\) implies vanishing of each fixed-frequency meridian derivative through order \(p\). A first nonzero derivative of order \(j\le p\) would contribute a nonzero term of order \(jq\). Rotating that meridian makes the homogeneous Taylor term of every degree \(j\le p\) vanish in every transverse direction. Polarization thus makes every mixed derivative of the full far field through degree \(p\) vanish.

For each transverse multi-index \(\beta=(a,b)\), \(|\beta|\le p\), we obtain both the corresponding differentiated total field on the shell and its complex conjugate. They form \((p+1)(p+2)\) independent complex modes. To check independence, continue a purported relation to the whole inner exterior. The incident terms have the form \(e^{ikz}P(x)+e^{-ikz}Q(x)\) for polynomials \(P,Q\), with a decaying scattered remainder. On every ray with nonzero vertical component the opposite-phase argument forces both restricted polynomials to vanish. These rays contain an open set, so \(P=Q=0\). On \(z=0\), each original differentiated plane wave gives the distinct monomial \((ik)^{a+b}x_1^a x_2^b\); the conjugate group gives the conjugate monomials. Thus all coefficients in both groups vanish. This contradicts the chosen \(p\), proving the claim. The finite-aperture conclusion follows from the same finite-dimensional argument above after the full-sphere estimate. This is a conditional resolution bound at the original axial wave. [Axial incidence jets](incidence-jets.md)
