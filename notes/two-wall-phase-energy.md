# Phase-energy transport between the two walls

Let \(D_i\Subset D_o\) be smooth bounded obstacles with connected exteriors and fix the incidence and \(k>0\). Let \(f,g\) be two independent real linear combinations of the physical inner total-field quadratures. They solve Helmholtz on the closed shell from its exterior side at \(\Gamma_i\), and have zero Dirichlet trace on \(\Gamma_i\). For the axial mirror setting the source family consists of the four real even and odd standing quadratures. Each real pair selected from this family is independent in every open part of the connected inner exterior. At a full far-field match both combinations also vanish on \(\Gamma_o\). [The physical shell reduction](shell-matching.md) · [Independence of the four fields](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

## Exact phase-energy balance

Write \(F=(f,g)\), \(A=|F|\) and \(N=F/A\) off the common zero set. The current \(j=f\nabla g-g\nabla f\) has zero divergence and is \(A^2\nabla\theta\) in a local angle \(\theta\) for \(N\). Define a nonnegative measure and a signed measure on \(S^1\) by
\[
 \mu=N_*\!\left(\frac{|j|^2}{A^2}\,dx\bigg|_\Omega\right),
 \qquad
 b=N_*\!\left((j\cdot\nu_o)\,dS\bigg|_{\Gamma_o}\right).
\]
All densities at \(F=0\) are assigned zero, so the value of \(N\) there is immaterial. In the interior, \(|j|^2/A^2\le|\nabla f|^2+|\nabla g|^2\). On the wall \(|j\cdot\nu_o|\le A|\partial_{\nu_o}F|\), so both measures are finite.

For every smooth periodic \(\varphi\),
\[
              \int_{S^1}\varphi'(\theta)\,d\mu
              =\int_{S^1}\varphi(\theta)\,db .                         \tag{1}
\]
Indeed, use \(g\varphi(N)\) and \(f\varphi(N)\) in the weak Green identities for \(f\) and \(g\), respectively, and take the second identity minus the first. The maps \(F\mapsto g\varphi(F/|F|)\) and \(F\mapsto f\varphi(F/|F|)\) are Lipschitz, by their degree-one homogeneity and bounded derivatives away from the origin. Their Sobolev traces are the corresponding compositions of the wall values. The potential terms and the shared gradient terms cancel. The remaining interior integrand is \(j\cdot\nabla(\varphi\circ N)=\varphi'(\theta)|j|^2/A^2\) off the common zero set and is zero almost everywhere on it by Sobolev locality. The common inner Dirichlet value makes the inner boundary term zero. These arguments need no regularity of the joint zero set. They also work on any shell component whose boundary is contained in the two walls.

At a match \(b=0\). Thus
\[
                       \mu=\frac{\mu(S^1)}{2\pi}\,d\theta .             \tag{2}
\]
For example, test (1) with each nonconstant Fourier character and use density of trigonometric polynomials. Moreover \(\mu(S^1)>0\). Otherwise the smooth current \(j\) would vanish everywhere in the shell. On any open ball where \(f\ne0\) the ratio \(g/f\) would then have zero gradient, so \(f,g\) would be proportional there and hence globally by unique continuation.

Equivalently, for almost every angle the integral of \(|j|\) over its phase level surface in the three-dimensional shell is the same. Coarea gives this interpretation first where \(A>0\), using \(|\nabla\theta|=|j|/A^2\), and then by exhaustion. It follows that both antipodal phases on the nodal surface of any real projection carry equal positive integrated current for almost every projection. The two linearly independent standing pairs give (2) separately, and every real two-plane in the four-field family obeys the same identity. [Federer, coarea](https://doi.org/10.1090/S0002-9947-1959-0110078-1)

## A quantitative test on the physical inner field

For a candidate outer wall no match is needed to obtain (1). Hence a single nonzero Fourier moment of the bulk phase energy certifies that the candidate outer trace fails the Dirichlet condition. More precisely, for every nonzero integer \(n\),
\[
 |n|\left|\int_{S^1} e^{in\theta}\,d\mu\right|
 \ \le\ |b|(S^1)
 \ \le\ \|A\|_{L^2(\Gamma_o)}
          \|\partial_{\nu_o}F\|_{L^2(\Gamma_o)}.                       \tag{3}
\]
If the normal norm vanishes, (3) forces all the indicated moments to vanish. Otherwise division gives a lower bound for the Dirichlet trace defect.

In fact \(\mu=w\,d\theta\) with \(w\) of bounded variation on the circle and distributional derivative \(-b\). To see this, \(b(S^1)=0\) by (1) with constant test. Choose a reference angle which is not an atom of \(b\), take the periodic primitive \(B(\theta)=b([0,\theta))\), and observe that the distributional derivative of \(\mu+B\,d\theta\) is zero. Thus \(w\) is a constant minus \(B\). The oscillation of this primitive is at most \(|b|(S^1)/2\), since the positive and negative masses of \(b\) agree and any difference of primitive values is the mass of an interval. Therefore
\[
 \left\|w-\frac{\mu(S^1)}{2\pi}\right\|_\infty
 \le \tfrac12\|A\|_{L^2(\Gamma_o)}
                \|\partial_{\nu_o}F\|_{L^2(\Gamma_o)}.                 \tag{4}
\]
This bounds every phase-interval imbalance and uses the actual inner field, without assuming simplicity in either parity.

## Spectral consequences and the angular-only limitation

At a match write \(Q(v)=\int_\Omega(|\nabla v|^2-k^2|v|^2)\). For any smooth real periodic function \(h\), \(A h(N)\) is a Dirichlet trial function. One has the exact identity
\[
 Q(A h(N))=\frac{\mu(S^1)}{2\pi}
               \int_0^{2\pi} (|h'|^2-|h|^2)\,d\theta .                 \tag{5}
\]
For the derivation, test both Helmholtz equations with \(f h(N)^2\) and \(g h(N)^2\), respectively. These also are Lipschitz compositions of \(F\) and have zero trace. Their sum gives \(Q(F h(N))=\int A^2|\nabla(h\circ N)|^2\), with the vector energy interpreted componentwise. The amplitude decomposition of its gradient subtracts \(\int |j|^2 A^{-2}h(N)^2\) to yield the scalar shifted energy. Apply (2) to the resulting angular form. Formula (5) extends by polarization. The trial map is injective on smooth functions: if \(A h(N)=0\) almost everywhere, then \(h(N)=0\) on the support of the phase energy up to a null set, and (2) gives \(h=0\).

The constant circle mode gives one negative direction, the two first harmonics are neutral, and all higher harmonics are positive. Thus angular-only trials from any one real pair cannot produce a second strictly lower Dirichlet direction. For example on the upper half-shell the odd pair has zero trace on the equator as well as the two physical walls, and this limitation holds for the odd spectral count there. On the full shell one can also choose \(f,g\) of opposite parity. Then reflection sends \(N=(\cos\theta,\sin\theta)\) to \((\cos\theta,-\sin\theta)\) if \(f\) is even and \(g\) odd, so the even angular trials have the negative constant direction and the odd angular trials have none. This is consistent with strict parity ordering. [Existing parity count](parity-spectral-count.md)

For a position-dependent smooth real multiplier \(H\) one obtains more trial directions and need not introduce stream coordinates. For the full vector \(U\) of four real fields, let \(A_U=|U|\) and set
\[
 E_U=\frac{\displaystyle\sum_{a<b}|U_a\nabla U_b-U_b\nabla U_a|^2}
           {|U|^2}
\]
off its common zeros, with zero assigned on the common zero set. The same argument gives
\[
                   Q(A_U H)=\int_\Omega
                          \bigl(A_U^2|\nabla H|^2-E_U H^2\bigr).       \tag{6}
\]
Here \(A_U\) is mirror even, so invariant trial multipliers of either mirror parity give the same parity for \(A_U H\). A negative-definite matrix of the polarized right side over \(r\) trial multipliers proves at least \(r\) strict lower modes in that sector by min–max. The matrix uses the actual field and can span several disjoint regions. The analogous two-field identity on a regular stream annulus yields more specialized product coordinates. [Stream-annulus tests](stream-annulus-spectral-test.md)

Equations (3) and (6) give candidate checks. Neither proves an imbalance or enough negative directions for every fixed inner field and every resonant enclosing wall.
