# Spectral constraints when a standing radiation rank drops

Let \(D_i\Subset D_o\) be smooth bounded connected sound-soft obstacles with connected exteriors and connected shell \(\Omega=D_o\setminus\overline D_i\). Both are invariant under rotations about a common axis and reflection through the common equatorial plane. Use a unit plane wave along the axis. Write \(r_a^\pm\) and \(m_a^\pm\) for the counts strictly below \(k^2\) and the multiplicities at \(k^2\) in the real axisymmetric even and odd Dirichlet sectors of \(D_i,\Omega,D_o\), using \(a=i,s,o\) respectively. Count eigenvalues with multiplicity. The standing radiation ranks \(b_{\rm phys}^\pm\) are the real ranks of the two measured quadratures for cosine and sine incidence, in the sense of antipodal conjugation. At a match these are also the ranks of the corresponding actual shell quadratures. Each is at least one and they cannot both equal one. [Physical radiation Gram](measured-radiation-rank.md) · [Opposed-atom rank obstruction](opposed-atomic-projection.md#an-unconditional-radiation-rank-requirement-at-a-nested-match)

## A stronger circumscribing-radius threshold

**If the far fields match and one measured standing radiation rank is one, then \(kR>3\pi\) for any ball of radius \(R\) containing the outer obstacle.** More generally, at a match with \(kR\le3\pi\), both standing pairs must have rank two and the following exact counts hold:
\[
 \begin{gathered}
 m_s^+=m_s^-=2,\qquad r_s^+=3,\qquad r_s^-=1,\\
 r_i^++m_i^+=0,\qquad r_o^+=5,\qquad m_o^+=0 .
 \end{gathered}                                                       \tag{1}
\]
In particular \(k^2<\lambda_1(D_i)\) by simplicity and symmetry of the positive ground state. A certified inscribed ball of radius \(r\) in \(D_i\) therefore excludes any match in this window if \(kr\ge\pi\).

To prove the statements, the common symmetries let us take the comparison ball centered at the intersection of the axis and plane, with the same radius. Indeed the outer obstacle is centrally symmetric, and containment of each \(x\) and \(-x\) in the original ball implies \(|x|\le R\). Its centered ball's sixth even axisymmetric Dirichlet eigenvalue is \((3\pi/R)^2\). For completeness, at \(x=3\pi\), with \(j_0(x)=0,\ j_1(x)=1/x\), the recurrence gives
\[
             j_4(x)=\frac{105-10x^2}{x^4}<0,\qquad
             j_6(x)=\frac{21(x^4-60x^2+495)}{x^6}>0 .
\]
The signs follow from \(x>9\). The degree-four third root is strictly above \(3\pi\) by radial Sturm comparison with degree zero, and the negative sign shows there is exactly one degree-four root below \(3\pi\). The degree-six second root exceeds the degree-four second, which therefore exceeds \(3\pi\). Its positive sign shows the degree-six first also exceeds \(3\pi\), as do all higher even degrees' first roots. The signs of \(j_2\) at \(2\pi,3\pi\) are respectively negative and positive, so there are at least two degree-two roots below \(3\pi\), and the degree-two third exceeds the degree-zero third by strict radial comparison. The degrees \(0,2,4\) therefore contribute exactly three, two, and one roots up to and including \(3\pi\). [Spherical Bessel recurrences](https://dlmf.nist.gov/10.51) · [Radial comparison and parity counts](parity-spectral-count.md#ball-comparison-and-the-fifth-even-eigenvalue)

If \(D_o\) is the comparison ball it already separates every strict inner comparison by the known ball theorem. Otherwise the sector comparison with the ball is strict by zero extension and min–max: equality at the sixth eigenvalue would give a nonzero ball eigenfunction vanishing on an open part of the ball outside \(D_o\), contrary to unique continuation. Thus \(kR\le3\pi\) implies \(r_o^++m_o^+\le5\). [Ball reference uniqueness through \(ka=20\)](sphere-inside-equator.md)

At a match \(m_s^+,m_s^-\ge2\). The shell meets the equatorial plane, and its connected upper part gives simplicity of the lowest odd eigenvalue. Strict parity ordering gives
\[
     r_s^-\ge1,\qquad
     r_s^+\ge r_s^-+m_s^- \ge3 .
\]
Let \(b^+\) be the real rank of radiation on the whole even shell eigenspace and \(n_+=m_s^+-b^+\) its nonradiating dimension. The interface spectral budget gives
\[
       r_o^+\ \ge\ r_i^++r_s^++m_i^++b^+\ \ge\ r_s^++m_s^+,
       \qquad n_+\le \min(m_i^+,m_o^+).
\]
The same identities apply in the odd sector. [Strict shell parity ordering](parity-spectral-count.md#strict-comparison-and-index-count) · [Interface spectral budget](interface-spectral-budget.md)

If the even physical rank is one, a nonzero even nonradiating shell mode supplies \(m_o^+\ge1\), hence \(r_o^++m_o^+\ge6\). If the odd physical rank is one, a nonradiating odd shell mode supplies \(m_i^-\ge1\). Taking the absolute value of a nonzero real odd inner solid eigenfunction gives a nonzero even axisymmetric trial function with the same Rayleigh quotient, so \(r_i^++m_i^+\ge1\). The even physical rank must then be two, hence \(b^+\ge2\) and \(r_o^+\ge1+3+2=6\). Both cases contradict \(kR\le3\pi\). Finally \(5\ge r_o^++m_o^+\ge r_s^++m_s^+\ge 1+m_s^-+m_s^+\ge5\) forces all displayed shell counts and outer counts in (1). Since the whole even shell space then has rank two, the first inequality of the interface budget forces \(r_i^++m_i^+=0\). The full positive ground state is even and axisymmetric by uniqueness, proving the ground-state assertion. The inscribed-ball test follows by Dirichlet domain monotonicity.

A geometry-only consequence combines (1) with the [previous strict lower threshold](parity-spectral-count.md). Write \(a_{2,2}=9.095011330\ldots\) for the second positive zero of \(j_2\). If \(D_i\) contains a ball with \(r/R\ge\pi/a_{2,2}\), these two obstacles cannot match at **any** frequency with \(kR\le3\pi\). Indeed, a match would require \(kR>a_{2,2}\), hence \(kr>\pi\), contradicting the inner ground-state bound above. The inscribed ball may be off the axis.

## A quantitative second-illumination test at exact double

Work in one standing sector with complex shell trace dimension two at the tested frequency. Write \(f\) for the real standing atom, \(A=F_of\ne0\) for its measured far field, and \(\mathcal C h(\omega)=\overline{h(-\omega)}\). Write \(\Delta F=F_i-F_o\) and \(S_j=\mathbf 1+i(k/(2\pi))F_j\). Suppose the measured real radiation pair is independent. A putative match has exactly one regular matching line, \(\mathbb C\,\mathcal C A\), by corrected time reversal and the shell dimension. This implies \(\Delta F A\ne0\). There is a quantitative version using one new illumination with smooth density \(A\), and an outer trace distance computed from the original physical trace plane. [Exact-double and commutator tests](opposed-atomic-projection.md#a-single-commutator-test-at-an-exact-double-in-both-parities)

Use the duality \(\langle\cdot,\cdot\rangle_\Gamma\) linear in its first variable on \(H^{1/2}(\Gamma_o)\times H^{-1/2}(\Gamma_o)\). Let \(\mathcal V_0\) be the Laplace single-layer trace operator on \(\Gamma_o\) and \(\|p\|_L^2=\langle\mathcal V_0p,p\rangle_\Gamma\), the positive coercive boundary norm. Let \(A_\Gamma\) be the outgoing inner-exterior interface source operator on \(\Gamma_o\), taking a source density to its trace, and \(Q_o\) the physical Neumann trace map of the outer direct problem. Under the hypothetical match let \(Z\) be the span of the two real physical outer standing traces, complexified. By their independence and exact double it is the entire complex shell trace space. Assume a certified \(\beta>0,\alpha>0\) such that on \(Z^{\perp_L}\),
\[
 \operatorname{Re}\langle A_\Gamma p,p\rangle_\Gamma
       +\alpha\operatorname{Im}\langle A_\Gamma p,p\rangle_\Gamma
                                   \ge \beta\|p\|_L^2 .
\]
Such an \(\alpha,\beta\) exist at an exact shell resonance by the positive-imaginary tilt coercivity argument. Both parts annihilate \(Z\), so the inequality yields \(\beta\,\operatorname{dist}_L(p,Z)^2\) for every \(p\). The outer-only quantity \(d_A=\operatorname{dist}_L(Q_oA,Z)\) is positive. Indeed \(Q_o\) is injective on the span of the standing atom and the smooth densities under consideration, by zero trace, boundary Cauchy uniqueness, and impossibility of an outgoing entire incidence. Injectivity for this input class also follows by separating the standing atoms from the decaying smooth incident wave at infinity, then testing the incoming coefficient of the smooth part. The time-reversal channel and the original atom map to the physical trace plane, while \(A\) is smooth and not proportional to \(\mathcal C A\). [Boundary factorization and trace kernel](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel) · [Tilted boundary coercivity](relative-phase-crossing-rates.md#boundary-coercivity-after-a-positive-imaginary-tilt)

The exact factorization with exterior Dirichlet-to-far-field map \(G\) is \(B=\Delta F S_o^*=4\pi G A_\Gamma G^\dagger\) and \(Q_o=4\pi G^\dagger S_o\). Test with \(S_o A\). For \(\mathscr Z=(\Delta F A,S_o A)_{L^2(S^2)}\), this gives
\[
 \operatorname{Re}\mathscr Z+\alpha\operatorname{Im}\mathscr Z
    \ge \frac{\beta d_A^2}{4\pi},\qquad
 \boxed{\ \|\Delta F A\|_{L^2(S^2)}
        \ge \frac{\beta d_A^2}{4\pi\sqrt{1+\alpha^2}\,\|A\|_{L^2(S^2)}}\ }.             \tag{2}
\]
The second inequality uses the unitarity of \(S_o\). A validated upper bound on the discrepancy under this additional illumination below the right-hand side would disprove the original exact-double match. For a fixed trial pair, one way to certify \(\beta\) is to use the boundary Hilbert space with norm \(\|\cdot\|_L\). The real tilted operator has the form identity plus compact selfadjoint \(C\), since its leading real term is \(\mathcal V_0\). Select a finite orthogonal projection \(P\) containing \(Z\), certify \(\|C-PCP\|\le\eta\), and bound the least eigenvalue of the finite compression of \(I+C\) on \(\operatorname{ran}P\cap Z^{\perp_L}\) below by \(\mu\). Then \(\beta=\min(1,\mu)-\eta\) suffices if positive, by the direct-sum block structure of \(I+PCP\). The required tail error and the outer Neumann reconstructions have to be enclosed. This gives a finite-matrix bound once certified operator errors are supplied. It supplies no uniform \(\beta\) over arbitrary inner shapes.

There are also two exact constraints on the second illumination. At a standing match \(\Delta F f=\Delta F\mathcal C A=0\), so reciprocity implies \(\Delta F^*f=\Delta F^*A=0\). Hence \(\Delta F A\) is orthogonal to \(A\) and its standing polar evaluation is zero. The difference of the two optical identities then gives \(\|F_iA\|_2=\|F_oA\|_2\), even though the patterns themselves must differ. These tests concern complex amplitudes. They do not follow from intensity-only data in a single observation direction.

[RankDeficientThreshold](../InverseScattering/RankDeficientThreshold.lean) checks the integer budgets and exact-window conclusion, the \(j_4,j_6\) recurrence signs at \(3\pi\), and the Hilbert-space norm estimate in (2). The spectral ordering and physical factorization are the paper inputs above.
