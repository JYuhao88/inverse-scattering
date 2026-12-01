# A spherical spectral-index obstruction closed under far-field limits

Fix \(r,k>0\), an incident direction \(d\), and the convention \(u^s(t\omega)\sim e^{ikt}A(\omega)/t\) for the complete complex far field. Consider smooth bounded sound-soft comparison obstacles \(C\) with connected exterior and \(\overline C\subset B_r\). Their distances to \(\partial B_r\) may tend to zero. Assume \(k^2\) is outside the Dirichlet spectrum of \(B_r\), and let \(m\) count the strictly lower Dirichlet eigenvalues of this ball with multiplicity. The main case is \(m=0\) or \(m=1\), since the test uses two real quadratures.

## The physical defect has negative index at most m

For \(\xi=(\xi_1,\xi_2)\in\mathbb R^2\), write \(v=\operatorname{Re}((\xi_1-i\xi_2)u_C)\), where \(u_C\) is the actual total field. Let \(f,g\) be the values of \(v,\partial_r v\) on \(\partial B_r\) and let \(Hf\) be the real free Helmholtz filling in \(B_r\). With the outward spherical normal, the quadratic defect is \(Q_C(\xi)=\int_{\partial B_r} f(g-\partial_r Hf)\).

The zero extension \(\widetilde v\) through \(C\) belongs to \(H^1(B_r)\) by its zero Dirichlet trace. Write \(q(w)=\int_{B_r}(|\nabla w|^2-k^2w^2)\). Green's identity and the free weak equation give
\[
 Q_C(\xi)=q(\widetilde v)-q(Hf)=q(\widetilde v-Hf).
\]
Indeed the first energy has boundary flux \(\int f g\), with the inner-wall term zero. The free filling is energy-orthogonal to \(\widetilde v-Hf\in H^1_0(B_r)\). The latter is linear in \(\xi\), so a strictly negative subspace for \(Q_C\) injects into a strictly negative subspace of \(q\) on \(H^1_0(B_r)\). Its dimension is at most \(m\), by the Dirichlet spectral decomposition. [Related core index identity](confocal-core-index-test.md#the-index-of-a-measured-flux-defect)

## A data-only high-degree upper envelope

Take a real orthonormal family \(Y_{\ell j}\) on the unit sphere, \(1\le j\le 2\ell+1\), with the ordinary area measure. Write \(A_{\ell j}=\langle A,Y_{\ell j}\rangle\). For the radial coefficient of the total field use
\[
 I_{\ell j}j_\ell(kt)+\alpha_{\ell j}h_\ell^{(1)}(kt),
 \qquad I_{\ell j}=4\pi i^\ell Y_{\ell j}(d),\qquad
 \alpha_{\ell j}=k\,i^{\ell+1}A_{\ell j}.
\]
Here \(h_\ell^{(1)}=j_\ell+i y_\ell\) and the factor in \(\alpha\) follows from its outgoing asymptotic. The sphere addition theorem gives \(\sum_j|I_{\ell j}|^2=4\pi(2\ell+1)\). Put \(a=\operatorname{Re}((\xi_1-i\xi_2)(I_{\ell j}+\alpha_{\ell j}))\) and \(b=-\operatorname{Im}((\xi_1-i\xi_2)\alpha_{\ell j})\), so that the real mode reads \(a j_\ell+b y_\ell\). In particular the regular standing coefficient contains the scattered contribution. [Spherical Bessel definitions](https://dlmf.nist.gov/10.47) · [Outgoing asymptotic](https://dlmf.nist.gov/10.52.E4)

Let \(x=kr\). The free filling multiplier for the normal derivative is \(k j_\ell'(x)/j_\ell(x)\), where the prime differentiates the argument. The nonresonance hypothesis ensures every denominator is nonzero. The Wronskian \(j_\ell y_\ell'-j_\ell' y_\ell=x^{-2}\), including the factor \(r^2\) from the wall area, gives the exact modal defect
\[
 Q_{\ell j}(\xi;A)=\frac{1}{k}\left(ab+\frac{y_\ell(x)}{j_\ell(x)}b^2\right).
\]
For an actual comparison the sum of these blocks equals \(Q_C\). For each fixed \(C\), its value and radial derivative are smooth on the sphere, and the free interior DtN pairing converges in the trace spaces. This uses no estimate uniform over \(C\). [Spherical Wronskian](https://dlmf.nist.gov/10.50.E1)

For all sufficiently large \(\ell\), set \(M_\ell=-y_\ell(x)/j_\ell(x)>0\). With \(\nu=\ell+1/2\) the fixed-argument large-order formulas give \(M_\ell\sim 2(2\nu/(e x))^{2\nu}\), so both \(\sum_\ell (2\ell+1)/M_\ell\) and \(\sum_\ell 1/M_\ell\) converge on that tail. Completing the square gives
\[
 Q_{\ell j}=\frac{a^2}{4kM_\ell}
             -\frac{M_\ell}{k}\left(b-\frac{a}{2M_\ell}\right)^2
 \ \le\ \frac{|\xi|^2 |I_{\ell j}+\alpha_{\ell j}|^2}{4kM_\ell}.
\]
For every \(A\) with \(\|A\|_{2}\le B\), the sum over \(j\) of the positive bounds is at most \(|\xi|^2 p_\ell(B)\), where
\[
 p_\ell(B)=\frac{4\pi(2\ell+1)+k^2B^2}{2kM_\ell}.
\]
This estimate is uniform in the real phase, even for sequences approaching a phase with \(b=0\). It also accounts for changes in the regular scattered coefficient. [Fixed-argument asymptotics for the cylindrical functions](https://dlmf.nist.gov/10.19.i)

## Finite certificates and arbitrary limit data

Choose a finite \(L\) large enough that all degrees \(\ell>L\) have \(M_\ell>0\). The data-only upper matrix, interpreted as a quadratic form, is
\[
 T_L(A; B)(\xi)=\sum_{\ell\le L,j} Q_{\ell j}(\xi;A)
                        +|\xi|^2\sum_{\ell>L}p_\ell(B).
\]
It is defined for any \(A\in L^2(S^2)\) and \(B\ge\|A\|_2\), including data with no known continuation to \(\partial B_r\). For every physical comparison with \(\|A_C\|_2\le B\), \(Q_C\le T_L(A_C;B)\) in quadratic-form order. Hence \(T_L(A_C;B)\) has at most \(m\) strictly negative eigenvalues.

If \(A_{C_n}\to A_*\) in \(L^2(S^2)\), take any \(B>\|A_*\|_2\). Eventually \(\|A_{C_n}\|_2\le B\). Each fixed \(T_L(A_{C_n};B)\) converges as a two-by-two real symmetric matrix, so \(T_L(A_*;B)\) still has at most \(m\) negative eigenvalues. More generally the argument only needs convergence of the individual coefficients and a uniform \(L^2\) bound. If a finite \(T_L(A_*;B)\) has a strictly negative restriction to some real subspace of dimension \(m+1\), continuity on its unit sphere and \(B>\|A_*\|_2\) give a positive \(L^2\) distance from \(A_*\) to the entire comparison class.

For fixed \(A_*,B\) the forms \(T_L\) decrease pointwise as \(L\) increases. Their limit is the extended modal defect, in \([-\infty,\infty)\), because the upper envelope is summable. If it is strictly negative at every nonzero vector of a subspace of dimension \(m+1\), compactness of that subspace's unit sphere and monotonicity supply one finite \(L\) for which \(T_L\) is already strictly negative on the subspace. Thus this extended formulation gives the same positive-distance certificate without assuming any limiting trace. If actual smooth Cauchy traces exist at the sphere, the extended expression is the usual defect there. The result is one-sided. The square term may become arbitrarily negative in high degrees, so the argument supplies no uniform absolute convergence of the defects or a uniform estimate of the comparison fields at the sphere. For example, a formal outgoing perturbation with a single coefficient \(\alpha_{\ell j}=iM_\ell^{-1/4}\) tends to zero in far-field norm, while its block at \(\xi=(1,0)\) tends to minus infinity. This illustrates the lack of a lower tail bound for outgoing expansions. It places no realizability claim on the perturbations.
