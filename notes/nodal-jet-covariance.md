# Full derivative covariance on a physical nodal chamber

Let two smooth bounded sound-soft obstacles with connected exteriors be strictly nested. Fix a positive frequency and one plane-wave incidence. If their full complex far fields agree, the physical inner total field \(u=I+u^{\rm sc}\) vanishes on both walls of the shell. This forces a real covariance matrix of its spatial derivatives to have a prescribed nullspace on **every** real nodal chamber. The test allows arbitrary shell eigenvalue multiplicity and needs neither wall analyticity nor symmetry. The same argument applies to a matching pure sine or cosine incidence. [Physical shell matching](shell-matching.md)

## All reduced physical derivatives are independent

Write \(X=\mathbb R^3\setminus\overline{D_i}\). For \(N\ge0\) set
\[
 \mathcal I_N=\{\alpha\in\mathbb N^3:|\alpha|\le N,\ \alpha_3\le1\},\qquad
 J_N=(\operatorname{Re}\partial^\alpha u,\operatorname{Im}\partial^\alpha u)_{\alpha\in\mathcal I_N}.
\]
There are \((N+1)^2\) derivative indices. The real components of \(J_N\) are linearly independent on every nonempty open subset of \(X\). The distinguished third coordinate just chooses a basis modulo the Helmholtz equation.

