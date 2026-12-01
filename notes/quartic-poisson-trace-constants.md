# Explicit Poisson and area constants for the quartic return test

Let \(I\) be a bounded smooth convex test domain in \(\mathbb R^3\), with \(\lambda=\lambda_2(I)>k^2>0\) for the full Dirichlet spectrum. Use the setting of the [return-trace inequality](return-boundary-trace.md): \(W\) is a component of \(I\setminus\overline C\) for an actual smooth sound-soft comparison \(C\) with connected exterior \(X_C\), and \(V\Subset W\) is nonempty and open. The physical total \(U\) is for one traveling plane wave. Choose a unit phase \(\xi\in\mathbb C\) with \(\int_V v=0\), where \(v=\operatorname{Re}(\xi U)\). Set
\[
 \begin{gathered}
 a=\min(\|v_+\|_{L^2(V)},\|v_-\|_{L^2(V)})>0,\qquad
 d=\operatorname{dist}(\overline V,\partial I),\qquad L=\operatorname{diam}(I),\\
 F=\{x\in\partial W\cap\partial I\cap X_C:U(x)\ne0\},\qquad
 P_*=\frac{((50\pi/33)L^{3/5})^{5/6}}{2\pi}.
 \end{gathered}
\]
With all norms and areas in Euclidean measure, an explicit version of the actual \(L^1\) trace bound is
\[
 \int_F|v|\,dS\ \ge\
 \frac{a}{\dfrac{|V|^{1/2}}{2\pi d^2}
       +\dfrac4{\sqrt3} k^2 P_*\dfrac{\sqrt{\lambda}}{\lambda-k^2}} .                     \tag{1}
\]
The field enters through \(a\) and the choice of \(V\). No upper amplitude bound on the return arc or its chamber enters (1).

## Convex Poisson bound

Write \(G_I\) for the positive Dirichlet Green function of \(-\Delta\). At \(y\in\partial I\), let \(H_y\) be the interior supporting half-space with outward normal \(\nu(y)\); convexity gives \(I\subset H_y\). For fixed \(x\in I\), \(G_{H_y}(x,\cdot)-G_I(x,\cdot)\) is harmonic in \(I\) after cancellation of their common pole at \(x\). Its boundary value is nonnegative and is zero at \(y\). The maximum principle and the derivative into \(I\) at \(y\) therefore give
\[
 0\le P_I(x,y)=-\partial_{\nu_y}G_I(x,y)
 \le \frac{(y-x)\cdot\nu(y)}{2\pi |x-y|^3}
 \le\frac1{2\pi|x-y|^2}.
\]
The middle expression follows by reflecting \(x\) in the support plane in the Newtonian kernel \(1/(4\pi|x-y|)\) and differentiating their difference at the plane. The estimate uses the normal derivative only at the common smooth boundary point, where both Green functions are smooth up to the boundary away from \(x\).

It follows that a nonnegative smooth boundary datum \(f\) and its harmonic extension \(h\) satisfy
\[
 \|h\|_{L^{6/5}(I)}\le P_*\|f\|_{L^1(\partial I)},\qquad
 \sup_V h\le \frac{\|f\|_{L^1(\partial I)}}{2\pi d^2}.                 \tag{2}
\]
Indeed, \(I\subseteq B_L(y)\) up to its boundary. The last kernel bound gives \(\int_{B_L(y)} |x-y|^{-12/5}dx=(20\pi/3)L^{3/5}\) and hence the simpler constant \(((20\pi/3)L^{3/5})^{5/6}/(2\pi)\). For \(P_*\), keep the normal factor from the middle bound and integrate only the supporting hemisphere. In polar coordinates about \(y\) this kernel is \((2\pi)^{-1}r^{-2}\mu\), with \(0\le\mu\le1\) the cosine relative to the inward normal. The angular integral of \(\mu^{6/5}\) is \(2\pi\int_0^1\mu^{6/5}d\mu=10\pi/11\). The radial integral is \((5/3)L^{3/5}\), giving \((50\pi/33)L^{3/5}\) before taking the \(5/6\) power and dividing by \(2\pi\). Apply Minkowski to the harmonic extension. The pointwise bound on \(V\) uses the actual minimum distance \(d\).

## An elementary Sobolev constant \(4/\sqrt3\)

