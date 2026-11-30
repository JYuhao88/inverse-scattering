# A radius test from prescribed inner-field data

Fix a smooth bounded sound-soft inner obstacle \(D_i\) with connected exterior, an incident plane wave and its wavenumber \(k>0\). Let \(W=(\operatorname{Re}u_i,\operatorname{Im}u_i)\) be the real quadrature vector of the inner physical total field. Any strictly enclosing smooth obstacle with the same far field has a shell \(\Omega\) on which both components of \(W\) solve the zero-Dirichlet Helmholtz equation. An exterior normal collar of an inner wall point where the normal derivative is nonzero belongs to every such shell. Fix a closed ball \(\overline B\) lying in this collar, small enough that \(\lambda_1(B)>k^2\). The ball may also be chosen in any connected nonzero region of \(u_i\) that meets the collar. [Physical shell matching](shell-matching.md) · [Accessible inner collar](radial-pressure-gap.md#a-uniform-margin-from-one-inner-collar)

## A test for an unknown outer wall inside a prescribed ball

Choose a trial ball \(B_R(c)\) containing \(\overline D_i\cup\overline B\) in its interior. Write
\[
 G_R=B_R(c)\setminus\overline D_i,\qquad
 Y_R=G_R\setminus\overline B,\qquad
 Q_A(f,g)=\int_A(\nabla f\cdot\nabla g-k^2fg)\,dx .
\]
Suppose \(\lambda_1(Y_R)>k^2\), with Dirichlet conditions on all parts of its boundary. For \(j=1,2\), solve the coercive bounded Helmholtz problem in \(Y_R\) with data \(W_j\) on \(\partial B\) and zero on \(\partial B_R(c)\cup\partial D_i\). Call the resulting real fields \(z_{R,j}\). Form the real symmetric matrix
\[
 \mathsf C_R
  =\bigl[\, Q_B(W_j,W_l)+Q_{Y_R}(z_{R,j},z_{R,l})\,\bigr]_{j,l=1}^2 .
\]
If there is a matched outer obstacle with \(\overline D_o\subset B_R(c)\), then
\[
                    \boxed{\mathsf C_R\prec0 .}
\]
Consequently one nonnegative eigenvalue excludes **all** such outer obstacles contained strictly in that trial ball. The computation uses a pair of bounded Dirichlet solves on a prescribed domain and the known inner field on \(B\). It permits arbitrary shell eigenvalue multiplicity. Each entry may equivalently be computed as the two boundary normal pairings on \(\partial B\), with outward normals for \(B\) and \(Y_R\), by Green's identity.

To prove the claim, fix a nonzero real row \(\alpha\) and write \(w=\alpha\cdot W\), \(z_R=\alpha\cdot z_R^{\rm vec}\). The zero extension \(\widetilde w\) of the actual shell field to \(G_R\) belongs to \(H^1_0(G_R)\). It equals \(w\) on \(B\), and \(Q_{G_R}(\widetilde w,\widetilde w)=0\). The difference \(q=\widetilde w|_{Y_R}-z_R\) has zero trace on all of \(\partial Y_R\), so it belongs to \(H^1_0(Y_R)\). The weak equation for \(z_R\) kills the cross term. Consequently
\[
 0=\alpha\mathsf C_R\alpha^{\mathsf T}+Q_{Y_R}(q,q),\qquad
 Q_{Y_R}(q,q)\ge
       \left(1-\frac{k^2}{\lambda_1(Y_R)}\right)\|\nabla q\|_2^2 .
\]
Moreover \(q\ne0\). Otherwise \(z_R\) equals the shell extension and hence vanishes in an open interior collar of \(\partial B_R(c)\), since \(\overline D_o\) is strictly inside. The domain \(Y_R\) is connected. To see this first for \(G_R\), use an exterior path to infinity up to its first crossing of a sphere strictly inside \(B_R(c)\) and enclosing \(D_i\) and the chosen points. Removing a compactly contained closed ball from \(G_R\) preserves connectedness by detouring paths on a slightly larger sphere around that ball. Unique continuation would force \(z_R=0\). Its trace on \(\partial B\) is nonzero. Indeed zero trace there would imply \(w=0\) on \(B\) by \(\lambda_1(B)>k^2\), and then on the entire inner exterior by continuation. This contradicts the nonzero sinusoidal incident part of every nontrivial real combination, since the scattered part decays. Thus \(Q_{Y_R}(q,q)>0\).

For fixed \(c\) and \(B\), the matrix is strictly decreasing in the quadratic-form sense as \(R\) increases while the complementary Dirichlet problems remain coercive. In fact \(w|_{\partial B}\) is fixed and the Dirichlet solution minimizes the shifted energy on the affine trace class. Extend the smaller-radius lift by zero to the larger comparison region to obtain a competitor. If equality held for some nonzero \(\alpha\), uniqueness of the minimizer would make the larger lift vanish on the added open annulus, and hence everywhere by continuation. Its fixed trace on \(\partial B\) excludes this. Thus any test radius with a nonnegative direction of \(\mathsf C_R\) gives a lower bound on the scale of a possible match, in addition to the geometric inclusion of the accessible ball itself. The coercivity condition is essential for this particular test. When it fails, the complement may have negative directions and the minimizing argument no longer gives the sign claimed here.

## Positive radial pressure gaps are compatible with shell eigenmodes

A spherical shell provides a check on what can follow from pressure positivity alone. On \(a<|x|<b\), choose one Dirichlet radial eigenfunction \(R(r)\) in angular degree one, at its positive eigenvalue \(k^2\). Equivalently \(rR(r)\) is a Dirichlet eigenfunction of \(-\partial_r^2+2/r^2\) on \((a,b)\). Both
\[
           R(|x|)\frac{x_1}{|x|},\qquad
           R(|x|)\frac{x_2}{|x|}
\]
are real shell eigenfunctions at that frequency, vanishing on both walls. Use their actual two-wall derivatives in the radial pressure matrix, with the shell orientation. For any nonzero combination, the outer normal derivative is nonzero on a patch of the sphere \(|x|=b\), because \(R'(b)\ne0\) by ODE uniqueness. If its angular gradient about some center \(c\) vanished in the shell, the wall gradient on that patch would be parallel both to \(x-c\) and to \(x\). This forces \(c=0\), where degree one gives nonzero angular gradient. Similarly the gradient cannot be everywhere parallel to a single fixed \(e\), by the same wall patch. The pressure identity, including its point-evaluation term, therefore gives a strictly positive matrix at every center. The same compactness argument also gives a margin of order \(1/(1+|c|)\) for this fixed shell. These are compatible shell Cauchy data, with no asserted physical plane-wave match. A contradiction for scattering must use the physical exterior constraints beyond pressure positivity and the shell equation. [Radial pressure identity](radial-pressure-gap.md)
