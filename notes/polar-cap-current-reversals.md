# Axial current reversals at a finite-order pole

Fix strictly nested smooth sound-soft solids of revolution with a common axis, and let \(u\) be the actual inner total field for one axial plane wave at \(k>0\). Either physical standing-wave field can be used when the two walls share a mirror plane. At equality of the two traveling far fields, the corresponding inner field vanishes on the outer wall. Interior analyticity gives a neighborhood of each outer pole on which the inner field solves Helmholtz on **both** sides. [Physical shell condition](shell-matching.md)

## A one-dimensional sign obstruction including degenerate Neumann values

Let \(b_i\) be the largest inner axial coordinate among points of \(\overline{D_i}\) on the rotation axis. If the compact inner solid misses the axis, use the entire axial line in place of \(z>b_i\). Consider any strictly enclosing smooth outer comparison with an upper axial exit at height \(b>b_i\). For example every enclosing bounded smooth solid of revolution containing a point of the axis has such an exit. A necessary condition for matching is that the axial physical current
\[
       j(z)=\operatorname{Im}\big(\overline{u(0,z)}\,\partial_z u(0,z)\big)
\]
**reverses sign at \(b\)**. In particular, nonnegativity of the actual inner axial current on \(z>b_i\) excludes all these enclosing comparisons. This test only samples the axis. An inner field may have a strong outgoing correction or off-axis backflow. The test also applies on any open interval about a specified candidate height.

