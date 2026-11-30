# An exponential normal-trace cost for a transverse support match

Let \(D\Subset O\) be fixed bounded \(C^\infty\) sound-soft obstacles in \(\mathbb R^3\) with connected exteriors. Write \(u_{k,d}(x)=e^{ikd\cdot x}+u^s_{k,d}(x)\) for the physical inner total field at wavenumber \(k>0\) and incidence \(d\in S^2\), and \(g_{k,d}=\partial_\nu u_{k,d}|_{\partial D}\), with \(\nu\) outward from \(D\). A match means equal full complex far fields for this same \(k,d\).

**There are pair-dependent constants \(c,C>0\) and \(k_0>0\) such that every match with \(k\ge k_0\) satisfies**
\[
             \|g_{k,d}\|_{L^1(\partial D)}\ \ge\ C k^{-1} e^{ck}.
\]
In particular every unbounded sequence of matches \((k_j,d_j)\) with \(k_j\to\infty\) satisfies
\[
  \liminf_{j\to\infty}\frac{\log(1+\|g_{k_j,d_j}\|_{L^1(\partial D)})}{k_j}\ \ge\ c .
\]
The estimate is uniform in incidence direction. The constants are for the fixed strict pair. The proof uses one match, if there is one, to obtain analytic subpatches of the outer wall. The geometric hypothesis itself is smoothness.

## Finding a fixed analytic patch in each direction neighborhood

Assume there is at least one match, at \((k_*,d_*)\). Rellich's lemma and exterior unique continuation identify the inner and outer total fields in the outer exterior, so \(u_{k_*,d_*}\) vanishes on \(\partial O\). The inner field is real analytic on a full neighborhood of the outer wall, since the strict enclosure keeps this wall away from \(\overline D\).

On every nonempty relatively open patch of \(\partial O\), the complex inner field has a point with a nonzero normal derivative. Otherwise both its Dirichlet and normal traces would vanish on that patch. Extending its restriction on one side of the smooth patch by zero to the other gives a weak Helmholtz solution on a small full ball, since both interface terms in Green's formula vanish. Interior analyticity forces that extension to vanish everywhere on the ball. The original inner field would then vanish on an exterior open set and, by unique continuation, on the whole connected inner exterior. This contradicts \(u_{k_*,d_*}=e^{ik_*d_*\cdot x}+O(|x|^{-1})\) at infinity. At a point with a nonzero normal derivative, a real or imaginary component has a nonzero gradient. Its real-analytic zero graph contains the smooth wall locally. The implicit function theorem and the fact that both are hypersurfaces give coincidence in a neighborhood of the point. Thus every open outer patch contains a real-analytic subpatch. This argument only needs a local analytic patch and avoids a global regularity theorem for nodal surfaces. [Related analytic boundary criterion](analytic-boundary.md)

