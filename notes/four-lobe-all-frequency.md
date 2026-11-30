# An outer wall with a uniform all-frequency trace gap against star-shaped inner bodies

Impose the sound-soft Dirichlet condition on both obstacles. There is a smooth real-analytic solid of revolution $O_*$, invariant under $z\mapsto -z$, with a $C^3$ normal-graph neighborhood and a number $b>0$ such that
\[
  \inf_{v\in E_{O\setminus\overline D}(k^2)}
       \big\|\partial_\nu u_O(\cdot;k,d)-\partial_\nu v\big\|_{L^2(\partial O)}
       \ge b
\]
for every smooth outer wall $O$ in the neighborhood, every smooth strictly enclosed inner obstacle $D$ star-shaped about an interior point, every unit incident direction $d$, and every $k>0$. Here $E$ is the complex Dirichlet eigenspace of the shell, the surface measure is physical area, and $\nu$ points out of $O$. Neither comparison wall needs a symmetry. The inner star center can lie anywhere in $D$, and no common inner inradius or regularity bound is required. The single full complex far fields therefore differ. For coaxial mirror-symmetric pairs under axial incidence, orthogonality gives a gap of at least $b/2$ in at least one of the four real standing-wave trace tests. [Shell equivalence](shell-matching.md)

## The reference geometry

Use the solid $\{|z|<1,\ \rho<F(z)\}$, with $\rho=|(x_1,x_2)|$. The even profile $F$ is positive on $(-1,1)$, and $F^2$ extends analytically past both simple pole zeros. Use four disjoint windows of radius $1/100$ centered at $z=\pm4/5$ and $z=\pm2/5$. Require the following strict bounds.

- Each window has a unique maximizer. The heights of the two maxima at absolute axial coordinate near $4/5$ lie between $3.9$ and $4.1$. The other two maxima lie between $7.9$ and $8.1$.
- Outside the windows $F<0.03$. This includes the waist levels $z=\pm1/5,\pm1/2,\pm7/10$.
- $F(\pm2/5)>7.9$.

In particular the maxima near $-4/5$ and $-2/5$ are strict records over all earlier axial heights. The reflected statement holds in the direction of decreasing $z$.

To construct the profile start with $B(z)=10^{-2}\sqrt{1-z^2}$. In each window add $(A-B(z))\phi(z)$, where $A=4$ or $8$ according to the lobe, and $\phi$ is a smooth bump supported in the window and attaining its maximum one only at the center, with strictly negative second derivative there. Use reflected bumps to keep the profile even. The resulting profile has height $A$ at the window center, a strictly negative second derivative there and a strict height margin outside every smaller window. Dividing by $\sqrt{1-z^2}$ gives a positive smooth even function on $[-1,1]$, constant near the endpoints. Approximate it by an even polynomial $P$ in $C^3[-1,1]$. One can approximate the third derivative uniformly, integrate back with matching initial data, and symmetrize. Each maximum persists uniquely by strict concavity in a smaller window and its height margin outside that smaller window.

Let $\beta=\sqrt2$. For sufficiently small positive $\eta$ set
\[
   F(z)=\sqrt{1-z^2}\left[P(z)+\eta^5
      \sum_{t\in\{-2/5,\,2/5\}}\big((z-t)^2+\eta^2\big)^\beta\right].
                                                                    \tag{1}
\]
Use the positive real branches. The bracket converges to $P$ in $C^3[-1,1]$ as $\eta\downarrow0$. Through three derivatives the possible singular powers are bounded by $O(\eta^{2\beta-6})$ on that interval, which suffices after multiplying by $\eta^5$. Thus (1) retains the inequalities and the unique maxima. Squaring removes the pole square root and gives a positive analytic squared radius in the open interval, with simple zeros at the endpoints. The defining equation $\rho^2-F(z)^2=0$ gives a regular analytic wall at the poles as well. The closed solid is filled by horizontal disks and its exterior is connected.

