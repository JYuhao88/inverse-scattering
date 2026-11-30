# Stability and one-sided genericity for enclosing obstacles

Let $D$ be a bounded $C^\infty$ sound-soft obstacle in three dimensions with connected exterior $X_D=\mathbb R^3\setminus\overline D$. Fix $k>0$ and an incident direction $d\in S^2$, and let $u_D$ be the total field for $e^{ikd\cdot x}$. Denote the number of bounded connected components of $\{x\in X_D:u_D(x)\ne0\}$ by $M(D,k,d)$. The [fixed-inner nodal count](nodal-count.md) proves finiteness, a lower volume bound $8\pi^4/(3k^3)$ for each bounded component, and an upper bound $2^M-1$ on the number of distinct enclosing obstacles with matching far fields. These results use the complex total field.

## Upper semicontinuity for the inner obstacle

If $D=\Psi(D_0)$ for smooth ambient diffeomorphisms $\Psi$ sufficiently close to the identity in $C^{2,\alpha}$, and $(k,d)$ is sufficiently close to $(k_0,d_0)$ with $k_0>0$, then
$$
M(D,k,d)\le M(D_0,k_0,d_0).
$$
The domains and incidence in this statement may be restricted to an axisymmetric or reflection-symmetric class. The proof works without those restrictions.

