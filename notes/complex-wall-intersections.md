# Intersections of complexified nodal meridians

For a rotationally invariant solution of the three-dimensional Helmholtz equation, the tangent directions of two transversely intersecting nodal branches at a reachable off-axis complex point satisfy a root-of-unity condition in characteristic coordinates. This gives an all-frequency and all-direction exclusion for a strictly nested family of nonspherical rotational lemniscates even when the inner solid contains both outer foci.

## The local obstruction

Let $(z_*,\rho_*)\in\mathbb C^2$ with $\rho_*\ne0$, and suppose that a nonzero holomorphic germ $U$ there solves
\[
 U_{zz}+U_{\rho\rho}+\rho^{-1}U_\rho+k^2U=0.
\]
Use a local holomorphic square root of $\rho$ and put $v=\sqrt\rho\,U$. Then
\[
 v_{zz}+v_{\rho\rho}+\left(k^2+\frac{1}{4\rho^2}\right)v=0.
\]
In centered coordinates $s=z-z_*+i(\rho-\rho_*)$ and $t=z-z_*-i(\rho-\rho_*)$, the principal part is $4\partial_s\partial_t$. If $U(z_*,\rho_*)=0$ and $m$ is its order of vanishing, the lowest nonzero homogeneous term $v_m$ has the same order and satisfies $\partial_s\partial_t v_m=0$. This follows by comparing degrees of the differentiated term and the zeroth-order term. For $m=1$ the derivative vanishes directly. In particular
\[
 v_m(s,t)=A s^m+B t^m.
\]
The tangent of each regular holomorphic zero branch lies in $v_m^{-1}(0)$, by substituting an analytic parametrization and keeping its first nonzero power. If two such tangents are distinct, both $A$ and $B$ are nonzero and $m\ge2$. Their characteristic slopes $\lambda=dt/ds$ are finite and nonzero, satisfy $\lambda^m=-A/B$, and have ratio a nontrivial $m$-th root of unity. For wall graphs $\rho_j(z)$ the slopes to compare are
\[
 \lambda_j=\frac{1-i\rho'_j(z_*)}{1+i\rho'_j(z_*)}.
\]
If $AB\ne0$, each of the $m$ candidate directions is simple and supports exactly one zero-curve germ, by applying the holomorphic implicit function theorem to $s^{-m}v(s,s\lambda)$. Consequently distinct regular branches that are tangent must have a characteristic tangent. The slope test above applies to distinct tangent lines.

Characteristic tangency is possible already for local solutions. Write the gauged equation as $v_{st}=Qv$, with $Q$ holomorphic. Prescribe $v(s,0)=s^2$, $v(0,t)=t^4$. The equation $v=s^2+t^4+\int_0^s\int_0^t Qv$ is a contraction on bounded holomorphic functions on a sufficiently small polydisk. Give $s,t$ weights $2,1$. Each application of the integral operator increases the minimum weight by at least three. Thus $t^{-4}v(t^2\xi,t)$ extends holomorphically with value $1+\xi^2$ at $t=0$, and its two simple roots there produce distinct regular branches $s=t^2\xi_\pm(t)$ tangent to $s=0$.

## When this test applies to a physical match

Suppose strict nesting and equality of one-wave far fields hold for two rotational obstacles with connected exteriors. Rellich and exterior uniqueness of continuation give equality of their total fields in the outer exterior. Average the inner total field over rotations about the common axis, obtaining a rotational Helmholtz solution $U$ which vanishes on both real walls. This average is nonzero. On the far positive axis its incident part has modulus one, and its scattered part is $O(z^{-1})$. The same argument works for nonaxial incidence since rotations fix the axis.

Each real wall arc with an analytic parametrization determines a germ of a complex wall arc. To apply the local test at an intersection, each arc must continue from an open real arc along a path on the complex wall within an ambient holomorphic domain of the **same branch** of $U$. More generally the paths can lift to a domain of continuation if they reach the same germ at the common endpoint. The identity theorem along each arc gives zero trace there. Holomorphic continuation preserves the meridian equation along paths avoiding $\rho=0$. The local slope calculation imposes no condition on an intersection obtained without access to such a common germ. In particular the complexifications of two algebraic walls alone do not specify the continuation domain or the relative sheets.

## A common complex chart independent of frequency

