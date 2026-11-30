# A rank-two optical model beyond finite point sources

There are two abstract scattering operators on the same even axisymmetric sector with unitary \(S_j\), reciprocity, entire kernels of finite exponential type for \(S_j-\mathbf 1\), and a nonnegative real relative scattering form. Their smooth coincidence space is one-dimensional and becomes two-dimensional on adjoining the standing polar atom. The common amplitude of that atom has **two independent real quadratures even modulo the full class of finite real-center point multipoles**. In particular the optical and reciprocity identities do not by themselves rule out an exact-double sector with observed rank two.

## The diagonal pair and its polar atom

Work on \(H=L^2_{\rm even}([-1,1],dt/2)\), with inner product linear in its second entry and \(\mathcal C\) the usual conjugation. This is the zonal even sector, where conjugation agrees with the physical angular map \(h(\omega)\mapsto\overline{h(-\omega)}\). Let \(e_0(t)=1\), and choose a real even polynomial orthonormal basis \((e_n)_{n\ge1}\) of \(e_0^\perp\) such that \(e_n(1)=e_n(-1)=0\). To obtain it, start with dense mean-zero even polynomials. For any such polynomial \(p\), subtract \(p(1)b_m\), where
\[
 b_m(t)=\frac{t^{2m}-1/(2m+1)}{1-1/(2m+1)} .
\]
This leaves it mean zero and makes its endpoint values vanish. Since \(b_m\to0\) in \(L^2\), these modified polynomials are still dense. Gram–Schmidt on a countable dense family gives the desired basis.

Let \(S_i e_0=S_o e_0=i e_0\). For \(n\ge1\), put \(S_i e_n=e^{2i\epsilon_n}e_n\), \(S_o e_n=e^{i\epsilon_n}e_n\), where \(0<\epsilon_n<\pi/4\) decrease sufficiently fast. For a prescribed \(\tau>0\), set \(M_n=\sup_{z\in\mathbb C}e^{-\tau|z|}|e_n(z)|<\infty\). It suffices to choose \(\epsilon_n M_n^2\le 2^{-n}\). The diagonal kernel series of \(S_j-\mathbf 1\) then converge locally uniformly on \(\mathbb C^2\) and are bounded by \(C e^{\tau(|z|+|w|)}\). This follows termwise from \(|e^{im\epsilon_n}-1|\le m\epsilon_n\) for \(m=1,2\). The operators are unitary and symmetric under the transpose \(S^T=\mathcal C S^*\mathcal C\).

