# Six outer-wall moments test the singular double-resonance case

Fix one axial plane wave and a positive wavenumber. Assume both physical exteriors are connected. Assume the smooth strictly nested walls are coaxial and share an equatorial mirror plane, and the shell has exactly two real axisymmetric Dirichlet modes at \(k^2\) in each mirror parity. On the outer wall \(\Gamma\) take the two physical total fields for cosine and sine incidence, recovered by reflecting the single traveling-wave solution. Write \(g=(x_+,y_+,x_-,y_-)\) for the real and imaginary parts of their Neumann traces, \(T_+,T_-\) for the corresponding real shell eigentrace spaces. Use the same normal on both sides of the outer wall. Fix a positive finite wall measure \(\mu\) equivalent to surface area with positive smooth density. Below all four traces and both spaces can also be multiplied by the same prescribed length to make them dimensionless. [Exact matching criterion](shell-matching.md) · [Parity decomposition](measured-radiation-rank.md)

The trace from the whole shell eigenspace to its outer wall is injective. To see this even for a disconnected shell, join a point of each shell component to infinity inside the inner exterior. At the first exit from the outer solid, a small connected one-sided wall chart is clear of the inner obstacle and meets that component. It therefore supplies an open outer patch on that component. Zero normal trace everywhere on the outer wall, together with homogeneous Dirichlet data, implies zero on each such component by Cauchy uniqueness. The inner-wall analogue below uses a connected shell, or more generally injectivity of its inner trace.

## A lower bound using bounded probes

Use the six coordinates
\[
 Q(g)=(x_+^2,\sqrt2 x_+y_+,y_+^2,\ x_-^2,\sqrt2 x_-y_-,y_-^2).
\]
Choose six bounded real probes \(w=(w_1,\dots,w_6)\). Put \(W=\mathrm{ess\,sup}_{\Gamma}|w|_2\) and \(A(g)=\int_\Gamma w Q(g)^{\mathsf T}\,d\mu\). Set \(G=\|g\|_{L^2(\mu;\mathbb R^4)}>0\), and let \(\delta\) be the square root of the sum of the four squared distances from the physical traces to their respective spaces. A match requires \(\delta=0\).

Choose real \(L^2(\mu)\)-orthonormal bases of \(T_\pm\) and form \(B\) by replacing the two physical pairs in \(A\) with these basis pairs. Write \(\sigma(M)\) for the smallest singular value and \([s]_+=\max(s,0)\). For \(W>0\),
\[
 \boxed{\displaystyle \delta\ \ge\
  \frac{[\,\sigma(A(g))-G^2\,\sigma(B)\,]_+}{2WG}.}                 \tag{1}
\]
Both singular values are for six-by-six **real** matrices. Orthogonal changes of the two orthonormal trace bases induce orthogonal changes on their symmetric squares, so \(\sigma(B)\) is independent of those choices. No eigenfunction normalization is required to use the singular version below.

To prove (1), project each physical trace onto its own \(T_\pm\), giving the four-vector \(t\) with \(\|g-t\|_2=\delta\) and \(\|t\|_2\le G\). Each block of \(Q\) is the isometric coordinate representation of \(v v^{\mathsf T}\) with the Frobenius norm on real symmetric two-by-two matrices. The block-diagonal pair is the orthogonal projection of \(g g^{\mathsf T}\) keeping just the two parity blocks. Therefore
\[
 |Q(g)-Q(t)|_2\le(|g|_2+|t|_2)|g-t|_2,\qquad
 \|A(g)-A(t)\|_{\rm op}\le\|A(g)-A(t)\|_{\rm F}\le 2WG\delta .
\]
Within a single two-coordinate block one can sharpen the squared pointwise bound to \(|u-v|^2|u+v|^2-2(u_1v_2-u_2v_1)^2\), which is exactly the squared Frobenius difference. The second inequality uses the norm of the rank-one integrand and Cauchy–Schwarz on the wall. In the orthonormal bases the two real fitted coefficient matrices \(L_+,L_-\) satisfy \(\|L_+\|_{\rm F}^2+\|L_-\|_{\rm F}^2=\|t\|_2^2\). The induced change \(C\) of the six quadratic columns has operator norm at most \(\max_\pm\|L_\pm\|_{\rm op}^2\le G^2\), since the underlying map on each block is \(H\mapsto L_\pm H L_\pm^{\mathsf T}\) or its transpose. Thus \(A(t)=BC\), even when a fitted pair is linearly dependent. Testing on a unit *left* minimizing vector of \(B\) gives \(\sigma(BC)\le\|C\|_{\rm op}\sigma(B)\). The singular-value perturbation inequality yields (1). [Lean coordinate change, moment factorization and operator perturbation](../InverseScattering/QuadraticTraceMoments.lean)

