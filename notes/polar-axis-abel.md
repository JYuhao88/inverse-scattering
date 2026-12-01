# A polar fold forces intersection with the real axis

Consider the [Laurent reference wall](laurent-polar-fold.md) at a fixed positive wavenumber and any one real plane-wave direction. Let \(\alpha=H_*>0\) be its upper fold coordinate, with the center at the origin. Any bounded smooth sound-soft obstacle with connected exterior and the same full complex far field must meet the actual axis at a height **strictly above \(\alpha\)**, and also at a height strictly below \(-\alpha\). A comparison need not share the reference symmetries or be nested. In fact there is a finite set of possible upper last-contact heights, determined by the measured germ; the lower side gives another such set. The strict inequalities survive arbitrarily high shell multiplicity.

## The chord representation

Let \(f(z)=u(0,0,z)\) be the physical total field on the upper far axis. The rotational mean has this same axis germ, also for oblique incidence. Write \(z=(x+y)/2,\ v=(y-x)/2\), so the signed transverse radius is \(-iv\). Denote the resulting ungauged averaged field by \(U(x,y)\). Near the far diagonal,
\[
 U(x,y)=\frac{1}{2\pi}\int_0^{2\pi}
       e^{kv\sin\theta} f(z+v\cos\theta)\,d\theta .
 \tag{1}
\]
Indeed the circular mean of \(e^{kh} f(z+t)\) in the real \((t,h)\)-plane obeys
\(U_{vv}+v^{-1}U_v=(\partial_z^2+k^2)U\). Integrate the angular second derivative of the polar Laplacian over a period. Its mean at \(v=0\) is \(f(z)\), and this mean is even and analytic in \(v\). These data uniquely give its Taylor coefficients from the equation. The regular rotational mean of the actual Helmholtz field at radius \(-iv\) has the same equation and data, proving (1) initially. Wherever \(f\) continues holomorphically along the whole real chord, the circle integral provides its continuation, including a neighborhood of the chord parameters by compactness. For \(x<y\), pairing the two signs of \(\sin\theta\) gives
\[
 U(x,y)=\frac1\pi\int_x^y
 \frac{\cosh(k\sqrt{(s-x)(y-s)})\,f(s)}
      {\sqrt{(s-x)(y-s)}}\,ds .
 \tag{2}
\]

There is a direct proof of the strict intersection. If the comparison misses the open upper axis above \(\alpha\), its exterior field supplies an analytic \(f\) on \((\alpha,\infty)\). At \(\alpha\) this axial restriction has bounded right derivatives of every order, even if the endpoint is on the wall, by smooth elliptic boundary regularity for the homogeneous Dirichlet data. This uses the actual field of the comparison; its rotational mean near the far axis suffices to start (1). At any fixed sufficiently high \(Y\), all \(x\)-derivatives of the circle integral stay bounded as \(x\downarrow\alpha\): the arguments of \(f\) stay in \([\alpha,Y]\) and the angle-dependent chain factors are bounded. Continuation from the far diagonal identifies this with the incoming fold slice on \(\alpha<x<Y\). An analytic series in \(\sqrt{x-\alpha}\) with a nonzero odd term has an unbounded derivative of finite order there. The fold theorem gives just such a term. This contradiction already proves the strict inequality. Reflect the reference and incident direction to obtain the lower-axis result.

## Recovering a logarithmic derivative on the axis

