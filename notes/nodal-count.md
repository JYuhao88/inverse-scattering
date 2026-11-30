# Finitely many enclosing sound-soft obstacles for a fixed inner obstacle

For a single data set with no prescribed inner obstacle, the [finite-candidate argument](single-wave-finite-fiber.md) uses exposed wall patches to order distinct connected-wall solids.

Fix a bounded open obstacle $D_0\subset\mathbb R^3$ with $C^2$ boundary and connected exterior $X=\mathbb R^3\setminus\overline D_0$. Fix $k>0$ and $d\in\mathbb S^2$. Let $u=e^{ikd\cdot x}+u^{\rm sc}$ be the exterior total field for $D_0$. The proof uses the standard direct-problem regularity $u\in C(\overline X)\cap H^1(B\cap X)$ for every bounded ball $B$, with $u=0$ on $\partial D_0$. A candidate is a bounded open $C^2$ sound-soft obstacle $D$ with connected exterior, $D_0\subseteq D$, and the same far field as $D_0$ at this incident wave. Inclusion permits contact between the two boundaries. The argument applies to strict inclusion as a special case.

There are finitely many candidates. More precisely, let $R$ be chosen as below, $G=B_R\setminus\overline D_0$, and let $N_G(k^2)$ count Dirichlet eigenvalues of $-\Delta$ on $G$ at most $k^2$, with multiplicity. The number of candidates **distinct from $D_0$** is at most $2^M-1$, where the number $M$ of bounded connected components of $\{x\in X:u(x)\ne0\}$ satisfies

$$
M\;\le\;\min\!\left\{\left\lfloor\frac{N_G(k^2)}{3}\right\rfloor,
\left\lfloor\frac{3k^3|G|}{8\pi^4}\right\rfloor\right\}.
$$

These are bounds for the family enclosing one fixed physical obstacle at one fixed incident wave. Finiteness allows the possibility of further candidates.

## Fixed ball and the common zero set

Write $u^{\rm sc}(r\omega)=r^{-1}e^{ikr}(A(\omega)+\epsilon_r(\omega))$, with $A$ continuous and $\sup_{\omega}|\epsilon_r(\omega)|\to0$. Choose $R_1$ with $\overline D_0\subset B_{R_1}$, $R_1>2(\|A\|_\infty+1)$, and $\sup_{\omega}|\epsilon_r(\omega)|\le1$ for all $r\ge R_1$. Then $|u(x)|\ge 1-|u^{\rm sc}(x)|>1/2$ for $|x|\ge R_1$. Take any $R>R_1$. The set $\{|x|>R_1\}$ is connected and lies in the nonzero set of $u$, so there is a unique unbounded component and every bounded component is contained in $\overline B_{R_1}\cap X\subset G$. The radius depends only on the fixed inner field and is uniform over the candidates.

For a candidate $D$, the inclusion $D_0\subseteq D$ gives $X_D=\mathbb R^3\setminus\overline D\subseteq X$. Rellich's lemma followed by analytic continuation for Helmholtz solutions gives $u=u_D$ in the connected open set $X_D$. Every point of $\partial D$ is approached from $X_D$ because $D$ has $C^2$ boundary. Also, $\partial D\cap D_0=\varnothing$ by inclusion. Continuity of $u$ on $\overline X$ and of $u_D$ on $\overline{X_D}$ gives $u=0$ on $\partial D$. At a contact point in $\partial D\cap\partial D_0$ the zero value also follows directly from the inner Dirichlet condition. The continuation takes place entirely in the open exterior, with no trace differentiation across the contact set. The zero-free exterior implies $\partial D\subset B_{R_1}$ and hence $D\subset B_{R_1}$, since $D$ is bounded.

## Dirichlet modes on each bounded nonzero component

Let $\Omega$ be a bounded connected component of $\{u\ne0\}\cap X$ and write $u=v+iw$. At every point of $\partial\Omega\cap X$, $u=0$. Indeed, a small nonzero neighborhood of a boundary point with $u\ne0$ would belong to the same component. At points of $\partial\Omega\setminus X$ the zero value is the continuous inner Dirichlet trace. Thus $v=w=0$ on $\partial\Omega$, which may be irregular.

