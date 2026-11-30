# A transversal double resonance in both reflection sectors of an annulus

Let \(A_t=\{(r,\theta):t<r<1\}\) for \(0<t<1\), and let \(\lambda_{m,j}(t)\) be its \(j\)-th radial Dirichlet eigenvalue at angular order \(m\ge0\). At one \(t_*\in(1/2,3/4)\),
\[
                 \lambda_{1,2}(t_*)=\lambda_{12,1}(t_*).
\]
The crossing is transversal and no other radial eigenvalues are present at that value. The angular cosine and sine for each order give exactly two eigenfunctions in each reflection sector for \(\theta\mapsto-\theta\). Five smooth reflection-preserving shape controls give a nonsingular derivative for maintaining this common double eigenvalue after small perturbations.

## Existence, transversality, and isolation

The substitution \(v=\sqrt r\,u\) in the radial equation gives the regular interval operator
\[
    -v''+\frac{c_m}{r^2}v,\qquad c_m=m^2-\tfrac14,\qquad v(t)=v(1)=0.
\]
For \(m\ge1\), min–max bounds \(\lambda_{m,j}\) between \((j\pi/(1-t))^2+c_m\) and \((j\pi/(1-t))^2+c_m/t^2\). At \(t=1/2\), this gives
\[
      \lambda_{1,2}\le16\pi^2+3<4\pi^2+575/4\le\lambda_{12,1}.
\]
At \(t=3/4\), it gives
\[
      \lambda_{1,2}\ge64\pi^2+3/4>16\pi^2+2300/9\ge\lambda_{12,1}.
\]
For transversality, put \(s=t/(1-t)\) and \(x=(r-t)/(1-t)\). The simple eigenvalues \(\nu_{m,j}=(1-t)^2\lambda_{m,j}\) are those of \(-\partial_x^2+c_m/(s+x)^2\) on the fixed unit interval. They depend analytically on \(s>0\). Differentiating the fixed-domain eigenvalue equation and pairing with a real unit eigenfunction \(v_{m,j}\) yields
\[
 \partial_s(\nu_{1,2}-\nu_{12,1})
 =2c_{12}\int_0^1\frac{|v_{12,1}|^2}{(s+x)^3}\,dx-
   2c_1\int_0^1\frac{|v_{1,2}|^2}{(s+x)^3}\,dx
 \ge 2\left(\frac{c_{12}}{(s+1)^3}-\frac{c_1}{s^3}\right)>0 .
\]
The last sign holds for \(t\ge1/2\) because \(c_{12}t^3>c_1\). Thus this crossing is unique in the displayed bracket. The original energy difference has positive \(t\) derivative at the crossing, because its positive rescaling vanishes there.

The potential is strictly increasing with \(m\) at every \(r\). This puts all first radial levels from \(m=2\) through \(11\) below the crossing and those from \(m\ge13\) above it. The \(m=1\) first level is below it and all \(m\ge2\) second levels are above it. The \(m=0\) first two levels are below it. To handle \(m=0\) higher levels, use its third radial eigenfunction \(u\) in the original weighted equation \(u''+r^{-1}u'+\lambda_{0,3}u=0\). It has three nodal intervals, each containing an interior zero of \(u'\) by Rolle's theorem. There is exactly one in each: \((ru')'=-\lambda_{0,3}ru\) has constant strict sign there. Writing these three distinct interior zeros as \(r_1<r_2<r_3\), the independent left-Dirichlet order-one solution must have a zero in both \((r_1,r_2)\) and \((r_2,r_3)\), strictly before the right endpoint. Differentiating shows that \(u'\) solves the \(m=1\) equation at the same energy. The left-Dirichlet solution of the \(m=1\) equation there is independent of \(u'\), since \(u'(t)\ne0\). By Sturm separation it has at least two interior zeros strictly before \(r=1\). At its second zero it is the second Dirichlet eigenfunction on the truncated interval, whose second eigenvalue strictly exceeds that on the original interval by zero-extension min–max and unique continuation. Thus \(\lambda_{0,3}>\lambda_{1,2}\) at every \(t\). The exclusion of all other levels follows. There are thirteen even and eleven odd levels strictly below the specified \(m=12\) crossing.

## Five independent shape controls