## Star centers and separated backward rays

Let $L\subseteq\overline O_*$ be compact and star-shaped about $c\in L$. Choose a horizontal unit vector $e$ with $e\cdot c\ge0$. If a waist level $w$ lies between $c_z$ and $y_z$ for $y\in L$, the segment $[c,y]$ reaches that waist at the fraction $\lambda=|c_z-w|/|c_z-y_z|$ from $c$. When $|c_z-w|\ge1/10$, the bound $c_z,y_z\in[-1,1]$ gives $\lambda\ge1/20$. The projection on $e$ of the waist intersection is at least $\lambda(e\cdot y)$. It follows that no such $y$ can satisfy $e\cdot y\ge3$, since even $3/20$ exceeds the waist radius $0.03$. This estimate applies also to any Hausdorff limit of inner closures. After taking a subsequence, the centers converge to $c\in L$, and the segment property passes to the limit.

For the high-frequency argument take first $d_z\ge0$. Write $d_T=d-d_z e_z$. Choose horizontal $e$ perpendicular to $d_T$ with sign giving $e\cdot c\ge0$. If $c_z\ge -3/5$, choose $p=(F(z_p)e,z_p)$ at the maximum near $-4/5$, and use waist $w=-7/10$. If $c_z<-3/5$, choose the maximum near $-2/5$ and use $w=-1/2$. The star-center estimate excludes $p$ from $L$ in either case. Its outward normal is $e$, so $d$ is tangent at $p$. The backward point $p-sd$ has height $z_p-sd_z$ and horizontal radius
\[
                            \sqrt{F(z_p)^2+s^2|d_T|^2}.
\]
If $d_z>0$ and $s>0$, the earlier-height record places the point outside the closed reference solid, also when its height has passed the pole. If $d_z=0$ and $s>0$, the horizontal radius strictly increases at the same height. For $d_z<0$, apply the same tests in the reflected axial coordinate. Only the evenness of the reference enters. The whole closed half-ray $p-\mathbb R_{\ge0}d$ misses $L$, and by compactness of $L$ their distance is positive. [Waist fractions, axial clearance and transverse-radius identity in Lean](../InverseScattering/RecordLobeClearance.lean)

For bounded frequencies a separate choice gives clearance at an irrational branch latitude. Choose $t=\pm2/5$ with sign opposite $c_z$, with either sign if $c_z=0$. Choose any horizontal unit $e$ with $e\cdot c\ge0$ and set $p=(F(t)e,t)$. For each $y$ in the closed radius-$1/100$ ball about $p$, the waist $w=\operatorname{sgn}(t)/5$ lies between $c_z$ and $y_z$ and $e\cdot y>3$. The ball is disjoint from $L$ by the star-center estimate.

## Trace and volume estimates

If the claimed gap failed, there would be smooth strictly nested $D_j\Subset O_j$ with outer normal graphs tending to $\partial O_*$ in $C^3$, frequencies $k_j>0$, unit directions $d_j$, and shell modes $v_j$ with Neumann residual tending to zero. Uniformly bounded wall area and uniformly positive wall distance from the origin give a positive lower bound on $\|\partial_\nu u_{O_j}\|_2$. For precision let $q=\partial_\nu u_{O_j}$ and let $\widetilde u_{O_j}$ equal the total field outside and zero inside. Since its Dirichlet trace is zero, $(\Delta+k_j^2)\widetilde u_{O_j}=q\,\delta_{\partial O_j}$ distributionally. The single layer $S_{k_j}q$ has the opposite distributional source for the kernel $e^{ik_j|x-y|}/(4\pi|x-y|)$. Thus $\widetilde u_{O_j}-u^{\rm inc}+S_{k_j}q$ is an entire homogeneous outgoing solution and is zero. Outside, $S_{k_j}q=-u_{O_j}^s$; inside, $S_{k_j}q=u^{\rm inc}$, at every $k_j$, including interior eigenfrequencies. Evaluation at the origin and Cauchy–Schwarz give $1\le |\partial O_j|^{1/2}\|q\|_2/(4\pi\operatorname{dist}(0,\partial O_j))$. Thus $v_j\ne0$ eventually. The containing-ball Dirichlet bound on their Rayleigh quotients puts $k_j$ uniformly away from zero.

