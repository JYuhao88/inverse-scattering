# Proper projection in an analytic meridian deformation

The [near-prolate theorem](near-prolate-arbitrary-inner.md) excludes smooth matching inners near one reference in a complex annulus norm. Carrying that exclusion along a deformation requires control of the complex common-zero set throughout the deformation. The proposition below gives a sufficient condition and an exact criterion within that condition. A fixed-frequency Helmholtz example shows why joint analyticity alone is insufficient.

## The controlled projection criterion

Let \(T\subset\mathbb C\) be a connected open set of deformation parameters containing the real path of interest. Let \(S,V\subset\mathbb C\) be connected open sets for \(s=\rho^2\) and the height \(z\), respectively. Suppose \(F,G\) are holomorphic on \(T\times S\times V\). For a scattering application these are the continued physical field and its Schwarz reflection, after division by the known reference wall factor when present in the chart. If parameters are complexified on conjugation-invariant domains, the reflected family is \(G(t,s,z)=\overline{F(\bar t,\bar s,\bar z)}\), with reflection of the known factor included in the division. At real parameters a real nodal patch off that wall provides common zeros of the divided pair.

Set
\[
 Z=\{(t,s,z):F(t,s,z)=G(t,s,z)=0\},\qquad
 \pi(t,s,z)=(t,s).
\]
Assume that \(\pi:Z\to T\times S\) is proper. A concrete verification is to use a bounded height domain \(V\), extend both functions across its closure, and exclude simultaneous zeros on \(\partial V\) for all \((t,s)\). For a compact subset of the base, its product with \(\overline V\) is compact, and the side clearance then places every limit of common zeros in \(V\). Properness also works with moving height domains if the same compactness of inverse images is established. [Proper analytic images](https://www-fourier.ujf-grenoble.fr/~demailly/source_files/analgeom/agbook.pdf)

Each \((t,s)\)-fiber is a compact analytic subset of the open height domain, hence finite. Remmert's theorem gives an analytic image \(E=\pi(Z)\subset T\times S\). For every fixed \(t\),
\[
 \text{the common zeros at }t\text{ contain a complex curve}
 \quad\Longleftrightarrow\quad
 \{t\}\times S\subseteq E .
\]
Indeed any curve has nonconstant \(s\)-projection by finiteness of the fibers. The slice \(E_t=\{s:(t,s)\in E\}\) is analytic in the connected \(S\). An accumulation in that slice forces \(E_t=S\). Conversely, if \(E_t=S\), choose distinct \(s_n\to s_*\) in \(S\) and a zero at each \(s_n\). Properness gives a subsequence converging to a zero over \(s_*\). The common-zero set at fixed \(t\) has a non-isolated point and thus a positive-dimensional local analytic component. The finite fibers again exclude a vertical component. This is a criterion for a complex curve. A real, smooth, closed nodal wall requires additional conditions.

Suppose an initial parameter \(t_0\) has no such curve. Choose \(s_0\in S\) with \((t_0,s_0)\notin E\). The set \(\{t:(t,s_0)\in E\}\) is a proper analytic subset of the connected one-dimensional \(T\), hence discrete. It contains every parameter whose common zeros contain a complex curve within the chart. In particular, those parameters are finite on a compact parameter path within \(T\). If every possible matching wall yields a nonvertical complex common-zero germ in one of finitely many such controlled charts, and the initial parameter has no curve in each chart, the same finiteness holds for the union.

The [parabolic fold projection](parabolic-fold-projection.md) supplies this type of compactness in one local geometry. There the zero-free side is a circle in the second parabolic coordinate, the base is a half-plane on the logarithm cover, and one empty fiber persists near the initial prolate shape. The general Laurent continuation currently supplies no common certified height boundary over the full deformation path.

## Why a local resultant is insufficient

If both field restrictions to the \(z\)-line at one point are nonzero as germs, Weierstrass preparation gives local monic polynomials in \(z\) for the two fields. Their resultant is holomorphic in \((t,s)\). In that chart a nonvertical common curve forces the resultant to vanish identically as a function of \(s\) at the given parameter. This gives a local distinction between discrete exceptional parameters and a family with a persistent complex component. It does not connect different charts across an uncontrolled boundary. A component can leave the height neighborhood where the resultant described the relevant zeros, and a component arriving later need not appear in the initial neighborhood.

The analytic image argument needs control of this loss of compactness, or another way to rule it out. Properness is one sufficient hypothesis. The absence of matching walls does not by itself imply properness of the chosen projection.

## A fixed-wavenumber example with an entering plane

Fix a real \(k>0\) and define
\[
 J_\nu(s)=\sum_{n=0}^{\infty}
          \frac{\bigl((\nu^2-k^2)s/4\bigr)^n}{(n!)^2},\qquad
 U_\lambda(s,z)=J_\lambda(s)\sin(\lambda(z-1))
          + iJ_{2\lambda}(s)\sin(2\lambda(z-1)).
\]
These functions are jointly entire in their indicated complex variables. Termwise differentiation gives \(4(sJ_\nu''+J_\nu')=(\nu^2-k^2)J_\nu\). Since the rotationally invariant Helmholtz operator in \((s,z)\) is \(4(s\partial_s^2+\partial_s)+\partial_z^2+k^2\), the physical function \(U_\lambda(\rho^2,z)\) solves the same fixed-wavenumber equation for every \(\lambda\). Its two real quadratures are independent for real positive \(\lambda\), as seen by restriction to \(s=0\).

For real \(\lambda\in[\pi/2,2\pi]\), both \(J_\lambda\) and \(J_{2\lambda}\) are nonzero on a common small complex disk in \(s\). Indeed, if \(M\) bounds \(|\nu^2-k^2|\) over both ranges of \(\nu\), then \(|J_\nu(s)-1|\le e^{M|s|/4}-1\). The same bound works on a modest complex neighborhood of the parameter segment after increasing \(M\). For real \(\lambda\), simultaneous zeros of \(U_\lambda,U_\lambda^\#\) are exactly the zeros of both sine factors on this disk. After removing the known factor \(z-1\), the remaining common curves are
\[
                 z=1+\frac{m\pi}{\lambda},\qquad m\in\mathbb Z\setminus\{0\}.
\]
The quotient has no common zero at \(z=1\), since the first sine quotient takes the nonzero value \(\lambda\) there. At \(\lambda=\pi/2\) no remaining curve meets even a small fixed complex neighborhood of \(0\le z\le1\). For every \(\pi<\lambda\le2\pi\), the plane \(z=1-\pi/\lambda\) is strictly in \(0<z<1\). It enters through the lower vertical boundary of the tested height region. For the tube \(V=\{z:\operatorname{dist}(z,[0,1])<1/4\}\), it enters at \(\lambda=4\pi/5\) and \(\,z=-1/4\). At that parameter, sequences of zeros from inside \(V\) converge to the omitted side boundary, so the projection fails to be proper.

These planes are unbounded. The fields do not describe sound-soft scattering from compact obstacles and carry no outgoing radiation condition. They test only the proposed local-to-global analytic continuation inference, even when the fixed Helmholtz equation and two independent quadratures are imposed.