For $f=v$ or $w$, set $T_\eta(f)=(f-\eta)_+-(-f-\eta)_+$ on $\Omega$, where $\eta>0$. By continuity on $\overline\Omega$ and zero boundary values, $T_\eta(f)$ has compact support in $\Omega$. The Sobolev chain rule gives $\nabla T_\eta(f)=\mathbf 1_{\{|f|>\eta\}}\nabla f$ almost everywhere. Mollification inside $\Omega$ therefore gives $T_\eta(f)\in H^1_0(\Omega)$. As $\eta\downarrow0$ these functions converge to $f$ in $H^1(\Omega)$ by dominated convergence and the level-set fact $\nabla f=0$ almost everywhere on $\{f=0\}$. This cutoff in field value proves $f\in H^1_0(\Omega)$ without any geometric assumption on the nodal boundary. The weak identities

$$
\int_\Omega \nabla f\cdot\nabla\varphi = k^2\int_\Omega f\varphi
\qquad(\varphi\in H^1_0(\Omega))
$$

follow from the interior Helmholtz equation by density of $C_c^\infty(\Omega)$. Zero extension into $G$ preserves $H^1_0$ by the same density definition, even if $\overline\Omega$ touches $\partial D_0$.

The two functions $v,w$ are linearly independent on each $\Omega$. If $av+bw$ vanished there for real $a,b$, analyticity on connected $X$ would make it vanish on $X$. Along $x=td$ with $t\to+\infty$, the plane-wave phases $kt=2\pi j$ and $kt=2\pi j+\pi/2$ give limits $a$ and $b$, respectively, using $u^{\rm sc}=O(1/t)$. Thus $a=b=0$.

For any $m$ distinct bounded components take the span in $H^1_0(G)$ of these $2m$ zero-extended eigenfunctions. The two modes within each component are independent. The supports from distinct components are disjoint up to their zero extensions, including for the weak gradients almost everywhere. Thus the span has dimension $2m$, and both the weak identity within a component and orthogonality between components give Rayleigh quotient exactly $k^2$ on every nonzero element. The min–max principle implies $2m\le N_G(k^2)$. Compactness of the Dirichlet embedding on the bounded set $G$ follows by zero extension into a larger ball, so $N_G(k^2)$ is finite. Applying the bound to every finite subfamily gives $M\le\lfloor N_G(k^2)/2\rfloor$. Since $\Omega$ is connected, its first Dirichlet eigenvalue is simple. The two independent modes at $k^2$ imply $\lambda_1(\Omega)<k^2$. Add the first eigenfunction from each component after zero extension. Within each component the first mode is orthogonal to the $k^2$ modes for both the Dirichlet form and the $L^2$ product. Thus there is a $3m$-dimensional trial subspace with Rayleigh quotient at most $k^2$ and an $m$-dimensional subspace spanned by the first modes with Rayleigh quotient strictly less than $k^2$. This proves $3M\le N_G(k^2)$ and also $M\le N_G^{<}(k^2)$, where $N_G^{<}$ counts eigenvalues strictly below $k^2$. The same argument in the ball $B_R$ gives a bound involving only its Dirichlet spectrum.

## Explicit volume estimate

For each $\Omega$, linear independence gives points $x_+,x_-\in\Omega$ at which the vectors $(v,w)$ are linearly independent. Choose a real combination $f$ with $f(x_+)=1$ and $f(x_-)=-1$. Let $\Omega_+=\{f>0\}\cap\Omega$ and $\Omega_-=\{f<0\}\cap\Omega$. These are nonempty disjoint bounded open sets, and $f$ vanishes continuously on their boundaries. The same truncation argument gives the respective nonzero functions $f_+$ and $(-f)_+$ in $H^1_0(\Omega_+)$ and $H^1_0(\Omega_-)$, each with Rayleigh quotient $k^2$. Faber–Krahn on each sign set and $\lambda_1(B_s)=\pi^2/s^2$ in three dimensions give

$$
|\Omega_\pm|\ge |B_{\pi/k}|=\frac{4\pi^4}{3k^3},
\qquad |\Omega|\ge \frac{8\pi^4}{3k^3}.
$$

Summing over disjoint $\Omega$ in the fixed layer $G$ proves the volume bound above. The same argument confined to $D\setminus\overline D_0$ gives the candidate-specific obstruction $|D\setminus\overline D_0|\ge8\pi^4/(3k^3)$ whenever $D\ne D_0$ has the same far field.

## Recovering an enclosing obstacle from its components

Since $u=0$ on $\partial D$, every connected component of $\{u\ne0\}\cap X$ that meets $D$ lies entirely in $D$. The unbounded component cannot meet a bounded candidate. Analyticity and the far-zone bound make $\{u\ne0\}\cap X$ dense in $X$. Consequently, if $\mathcal S(D)$ is the subset of bounded nonzero components contained in $D$, then