The following inversion locates the first singularity in the actual axis germ and gives the strength and order needed to count its zeros. Fix \(Y\) sufficiently large for the fold theorem and on the incoming slice write \(U(x)=U(x,Y)\). It is analytic along \((\alpha,Y]\), using the regular physical field at the upper end. At the lower end the square-root gauge \(\sqrt{Y-x}\) is analytic and nonzero. Thus for one \(m\ge0\), \(D\ne0\), and analytic functions \(A,B\) near \(\alpha\),
\[
 U(x)=A(x)+(x-\alpha)^{m+1/2}B(x),\qquad B(\alpha)=D .
\]
Define
\[
 g(s)=f(s)/\sqrt{Y-s},\qquad
 T(w)=\int_w^Y\frac{U(x)}{\sqrt{x-w}}\,dx .
\]
Start with \(w\) close enough to \(Y\) for the actual axis data in (2). Fubini is valid there since \(f\) is bounded and the endpoint powers are integrable. Substituting \(x=w+(s-w)t\) in the inner integral after interchanging integration order gives
\[
 T(w)=\int_w^Y K(w,s)g(s)\,ds,\qquad
 K(w,s)=\sum_{n=0}^\infty
 \frac{[k^2(s-w)(Y-s)/4]^n}{(n!)^2}.
\]
Here the arcsine moment
\(\pi^{-1}\int_0^1 t^n\,dt/\sqrt{t(1-t)}=(2n)!/[4^n(n!)^2]\)
cancels the factorial in the \(\cosh\) series. Equivalently the normalized moment is the mean of \(\sin^{2n}\theta\) on \([0,\pi]\), using \(t=\sin^2\theta\) on the half interval. [Angular coefficient in Lean](../InverseScattering/PolarAxisAngularMoment.lean). Uniform absolute convergence on compacts justifies the expansion. The entire kernel has \(K(w,w)=1\), so
\[
 g(w)=-T'(w)+\int_w^Y K_w(w,s)g(s)\,ds . \tag{3}
\]
Fix any \(\beta\) strictly inside the far-axis interval below \(Y\). The integral over \([\beta,Y]\) is analytic in \(w\), using the integrable original \(g\) at \(Y\). On every compact subinterval of \((\alpha,\beta]\), \(T\) is analytic by substituting \(x=w+(Y-w)t^2\) under its defining integral. Equation (3) now continues \(g\) uniquely to that interval. For detail, take a thin convex complex neighborhood of the interval ending at \(\beta\); on it the known forcing is analytic and the integral from \(w\) to \(\beta\) has iterates bounded by \(C^j|\beta-w|^j/j!\) on compacts. Adjacent continuations agree by uniqueness. Thus this inverse continues the measured axis germ all the way down to \(\alpha\).

On \((\alpha,\beta)\) the orders \(0,\ldots,m\) of \(T\) stay bounded as \(w\downarrow\alpha\), whereas
\[
 T^{(m+1)}(w)=-D c_m\log(w-\alpha)+O(1),\qquad
 c_m=\prod_{j=0}^m(j+\tfrac12).
\]
To see this, split the defining integral at fixed \(\beta\) and put \(x=w+t^2\) in its lower part. Differentiation of the moving upper limit gives bounded endpoint terms at \(\beta\). The first singular derivative of \(U\) is
\(U^{(m+1)}(x)=D c_m(x-\alpha)^{-1/2}+O(1)\).
The resulting kernel has exact integral
\[
 2\int_0^{\sqrt{\beta-w}}\frac{dt}{\sqrt{w-\alpha+t^2}}
 =2\log\!\big(\sqrt{\beta-w}+\sqrt{\beta-\alpha}\big)-\log(w-\alpha).
\]
[Exact kernel integral in Lean](../InverseScattering/AbelAxisIntegral.lean). For \(m=0\) the forcing in (3) grows only logarithmically. For all \(m\), it is integrable at the lower end. The Volterra resolvent on the closed triangle \(\alpha\le w\le s\le\beta\) has bounded kernel, by the same factorial iteration. It follows that \(g\) is integrable there. In \(j\) derivatives of the integral term of (3), the endpoint contributions involve derivatives of \(g\) only through order \(j-1\); its integral part stays bounded by integrability of \(g\) and smoothness of the kernel. Induction up to \(j=m\) proves boundedness of the derivatives of \(g\) of orders strictly below \(m\) and gives
\[
 \boxed{\displaystyle
 f^{(m)}(w)=\sqrt{Y-\alpha}\,D c_m\log(w-\alpha)+O(1).}
 \tag{4}
\]
All lower derivatives of \(f\) are bounded. Thus the first singularity obtained by moving the far physical axis germ down the real axis is exactly \(\alpha\). For \(m>0\) the singularity first appears in a derivative. The coefficient and order are independent of which sufficiently high slice is inverted, by uniqueness of \(f\).

