# The nested detuning window and a high-angular-channel model

Let \(P=B_s(p)\), \(c\notin\overline P\), and \(k_*=\kappa/s\) at the first Dirichlet dipole of \(P\). Consider the physical near-match sequences of [the separating-sphere detuning test](off-center-dipole-robin-detuning.md), with \(k_j\to k_*\) and smooth comparisons confined to shrinking neighborhoods of \(\partial P\). Fix a separating radius \(s<R<|c-p|\) sufficiently close to \(s\) that the empty enclosing ball has exactly four eigenvalues below \(k_j^2\) and none equal to it, for large \(j\). On the actual truncated comparison exterior \(G_j(R)=B_R(p)\setminus\overline C_j\), let \(\lambda_m^D(R)\) denote the all-Dirichlet eigenvalues, and let \(\lambda_m^\beta(R)\) have real Robin condition \(\partial_\nu+\beta\) at the outer sphere and Dirichlet condition on the actual wall. Here and below multiplicity is counted over the reals.

Every such near-match satisfies the strict window
\[
                  \lambda_3^\beta(R)<k_j^2<\lambda_3^D(R)
                  \tag{1}
\]
for each fixed \(\beta\ge0\) and \(R\) as above, eventually in \(j\). The left inequality is the separating-sphere Robin result of signed fact db7db16ea224c2c7, whose hypotheses are exactly the shrinking spherical collar and physical one-wave convergence at the first dipole. For the right inequality, use the whole actual free open region \(\Omega=G_j(R)\) in signed fact 53d1b8c25cdfc1c6, the [free-core index test](off-center-pocket-core-index-gap.md). Its spherical enclosure has four negative directions and is nonresonant in a fixed neighborhood of the limiting frequency. If \(\lambda_3^D(R)\le k_j^2\) along an infinite subsequence, its first three eigenfunctions supply the required three nonpositive trials, including equality. That theorem gives a uniform positive full \(L^2\) discrepancy on a compact nonresonant band about \(k_*\), contradicting the subsequence. This application counts actual free-domain eigenvalues, even when the largest empty spherical core has its dipole above the measuring frequency.

The signs in (1) can coexist at *every* fixed nearby separating radius and *every* fixed Robin coefficient in a self-adjoint model with the actual spherical exterior radial equation in two angular channels. The construction below explains why the strict signs, even together with convergence to a threefold pocket dipole, do not suffice as an algebraic contradiction. A geometric argument controlling which angular channels can carry leakage from actual Dirichlet comparisons would provide additional information.

## The transfer form between two enclosing spheres

For a real physical Helmholtz phase \(v\) zero on the comparison wall, multiplying by a cutoff \(\chi\) compactly supported inside a larger sphere gives
\[
       \int\bigl(|\nabla(\chi v)|^2-k^2|\chi v|^2\bigr)
                =\int |\nabla\chi|^2 |v|^2 .
\]
This follows by using \(\chi^2v\) in the actual weak equation. Thus making the Robin trials vanish by an exterior cutoff yields nonnegative trial energies. An exact annular filling rather than a cutoff gives a boundary energy whose Robin coefficient depends on the angular degree. The following explicit model keeps that dependence.

