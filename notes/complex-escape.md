# Complex continuation along a compact analytic wall

A complex continuation of an outer Dirichlet wall can rule out a strict nested match at every positive frequency. The test below uses only the geometry of the two obstacles. It applies to smooth analytic superellipsoids of revolution with arbitrary shell eigenspace multiplicities, including cases with an inner obstacle that has no rotational symmetry.

## A safe domain of continuation

Let $D_i\Subset D_o$ be bounded smooth sound-soft obstacles with connected exteriors, and fix one real unit incidence direction $d$ and $k>0$. Suppose the full complex far fields agree. Rellich, unique continuation, and continuity of the outer Dirichlet trace give $u_i=0$ on $\partial D_o$. Denote the inner total-field normal trace by $g_i$. Its outgoing representation is
$$
U(z)=e^{ikd\cdot z}-\int_{\partial D_i}
 \frac{e^{ik\sqrt{q_y(z)}}}{4\pi\sqrt{q_y(z)}}g_i(y)\,dS_y,\qquad
 q_y(z)=\sum_{j=1}^3(z_j-y_j)^2.
$$
On real exterior points this is the physical inner total field. The same representation gives a single-valued holomorphic continuation to
$$
 \mathcal T_i=\{x+i v:\ |v|<\operatorname{dist}(x,\overline D_i)\}.
$$
Indeed $\operatorname{Re}q_y(x+iv)=|x-y|^2-|v|^2>0$. Use the principal square root on the right half-plane. The kernel and its holomorphic derivatives are uniformly bounded over the compact source surface on sufficiently small complex neighborhoods of any fixed point of $\mathcal T_i$. The finite surface integral is therefore holomorphic there. [Colton–Kress, outgoing representation (4.15)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=29)

Consider a real-analytic path $\gamma(s)\in\mathcal T_i$ for $s\ge0$, starting at a point of $\partial D_o$. Suppose near $s=0$ it lies in the local complex continuation of a real analytic curve on $\partial D_o$. Its total field then vanishes for small $s$, by the one-variable holomorphic identity theorem in a parameter of the wall curve. The function $s\mapsto U(\gamma(s))$ is real analytic along the full path, so it vanishes for every $s\ge0$.

Assume the path has form
$$
 \gamma(s)=c+R(s)e_L+iS(s)e_S,
 \qquad e_L\perp e_S,\qquad |e_L|=|e_S|=1,
$$
where $c$ is real, $S(s)\ge0$, $R(s)\to+\infty$, $\limsup_{s\to\infty}S(s)/R(s)<1$, and $d\cdot e_S\le0$. Then $U$ cannot vanish along the entire path. For $y\in\partial D_i$, uniformly as $s\to\infty$,
$$
 \operatorname{Re}q_y(\gamma(s))
   =R(s)^2-S(s)^2+O(R(s))\ge \epsilon R(s)^2,\qquad
 |\operatorname{Im}q_y(\gamma(s))|
   =2S(s)|e_S\cdot(c-y)|=O(R(s))
$$
for some $\epsilon>0$. If $\sqrt{q_y}=\alpha+i\beta$ is the principal root, then $\alpha^2-\beta^2=\operatorname{Re}q_y$, $\alpha\ge0$, and $2\alpha\beta=\operatorname{Im}q_y$. Hence $\alpha\ge\sqrt{\epsilon}R(s)$ and $\beta=O(1)$. The layer kernel is $O(1/R(s))$ uniformly over the sources. In contrast, $|e^{ikd\cdot\gamma(s)}|=\exp(-kS(s)d\cdot e_S)\ge1$. This contradiction shows that a wall-seeded path of this form must leave $\mathcal T_i$ at some finite parameter. Equivalently, the candidate inner closure must meet at least one of the closed balls centered at $c+R(s)e_L$ with radius $S(s)$.

## Superellipsoids of revolution

