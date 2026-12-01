# A single contraction tests both parity spaces at the specified wavenumber

Use the [Cartesian boundary generators](boundary-generators.md) at fixed \(k>0\) on the outer wall of a smooth connected obstacle. Assume the two strictly nested obstacles are coaxial and mirror-symmetric. Take the full available complex axisymmetric shell normal-trace spaces \(T_+,T_-\) in the two parities. Set \(T=T_+\oplus T_-\), with its surface \(L^2\) product. All finite matrices below use orthonormal surface bases, and \(^*\) denotes conjugate transpose. Define operators on \(T\) by their forms:
\[
 A=\sum_{j=1}^3({\cal D}_j|_T)^*({\cal D}_j|_T)+k^2I,\qquad
 B_j=ik(M_j-M_j^*),\qquad M_j=P_T{\cal D}_j|_T .
\]
Only \(M_j\) is projected *before* taking products. Components of \({\cal D}_jT\) outside \(T\) contribute to \(A\). For a unit real direction \(d\) the exact residual is
\[
 \sum_j\|({\cal D}_j-ikd_j)g\|_2^2
       =(g,[A+\sum_j d_j B_j]g),\qquad g\in T.                    \tag{1}
\]
Here the inner product in the displayed matrix notation is conjugate-linear in the first slot. On axisymmetric \(T\), \(M_x=M_y=0\) since the horizontal derivatives of an axisymmetric interior potential have azimuthal order one. The kernel at \(d=\pm e_z\) is the prescribed traveling trace line if that direction matches, and zero otherwise.

Reflection makes \(A=\operatorname{diag}(A_+,A_-)>0\). It makes \(B_z\) off-diagonal since the axial derivative reverses parity. Write
\[
              C=A_+^{-1/2}(B_z)_{+-}A_-^{-1/2},
              \qquad s=\|C\|_{\rm op}.
\]
Then \(s\le1\) for every candidate pair. **The single axial plane wave has equal far fields precisely when \(s=1\)**, assuming both sectors nonempty. At exact multiplicity two in each parity this uses one \(2\times2\) complex matrix. The next singular value is always strictly below one: otherwise the nullspace of (1) would contain two independent densities representing the very same plane direction, contrary to the layer isomorphism. If one sector is empty the axial traveling wave cannot match. The result includes resonant solid obstacles and does not require a physical scattering computation on the inner exterior.

Indeed in coordinates \(a=A_+^{1/2}g_+, b=A_-^{1/2}g_-\) the form for the two axial directions is
\[
 \|a\|^2+\|b\|^2\ \pm\ 2\operatorname{Re}\langle a,Cb\rangle .
\]
Positivity gives contractivity by taking both signs and testing with \(a=Cb\). The minimum divided by \(\|a\|^2+\|b\|^2\) is exactly \(1-s\). The lower bound follows from Cauchy–Schwarz and \(2\|a\|\|b\|\le\|a\|^2+\|b\|^2\). For \(s>0\) choose a unit right singular vector \(b\) at \(s\) and take \(a=\mp Cb/s\). At \(s=0\) the quotient is identically one. [ParityGeneratorPencil](../InverseScattering/ParityGeneratorPencil.lean) verifies nonnegativity, the zero directions, and attainment of the minimum. [ParityGeneratorMatch](../InverseScattering/ParityGeneratorMatch.lean) derives the membership equivalence from the residual formula and its physical kernel line. The layer representation identifying that line is a paper argument. The same calculation on this axisymmetric \(T\) gives \(1-|d_z|s\) for any unit \(d\); a tilted plane wave generally has a non-axisymmetric physical trace.

Equip all \(H^1\) boundary densities with the norm \(\|h\|_*^2=\sum_j\|{\cal D}_j h\|_2^2+k^2\|h\|_2^2\); ellipticity gives equivalence with \(H^1\). Let \(q_d\) be the outer Neumann trace for the actual unit axial plane wave. One gets the explicit angular error bound
\[
             \frac{\operatorname{dist}_*(q_d,T)}{\|q_d\|_*}
                       \ \ge\ \sqrt{(1-s)/2}.                       \tag{2}
\]
In fact the stacked residual operator in (1) has norm at most \(\sqrt2\) from this norm to the vector \(L^2\) norm, and kills \(q_d\). Its minimum on the \(*\)-unit sphere of \(T\) is \(\sqrt{1-s}\). Apply the operator to a unit vector in \(T\) with maximal projection on the line \(\mathbb C q_d\), first subtracting its component along the line. If the projection is zero the distance in (2) is already one. This certificate uses a norm with one derivative. The [mixed pressure estimate](axial-transfer-pressure.md) gives a separate surface \(L^2\) bound.

There is also a convenient test robust to finite matrix errors. If computed approximants \(\widehat A_\pm\) and \(\widehat B\) have operator errors at most \(\epsilon_\pm\) and \(\epsilon_B\), respectively, let \(L_\pm=\widehat A_\pm-\epsilon_\pm I\). One may replace each \(\widehat A_\pm\) by its Hermitian part first. If \(L_\pm\) are positive definite, then
\[
 s\le\|L_+^{-1/2}\widehat B L_-^{-1/2}\|
        +\frac{\epsilon_B}{\sqrt{\lambda_{\min}(L_+)\lambda_{\min}(L_-)}} .
\]
To see this, use the supremum of the mixed form divided by the product of the two positive quadratic norms. An enclosed upper bound strictly below one excludes equality at the specified \(k\). Error bounds must cover the actual shell subspaces as well as quadrature and exterior solves. This gives an exact finite test assuming the spectral and boundary data are supplied. The argument proves \(s\le1\), with a simple possible unit singular value. A universal *strict* inequality on all nested smooth pairs remains the outstanding step.

## Upper bounds for the coupling from each parity separately

Let \(G_{\perp,s}\) be the sum of the two horizontal derivative Grams on \(T_s\). In a nonempty sector put
\[
 \eta_s=\lambda_{\min}\big(A_s^{-1/2}G_{\perp,s} A_s^{-1/2}\big)\in[0,1].
\]
Then the directly computable bound
\[
                   s\le\sqrt{(1-\eta_+)(1-\eta_-)}
\]
uses no mixed matrix entries. In fact for \(v\in T_+\), \(w\in T_-\), the modulus of their \(B_z\)-pairing is bounded by
\(k(\|v\|\|{\cal D}_zw\|+\|{\cal D}_zv\|\|w\|)\).
Apply Cauchy–Schwarz to the two real vectors \((k\|v\|,\|{\cal D}_zv\|)\), \((\|{\cal D}_zw\|,k\|w\|)\); their squared norms are the corresponding \(A\)-forms minus the transverse energies. The extremal definition of \(\eta_s\) yields the bound. Thus a certified positive lower bound in *either* parity gives a quantitative gap for the traveling wave even when the other parity has an exact standing match. The [large-ring bound](ring-generator-gap.md) can be stronger because it uses cancellations in the mixed matrix itself.
