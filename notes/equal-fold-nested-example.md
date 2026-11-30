# Strictly nested analytic walls with the same first fold and a flat tail gap

Let \(h_*=\sqrt{2/3}\), \(A=h_*^2\), and
\[
 P_0(h)=(1+h^2)(1+h^4/4),\qquad F_0(h)=\sqrt{P_0(h)},\qquad
 \alpha=F_0(h_*)-h_*=2\sqrt6/9 .
\]
The [base folded polynomial wall](folded-polynomial-meridian.md#the-two-branches) has a nondegenerate minimum at \(h_*\) in the first characteristic coordinate \(x=F_0(h)-h\). For all sufficiently small \(\epsilon>0\) there is a real analytic choice of \(\delta=\delta(\epsilon)\) such that the profile
\[
 F_\epsilon(h)^2=P_0(h)+[\epsilon(A-h^2)+\delta(\epsilon)]e^{-h^2}
\]
gives a smooth real analytic body strictly enclosing the base body, with exactly the same fold abscissa \(\alpha\) and a different fold height. At common large transverse radius \(T\) its returning inverse height \(l_\epsilon(T)\) is strictly higher than \(l_0(T)\), even though the positive gap is \(O_N(T^{-N})\) for every \(N\). The two bodies have different full complex far fields for one axial plane wave at every \(k>0\), by the [first-derivative wave comparison](adiabatic-fold-tail.md).

## Holding the fold fixed

Temporarily treat \(\delta\) as independent and write \(x_{\epsilon,\delta}(h)=F_{\epsilon,\delta}(h)-h\). Impose the two equations
\[
 x_{\epsilon,\delta}(h)=\alpha,\qquad
 \partial_h x_{\epsilon,\delta}(h)=0.
\]
At \((\epsilon,\delta,h)=(0,0,h_*)\) the Jacobian in \((\delta,h)\) is triangular with diagonal entries \(e^{-A}/(2F_0(h_*))\) and \(F_0''(h_*)\), both positive. The analytic implicit function theorem gives \(\delta(\epsilon)\), \(h_\epsilon\) near zero. Since the perturbation proportional to \(\epsilon\) vanishes at \(h_*\),
\[
 \delta'(0)=0,\qquad
 h_\epsilon'\big|_{\epsilon=0}
   =\frac{h_*e^{-A}}{F_0(h_*)F_0''(h_*)}>0.
\]
In fact \(F_0''(h_*)=8/(3F_0(h_*))\), giving \(h_\epsilon'|_0=(3/8)h_*e^{-A}\). Differentiating the first equation again, its pure \(\epsilon\) second derivative at fixed \(h_*,\delta=0\) is zero, and hence
\[
 \delta''(0)=
 \frac{F_0''(h_*)(h_\epsilon'|_0)^2}{e^{-A}/(2F_0(h_*))}
 =\tfrac12 e^{-A}.
\]
In particular \(\delta(\epsilon)=\tfrac14 e^{-A}\epsilon^2+O(\epsilon^3)>0\) for small nonzero \(\epsilon\). The second characteristic coordinate at the perturbed fold is \(\alpha+2h_\epsilon\), which strictly increases for small positive \(\epsilon\).

For small \(\epsilon\), the expression under the square root stays uniformly positive on the whole real \(h\) axis, since \(P_0\ge1\) and the Gaussian perturbation is uniformly small. The difference \(F_\epsilon-F_0\) and each of its fixed-order derivatives decrease faster than any power at infinity and are uniformly \(O(\epsilon)\) on the real axis. This follows by writing
\[
 F_\epsilon=F_0\sqrt{1+\frac{[\epsilon(A-h^2)+\delta(\epsilon)]e^{-h^2}}{P_0(h)}}
\]
and differentiating, using \(P_0\ge1\) and the polynomial growth of the derivatives of \(F_0\) and \(1/P_0\). The base has \(F_0''>0\) on \([0,\infty)\) and \(F_0''(h)\sim3h\); its second derivative therefore has a strictly positive global lower bound. It follows that \(F_\epsilon''>0\) on \([0,\infty)\). Evenness gives \(F_\epsilon'(0)=0\), and \(F_\epsilon'(h)\sim(3/2)h^2\). Thus \(x(h)=F_\epsilon(h)-h\) decreases to the unique nondegenerate minimum just constructed and then increases to infinity. The ordinate \(y(h)=F_\epsilon(h)+h\) is strictly increasing.

## The physical body and the continued germ

On the real wall the squared transverse radius is
\[
 G_\epsilon(z)=(1-z^2)(1+z^4/4)
       +[\epsilon(A+z^2)+\delta(\epsilon)]e^{z^2}.
\]
For \(\epsilon>0\) this is strictly larger than \(G_0(z)\) for all real \(z\). The base has a simple positive root at \(1\), with derivative \(-5/2\). On some fixed interval about \(1\) the perturbed derivative stays negative for small \(\epsilon\) by uniform \(C^1\) convergence there. The implicit function theorem gives the nearby simple root \(b_\epsilon>1\), and there are no earlier positive roots: \(G_\epsilon>0\) on \([0,1]\) and is decreasing from \(1\) to \(b_\epsilon\). The negative root is \(-b_\epsilon\) by evenness. Take
\[
 D_\epsilon=\{(x_1,x_2,z): |z|<b_\epsilon,\ x_1^2+x_2^2<G_\epsilon(z)\}.
\]
This is the connected component containing the origin of the strict sublevel \(x_1^2+x_2^2-G_\epsilon(z)<0\). At the two roots the corresponding plane has no points in the strict sublevel, so any distant components created by the exponential term do not join this body. The gradient of the analytic wall equation is nonzero away from the axis by its radial derivative and at the two poles by the simple roots. Its disk sections shrink to those poles, giving a compact connected analytic wall. The exterior is connected: at each real height an exterior point can move radially out past the maximum transverse radius, and then travel to infinity outside that cylinder. For \(|z|\le 1\) the strict pointwise radial inequality and \(b_\epsilon>1\) give \(\overline D_0\subset D_\epsilon\).

The real equator is regular and the outward side has increasing transverse radius. Near it the positive real square root of \(G_\epsilon(z)\) gives a holomorphic wall germ. On substituting \(z=-ih\), its squared value is exactly \(F_\epsilon(h)^2\). This is positive for all real \(h\ge0\), so local holomorphic square-root charts agree along the positive branch on every compact imaginary segment. At the fold the signed parameter \(p=\operatorname{sgn}(h-h_\epsilon)\sqrt{x(h)-\alpha}\) is analytic and has nonzero derivative by nondegeneracy. Both obstacles thus satisfy the hypotheses for continuing the physical field and its zero trace on the returning lift. This only requires complex neighborhoods of finite segments, which may shrink with the segment. [Physical returning-fold continuation](returning-schwarz-branches.md#continuing-the-actual-field-on-a-two-sheeted-cover)

## The positive gap and the wave comparison

For each fixed small \(\epsilon>0\), \(F_\epsilon(h)<F_0(h)\) for large \(h\), since the perturbation of the square is then negative. Let \(l_j(T)\) be the increasing inverse of \(F_j\) on the returning tail, for \(j=0,\epsilon\). At large \(T\) both are asymptotic to \((2T)^{1/3}\), and \(l_\epsilon(T)>l_0(T)\). The exact difference of radii at the larger inverse height is
\[
 F_0(l_\epsilon)-F_\epsilon(l_\epsilon)=
 \frac{[\epsilon(l_\epsilon^2-A)-\delta(\epsilon)]e^{-l_\epsilon^2}}
 {F_0(l_\epsilon)+F_\epsilon(l_\epsilon)}.
\]
Its left side equals \(F_0(l_\epsilon)-F_0(l_0)\). The mean value theorem and \(F_0'(h)\sim(3/2)h^2\) first give \(l_\epsilon-l_0=O(\epsilon l_0^{-3}e^{-l_0^2})\). In particular \(l_\epsilon^2-l_0^2\to0\). Using this in the exact identity gives the asymptotic
\[
 l_\epsilon(T)-l_0(T)\sim
       \frac{2\epsilon}{3}\,l_0(T)^{-3}e^{-l_0(T)^2}.
\]
This separates the returning heights by less than any inverse power of \(T\), while maintaining a strict positive ordering for the whole large tail.

The derivative hypotheses of the wave comparison also hold. For either profile \(F_j'(h)\sim(3/2)h^2\) and \(F_j^{(m)}(h)=O(h^{3-m})\) at each fixed order. The inverse derivative satisfies \(l_j'(T)\sim (2^{1/3}/3)T^{-2/3}\). For higher orders, differentiate \(F_j(l_j(T))=T\) and isolate \(F_j'(l_j)l_j^{(m)}\). Each remaining term, with a factor \(F_j^{(b)}(l_j)\) and \(b\) lower derivatives of total order \(m\), is \(O(T^{1-m})\) by induction. Division by \(F_j'(l_j)\asymp T^{2/3}\) gives \(l_j^{(m)}=O(T^{1/3-m})\), including through order four. Thus the lower tail satisfies the derivative estimates with \(\gamma=1/3\), and the upper tail lies strictly between it and \(T-\alpha\) at large \(T\).

If their full complex far fields matched, the common fold abscissa and equality of the inward physical germs at high characteristic heights would identify the returning lifts above both wall graphs. The common continuation then vanishes at the upper tail as well as at the lower one. The first-derivative comparison excludes every second zero above the lower tail for sufficiently large \(T\), giving the contradiction. [Identification of the common returning lift](fold-wave-energy.md#the-sheet-difference-has-no-incoming-value-on-the-null-line) · [First-derivative comparison](adiabatic-fold-tail.md#excluding-a-second-zero)

The logarithmic separation criterion alone allows this gap, and all power-law terms of the two inverse heights coincide. The argument uses the first-derivative estimate for the actual continued wave. The admissible smallness of \(\epsilon\) comes from analytic and compactness arguments, with no numerical cutoff supplied. The construction gives these nested pairs within the stated axial setting.

## Perturbations of both real walls

For each fixed sufficiently small positive \(\epsilon\), the base pair is also distinguishable under every oblique incidence by the known common-axis theorem. Hence for each \(k>0\) and every single incident direction the two full far fields differ. [Borges–Lai, Theorem 3.1](https://arxiv.org/pdf/2005.01541#page=6)

Both solids have strictly positive principal curvatures. Indeed \(G_0''(z)=-2+3z^2-15z^4/2\le-17/10\) everywhere. For small \(\epsilon\), \(G_\epsilon''<0\) uniformly up to both of its first poles by compact convergence on a fixed interval containing them. The positive radius \(\sqrt{G_\epsilon}\) is strictly concave in the interior, and at either pole its simple root gives positive curvature from the regular inverse graph in squared radius. The [smooth pair-neighborhood result](folded-pair-smooth-stability.md) therefore applies to this fixed nested pair. In a sufficiently small product of smooth normal-graph neighborhoods the two perturbed obstacles have different far fields for every positive wavenumber and every incident direction, including perturbations breaking both symmetries. The neighborhood can depend on \(\epsilon\); there is no uniform separation estimate as it tends to zero.