Pass to $d_j\to d$ and $\overline D_j\to L$ in Hausdorff distance. The compact set $L$ lies in $\overline O_*$ and is star-shaped about a limiting center. The residual assumption implies
\[
                      \|u_{D_j}\|_{L^2(\partial O_j)}\longrightarrow0.    \tag{2}
\]
To check the uniformity, glue $u_{D_j}-v_j$ in the shell to $u_{D_j}-u_{O_j}$ outside. The glued field $w_j$ vanishes on the inner Dirichlet wall, is outgoing, and has a surface source equal up to sign to the outer Neumann residual $r_j$. Its trace on the outer wall is $u_{D_j}$. For compactly supported volume source $f$, the outgoing or incoming star-shaped resolvent gives fixed-box $L^2$ and gradient bounds $C k_j^{-1}\|f\|_2$ and $C\|f\|_2$ for $k_j\ge1$. In Theorem 2.5 cited below take $A=I$, $n(x)=1$, and homogeneous boundary data. The constant in (1.10) then uses the containing radius and $k_j$, with a uniform upper bound for $k_j$ bounded away from zero. Definition 2.2(i) requires a single star center. Translating to that center keeps the supports in a ball of common radius. The trace inequality below concerns the moving outer graphs in a fixed smooth atlas; zero extension through each inner Dirichlet wall preserves the $H^1$ norm. For a volume test meeting the inner wall, approximate its restriction to the exterior in $L^2$ by smooth tests compactly supported off that wall, all in a slightly larger fixed ball. The constant in the volume estimate is independent of this clearance, so duality extends to the original test. The uniform multiplicative trace inequality on the outer graphs follows by extending the inner zero-Dirichlet fields by zero and applying the one-dimensional trace along a fixed smooth tubular atlas with bounded graph area factors.

Pairing $w_j$ with an incoming resolvent volume test and using this trace inequality gives $A=\|w_j\|_2\le C k_j^{-1/2}\|r_j\|_2$ on a fixed neighborhood of the outer wall. With $R=\|r_j\|_2$ and $X=\|\gamma_j w_j\|_2$, the localized energy estimate and multiplicative trace bound then give
\[
                 X^2\le C[(1+k_j)A^2+A\sqrt{RX}]
                       \le C'[R^2+R^{3/2}X^{1/2}].
\]
Young's inequality yields $X\le C''R$. Here the cutoff is one around the outer wall, so the only source term in the energy estimate is bounded by $RX$. The same estimates apply on every compact positive band with its own fixed constant. [Star-shaped resolvent, Theorem 2.5](https://arxiv.org/pdf/1801.08095) · [Interface-source estimate](near-sphere-reflected-chords.md#a-positive-neumann-trace-distance-uniform-over-all-wavenumbers)

## Unbounded frequencies

Suppose $k_j\to\infty$. Use the separated limit half-ray and tangent point $p$. Choose a fixed smooth compact cutoff $\chi$ equal to one near $L$ and supported a positive distance from the entire half-ray. It equals one near $\overline D_j$ for large $j$. Near $p$ the scattered field equals the outgoing free volume potential of $[\Delta,1-\chi]u_{D_j}^s$, up to the sign convention for the resolvent. Indeed $(1-\chi)u_{D_j}^s$ extends by zero near $D_j$. A fixed compact lifting of the incident wave gives a homogeneous Dirichlet volume problem with a first-order commutator of $L^2$ size $O(k_j)$. The resolvent bounds yield local scattered-field $L^2=O(1)$ and gradient $L^2=O(k_j)$. Thus the cutoff source has $L^1$ norm $O(k_j)$ on its fixed transition support.