Fix \(0<s<R_+\) and \(k_*>0\). In two orthogonal real channels of degree \(\ell\) use the radial variable \(f(r)=r\,u_\ell(r)\) on \([s,R]\), for any \(R\in(s,R_+]\). Its shifted radial differential expression is
\[
         -f''+\bigl(\ell(\ell+1)/r^2-k_*^2\bigr)f .
\]
For all sufficiently large \(\ell\), \(y_\ell(k_*r)\) is strictly negative on \([s,R_+]\). Define
\[
 F_\ell(r)=\frac{r\,y_\ell(k_*r)}{s\,y_\ell(k_*s)},\qquad
 m_\ell=-F_\ell'(s).
\]
Then \(F_\ell>0\), \(F_\ell(s)=1\), and it is an exact zero-energy solution of this radial differential expression. The finite outgoing magnitude polynomial gives
\[
 |h_\ell^{(1)}(x)|\ge(2\ell-1)!!\,x^{-\ell-1}.
\]
The finite outgoing series, reading coefficients backwards from the last one, gives the reverse upper bound with factor \(e^{2x}\). On compact positive \(x\)-intervals the power series \(j_\ell(x)=O(x^\ell/(2\ell+1)!!)\) then gives \(|y_\ell(x)|\ge(2\ell-1)!!\,x^{-\ell-1}/2\) for all large \(\ell\). Its sign follows from fixed-argument asymptotics at one point and nonvanishing on the interval. The same upper and lower bounds show \(|y_{\ell-1}(x)/y_\ell(x)|=O(1/\ell)\) uniformly there. Thus the derivative recurrence gives
\[
       F_\ell'(r)/F_\ell(r)=-\ell/r+O(1/\ell)
       \quad\text{uniformly on }[s,R_+].
\]
In particular \(m_\ell>0\) for large \(\ell\). [Finite spherical Hankel formulas](https://dlmf.nist.gov/10.49) · [Spherical derivative recurrence](https://dlmf.nist.gov/10.51.E2) · [Fixed-argument asymptotics](https://dlmf.nist.gov/10.19.i)

Componentwise integration by parts with \(f/F_\ell\) gives the exact radial identity
\[
\begin{split}
 \int_s^R \bigl(|f'|^2+[\ell(\ell+1)/r^2-k_*^2]|f|^2\bigr)dr
       + B|f(R)|^2
 &= m_\ell |f(s)|^2
  +\bigl(B+F_\ell'(R)/F_\ell(R)\bigr)|f(R)|^2\\
 &\quad+\int_s^R F_\ell^2 |(f/F_\ell)'|^2dr .
\end{split}
\tag{2}
\]
This holds for \(f\in H^1((s,R);\mathbb R^2)\) by density. A usual physical Robin parameter \(\beta\) at \(R\) corresponds to \(B=\beta-1/R\) in the \(f=r u_\ell\) variable, with the lower-end contribution absorbed in the model's coupling at \(s\).

## A common choice of coupling realizes every strict window

Equip \(\mathbb R\oplus\mathbb R^2\oplus\mathbb R\oplus L^2((s,R);\mathbb R^2)\) with the ordinary Hilbert norm, and write the variables as \((t,z,\zeta,f)\). The scalar \(t\) models the pocket ground state and \((z,\zeta)\) its three-dimensional dipole cluster. Pick \(g_\ell>0\) tending to zero, and set \(\delta_\ell=g_\ell^2/m_\ell>0\). Add to the left form in (2) the terms
\[
        -|t|^2+\delta_\ell(|z|^2+|\zeta|^2)-2g_\ell z\cdot f(s).
\]
These forms are bounded below and closed on the product of the finite-dimensional space and the radial \(H^1\) space, with compact resolvent. Indeed endpoint evaluations are infinitesimally form bounded with respect to the interval gradient by the one-dimensional trace inequality, and the interval \(H^1\) embedding into \(L^2\) is compact. Add \(k_*^2\) times the Hilbert squared norm to obtain the unshifted eigenvalues. The model at different radii uses identical lower-end couplings and an identical radial expression; Dirichlet tests on a smaller radius extend by zero to larger radii.

For all-Dirichlet outer condition \(f(R)=0\), combine the lower-end terms into
\[
  \delta_\ell|z|^2-2g_\ell z\cdot f(s)+m_\ell|f(s)|^2
                  =m_\ell\left|f(s)-\frac{g_\ell}{m_\ell}z\right|^2.
\]
The remainder on \((z,\zeta,f)\) consists of this square, \(\delta_\ell|\zeta|^2\), and the last integral in (2). All three can vanish only on the zero vector: a zero integral implies \(f\) is a constant vector times \(F_\ell\), and the Dirichlet condition makes that vector zero. Compact resolvent then gives one strictly negative eigenvalue from \(t\), with all remaining eigenvalues of the shifted form strictly positive. This conclusion holds for *every* \(R\in(s,R_+]\) for the same \(\ell\).

For any fixed \(R\in(s,R_+]\) and any fixed physical \(\beta\ge0\), take \(\zeta=0\) and \(f=(g_\ell/m_\ell)z F_\ell\). Both the square and the last integral of (2) are zero. The outer boundary contribution is strictly negative for \(z\ne0\) and all sufficiently large \(\ell\), because \(B+F_\ell'(R)/F_\ell(R)<0\). Together with the independent \(t\) coordinate this gives a three-dimensional negative space. In particular the third eigenvalue of the unshifted form is strictly below \(k_*^2\) for this Robin condition and strictly above it for the Dirichlet condition. From the uniform logarithmic-derivative estimate the same conclusion is simultaneous on any fixed bounded box of Robin coefficients and all such \(R\). The use of high \(\ell\) accounts for the quantifier over all fixed \(\beta\).

At each fixed \(R,\beta\), positions two through four converge to \(k_*^2\), as do the corresponding Dirichlet positions. In the shifted form their upper bounds are \(\delta_\ell\) by testing the pocket coordinates with \(f=0\). For their lower bounds, the exterior integral and terminal Robin term dominate a fixed positive multiple of \(\|f\|_{H^1}^2\) for large \(\ell\). Absorb any fixed negative boundary coefficient by the one-dimensional trace inequality and then use the centrifugal term. The lower-end trace inequality and Cauchy–Schwarz absorb \(-2g_\ell z\cdot f(s)\) at a cost at most a constant times \(g_\ell^2|z|^2\). Thus on \(t=0\) the shifted form is bounded below by \(-O(g_\ell^2)\) times the squared Hilbert norm, which gives the lower bounds by min–max. On the codimension-four subspace \(t=z=\zeta=0\), the same trace bound leaves a centrifugal term tending to \(+\infty\), so positions five and higher leave every bounded interval in this two-channel model.

This model uses actual spherical exterior propagation and variational boundary forms. Its two lower-end couplings are prescribed coefficients; no realization by smooth sound-soft obstacles or matching far fields is asserted. To close (1) by comparing signs across radii, one must control the angular distribution of the leakage from actual almost closed walls. The physical near-match result supplies divergence in arbitrarily high angular degrees, so a comparison proved only for each fixed angular truncation does not furnish that control.

## A necessary high-angular trace of the actual low Robin modes

Fix two separating radii \(s<R_1<R_2<|c-p|\) as in (1). For large \(j\), the annulus between them is free of comparison material. For \(f\in H^{1/2}(\partial B_{R_1}(p))\), denote its degree-\(\ell\) component by \(f_\ell\), using area measure on the sphere. There is a linear lift \(L f\) on the annulus with inner trace \(f\), outer trace zero, and
\[
  \int_{\text{annulus}}\bigl(|\nabla Lf|^2-k_j^2|Lf|^2\bigr)
       \le M\sum_{\ell\ge0}(1+\ell)\|f_\ell\|_2^2 ,
\]
where \(M\) depends only on the two radii. In each degree, extend the angular harmonic by a radial factor that decreases linearly from \(1\) to \(0\) over width \(\min(R_2-R_1,R_1/(\ell+1))\) and is zero thereafter. The gradient energy is bounded by a geometry-dependent constant times the inverse width plus \(\ell(\ell+1)\) times the width. Orthogonality of the angular harmonics permits summation. Dropping the nonpositive mass term proves the displayed bound.

Let \(V_j^\beta\) be the span of three real first eigenfunctions of the comparison form on \(G_j(R_1)\) with boundary coefficient \(\beta\). Under (1) its shifted form is strictly negative on \(V_j^\beta\). If all its outer traces satisfied \(M\sum_{\ell\ge0}(1+\ell)\|f_\ell\|_2^2\le\beta\|f\|_2^2\), gluing the lifts would give a three-dimensional strictly negative Dirichlet test space on \(G_j(R_2)\), contradicting the right inequality in (1) at \(R_2\). Gluing preserves dimension because the original tests are unchanged on \(G_j(R_1)\). Hence for every fixed \(\beta\ge0\) and all sufficiently large \(j\), some nonzero trace of a vector in \(V_j^\beta\) has
\[
          \frac{\sum_{\ell\ge0}(1+\ell)\|f_\ell\|_2^2}
               {\|f\|_2^2}>\beta/M .
\]
This necessary condition is on actual low Robin eigenfunctions on the enclosing truncated domains. A relative angular bound for their traces uniform in \(j\) and all fixed \(\beta\) would exclude near-matches. An absolute bound that allows all traces to shrink leaves the ratio uncontrolled.

Native Danus accepted the physical two-radius trace criterion and the separate model with simultaneous strict detuning signs. [Signed fact a6229e7e2bd774ba](../experiments/danus/signed-runs/pocket-nested-detuning-window/a6229e7e2bd774ba.md) · [Verification report](../experiments/danus/signed-runs/pocket-nested-detuning-window/verification.json)