Analytic Dirichlet boundary regularity for the harmonic lift $e^{k x_4}u$ gives a holomorphic neighborhood of the inner equatorial point. Baire's theorem on the harmonic functions of a fixed real patch makes the neighborhood independent of $k$ and the incidence. Apply this directly to the rotational average and restrict to its meridian. The [four-dimensional lift and uniform radius proof](near-tangent-analytic-walls.md#a-common-holomorphic-neighborhood-for-every-frequency) also applies to walls with arbitrary geometry away from the contact patch.

## A strictly nested family containing the foci

Fix $0<a<c$ and $L>2c$. With $\zeta=z+i\rho$ in the real signed meridian, take the two sublevels
\[
 U_i=\{\,|\zeta^2+c|<L\,\},\qquad
 U_o^\epsilon=\{\,|\zeta^2+c-a|<L+a+\epsilon\,\}.
\]
Rotate their positive-radius halves into solids. For every sufficiently small $\epsilon>0$, their full complex far fields differ at every $k>0$ for every single plane-wave direction.

The triangle inequality gives $\overline U_i\subset U_o^\epsilon$ when $\epsilon>0$. Both outer foci $\pm i\sqrt{c-a}$ belong to $U_i$, since at those points $|\zeta^2+c|=a<L$. The inner foci belong to both meridians as well. For coefficients $b,R$ equal to $c,L$ or $c-a,L+a+\epsilon$, the real solid has radius squared
\[
 Q_{b,R}(x)=b-x+\sqrt{R^2-4bx},\qquad x=z^2,\quad 0\le x<R-b.
\]
Indeed the level equation is $(z^2-\rho^2+b)^2+4z^2\rho^2=R^2$. For $x<R-b$ the constant term of the quadratic in $\rho^2$ is negative, so its positive root gives the radius and all smaller nonnegative values lie inside. For $x\ge R-b$ the polynomial is increasing in $\rho^2\ge0$ and its constant term is nonnegative. Since $R>2b$, the radius-squared profile decreases to zero at $R-b$ with nonzero derivative. The walls are connected and real analytic including the two regular axial poles, with connected exteriors. Equatorial and axial radii differ, so neither solid is a sphere.

Near $z=0$, analytically continue both square roots of the radius-squared profiles from their positive real values. Use the difference
\[
 D(x,\epsilon)=Q_{c-a,L+a+\epsilon}(x)-Q_{c,L}(x).
\]
At $(0,0)$, $D=0$, $D_\epsilon=1$, and
\[
 D_x=2\left(\frac{c}{L}-\frac{c-a}{L+a}\right)>0 .
\]
The implicit function theorem yields a real $x_\epsilon$ with $D(x_\epsilon,\epsilon)=0$, $x_\epsilon=-\epsilon/D_x(0,0)+O(\epsilon^2)<0$ for all sufficiently small positive $\epsilon$. The complex walls meet at
\[
 z_\epsilon=i\sqrt{-x_\epsilon},\qquad
 \rho_\epsilon=\sqrt{Q_{c,L}(x_\epsilon)}>0 .
\]
The ordinary slopes there are $z_\epsilon Q'_{b,R}(x_\epsilon)/\rho_\epsilon$, purely imaginary, distinct and tending to zero with $\epsilon$. The characteristic slopes are therefore positive real and unequal for small $\epsilon$. Their ratio cannot be a root of unity.

For accessibility, use the fixed holomorphic polydisk from the inner equatorial point $(0,\sqrt{c+L})$. Shrink a common disk in the $z$ parameter and then restrict $\epsilon$ so the two holomorphic graphs over that disk are both in the polydisk, and $z_\epsilon$ is in the parameter disk. This is possible by the explicit positive square-root branches at $z=0,\epsilon=0$. The graphs include open real wall arcs whose trace is zero under the match hypothesis. Their complex traces are zero throughout the parameter disk by the identity theorem and reach the shared point on the same branch. The physical germ is nonzero by interior unique continuation and the far-axis behavior. The incompatible slopes then prove the exclusion. The geometry and the choice of $\epsilon$ use only the fixed inner wall and a common continuation radius, giving the stated simultaneous quantifiers. The [missed-focus obstruction](lemniscate-focal-test.md) does not apply to these pairs.