Center the outer body at $c$ and choose its polar axis as $z$. Write $\rho^2=x_1^2+x_2^2$ in the centered coordinates. For odd integers $m\ge1$, consider the analytic outer wall
$$
 (z/A)^{2m}+(\rho^2/B^2)^m=1,
 \qquad A,B>0.
$$
The level surface is regular, since at a point on it at least one of the axial or radial terms has nonzero derivative. For $m\ge3$ it is a nonspherical superellipsoid even when $A=B$.

First take $A>B$. At each axial pole choose the real direction $e_L$ along the outward axis. Let $e_S$ be any equatorial unit direction with $d\cdot e_S\le0$. The desired curve is
$$
 \gamma(s)=c+A(1+s^{2m})^{1/(2m)}e_L+iB s e_S .
$$
For small real $\zeta$, the real wall curve is $c+A(1-\zeta^{2m})^{1/(2m)}e_L+B\zeta e_S$. In its local holomorphic parameter take $\zeta=is$ and use $(is)^{2m}=-s^{2m}$. This gives the stated complex curve near the pole, including its initial vanishing. The ratio $S/R$ tends to $B/A<1$. For $B>A$, choose $e_L$ in the equator, start from its equatorial intercept, and choose $e_S$ along either polar direction with $d\cdot e_S\le0$. The same calculation uses $B$ for the real intercept and $A$ for the imaginary one. In this case every equatorial choice of $e_L$ supplies a separate test.

Write $a=\max(A,B)$ and $b=\min(A,B)$ for the real and imaginary intercepts. For each eligible direction $e_L$ put $H_i(e_L)=\max_{y\in\overline D_i}e_L\cdot(y-c)$. The curve stays in $\mathcal T_i$ if
$$
 H_i(e_L)<C_m,\qquad C_m=(a^q-b^q)^{1/q},\qquad q=\frac{2m}{2m-1}.
$$
Indeed its distance to the inner closure is at least $R(s)-H_i(e_L)$, and
$$
 \min_{s\ge0}\bigl(a(1+s^{2m})^{1/(2m)}-bs\bigr)= C_m .
$$
Hölder gives the lower bound $a(1+s^{2m})^{1/(2m)}\ge C_m+bs$ by $C_m^q+b^q=a^q$. Equality occurs at $s=(b/C_m)^{q-1}$. Thus any strict enclosing match must satisfy $H_i(e_L)\ge C_m$ for each such long direction. Even when $H_i(e_L)=C_m$, a match requires the point $c+C_m e_L$ in $\overline D_i$. Otherwise compactness makes the distance bound strict at the only minimizing parameter. An inner obstacle that is a centered homothetic copy with scale below $C_m/a$ is excluded simultaneously at every positive frequency.

The proof also covers outer walls with different radial and axial powers. For example, take
$$
 z^2/A^2+(\rho^2/B^2)^m=1
$$
with odd $m\ge3$, including $A=B$. The same pole path has $R(s)=A\sqrt{1+s^{2m}}$ and $S(s)=Bs$, so $S/R\to0$. It gives the threshold $\min_{s\ge0}(A\sqrt{1+s^{2m}}-Bs)$ in each axial direction. When $A=B$ this threshold is positive because $\sqrt{1+s^{2m}}>s$ on $[0,\infty)$ and the difference tends to infinity. More generally any positive threshold excludes all inner supports below it. The argument uses a path in the complexified wall and applies to compact analytic walls, in addition to the real unbounded-surface test in [the analytic boundary note](analytic-boundary.md).

## Rotated complex rays and equal intercepts

The parameter can instead travel on a complex ray with positive real part. This improves the support threshold and treats every integer $m\ge2$. Take $\theta=\pi/(2m)$ and substitute $\zeta=e^{i\theta}s$ in the wall curve. For any perpendicular axial and equatorial directions $e_L,e_S$, let $a,b$ denote their respective intercepts, with $a>b\sin\theta$, and choose the sign of $e_S$ so that $d\cdot e_S\le0$. The resulting path is
$$
 \gamma_\theta(s)=c+R(s)e_L+bs\cos\theta\,e_S+i bs\sin\theta\,e_S,\qquad
 R(s)=a(1+s^{2m})^{1/(2m)}.