Indeed a real relation would give \(\operatorname{Re}P(\partial)u=0\) for a complex polynomial \(P\) with degree at most one in its third variable. The differentiated field solves Helmholtz, so unique continuation extends the relation to \(X\). For each fixed differential order the differentiated scattered field is outgoing with the uniform expansion
\[
 P(\partial)u^{\rm sc}(r\omega)
 =\frac{e^{ikr}}r\bigl(P(ik\omega)A(\omega)+O(r^{-1})\bigr).
\]
This follows by differentiating the compact-wall Green representation. Each differentiated outgoing kernel gains \(ik\omega_j\) at leading order, uniformly for its source in a compact set. [Colton, Green representation and Rellich uniqueness](https://library2.msri.org/books/Book47/files/colton.pdf)

For the specified incident wave, \(\operatorname{Re}P(\partial)I\) is a real linear combination of the axial sine and cosine in direction \(d\). Since it tends to zero at infinity by the relation and the scattered expansion, evaluating at two fixed phases along \(rd\) makes both coefficients zero. Thus \(\operatorname{Re}P(\partial)u^{\rm sc}=0\). Its outgoing leading coefficient must vanish, by taking two radial phase sequences at each \(\omega\).

The physical amplitude \(A\) is nonzero. Otherwise Rellich would leave the incident wave alone on the wall. For a traveling wave its modulus is one there. For sine or cosine, choose a nonnodal height meeting the open obstacle and follow a horizontal ray from an interior point to the wall. Thus \(P(ik\omega)=0\) on a nonempty angular open set and, by real analyticity of this polynomial restriction, throughout \(S^2\). To identify the kernel, divide an arbitrary \(P\) by the monic polynomial \(X_3^2+X_1^2+X_2^2+k^2\) in \(X_3\). The remainder is \(B(X_1,X_2)+X_3 C(X_1,X_2)\). On the scaled real sphere, each point over the open disk in the first two variables has two opposite nonzero third coordinates. Evaluating on both sheets gives zero values of \(B,C\) on that disk. They are identically zero as complex polynomials. The only relations in the unrestricted collection are therefore multiples of the Helmholtz polynomial. For the reduced collection \(P=0\), as desired.

## A chamber matrix computed by volume integration

Let \(a\in\mathbb R^2\setminus\{0\}\) and let \(C\) be any connected chamber of a strict sign of \(a_1\operatorname{Re}u+a_2\operatorname{Im}u\) in the shell. Choose the sign so that the resulting function \(v>0\) on \(C\). Let \(b\in\mathbb R^{2(N+1)^2}\) be its coefficient vector in \(J_N\). In particular \(b\) has only the two order-zero entries possibly nonzero. The [positive chamber measure construction](nodal-chamber-balance.md#positive-measure-on-one-chamber) gives
\[
 \mu_C=(\Delta+k^2)(v\mathbf 1_C),\qquad
 \operatorname{supp}\mu_C=\partial C,\qquad
 M_C:=\mu_C(\partial C)=k^2\int_C v\,dx>0 .
\]
Here \(v\mathbf 1_C\) is extended by zero in the ambient space. The mass formula follows by testing against a cutoff equal to one near the chamber closure. The positivity and full support do not require a smooth chamber boundary. They follow by using regular positive superlevels and then the strong minimum principle for the nonnegative extended field where the boundary measure vanishes. The underlying weighted level-set identity also appears in the nodal measure argument of Sogge and Zelditch. [Sogge–Zelditch, Proposition 1](https://arxiv.org/pdf/1009.3573)

Each component of \(J_N\) is a real Helmholtz probe. Thus \(\int_{\partial C}J_N\,d\mu_C=0\). Products of components need not solve Helmholtz, but give another exact calculation. For any two real combinations \(W,Z\) of these components,
\[
 \int_{\partial C} WZ\,d\mu_C
 =\int_C v(\Delta+k^2)(WZ)\,dx
 =\int_C v\bigl(2\nabla W\cdot\nabla Z-k^2WZ\bigr)\,dx.                   \tag{1}
\]
At a physical wall the fields have one-sided smooth extensions in fixed wall charts, so the \(C^2\) test on the left can be formed by extending their product with a cutoff. Formula (1) only uses the product on the original chamber on the right.

Define the real matrix
\[
 G_{ij}=\frac{1}{k^2\int_C v\,dx}
       \int_C v\bigl(2\nabla (J_N)_i\cdot\nabla (J_N)_j
                    -k^2(J_N)_i(J_N)_j\bigr)\,dx .
\]
This is the covariance of \(J_N\) on \(\partial C\) for the probability measure \(M_C^{-1}\mu_C\). It is positive semidefinite and has exactly the nullspace \(\mathbb R b\), hence rank \(2(N+1)^2-1\). In fact if \(W\) lies in its nullspace, the boundary square integral in (1) vanishes and full support gives \(W=0\) on \(\partial C\). The positive ground-state transform then gives \(W=c v\) on \(C\). One can apply it to this possibly irregular domain by first truncating \(W\) in value away from zero to approximate it in \(H^1_0(C)\), as in the positive chamber measure argument. Independence of the reduced physical derivatives makes the coefficient vector of \(W\) precisely \(c b\). The converse follows from \(v=0\) on \(\partial C\).

In particular a negative value of
\[
 \int_C v\bigl(2|\nabla W|^2-k^2|W|^2\bigr)\,dx
\]
or an additional null vector in the computed matrix is incompatible with a matching chamber. The test uses volume data and does not require parametrizing the internal nodal boundary. Already at \(N=1\) the real ambient jet space has dimension eight and the required rank is seven, with the three Cartesian derivative directions used simultaneously. The earlier one-direction convex test only uses one of these directions at a time. [First-direction chamber test](nodal-chamber-balance.md#the-test-with-actual-cauchy-data)

## An explicit convex-hull margin

Let \(\gamma>0\) be the smallest eigenvalue of \(G\) on \(b^\perp\), and \(M=\max_{\partial C}\|J_N\|>0\). Then
\[
 \{z\in b^\perp:\|z\|\le \gamma/M\}
 \subseteq
 \operatorname{conv}\{J_N(x):x\in\partial C\}.
\]
For a unit normal \(\theta\in b^\perp\), put \(Z=\theta\cdot J_N\) and \(h=\max_{\partial C}Z\). With respect to \(M_C^{-1}\mu_C\), the mean of \(Z\) is zero and the second moment is at least \(\gamma\). From \((h-Z)(Z+M)\ge0\) its second moment is at most \(hM\). Thus every supporting value \(h\) is at least \(\gamma/M\), which gives the ball by separation. [Probability integral bound and nullspace test in Lean](../InverseScattering/ChamberCovariance.lean) In particular, every independent reduced differential probe takes both signs on the full boundary of the chamber.

The covariance conclusion holds for any such bounded chamber of the physical field. Its use in a two-wall comparison requires a chamber bounded in the candidate shell by the common-wall assumption. It gives no uniform lower bound for \(\gamma\) over shapes or derivative orders, and does not show that some candidate chamber necessarily fails the test.
