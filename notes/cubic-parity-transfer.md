# Cubic transfer between the two axial standing fields

Let \(D\) be a nonempty bounded smooth sound-soft solid of revolution about \(e_z\), with connected exterior and symmetry under reflection in \(z=0\). Fix \(k>0\). Write \(E,O\) for the total fields of the axial cosine and sine and \(A_E,A_O\) for their outgoing far fields. The [first derivative](mixed-parity-jet-rank.md#the-first-axial-derivative-cannot-interchange-the-scattered-parities) cannot transfer either amplitude to the other, even after multiplying by an arbitrary complex constant.

For the cubic odd polynomial \(P(s)=\alpha s+\beta s^3\), \(\beta\ne0\), the following two proposed laws are impossible when they are compatible with the incident fields:
\[
 \begin{split}
     A_O(\mu)=P(ik\mu)A_E(\mu),\qquad &P(\partial_z)\cos(kz)=\sin(kz),\\
     A_E(\mu)=P(ik\mu)A_O(\mu),\qquad &P(\partial_z)\sin(kz)=\cos(kz).
 \end{split}                                                       \tag{1}
\]
The coefficients \(\alpha,\beta\) may be complex. This holds for every such obstacle, including surfaces of revolution without axis intersections. The statement uses a single physical obstacle and therefore also applies to common standing amplitudes at a putative strictly nested match. Some inhomogeneous cases are excluded below.

## The wall equation

Consider either orientation and use \(U\) for the source total field and \(W\) for the target. Write \(J(z)\) for the target incident standing factor \(\sin(kz)\) or \(\cos(kz)\), respectively. Rellich applied to the differentiated outgoing field gives
\[
                  W=P(\partial_z)U+c_\star J .
\]
Here \(c_\star=1+k(\alpha-k^2\beta)\) in the cosine-to-sine orientation and \(c_\star=1-k(\alpha-k^2\beta)\) in the reverse orientation. Incident compatibility is precisely \(c_\star=0\). The differentiated scattered field is outgoing with the displayed angular symbol by the compact-wall representation. [Far-field differentiation and first-order wall test](mixed-parity-jet-rank.md)

On the wall put \(g=\partial_\nu U\), \(n=\nu\cdot e_z\), and \(Y=e_z-n\nu\). In the notation of the [third directional wall jet](translated-shell-correlation.md#an-explicit-third-order-opposite-parity-test), let
\[
 {\cal L}_3g=\operatorname{div}_\Gamma(K\nabla_\Gamma g)+Vg,\quad
 K=3nY\otimes Y-n^3 I,\quad
 V=n^3(H^2+|S|^2-k^2)+(\nabla_Y^\Gamma\mathrm{II})(Y,Y)
       -3n|SY|^2-3nH\,\mathrm{II}(Y,Y)-3n^2 YH .
\]
Since both total fields vanish on the wall, the necessary equation is
\[
            ({\cal L}_3+\zeta n)g=b J,\qquad
                    \zeta=\alpha/\beta,\quad b=-c_\star/\beta .      \tag{2}
\]
All coefficients of \({\cal L}_3\) are real. The geometric degeneracy \(K=O(n)\) and the reduction to one tangential dimension are both used below. The shell trace multiplicity plays no role.

The Neumann value \(g\) cannot be confined to any fixed real line in \(\mathbb C\) on an open wall patch. Otherwise a nontrivial real combination of the physical quadratures of \(U\) has both zero Dirichlet and zero Neumann data there, and boundary Cauchy uniqueness gives that combination zero throughout the exterior. The two quadratures are independent: on an exterior horizontal ray where the real standing input is nonzero, take the limit to see that the coefficient of the real quadrature would have to vanish. The imaginary quadrature cannot vanish throughout the exterior. Otherwise the scattered wave is real and outgoing, hence zero, whereas the standing input has nonzero value on some point of the wall. Such a point is the horizontal first exit from a nonnodal height through an interior point. [Physical standing-mode independence](mixed-parity-jet-rank.md#the-first-axial-derivative-cannot-interchange-the-scattered-parities)

## A half-wall identity makes the homogeneous coefficient real

Choose a real smooth cutoff \(\chi_\epsilon(n)\), zero for \(n\le0\), one for \(n\ge\epsilon\), with derivative bounded by \(C/\epsilon\). Integrate (2) against \(\chi_\epsilon(n)\bar g\) and take imaginary parts. The integration by parts on the closed smooth wall has only one potentially imaginary term from \({\cal L}_3\), where the derivative falls on \(\chi_\epsilon\). Its integrand is uniformly bounded, since \(\|K\|\le C|n|\) and \(K\nabla_\Gamma\chi_\epsilon\) is supported on \(0<n<\epsilon\). The area of this set tends to zero, so the error tends to zero. Thus
\[
 \operatorname{Im}\zeta\int_{\{n>0\}}n|g|^2\,dS
            =\operatorname{Im}\left(b\int_{\{n>0\}}J\bar g\,dS\right).
                                                                    \tag{3}
\]
There is an open wall patch with \(n>0\), by taking a highest support point of \(D\). The integral multiplying \(\operatorname{Im}\zeta\) is positive because \(g\) cannot vanish on that patch by boundary Cauchy uniqueness. In particular \(b=0\) forces \(\zeta\) real. No assumption that zero is a regular value of \(n\) is needed for the cutoff argument.

## The meridional Wronskian rules out the homogeneous law

Use arclength \(s\) on a meridian and write \(\rho(s)>0\) for cylindrical radius off the axis. The azimuthal metric coefficient is \(\rho^2\). Since \(g\) is axisymmetric, \(Y\) is meridional with squared length \(1-n^2\). Equation (2) becomes
\[
   (\rho K_m g')'+\rho(V+\zeta n)g=\rho bJ,\qquad
                            K_m=n(3-4n^2).                         \tag{4}
\]
At \(b=0\), equation (3) makes this a real equation, so the Wronskian
\[
             \rho K_m
              \bigl(\operatorname{Re}g\,(\operatorname{Im}g)'
                    -\operatorname{Im}g\,(\operatorname{Re}g)'\bigr)
\]
is constant on each interval where \(\rho>0\) and \(K_m\ne0\).

There is such an interval adjacent to a point of \(n=1\), since \(K_m=-1\) there, and a nearby point can be chosen off the axis even when the highest point is itself a pole. On a maximal such interval, an endpoint is either at the axis with \(\rho=0\) or where \(K_m=0\), unless the entire meridian is a closed smooth loop with \(K_m\ne0\). In that last case \(n\) never vanishes and has one strict sign. This is impossible on the associated closed surface component, since \(\int n\,dS=0\) by the divergence theorem for the constant vector \(e_z\). For a meridian that reaches the axis, the poles are isolated: the tangent plane of a rotationally invariant smooth surface at a fixed point is horizontal, and the implicit graph there meets the axis in just one point. Compactness also rules out an accumulation of such poles. These observations justify the endpoint alternatives for the quotient meridians. On reaching an ordinary zero of \(K_m\) or a pole, the Wronskian tends to zero since \(g\) and its surface first derivative stay bounded. Thus it is zero on the interval. Where one quadrature of \(g\) is nonzero, the other divided by it is constant locally. The two quadratures are therefore confined to a fixed real line on an open surface patch, contrary to the Cauchy argument. This proves (1).

## Some inhomogeneous laws are excluded as well

At an equatorial ring of a smooth mirror wall the normal is radial, \(n=0\), and the meridional tangent can be oriented as \(Y=e_z\). Indeed reflection fixes the outward normal at a point fixed by reflection, forcing its vertical component to be zero. Let \(\varkappa\) be the signed meridional curvature there. Reflection symmetry makes \((\nabla_Y^\Gamma\mathrm{II})(Y,Y)=0\) on that ring, so \(V=0\). At the ring \(K=0\) and \(\operatorname{div}_\Gamma K=3\varkappa Y\). These statements also follow directly from the wall coefficient formulas above.

For the sine-to-cosine orientation, if some equatorial ring has \(\varkappa=0\), (2) at that ring gives \(0=b\cos(0)=b\). The homogeneous impossibility then rules out this orientation for every complex pair \(\alpha,\beta\). For the cosine-to-sine orientation assume in addition \(\varkappa''=0\) at the ring, where the derivative is in meridian arclength. Here \(\varkappa'=0\) already by mirror symmetry. Since \(n'=0\) when \(\varkappa=0\), the first arclength derivatives of \(K\), \(\operatorname{div}_\Gamma K\), and the coefficient \(n\) vanish at the ring. The derivative of \(V\) also vanishes: its only term without a factor \(n\) is \((\nabla_Y^\Gamma\mathrm{II})(Y,Y)=(e_z\cdot\partial_s)^3\varkappa'\) on the meridian, and its derivative at the ring is \(\varkappa''\). Meridians are geodesics of the surface metric \(ds^2+\rho^2d\varphi^2\). Differentiate (2) once along the meridian. Its left side is zero and its right side is \(bk\), so again \(b=0\). A vertical cylindrical wall patch about an equatorial ring meets both of these assumptions. On any such patch all \(\partial_z\)-jets of the total Dirichlet value also vanish directly. A planar cap with a nonzero vertical normal is covered by the stronger [flat-patch test for every rational transfer](rational-parity-amplitudes.md#a-planar-wall-patch-rules-out-every-rational-quotient).

There is a further sign test when \(b\ne0\) and \(\zeta\) is real. Write \(g/b=p+iq\) with real \(p,q\). In (4), \(p\) solves the equation with right side \(\rho J\), while \(q\) solves the homogeneous equation. On any maximal nondegenerate meridian interval \(I\), whose endpoints have \(\rho K_m\to0\), Green's identity gives
\[
             \int_I \rho J q\,ds=0,\qquad
             \int_I \rho(V+\zeta n)|q|^2\,ds
                           =\int_I \rho K_m |q'|^2\,ds.             \tag{5}
\]
The first equality follows by integrating the derivative
\((\rho K_m(pq'-qp'))'=-\rho Jq\). The second follows by testing the homogeneous equation with \(q\); all endpoint terms vanish by smoothness. The real quadrature \(q\) is not identically zero on any open interval, by the Cauchy argument, so (5) excludes a one-signed nonzero \(\rho Jq\) on any such interval. It also excludes \(K_m<0\), \(V+\zeta n\ge0\) on \(I\) with strict positivity somewhere, or the reverse signs. For example on an arc \(I\) of \(n>\sqrt3/2\), one can exclude
\(\zeta\ge \sup_{I}(-V/n)\) whenever \(V+\zeta n\) is positive somewhere. These inequalities involve only wall geometry and fixed-frequency surface traces once the proposed coefficients are specified. Equation (3) supplies an additional necessary test when \(\zeta\) is complex.

The full inhomogeneous cubic law on general curved walls, and odd polynomial laws of degree five and above, are beyond this argument. At higher order the corresponding wall equation has more than two tangential derivatives, and the scalar second-order Wronskian used in (4) does not transfer directly.
