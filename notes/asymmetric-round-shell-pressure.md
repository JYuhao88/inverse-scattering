# Physical pressure separates asymmetric walls near a round Dirichlet shell

Fix \(0<a<b\), a compact positive band \(K=[k_-,k_+]\), and a common reference center, translated to zero below. Let \(D_i,D_o\) be smooth radial graphs of \(a+\rho_i(\omega)\), \(b+\rho_o(\omega)\) on \(S^2\), with \(\eta=\|\rho_i\|_{C^2}+\|\rho_o\|_{C^2}\) sufficiently small. They are strictly nested. Neither wall is required to have any symmetry. For each \(k\in K\), let \(T(k)\subset L^2(\partial D_o;\mathbb C)\) be the outer Neumann traces of the full Dirichlet eigenspace at \(k^2\) in \(\Omega=D_o\setminus\overline D_i\), and let \(g_o(k,d)\) be the actual outer Neumann trace for the unit plane wave in direction \(d\).

**There are \(\eta_0,\gamma>0\), uniform in both shapes, \(k\in K\), and \(d\in S^2\), such that**
\[
                 \operatorname{dist}_{L^2(\partial D_o)}(g_o(k,d),T(k))
                      \ge\gamma \qquad (0\le\eta\le\eta_0).
\]
In particular the one-wave far fields differ throughout this neighborhood, including at exact shell resonance and any multiplicity. The proof bounds the translation-pressure compression on the exact shell trace space by \(O(\eta)\); it does not separate individual moving eigenvalues inside a cluster. The example below has exact full multiplicity five, with both walls strictly convex and free of any nonidentity Euclidean symmetry.

## The round-shell pressure compression vanishes

