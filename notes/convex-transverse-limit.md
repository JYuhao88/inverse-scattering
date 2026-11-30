# Transverse rigidity of convex Hausdorff limits at high frequency

Fix a unit incidence \(d\). Let \(D_j\Subset O_j\) be smooth bounded sound-soft obstacles in \(\mathbb R^3\) with connected exteriors. Assume each \(D_j\) is star-shaped about a point that may depend on \(j\), and each \(O_j\) is convex and invariant under reflection across one fixed plane normal to \(d\). Suppose the two families are uniformly bounded and their closures converge in Hausdorff distance, \(\overline D_j\to L\) and \(\overline O_j\to K\), with \(K\) of nonempty interior. The inner limit \(L\) may have empty interior. If the inner and outer full complex far fields match at \(k_j\to\infty\) for this incidence, then
\[
                       h_K(n)=h_L(n)\qquad(n\perp d,\ |n|=1),
\]
where \(h\) is the support function. In particular, for coaxial axisymmetric mirror bodies the limiting maximal cylindrical radii must agree. The proof gives a common high-frequency exclusion for bounded families with a positive transverse support gap and nondegenerate outer limits. It uses neither a lower bound on an inner inradius nor uniform smooth geometry of either wall.

## A downstream upper graph at fixed clearance

Suppose \(h_K(n)>h_L(n)\) for some unit \(n\perp d\). Choose coordinates \(x=(q_1,q_2,z)\) where \(z=n\cdot x\), \(q_1\) increases along \(d\), and the mirror plane is \(q_1=0\). The origin can be translated along \(d\), which only multiplies the incident wave by a constant phase. A maximizing point for \(n\cdot x\) can be chosen with \(q_1=0\), by averaging it with its reflection. A convex combination with an interior point of \(K\) of positive \(q_1\), using a sufficiently small weight for the latter, lies in the interior at positive \(q_1\) and at \(z>h_L(n)\). Take a small closed ball there with the same strict properties. By uniform convergence of support functions, a smaller ball is contained in every sufficiently large \(\overline O_j\). Also \(h_{\overline D_j}(n)\to h_L(n)\), so the ball eventually has a fixed positive vertical clearance from every \(\overline D_j\).

On a fixed rectangle \(Q\) in the interior of the horizontal projection of that ball, write the upper outer wall as
\[
                            z=f_j(q),\qquad q=(q_1,q_2)\in Q .
\]
The graphs lie a fixed distance above \(h_{\overline D_j}(n)\) and in a fixed compact box. Their slopes are uniformly bounded on \(Q\): each upper graph is concave and bounded on a larger fixed rectangle. Over interior projected points the graph is smooth, since a supporting normal with zero \(n\)-component would give a supporting line in the projected plane through an interior point. Each \(f_j\) is even in \(q_1\) on its reflected domain, so
\[
                         \partial_1 f_j\le0,\qquad \partial_{11} f_j\le0
\]
on the downstream rectangle \(Q\). The derivative \(\partial_{11}f_j\) need not have any pointwise uniform bound.

## The inner outgoing field in the separated box

