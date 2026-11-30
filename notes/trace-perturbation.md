# Quantitative normal-trace tests under shell perturbations

A reference test that exactly annihilates the reference shell traces can
continue to detect a mismatch on perturbed shells. The estimate is on the
actual trace space at the prescribed eigenvalue. The perturbation can break
separation of variables.

## Identify the two domains

Let \(\Omega_0=D_{{\rm out},0}\setminus\overline D_{{\rm in},0}\) be a smooth strict
shell and let \(\Gamma_0=\partial D_{{\rm out},0}\). Use a smooth ambient
diffeomorphism \(\Psi\), close to the identity in \(C^2\) on a neighborhood of
the closed shell, that maps the two obstacles to the perturbed obstacles.
Its restriction maps \(\Omega_0\) onto \(\Omega_\epsilon\) and \(\Gamma_0\)
onto \(\Gamma_\epsilon\). We use unweighted bulk composition
\(v=v_\epsilon\circ\Psi\). This identifies both Dirichlet operator domains
with
\[
D=H^2(\Omega_0)\cap H^1_0(\Omega_0)
\subset H=L^2(\Omega_0).
\]
Let \(A_0=-\Delta_{\Omega_0}^{\rm Dir}\) and let \(A_\epsilon:D\to H\)
be the perturbed operator after composition. The common norm for the
operator and normal-trace errors is \(G(v)=\|v\|_H+\|A_0v\|_H\).
The boundary \(H^2\) estimate bounds \(\|v\|_{H^2}\) by a constant times
\(G(v)\). The spectral argument below uses self-adjointness of the reference
Dirichlet Laplacian. The perturbed operator is self-adjoint in the pullback of the
physical \(L^2\) measure while we estimate it in the reference \(H\) norm.
[Boundary \(H^2\) regularity](https://www.math.ubc.ca/~gustaf/M516/L11.pdf)

Writing \(K=(D\Psi)^{-1}\), the pulled-back perturbed operator has second
order coefficient \(-KK^{\mathsf T}\), and its first order coefficients
are \(-(\Delta_y(\Psi^{-1})_i)\circ\Psi\). These converge to the coefficients
of \(-\Delta\) as \(\Psi\) converges to the identity in \(C^2\). Use
\(Y=L^2(\Gamma_0)\) and pull back boundary quantities by the unitary map
\(f\mapsto J_\Gamma^{1/2}(f\circ\Psi)\), where \(J_\Gamma\) is the surface
Jacobian. If \(\nu_\epsilon\) is the outward normal to the outer obstacle,
the actual outer shell Neumann operator in these coordinates is
\[
 B_\epsilon v
 =J_\Gamma^{1/2}\,
  (\nu_\epsilon\circ\Psi)\cdot K^{\mathsf T}\nabla v\big|_{\Gamma_0}.
\]
The formula uses the same orientation for the shell and the outer
obstacle. The trace of \(\nabla v\) is controlled by \(\|v\|_{H^2}\).
These coefficient formulas and the reference elliptic and trace constants
give graph-norm operator bounds. To obtain a numeric certificate for a
prescribed diffeomorphism, the constants and its coefficient bounds must
be supplied. The Lean result below takes these estimates as input.

## A bound on the perturbed trace projection

Fix \(\lambda=k^2\), set \(E_i=\ker(A_i-\lambda)\), and let
\(T_i=B_i E_i\) for \(i=0,\epsilon\). The reference eigenspace may be
zero. Let \(P_0\) be the bulk orthogonal projection onto \(E_0\) and
\(\delta=\operatorname{dist}(\lambda,
\sigma(A_0)\setminus\{\lambda\})>0\). The reference spectral expansion gives
\[
 \delta\|v-P_0v\|_H\le\|(A_0-\lambda)v\|_H\qquad(v\in D).
\]
The range of \(P_0\) lies in \(D\). Let \(M_0\) be an upper bound on
\(B_0:D_G\to Y\), and let \(\sigma>0\) be a lower singular bound
\(\sigma\|p\|_H\le\|B_0p\|_Y\) for \(p\in E_0\). It exists on a
nonzero finite-dimensional reference eigenspace because zero normal
trace, together with the zero Dirichlet trace on \(\Gamma_0\), forces
the eigensolution to vanish by Cauchy uniqueness. This applies to a
connected shell and to shells for which every component meets \(\Gamma_0\). If \(E_0=\{0\}\) the
bound holds for any \(\sigma>0\).

If \(D_{{\rm in},0}\) is star-shaped about \(x_0\) and
\(R_0\) bounds \(|x-x_0|\) on \(\Gamma_0\), one can take
\(\sigma=\sqrt{2\lambda/R_0}\). For a Dirichlet eigenfunction \(p\),
write \(X=(x-x_0)\cdot\nabla\). The commutator
\([\Delta,X]=2\Delta\) gives \((\Delta+\lambda)Xp=-2\lambda p\).
Green's identity with \(\overline p\) then gives
\[
 \int_{\partial\Omega_0} ((x-x_0)\cdot\nu_{\Omega_0})
       |\partial_{\nu_{\Omega_0}}p|^2\,dS=2\lambda\|p\|_H^2.
\]
On the inner boundary the shell normal points into the star-shaped
obstacle, so that boundary's contribution is nonpositive. On the
outer boundary the weight is at most \(R_0\). The claimed lower
bound follows for the outer trace alone.
[Rellich commutator identity](https://arxiv.org/abs/math/0202140)

Suppose
\[
   \|(A_\epsilon-A_0)v\|_H\le\eta\,G(v),\qquad
   \|(B_\epsilon-B_0)v\|_Y\le\zeta\,G(v)
\]
for every \(v\in D\), with \(0\le\eta<1\) and \(\zeta\ge0\). Put
\[
\begin{aligned}
 C&=\frac{1+\lambda}{1-\eta},&
 \alpha&=\frac{\eta C}{\delta},&
 \gamma&=\eta C+(1+\lambda)\alpha,\\
 \beta&=\zeta C+M_0\gamma,&
 \mu&=\sigma(1-\alpha)-\beta.
\end{aligned}
\]
An exact perturbed eigenstate \(v\) satisfies \(G(v)\le C\|v\|_H\)
because \(A_0v=A_\epsilon v+(A_0-A_\epsilon)v\).
Let \(p=P_0v\) and \(r=v-p\). The gap gives
\(\|r\|_H\le\alpha\|v\|_H\).
Since \((A_0-\lambda)r=(A_0-\lambda)v\),
\[
 G(r)\le\eta C\|v\|_H+(1+\lambda)\|r\|_H\le\gamma\|v\|_H,
 \qquad \|p\|_H\ge(1-\alpha)\|v\|_H.
\]
The triangle inequality applied to
\(B_\epsilon v-B_0p=(B_\epsilon-B_0)v+B_0r\) yields
\[
 \|B_\epsilon v-B_0p\|_Y\le\beta\|v\|_H,\qquad
 \|B_\epsilon v\|_Y\ge\mu\|v\|_H.
\]
If \(\mu>0\) and \(\phi\perp T_0\), this proves
\[
 |\langle t,\phi\rangle_Y|
 \le \frac{\beta}{\mu}\|t\|_Y\|\phi\|_Y \quad(t\in T_\epsilon),
 \qquad
 \|P_{T_\epsilon}\phi\|_Y\le\frac{\beta}{\mu}\|\phi\|_Y.
\]
For the second inequality take \(t=P_{T_\epsilon}\phi\). The trace space
is closed because it is the finite-dimensional image of the exact
Dirichlet eigenspace. The Lean theorem assumes an orthogonal projection
onto this image and uses \(\|\lambda\|\) for a general scalar eigenvalue.
[Lean perturbation estimates](../InverseScattering/TracePerturbation.lean)

Let \(g_\epsilon\) be the physical outer total-field Neumann trace,
pulled back by the same boundary unitary map. With \(\mu>0\), a
reference-orthogonal \(\phi\) certifies mismatch if
\[
 |\langle g_\epsilon,\phi\rangle|
   > \|g_\epsilon\|\frac{\beta}{\mu}\|\phi\|.
\]
If \(g_0\) is a known reference trace, \(e_g\ge\|g_\epsilon-g_0\|\),
and \(m=|\langle g_0,\phi\rangle|/\|\phi\|\) for \(\phi\ne0\), the
more directly usable sufficient condition is
\[
 m>e_g+(\|g_0\|+e_g)\frac{\beta}{\mu}.
\]
The latter follows by applying Cauchy–Schwarz to \(g_\epsilon-g_0\).
A certified \(e_g\) requires a forward estimate or forward calculation
for the two outer scatterers. The constants above have not been
evaluated for a prescribed nonseparable shell.
[Lean trace witness](../InverseScattering/TraceWitness.lean)

## Point-source and other-incidence tests

Let \(G_{\rm in}(\cdot,y)\) be the outgoing Dirichlet Green function
of the inner obstacle, with \((\Delta+k^2)G=-\delta_y\). For a pole
\(y\in\Omega\), set \(\phi_y=G_{\rm in}(\cdot,y)|_\Gamma\).
Green's identity and mixed reciprocity give
\[
 \int_\Gamma \phi_y\,\partial_\nu v\,dS=v(y)\quad(v\in E_\Omega(k^2)),
 \qquad
 \int_\Gamma \phi_y\,g_d\,dS=u_{\rm in}(y,d).
\]
For the second identity the outgoing outer field with trace \(\phi_y\)
is \(G_{\rm in}(\cdot,y)\) restricted to the outer exterior. Thus a
finite combination of interior poles annihilates the shell traces exactly
when the combination of point evaluations annihilates the shell modes.
If the far fields match, \(u_{\rm in}|_\Omega\) is one of these modes
and that same combination also gives zero signal.

For a pole in the common exterior the boundary trace is shell-solvable.
Its outgoing continuation for the outer obstacle is
\(G_{\rm in}(\cdot,y)-G_{\rm out}(\cdot,y)\) because their source
singularities cancel. The pairing is
\(u_{\rm in}(y,d)-u_{\rm out}(y,d)\), which already vanishes under the
far-field equality in direction \(d\). Likewise the trace on \(\Gamma\)
of an inner total field from incidence \(d'\) is shell-solvable,
and its pairing equals the far-field difference at \((-d,d')\)
times \(4\pi\). Far-field reciprocity transposes this to \((-d',d)\).
The vanishing is already part of the data equality at \(d\).
This is the obstruction to using those sources by density alone.
[Green representation and reciprocity](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

## Frequency derivative at a hypothetical match

Keep both smooth obstacles and the incident direction \(d\) fixed, and
use \(\lambda=k^2>0\) as the frequency parameter. Denote by
\(w_\lambda=u_{\rm in}(\lambda,d)-u_{\rm out}(\lambda,d)\) the difference
on the common exterior. The incident waves cancel, so \(w_\lambda\)
is outgoing at its own wavenumber \(k=\sqrt\lambda\). Its far field is
\(F(\lambda)=u_{\rm in}^\infty(\lambda,\cdot,d)
-u_{\rm out}^\infty(\lambda,\cdot,d)\).
Write a dot for \(\partial_\lambda\) at a hypothetical match
\(\lambda_0=k_0^2\) where \(F(\lambda_0)=0\).

To check the radiation condition after differentiation, let \(S_k,D_k\)
be the single and double layers on the fixed surface \(\Gamma\), and fix
a real coupling \(\eta\ne0\). Near \(k_0>0\) write
\[
 w_\lambda=(D_k-i\eta S_k)\mu_\lambda,\qquad
 \mu_\lambda=
 \big(\tfrac12I+K_k-i\eta V_k\big)^{-1}
       (w_\lambda|_\Gamma).
\]
The combined-field boundary operator is invertible for real \(k>0\).
The boundary operators are differentiable in \(k\) on the fixed smooth
surface, as is their local inverse. This follows by differentiating
the Helmholtz kernels, whose leading diagonal singularities are
independent of \(k\), and by the inverse operator identity. Applying
the same construction to the incident boundary data on each obstacle
gives differentiable fields and traces. Strict nesting places
\(\Gamma\) away from the source surface of the inner total field, so
its trace there also differentiates directly.
[Combined-field integral operators](https://arxiv.org/abs/1007.3074)

Rellich gives \(w_{\lambda_0}=0\) on the common exterior, hence
\(w_{\lambda_0}|_\Gamma=0\) and \(\mu_{\lambda_0}=0\). Differentiation
therefore gives
\[
 \dot w=(D_{k_0}-i\eta S_{k_0})\dot\mu.
\]
It is an ordinary outgoing Helmholtz field at \(k_0\). Differentiating
the corresponding far-field layer formula gives
\(\dot w^\infty=F'(\lambda_0)\) for the same reason. For a general
nonmatching frequency, differentiating the layer kernel would also
differentiate \(e^{ikr}/r\), producing a term of order \(1\) with
coefficient \(iF/(2k)\). The outgoing derivative conclusion here
uses the vanishing at the match.

Let \(v=u_{\rm in}(\lambda_0,d)|_\Omega\). It is a nonzero shell
Dirichlet eigenfunction and its outer normal derivative is
\(g_o=\partial_\nu u_{\rm out}(\lambda_0,d)|_\Gamma\).
Indeed, the total fields agree on the common exterior and the
inner total field is defined across \(\Gamma\), so their outer
Dirichlet and Neumann traces agree. Nontriviality follows by
unique continuation and the incident plane wave at infinity.
In the shell \((\Delta+\lambda_0)\dot v=-v\) and
\(\dot v=0\) on the inner boundary. On \(\Gamma\),
\(\dot v=\dot w|_\Gamma\) since the outer total field has
zero boundary value at every frequency. Green's identity with
\(\overline v\), using \(v=0\) on both shell boundaries, gives
\[
 \begin{aligned}
 -\|v\|_{L^2(\Omega)}^2
   &=\int_\Omega\big(\overline v(\Delta+\lambda_0)\dot v
      -\dot v(\Delta+\lambda_0)\overline v\big)\,dx\\
   &=-\int_\Gamma \dot w\,\overline{g_o}\,dS.
 \end{aligned}
\]
In particular the boundary pairing is positive and
\(\|\dot w|_\Gamma\|_{L^2}\ge\|v\|_{L^2(\Omega)}^2/\|g_o\|_{L^2}\).
If \(\dot w|_\Gamma\) vanished, the differentiated shell equation
would give a generalized eigenfunction for the self-adjoint
Dirichlet Laplacian with \((-\Delta-\lambda_0)\dot v=v\).
Taking its inner product with \(v\) excludes this. The
[Lean symmetric-operator lemma](../InverseScattering/TracePerturbation.lean)
checks this last algebraic contradiction.

The boundary identity also yields an exact relation using only outgoing
far-field derivatives and the original outer far field. Put
\(h=F'(\lambda_0)\) and \(a_o=u_{\rm out}^{\infty}(\lambda_0,\cdot,d)\).
Apply the bilinear Green identity to \(\overline{u_{\rm out}}\) and
\(\dot w\) on the outer exterior truncated by a sphere. The term on
\(\Gamma\) is \(+\int_\Gamma \dot w\,\overline{g_o}\,dS\).
The sphere term from the incident wave \(\exp(-ik_0d\cdot x)\) is
\(-4\pi h(d)\) by outgoing Green representation. The sphere term from
the incoming conjugate scattered wave tends to
\(2ik_0\int_{S^2}h(\omega)\overline{a_o(\omega)}\,d\omega\), by the
outgoing and incoming radial asymptotics and their radial derivatives.
Thus
\[
 4\pi h(d)-2ik_0\int_{S^2}h\,\overline{a_o}\,d\omega
     =\|v\|_{L^2(\Omega)}^2,\qquad
 \|h\|_\infty\ge
   \frac{\|v\|^2_{L^2(\Omega)}}{4\pi+2k_0\|a_o\|_{L^1(S^2)}}.
\]
In particular every hypothetical zero of the full far-field difference
curve is simple. For sufficiently small \(|\lambda-\lambda_0|\),
\(\|F(\lambda)\|_\infty\ge
\frac12\|h\|_\infty|\lambda-\lambda_0|\) by differentiability.
The derivative with respect to \(k\) is \(2k_0h\).
This is a restriction on the frequency variation of a match.
It leaves the existence of an isolated match at a prescribed frequency open.

## Fixed observation directions for a prescribed pair

Keep the two strictly nested smooth obstacles and the incident direction fixed. Write $F(k,\omega)$ for the difference of their complex far fields, using $k$ itself as parameter. There are two fixed observation directions $\omega_1,\omega_2$ such that, simultaneously for every $k>0$,
\[
 F(k,\cdot)=0 \quad\Longleftrightarrow\quad
 F(k,\omega_1)=F(k,\omega_2)=0.
\]
At every full match the second observation can also have nonzero frequency derivative. This works at multiple shell eigenvalues and requires no symmetry.

Choose a positive $k_*$ with $k_*^2$ outside the shell Dirichlet spectrum. The shell necessity gives $F(k_*,\cdot)\ne0$. Choose $\omega_1$ where this pattern is nonzero. Then $f_1(k)=F(k,\omega_1)$ is a nontrivial real-analytic function of $k$ on $(0,\infty)$, by the fixed-surface combined-field representation. Its zero set $Z$ is discrete and countable. At each $k\in Z$ without a full match, the angular function $F(k,\cdot)$ is nontrivial and real analytic. At each full match use $\partial_kF(k,\cdot)$ instead. It is nontrivial by the shell mass identity above, and angular analyticity follows by differentiating the fixed-surface far-field formula, whose observation dependence comes from plane-wave kernels. In either case a nontrivial real or imaginary component suffices to show that the angular zero set is closed, nowhere dense and has surface measure zero. Choose $\omega_2$ outside their countable union. Each direction can be chosen in any prescribed open cap, and the second can be chosen different from the first. [Lean proof of the selection from countably many missed frequencies](../InverseScattering/FrequencyWitness.lean) · [Analyticity of far-field patterns, Griesmaier–Hyvönen–Seiskari](https://doi.org/10.3934/ipi.2013.7.491) · [Analytic zero sets, Mityagin](https://arxiv.org/abs/1512.07276)

If the pair's shell spectrum is used explicitly, even one fixed direction suffices *for checking the candidate eigenfrequencies*. Run the second selection on the entire positive shell spectrum, which is countable, taking angular values at nonmatches and slopes at matches. Every other frequency is already excluded by the shell equation.

The two angular observations also admit a single complex linear combination with exactly the right zeros. Write $f_2(k)=F(k,\omega_2)$ and select $z\in\mathbb C$. On $\{f_2\ne0\}$ the forbidden coefficients $-f_1/f_2$ form a countable union of compact $C^1$ curve images. Indeed, each component of this open set of frequencies is an interval that can be exhausted by compact subintervals. These images have planar measure zero. If $f_2=0$ at a nonmatch then $f_1\ne0$. At each full match omit the additional coefficient $-f_1'/f_2'$ to preserve a nonzero slope. Outside this null set the scalar $g=f_1+zf_2$ has exactly the full-pattern zeros, all simple. Its coefficient can be chosen in any open disk. The same two directions and coefficient can serve a prescribed countable catalogue of pairs and incident directions by making the countable exclusions at each selection stage.

For each compact band $I\subset(0,\infty)$ there is consequently a constant $c_I>0$ such that $|g(k)|\ge c_I\|F(k,\cdot)\|_\infty$ throughout $I$. Away from a match the ratio is positive and continuous. At a match $k_0$ differentiability in $C(S^2)$ and the scalar nonzero slope give the positive limiting ratio $|g'(k_0)|/\|\partial_k F(k_0,\cdot)\|_\infty$. Its continuous extension has positive minimum on the band. The coefficient and bound depend on the pair. The existence of an exceptional matching pair remains open.