Indeed let \(f=u(0,\cdot)\) and rotate its constant phase so the first nonzero axial Taylor coefficient is real. Write \(\operatorname{Re}f(b+t)=a_1t^{n_1}+O(t^{n_1+1})\) and \(\operatorname{Im}f(b+t)=a_2t^{n_2}+O(t^{n_2+1})\), where \(a_1a_2\ne0\) and \(n_2>n_1\). Both orders are finite: a real projection with identically zero axis germ has identically zero rotationally invariant Helmholtz germ by the cylindrical recurrence, and then unique continuation would give a constant phase relation for the exterior total field. The axis is parallel to the wall normal and a smooth axisymmetric Dirichlet wall gives both axial orders odd by the [pole pivot](axial-tip-reconstruction.md#exact-local-test-at-a-real-axis-point). Therefore
\[
 j(b+t)=a_1a_2(n_2-n_1)t^{n_1+n_2-1}+O(t^{n_1+n_2}),
\]
with nonzero coefficient and odd order. This argument also covers a zero of the actual Neumann trace at the pole. At an axial traveling match with a common mirror, **each** Wronskian formed from any two independent real linear combinations of the four physical standing quadratures must change sign at the same height. Indeed the preceding argument uses only independence of the two rotationally invariant exterior solutions and their common zero wall. The six pairwise Wronskians of the four original quadratures therefore give six necessary sign-changing zero lists from the same measurement.

## Normal sign reversals even on an axis-avoiding mirror wall

There is also a wall-wide test that does not require an axial pole. Suppose the candidate outer wall is connected and axisymmetric. In the common mirror class use either one of the two physical standing fields. Without a mirror, use the traveling field and assume the wall meets the axis. At a match write \(g=\partial_\nu u|_{\Gamma_o}\) for the physical outer Neumann trace, where \(\nu\) points out of the outer obstacle. For signed normal distance \(r\) at a fixed wall point, the physical inner field is smooth across the wall. The Fermi-coordinate Helmholtz equation with zero Dirichlet value gives
\[
 u(p+r\nu)=r g-\tfrac12 r^2 Hg+\tfrac16 r^3 q+O(r^4),\qquad
 q=(H^2+|S|^2-k^2)g-\Delta_\Gamma g,
\]
where \(S=D_\Gamma\nu\), \(H=\operatorname{tr}S\) and \(\Delta_\Gamma\) has nonpositive spectrum. The terms of orders one and two in \(\operatorname{Im}(\bar u\,\partial_r u)\) are real before taking the imaginary part. The cubic coefficient is \(\operatorname{Im}(\bar g q)/3\), so
\[
 J(p+r\nu)\cdot\nu=-\frac{r^3}{3}\operatorname{Im}(\bar g\Delta_\Gamma g)(p)
                                      +O(r^4).                       \tag{N}
\]
This uses only the first normal derivatives of the measured outer fields and their tangential regularity. [Fermi-coordinate boundary calculation](translated-shell-correlation.md#an-explicit-third-order-opposite-parity-test)

The real coefficient \(C=\operatorname{Im}(\bar g\Delta_\Gamma g)\) is the surface divergence of \(\operatorname{Im}(\bar g\nabla_\Gamma g)\), so has zero mean on the closed wall. It cannot vanish identically in the stated symmetry cases. If it did, along the ordinary off-axis meridian the quantity \(\rho\operatorname{Im}(\bar g\partial_s g)\) would be constant, where \(s\) is meridional arclength. The off-axis meridian is connected for a connected embedded surface of revolution: its quotient by rotations is a connected one-dimensional manifold, with an interval end at each axis point. At such an end the factor \(\rho\) forces the constant to be zero by smoothness. If instead the meridian is a circle, its mirror symmetry gives an equatorial point, where the tangent is vertical. For an even standing trace \(\partial_s g=0\) at that point, and for an odd trace \(g=0\). In either case the constant is again zero. On any open subarc where \(g\ne0\) this implies constant phase of \(g\). Such a subarc exists by boundary Cauchy uniqueness. A nonzero real quadrature selected to have zero normal derivative on that subarc would have both Cauchy traces zero on the generated open wall patch. This contradicts the exterior independence of the physical quadratures. Thus \(C\) has strict positive and negative signs on two nonempty open wall patches.

Consequently a match forces both orientations of normal-current reversal, including for a toroidal comparison with a common mirror. For example, if the actual inner standing-field current satisfies \(J(p+r\nu_o(p))\cdot\nu_o(p)\ge0\) for every \(p\in\Gamma_o\) and all sufficiently small \(r>0\), no match is possible. At a patch with \(C>0\), (N) would force the opposite sign on that side. The same test applies to a nonpositive collar and to the inner side of the candidate wall. This is a field-and-geometry condition on a prescribed thick comparison. It uses neither a small-amplitude hypothesis nor an estimate on the shell spectrum.

## The exact cap profile when the Neumann value is nonzero

Consider an outer pole \(\rho=0,z=b\) which is a strict local upper support, with the solid below its graph \(t=\phi(s)\) in \(s=\rho^2,t=z-b\). Assume the physical normal derivative there is nonzero and
\[
            \phi(s)=-\alpha s^m+O(s^{m+1}),\qquad \alpha>0,\quad m\ge1 .
\]
For example \(m=1\) is a positively curved pole. Even for a smooth candidate, the graph is analytic at such a pole under matching. Rotate the complex phase so a real quadrature has nonzero axial derivative there, and use the analytic implicit function theorem in \((s,t)\). Define the analytic quotient \(B\) by \(u=(t-\phi(s))B(s,t)\), and rotate by a constant phase so \(B(0,0)=a>0\). Let \(p\ge1\) be the first nonzero index of the imaginary wall quotient
\[
              \operatorname{Im}B(s,\phi(s))=c s^p+O(s^{p+1}),\qquad c\ne0 .
\]
The quotient on the wall differs from its physical outer normal derivative only by a positive real factor. Indeed the wall gradient of \(u\) is \(B\nabla(t-\phi(s))\). Thus \(p\) is the first nonconstant Taylor order of the phase of the actual outer Neumann trace. It is finite: if the imaginary wall quotient vanished identically, the corresponding real projection of the total field would have zero Dirichlet and Neumann data on an open wall patch. Boundary continuation makes it zero in the connected exterior. The two physical traveling quadratures are independent there, by evaluating their nonzero incident plane-wave limits at two axial phases. For a standing field its two quadratures are independent by exterior outgoing uniqueness. [Standing quadratures](uniqueness.md#axial-incidence-with-a-common-mirror-plane) · [Analytic pole jets](axial-tip-reconstruction.md)

For all sufficiently small \(h>0\), the axial physical current \(J_z=\operatorname{Im}(\overline u\,\partial_t u)\) reverses sign at exactly **\(p\) radii** in the local cap at height \(t=-h\), excluding its Dirichlet edge. At \(p-1\) of the radii, \(\rho/h\) tends to a distinct positive number determined only by \(p\). The final radius, at a different scale, obeys
\[
    \frac{\rho_{\mathrm{turn}}^2}{\rho_{\mathrm{wall}}^2}
        \longrightarrow \left(\frac{p}{p+3m}\right)^{1/m},
    \qquad \rho_{\mathrm{wall}}^2\sim(h/\alpha)^{1/m} .                  \tag{1}
\]
These are area fractions on the circular slice. In particular, when the pole phase has a nonzero first derivative in \(s\), precisely one reversal occurs. At a curved pole the limiting area fraction is \(1/4\).

## The outer scale

Put \(w=t-\phi(s)\), \(a(s,w)=B(s,w+\phi(s))\), and write \(a(s,w)=\sum_{n\ge0} a_n(s)w^n\). In the next displays the scalar \(a>0\) without arguments is the value \(a_0(0)\). For the complex field \(w a(s,w)\) the cylindrical Helmholtz equation in these coordinates is
\[
 \left[(1+4s\phi'^2)\partial_w^2-8s\phi'\partial_s\partial_w
          -4(s\phi''+\phi')\partial_w+4(s\partial_s^2+\partial_s)+k^2\right](w a)=0 .
\]
In particular, with \(D=1+4s\phi'^2\) and \(Q=s\phi''+\phi'\), the first two equations are
\[
  2D a_1=8s\phi'a_0'+4Q a_0,
  \qquad 6D a_2=16s\phi'a_1'+8Q a_1-4(s a_0''+a_0')-k^2a_0.      \tag{2}
\]
The real coefficients and the equation for \(a_1\) give \(\operatorname{ord}_0\operatorname{Im}a_1\ge p+m-1\). In the second equation the term \(-4(s\partial_s^2+\partial_s)\operatorname{Im}a_0\) has coefficient \(-4p^2 c\) at order \(p-1\). The other terms have larger order. Consequently
\[
 \begin{aligned}
 \operatorname{Im}(\bar a_0 a_1)&=-4m\alpha p a c\,s^{p+m-1}+O(s^{p+m}),\\
 2\operatorname{Im}(\bar a_0 a_2)&=-\tfrac43 p^2 a c\,s^{p-1}+O(s^p).
 \end{aligned}                                                     \tag{3}
\]

For remainder control, the coefficient of \(w^n\) in the differential equation expresses \(a_{n+2}\) as a linear combination of \(s\phi'a_{n+1}'/D\), \(Qa_{n+1}/D\), \((s a_n''+a_n')/D\), and \(a_n/D\), with real factors depending on \(n\). Thus inductively \(\operatorname{ord}_0\operatorname{Im}a_n\ge \max(0,p-\lfloor n/2\rfloor)\). Give \(s,w\) weights \(1,m\). For \(n\ge3\) the terms \(\operatorname{Im}a_n\,w^{n-1}\) have weight at least \(p+m\), because \((n-2)m-\lfloor n/2\rfloor+1\ge1\). Multiplication by the real coefficients of \(a\) introduces no lower weight, and the terms involving positive powers of \(w\) in \(\operatorname{Im}a\) multiplied by \(\partial_w\operatorname{Re}a\) have weight at least \(p+m\). It follows from (3) and the convergent analytic Taylor series that the divided current
\[
                    H(s,t)=J_z/w^2=\operatorname{Im}(\bar a\,a_w)
\]
extends across the wall and equals
\[
        -4m\alpha p a c\,s^{p+m-1}-\tfrac43 p^2 a c\,w s^{p-1}
                  + \text{terms of weighted order at least }p+m .  \tag{4}
\]
Here and below all real-analytic expressions have holomorphic continuations in the independent variables, by continuing real and imaginary components separately.

Scale \(s=(h/\alpha)^{1/m}v,t=-h\). The divided current has the locally uniform asymptotic
\[
 \frac{H((h/\alpha)^{1/m}v,-h)}{h^{1+(p-1)/m}}
     \longrightarrow \tfrac43 p a c\,\alpha^{-(p-1)/m}
                       v^{p-1}\bigl[p-(p+3m)v^m\bigr] .            \tag{5}
\]
The convergence is on compact complex \(v\)-sets. The scaled current \(J_z/h^{3+(p-1)/m}\) has the extra factor \((1-v^m)^2\) in its limit. Each of the \(m\) nonzero roots on the right of (5) is simple. For small positive \(h\), Rouché on disjoint disks gives one root near each. They are nonreal except the positive one and, for even \(m\), a negative one, since the roots lie in conjugate pairs and a simple root near a real isolated root stays real. The positive root lies in the cap, with the limit (1).

The horizontal area element is \(\pi\,ds\). If \(v_0=(p/(p+3m))^{1/m}\), the integral of the limiting signed profile across \(v\in[0,1]\) is zero. Its primitive is exactly \(v^p(1-v^m)^3\). In particular the positive and negative axial current masses in the cap have the common first equivalent
\[
       \tfrac{4\pi}{3}p|ac|\alpha^{-p/m} h^{3+p/m}
                           v_0^p(1-v_0^m)^3 .                    \tag{6}
\]
Dominated convergence follows on this bounded scaled interval. Its endpoint tends to one and the displayed profile is continuous, including at the current reversals. This gives a nonzero quantitative backflow requirement for the physical local cap, with an exact leading coefficient from the measured phase jet. [Earlier signed-cut criterion](backflow-support.md)

## The inner scale and exact count

Give \(s,w\) weights \(2,1\), corresponding to ordinary Cartesian degree. The same coefficient bounds imply that the first nonzero homogeneous Cartesian term of \(\operatorname{Im}u=w\operatorname{Im}a\) has degree \(2p+1\), with coefficient \(c\) at the monomial \(s^p t\). In fact the even powers \(w^{2j}\) in \(\operatorname{Im}a\) have coefficient order at least \(p-j\), the odd powers have at least the same order as the preceding even power, and \(w=t+O(s)\). The first homogeneous term is harmonic by the Helmholtz equation. Rotation invariance makes it a nonzero real multiple of the zonal solid harmonic
\[
             H_{2p+1}(\rho,t)=(\rho^2+t^2)^{(2p+1)/2}
                     P_{2p+1}\bigl(t/\sqrt{\rho^2+t^2}\bigr).
\]
The real quadrature starts with \(a t\). It follows by homogeneous Taylor expansion, at \(s=h^2 v,t=-h\), that \(H(h^2v,-h)/h^{2p-1}\) tends to a nonzero constant times the polynomial in \(v\) given by
\[
        [t\partial_t H_{2p+1}(\sqrt v,t)-H_{2p+1}(\sqrt v,t)]_{t=-1} .
\]
The use of \(\sqrt v\) here is only a notation for the polynomial in \(v\). Division by \(w^2/h^2\to1\) is uniform on compact complex \(v\)-sets. To count its positive roots, fix \(\rho=1\). The even polynomial \(H_{2p+1}(1,t)/t\) has exactly \(p\) positive simple roots because \(P_{2p+1}\) does, and \(t\mapsto t/\sqrt{1+t^2}\) increases from zero to one. Its derivative has exactly \(p-1\) simple positive roots by Rolle and the polynomial degree, accounting also for their negatives and the root at zero. Multiplying that derivative by \(t^2\) gives \(t\partial_t H_{2p+1}-H_{2p+1}\). Homogeneity and evenness in \(\rho\) transfer these \(p-1\) roots to the claimed polynomial at \(t=-1\). Rouché again gives precisely one simple positive root near each, with distinct limits for \(\rho/h\). [NIST Legendre zeros](https://dlmf.nist.gov/18.16.iii)

Finally (4) at \(t=0\), with \(w=-\phi(s)\), has a nonzero leading term of degree \(p+m-1\) in \(s\). For small \(h\) there are exactly that many complex zeros, counted with multiplicities, inside a fixed small disk about \(s=0\). This follows from Rouché comparing \(H(s,-h)\) and \(H(s,0)\) on the disk boundary. We accounted for all of them by the \(m\) outer-scale roots and the \(p-1\) inner-scale roots. The scales are disjoint since \(h^2=o(h^{1/m})\). Exactly \(p\) are real and positive, all lie strictly inside the small cap, and they are simple, so the real current reverses at each one.

For a proposed pole of a fixed outer wall, the predicted phase order \(p\) can be calculated from its physical direct Neumann trace. The inner physical current can independently be sampled on cap slices, since the pole and a full neighborhood have positive clearance from the inner wall. A different scaled bulk reversal, a different count of verified small-slice sign changes, or a different coefficient in (6) rejects equality under the stated hypotheses. The argument imposes no small-amplitude or shell multiplicity bound. It is local and does not rule out a candidate whose cap current agrees with all these constraints. The cap count requires a nonzero Neumann value. The axial sign-reversal condition also covers a zero Neumann value.

The [Lean profile module](../InverseScattering/PolarCapCurrent.lean) checks the flux primitive, its actual interval integral, the sign of the outer-scale profile, the cubic normal-current coefficient, and the punctured-limit sign test for an odd leading order. The Helmholtz expansion and two-scale root count are proved above.