For an arbitrary reference incidence \(d_0\), take a unit \(n\perp d_0\) and an outer support point \(p\) maximizing \(n\cdot x\). Smoothness gives outward normal \(n\) there. The support margin
\[
      \delta=n\cdot p-\sup_{y\in\overline D}n\cdot y
\]
is strictly positive. Put \(L=\max_{y\in\partial D}|p-y|\). For every \(y\in\partial D\), the unit vector \(w_y=(p-y)/|p-y|\) has \(n\cdot w_y\ge\delta/L\). Therefore the derivative in the tangent direction \(d_0\) of
\(\Phi_{y,d_0}(x)=|x-y|-d_0\cdot x\) at \(p\) is
\[
    d_0\cdot(w_y-d_0)=-\tfrac12|w_y-d_0|^2
       \ \le\ -\tfrac12(\delta/L)^2 .
\]
The inequality persists on a small smooth patch for a smooth tangential vector field extending \(d_0\) and for \(d\) near \(d_0\), uniformly in \(y\). Take an analytic subpatch inside it using the first match, then an analytic parametrization \(X(q_1,q_2)\) whose first derivative at the center points in that tangential direction. Shrink to a closed coordinate rectangle \(Q=[-r,r]^2\) and a closed incidence neighborhood \(V\) of \(d_0\) so that
\[
    \partial_{q_1}\Phi_{y,d}(X(q))\le-\gamma<0
    \qquad(q\in Q,\ y\in\partial D,\ d\in V).
\]
The subpatch, rectangle and direction neighborhood used from now on are fixed. [Transverse support calculation](transverse-support-frequencies.md#the-exact-test-at-a-transverse-support-point)

## A Gaussian test and its shifted contour

At any match \((k,d)\) with \(d\in V\), the layer formula \(u^s_{k,d}=-S_k g_{k,d}\) gives \(e^{ikd\cdot X}=S_k g_{k,d}(X)\) on the patch. Demodulating by the incident phase and testing in the coordinate measure \(dq\) gives the exact identity
\[
 \int_Q e^{-k(q_1^2+q_2^2)}\,dq
      =\int_{\partial D} g_{k,d}(y)\,K_k(y,d)\,dS_y,
 \qquad
 K_k(y,d)=\int_Q
   \frac{e^{ik\Phi_{y,d}(X(q))}e^{-k(q_1^2+q_2^2)}}{4\pi |X(q)-y|}\,dq .
\]
There is no area Jacobian because the identity on the wall is pointwise and the test uses the chart measure. The left integral is at least \(C_0/k\) for \(k\ge r^{-2}\), by integrating on \([-1/\sqrt{k},1/\sqrt{k}]^2\). [Sound-soft layer representation](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

At fixed real \(q_2\in[-r,r]\), extend \(q_1\) to \(q_1-i\tau\) with \(\tau\ge0\) small. The complex distance is the holomorphic square root of
\[
                   (X(q)-y)\cdot(X(q)-y),
\]
using the bilinear dot product and the positive root at real \(q\). On the real compact product there is a positive distance to the inner wall. By shrinking the strip, this squared distance lies uniformly in the right half-plane, the distance denominator is bounded away from zero, and the real part of the complex first phase derivative is at most \(-\gamma/2\). All these choices are uniform in \(q_2,y,d\). Since the phase is real at \(\tau=0\), integration of its derivative in \(\tau\) gives
\[
             \operatorname{Im}\Phi_{y,d}(X(q_1-i\tau,q_2))\ge\gamma\tau/2 .
\]
Shift the \(q_1\) integral by \(i\epsilon\) downward, retaining both vertical edges, for a fixed positive \(\epsilon<\min(r/2,\gamma/4)\) within that strip. On the shifted segment the exponential modulus is bounded by
\[
     \exp[-k(\gamma\epsilon/2-\epsilon^2)].
\]
On the edges \(q_1=\pm r-i\tau\), \(0\le\tau\le\epsilon\), the phase factor has modulus at most one while the Gaussian has modulus at most \(\exp[-k(r^2-\epsilon^2)]\). The contour lengths, \(q_2\) interval and inverse distances are uniformly bounded. Cauchy's theorem therefore gives \(\sup_{y\in\partial D,d\in V}|K_k(y,d)|\le C_1e^{-c_V k}\) with \(c_V>0\). Both edges are included in this estimate, so no nonanalytic cutoff is used in the complex contour step.

The exact layer identity implies \(\|g_{k,d}\|_{L^1}\ge (C_0/C_1)k^{-1}e^{c_V k}\) in this direction neighborhood. A finite subcover of \(S^2\) by interiors of such neighborhoods gives common positive \(c,C\) and a common \(k_0\). All analytic patches can use the same first match. When the pair has no match the necessary bound holds vacuously.

## Consequences and the remaining trapping issue

If the fixed inner obstacle has uniformly subexponential trace growth,
\[
       \limsup_{k\to\infty}\frac1k
          \log\left(1+\sup_{d\in S^2}\|g_{k,d}\|_{L^1}\right)=0,
\]
all matches have bounded \(k\). For smooth \(D\) a subexponential cutoff resolvent on a fixed neighborhood containing the inner obstacle suffices. Lift the incident Dirichlet data by a fixed compactly supported cutoff of the plane wave. The resulting volume source is polynomial in \(k\), uniformly in \(d\). The outgoing resolvent bounds the remainder in local \(L^2\), and a local Dirichlet \(H^2\) estimate and the normal trace theorem add only powers of \(k\). The incident normal trace is also polynomial. With the same argument, any sequence of high matches requires a strictly positive lower exponential growth rate for that cutoff resolvent.

For arbitrary trapping, the polynomial resolvent estimate outside a frequency set of arbitrarily small prescribed measure still yields a common high-frequency exclusion there, uniformly in \(d\). Strong trapping may admit exponentially large resolvent growth along a sequence. The lower bound above confines possible high matching sequences to frequencies with genuinely exponential growth, without proving that those frequencies produce a match. [Lafontaine–Spence–Wunsch, Theorem 1.1 and Corollary 1.2](https://www.math.univ-toulouse.fr/~dlafonta/papers/CPAM_LSW20.pdf)

A far-field \(L^2\) bound alone cannot control the fixed cap functional on general outgoing fields. On a sphere of radius \(R\), the normalized outgoing multipoles \(k h_\ell^{(1)}(kr)Y_{\ell m}\) have unit far-field \(L^2\) norm and their traces multiply each spherical harmonic by \(k h_\ell^{(1)}(kR)\). If the cap functional with a nonzero compactly supported smooth weight on a proper cap were bounded in that far-field norm, every spherical harmonic coefficient of the weight times the demodulating exponential would decay at least as fast as the reciprocal of \(|h_\ell^{(1)}(kR)|\). At fixed \(kR\) these reciprocals decay faster than exponentially in \(\ell\), by the large-order Bessel asymptotic. This forces a real-analytic weight times phase by convergence of its spherical harmonic expansion in a complex neighborhood of the sphere. It is impossible for a nonzero function vanishing on the complementary open patch. The multipoles can be generated on any smaller concentric source sphere by their exterior Cauchy layers. This obstruction concerns arbitrary outgoing fields and supplies no physical obstacle counterexample. [DLMF spherical Hankel definition and fixed-argument large-order asymptotics](https://dlmf.nist.gov/10.47.E5) · [DLMF large-order Bessel asymptotics](https://dlmf.nist.gov/10.19.E2)