For real compactly supported \(w\in C^1(\mathbb R^3)\), put \(g_i(x_{\widehat i})=\int_{\mathbb R}|\partial_iw(x)|\,dx_i\). The fundamental theorem of calculus gives \(|w(x)|\le g_i(x_{\widehat i})\) for each \(i\). Integration of \(|w|^{3/2}\le(g_1g_2g_3)^{1/2}\) gives
\[
 \int_{\mathbb R^3}|w|^{3/2}
       \le \left(\prod_{i=1}^3\|\partial_i w\|_{L^1}\right)^{1/2}.
\]
For the right-hand bound first apply Cauchy–Schwarz in \(x_1\) to \(g_2(x_1,x_3)^{1/2}g_3(x_1,x_2)^{1/2}\); integrate the remaining \(g_1^{1/2}\) times the two one-variable factors by Cauchy–Schwarz in \((x_2,x_3)\). Taking the \(2/3\) power and applying the arithmetic-geometric mean inequality gives \(\|w\|_{3/2}\le\frac13\sum_i\|\partial_i w\|_1\le \|\nabla w\|_1/\sqrt3\). The last bound follows by pointwise Cauchy–Schwarz. Apply this to \(w=|z|^4\) and use Hölder to get \(\|z\|_6^4\le(4/\sqrt3)\|z\|_6^3\|\nabla z\|_2\). Thus \(\|z\|_6\le(4/\sqrt3)\|\nabla z\|_2\), including zero-extended \(z\in H^1_0(W)\) by smooth approximation and the same estimate on differences. The simpler constant \(4\) is valid as well.

For completeness, put \(f_0=|v|\) on \(\partial W\cap\partial I\cap X_C\) and zero on the rest of \(\partial I\). It is continuous because the adjoining component is locally constant on \(\partial I\cap X_C\), and the field has zero trace on \(\partial C\). Approximate \(f_0\) from above by nonnegative smooth data \(f\) uniformly. For the harmonic extension \(h\), the fields \(z_\pm=(\pm v-h)_+\) have disjoint supports up to their zero values and vanish on \(\partial W\). They lie in \(H^1_0(W)\): their positive-level truncations are supported compactly inside \(W\) and converge by the Sobolev chain rule. If both fields are nonzero, min–max on their zero extensions to \(I\) gives one of them, \(z\), with \(\|\nabla z\|_2^2\ge\lambda\|z\|_2^2\), since both their mass and gradient cross terms vanish. Testing the Helmholtz and harmonic equations with that \(z\) gives
\[
 (1-k^2/\lambda)\|\nabla z\|_2^2
 \le k^2\int_W h z \le (4/\sqrt3)k^2\|h\|_{6/5}\|\nabla z\|_2 .
\]
Thus \(\|z\|_2\le(4/\sqrt3)k^2\sqrt{\lambda}\|h\|_{6/5}/(\lambda-k^2)\). If either \(z_\pm\) is zero, choose that sign and use the same bound. For the chosen sign, \((\pm v)_+\le z+h\) on \(V\), so \(a\le\|z\|_2+|V|^{1/2}\sup_V h\). Insert (2) and let \(f\) approach \(f_0\) to obtain (1), including irregular \(W\).

## Convex area growth and the layer estimate

For any ball \(B_R(y)\) and direction \(\omega\), the area formula for orthogonal projection of \(\partial I\cap B_R(y)\) onto \(\omega^\perp\) gives
\[
             \int_{\partial I\cap B_R(y)}|\nu(x)\cdot\omega|\,dS_x
                    \le 2\pi R^2 .
\]
Each projection fiber is a line and meets a convex solid in an interval, with at most two transverse boundary points. Tangent portions have zero projection Jacobian and do not contribute. The projected set lies in a disk of radius \(R\). Averaging over the unit sphere and using \(\int_{S^2}|\nu\cdot\omega|\,d\omega=2\pi\) shows
\[
          \mathcal H^2(\partial I\cap B_R(y))\le4\pi R^2 .
\]
Hence one may take \(L_I=4\pi\) in the return-area estimate, and \(|\partial I|\le4\pi R_0^2\) whenever \(I\) fits in a ball of radius \(R_0\) (or use \(R\downarrow R_0\)). In particular let \(A=\mathcal H^2(F)\), and \(G\) be any upper bound on the \(L^1(\partial C)\) norm of the physical total Neumann trace of the comparison. The negative sound-soft single-layer formula, its free kernel modulus \(1/(4\pi|x-y|)\) on real space and the layer-cake estimate on \(F\) give
\[
 \int_F|v|\,dS\ \le A+\frac{G}{\sqrt\pi}\sqrt A .
\]
Indeed \(\int_F|x-y|^{-1}dS_x\le\int_0^\infty\min(A,4\pi/t^2)\,dt=4\sqrt{\pi A}\). For any lower bound \(c_V\) from (1), this gives
\[
             A\ge
 \left(\frac{2c_V}{\sqrt{G^2/\pi+4c_V}+G/\sqrt\pi}\right)^2.
\]
A finite \(G\) always exists for a fixed smooth comparison. This area conclusion is uniform for a family only if one supplies a common \(G\) and a common positive \(c_V\).

## Explicit numbers for the prescribed inner quartic at six