If the six shell trace products obey one nontrivial linear relation on the outer wall, then \(\sigma(B)=0\) for **every** choice of probes. This includes every point where the *two-wall* fixed-\(k\), exact \((2,2)\) spectral constraint has non-surjective derivative. In fact it includes points where only the derivative restricted to motions of the outer wall fails to be onto. Use the Hadamard product formula and dualize its finite-dimensional range. Changing from shell-mass to trace-orthonormal bases does not affect the existence of a relation. Consequently
\[
                         \delta\ge\frac{\sigma(A(g))}{2WG}.          \tag{2}
\]
At least one of the four real trace distances is at least half the right-hand side. For a given physical outer wall with \(\sigma(A(g))>0\), the estimate holds simultaneously over **all** strictly nested candidate inner walls with this defect at that frequency. In particular every actual match at exact \((2,2)\) with that physical wall would have to be regular using outer motions alone. This tests the singular branch of the uniqueness problem without knowing the candidate eigentraces. The analogous necessary rank test on the inner wall uses its physical direct solution and the inner trace projections. A positive \(\sigma(A(g))\) by itself leaves regular matches possible. The six probes are boundary functionals for a specified trial wall, not six far-field observations. [Hadamard rank and equatorial tests](resonant-trace-constraint-rank.md)

## Explicit 3D spherical certificate

Let \(\Gamma\) be a sphere of radius \(a\), take the dimensionless traces \(a\partial_\nu u\) and use normalized area \(dS/(4\pi a^2)\). At \(b=ka=17\), use Legendre probes of degrees \(0,2,4,6,12,36\) in \(\mu=\cos\theta\), hence \(W\le\sqrt6\). Outward-rounded interval arithmetic gives
\[
 \det A\in(99589,99590),\qquad \sigma(A)>0.7066,\qquad
 G<14.834,\qquad \delta>0.0097
\]
for every outer-wall rank-deficient exact-double shell as above. On the whole closed band \(16.9998\le ka\le17.0002\), the same matrix of physical moments has \(\sigma(A)>0.3538\) and (2) gives \(\delta>0.00486\). These two distance bounds are conditional on the spectral defect. They also persist with slightly weakened constants in a neighborhood of the reference wall by continuity. [Executable Arb certificate](../experiments/certify_sphere_quadratic_traces.py)