$$
The continuation starts on the real wall because $(e^{i\theta}s)^{2m}=-s^{2m}$. The distance to the inner closure is still bounded below by the projection $R(s)-H_i(e_L)$. The preceding Hölder calculation gives a sufficient exclusion condition
$$
 H_i(e_L)< C_{m,\theta}=\bigl(a^q-(b\sin\theta)^q\bigr)^{1/q},
 \qquad q=\frac{2m}{2m-1}.
$$
The perpendicular intercept can be shorter, equal, or longer provided $a>b\sin\theta$. The same equality argument requires the point
$c+C_{m,\theta}e_L+bs_*\cos\theta\,e_S$ to lie in $\overline D_i$ at $s_*=(b\sin\theta/C_{m,\theta})^{q-1}$ if a match occurs with $H_i(e_L)=C_{m,\theta}$.

The tail estimate uses the sign of the complex phase. Uniformly in $y\in\partial D_i$,
$$
 \operatorname{Re}q_y(\gamma_\theta(s))=R(s)^2+b^2s^2\cos(2\theta)+O(s)
 \ge \epsilon s^2
$$
for all sufficiently large $s$, since $\cos(2\theta)\ge0$ and $R(s)\sim as$. Also
$$
 \operatorname{Im}q_y(\gamma_\theta(s))=
 2bs\sin\theta\left(bs\cos\theta+e_S\cdot(c-y)\right)\ge0
$$
on that tail. The principal root thus has nonnegative imaginary part and real part at least $\sqrt\epsilon s$. This bounds the outgoing kernel by $O(1/s)$, while the incident modulus is at least one. The contradiction works for every positive $k$.

The same argument applies to the outer wall $\sum_{j=1}^3((x_j-c_j)/A_j)^{2m}=1$ using any pair of coordinate directions with $A_j>A_\ell\sin\theta$. It also applies to the mixed powers $z^2/A^2+(\rho^2/B^2)^m=1$ along the axial real direction by replacing $R$ with $A\sqrt{1+s^{2m}}$ and the support threshold with $\min_{s\ge0}(A\sqrt{1+s^{2m}}-B\sin\theta\,s)$. For this mixed-power wall the threshold is positive exactly when $B\sin\theta<A\sqrt m\,(m-1)^{-(m-1)/(2m)}$. Indeed $(1+s^{2m})/s^2=s^{-2}+s^{2m-2}$ has its minimum $m(m-1)^{-(m-1)/m}$ at $s^{2m}=1/(m-1)$, and $A\sqrt{1+s^{2m}}-B\sin\theta\,s$ tends to infinity at the far end.

[HolomorphicLayer.lean](../InverseScattering/HolomorphicLayer.lean) checks the layer integral along analytic Cartesian paths. Its theorem `analyticAt_outgoingLayer_along` uses a compact source space, finite measure, continuous source coordinates and density, and pointwise slit avoidance at the chosen parameter. Compactness gives a common parameter neighborhood and the derivative bound for differentiation under the integral. The same module checks the principal branch properties and agreement with the real-distance kernel.

## A finite rotation obstruction for tilted incidence