$$
D=\operatorname{int}\overline{D_0\cup\bigcup_{\Omega\in\mathcal S(D)}\Omega}.
$$

Indeed, every point in $D\setminus\overline D_0$ is approximated inside $D$ by its nonzero points, and every point of $D\cap\overline D_0$ is in the closure of $D_0$. The right side equals $D$ because a $C^2$ obstacle is regular open, meaning $D=\operatorname{int}\overline D$. The empty subset recovers $D_0$, proving the count of distinct enclosing matches.

Conversely, take a subset of the bounded components and form the interior of the closure in the displayed formula. If the resulting domain has $C^2$ boundary and connected exterior, it is a candidate. A boundary point in $X$ with $u\ne0$ has a small neighborhood in one nonzero component. A selected component makes the point interior, and an unselected component makes it exterior to the closure. Both contradict it being a boundary point, so $u=0$ there. On $\partial D_0$ the inner Dirichlet condition gives the same trace. Restricting $u$ to the resulting exterior now solves the candidate's direct sound-soft problem with the original incident wave and outgoing scattered field, so direct uniqueness gives the same far field. The subset description is an exact mathematical characterization subject to geometric admissibility of the reconstructed domain.

The [Lean reconstruction](../InverseScattering/NodalCandidates.lean) verifies density from the physical field, saturation of each contained connected component, recovery of the obstacle as a regular open hull and the subset-counting bound. Its direct corollary `eq_of_enclosing_same_farField_of_unbounded_components` proves equality of two enclosing obstacles from the physical far fields when every nonzero component is unbounded, allowing contact of the boundaries. The Sobolev and min–max estimates above provide the finite component list in the paper argument.

## Axial incidence with a common mirror plane

Assume $D_0$ is nonempty and that $D_0$ and the candidates are invariant under rotations about the $z$-axis and reflection $S(x_1,x_2,z)=(x_1,x_2,-z)$. Take $d=e_z$. Set $E=(u+u\circ S)/2$ and $O=(u-u\circ S)/(2i)$, the total fields for the standing-wave incidences $\cos(kz)$ and $\sin(kz)$, respectively. For any matching candidate, the trace $u$ vanishes on its boundary by the argument above. Reflection preserves the boundary, so $u\circ S$ also vanishes there. In particular $E=O=0$ on both the inner and candidate boundaries.

Use the joint nonzero set $\mathcal U=\{x\in X:E(x)\ne0\ \text{or}\ O(x)\ne0\}$. As $u=E+iO$, it contains the zero-free region $\{|x|>R_1\}$. Every bounded component is contained in the same fixed layer $G$. On the boundary of each bounded component $\Omega$, all four real fields $\Re E,\Im E,\Re O,\Im O$ vanish. Within $X$ this follows by continuity and the definition of a connected component of $\mathcal U$. On $\partial D_0$ it follows from the inner Dirichlet data. The field-value truncation above therefore gives four elements of $H^1_0(\Omega)$ satisfying the weak Dirichlet eigenfunction equation at $k^2$.