In each standing trace the coefficient of \(P_\ell\) is
\[
 c_\ell(b)=\frac{-i(2\ell+1)(-1)^{\lfloor\ell/2\rfloor}}
                   {b\,h_\ell^{(1)}(b)},
\]
using even degrees for cosine and odd degrees for sine. This follows by differentiating the Dirichlet partial wave at the wall and taking its radial Wronskian. The positive polynomial for \(b^2|h_\ell^{(1)}(b)|^2\) bounds \(|c_\ell|\) above by \((2\ell+1)b^\ell/(2\ell-1)!!\). From \(\ell=93\) the consecutive majorant ratio \(b(2\ell+3)/(2\ell+1)^2\) decreases and is less than one. The script sums this absolute tail geometrically. For the degree-92 truncation each probe integrand is a polynomial of degree at most 220. The 112-point Gauss–Legendre rule integrates it exactly with weights divided by two. The script encloses its nodes, weights and arithmetic, adds a uniform product-tail enclosure to every entry, then bounds \(\sigma(A)\) from below by \(1/\|A^{-1}\|_{\rm F}\). The joint trace norm uses Legendre orthogonality and the tail. [Plane-wave expansion](https://dlmf.nist.gov/10.60.E7) · [Wronskian](https://dlmf.nist.gov/10.50.E1) · [Positive Hankel sum of squares](https://dlmf.nist.gov/10.49.iv)

For the band estimate, \(|c_\ell(b)|\) is nondecreasing in \(b\) by the same positive polynomial. For \(\ell\ge1\), \(|h_{\ell-1}/h_\ell|\le1\) since every common coefficient of the positive polynomial is nondecreasing in degree. The recurrence \((b h_\ell)'=b h_{\ell-1}-\ell h_\ell\) then yields \(|c_\ell'|\le(1+\ell/b)|c_\ell|\), and \(|c'_0|=|c_0|\). Bound each finite derivative at every band point by the right endpoint modulus and the left endpoint denominator. Legendre orthogonality bounds the \(L^2\) derivative of the truncation. Add the two endpoint-dominated tails to compare with the central physical trace, then apply the same moment perturbation bound used in (1). [Spherical Hankel derivatives](https://dlmf.nist.gov/10.51)

## Which outer shapes this tests

At any prescribed \(k>0\), let the trial outer wall range over positive smooth radial graphs \(r(\mu)\) of revolution about the origin, even in \(\mu\) and smooth at the poles. Use fixed angular measure and the indicated fixed Legendre probes on the reference sphere, identifying each surface by its radial parametrization. These measures are equivalent to the respective surface measures. Use the fixed length \(17/k\) to normalize all four traces at that frequency. Then \(\det A\ne0\) is an **open dense condition on these outer walls** in the smooth topology. Indeed, from any such \(r\) to the constant \(17/k\) the affine radial interpolation stays positive. The direct Dirichlet-to-Neumann map pulled back to the reference sphere depends real analytically on this shape parameter, including the incident datum and its normal derivative. Squaring, multiplying and integrating preserves real analyticity here. The determinant is nonzero at the spherical endpoint by the certificate. Its zeros on the segment are isolated and finite by analytic extension to an open interval containing the compact segment. Thus arbitrarily short motions along this particular interpolation reach full physical rank. The statement also holds among real-analytic radial graphs in the inherited smooth topology by using the same interpolation. [Dalla Riva–Luzzini–Musolino, Corollary 4.4](https://arxiv.org/abs/2110.05393)

For any fixed wall where this determinant is nonzero at even one positive wavenumber, the same six angular moments are nonsingular except at a locally finite set of positive wavenumbers, by frequency analyticity. Any nonzero scalar trace normalization preserves this rank statement. This includes an open dense class of radial walls by applying the preceding argument at any one reference wavenumber. It gives no shape-independent exceptional frequency list. Density here is in the space of outer walls; it does not assert relative density on a prescribed singular shell stratum. Exact \((2,2)\) is essential to concluding rank defect of these six products from a singularity of the full shape constraint. Extra eigendirections can change the relevant target and its size.

## Transfer to shells with both multiplicities realized

The [planar disk certificate](disk-quadratic-trace-certificate.md) uses six cosine probes of orders \(0,2,4,6,10,36\) in normalized meridian measure \(d\alpha/(2\pi)\). Throughout the certified \((1,12)\) crossing box it gives \(\sigma(A)>2.14\) and \(G<17.43\). The limiting two real shell trace spaces are spanned by \(\cos\alpha,\cos(12\alpha)\) and \(\sin\alpha,\sin(12\alpha)\), respectively. In probability measure their orthonormal bases have the common normalization \(\sqrt2\). The identity \(\cos^2\alpha+\sin^2\alpha=\cos^2(12\alpha)+\sin^2(12\alpha)\) makes the limiting matrix \(B\) singular.

Apply (1) to the three-dimensional tori with both multiplicities exactly two. Use normalized physical surface area \(dS/|\Gamma_R|\) and the same poloidal cosine probes in the fixed meridian coordinate. The measure on that coordinate tends smoothly to \(d\alpha/(2\pi)\). The physical traces converge in \(L^2\), and the four shell traces of a continuous spectral frame converge after rescaling as in the [exact-double construction](double-ring-physical-traces.md#transferring-the-probes-and-the-lower-bound). Orthonormalizing each trace frame for probability measure preserves convergence since the limiting trace Gram matrices are positive definite. It follows that \(G_R\to G_*,\,A_R\to A_*,\,B_R\to B_*\). Formula (1) therefore proves **\(\delta_R>0.025\) for all sufficiently large finite \(R\)**, since \(2.14/(2\sqrt6\cdot17.43)>0.025\). This uses the near-singular estimate even if \(B_R\) is invertible at every finite \(R\). It does not assume that a rank-deficient two-wall shape constraint has been constructed. The earlier linear probes give the stronger separation of every nonzero combination in each sector; the present certificate verifies a different quadratic observable on those same realized shells.

## A version for any two shell multiplicities

For arbitrary finite multiplicities use \(N\) bounded wall probes. Let \(S\subset\mathbb R^N\) be the span of their moment columns for **all** within-parity products of shell basis traces, including mixed products in each parity. The four nearest shell traces \(t\) still satisfy \(\mathrm{range}\,A(t)\subset S\) and \(\|t\|_2\le G\). Projecting the measured matrix onto the orthogonal complement gives
\[
                 \delta\ \ge\ \frac{\|P_{S^\perp}A(g)\|_{\rm op}}{2WG}.
\]
Each parity can use its own product span and its own two-component physical norm in this argument. A positive right side certifies mismatch for a specified shell without a simplicity or rank-defect hypothesis. A vanishing projection does not imply a match, since the moment columns must also arise from a common pair of linear combinations of the shell traces.