Use \(k=k_j\), \(h=k^{-1}\), and \(w_h=u^s_{D_j,k,d}\). On any fixed ball in the physical exterior the estimates
\[
          \|w_h\|_{L^2}=O(1),\qquad \|\nabla w_h\|_{L^2}=O(k)
          \tag{*}
\]
are uniform in \(j\). Cut off the incident wave to zero on a fixed ball containing all the inner obstacles and to one beyond a larger ball. The difference between the total field and this cutoff incident wave has zero Dirichlet data on the actual inner wall. It is outgoing and its volume forcing is the commutator of the Laplacian with the cutoff applied to the incident wave, of \(L^2\) norm \(O(k)\) on a fixed annulus. Apply Graham–Pembery–Spence, Theorem 2.5 with constant coefficients, to this homogeneous boundary problem. In dimension three its estimate on an exterior ball of radius \(R\) is
\[
       \|\nabla v\|_{L^2}^2+k^2\|v\|_{L^2}^2
       \le 4\big[R^2+(R+1/k)^2\big]\|F\|_{L^2}^2 .
\]
Center this estimate at the individual star point, choosing a single \(R\) large enough to contain the common source support and observation ball relative to every center. The centers stay in a bounded set because they belong to the bounded inner obstacles. The difference between \(w_h\) and \(v\) is a fixed cutoff times the incident wave, which obeys the same bounds. This application needs star shape about one point and zero Dirichlet data for the forced unknown. It does not call the different nonzero-boundary-data estimate, which would require star shape with respect to a ball. [Graham–Pembery–Spence, Definition 2.2, Theorem 2.5 and (1.9)–(1.10)](https://arxiv.org/pdf/1801.08095)

Replace the physical wall density by a compact volume source. Choose two intervening heights strictly between the upper bound on the inner heights and the bottom of the target graph box. Choose a fixed smooth cutoff \(\eta\) equal to one on a neighborhood of all the inner obstacles and compactly supported below the lower intervening height. This is possible after dropping finitely many indices because all inner closures lie in one bounded sublevel region with fixed clearance to that height. Put \(\zeta=1-\eta\). Extend \(\zeta w_h\) by zero through the actual inner obstacle. The resulting smooth whole-space outgoing field satisfies
\[
   (-\Delta-k^2)(\zeta w_h)=[-\Delta,\zeta]w_h=:G_h .
\]
There is no distributional wall term because \(\zeta\) vanishes in a common neighborhood of the inner closures. The source has fixed compact support strictly below the target box, and \(\|G_h\|_{L^1}=O(k)\) by (*) on \(\operatorname{supp}\nabla\zeta\) and fixed volume. The whole-space outgoing solution is the free outgoing Green potential of \(G_h\). In the box, and at plane heights above the source support, \(\zeta w_h=w_h\). This yields a representation with polynomially bounded sources at a uniform positive distance without an estimate on the actual inner wall density.

In the compact separated box all outgoing Green phase covectors \((x-y)/|x-y|\), \(y\in\operatorname{supp}G_h\), have \(z\)-component uniformly positive. Their horizontal components therefore lie in a fixed compact subset of the unit disk. Choose a smooth horizontal Fourier cutoff \(\theta(\xi)\) compactly supported in \(|\xi|<1\), equal to one near all these components, and put \(\Lambda(\xi)=\sqrt{1-|\xi|^2}\) on its support. The horizontal Fourier cutoff of \(w_h\) differs from \(w_h\) by \(O(h^\infty)\) in the separated compact box, including pointwise values. Apply the cutoff to each phase \(e^{i|x-y|/h}\). In a neighborhood of the box the horizontal phase gradients are uniformly in the region where the symbol is one, so semiclassical stationary phase returns the original kernel modulo \(O(h^\infty)\) there. The spatially remote part of the convolution is \(O(h^\infty)\) by the Schwartz cutoff kernel. Integration against \(G_h\) preserves these estimates.

Above the common volume-source heights, the horizontally filtered field is the exact positive-\(z\) evolution with dispersion \(\Lambda\). Indeed the horizontal Fourier transform of the outgoing fundamental solution on \(|\xi|<1\) solves the one-dimensional Helmholtz ODE in \(z-y_z\), with the outgoing factor \(e^{i|z-y_z|\Lambda(\xi)/h}\) and the jump at \(z=y_z\). Since all source heights are below this plane, the filtered solution at \(z\) is obtained by multiplying its filtered plane value at \(z_0\) by \(e^{i(z-z_0)\Lambda/h}\), for every \(z,z_0\) above the sources.

Choose \(z_0=z_0(h)\) by averaging \(L^2\) over a fixed slab above the volume-source heights and below the target graph box. On a fixed sufficiently large horizontal disk the unfiltered plane \(L^2\) norm at \(z_0\) is bounded uniformly. Let \(F_h\) be that plane value cut off smoothly on the disk. The cutoff can be taken equal to one on a smaller disk containing the horizontal projections of the target box and a buffer greater than \(\sup|z-z_0|\sup_{\operatorname{supp}\theta}|\nabla\Lambda|\). Removing the rest of the plane data then makes an \(O(h^\infty)\) error on the target box. The evolution kernel in the removed region has phase derivative bounded below by a positive multiple of the horizontal distance, so repeated integration in \(\xi\) gives rapid decay in both \(h\) and that distance. The original plane data there have a polynomial pointwise bound from the separated free volume potential. Consequently on the target box
\[
 w_h(q,z)
  =(2\pi h)^{-1}\int
       e^{i(q\cdot\xi+(z-z_0)\Lambda(\xi))/h}
       \theta(\xi)\widehat F_h(\xi)\,d\xi+O(h^\infty),
 \qquad \|\widehat F_h\|_{L^2}\le C ,
 \tag{1}
\]
where the Fourier transform is the unitary two-dimensional semiclassical transform. The approximation errors are uniform in the moving inner field on this box, so evaluating the uniform error at a moving outer graph requires no derivatives of that graph.

## One integration by parts and a convex curvature estimate

Let \(\chi\in C_c^\infty(Q)\) be fixed, nonnegative, and have integral one. At a match, the outer Dirichlet condition and Rellich give \(w_h(q,f_j(q))=-e^{iq_1/h}\) on this graph, with the constant incident phase normalized away. Thus the modulus of the integral of \(\chi e^{-iq_1/h}w_h(q,f_j(q))\) is one.

In (1) the corresponding inner test integral in \(q\) has real phase
\[
             \Psi(q,\xi)=q\cdot(\xi-e_1)+(f_j(q)-z_0)\Lambda(\xi).
\]
On the angular support, \(\partial_1\Psi=\xi_1-1+\Lambda\,\partial_1 f_j\le-\epsilon_0\) uniformly for some \(\epsilon_0>0\). Integrate by parts once in \(q_1\). With
\[
                         d\mu_j(q)=(1+|\partial_{11}f_j(q)|)\,dq\quad(q\in Q)
\]
the tested angular integral, including \(\theta(\xi)\), becomes
\[
                         h\int_Q e^{i\Psi(q,\xi)/h}b_j(q,\xi)\,d\mu_j(q).
\]
Here \(b_j\) has compact angular support and uniformly bounded \(\xi\) derivatives of every fixed order. Indeed the \(q_1\) derivative falls either on \(\chi\) or on \((\partial_1\Psi)^{-1}\); in the latter case it gives one factor \(\partial_{11}f_j\). The phase-gradient lower bound and uniform slope control bound all remaining factors. On each \(q_2\)-slice, the variation of \(\partial_1 f_j\) is bounded by twice the uniform slope bound. Accordingly the projection of \(\mu_j\) to the \(q_2\) interval has uniformly bounded density, and \(\mu_j(Q)\le C\).

Square the norm of the last integral in \(L^2_\xi\). For \(q,q'\in Q\), the kernel of the resulting double integral has phase
\[
                         (q-q')\cdot\xi+(f_j(q)-f_j(q'))\Lambda(\xi).
\]
Its integral against \(b_j(q,\xi)\overline{b_j(q',\xi)}\) is bounded by
\[
                         C(1+|q-q'|/h)^{-1}.
 \tag{2}
\]
For \(|f_j(q)-f_j(q')|\) small compared to \(|q-q'|\), the \(\xi\) gradient is bounded below by a fixed fraction of \(|q-q'|\), and nonstationary phase gives any order. In the other case \(D^2_\xi\Lambda\) is uniformly negative definite on a compact disk containing the angular support. After dividing by \(f_j(q)-f_j(q')\) the phase has that same Hessian and a uniformly bounded linear coefficient. The two-dimensional nondegenerate stationary-phase bound gives \(O(h/|f_j(q)-f_j(q')|)\) when the latter denominator is at least \(h\). This estimate is uniform even if there is no stationary point on the amplitude support. For example, split into a ball of radius \((h/|f_j(q)-f_j(q')|)^{1/2}\) near the possible critical point and dyadic annuli around it, using the definite Hessian and integration by parts off the ball. Together with the trivial estimate this proves (2). The argument differentiates only in \(\xi\).

By the projected density bound,
\[
 \sup_{q\in Q}\int_Q (1+|q-q'|/h)^{-1}\,d\mu_j(q')
       \le C h\log(2/h).
\]
The squared \(L^2_\xi\) norm of the tested angular integral is thus at most \(C h^3\log(2/h)\). Cauchy–Schwarz in (1) and its \(h^{-1}\) prefactor give a cap pairing of size \(O(\sqrt{h\log(2/h)})\), tending to zero. This contradicts its modulus one at a match. In particular the loss compared to smooth nonstationary phase comes from just one convex directional curvature measure, and no estimate on its concentration along that direction is needed.

## Limit and scope

The limit satisfies \(L\subseteq K\). The argument prohibits a strict transverse support inequality. More generally, consider any uniformly bounded family whose convex outer Hausdorff limits all have nonempty interior, for example a family with a common positive lower bound on the outer inradius. Compactness in Hausdorff distance gives a pair of limits from any unbounded matching sequence, and support functions converge uniformly. Thus a positive lower bound on \(\max_{n\perp d,\,|n|=1}(h_{\overline O_j}(n)-h_{\overline D_j}(n))\) excludes matches above one common frequency in that family. For fixed inner obstacle the outer nondegeneracy is automatic. With moving inners the result makes no assertion when the outer limit is lower dimensional and there is no fixed downstream rectangle.

For mirror outers, equal transverse support permits expansion parallel to \(d\). The [fixed-inner minimum-volume argument](fixed-inner-shell-volume.md) independently excludes vanishing shell volume for its fixed reference inner obstacle. Neither result alone excludes a matching sequence with only longitudinal expansion. The next result concerns one fixed inner obstacle and uses its specific reflected ray. No uniform estimate for varying inner walls is inferred from it.

## Excluding collapsed gaps at a strictly convex transverse support point

There is an additional sufficient condition on the fixed inner body which eliminates the collapsed-gap alternative. Suppose some unit \(n\perp d\) has a **unique** supporting point \(p\) on \(\overline D\), and both principal curvatures at \(p\) are positive. Then there is a fixed positive increase in the \(n\)-support of every sufficiently high-frequency matching strict enclosure, irrespective of its shape. Combining this with the preceding theorem excludes any unbounded matching sequence of smooth convex mirror enclosures in a bounded family. The inner body may be nonconvex away from \(p\).

Here is the reflected segment that forces the increase. Write the inner wall as a graph over the tangent plane at \(p\), with outward normal \(n\). Let \(q(t)\) be the point on this graph with tangent displacement \(-td\), for a fixed small \(t>0\), and let \(S=d\nu(p)\), \(\kappa=\langle Sd,d\rangle>0\). Taylor expansion gives
\[
 \begin{split}
 n\cdot(q(t)-p)&=-\kappa t^2/2+O(t^3),\\
 c(t)=-d\cdot\nu(q(t))&=\kappa t+O(t^2),\\
 n\cdot v(t)&=2\kappa t+O(t^2),\qquad v(t)=d+2c(t)\nu(q(t)).
 \end{split}
\]
Thus \(x(s)=q(t)+s v(t)\), \(0\le s\le t\), stays near \(p\) and ends at a point with \(n\cdot x(t)>h_{\overline D}(n)\). Every point of a sufficiently small inner cap about \(p\) has a strict global tangent support plane, by the local positive curvature and the compact separating margin outside the cap. In a small neighborhood of \(p\), the visibility and escape argument in the [fixed-inner collar](fixed-inner-shell-volume.md#a-cap-that-is-strictly-convex-and-globally-supported) therefore confines all possible ray hits to this cap. Transverse rays reflect once and escape. Tangencies are strictly diffractive.

The reflected geometrical optics solution from a small illuminated launch patch around \(q=q(t)\) is regular on a whole tube about the segment. To see the spreading directly, let \(v=d+2c\nu\), \(c=-d\cdot\nu>0\), on that launch patch and let \(\Pi_v\) project to \(v^\perp\). For tangent vectors \(\tau,\tau'\) the differential of the reflected direction satisfies
\[
 D_\tau v\perp v,\qquad
 \langle D_\tau v,\Pi_v\tau'\rangle
       =2c\langle d\nu\,\tau,\tau'\rangle.
\]
Since \(\Pi_v\) is invertible on the tangent plane, this defines a positive definite symmetric map \(L\) on \(v^\perp\) by \(L\Pi_v\tau=D_\tau v\). The ray Jacobian retains the positive factor \(\det(I+sL)\), and the leading amplitude has modulus \(A(s)=\det(I+sL)^{-1/2}\). On the central finite segment it satisfies \(1-A(s)\ge a s\) for some fixed \(a>0\). The ray maps also have no second reflected launch in the cap at a given exterior point. Indeed, for that point \(x\), an illuminated specular launch \(y\) has
\[
 \nabla_y\bigl(d\cdot y+|x-y|\bigr)=-2c(y)\nu(y).
\]
The function in parentheses is convex in \(y\), and the strict global tangent support inequality makes its value at every other wall point strictly larger than at \(y\). Hence two such launches are impossible. These facts give a regular phase and transport in a neighborhood of the compact segment, after choosing a small enough launch patch.

For this segment the actual scattered field equals its single reflected geometrical optics expansion modulo \(O(h^\infty)\) in \(C^1\) up to the launch point. The needed source isolation is slightly different from that of a thin normal collar. Use a reflected WKB solution with an initial wall cutoff one near \(q\) and cut it off beyond the segment. Its upper commutator covectors are reflected rays from supporting points, which escape and cannot return to the segment. Uniqueness of the reflected launch also excludes intersection with the segment by an emitted ray from a different launch point. Lift the remaining scattered Dirichlet datum with the **incident phase**: take a smooth thin exterior wall collar extension of the remaining amplitude, multiplied by \(e^{id\cdot x/h}\). This lift vanishes in a smaller collar of the launch patch. Its bulk forcing has spatial momentum \(d\) only, and at the wall its compressed momentum is \(d\) projected tangentially.

There are only two ways for this remaining forcing to reach the tested segment. A direct \(d\)-line would lie on the backward incident line from \(x(s)\), which stays on the exterior side of the launch supporting plane because
\[
     \nu(q)\cdot\bigl(x(s)-\ell d-q\bigr)=c(q)(s+\ell)>0
     \quad(s+\ell>0).
\]
These backward lines run away from the wall and miss the sufficiently thin lift outside the patch; the only limiting contact is \(q\), where the lift vanishes. A \(d\)-ray that first reflects would have to make the unique specular launch \(q\) just identified, and its backward incident half-line misses the same lift. A compressed wall source could give either of the two normal roots with tangential momentum \(d_T\). Its outgoing ray is either the same forbidden direct \(d\)-line, or the illuminated reflected ray from \(q\), where there is no remaining wall source. At a diffractive tangent encounter these alternatives coincide and the straight \(d\)-line is still excluded. All these exclusions hold in a neighborhood of the compact segment by the closed phase support, the positive clearance from the remote wall, and continuity of the local generalized rays. Thus there is no forcing wavefront along the relevant backward rays; incoming wavefront at a distant sphere is absent by the polynomially bounded outgoing layer.

Subtracting this selected lift and WKB solution leaves zero Dirichlet data globally. The fixed-operator boundary propagation and local elliptic argument of the [up-to-wall estimate](fixed-inner-shell-volume.md#up-to-wall-error-estimate-for-the-fixed-operator) applies, with the same polynomial \(L^2\) bound and the preceding source isolation. Its \(C^1\) remainder after demodulation is \(O(h^\infty)\), vanishes at \(s=0\), and the higher transport terms also vanish there. Thus \(|u^s(x(s))|\le A(s)+C h s<1\) for \(0<s\le t\) at sufficiently high \(k\). This gives a zero-free path from the launch to the fixed point \(x(t)\). A matching outer wall cannot cross the path, so \(x(t)\) must lie in the enclosing obstacle, giving the required positive transverse support increase.

A transverse support face of positive length, several maximizers, or zero principal curvature at all uniquely supported transverse points may prevent this ray construction and reflection isolation. The general collapsed-gap limit still requires an argument in those cases.

For a fixed smooth star-shaped inner obstacle sharing the equatorial reflection, the size restriction on the family of smooth convex mirror enclosures can also be removed. All matching such enclosures lie in one fixed ball by the [all-frequency diameter bound](convex-enclosure-diameter.md). Thus the stated positive-curvature condition at just one uniquely supported transverse point gives a finite frequency ceiling for matching **any** of these enclosures. The ceiling may depend on the fixed inner obstacle.