There is a common radius $R$ such that every bounded nonzero component is contained in $B_R$ for all the parameters under consideration. Indeed, all obstacle boundaries are contained in some fixed $B_{R_0}$. The scattered field outside $B_{R_0}$ is the negative outgoing single layer of the normal derivative of the total field. The pulled-back scattered normal derivative and the surface Jacobian are locally bounded, and the incident contribution is uniformly bounded. Hence $|u_D^s(x)|\le C/(|x|-R_0)$ for $|x|>R_0$ with a common $C$. Choose $R>R_0+2C$. The modulus of the plane wave is one, so the region $\{|x|>R\}$ belongs to a single unbounded nonzero component. The total fields also converge uniformly on each fixed compact subset of $X_{D_0}$. The two continuity assertions follow from the normal-trace and separated-set results applied to the pulled-back boundary datum $-\exp(ikd\cdot\Psi(x))$, together with the single-layer representation. [Dalla Riva–Luzzini–Musolino, Theorems 4.1 and 4.3](https://arxiv.org/pdf/2110.05393#page=11) · [Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

Choose $k_+>k_0$ and restrict $k$ to $0<k<k_+$. Every bounded nonzero component then has volume at least the fixed number $v_*=8\pi^4/(3k_+^3)$. Put $G_D=B_R\cap X_D$. The nonzero set of the reference field has full measure in $G_{D_0}$, since $|u_{D_0}|^2$ is real analytic and nontrivial on its connected exterior. Label the finitely many reference components $\Omega_1,\ldots,\Omega_m$ and the unbounded one $\Omega_\infty$. In every $\Omega_j\cap B_R$, choose a compact subset whose omission leaves arbitrarily small volume, using inner regularity of Lebesgue measure. Enlarge each compact subset to a connected compact set $K_j\subset\Omega_j$ by a finite cover by closed balls within $\Omega_j$ and finitely many paths joining their centers there. For $K_\infty$ also connect to a point outside $\overline B_R$. Taking the initial compact subsets sufficiently large gives
$$
\left|G_{D_0}\setminus\bigcup_{j\in\{1,\ldots,m,\infty\}}K_j\right|<v_*/2.
$$
[Mityagin, measure zero of a nontrivial real-analytic zero set](https://arxiv.org/abs/1512.07276)

For close parameters, each $K_j$ remains in $X_D$ and remains nonzero for $u_D$ by its positive minimum reference modulus and uniform convergence there. The symmetric difference $|G_D\triangle G_{D_0}|$ tends to zero because it is contained in a shrinking tubular neighborhood of the compact smooth reference boundary. Thus the part of $G_D$ outside all the $K_j$ has volume less than $v_*$. Every bounded nonzero component of the perturbed field must meet some $K_j$, and it cannot meet $K_\infty$ because that connected set contains an exterior far-zone point. Two distinct perturbed components cannot meet the same connected $K_j$. The desired bound follows.

In particular, if $M(D_0,k_0,d_0)=0$, one neighborhood excludes **every** enclosing comparison obstacle at once by the nodal count. This conclusion needs only uniform convergence on the selected compact exterior sets. The same argument gives locally constant $M$ on an open dense set of parameters. Indeed, within any nonempty open set of parameters the nonnegative integer $M$ attains its minimum there. Upper semicontinuity gives a smaller nonempty open set where that minimum is constant. This argument provides no density assertion for the specific value $M=0$.

There are related semicontinuity results for nodal-domain counts of real eigenfunctions on closed surfaces under metric and potential perturbations. Here the field is complex, the domain is an exterior scattering domain with a moving boundary, and the common far zone and a uniform lower volume bound give the requisite global compactness of the count. [Maji–Mukherjee–Saha, Theorem B](https://arxiv.org/pdf/2507.04928#page=4)

## Volume limits of matching outer obstacles

Suppose $(D_n,k_n,d_n)$ converges to $(D_0,k_0,d_0)$ as above and each triple has a distinct enclosing match $D'_n$ at its own wave. After a subsequence, the characteristic functions of $D'_n$ converge in $L^1(\mathbb R^3)$ to that of
$$
D_0\cup\bigcup_{j\in J}\Omega_j
$$
for a nonempty subset $J$ of the bounded nonzero components of the reference field. This holds without uniform regularity of the moving outer boundaries.

All $D'_n$ lie in the common $B_R$, since their boundaries have zero total-field trace. For each reference component, take increasing connected compact sets $K_{j,h}\subset\Omega_j$ with the volume of the omitted part in $B_R$ tending to zero as $h\to\infty$. Construct them by keeping the preceding compact set and joining the next finite ball cover to it. The reference unbounded component's compact sets each contain the same far-zone point. For fixed $h$ and large $n$, the compact sets stay in the perturbed nonzero set. Each therefore lies wholly inside or wholly outside $D'_n$, and the set for the unbounded component lies outside. Pass to a subsequence on which the inside/outside choices for the finitely many sets with $h=1$ are fixed. Since the compact sets are nested in $h$, these same choices hold for each fixed $h$ once $n$ is sufficiently large. They define $J$.

On $D_0$ the volume omitted by $D'_n$ tends to zero because $D_n\subseteq D'_n$ and $|D_n\triangle D_0|\to0$. On the remaining parts of $B_R$, the disagreement with the indicated union is bounded by the volume outside the compact sets and the inner obstacle. That volume tends to zero as $h$ increases. Finally, every distinct match satisfies $|D'_n\setminus\overline D_n|\ge v_*$, so the limiting union has positive volume outside $D_0$ and $J$ is nonempty. The volume limit can have a singular boundary. Membership of the limiting union in the smooth obstacle class requires additional geometric information.

## A residual class of outer obstacles

In a local $C^\infty$ chart of smooth embedded boundaries, the outer obstacles admitting any distinct strictly contained same-far-field obstacle form a meagre set. This applies for any fixed $(k,d)$. The same residual exclusion can be chosen for all $(k,d)$ at once. Indeed, any such matching outer boundary is real analytic by the [nested-boundary argument](analytic-boundary.md#the-outer-boundary-must-be-real-analytic), irrespective of frequency or direction.

To see meagreness, take a fixed small patch written as a graph over a Cartesian plane for every shape in the chart and a closed disk $K$ in the interior of its parameter set. For a graph function $f$, analyticity on a neighborhood of $K$ implies that for some integer $n\ge1$,
$$
\sup_{x\in K}|\partial^\beta f(x)|\le n^{|\beta|+1}|\beta|!\qquad
\text{for every multi-index }\beta.
$$
This is the uniform Cauchy estimate on a compact subset of a real-analytic chart. Each fixed-$n$ bound defines a closed set in the $C^\infty$ chart. It implies analyticity in the interior of $K$ by Taylor's theorem. This closed set has empty interior, since an arbitrarily small smooth bump that is flat and nonzero arbitrarily close to an interior point of $K$ destroys analyticity there. The graph deformation can be supported strictly inside the patch and realized by a small ambient diffeomorphism, preserving the obstacle's topology. Hence the analytic graph class, and therefore the class admitting a strict smaller match, is contained in a countable union of closed nowhere dense sets.

For the common-axis class, choose the patch off the axis and work in a meridian plane. The boundary meets this plane transversely there because the azimuthal orbit direction is tangent to the boundary and transverse to the plane. Analyticity of the outer boundary implies analyticity of the meridian graph, and revolving a local meridian graph deformation gives an admissible axisymmetric perturbation. The same argument with a reflected pair of patches applies if equatorial reflection symmetry is also imposed.

These statements give an open sufficient condition for excluding all larger matches and a residual exclusion of smaller matches. For the fixed axial incidence and mirror-symmetric comparison class, a [boundary-ring escape path](generic-axial-uniqueness.md) gives an open dense set of inner shapes excluding all larger matches. Density of the distinct condition \(M=0\) remains undecided here.

## Lean coverage

Lean checks the construction of connected compact representatives with arbitrarily small uncovered measure, their uniform nonzero margin, and the injection of perturbed bounded components into the persistent representatives. The same module bounds the number of distinct nodal candidates using this injection. The physical application uses the smooth-domain continuity and the minimum nodal-component volume proved on paper above. [Nodal persistence](../InverseScattering/NodalPersistence.lean)