Let \(a_{\mathrm{pole}}=(\delta_1+\delta_{-1})/2\). Extend identity-plus-smoothing operators to \(H+\mathbb C a_{\mathrm{pole}}\) by applying their analytic kernels to the atom. The endpoint values above give
\[
 (S_i-\mathbf 1)a_{\mathrm{pole}}
  =(S_o-\mathbf 1)a_{\mathrm{pole}}=(i-1)e_0 .
\]
The coincidence space on \(H\) is \(\mathbb C e_0\), since all other eigenphases differ. The enlarged coincidence space is \(\operatorname{span}_{\mathbb C}\{e_0,a_{\mathrm{pole}}\}\), since the atom produces no difference. For \(c=k/(2\pi)>0\) write \(F_j=(S_j-\mathbf 1)/(ic)\) and \(B=(F_i-F_o)S_o^*\). The Hermitian real part of \(B\) is zero on \(e_0\) and has the strictly positive eigenvalues \(\sin(\epsilon_n)/c\) on \(e_n\), \(n\ge1\). Unitarity supplies the usual optical identities and transposition symmetry supplies reciprocity. [Diagonal optical model](fixed-frequency-scattering.md#optical-positivity-and-angular-analyticity-permit-an-atomic-match-at-the-operator-level)

## Two entire directions that leave the atom fixed

Choose two nonzero, nonnegative, smooth even functions \(b_1,b_2\) on \(\mathbb R\) with disjoint compact supports in \((-R,R)\), where \(0<R<\pi/2\). For example take disjoint bump pairs supported around two distinct positive locations and their negatives. Put
\[
 \phi_j(z)=(1-z^2)\int_\mathbb R e^{-izx}b_j(x)\,dx .
\]
These functions are entire, even and real on the real axis. They vanish at \(1,-1\) and have strictly positive mean on \([-1,1]\), because \(\cos(tx)>0\) for \(|t|\le1\) on the supports and \(1-t^2>0\) on the open interval. Integration by parts in \(x\) shows rapid decay on the real axis and, for all complex \(z\), a bound of the form \(C e^{R|\operatorname{Im}z|}\), after taking enough derivatives to absorb \(1-z^2\) away from a bounded disk. The two functions are linearly independent on the interval by the analytic identity theorem and Fourier injectivity of the two disjoint source profiles.

Take a real orthonormal basis \(h_1,h_2\) of their real span. Rotate it inside that span so that \(m_j=(h_j,e_0)\ne0\) for both \(j\), which is possible since the mean is a nonzero real linear functional on the span. Each \(h_j\) is still even and analytic, vanishes at both endpoints, is of finite exponential type, and decays rapidly on the real axis. Let \(P_{h_j}\) be the orthogonal projections onto their complex lines. Define
\[
 V=\mathbf 1+(i-1)P_{h_1}+(-i-1)P_{h_2}.
\]
It acts by \(i,-i\) on the two lines and by \(1\) on their orthogonal complement, so it is unitary. Since the profiles are real, \(V^T=V\). The smoothing part has analytic kernel \((i-1)h_1(z)h_1(w)+(-i-1)h_2(z)h_2(w)\), so \(V a_{\mathrm{pole}}=V^T a_{\mathrm{pole}}=a_{\mathrm{pole}}\). At the same time both projections of \(e_0\) are nonzero.

Set
\[
 S'_j=V S_j V^T,\qquad F'_j=(S'_j-\mathbf 1)/(ic).
\]
Both \(S'_j\) are unitary and symmetric. The kernels of \(S'_j-\mathbf 1\) are still entire and of finite exponential type in both variables. Expanding the product gives sums of the old kernels and finite compositions. Each kernel composition integrates the middle variable on the compact real interval. Local uniform bounds justify holomorphy, and the same exponential bound persists with the larger of \(\tau,R\). For example, both variables can be bounded with \(C e^{\max(\tau,R)(|z|+|w|)}\).

The two coincidence spaces are \((V^T)^{-1}\mathbb C e_0\) on \(H\) and \((V^T)^{-1}\operatorname{span}_{\mathbb C}\{e_0,a_{\mathrm{pole}}\}\) on \(H+\mathbb C a_{\mathrm{pole}}\). The first line is analytic, so it is also exactly the smooth coincidence space. In the enlarged space the second generator is still the same atom. The relative operator retains the positivity by unitary equivalence,
\[
 (F'_i-F'_o)(S'_o)^*
   =V (F_i-F_o)S_o^* V^*.
\]
Here \(V^T(V^T)^*=\mathbf 1\). We use congruence to preserve transpose reciprocity and conjugacy to preserve the relative form.

## The measured quadratures

The shared amplitude is
\[
 \begin{aligned}
 A=F'_i a_{\mathrm{pole}}=F'_o a_{\mathrm{pole}}
  &=\frac{1+i}{c}V e_0\\
  &=\frac{e_0-2m_1h_1}{c}
       +i\,\frac{e_0-2m_2h_2}{c}.
 \end{aligned}
\]
The factor follows from \(S'_j a_{\mathrm{pole}}-a_{\mathrm{pole}}=(i-1)V e_0\). The last expression gives both quadratures directly. Real independence of these quadratures follows already from both \(m_j\ne0\) and the independence of \(e_0,h_1,h_2\). Here \(e_0\) is outside their span because both \(h_j\) vanish at the endpoints.

There is a stronger quotient conclusion. Let \(\mathcal F\) be the space of all finite sums \(p_\ell(\omega)e^{-ik y_\ell\cdot\omega}\) with real centers \(y_\ell\) and polynomial angular factors \(p_\ell\). If an element of \(\mathcal F\) is invariant under axial rotations, all its genuine centers are on that axis. Indeed two outgoing finite multipole representations with the same far field agree by Rellich and continue identically in the complement of the union of their center sets. Thus their nonremovable singular centers coincide. The finite set of genuine centers is invariant under axial rotations, so no center is off the axis. Averaging each angular polynomial around the axis then leaves an angular polynomial in \(t=\omega_3\), since \(\omega_1^2+\omega_2^2=1-t^2\). Hence an axially invariant member of \(\mathcal F\) is the restriction of an exponential polynomial \(\sum_\ell p_\ell(t)e^{-i\lambda_\ell t}\) with real \(\lambda_\ell\). The identity theorem tests this equality on the entire complex \(t\)-plane. [Uniqueness and symmetry of genuine centers](finite-source-quotient.md#localization-of-finite-multipole-centers)

A nonzero such exponential polynomial cannot decay as \(t\to+\infty\) on the real axis. Merge equal frequencies and divide by \(t^m\), where \(m\) is the largest degree of a nonzero coefficient polynomial. This gives a nonzero trigonometric sum of its leading coefficients plus an \(O(t^{-1})\) error. The trigonometric sum has positive limiting Cesàro mean square because the frequencies are distinct. If the original function decayed, the trigonometric sum would tend to zero, a contradiction.

Every linear combination of \(h_1,h_2\) is rapidly decaying, so their complex span intersects \(\mathcal F\) only at zero. Since \(e_0\in\mathcal F\), the two displayed quadratures have independent quotient classes, even over \(\mathbb C\) after complexification. In particular the common amplitude is outside \(\mathcal F\), and hence outside every finite spherical harmonic class about any real center. Its quotient rank is two.

The construction also works in the odd sector. Take \(e_0=\sqrt3\,t\) and use endpoint corrections proportional to \(t^{2m+1}-3t/(2m+3)\) to construct an odd polynomial basis of \(e_0^\perp\) with vanishing endpoint values. The correction is orthogonal to \(t\), can be normalized to have value one at \(1\), and tends to zero in \(L^2\). Use the two profiles \(t\phi_j(t)\), which have positive overlap with \(e_0\) and still decay rapidly. The odd atom \((\delta_1-\delta_{-1})/(2i)\) has nonzero evaluation pairing with \(e_0\) and zero pairing with the endpoint-vanishing profiles. Its common amplitude is the same formula with the new \(e_0,h_1,h_2\) multiplied by a nonzero complex constant. Such a factor only rotates and scales the pair of real quadratures. In the odd sector the physical conjugation is \(-\overline{(\cdot)}\), so the physical quadratures are \(i\operatorname{Im}A,-i\operatorname{Re}A\) and their quotient classes are again independent. Taking the direct sum of the two constructions gives simultaneous agreement for both standing atoms and hence for the traveling polar atom, with rank two in each sector.

## Scope of the model

The construction concerns operators on angular data. It preserves the exact optical identities, reciprocity, positivity of the relative form, polar-atom normalization, and the two coincidence dimensions. The common amplitude has the exponential type of a compact smooth axial-source transform, up to its constant term. Its analytic continuation therefore does not violate the elementary finite-exponential-type restriction that follows from compact physical surface support. For the kernels, a bound in \(e^{C(|z|+|w|)}\) also gives an exponential-type bound in the imaginary vector parts on the complex unit spheres, where the norm of each real part is controlled by that of its imaginary part.

The construction gives no obstacles, no common shell Cauchy traces, and no realization of the transformed angular kernels as physical Dirichlet solution operators. These additional Helmholtz and boundary constraints are needed for an exclusion of an actual rank-two match.
