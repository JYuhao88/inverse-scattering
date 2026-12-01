# Recovering the complex pairing for standing-wave quadratures

Let \(D_i\Subset D_o\) be smooth sound-soft obstacles in three dimensions, with connected exteriors, at a fixed \(k>0\). Use the outgoing convention \(u^s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\). For a unit vector \(d\), take the real incidence \(h(x)=\cos(kd\cdot x)\) or \(\sin(kd\cdot x)\), and use linearity to denote the corresponding fields and amplitudes by \(u_j[h]\) and \(A_j[h]\), \(j=i,o\).

On \(\Gamma=\partial D_o\), with the normal pointing out of \(D_o\), let \(g=\partial_\nu u_o[h]\) and \(r=g-P_Tg\). Here \(T\) is the full complex shell Dirichlet normal trace space at \(k^2\), or its relevant parity subspace when both obstacles have a common mirror reversing \(d\). Let \(S\) be the outer trace of the inner outgoing Dirichlet Green single layer, with \((-\Delta-k^2)G_i=\delta\). Then \(f=Sr=u_i[h]|_\Gamma\), and \(w=u_i[h]-u_o[h]\) is outgoing outside \(D_o\) with trace \(f\) and far field \(a=A_i[h]-A_o[h]\). [Physical Green-layer identity](relative-factorization.md#a-bounded-interface-operator-at-resonance)

Define \(b=\int_\Gamma r f\,dS\) and \(c=\int_\Gamma\overline r f\,dS\). Green's identity in the shell with \(u_i[h]\) and each Dirichlet eigenfunction gives \(\int_\Gamma t f\,dS=0\) for every \(t\in T\). The inner wall contributes zero and the term involving the test's Dirichlet trace on \(\Gamma\) is also zero. Real coefficients and a real mirror make \(T\) invariant under complex conjugation, so \(\int_\Gamma\bar t f\,dS=0\) as well. Thus either pairing can use \(g\) in place of \(r\).

In the truncated outer exterior use the bilinear Green identity with \(w\) and \(v=u_o[h]\), then with \(w\) and \(v=\overline{u_o[h]}\). For the Wronskian \(w\partial_\nu v-v\partial_\nu w\), the inner boundary terms are \(-\int_\Gamma fg\) and \(-\int_\Gamma f\overline g\), respectively, because the exterior-domain normal on \(\Gamma\) is \(-\nu\). Subtract the two identities before taking the radius to infinity. Since \(h\) is real, the difference of the test fields is \(u_o^s[h]-\overline{u_o^s[h]}\). In the sphere integral the outgoing/outgoing terms cancel in the limit. The negative incoming term \(-\overline{u_o^s[h]}\), paired with the outgoing \(w\), contributes \(+2ik\int_{\mathbb S^2}a\,\overline{A_o[h]}\,d\omega\). Hence the full complex pairing is
\[
 c=b-2ik\int_{\mathbb S^2}a(\omega)\overline{A_o[h](\omega)}\,d\omega.
\]
As a sign check, the outgoing layer energy identity gives \(\operatorname{Im}c=k\|a\|_2^2\).

If a common orthogonal mirror \(R\) preserves both walls and sends \(d\) to \(-d\), put \(P_j(\omega)=A_j(\omega,d)\). The standing patterns are \((P_j(\omega)+P_j(R\omega))/2\) for cosine, and \((P_j(\omega)-P_j(R\omega))/(2i)\) for sine. Put \(F=P_i(d)-P_o(d)\), \(B=P_i(-d)-P_o(-d)\). The bilinear mixed reciprocity identity gives \(b=4\pi[a(-d)+a(d)]/2=2\pi(F+B)\) for cosine and \(b=4\pi[a(-d)-a(d)]/(2i)=2\pi(F-B)\) for sine. The two factors of \(i\) in the second expression give the displayed sign. Thus both \(b\) and \(c\) are determined by the two original traveling rows, one per obstacle. The cross term in \(c\) uses full angular patterns. [Bilinear trace factorization](fitted-pair-parity-trace-gap.md)

For real \(\theta\), let \(T_{\mathbb R}\) be the real subspace of \(T\). Conjugation commutes with \(P_T\), so \(\|\operatorname{Re}(e^{i\theta}r)\|_2\) is exactly the distance from \(\operatorname{Re}(e^{i\theta}g)\) to \(T_{\mathbb R}\). With \(P=\|f\|_2\), Cauchy–Schwarz gives
\[
2P\|\operatorname{Re}(e^{i\theta}r)\|_2
 \ \ge\ |c+e^{2i\theta}b|
 \ \ge\ \big||c|-|b|\big|.
\]
The last bound is the exact minimum over phase of the boundary pairing modulus. A positive modulus gap forces \(P>0\) and excludes membership for every phase. It can apply when the imaginary-only condition \(k\|a\|_2^2>|b|\) is inconclusive. Equal moduli make this pairing test inconclusive. [Imaginary-only flux bound](standing-quadrature-flux-gap.md)

The standalone statement and proof passed native Danus review. [Proposal](../experiments/danus/standing-complex-flux/proposal.json) · [Verification receipt](../experiments/danus/standing-complex-flux/verification.json)