Let \(A=\{a<|x|<b\}\). In angular degree \(\ell\), a reduced radial Dirichlet equation uses \(r h_\ell^{(1)}(kr)\) and its conjugate. Put \(h_\ell=h_\ell^{(1)}\) and use a continuous phase \(\theta_\ell(x)\) of \(h_\ell(x)\) for real \(x>0\). The Wronskian yields
\[
 \theta_\ell'(x)=1/(x^2|h_\ell(x)|^2).
\]
The finite positive square formula gives strict increase of \(|h_\ell(x)|^2\) with \(\ell\), coefficient by coefficient after the common leading term. The adjacent Wronskian also gives \(\operatorname{Im}(h_\ell\overline{h_{\ell+1}})=x^{-2}>0\), so the difference \(\theta_\ell-\theta_{\ell+1}\) is continuously represented in \((0,\pi)\). It is strictly increasing by the displayed derivative. If two adjacent degrees simultaneously obeyed the two-endpoint Dirichlet equation at the same \(k\), the change of their phase difference from \(ka\) to \(kb\) would be a multiple of \(\pi\), but it belongs to \((0,\pi)\). Thus no two adjacent degrees occur together. [Positive square formula](https://dlmf.nist.gov/10.49.E18) · [Wronskians](https://dlmf.nist.gov/10.50.E3)

For the outer normal of the round shell, multiplication by \(\nu\cdot d=\omega\cdot d\) sends a degree-\(\ell\) spherical harmonic into degrees \(\ell-1,\ell+1\). Indeed if \(H_\ell\) is a homogeneous harmonic polynomial, \((x\cdot d)H_\ell\) has Laplacian \(2\partial_d H_\ell\); subtract a scalar times \(|x|^2\partial_d H_\ell\) to obtain a harmonic polynomial of degree \(\ell+1\). The lower term drops out when \(\ell=0\). Consequently for every round eigenspace, including one containing more than one degree, multiplication by \(\nu\cdot d\) has zero compression to its outer normal traces. This uses the full angular spaces, not just their axial modes. [The original axial and ring pressure tests](axial-transfer-pressure.md#vanishing-compressed-pressure-in-separable-limits)

## Uniform control of moving exact eigentraces

Let \(L=-\Delta\) with Dirichlet domain \(H^2(A)\cap H^1_0(A)\). Map \(A\) to \(\Omega\) by \(F(r,\omega)=(r+(1-t)\rho_i(\omega)+t\rho_o(\omega),\omega)\) in polar coordinates, \(t=(r-a)/(b-a)\). For small \(\eta\) this is a diffeomorphism and \(\|F-\operatorname{Id}\|_{C^2}\le C\eta\). For an exact shell mode let \(v=u\circ F\). The change of variables in the Laplacian gives
\[
 \|(L-k^2)v\|_2\le C\eta\|v\|_{H^2(A)},\qquad v\in H^2(A)\cap H^1_0(A).
\]
The fixed round annulus estimate \(\|v\|_{H^2}\le C_A(\|Lv\|_2+\|v\|_2)\) and small-\(\eta\) absorption give \(\|v\|_{H^2}\le C_K\|v\|_2\). This proves the residual estimate with \(C_K\eta\|v\|_2\) on the right.

If a nonzero mode exists, the spectral theorem now places \(k^2\) within \(C_K\eta\) of a round eigenvalue \(\lambda\). For sufficiently small \(\eta\), this identifies a single distinct eigenvalue in the finite round spectrum up to \(k_+^2+1\), regardless of the degeneracy of that eigenvalue. Let \(P_\lambda\) denote its volume spectral projection. For all other round eigenvalues \(\mu\), the quotient \((1+\mu)/|\mu-k^2|\) is uniformly bounded. For the finitely many low levels use the separation of distinct round eigenvalues; for \(\mu\to\infty\) the quotient tends to one uniformly in \(k\in K\). Applying the bound to the spectral coefficients of \((L-k^2)v\), then using the same fixed annulus estimate, gives
\[
                 \|(I-P_\lambda)v\|_{H^2(A)}\le C_K\eta\|v\|_2 .
\]
On each of the finitely many reference eigenspaces, \(f\mapsto\partial_r f|_{r=b}\) is injective by boundary Cauchy uniqueness. Its smallest singular value in volume and surface \(L^2\) norms therefore has a common positive lower bound \(s\) over those spaces.

Pull an actual trace \(t=\partial_{\nu_o}u\) back unitarily to \(t^\flat\) on \(\partial B_b\), multiplying composition by the square root of the surface Jacobian. By the gradient transformation rule and \(C^2\) closeness, the difference of \(t^\flat\) and \(\partial_r v\) has \(L^2\) norm at most \(C\eta\|v\|_{H^2}\). Therefore
\[
 \|t^\flat-\partial_r P_\lambda v\|_2\le C_K\eta\|v\|_2,\qquad
 \|t^\flat\|_2\ge (s/2)\|v\|_2
\]
after reducing the deformation tolerance. These follow also for complex modes. A unit actual trace is thus \(O(\eta)\) from a bounded round eigentrace, with the same \(\lambda\) for every mode at this \(k\). The pulled-back normal \(\nu_o\circ F\) is \(\omega+O(\eta)\) in supremum norm. Since the reference compression is zero, one obtains
\[
 \beta(k,d):=\|P_{T(k)}M_{\nu_o\cdot d}P_{T(k)}\|\le C_K\eta .       \tag{1}
\]
Indeed bound the pairing of any two unit traces by substituting their two round approximants, applying the round zero, and estimating the differences by Cauchy–Schwarz. If \(T(k)=0\), set \(\beta=0\). The constants in (1) are controlled by fixed round estimates, the finite-cluster gaps, reference trace singular values, and the chart tolerance. No continuity of an individual moving eigenspace in \(k\) is assumed.

## The physical pressure and the trace distance

For the actual outer physical field, use pressure with the outward obstacle normal and outgoing convention \(u^s=e^{ikr}A_o(\omega)/r+O(r^{-2})\). The translation identity is
\[
       p_o:=-\int_{\partial D_o}(\nu_o\cdot d)|g_o|^2\,dS
                =2k^2\int_{S^2}(1-d\cdot\omega)|A_o(\omega)|^2\,d\omega .
\]
For completeness, with total \(u=p+s\) where \(p=e^{ikd\cdot x}\), the real tensor
\[
 \mathsf S=2\operatorname{Re}(\nabla u\otimes\overline{\nabla u})
                       +(k^2|u|^2-|\nabla u|^2)I
\]
is divergence-free by the Helmholtz equation. On the obstacle the Dirichlet condition gives \(\mathsf S\nu_o=|g_o|^2\nu_o\). Thus the wall integral equals the limit of the outward sphere flux. The incident-only flux is zero and the scattered-only flux tends to \(2k^2\int\omega |A_o|^2\). To compute the cross flux, on \(r=L\) use \(\nabla p=ikdp\), \(s=e^{ikL}A_o/L+O(L^{-2})\), and \(\nabla s=ik\omega e^{ikL}A_o/L+O(L^{-2})\). Its leading contribution is
\[
 2k^2L\,\operatorname{Re}
 \int_{S^2}(d+\omega)\overline{A_o(\omega)}
                       e^{-ikL(1-d\cdot\omega)}\,d\omega .
\]
The leading stationary coefficient at \(-d\) is zero. At \(d\), the phase has negative definite Hessian on the two-dimensional tangent space and the factor is \(-2\pi i/(kL)\); the resulting cross flux is \(-8\pi k\,d\,\operatorname{Im} A_o(d)\). The remainder tends to zero: the compact outgoing layer gives an expansion through \(L^{-2}\) with smooth angular coefficients, whose second-order cross term has size \(O(L^{-1})\) after stationary phase. Applying the same calculation to \(\operatorname{Im}(\bar u\partial_r u)\), whose sphere integral is zero, gives \(k\int |A_o|^2=4\pi\operatorname{Im} A_o(d)\). Substitution proves the displayed identity. [Equivalent translation derivation](axial-transfer-pressure.md#the-translation-identities)

For the reference ball of radius \(b\), put \(x=kb\) and \(\mu=d\cdot\omega\). In its Legendre expansion the outgoing amplitudes are \(i(2\ell+1)j_\ell(x)/(k h_\ell(x))\), by the separated Mie expansion and far-zone Hankel asymptotics. Weighted Cauchy–Schwarz with \(1-\mu\), whose integral on the sphere is \(4\pi\), yields
\[
 p_{B_b}\ge\frac{2k^2}{4\pi}
       \left|\int_{S^2}(1-\mu)A_{B_b}\,d\omega\right|^2
     =8\pi\left|\frac{j_0(x)}{h_0(x)}-\frac{j_1(x)}{h_1(x)}\right|^2
     =\frac{8\pi x^2}{1+x^2}.
\]
For the last equality use \(j_\ell=(h_\ell+\overline h_\ell)/2\) and \(h_1/h_0=1/x-i\), so the modulus of the difference is \(1/|1/x-i|\). This is a strictly positive reference measurement bound for every \(d\).

Set \(p_*={8\pi(k_-b)^2}/{(1+(k_-b)^2)}>0\). Continuity of the pulled-back physical Neumann trace near the ball, uniformly in the compact \((k,d)\) set, gives \(p_o\ge p_*/2\) and \(\|g_o\|_2\le M\) for some \(M\) on a sufficiently small \(C^2\) neighborhood. The standard analytic direct dependence on the pulled-back wall in \(C^{1,\alpha}\), for \(0<\alpha<1\), applies since \(C^2\) closeness implies \(C^{1,\alpha}\) closeness. Either the boundary layer operators for the Neumann trace or the pulled-back elliptic estimate gives the stated \(L^2\) continuity. [Dalla Riva–Luzzini–Musolino, Theorems 4.1 and 4.3](https://arxiv.org/abs/2110.05393)

Let \(t=P_{T(k)}g_o\). Since \(\|t\|\le\|g_o\|\) and the multiplier \(\nu_o\cdot d\) has norm at most one, the pressure difference is bounded by
\[
 p_o\le \beta(k,d)\|g_o\|_2^2
                      +2\|g_o\|_2\|g_o-t\|_2 .
\]
This is an explicit pointwise criterion using actual traveling pressure. Reduce \(\eta_0\) so \(C_K\eta_0 M^2\le p_*/4\). Now \(\operatorname{dist}(g_o,T(k))\ge p_*/(8M)\). At an exact far-field match, Rellich and strict separation would give \(g_o\in T(k)\) by restricting the physical inner total to the shell. This proves the two conclusions. The test uses no comparison of the sizes of the individual moving eigenvalues or the far fields of the two perturbed walls. [Shell Cauchy criterion](shell-matching.md)

## A tested exact fivefold resonance with no wall symmetry

Use \(a=1/3,\ b=1\), and let \(k_*^2\) be the first degree-two radial eigenvalue of \(A\). This is an isolated eigenvalue of full multiplicity five, since degree-zero and degree-one first levels are lower and higher angular levels and all second radial levels are strictly above it. In particular \(k_*^2=\lambda_5(A)\). [Degree-two annular ordering](annular-discrepancy-count.md#computing-the-sixth-threshold)

For small \(\epsilon>0\) prescribe the inner radius \(a-\epsilon^2 f(\omega)\) and an outer radius \(1+\epsilon V(\omega)+h(\omega)\), where
\[
\begin{aligned}
 f(\omega)&=10+\omega_1^2+2\omega_2^2+3\omega_3^2
                             +\sum_{j=1}^3 P_3(\omega_j),\\
 V(\omega)&=P_6(\omega_3)+P_7(\omega_3)
         +\omega_1 P'_7(\omega_3)+2\omega_1\omega_2 P''_7(\omega_3).
\end{aligned}
\]
Take \(h\) in the fifteen-dimensional real space \(\mathcal H_0\oplus\mathcal H_2\oplus\mathcal H_4\), where \(\mathcal H_\ell\) is the spherical harmonic space of degree \(\ell\). The last two terms of \(V\) are degree-seven harmonics. They are obtained by differentiating the zonal \(P_7\) under rotations, once for the first term and successively in the two transverse directions for the second term.

At the round seed the five eigenfunctions are \(u_j(r,\omega)=f_2(r)Y_j(\omega)\), with \(Y_j\) an orthonormal basis of \(\mathcal H_2\) and \(f'_2(1)\ne0\) by the radial ODE. Pull the varying shell back by the above radial diffeomorphism and use the analytic energy and mass forms. The Riesz projection on the isolated cluster and mass-orthonormalization of the projected seed frame give an analytic real symmetric \(5\times5\) compression \(\mathcal L(\epsilon,h)\). Its \(h\) derivative at the seed is the matrix
\[
                \bigl(-|f'_2(1)|^2\int_{S^2} hY_jY_l\,d\omega\bigr)_{jl}.
\]
This is the Hadamard form for a Dirichlet eigenspace at one eigenvalue. It can be seen directly by differentiating the pulled-back energy in the orthonormal frame, integrating the two differentiated eigenfunctions by parts at the seed, and using that their Eulerian boundary derivatives under the shape change are \(-h\,\partial_\nu u_j\), while the frame terms cancel by mass orthonormality. [Analytic moving-cluster frame and Hadamard argument](convex-shell-resonance-tuning.md#uniform-inversion-despite-the-shrinking-spectral-gap) · [Lamberti–Lanza de Cristoforis](https://www.cambridge.org/core/journals/glasgow-mathematical-journal/article/an-analyticity-result-for-the-dependence-of-multiple-eigenvalues-and-eigenspaces-of-the-laplace-operator-upon-perturbation-of-the-domain/02040795882264FC6D7810E270B1D8C2)

This derivative is an isomorphism. In homogeneous polynomial coordinates \(\mathcal H_2\) is the space of traceless quadratics. Products of two such quadratics span all quartic monomials. The mixed squares \(x_i^2x_j^2\) and terms \(x_i^2x_jx_l\) are products of mixed quadratics. With these in hand, obtain \(x_i^3x_j\) from \(x_i x_j(x_i^2-x_l^2)\), and \(x_i^4\) from \((x_i^2-x_j^2)(x_i^2-x_l^2)\); \(i,j,l\) are distinct in these formulas. Restrictions of quartics to the unit sphere are exactly \(\mathcal H_0\oplus\mathcal H_2\oplus\mathcal H_4\) by harmonic decomposition. Thus orthogonality of \(h\) to all products forces \(h=0\), and both matrix and control spaces have dimension fifteen. Since \(V\) has only degrees six and seven and the first-order inner velocity is zero, the \(\epsilon\) derivative of the cluster matrix at the seed vanishes. The implicit function theorem therefore gives an analytic \(h(\epsilon)=O(\epsilon^2)\) in this finite-dimensional space with \(\mathcal L(\epsilon,h(\epsilon))=k_*^2 I\). The cluster rank remains five and is isolated from all other eigenvalues, giving exact full multiplicity. Strict convexity and strict nesting persist by \(C^2\) closeness.

Both resulting bodies have trivial Euclidean symmetry for all sufficiently small positive \(\epsilon\). For the first variation \(f\), its degree-two part has three distinct principal axes, so an orthogonal symmetry must be a coordinate sign change. Its odd degree-three part removes every nonidentity sign change, as seen by evaluating \(\sum_jP_3(\omega_j)\) at the three coordinate unit vectors. For \(V\), its degree-six part attains its maximum only at \(\pm e_3\), by the strict inequality \(|P_6(t)|<1\) on \((-1,1)\). The degree-seven part takes values \(1,-1\) there, so a symmetry must fix \(e_3\). The first cosine azimuthal moment requires that the action in the transverse plane be the identity or reflection across the \(x_1\)-axis. The second sine moment removes that reflection. Both moments are nonzero functions of latitude. The strict Legendre inequality follows also by averaging \((t+i\sqrt{1-t^2}\cos\phi)^6\) for \(0\le\phi\le\pi\), whose modulus is strictly below one almost everywhere when \(|t|<1\).

To pass from these first variations to exact bodies, a bounded body's rigid symmetries fix its centroid. Both first profiles have no degree-one term, so the centroid shift is of higher order than the leading radial perturbation, by the polar integral for the first moment. Recentering therefore preserves the same leading radial variation uniformly in angle. If there were nontrivial symmetries along a sequence \(\epsilon\downarrow0\), one could choose in each symmetry group a member a fixed distance from the identity. An orientation-reversing member already has such distance, and some power of every nonidentity rotation has rotation angle bounded away from zero. Compactness gives a nonidentity limiting orthogonal symmetry of the leading radial variation, a contradiction for either profile. The re-centered graphs are well defined for small \(\epsilon\) by strict convexity and the centroid being interior.

Since \(f>0\), the inner is contained in \(B_{1/3}\) and any ball it contains has radius at most \(1/3\), whatever its center. At the two outer axial directions, \(V(e_3)+V(-e_3)=2\). The separation of these radial wall points is \(2+2\epsilon+O(\epsilon^2)>2\); every enclosing ball has radius strictly larger than one. Thus for **any** concentric bounding annulus of this pair, its fifth eigenvalue is strictly below \(k_*^2\). This follows by comparing its radial interval with \((1/3,1)\), translating both annuli to zero, and applying strict Dirichlet domain monotonicity since the larger annulus contains an extra open set. In particular the fifth-level annular and rotational tests do not decide this family. The measured-pressure test above applies to every incident direction at the fixed \(k_*\), with a positive \(L^2\) distance from the entire five-dimensional resonant trace space. The perturbation interval and norm constant follow by the local estimates and the implicit function theorem. No numerical radius for this interval is asserted.

Native Danus [fact 2dfc13ed72936389](../experiments/danus/signed-runs/asymmetric-round-shell-pressure/2dfc13ed72936389.md) accepted the pressure-compression estimate, physical uniform gap and exact asymmetric fivefold construction. [Signed review receipt](../experiments/danus/signed-runs/asymmetric-round-shell-pressure/receipt.json)

## All frequencies for each fixed tuned pair

For each sufficiently small **fixed** positive \(\epsilon\) in the exact fivefold family above, there is a pair-dependent \(c_\epsilon>0\) such that every \(k>0\) and every unit incident direction satisfy
\[
  \operatorname{dist}_{L^2(\partial D_o)}(g_o(k,d),T(k))
                       \ \ge c_\epsilon(1+k)^{2/3}.                     \tag{2}
\]
The exact fivefold tuning remains at \(k_*^2\). The family converges in the smooth topology. The direct high-frequency separation below uses a \(C^3\) neighborhood of the fixed-gap round pair, and the growing part of (2) uses a fixed smooth positive-curvature outer wall. The earlier band result needs only small \(C^2\) distance and gives a lower constant uniform over its prescribed positive band and both shapes.

### Separation by every prescribed wave

The constructed inners converge smoothly to \(B_{1/3}\). Hence the [all-frequency near-ball consequence](moving-wall-upstream.md#an-all-frequency-near-ball-consequence) gives qualitative separation against any strict smooth enclosure once \(\epsilon\) is small. For the specified two-wall family, here is an independent argument avoiding the moving upstream construction.

The inners have a common positive star support about zero and a common volume and radius upper bound. Their physical total Neumann densities \(g_i\) satisfy \(\|g_i\|_{L^1}\le C(1+k)\) uniformly. In fact the two-sided Morawetz–Ludwig identity applied to the outgoing layer of \(g_i\), which equals the incident wave inside and minus the scattered wave outside, gives
\[
 \|\sqrt w\,g_i\|_2\le
 2\|(x\cdot\nabla+1-ik|x|)e^{ikd\cdot x}/\sqrt w\|_2,\qquad
 w=x\cdot\nu_i.
\]
The multiplier on the incident wave has modulus at most \(1+2k\max|x|\). By Cauchy–Schwarz, \(w\ge h>0\) on every inner wall, and \(\int w\,dS=3|D_i|\), this gives \(\|g_i\|_1\le6|D_i|(1+2k\max|x|)/h^2\). [Two-sided Morawetz–Ludwig identity, Spence et al., equations (2.14), (2.15), (4.12)](https://people.bath.ac.uk/eas25/papers/scom.pdf)

On the round outer sphere, choose a support direction \(n\perp d_0\) for a reference incident direction \(d_0\). At its support point \(p=bn\) choose a chart \(X\) with first tangent \(d_0\). For \(y\) in a fixed closed neighborhood of the inner ball, \((p-y)\cdot n\) has a uniform positive lower bound. Therefore
\[
  \left.\partial_1(|X-y|-d_0\cdot X)\right|_{p}
    =\frac{p-y}{|p-y|}\cdot d_0-1<0
\]
uniformly in such \(y\). The strict inequality persists on a small chart, transported to every small-\(\epsilon\) outer wall, and for \(d\) near \(d_0\). Use a smooth, compactly supported chart weight \(\chi\) with integral one. The physical inner total has the demodulated average
\[
 J=\int\chi(q)e^{-ikd\cdot X(q)}u_i(X(q))\,dq=1+O(k^{-1}).
\]
Indeed its incident average is exactly one, while its outgoing single layer tested with this weight is \(O(k^{-2})\|g_i\|_1\). Two integrations by parts in the first chart coordinate suffice, with no endpoints and with uniform bounds through three chart derivatives. A finite incidence cover gives one common high threshold \(K_0\) for \(|J|\ge1/2\). At exact matching the inner total vanishes on the outer wall, contradicting this average. [Transverse support estimate](transverse-support-frequencies.md#the-exact-test-at-a-transverse-support-point)

All shells lie in the fixed ball \(B_{2b}\), so \(k^2<\lambda_1(B_{2b})\) prevents a shell mode by Dirichlet monotonicity, and therefore prevents a match. On the remaining compact positive band through \(K_0\) use the \(C^2\) pressure theorem above, shrinking the family's deformation interval once. This gives all-frequency separation for the family using only smooth fixed-gap estimates.

### From separation to the growing distance

For a fixed member, the inner exterior has a polynomial cutoff outgoing Dirichlet resolvent at every sufficiently large real \(k\). It is star-shaped about zero with a positive margin and a positive inradius. The standard star-shaped estimate applies to arbitrary compactly supported volume forcing in its exterior. The fixed outer wall is strictly convex and smooth with both principal curvatures positive everywhere. Hence the [general three-dimensional transverse trace estimate](transverse-farfield-trace-growth.md#general-three-dimensional-walls) gives \(\operatorname{dist}(g_o,T(k))\ge c'_\epsilon k^{2/3}\) for \(k\ge K_\epsilon\), uniformly in \(d\). The relevant primary results are the star-shaped case of Chandler-Wilde et al., Theorem 1.10 and (1.13), and Galkowski–Spence, Theorem 2.10(c), for the outgoing free single layer on this convex outer wall. [Outgoing resolvent](https://arxiv.org/abs/1708.08415) · [Convex single-layer bound](https://arxiv.org/abs/1807.09719)

One can check that this estimate tests the **actual** \(L^2\) trace at every resonance. For an arbitrary shell mode \(v\), glue \(u_i-v\) in the shell to \(u_i-u_o\) outside. The common Dirichlet trace on the interface is \(u_i|_{\partial D_o}\); the distributional source of \(-\Delta-k^2\) is the surface density \(r=g_o-\partial_{\nu_o}v\). The glued field is outgoing and has zero inner trace. Let \(G_i^+\) be the outgoing Dirichlet Green kernel of the inner exterior. Then \(J=\int_{\partial D_o} r\, G^+_i b_k\,dS\), where \(b_k\,dS=\chi(q)e^{-ikd\cdot X(q)}\,dq\). This is bilinear reciprocity, with no conjugation. The free potential \(L_k=S_k b_k\) is \(O(k^{-N})\) in \(C^1\) on a neighborhood of the inner solid for every fixed \(N\), by further integrations in the same chart coordinate. For a volume cutoff \(\psi=1\) near the inner wall supported in that neighborhood, \(G_i^+ b_k-(1-\psi)L_k\) has zero inner trace and a compact volume commutator source of size \(O(k^{-N})\) in \(L^2\). The star-shaped resolvent estimate and a fixed outer-boundary trace inequality keep this correction rapidly small. The free-layer bound gives \(\|L_k\|_{L^2(\partial D_o)}\lesssim_\epsilon k^{-2/3}\|b_k\|_2\), and the chart density norm is bounded independently of \(k,d\) on the finite cover. Cauchy–Schwarz and \(|J|\ge1/2\) therefore give the stated \(k^{2/3}\) bound by taking the infimum over all \(v\). [Interface source and sign](local-neumann-trace-distance.md#the-signed-source-and-the-local-testing-kernel) · [Reciprocal correction](transverse-green-correction.md)

For the remaining \(0\le k\le K_\epsilon\), the shell has finitely many eigenfrequencies. At a positive eigenfrequency \(k_j\), the finite-dimensional space \(T(k_j)\) is fixed as \(d\) varies. A zero distance would give a shell mode whose outer derivative equals \(g_o\). Gluing that mode to \(u_o\) across the common zero Dirichlet trace and the equal normal derivative gives a sound-soft solution exterior to \(D_i\) with the same incident wave and outgoing scattered part. Exterior uniqueness would then force equal far fields, already excluded. Thus the distance has positive minimum over \(d\) at each of these finitely many frequencies.

Off the shell spectrum \(T(k)=\{0\}\). The outer physical trace is continuous in \((k,d)\) down to zero. The zero-frequency scattered part is the decaying harmonic solution with boundary value \(-1\), so the total field is one minus the capacitary potential. Its Neumann trace is nonzero by the boundary point lemma. At every positive \(k\) a zero Neumann trace, together with the zero Dirichlet value, contradicts boundary Cauchy uniqueness and the unit plane-wave incidence at infinity. Compactness therefore gives a positive lower bound for the trace norm on this whole compact band. Taking its minimum with the finitely many resonant distance minima gives a positive lower bound on the entire band. [Normal trace continuity including the static limit, Dalla Riva–Luzzini–Musolino, problem (2) and Theorem 4.3](https://arxiv.org/html/2110.05393v2)

Together with the high-frequency bound this implies (2), absorbing the bounded factor \((1+k)^{2/3}\) on the compact part into \(c_\epsilon\). This argument uses continuity of the physical trace and only compares it to a **fixed** trace space at each shell eigenfrequency. The constant in (2) is for an individual pair. The result extends the all-frequency trace growth conclusion for prescribed axisymmetric parities to an exact full-multiplicity family with no rigid symmetry on either wall. [Earlier symmetric families with all-frequency growth](convex-shell-uniform-neumann-gap.md)

Native Danus [fact d94cbdbafca888aa](../experiments/danus/signed-runs/asymmetric-round-shell-all-frequency/d94cbdbafca888aa.md) accepted (2) for these fixed pairs using the direct transverse-support argument. [Signed review receipt](../experiments/danus/signed-runs/asymmetric-round-shell-all-frequency/receipt.json)
