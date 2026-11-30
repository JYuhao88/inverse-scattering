# Resolving trace mismatch with a polynomial of the inner resolvent

Use \(v,L,\mathcal T_\lambda,K\) and the spectral measure \(\nu\) of \(v\) from the [positive-resolvent range test](yukawa-trace-iteration.md). The frequency \(k>0\) and both walls are fixed. Define, for odd \(n\ge1\),
\[
 D_n(x)=\frac{\sin(n\arcsin x)}{nx},\qquad R_n(x)=\frac{1-D_n(x)^2}{x^2},
 \qquad J_n(p)=(R_n(L)v,v),
\]
with removable values \(D_n(0)=1,\ R_n(0)=(n^2-1)/3\). Then along \(n=3^j\), \(J_n\) increases to the squared matching mass or to infinity. In particular \(p\notin\mathcal T_\lambda\) exactly when some \(J_{3^j}(p)>\|Kp\|^2\).

## Positive polynomials using only modified Helmholtz solves

Write \(\theta=\arcsin x,\ m=(n-1)/2\). The normalized Dirichlet kernel \(D_n=n^{-1}\sum_{j=-m}^{m} e^{2ij\theta}\) is an even real polynomial of degree at most \(n-1\), since each \(\cos(2j\theta)\) is a polynomial in \(\sin^2\theta\). Its modulus is at most one. The zero of \(1-D_n^2\) at zero has order at least two. Expanding the squared kernel as a double sum and using \(|\sin((j-l)\theta)|\le |j-l||\sin\theta|\) gives
\[
 0\le R_n(x)\le\frac{2}{n^2}\sum_{j,l=-m}^m(j-l)^2=\frac{n^2-1}{3}.
\]
The bound is attained at zero by the small-angle expansion. For \(n\ge3\), \(R_n\) has degree \(2n-4\). With \(u=n^2x^2D_n^2=\sin^2(n\theta)\), tripling gives the exact identities
\[
 D_{3n}=D_n(1-4u/3),\qquad R_{3n}-R_n=(8/3)n^2D_n^4(1-2u/3)\ge0.
\]
For \(x\ne0\), \(D_n(x)\to0\) and \(R_n(x)\to x^{-2}\). The claim follows by monotone convergence on the ternary subsequence. Every quadratic form \(J_n\) is nonnegative independently of the subsequence. It can be evaluated via a Chebyshev expansion of \(R_n\) on \([-1,1]\) in at most \(2n-4\) applications of \(L\) for \(n\ge3\); each requires one solve with \(H+\lambda\). The value at zero uses the polynomial, so application never requires inversion of \(L\). A quantitative trace-distance bound follows as in the [range test](yukawa-trace-iteration.md), replacing \(M_N\) by \(J_n\) and \(\sqrt N\) by \(\sqrt{(n^2-1)/3}\).

## The growth constant from the measured far field

Near \(x=0\), the [outgoing flux calculation](yukawa-iteration-rates.md#the-weighted-spectral-measure) gives a smooth spectral density \(a(x)\) of \(\nu\). For the physical outer trace,
\[
 a(0)=\frac{\|\Delta A\|^2}{2\pi k},\qquad \Delta A=u_i^\infty-u_o^\infty .
\]
Consequently, over all odd \(n\),
\[
 \boxed{\quad \lim_{n\to\infty}\frac{J_n(p)}{n}=\frac{\|\Delta A\|^2}{3k}.\quad}
\]
At a match \(v=L\phi\) use the spectral measure of \(\phi\), with density \(a(x)/x^2\) near zero. Its continuous value there is \(2k^3\|GA'(\lambda)p\|^2/\pi\), with the density \(p\) held fixed in the energy derivative. Thus
\[
 \lim_{n\to\infty} n(\|\phi\|^2-J_n(p))=2k^3\|GA'(\lambda)p\|^2>0
\]
for any nonzero matching trace. Both formulas refer to the original pair at the specified real frequency.

For the first limit, discard \(|x|\ge r>0\), where \(R_n/n\le1/(nr^2)\). In the remaining integral set \(y=nx\). As \(n\to\infty\), \(D_n(y/n)\to\operatorname{sinc} y=\sin(y)/y\) and \(R_n(y/n)/n^2\le\min(1,1/y^2)\). The integral of \((1-\operatorname{sinc}^2 y)/y^2\) on the line is \(2\pi/3\). Indeed \(\operatorname{sinc}^2 y\) is the characteristic function of a sum \(Z\) of two independent uniform variables on \([-1,1]\). For \(y>0\), insert \(1/y^2=\int_0^\infty v e^{-vy}\,dv\) in the nonnegative integral of \((1-\cos(sy))/y^2\). Tonelli and elementary exponential integration give \(\int_0^\infty s^2/(v^2+s^2)\,dv=\pi|s|/2\). Doubling supplies the integral over the real line. Integrate the nonnegative integrand over \(Z\) and use \(\mathbb E|Z|=2/3\) from its density \((2-|u|)/4\) on \([-2,2]\). For the second limit the deficit is \(\int D_n^2\,d\nu_\phi\). Off the central interval \(nD_n^2\le1/(nr^2)\). In the central interval the rescaled \(D_n(y/n)^2\) is bounded by \(\min(1,1/y^2)\), with limit \(\operatorname{sinc}^2y\) of integral \(\pi\). Both claims follow by dominated convergence. The finite recurrence and sharp cap are [checked in Lean](../InverseScattering/YukawaChebyshev.lean). The [native Danus verification log](../experiments/danus/yukawa-filter/verification.jsonl) records two requests for elementary integral details and acceptance of the [expanded scalar-kernel proof](../experiments/danus/yukawa-filter/proposal.json). This is a model review of the scalar limits.

## Order of growth allowed by polynomial degree

Suppose \(P\) is a real polynomial of degree at most \(m\) with \(P\ge0\) and \(x^2P(x)\le1\) on \([-1,1]\). Write \(S(\theta)=1-\sin^2\theta\,P(\sin\theta)\), a trigonometric polynomial of degree at most \(h=m+2\) bounded by one on the real line. On its exponential variable, multiplying by the \(h\)-th power gives a polynomial of degree at most \(2h\). The maximum modulus principle on the unit disk and the reciprocal polynomial bound outside give \(|S(\theta+i s)|\le e^{h|s|}\). Cauchy's derivative estimate on a circle of radius \(1/h\) gives \(\sup_{\mathbb R}|S''|\le2e h^2\). Since \(S(0)=1\) and \(S'(0)=0\), Taylor's formula bounds \(P(x)\) by \(C h^2\) for \(|x|\le1/2\). Together with \(P\le1/x^2\), this implies
\[
  \int P\,d\nu=O_\nu(m+2)
\]
for each finite measure with bounded density near zero. Indeed the integral of \(\min(C h^2,1/x^2)\) near zero is \(O(h)\), while the remaining integral is bounded independently of \(h\). Thus the linear growth of \(J_n\) at any physical mismatch attains the greatest possible order among nonnegative polynomial lower estimates for \(x^{-2}\) of comparable degree. This is a degree comparison within that family of tests. It gives no lower bound on the work of other scattering algorithms. [Frequency resolution near a matching trace](yukawa-detuning.md)