Let both members of a strictly nested pair be invariant under rotation $R$ about the same axis through angle $2\pi/N$, with $N\ge2$. Use coordinates with this axis as the $z$-axis. Let $G=D_o\setminus\overline D_i$, $\rho_*=\sup_G\rho$, and $j_*=\lfloor N/2\rfloor$. For incidence with nonzero transverse component, the $N$ directions in the orbit $\mathcal O=\{R^j d:0\le j<N\}$ are distinct. A match propagates to every direction in $\mathcal O$ by rotation covariance. Projection onto character $j$ of the rotation group takes a nonzero sum of the $N$ distinct incident plane waves, with coefficients of modulus $1/N$. Its total field is a nonzero shell eigenfunction $v_j$ at $k^2$. Otherwise unique continuation would give exact exterior cancellation of that sum by an outgoing scattered field. On a real ray where the directions have distinct scalar projections, the average squared modulus of the incident sum tends to the sum of squared coefficients. The scattered field there tends to zero, which prevents cancellation. [The continuous-axis argument of Borges–Lai, Theorem 3.1](https://arxiv.org/pdf/2005.01541#page=6)

Extend $v_j\in H^1_0(G)$ by zero. Its azimuthal Fourier coefficients lie in one residue class $m\equiv j\bmod N$, including on circles cut by the walls. This follows from the character identity for the extension and applies almost everywhere in $(\rho,z)$. Parseval on those circles gives the angular energy bound with numerator $\min(j,N-j)^2$. In the class $j=j_*$, testing the Dirichlet equation by $v_j$ yields
$$
 k^2\|v_j\|_{L^2(G)}^2
 \ge j_*^2\int_G \rho^{-2}|v_j|^2
 > (j_*/\rho_*)^2\|v_j\|_{L^2(G)}^2 .
$$
The last inequality is strict since $G$ is open, $\rho<\rho_*$ in $G$, and the mode is nonzero. Thus $k\rho_*\le j_*$ excludes a match for any strict nesting in this symmetry class.

Suppose both obstacles also share the mirror $z\mapsto-z$, and incidence has nonzero axial and transverse components. The orbit under rotation and reflection consists of $2N$ distinct directions. Its odd and even mirror projections in each character are nonzero by the same finite-plane-wave argument. In the odd sector the extension by zero to the upper slab $0<z<H$, where $H=\sup_G z$, has zero trace at $z=0$ and at $z=H$. The one-dimensional Dirichlet inequality at almost every transverse point gives vertical energy at least $\pi^2\|v_j\|_{L^2(G)}^2/H^2$, using mirror symmetry to add the two halves. Since the angular and vertical energies are separate terms, a match requires
$$
 k^2 > (j_*/\rho_*)^2+\pi^2/H^2 .
$$
These bounds also apply to homothetic pairs uniformly in the inner scale by using the outer dimensions as bounds for $\rho_*$ and $H$.

### Multiplicity from corrected time reversal

For the orbit $\mathcal O$ of one tilted direction under the shared finite group, let $B$ be its complex atomic incidence span and $b=|\mathcal O|$. The matching incidence space and its injection into the shell eigenspace extend to smooth densities plus atoms on $\mathcal O\cup(-\mathcal O)$. The injection proof uses the same ray average to eliminate all atomic coefficients, then the incoming Herglotz coefficient to eliminate the smooth density. Corrected time reversal is $T=\mathcal C(I+ik F_i/(2\pi))$ on this matching space. It takes a matching atomic datum $f$ to one with atomic part $\mathcal C f$. [Corrected time reversal and shell injection](time-reversal.md)

The orbit $-\mathcal O$ is either disjoint from $\mathcal O$ or equals it, since the antipodal map commutes with the group. In the disjoint case $B$ and $TB$ give $2b$ independent matching incidences by their atomic supports. In the equal case $Tf-\mathcal C f$ is a smooth matching incidence with density $-ik\mathcal C F_i f/(2\pi)$. If the far-field operator is injective on $B$, these smooth incidences contribute another $b$ independent modes in addition to the $b$ atomic modes.

For rotation alone, an incident sum from $B$ has the form $e^{ikd_z z}P(x_1,x_2)$ for a finite planar exponential sum $P$. If its far field vanished, Rellich and the boundary condition would put the incident sum itself at zero on the wall. Every point in the open planar projection of the inner obstacle has a vertical line with a boundary endpoint. This forces $P$ to vanish on that planar open set and hence identically. Independence of the distinct plane waves gives injectivity.

For rotation and mirror combined with nonzero axial and transverse incidence, separate a putative non-scattering incident sum by mirror parity. Since the obstacle and forward problem are mirror invariant, each parity is still non-scattering. Each standing incident field is $P_\pm(x_1,x_2)$ times $\cos(kd_z z)$ or $\sin(kd_z z)$. A nonzero field of either form cannot vanish on a compact smooth wall. On patches with nonzero planar factor the wall has constant height locally, so its normal has $|\nu_z|=1$. On patches with nonzero axial factor the planar projection of the wall has rank less than two, since its image is contained in the zero set of the nonzero analytic planar factor. There $|\nu_z|=0$. These two types of patches are dense together. An open patch where both factors vanished would have constant height locally because the axial zeros are discrete, and would then project onto an open planar set of zeros. Continuity of the normal forces $|\nu_z|\in\{0,1\}$ everywhere. On any connected boundary component it is constant. The case $|\nu_z|=0$ contradicts the maximum of the height on that compact component. The case $|\nu_z|=1$ puts the component in a horizontal plane, where an embedded surface without boundary cannot be compact. Thus both parity parts must vanish identically, proving injectivity on $B$.

It follows that a strictly nested match needs complex shell multiplicity at least $2N$ with shared finite rotation and nonaxial incidence, and at least $4N$ with the additional shared mirror and nonzero axial incidence component. In the latter case each character and mirror parity needs complex dimension at least two, since $\mathcal C$ sends character $j$ to $-j$ and preserves mirror parity. These are necessary constraints on a hypothetical match.

### Matching directions on one or two latitudes

The multiplicity bound needs no rotation group if all measured matching directions lie on a single latitude. Let $B$ be the span of $b$ distinct matching atoms and let $r$ count their overlap with the antipodal set. The reversals of the $b-r$ atoms whose antipodes are absent add $b-r$ independent new atomic parts. The other $r$ atoms give $r$ independent smooth corrections $Tf-\mathcal C f$ by the single-latitude injectivity above. Thus $\dim_{\mathbb C}E_G(k^2)\ge2b$.

The same result holds for directions on any two distinct latitudes for a $C^\infty$ wall. An incident sum from these directions has the form $e^{i\omega_1 z}P(x_1,x_2)+e^{i\omega_2 z}Q(x_1,x_2)$, with real $\omega_1\ne\omega_2$ and analytic planar exponential sums $P,Q$. If one factor is identically zero, the single-latitude argument applies. Otherwise, if the sum itself vanished on the wall, the real-analytic graph theorem applied to its modulus squared would make the wall real analytic. A compact embedded real-analytic wall cannot contain a vertical segment. The set of points on a vertical line where the wall contains a neighborhood along that line is open. At an accumulation point of this set, closedness puts the point on the wall, and a local analytic defining function restricted to the line is identically zero there by the one-variable identity theorem. The set is therefore also closed in the line, contradicting compactness if nonempty. [Analytic graph argument and hypotheses](analytic-boundary.md#the-outer-boundary-must-be-real-analytic)

Choose a point of the boundary of the open planar projection of the obstacle and approach it through projected interior points where both $P$ and $Q$ are nonzero. Such points are dense in the projection because the planar factors are nonzero analytic functions. For each chosen point take a connected interval in its vertical intersection with the obstacle. Both endpoints lie on the wall. At a fixed planar point with both factors nonzero, two distinct zeros in height differ by a nonzero integer multiple of $2\pi/|\omega_1-\omega_2|$. Hence each interval has length at least $2\pi/|\omega_1-\omega_2|$. Compactness gives a subsequence of closed intervals limiting to a nontrivial vertical segment in the closure of the obstacle, above the boundary point of the open projection. No point there belongs to the open obstacle. The segment is on the wall, a contradiction. Thus the far-field operator is injective on the corresponding atomic span and the same reversal count proves the bound.