More generally use a transversal isolated crossing between \(m=1,j=2\) and \(m=M,j=1\), where \(M\ge4\). Let \(s_1,s_M\) be the outer radial derivatives for radial eigenfunctions normalized in \(L^2((t,1),r\,dr)\). Both are nonzero by ODE uniqueness. The angular cosine and sine factors are normalized by \(1/\sqrt\pi\). Change the inner radius \(t\) and move the outer circle with normal velocity
\[
   h=a_2\cos(2\theta)+a_{2M}\cos(2M\theta)
      +a_{M-1}\cos((M-1)\theta)+a_{M+1}\cos((M+1)\theta).
\]
For the compressed two-by-two spectral matrix in each sector, the first variation from the outer motion has entries \(-\int h\,\partial_\nu u_i\,\partial_\nu u_j\). The cosine-sector diagonal is
\(-\tfrac12(s_1^2a_2,s_M^2 a_{2M})\); the sine-sector diagonal is its negative. The off-diagonal entries are respectively
\(-\tfrac12s_1s_M(a_{M-1}+a_{M+1})\) and
\(-\tfrac12s_1s_M(a_{M-1}-a_{M+1})\).
These follow from the product identities for sine and cosine and ordinary angular orthogonality. Variation of \(t\) adds the same pair \((\lambda'_{1,2},\lambda'_{M,1})\,dt\) to both diagonals, with no off-diagonal term. [Hadamard formula for multiple eigenvalues](https://arxiv.org/abs/2410.19960)

There are five equations for the blocks to be scalar with the same scalar: two off-diagonals, two diagonal differences, and the difference of the block traces. The two off-diagonals give independent equations in \(a_{M-1},a_{M+1}\). The sum of the diagonal differences detects \(dt\) by transversality. The difference of the diagonal differences and the difference of the traces give independent equations in \(a_2,a_{2M}\). For \(M=12\) the selected harmonics are \(2,24,11,13\). The two even diagonal harmonics by themselves give only one direction for the pair of traceless diagonal differences; their second direction controls the difference of the two centers.

For small analytic perturbations one can pull the operators back by a smooth radial interpolation between the moving walls, using the Jacobian to keep a fixed \(L^2\) space. The coercive shifted form inverses and the separated finite-rank Riesz projections depend analytically on the parameters. Projecting the original bases and orthonormalizing gives analytic real frames in both two-dimensional clusters. At the scalar base point the derivatives of frame factors cancel by orthonormality, so the compressed matrix derivative is the preceding Hadamard matrix. The analytic implicit function theorem therefore tunes the five parameters so that both sector matrices remain scalar with equal scalar. Spectral isolation persists for small parameters by resolvent continuity.

In particular this tuning applies to the axisymmetric meridian operator of a torus with large major radius \(R\). Use \(x=\rho-R\) in the planar meridian region and conjugate the radial weight \(R+x\) by multiplication by its square root. The resulting planar Dirichlet operator is \(-\Delta-(4(R+x)^2)^{-1}\). The extra potential is analytic in \(1/R\) near zero on the whole meridian region and preserves reflection in \(z=0\). Hence the tuned smooth tori have an actual isolated eigenvalue of multiplicity exactly two in each **axisymmetric** parity sector for all sufficiently large \(R\). This is a statement about the Dirichlet shell spectrum. The physical scattering trace still requires a separate comparison.

## An isolated crossing also at \(M=4\)

The smaller angular orders \(1\) and \(4\) cross as well. As \(t\downarrow0\) the positive-order radial eigenvalues tend to the corresponding disk levels \(j_{m,j}^2\). For the upper bound, cut off the finitely many tested disk radial modes near \(t\); their \(u=O(r^m)\) behavior makes the weighted energy error tend to zero. The lower bound follows by zero extension and min–max. The strict ordering \(j_{1,2}<37/5<j_{4,1}\) can be checked without approximate zero tables. With
\[
  S_{m,N}(x)=\sum_{j=0}^{N}
       \frac{(-1)^j m!(x^2/4)^j}{j!(m+j)!},
\]
direct rational arithmetic gives \(S_{1,12}(4)<-1/100\),
\(S_{1,11}(37/5)>1/100\), and \(S_{4,11}(37/5)>1/200\).
The alternating tails have decreasing terms at these truncations. Hence \(J_1(4)<0<J_1(37/5)\) and \(J_4(37/5)>0\). The \(m=4\) disk second level is at least \(4\pi^2+63/4>(37/5)^2\) by the transformed interval form and min–max. Positivity near zero and simple positive zeros therefore give \(j_{4,1}>37/5\), while the two signs of \(J_1\) give \(j_{1,2}<37/5\). [DLMF Bessel power series and zeros](https://dlmf.nist.gov/10.2.E2) · [Positive zeros](https://dlmf.nist.gov/10.21)

As \(t\uparrow1\), the interval bounds reverse the energy ordering, so analyticity gives at least one isolated sign-changing crossing. The isolation from every other mode follows by the preceding Sturm argument and angular-potential comparison, now with \(M=4\). The crossing has five even and three odd levels strictly below it. Harmonics \(2,8,3,5\) give the same four outer controls, but the strict \(t\)-derivative bound proved above for \(M=12\) is not asserted for \(M=4\).
