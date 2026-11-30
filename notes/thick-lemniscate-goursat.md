# A characteristic continuation across thick nested lemniscates

Let \(n\ge1\) be an integer, \(0<a<c\), \(L>c\), and \(\epsilon>0\). Put
\[
 P(\zeta)=c+(-1)^{n+1}\zeta^{2n},\qquad R=L+a+\epsilon .
\]
Rotate the upper halves of the following signed meridians around their common real axis:
\[
 U_i=\{|P(\zeta)|<L\},\qquad U_o=\{|P(\zeta)-a|<R\}.
\]
The two sound-soft solids have different full complex far fields for **every** \(k>0\) and **every** real plane-wave incident direction. The shift \(\epsilon\) can be arbitrarily large. Both meridians contain all the zeros of both defining polynomials. The proof continues the actual rotationally averaged inner field to a common complex intersection of the two walls and applies the [characteristic angle condition](complex-wall-intersections.md#the-local-obstruction).

## Real geometry and a complex intersection

Write \(\zeta=z+i\rho\) on the signed meridian. For each ray from the origin and either sublevel, set \(u=|\zeta|^{2n}\). The boundary equation on that ray is
\[
 u^2+2bu\cos\theta+b^2-H^2=0,
\]
where \(b=c,H=L\) or \(b=c-a,H=R\), and \(\cos\theta\) is the real part of the monomial phase. Since \(H>b>0\), there is one positive simple root, with the interior at smaller radius. The level equation is a polynomial in \(z,\rho^2\) and thus defines a smooth analytic wall after revolution. At off-axis points regularity follows since the only critical point of the defining holomorphic polynomial is zero, inside the sublevel. At axial poles the radial derivative just computed is a nonzero axial derivative. The solids and their exteriors are connected by radial paths. Radial values differ for opposite monomial phases. Central symmetry would force the center of a ball to be the origin, so neither wall is spherical. The closed inner solid lies strictly inside the outer since \(|P-a|\le L+a<R\) on \(\overline U_i\). At the zeros of one polynomial the other has modulus \(a<L\).

The inner physical wall has transverse radius at most
\[
 x_i=(c+L)^{1/(2n)}
\]
since \(|\zeta|^{2n}\le c+|P(\zeta)|\). Its upper equator is \(\zeta=i x_i\). The outer upper equator is at \(x_o=(c-a+R)^{1/(2n)}=(c+L+\epsilon)^{1/(2n)}>x_i\).

Complexify the meridian and set \(s=z+i\rho\), \(t=z-i\rho\). Its inner and outer walls satisfy respectively
\[
 P(s)P(t)=L^2,\qquad (P(s)-a)(P(t)-a)=R^2.
\]
On \(s=ix,t=-iy\) with \(x,y>c^{1/(2n)}\), put \(X=P(ix)=c-x^{2n}\) and \(Y=P(-iy)=c-y^{2n}\). An intersection requires
\[
 XY=L^2,\qquad X+Y=-2L-\frac{2(L+a)\epsilon+\epsilon^2}{a}.
\]
These equations have distinct negative roots, uniquely ordered as \(Y<-L<X<0\). Denote the corresponding coordinates by \(x_*,y_*\). Then \(x_*<x_i\) and \(y_*>x_o\). The latter also follows from the outer level relation: at \(x=x_*<x_o\) its positive \(y\) branch is strictly decreasing in \(x\) and equals \(x_o\) at \(x_o\).

Both characteristic slopes \(dt/ds\) there are positive real, and their expressions are
\[
 -\frac{P'(s)}{P'(t)}\frac{Y}{X},
 \qquad
 -\frac{P'(s)}{P'(t)}\frac{Y-a}{X-a}.
\]
Indeed \(P'(ix)=2ni x^{2n-1}\) and \(P'(-iy)=-2ni y^{2n-1}\). The slopes differ since \(a>0\) and \(X\ne Y\). To use this difference, the continued zero traces must reach the same holomorphic field germ.

## A Goursat continuation with data on a curved wall

Let \(v_{st}=Qv\) on a product of complex convex domains \(D_s\times D_t\), and let \(Q\) be holomorphic there. Suppose a branch \(t=S(s)\) of the inner complex wall is holomorphic with \(S(D_s)\subset D_t\). Take \(s_e\in D_s\) and prescribe \(v(s_e,t)=\phi(t)\) holomorphic on \(D_t\), with \(\phi(S(s_e))=0\). A unique holomorphic solution with zero trace on the wall is given by the Volterra equation
\[
 v(s,t)=\phi(t)-\phi(S(s))
 +\int_{s_e}^{s}\int_{S(s)}^{t}Q(\sigma,\tau)v(\sigma,\tau)\,d\tau\,d\sigma .
\]
Use straight integration segments. On the bounded rectangles used below the data extend past the closures, and \(Q\) is bounded there. Picard iteration converges since the \(j\)-th integral iterate, on a bounded input, is bounded by that input's supremum times
\[
 \frac{(\|Q\|_\infty\operatorname{diam}(D_t)|s-s_e|)^j}{j!}.
\]
The factorial comes from the ordered integrations in \(s\). The integrals depend holomorphically on their endpoints and the series converges on compact subsets. Differentiating first in \(t\), then in \(s\), gives the equation. At \(t=S(s)\) and \(s=s_e\) it gives the specified data. The same iterate bound proves local uniqueness for holomorphic solutions, by shrinking within the domains if needed. This construction uses actual data along a complex characteristic. General analytic reflection for an elliptic equation is nonlocal and needs a domain on which its input solution is known. [Savina, *On non-local reflection for elliptic equations of the second order in \(\mathbb R^2\)*](https://arxiv.org/abs/1009.1262)

## Seeding the continuation from the physical solution

Suppose the far fields match. By Rellich and exterior continuation, the inner total field vanishes on the outer real wall as well as its own. Average over real rotations about the common axis to get a rotation-invariant total field \(U\), still zero on both walls. It is nonzero: on the far real axis the incident average has modulus one and the scattered average decays. In any product with \(\Im s>0>\Im t\), \(\rho=(s-t)/(2i)\) has positive real part. There the holomorphic gauge \(v=\sqrt\rho\,U\) satisfies
\[
 v_{st}=\left(-\frac{k^2}{4}+\frac{1}{4(s-t)^2}\right)v .
\]
The coefficient is holomorphic on that product. The incident average is entire in \((z,\rho)\), by direct angular integration of the plane wave.

Green representation gives the outgoing single layer with density supplied by the actual inner total-field normal derivative. This representation applies at interior Dirichlet resonances as well. It gives a simple exterior seed domain. At \(s=ix,t=-iy\) with \(x,y>x_i\), take a physical source point of axial coordinate \(z_b\), radius \(\rho_b\le x_i\), and relative azimuth \(\varphi\). Its complex squared distance to the field point is
\[
 (z-z_b)^2+\rho^2+\rho_b^2-2\rho\rho_b\cos\varphi,
 \qquad z=i(x-y)/2,\quad \rho=(x+y)/2 .
\]
Its real part is at least
\[
 (x-\rho_b)(y-\rho_b)+z_b^2>0.
\]
The distance root with positive real part is the physical root at \(x=y\). On a neighborhood of any compact subrectangle of \(x,y>x_i\), the lower bound persists uniformly for all physical source points and for every real azimuth. The single layer and its rotational average give a single holomorphic continuation there, with overlapping rectangles agreeing by the same square-root choice. [Physical single-layer representation](axial-transform.md#the-axis-germ-and-its-domain-of-continuation)

The inner field also extends holomorphically across its real equator by homogeneous analytic Dirichlet regularity. This local extension and the layer continuation agree near every physical exterior point in their common real patch, and hence on the adjacent complex neighborhoods. The radius can depend on the individual field. The proof uses it only to select a characteristic seed as close to the inner wall as needed. [Local harmonic lift and analytic boundary regularity](near-tangent-analytic-walls.md#a-common-holomorphic-neighborhood-for-every-frequency)

## Reaching the same germ on both walls

On the imaginary segments, the inner Schwarz branch through the upper equator is
\[
 t=S(ix)=-i\left(c+\frac{L^2}{x^{2n}-c}\right)^{1/(2n)}
 \qquad (x>c^{1/(2n)}).
\]
The positive real root shown extends holomorphically to a thin neighborhood of any compact \(x\) interval in this range. Choose \(x_e\in(x_i,x_o)\) so close to \(x_i\) that \((i x_e,S(i x_e))\) is in the local extension at the inner equator. Take \(s_e=i x_e\). The characteristic leg \(v(s_e,-iy)\) is known through the local extension for \(y\) in a neighborhood of \(x_i\) containing \(iS(i x_e)\). For \(y>x_i\) the layer gives the leg up to and beyond \(y_*\). The two definitions glue on the overlapping interval near \(y=x_e\), including a complex neighborhood there. They provide holomorphic \(\phi(t)\) on a thin rectangle around the entire finite leg.

Take \(D_s\) around the segment from \(i x_*\) to \(i x_e\), extending slightly past both endpoints. The lower end can still have imaginary part strictly above \(c^{1/(2n)}\). Choose \(D_t\) to contain \(S(D_s)\) and a neighborhood of the full segment from \(iS(i x_e)\) to \(y_*\) in the variable \(y=it\). Such rectangles exist as \(S\) carries the imaginary center segment monotonically to this imaginary leg, and the local and layer domains provide neighborhoods past both endpoints. Use the Volterra solution on \(D_s\times D_t\). Near \((s_e,S(s_e))\) it agrees with the local extension by the zero trace on the inner graph and the shared characteristic data. It also agrees with the layer continuation around \((s_e,-iy)\) for \(x_i<y\le y_*\): along this segment their open overlap is connected after restricting to thin tubes and contains points from the initial local agreement. Thus the same germ from the physical exterior reaches the inner complex wall at \((i x_*,-i y_*)\).

On the corresponding branch of the outer wall the coordinate \(x\) runs down from \(x_o\) to \(x_*\), and \(y\) increases from \(x_o\) to \(y_*\). The branch is regular and holomorphic near that segment by the explicit positive root of
\[
 y^{2n}=c-a+\frac{R^2}{x^{2n}-(c-a)}.
\]
The actual inner field has zero trace on the real outer meridian near its equator. Its layer continuation therefore has zero trace along the outer complex branch from \(x_o\) to \(x_e\), with both characteristic endpoints in the exterior seed domain. Near \(x=x_e\) this continuation agrees with the Volterra solution, and the remaining branch through \(x_*\) lies in its product domain. The identity theorem gives the same zero trace at the complex intersection. The field germ there is nonzero as a holomorphic germ, since the joined open domains carry the continuation of a nonzero physical field.

The unequal positive characteristic slopes at that point contradict the root-of-unity condition for two zero branches of \(v\). This establishes the exclusion for arbitrary \(\epsilon>0\) in the displayed family. In more general geometries the method requires a holomorphic inner Schwarz branch, a reachable full characteristic leg, and an outer path on the same continuation. Local reflection alone supplies only a germ near the real boundary.