For a classical shell mode the [physical endpoint theorem in Lean](../InverseScattering/PolarAxisShellTrace.lean) constructs the glued inner total field and carries its far-axis identity to an upper last contact. Given a compact-source physical Green representation, the [outgoing axis layer](../InverseScattering/PhysicalAxisGreen.lean) is real analytic on the unobstructed ray. The endpoint theorem handles either a contact already above the fold or divergence of the field value at the fold; the [higher-order endpoint theorem](../InverseScattering/PolarAxisDerivativeContact.lean) uses [line analyticity from the PDE](helmholtz-line-analytic.md) and a smooth one-sided axial representative at a boundary contact when the first divergence appears in a derivative.

## Allowed tips of a matching obstacle

Multiply \(f\) by a constant phase so that the logarithmic coefficient in (4) is positive real. Close to \(\alpha\) the \(m\)-th derivative of its real part has fixed strict sign. Repeated Rolle's theorem bounds its distinct real zeros there by \(m\); this also covers \(m=0\). [Repeated Rolle theorem in Lean](../InverseScattering/PolarAxisZeroCount.lean). At large height \(|f(z)|\to1\) along the real axis by plane-wave incidence and scattering decay. Interior analyticity then gives a finite set
\[
                Z_+(k,d)=\{s>\alpha:f(s)=0\}.
\]
Its members are candidate heights. If \(h\) is the largest height at which the closed comparison solid meets the axis, strict intersection gives \(h>\alpha\). The comparison's physical axis germ on \((h,\infty)\) agrees with \(f\) by analytic continuation from the far real axis. Its continuous Dirichlet trace at \(h\) forces \(h\in Z_+(k,d)\). There is an independent finite set for the lower last contact. The conditions apply to smooth off-axis comparisons with arbitrary shape; in particular any comparison missing the axis is excluded. A remote lobe reaching large **height** cannot replace a missing axial intersection.

Under axial incidence, for a smooth coaxial comparison at any surviving upper height the axis Taylor recurrence gives the [unique candidate nodal tip germ](axial-tip-reconstruction.md#exact-local-test-at-a-real-axis-point) when its reality and odd-order tests pass. The locally continued axis germ does give the physical field above that tip: the circle formula gives a regular analytic rotational Helmholtz germ in three dimensions there (use real physical radius by analytic continuation in \(v\)); it agrees in the upper exterior from their common axis data. A strict inner must use a height below the reference pole \(a=A+B+C\), so exclusion of every zero in \((\alpha,a)\), or rejection of each corresponding tip germ, suffices to exclude all such inners. Finiteness alone leaves this last step open.

A connected smooth wall of revolution gives a stronger geometric conclusion. Its quotient by rotations is compact, connected and Hausdorff (the rotation group is compact). Away from the axis every meridian chart gives an open interval in the quotient. At an axial wall point rotation invariance forces the normal to be axial, so the local smooth graph over a horizontal disk gives a half-interval in the quotient. Every orbit has such a neighborhood: use the height and unsigned radius to realize the compact quotient as the meridian in the closed half-plane. Hence it is a compact connected one-dimensional manifold, and has exactly two boundary points if any. The forced upper and lower contacts are therefore the only two axial wall points, both transverse to the axis. The whole closed segment from (-alpha) to (alpha) lies **inside** the open comparison obstacle, since crossing the upper tip from above enters its interior and no further wall point is met before the lower tip. This also excludes a toroidal comparison. Under axial incidence, a connected smooth comparison with the same data inherits the measured rotation symmetry: the infinitesimal rotation derivative solves Helmholtz and vanishes in the far exterior, hence everywhere in the connected exterior. If the rotation generator were transverse to an open boundary patch, invariance along its exterior-side integral curves and the zero boundary trace would give zero in an open set. Thus it is tangent and its flow preserves the wall. This proves the segment assertion in that case even without imposing rotational symmetry on the comparison in advance. [Rotational covariance and wall tangency](data-symmetry.md)

For \(A=2,B=1,C=1/100\) one has \(\alpha>2\sqrt2\), since \(A/s+Bs\ge2\sqrt{AB}\), the minimum is attained, and \(C/s^3>0\). Every matching smooth inner must meet the actual axis both above \(2\sqrt2\) and below \(-2\sqrt2\), with its exact possible tip heights in the two finite measured sets. The reference pole is at \(3.01\). The [fold comparison](laurent-polar-fold.md) separately distinguishes the \(49/50\) copy, even though its two tips already clear those thresholds. Both conclusions use exact complex far fields; no reconstruction error bound is asserted.
