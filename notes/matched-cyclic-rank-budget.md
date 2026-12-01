# A quantitative cyclic rank budget for a fixed matched shell

Fix smooth strictly nested coaxial mirror-symmetric sound-soft obstacles with connected exteriors. Work at one positive wavenumber \(k\) and let \(m=m_++m_-\) be the sum of their axisymmetric even and odd shell Dirichlet multiplicities at \(k^2\). Let \(F=F_o\) be the actual outer far-field operator and \(D=F_i-F_o\). Assume for the necessary tests below that the traveling atom \(f=\delta_d\), with \(d\) on the symmetry axis, matches. The argument uses the unchanged walls and any finite multiplicities.

Put \(\kappa=k/(2\pi)\), \(S=1+i\kappa F\), and let \(\mathcal C\) be antipodal angular conjugation. The operator adjoints below act on finite measures by their smooth kernels when applied to an atom. Reflection gives the matched opposite atom \(f'=\delta_{-d}\). Corrected time reversal preserves the matching space \(\mathcal K=\ker D\) on axisymmetric finite angular measures, so for each of \(f,f'\) it gives
\[
    \mathcal C S\mathcal C f=S^*f\in\mathcal K,
    \qquad F^* f\in\mathcal K ,
\]
and the same for \(f'\). Here \(\mathcal C f=f'\) is itself matched and \(S^*-1=-i\kappa F^*\). Write
\[
             K_0=\operatorname{span}_{\mathbb C}\{f,f',F^*f,F^*f'\}.
\]
This space has dimension four. The two atomic parts are independent modulo smooth functions. The even and odd projections of \(F^*f\) are both nonzero, because \(SF^*=F\) by unitarity and each nonzero standing wave scatters. As axial reflection commutes with the outer operator, its two projected responses also span the two smooth columns in \(K_0\). [Corrected time reversal](time-reversal.md#the-corrected-incidence-is-an-involution)

## The number of necessary secondary probes

Let \(v_j=F^j f\) for \(j\ge1\). For every \(N\), the images of \(v_1,\ldots,v_N\) in the quotient by \(K_0\) are independent. At least one standing parity projection \(f_s\) has infinite positive cyclic span, because otherwise both spans are finite and so is the traveling cyclic span, which is impossible for the actual single obstacle. In this sector the sequence \(F^j f_s\), \(j\ge1\), is linearly independent. Any nonzero finite relation could be solved for its largest power and multiplied by \(F\) repeatedly, making the whole span finite. Suppose a positive-power combination of the traveling atom belongs to \(K_0\). It is smooth, so its atomic coefficients on the right are zero. On the infinite parity the relation therefore reads
\[
                  \sum_{j=1}^N c_j F^j f_s=b F^* f_s.
\]
Apply \(S=1+i\kappa F\) and use \(SF^*=F\). If a coefficient \(c_j\) is nonzero, the largest such order produces a nonzero coefficient on the next power, which has no term on the right. This contradicts independence. Thus all \(c_j\) are zero, as asserted. [Infinite traveling cyclic span and its physical non-synthesis input](opposed-atomic-projection.md#a-single-commutator-test-at-an-exact-double-in-both-parities)

Matching densities restrict injectively to the complexified shell eigenspace. In particular \(\dim \mathcal K\le m\) in these symmetry sectors. Thus \(m\ge4\), and for \(N=m-3\) at least one of
\[
                      D F f,\ D F^2 f,\ \ldots,\ D F^N f                 \tag{1}
\]
is nonzero. In any individual parity with infinite cyclic span, use the same proof with the two baseline columns \(f_s,F^*f_s\): the first \(m_s-1\) positive powers suffice. The direct-sum statement with (1) needs no choice of which parity has infinite cyclic span. At exact \((2,2)\) the first traveling probe already suffices, as in the first commutator test. [Injective restriction into the shell](time-reversal.md#the-regular-matching-line-at-exact-multiplicity-two)

## A positive bound from the actual two-wall geometry

Use the outgoing relative boundary factorization on the outer wall, with Hilbert Riesz coordinates \(X\) as in the [relative phase crossing argument](relative-phase-crossing-rates.md#boundary-coercivity-after-a-positive-imaginary-tilt). In particular \(A:X\to X\) is the inner-exterior interface source-to-trace operator, \(G\) is the outer Dirichlet-to-far-field map, and \(Q_o=4\pi G^*S\) is the physical Neumann map. With linear-first inner products, one has
\[
             DS^*=4\pi G A G^*,\qquad
             Z=\ker A=\ker A^* .
\]
Here \(Z\) is the whole complex axisymmetric shell trace space of dimension \(m\). Choose \(\alpha\ge0\), \(\beta>0\) with
\[
        \operatorname{Re}\langle A q,q\rangle+
        \alpha\operatorname{Im}\langle A q,q\rangle
                 \ge\beta\operatorname{dist}_X(q,Z)^2 .                  \tag{2}
\]
The fixed-pair tilt exists by flux positivity and the elliptic leading term of the Laplace layer. Its constants depend on the two actual walls. [Relative factorization and projected coercivity](rank-deficient-spectral-threshold.md#a-quantitative-second-illumination-test-at-exact-double)

For the frame in (1), set \(V c=\sum_{j=1}^N c_j v_j\) for \(c\in\mathbb C^N\), \(Z_0=Q_oK_0\), and
\[
       \sigma=\inf_{|c|=1}\|(1-\Pi_{Z_0})Q_o Vc\|_X .
\]
The positive number \(\sigma\) is the least singular value of a finite actual trace frame projected off the four known trace directions. The physical map \(Q_o\) is injective on finite angular measures: zero normal trace together with zero Dirichlet data forces the total field to vanish in the exterior by Cauchy uniqueness and continuation. Its incident field is then an entire outgoing Helmholtz wave, and hence zero by free-space uniqueness. The Fourier transform of the finite measure is injective. This proves \(\sigma>0\) by the quotient independence above and compactness of the coefficient unit sphere.

At a match, \(Z_0\subset Z\). The space \(Z\ominus Z_0\) has dimension \(m-4<N\). There is a unit \(c\) for which \((1-\Pi_{Z_0})Q_oVc\) is perpendicular to \(Z\ominus Z_0\), by the rank bound on the map projecting onto that space. So \(\operatorname{dist}_X(Q_oVc,Z)\ge\sigma\). For \(v=Vc\) set \(h=Sv\) in (2). The factorization and unitarity give
\[
 \frac{\beta\sigma^2}{4\pi}
 \le \operatorname{Re}\langle Dv,Sv\rangle+
           \alpha\operatorname{Im}\langle Dv,Sv\rangle
 \le \sqrt{1+\alpha^2}\,\|Dv\|_2\,\|v\|_2 .
\]
Consequently a match forces the quantitative budget
\[
       \boxed{\displaystyle
       \|DV\|_{\mathbb C^N\to L^2}
          \ge \frac{\beta\sigma^2}{4\pi\sqrt{1+\alpha^2}\,\|V\|}.}       \tag{3}
\]
All frame norms can be bounded using Gram matrices of smooth secondary incidences and actual outer wall traces. This generalizes the exact-double estimate for the single extra illumination.

For a commutator-only version let \(W:\mathbb C^N\to L^2\) have columns \([F_i,F_o]F^{j-1}f\) for \(1\le j\le N\). Starting with \(Df=0\), one has \(DF^j f=\sum_{\ell=0}^{j-1} F^\ell [F_i,F_o]F^{j-1-\ell}f\). If \(R_\ell\) sends the \(j\)-th standard basis vector to the \((j-\ell)\)-th for \(j>\ell\) and to zero otherwise, then \(DV=\sum_{\ell=0}^{N-1}F^\ell W R_\ell\). The shifts have norm at most one. Thus the right side of (3), divided by \(\sum_{\ell=0}^{N-1}\|F\|^\ell\), is a lower bound on \(\|W\|\) for any putative match. A rigorous upper bound on the commutator frame below this threshold excludes a traveling match at the original two walls.

The test uses secondary far-field operator actions at the same frequency and a coercivity constant for the specified geometry. Arbitrary-frequency uniqueness for a single original row remains open. The existing reciprocal optical model with an injective smooth scattering map already allows a match when these commutator probes are nonzero, so a general exclusion requires a further constraint from the actual walls. [Synthetic optical match and its nonzero probe](injective-atomic-optical-model.md#why-the-cyclic-argument-still-needs-an-additional-pde-input)

## Consequence for tilt derivatives of the measured row

Let \(K(t)\in L^2(\mathbb S^2)\) be the far-field mismatch for the uniform azimuthal average of incidences with direction \(d\cos t+e_\phi\sin t\), where \(e_\phi\) ranges over the unit equatorial circle. For a smooth axisymmetric density \(v\), integrate this mismatch against its polar-angle density to obtain \(Dv\). Thus
\[
       \|DV\| \le \sqrt{4\pi}\,\|V\|\sup_{0\le t\le \pi}\|K(t)\|_2.
\]
At a match let \(b>0\) be the right side of (3) divided by \(\sqrt{4\pi}\,\|V\|\). Then the supremum in this inequality is at least \(b\).

The incident wave as a boundary function is entire in the complex tilt \(t\), with all fixed smooth boundary norms bounded locally uniformly. The fixed continuous solution-to-measurement operator for each sound-soft problem, applied to the negative incident boundary trace, gives an entire \(L^2\)-valued \(K\). Also \(K(-t)=K(t)\) by shifting \(\phi\) by \(\pi\), and \(K(0)=0\) at a match. Choose \(s>\pi\) and an upper bound \(M_s\) for \(\max_{|t|=s}\|K(t)\|_2\). Cauchy's formula bounds the Taylor tail after degree \(n\) on \([0,\pi]\) by
\[
       M_s\frac{(\pi/s)^{n+1}}{1-\pi/s}.
\]
Taking \(n\ge2\) large enough to make this at most \(b/2\) proves that at least one even \(j\in[2,n]\) satisfies
\[
       \|K^{(j)}(0)\|_2
         \ge \frac{b}{2\sum_{2\le l\le n,\ l\ \mathrm{even}} \pi^l/l!}.
\]
This is a fixed-pair, geometry-dependent lower bound on some finite angular derivative of the primary mismatch. Axial covariance identifies the averaged row with the orthogonal axisymmetric projection of any one fixed-plane tilt, so its derivative norm is a lower bound for that of the corresponding unaveraged derivative. The estimate does not require a commutator identity for the differentiated operators.

The abstract optical hypotheses alone cannot specify any bounded derivative order for the averaged mismatch, even at exact \((2,2)\) and with the first commutator probe nonzero. To see this, in the [injective atomic optical model](injective-atomic-optical-model.md), impose zeros to order \(M\ge1\) at both endpoints on each polynomial tail vector and on each of the two mixing profiles in each parity. This leaves the uniform closure of the polynomial tail space unchanged. Indeed, after approximating an endpoint-vanishing function by parity polynomials with zero endpoint value, correct derivatives of successive orders \(j=1,\ldots,M-1\) at \(1\) by multiples of \(\mu^{\sigma+2L}(1-\mu^2)^j\), where \(\sigma\) is the parity. The order-\(j\) derivative of this polynomial at \(1\) is \((-2)^j j!\) while its uniform norm tends to zero as \(L\to\infty\); lower derivatives stay zero and parity fixes the other endpoint. A final multiple of \(\mu^\sigma(1-\mu^2)^M\) corrects the \(e_0\) moment, with arbitrarily small uniform error when the original target has zero moment. Gram–Schmidt preserves the endpoint constraints and the requisite uniform closure.

For the mixing profiles take two independent functions of the form \(\mu^\sigma(1-\mu^2)^M\widehat\phi(\mu)\), with real even smooth compactly supported Fourier densities \(\phi\). At least one has nonzero \(e_0\) overlap by taking \(\phi\ge0\) supported so close to zero that \(\widehat\phi\) is positive throughout the interval. A real orthonormal basis of their two-dimensional span can be chosen with both overlaps nonzero. All combinations still decay rapidly on the real line, so the disjoint-range proof of individual injectivity, with sufficiently small tail phases, applies unchanged. If \(V_0\) denotes the model's unitary congruence, every transformed tail vector \(V_0e_n\) still has the prescribed endpoint jets. The relative kernel is the sum of rank-one transpose products of these vectors, with convergence on complex compact sets after choosing the phases small enough. Its input columns therefore vanish to order at least \(M\) in \(1-\mu\) at the pole, hence to order \(2M\) in the averaged tilt. The time-reversed baseline dimensions and the nonzero first cyclic probe remain as in the original model. This only addresses operator-level consequences for the zonal row. It neither constructs obstacles nor overrides direct PDE restrictions on physical tilt derivatives.