Here \(r=|x|\), \(z=x_3\) and \(I=\{r^2+r+z<1\}\) is convex as a sublevel of a convex function. Set \(b=-e_3/3\). On the wall,
\[
 |x-b|^2=\frac49+\frac{(r-1)^2}{3},\qquad \sqrt2-1\le r\le1 .
\]
Therefore \(\overline I\subset B_{\beta}(b)\) with \(\beta=14951/20000\). For an exact comparison use \(1414213/10^6<\sqrt2<2\) and
\[
 \beta^2-\left(\frac49+\frac{(2-1414213/10^6)^2}{3}\right)
                  =\frac{39794393}{9000000000000}>0.
\]
The wall maximal distance bound implies the bound on the whole solid since \(b\) is interior and a nonconstant radial distance has no local maximum in the interior. Consequently \(L\le2\beta<3/2\).

One can use the spectral lower bound
\[
 \lambda_2(I)>
   \left(\frac{22467/5000}{14951/20000}\right)^2
   =\frac{8076257424}{223532401}>36+\frac{13}{100}.
\]
To check it, put \(t_0=22467/5000\). The numerator \(j_1(t)t^2=\sin t-t\cos t\) has derivative \(t\sin t\); \(3<\pi<4\) puts \(t_0\) between \(\pi\) and \(3\pi/2\). The numerator increases from zero on \((0,\pi)\) and decreases on \((\pi,t_0]\). At \(t_0\) it is positive: in its alternating expansion the magnitudes \(2m t_0^{2m+1}/(2m+1)!\) decrease after \(m=2\), since the ratio is \(t_0^2/[2m(2m+3)]\). The sum through \(m=10\) is a rational lower bound exceeding \(1/30000\). Thus no degree-one spherical Dirichlet root occurs through \(t_0\). Higher degrees only increase the radial potential \(\ell(\ell+1)/r^2\) after multiplying the mode by \(r\). The second radial degree-zero root is \(2\pi>t_0\), so at most one ball eigenvalue lies at or below \((t_0/\beta)^2\). Dirichlet domain monotonicity finishes the claim. [Spherical Bessel formulas and the shifted-ball calculation](quartic-inner-unrestricted-at-six.md#shifted-balls-and-the-two-spectral-bounds)

The rational lower sum can be checked by integer division. Let
\[
 D_m=5000^{2m+1}(2m+1)!,\qquad N_m=(-1)^{m+1}10^8 (2m)22467^{2m+1}.
\]
The integer quotients \(b_m\), determined by \(b_mD_m\le N_m<(b_m+1)D_m\), are:
\[
\begin{array}{c|rrrrr}
m&1&2&3&4&5\\
b_m&3024154592&-6105962745&4402975620&-1646276137&377720166\\
m&6&7&8&9&10\\
b_m&-58664718&6580435&-558249&37076&-1981
\end{array}
\]
Their sum is \(4059\), so the signed partial sum is at least \(4059/10^8>1/30000\). The comparison follows directly from the displayed integers, without a numerical sine or cosine evaluation.

The rational partial sum and other exact numerical comparisons can be reproduced with:
~~~python
from fractions import Fraction as Q
from math import factorial

b = Q(14951, 20000)
t = Q(22467, 5000)
assert Q(1414213, 10**6)**2 < 2
assert b*b > Q(4, 9) + (2 - Q(1414213, 10**6))**2/3
assert sum((-1)**(m+1)*2*m*t**(2*m+1)/factorial(2*m+1)
           for m in range(1, 11)) > Q(1, 30000)
assert (t/b)**2 - 36 > Q(13, 100)
assert 144*(t/b)/((t/b)**2 - 36) < 6651
assert Q(20, 3)**5 * Q(3, 2)**3 / (64*3) < Q(5, 2)**6
assert Q(50, 33)**5 * (2*b)**3 / (64*3) < Q(18, 25)**6
assert Q(433, 250)**2 < 3
assert 6651*Q(18, 25)/Q(433, 250) < 2765
~~~
The sixth-power comparison and \(\pi>3\) give \(P_*<18/25\), or \(5/2\) for the simpler full-ball bound. The function \(\sqrt\lambda/(\lambda-36)=1/(\sqrt\lambda-36/\sqrt\lambda)\) is decreasing for \(\lambda>36\). Thus at \(k=6\) the second denominator term of (1) is less than \(6651(18/25)/(433/250)<2765\), or \(16628\) when using the simpler constants. A directly usable bound for this quartic is
\[
                  c_V=\frac{a}{|V|^{1/2}/(2\pi d^2)+2765},
 \qquad \int_F |v|\,dS\ge c_V,\qquad L_I\le4\pi .
\]
All geometry and spectral constants are explicit. The remaining inputs \(V,a\) come from the actual continued field, and \(G\) is needed only for the area consequence.

The revised native Danus proof-text review verifies the general Poisson and area bounds and the exact rational quartic constants. The original review requested explicit Euclidean coordinates and a written arithmetic certificate, both supplied in the revised proof. [Native fact](../experiments/danus/single-wave-uniqueness/quartic-poisson-trace-constants-review/ea232311c9321ba6.md) · [Accepted review](../experiments/danus/single-wave-uniqueness/quartic-poisson-trace-constants-review/receipt.json) · [Original review](../experiments/danus/single-wave-uniqueness/quartic-poisson-trace-constants-review/original/receipt.json)