At $p$ the tangential derivative along $d$ of the dephased kernel phase for every source point $y$ is
\[
                   d\cdot\frac{p-y}{|p-y|}-1<0 .
\]
Equality would put $y$ on the excluded half-ray. On the compact transition support the derivative is bounded away from zero. Take a smooth chart about $p$ with first coordinate vector equal to $d$ at the center, and its perturbations $X_j$ on the moving outer normal graphs. On a fixed sufficiently small parameter rectangle the same derivative of $|X_j-y|-d_j\cdot X_j$ stays bounded away from zero uniformly in $j,y$. Two integrations by parts in the first coordinate against a fixed smooth compactly supported test of mass one give a bound $C k_j^{-2}$ for the averaged dephased kernel. Three uniformly bounded chart derivatives and positive source clearance suffice. The scattered average is consequently $O(k_j^{-1})$ and the equally dephased incident average is one. The chart area density is bounded below, so (2) makes the total average tend to zero, a contradiction. [Nonstationary cap test](transverse-support-frequencies.md#the-exact-test-at-a-transverse-support-point)

## Bounded frequencies and the irrational meridian loop

Pass to $k_j\to k>0$. The same incident lifting and volume estimate give uniform local $H^1$ bounds for the inner fields after zero extension. On compact subsets off $L$, interior elliptic estimates give a subsequential limit $u$ solving Helmholtz. On a fixed enclosing sphere the Cauchy data converge. The exterior Green representation therefore gives $u-e^{ikd\cdot x}$ outgoing beyond that sphere.

Choose the marked point $p=(F(t)e,t)$ whose closed radius-$1/100$ ball is disjoint from $L$. Smooth convergence of the fields near $p$, together with (2), makes $u$ vanish on the reference wall patch. On the real ball of radius $1/200$ centered at $p$, the interior Green representation over its sphere supplies a holomorphic extension to the concentric complex Euclidean ball of radius $1/600$. There $\operatorname{Re}((X-y)\cdot(X-y))>0$ for each real sphere source $y$, so the elementary Green kernel and its normal derivative use the principal square root.

In (1), start at $z=t$ and circle the simple zero $t+i\eta$ once counterclockwise on a circle of radius $\eta/4$, following an approach and return avoiding the zeros. The loop lies in $|z-t|<2\eta$ and winds around no other branch point. Each turn multiplies the chosen fractional power by $e^{2\pi i\beta}$. The remaining summand and pole square root are single-valued there. Choose $\eta$ sufficiently small in the initial construction that all the continued spatial images $X=(F(z)e,z)$ stay within complex distance $1/1000$ of $p$, for every turn about either marked zero. This choice is possible since the fixed polynomial, opposite summand, and square root have bounded complex derivatives near the two centers, and the varying power has modulus $O(\eta^{2\beta})$ uniformly in the number of turns because $\beta$ is real.

The holomorphic identity theorem carries the wall zero around each turn. On returning to $z=t$ the radius takes distinct values $A_t+B_t e^{2\pi i m\beta}$ for $m=0,1,\ldots$, where $B_t=\sqrt{1-t^2}\eta^{5+2\beta}>0$. They accumulate inside the complex horizontal disk of holomorphy. The one-variable identity theorem makes $r\mapsto u(re,t)$ zero near $p$. The zero propagates along the whole real ray $r>F(t)$, which lies outside the closed reference and hence off $L$. This contradicts unit incident modulus and outgoing decay at infinity. [Local irrational monodromy argument](irrational-outer-meridian.md#a-loop-that-produces-infinitely-many-zeros-on-a-horizontal-line)

The bounded and unbounded alternatives exhaust the failure sequences, proving the uniform gap on a common $C^3$ neighborhood. The three-dimensional scattering estimates and the complex continuation above are paper proofs.
