# Excluding a strictly enclosing match at high frequency

Fix a compact smooth strictly convex sound-soft body $K$ in three dimensions whose principal curvatures are positive everywhere, and fix a unit plane-wave direction $d$. Let $p$ minimize $d\cdot y$ on $K$. For all sufficiently large $k$, the scattered field of this fixed obstacle satisfies
\[
   |u^s_k(p-sd)|<1\qquad\text{for every }s>0.
\]
Consequently no bounded smooth body strictly enclosing $K$ and having connected exterior can have the same full far field at such a frequency. The threshold depends on the reference geometry and the fixed direction. It is independent of the outer body, the separation of the walls and the shell spectrum. The proof below derives the ray estimate from the classical high-frequency expansion of the *physical* normal trace on the inner boundary. It applies in particular to axial incidence and multiply resonant shells.

## Physical input and the reflected phase

Translate $p$ to zero, rotate $d$ to $e_z$, and remove the constant incident phase. Thus $K$ is in $z\ge0$. Write $u=e^{ikz}+u^s$, with outgoing convention $e^{ik|x|}/(4\pi|x|)$. Set
\[
 A_k(y)=e^{-ikz(y)}\partial_\nu u(y),\qquad B_k(s)=e^{-iks}u^s(-sd),
\]
where the normal points out of the obstacle. The exact single-layer representation gives
\[
 B_k(s)=-\frac1{4\pi}\int_{\partial K} e^{ik(z(y)+|sd+y|-s)}
                   \frac{A_k(y)}{|sd+y|}\,dS_y.                         \tag{1}
\]
In particular $B_k(0)=-1$ by the continuous outer trace. On the ray the incident phase is $e^{-iks}$ and the reflected phase is $e^{iks}$. [Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

We use the following three consequences of the positive-curvature Dirichlet asymptotics. On fixed compact subsets of the illuminated face, $A_k=2ik(d\cdot\nu)+O(1)$ with bounded remainders in each fixed surface $C^j$ seminorm. At glancing its surface derivatives of order $j$ are $O(k^{1+j/3})$. On compact subsets of the open shadow the total-field density decays faster than every power of $k$. These estimates use the illuminated classical symbol, the transition symbol of type $(2/3,1/3)$ and deep-shadow decay. A pointwise leading Kirchhoff approximation by itself does not supply the needed derivative bounds. [Melrose–Taylor, Eq. (1.15) and Theorem 9.27](https://doi.org/10.1016/0001-8708(85)90093-3) · [Taylor, §5, Theorem 5.3](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/diffscat.pdf#page=20) · [Morawetz–Ludwig, justification of geometrical optics](https://doi.org/10.1002/cpa.3160210206)

## Uniformity from the wall into the exterior

Fix $S<\infty$ and work on $0\le s\le S$. Near the front point the boundary is $z=f(y')$, with $f(0)=0$, $Df(0)=0$ and a positive Hessian with eigenvalues $\kappa_1,\kappa_2$. In polar coordinates $y'=v\theta$, $\theta\in S^1$, put $R=\sqrt{(s+f)^2+v^2}$ and use the excess phase $t=f+R-s$. Its exact change of variables gives
\[
 v^2=(2s+t)(t-2f(v\theta)),\qquad
 \frac{v\,dv}{R}=\frac{dt}{1+(2s+t)\partial_v f(v\theta)/v}.          \tag{2}
\]
The change is increasing on a small cap. The positive root satisfies $R=s+t-f$, and the transformed measure extends through the corner $s=t=0$.

Here are details of the regularity needed at this corner. Put $r^2=t(2s+t)$ and, temporarily treating $r,s,t$ as independent, write $v=rw$. The smooth function $h(v,\theta)=f(v\theta)/v^2$ extends to signed $v$ by Taylor's integral formula. The equation
\[
 w^2[1+2(2s+t)h(rw,\theta)]=1
\]
has a positive smooth solution near $t=r=0$ uniformly for $s\in[0,S]$. Its derivative in $w$ at the initial solution $w_0$ is $2/w_0$. Replacing $(r,\theta)$ by $(-r,-\theta)$ preserves $w$ by uniqueness. The graph amplitude, graph area factor, smooth cutoff and the denominator in (2) are also invariant under this simultaneous replacement. Their angular integral is therefore smooth and even in $r$. Division gives a smooth function of $r^2$ up to zero, with uniform seminorm estimates. Indeed $\partial_r H/(2r)=\frac12\int_0^1\partial_r^2 H(\lambda r)\,d\lambda$ for even $H$, and iteration also bounds mixed $s,t$ derivatives. Substitute $r^2=t(2s+t)$ only after taking the angular average. For a surface of revolution one may directly use $q=v^2$ and the smooth profile $f=F(q)$ in (2).

Localize in $t$ by a cutoff equal to one near zero. Its support can be chosen in a common coordinate neighborhood, since $t$ small and $s\le S$ imply $v$ small. The remaining surface region is separated from the pole by strict positivity of the phase there and compactness, with the cutoff transition supported at positive $t$. The cap integral is now $-1/(4\pi)$ times the integral of $e^{ikt}$ against an amplitude compactly supported in $t\ge0$. The preceding computation and illuminated symbol bounds give $O(k)$ bounds for its derivatives through orders one in $s$ and two in $t$, including mixed derivatives. Two integrations by parts in $t$ leave the lower endpoint term and an $O(k^{-1})$ remainder in $C^1([0,S])$. The density at the pole is $-2ik+O(1)$. The graph area factor there is one and $\partial_v f(v\theta)/v$ tends to the normal curvature $\kappa(\theta)$. Thus the leading endpoint term is
\[
 L(s)=-\frac1{2\pi}\int_{S^1}\frac{d\theta}{1+2s\kappa(\theta)}
     =-\frac1{\sqrt{(1+2s\kappa_1)(1+2s\kappa_2)}} .                  \tag{3}
\]
For the evaluation, use a principal frame and the substitution $x=\tan\theta$ on a quadrant. Positive curvature makes $|L(s)|<1$ whenever $s>0$.

## The rest of the surface and the far end of the ray

There is only one illuminated stationary point in (1). For $x=-sd$, stationarity of $\phi(y)=d\cdot y+|x-y|$ requires the unit vector $(x-y)/|x-y|$ to equal $d$ or its specular reflection. The first option contradicts $z(y)\ge0$ and the location of $x$ away from $y$. For the second option on the illuminated face, $\nabla\phi=2(d\cdot\nu)\nu$ points into $K$. Convexity of $\phi$ and the supporting-plane inequality then make $y$ a global minimizer on $K$. But $\phi(y)\ge s+2z(y)$ and strict convexity gives $z(y)>0$ away from the front point. Glancing would force the first option. This argument applies at $s=0$ off the pole as well.

The same nonstationarity is uniform at infinity. With $a=1/s\in[0,1]$ and $W=|d+ay|$ the phase in (1) is
\[
 z+\frac{2z+a|y|^2}{W+1},\qquad |sd+y|^{-1}=a/W .
\]
The compactified phase is smooth, equals $2z$ at $a=0$, and has only the front and rear poles as stationary points there. By compactness the tangential phase gradient is bounded below off a front cap on the closed illuminated side and on a thin collar into shadow. On this region integration by parts tangentially gains $k^{-2/3}$ per step, since differentiating the exact density costs at most $k^{1/3}$ per derivative on top of its initial order one. Smooth cutoffs eliminate boundary terms. On bounded $s$ a single $s$ derivative costs at most an extra $k$, absorbed by taking further integrations by parts. The remaining deep-shadow density is rapidly decreasing, even where the phase is stationary. Thus the off-cap integral is $O(k^{-N})$ in $C^1$ on each fixed compact $s$ interval and $O(k^{-N}/s)$ on the far end for every fixed $N$.

For $s\ge1$, on a fixed small illuminated cap the compactified phase has critical point $y'=0$ with Hessian $2D^2 f(0)+a I$. Its positive lower bound is uniform on $0\le a\le1$. Two-dimensional stationary phase gives an $O(k^{-1})$ integral for the uniformly bounded smooth amplitude after its $O(ka)$ factor is extracted. Equivalently, use the parameter-dependent Morse coordinates for this positive Hessian, take the angular average of the amplitude and integrate once in squared radius. Hence $|B_k(s)|\le C/s$ for all $s\ge1$ and all sufficiently large $k$, with $C$ fixed independently of $s,k$.

## Closing the near-wall estimate

Choose $S>\max(1,2C)$ using the tail estimate. On $[0,S]$, write $B_k=L+E_k$. Equations (1)–(3) and the off-cap bounds give $\|E_k\|_{C^1([0,S])}\le C_S/k$. The *full* wall trace gives $E_k(0)=0$, so $|E_k(s)|\le C_Ss/k$. Put $\kappa_*=\min(\kappa_1,\kappa_2)>0$. The available margin is
\[
 1-|L(s)|\ge 1-(1+2\kappa_*s)^{-1}
           \ge \frac{2\kappa_*s}{1+2\kappa_*S}.
\]
For sufficiently large $k$ the error fits strictly inside this margin at every $0<s\le S$, however close to the wall. Beyond $S$ the tail bound is at most $1/2$. For the uniform error hypothesis used in the Lean margin lemma one can instead prescribe any $0<\varepsilon<2\kappa_* /(1+2\kappa_*)$, choose $S$ larger so that $C/s+|L(s)|<\varepsilon$ on the tail, then increase $k$ for the compact range. The reverse triangle inequality now gives $|u(-sd)|\ge 1-|B_k(s)|>0$ everywhere on the open upstream ray.

Any strictly enclosing bounded smooth obstacle must meet this ray at a positive distance. At a same-far-field match its boundary would be a zero of the inner total field by exterior Rellich and continuity. This contradicts the ray bound. [Physical ray crossing in Lean](../InverseScattering/EscapeRay.lean) · [Amplitude and curvature margin in Lean](../InverseScattering/UpstreamRay.lean)

For a fixed inner body of this class, the [low-frequency capacity obstruction](capacity-obstruction.md) and the high-frequency ray confine all possible strictly enclosing matches to a compact positive band, even if the outer body varies with frequency. For one prescribed outer as well, only finitely many frequencies in that band remain, since $k^2$ must be a Dirichlet eigenvalue of its fixed bounded shell. With a connected outer boundary, the [contact theorem](touching-nodal-boundaries.md) extends the exclusion to all distinct weak enclosures. The intermediate frequencies and a numerical upper threshold for any particular shape remain open here.