The four fields are linearly independent over $\mathbb R$ on $X$. The real-phase argument gives independence within each standing-wave pair, and reflection on $X$ splits the even and odd pairs. Any constant-coefficient relation on a nonempty open component $\Omega$ extends to $X$ by analytic continuation and therefore has all coefficients zero. Reflection may exchange two different components. The eigenfunctions in a component are counted in the full real Dirichlet eigenspace on $\Omega$, with no parity condition on the restricted functions. [Standing-wave independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

Consequently each bounded joint component has at least four independent modes at $k^2$ and a ground state strictly below $k^2$, by simplicity of the ground state on a connected domain. Zero-extending these modes into $G$ for any finite family of disjoint components gives a trial space of dimension five times the size of the family with Rayleigh quotient at most $k^2$. If $M_{\rm joint}$ is the number of bounded joint components, min–max yields
$$
M_{\rm joint}\le \left\lfloor\frac{N_G(k^2)}{5}\right\rfloor.
$$
Every matching candidate is recovered by the same interior-of-closure formula using its contained joint components. The boundary zeros keep each component entirely inside or outside the candidate, and density follows from the nonzero set of $u$ being dense. Thus there are at most $2^{M_{\rm joint}}-1$ distinct enclosing candidates in this symmetry class.

## Counting the bounded components in each parity sector

Take the cutoff ball centered at the intersection of the axis and mirror plane. Write $N_+(k^2),N_-(k^2)$ for the numbers of **axisymmetric** even and odd Dirichlet eigenvalues strictly below $k^2$ on $G=B_R\setminus\overline D_0$. Let $b_0$ count bounded joint components meeting the mirror, and $b_1$ count reflected pairs of bounded components disjoint from it. Rotations preserve each component by connectedness of the orbit. A component meeting the mirror is fixed by reflection. Conversely, a fixed component contains a path from each point to its image and hence meets the plane. Then
\[
    5b_0+5b_1\le N_+(k^2),\qquad
    3b_0+5b_1\le N_-(k^2).
\]

For a component meeting the plane, the [strict parity ordering and ground-state argument](parity-spectral-count.md#strict-comparison-and-index-count) supply five even and three odd trial vectors with Rayleigh quotient at most $k^2$ on each span. The proof uses open connectedness, value truncation and the interior equatorial disk and applies to these nodal components. For a pair of components exchanged by reflection, start on one member with the four restricted physical modes and its simple positive ground state. They are all axisymmetric. Extend each of the five vectors to the other member by reflection, using either sign for the desired parity. Zero extensions are in $H^1_0(G)$, and the disjoint supports preserve the energy inequality for each entire trial space. The outer collar in $G$ lies beyond all these bounded components. The region $G$ is connected for $R$ sufficiently large: any exterior path between its points can be projected radially into a slightly smaller closed ball that contains its endpoints and $\overline D_0$ in its interior. If a given trial dimension met an ambient eigenvalue exactly at $k^2$, an extremizing trial vector orthogonal to the preceding eigenvectors would be a Helmholtz eigenfunction on $G$ vanishing in the collar. Unique continuation yields the strict counts above.

A mirror-symmetric candidate includes or excludes each reflected pair as a unit. Consequently there are at most $2^{b_0+b_1}-1$ distinct matching strict or weak mirror-symmetric enclosures of the reference, where
\[
 b_0+b_1\le\min\!\left(\left\lfloor N_+(k^2)/5\right\rfloor,
                              \left\lfloor N_-(k^2)/3\right\rfloor\right).
\]
In particular the two sector counts on the fixed reference layer can exclude every enclosing candidate at once.

## Relation to earlier results

- Stefanov and Uhlmann prove local uniqueness at fixed energy and fixed angle. Their Theorem 1 uses an enclosing layer of volume below $\omega_n k^{-n}$, and Proposition 1 formulates the pairwise obstruction in terms of the complement of the common unbounded exterior. The proof uses Rellich, a Dirichlet eigenfunction on a bounded cut-out domain, and a compactly supported approximation for a possibly irregular boundary. The count above uses these same ingredients with the nonzero components of a single fixed inner field and a uniform far-zone cutoff. Their stated results give local uniqueness and a pairwise volume obstruction. [Stefanov and Uhlmann, Theorem 1 and Proposition 1, author PDF pp. 2–3](https://www.math.purdue.edu/~stefanop/publications/obst.pdf#page=2)
- Gintides uses linear independence of a plane-wave total field and its complex conjugate, together with simplicity of the first Dirichlet eigenvalue, in a local uniqueness result for two-dimensional acoustics. This is the same two-mode spectral input used in the count above. [Gintides, *Local uniqueness for the inverse scattering problem in acoustics via the Faber–Krahn inequality*, pp. 1195–1205](https://doi.org/10.1088/0266-5611/21/4/001) [Ikehata, §1.1, PDF p. 3](https://arxiv.org/pdf/1912.05139#page=3)
- Ramm uses the exterior inner solution's zero set on the outer boundary in the strictly nested convex case. The remark on the same page gives an infinite sequence of nodal spheres for a spherical incident field that decays at infinity. The unit-modulus incident plane wave in the present count gives uniform nonvanishing far away. [Ramm, *Uniqueness of the solution to inverse obstacle scattering problem*, Case 2.2 and Remark, p. 159](https://www.math.ksu.edu/~ramm/papers/487j.pdf#page=3)
- The volume bound is the two-sign-set proof of the classical Krahn–Szegő estimate, here applied using the two real modes from the complex nonzero component. [Brasco and Pratelli, *Sharp Stability of Some Spectral Inequalities*, eq. (1.1) and Lemma 3.1](https://cvgmt.sns.it/media/doc/paper/1034/brascopratelli_SI_revised.pdf#page=7)

A search of the fixed-angle obstacle-scattering literature did not locate the exact fixed-inner finite-candidate statement. The sources above account for its spectral and nodal ingredients and leave the publication history of the precise formulation unsettled.
