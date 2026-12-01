# Several analytic spikes force separated tip visits

Let $e_1,\ldots,e_J$ be distinct real unit vectors, $J\ge2$, and define a smooth connected sound-soft radial solid $D_n$ by
\[
 R_n(\omega)=1+\sum_{j=1}^J\exp[n(\omega\cdot e_j-1)] .
\]
Write $\delta=\min_{j\ne l}(1-e_j\cdot e_l)>0$ and $\eta=(J-1)e^{-n\delta/4}$. Assume $n\ge\max(6,12/\delta)$ and $\eta\le1/n^2$. If a smooth bounded sound-soft obstacle $C$ with connected exterior is strictly contained in $D_n$, in the sense $\overline C\subset D_n$, then equality of the full far fields for any one plane wave with $k>0$ implies
\[
   \partial C\cap B_{8/n}(2e_j)\ne\varnothing
       \qquad (1\le j\le J).
\]
For every tip and every real unit $h\perp e_j$ such that $(d\cdot e_j,d\cdot h)\ne(0,0)$, a characteristic circle associated with that meridian meets the actual boundary in the indicated ball. The point can depend on the meridian. The conclusion does not require inner symmetry or a bound on the wavenumber.

## The complex radius on the stem

Fix $j$ and such a meridian. Starting at the real outer tip on this ray, continue the meridian as
\[
 X(t)=R(t)(\cosh t\,e_j+i\sinh t\,h),\qquad
 R(t)=1+\sum_l \exp\{n[\cosh t\,(e_j\cdot e_l)+i\sinh t\,(h\cdot e_l)-1]\}.
\]
As in the [single-tip proof](polar-spike-tip-access.md), the real arc $t=i\alpha$ supplies the zero-trace holomorphic germ of the physical inner field, by strict separation and Rellich uniqueness. Suppose every squared distance $(X(t)-y)\cdot(X(t)-y)$ to $y\in\partial C$ were nonzero for real $t>0$. The compact-path square-root continuation in that proof then carries the wall identity along the whole stem.

Put $\mu=\cosh t$, $\sinh t=\sqrt{\mu^2-1}\sim\mu$ in the right half-plane. For $\mu=s+i v/n$ and $|v|\le\pi$ with $s\to+\infty$, the $j$-th exponential has modulus $e^{n(s-1)}$. Every other exponential divided by this one has modulus $O(e^{-n\delta s})$, uniformly in the bounded shift. Indeed the real part of $i\sqrt{\mu^2-1}$ stays bounded on that strip. Thus
\[
    R(s+i v/n)=e^{n(s-1)+iv}(1+o(1)),
     \qquad (X-y)^2/R^2=1+O(s/|R|),
\]
where the last squared expression uses the complex bilinear dot product and the estimate is uniform in wall sources. All roots continue on the large vertical segment to $s+i\theta/n$. Choose $\theta$ with $-\operatorname{Im}(e^{i\theta}(d\cdot e_j+i\,d\cdot h))>0$. The incident modulus there is at least $\exp(cks|R|)$ for some $c>0$, while any continuation of the physical layer is bounded by $O(e^{2k|R|}/|R|)$ with a constant depending on the fixed density. Contradiction gives a real stem parameter $t>0$ and a physical source $y\in\partial C$ with squared distance zero. The argument only uses a one-variable path and uniform compact-source separation before the hit.

## Locating every hit

On the real stem write $R=A+iB$ and $R_0=1+e^{n(\cosh t-1)}$. The sum of other terms has modulus at most $\eta e^{n(\cosh t-1)}$, so $A\ge(1-\eta)R_0>0$. The real and imaginary parts of $X$ are
\[
      P=A\cosh t\,e_j-B\sinh t\,h,\qquad
      V=B\cosh t\,e_j+A\sinh t\,h .
\]
The characteristic circle is $|y-P|=|V|$, $(y-P)\cdot V=0$. Its minimum $e_j$-height is exactly
\[
      P\cdot e_j-\sqrt{|V|^2-(V\cdot e_j)^2}=A e^{-t}.
\]
Hence for every circle hit $z=y\cdot e_j>2(1-\eta)e^{-1/n}\ge 2-2/n-2/n^2$ by the single-tip estimate for $R_0 e^{-t}$.

At every real direction, choose a nearest tip in Euclidean distance on the sphere. All other tips are at distance at least half the minimum separation of the tips by the triangle inequality, so $R_n\le2+\eta$. Write $r=|y|$. Then $r>1$, $r-z<2/n+3/n^2$ and $1-z/r<3/n\le\delta/4$. The same half-separation argument now applies with the particular tip $e_j$: every other exponent contributes at most the corresponding summand of $\eta$ at direction $y/r$. The physical radial bound yields
\[
 e^{n(z/r-1)}>r-1-\eta>1-3/n,\qquad
 1-z/r<-\frac1n\log(1-3/n)\le6/n^2.
\]
The elementary logarithm bound here uses $3/n\le1/2$. Since $|r-2|<3/n$ and $r<2+1/n^2$, it follows that
\[
 |y-2e_j|^2=(r-2)^2+4r(1-z/r)
 <\frac{9+24(2+1/n^2)}{n^2}<\frac{64}{n^2}.
\]
The source point belongs to the appropriate characteristic circle. Although that circle lies in a plane perpendicular to $V$, that plane generally differs from the meridional plane of the complex path.

## Two orthogonal tips exclude every strictly contained convex comparator

Take $J=2$ and $e_1\cdot e_2=0$. For every $n\ge200$ the preceding hypotheses hold. Indeed $n^2e^{-n/4}$ decreases for $n\ge200$ and $200^2e^{-50}<1$ by the fourth exponential series term alone. The forced points $y_1,y_2$ have midpoint within $8/n\le1/25$ of $e_1+e_2$. Every $m$ in that midpoint ball satisfies
\[
 |m|>\sqrt2-1/25>137/100,\qquad
 \frac{m\cdot e_j}{|m|}<\frac{104}{137}<\frac{19}{25}
 \quad(j=1,2).
\]
Thus the radial wall there has radius below $1+2e^{-48}<101/100$. The midpoint belongs to $\overline C$ if $C$ is convex, while it lies outside $\overline D_n$, a contradiction. Accordingly every member of this explicit family for $n\ge200$ is distinguished from all its strictly contained smooth convex comparators at every positive frequency and every incident direction. For a union of convex components the argument only prevents one component from meeting both forced tip balls. It does not exclude a comparison with separate components supplying the two hits.

There is also a version without any assumed inclusion, uniform on each fixed compact positive frequency band. The closed radial solids tend in Hausdorff distance to $\overline B_1\cup[0,2e_1]\cup[0,2e_2]$. Indeed the core and both segments are included for every $n$; along a sequence staying angularly separated from the two tips the exponentials tend uniformly to zero, and everywhere $R_n\le2+\eta\to2$. The [finite-tree confinement theorem](arbitrary-ball-core-and-thin-branches.md) then puts every hypothetical smooth equal-data comparator inside $D_n$ for all sufficiently large $n$ on the chosen band, with the threshold allowed to depend on that band. The reference is nonconvex by the same midpoint test applied to $2e_1,2e_2$, so a convex candidate differs from it. The [nested touching theorem](touching-nodal-boundaries.md) upgrades inclusion to strict containment. The all-frequency strictly contained exclusion now applies. Thus on each compact positive band every sufficiently thin two-spike reference is distinguished from every smooth bounded convex comparison anywhere in space. The finite-tree step gives no uniform threshold over unbounded frequencies.
