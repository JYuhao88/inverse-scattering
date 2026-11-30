# Linear crossing rates detect regular matching channels

Fix two strictly nested smooth sound-soft obstacles with connected exteriors at a shell Dirichlet frequency \(\lambda_0=k_0^2>0\). Work on the full spaces or in one closed symmetry sector preserved by both obstacles. Let \(Z\) be the space of shell outer Neumann traces at \(\lambda_0\), and set \(m=\dim Z\). On the observation sphere use the outgoing convention and relative operator
\[
 B(\lambda)=(F_i(\lambda)-F_o(\lambda))S_o(\lambda)^*,
 \qquad S_j=I+\frac{ik}{2\pi}F_j .
\]
Write \(E=\ker B(\lambda_0)\) on the angular \(L^2\) space and \(r=\dim E\). Thus \(E\) is the space of regular common incident channels after the unitary change by \(S_o\). All quantities here use the same symmetry sector if one is specified.

There exists a fixed \(\alpha>0\) such that the compact selfadjoint observable
\[
                   C(\lambda)=\operatorname{Re}B(\lambda)
                                      +\alpha\operatorname{Im}B(\lambda)
\]
has exactly \(m\) negative eigenvalues just below \(\lambda_0\), counted with multiplicity, and none just above. Write their magnitudes in decreasing order as \(\mu_1(\lambda),\dots,\mu_m(\lambda)>0\). If \(d_1\ge\cdots\ge d_r>0\) are the eigenvalues of the compression of \(C'(\lambda_0)\) to \(E\), then
\[
   \lim_{\lambda\uparrow\lambda_0}
   \frac{\mu_j(\lambda)}{\lambda_0-\lambda}=
      \begin{cases}
         d_j,&1\le j\le r,\\
         0,&r<j\le m .
      \end{cases}                                                     \tag{1}
\]
This distinguishes regular angular channels from the remaining boundary eigentraces, even though zero is a nonisolated spectral point of the angular compact operator.

## Boundary coercivity after a positive imaginary tilt

Let \(A(\lambda)\) be the outgoing interface operator and \(G(\lambda)\) the exterior Dirichlet-to-far-field operator. Use the boundary Riesz identification as in the [relative factorization](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel), so \(A\) acts on one complex Hilbert space and \(B=4\pi G A G^*\). The operator \(G\) is compact and injective and \(G^*\) has dense range. Indeed for the latter use injectivity of \(G\). The flux identity gives
\[
 \operatorname{Im}(A p,p)=k\|G A p\|^2 .
\]
Hence \(\operatorname{Im}A\succeq0\) and its kernel is \(\ker A\). At \(\lambda_0\), the kernels of \(A\) and \(A^*\) agree and equal \(Z\). The real part of \(A\) is a positive coercive Laplace single layer plus a compact selfadjoint term. These facts also hold on each indicated invariant sector. [Interface flux and kernel](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel)

Fix \(c_*>0\) below the coercivity constant of the Laplace layer. Some \(\alpha>0\) gives \(H_0=\operatorname{Re}A(\lambda_0)+\alpha\operatorname{Im}A(\lambda_0)\ge c_* I\) on \(Z^\perp\). Otherwise choose unit \(p_j\in Z^\perp\) with \(((\operatorname{Re}A+j\operatorname{Im}A)p_j,p_j)<c_*\). Boundedness of \(\operatorname{Re}A\) forces \((\operatorname{Im}A p_j,p_j)\to0\), so every weak subsequence limit belongs to \(\ker (\operatorname{Im}A)^{1/2}=Z\). It also belongs to \(Z^\perp\), hence is zero. The compact term in the real part has quadratic form tending to zero on this subsequence. Coercivity of the Laplace part contradicts the displayed strict inequality. Both real and imaginary parts annihilate \(Z\), so \(H_0=0\) there.

Let \(H(\lambda)=\operatorname{Re}A(\lambda)+\alpha\operatorname{Im}A(\lambda)\) with this fixed tilt. The compression of \(A'(\lambda_0)\) to \(Z\) equals the positive definite shell mass Gram form by the differentiated Green identity. Its imaginary compression is zero, so the compression of \(H'(\lambda_0)\) is the same positive definite form. The \(Z^\perp\) block stays uniformly positive near \(\lambda_0\), and the off-diagonal blocks are \(O(|\lambda-\lambda_0|)\). Completing the square in the two blocks reduces the form's negative index to that of the Schur complement on \(Z\). That complement equals \((\lambda-\lambda_0)P_ZH'(\lambda_0)|_Z+O(|\lambda-\lambda_0|^2)\). This proves the negative index claims for \(H\). [Shell mass crossing form](relative-factorization.md#the-full-crossing-form-at-a-multiply-resonant-value)

The same indices hold for \(C=4\pi G H G^*\) on the angular space. A negative definite subspace for \(C\) maps injectively under \(G^*\) onto a negative definite subspace for \(H\). Conversely approximate a finite basis of the negative space of \(H\) by elements from the dense range of \(G^*\). The Gram matrix of the restricted quadratic form stays negative definite under sufficiently accurate approximation. Its preimages supply the same negative dimension for \(C\). Also \(C(\lambda_0)\succeq0\) and its kernel is \((G^*)^{-1}Z=E\). The family \(C\) is differentiable in compact-operator norm by the smooth far-field kernels. Its derivative on \(E\) is positive definite by the same shell mass identity after compression. [Dense-range preservation of finite negative frames in Lean](../InverseScattering/RelativePhaseIndex.lean)

## Exact detuning rates without an isolated angular eigenvalue

Put \(C_0=C(\lambda_0)\), \(D=C'(\lambda_0)\), \(\varepsilon=\lambda_0-\lambda\), and work below the resonance. Then \(-C(\lambda)=-C_0+\varepsilon D+o(\varepsilon)\) in operator norm, with \(D\) compact. For \(j\le r\), test the min–max principle on the span of the top \(j\) eigenvectors of \(D\) compressed to \(E\). The \(C_0\) term vanishes there, so \(\liminf\mu_j/\varepsilon\ge d_j\).

For the upper bound, take any frequency sequence tending up to \(\lambda_0\). In the span of the largest \(j\) positive eigenvectors of \(-C(\lambda)\), choose a unit vector \(h_\varepsilon\) orthogonal to the top \(j-1\) eigenvectors of the compression of \(D\) to \(E\) if \(j\le r\). If \(j>r\), impose orthogonality to all of \(E\) instead. These choices are possible by the dimensions. Then
\[
 \mu_j(\lambda)\le -(C(\lambda)h_\varepsilon,h_\varepsilon),
            \qquad (C_0h_\varepsilon,h_\varepsilon)=O(\varepsilon).
\]
The second assertion follows by expansion and nonnegativity of \(\mu_j\). A weak subsequence limit \(h\) lies in \(E\), because \(C_0^{1/2}h_\varepsilon\to0\) strongly. Compactness of \(D\) gives \((D h_\varepsilon,h_\varepsilon)\to(Dh,h)\). Discard the nonpositive contribution of \(-C_0/\varepsilon\) to bound the limiting slope by \((Dh,h)\). If \(j\le r\), the limiting orthogonality restrictions give \((Dh,h)\le d_j\|h\|^2\le d_j\). If \(j>r\), they give \(h=0\). This proves (1).

These are also rates of the actual relative unitary eigenphases at one. Indeed \(U=S_i S_o^*=I+i\kappa B\), \(\kappa=k/(2\pi)\). For a relative eigenvalue \(e^{i\theta}\), the corresponding eigenvalue of \(C\) is \([\sin\theta+\alpha(1-\cos\theta)]/\kappa\). The only zero of this expression on the circle besides one would give an eigenvector of \(C_0\) outside \(E=\ker B(\lambda_0)\), so it is absent from the spectrum of \(U(\lambda_0)\). Indeed the non-one spectrum of this compact perturbation of the identity consists of isolated eigenvalues. Norm continuity of the normal operators gives a uniform spectral exclusion near that other zero for nearby frequencies. Thus the \(m\) negative eigenvalues approaching zero in (1) arise from small negative eigenphases, and their absolute phase rates are \(\kappa_0d_j\) or zero. This conversion works without following individual eigenvectors through coincidences.

## A test at exact double multiplicity

For an axial mirror-symmetric physical match, use separately the axisymmetric even and odd standing sectors. At sector multiplicity \(m=2\), the regular matching dimension is exactly one. The standing atom contributes one matching direction modulo \(L^2\) densities. Corrected time reversal supplies a nonzero smooth matching channel, since the standing atom has nonzero far field. The dimension bound applies to regular \(L^2\) densities as well as smooth ones. Their Herglotz waves are entire by compact angular support, and an entire incident wave that is outgoing is zero. Fourier injectivity then gives injection of the mixed atomic and regular matching space into the two-dimensional sector shell eigenspace. There is consequently no second independent regular channel. [Dimension bound for the standing correction](resonant-scattering-channel.md#fixed-frequency-exclusions-including-exact-double)

Thus at a hypothetical match of exact multiplicities \((2,2)\), observing the two negative curves in each appropriately tilted sector must give one strictly positive linear rate and one rate zero in (1). Two positive rates, or both rates zero, excludes a physical match. This test uses the full relative operator on a one-sided frequency interval; one measured plane-wave pattern at the exact frequency does not give those curves. It is a necessary signature and supplies no universal contradiction.

## A lower rate for the sublinear branch of a plane-wave match

At the same exact-double physical match, write \(\varepsilon=\lambda_0-\lambda>0\). The second eigenvalue magnitude in each parity obeys the additional bound
\[
  \mu_2(\lambda)\ge c\varepsilon
            \left(\frac{\log\log(1/\varepsilon)}{\log(1/\varepsilon)}\right)^2
     \quad\text{for all sufficiently small }\varepsilon.             \tag{2}
\]
The constant can depend on the pair and frequency. This rules out, for example, a second eigenphase approaching one at a power strictly greater than one. The argument uses the explicit singularity of the standing plane-wave input, in addition to its independence from the regular input.

Let \(h_1\) span the regular angular kernel. Let \(f\) be the matching standing atom in the parity under consideration and \(h_2=S_o(\lambda_0)f\) the corresponding distribution in the relative angular coordinates. It is an atomic combination at the two axial directions plus a smooth function. Set \(p_i=G(\lambda_0)^*h_i\). The adjoint here acts on distributions by the smooth far-field kernel, and the [boundary factorization for atomic data](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel) identifies these two vectors with shell traces up to the common constant \(4\pi\). They are independent by shell restriction and Cauchy uniqueness. Thus they span the two-dimensional \(Z\).

Let \(\Pi_L\) project onto all spherical harmonics of degrees at most \(L\). It commutes with the symmetry projections. The addition formula gives \(\|\Pi_L\delta_\omega\|_2^2=(L+1)^2/(4\pi)\) for any direction \(\omega\), so \(\|\Pi_L h_2\|_2\le C(L+1)\). There is also a boundary-norm approximation
\[
   \|G(\lambda_0)^*\Pi_L h_2-p_2\|
                         \le C(L+2)D^L/L!                         \tag{3}
\]
for some fixed \(C,D>0\). Indeed the far field of the exterior solution for Dirichlet data \(q\) can be represented by its Cauchy data on a fixed enclosing sphere. Their norms on that sphere are bounded by a constant times \(\|q\|\) in the boundary space of \(G\), by the exterior solution and local regularity estimates. The angular kernel in that representation is a plane-wave exponential in \(\omega\cdot y\), times a polynomial of angular degree at most one. Truncating the exponential at degree \(L-1\) therefore approximates \(Gq\) uniformly by a spherical polynomial of degree at most \(L\) with error at most \(C D^L\|q\|/L!\). The projection bound \(\|\Pi_L v\|_\infty\le (L+1)\|v\|_2/\sqrt{4\pi}\) follows from the same addition formula. Subtract the approximating polynomial before applying \(I-\Pi_L\). Pairing the resulting uniform angular error with the finite measure \(h_2\) proves (3) by duality. [Spherical-harmonic addition theorem](https://dlmf.nist.gov/14.30.E9) · [Exterior Green representation](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

Take \(L\) to be the integer ceiling of a sufficiently large constant times \(\log(1/\varepsilon)/\log\log(1/\varepsilon)\). The elementary factorial bound \(L!\ge (L/e)^L\) makes the right side of (3) at most \(\varepsilon\) for all sufficiently small \(\varepsilon\). Since \(G(\lambda)^*\) is differentiable in operator norm on the angular \(L^2\) space,
\[
 G(\lambda)^*(a_1h_1+a_2\Pi_Lh_2)
       =a_1p_1+a_2p_2+e_\varepsilon(a),\qquad
             \|e_\varepsilon(a)\|\le C\varepsilon(L+1)|a|.
\]
For \(z(a)=a_1p_1+a_2p_2\), the positive crossing form gives \((H'(\lambda_0)z(a),z(a))\ge c_1|a|^2\). Also \(H_0 z(a)=0\), so the only zeroth-order error in the perturbed quadratic form is \((H_0 e_\varepsilon,e_\varepsilon)\). Expanding \(H(\lambda_0-\varepsilon)\) therefore bounds the full form above by
\[
                 -c_1\varepsilon |a|^2+C\varepsilon^2(L+1)^2|a|^2
                      \le -(c_1/2)\varepsilon |a|^2 .
\]
In particular the two angular approximants are independent. Their angular norm in each combination is at most \(C(L+1)|a|\). The variational principle for \(-C\), with these two vectors and the factorization by \(4\pi\), gives \(\mu_2\ge c_2\varepsilon/(L+1)^2\), proving (2). The same rate bound up to a fixed constant holds for the corresponding relative eigenphase by the conversion above. This lower bound accompanies the strict sublinear upper conclusion \(\mu_2=o(\varepsilon)\); it does not give an exact asymptotic for that branch.
