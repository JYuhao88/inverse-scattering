# A quantitative test of the outer Neumann trace on a resonant shell

Let \(D_i\Subset D_o\) be smooth bounded sound-soft solids with connected exteriors in three dimensions. Assume \(D_i\subset B_R(c)\), \(kR\le1/2\), and that the shell \(\Omega=D_o\setminus\overline{D_i}\) has at least one nonzero Dirichlet eigenfield at \(k^2\). Its eigenspace can contain two or more axisymmetric modes of each parity. Let \(u_i,u_o\) be the total fields for the same incident plane wave \(p(x)=e^{ikd\cdot x}\), let \(\Gamma=\partial D_o\), and write \(g=\partial_\nu u_o\) with \(\nu\) pointing out of \(D_o\). There is an explicit complex linear functional on \(L^2(\Gamma)\) which annihilates every shell Neumann trace and takes a value with real part at least \(11/200\) on \(g\), before normalization to unit operator norm. No axis, mirror, or basis of the eigenspace is needed.

**The test patch exists for every such resonant shell.** Set \(r_*=\max_{x\in\overline{D_o}}|x-c|\), attained on \(\Gamma\). The shell is contained in every ball \(B_{r_*+\delta}(c)\), \(\delta>0\). Its true nonzero Dirichlet field and the first ball eigenvalue give \(k(r_*+\delta)\ge\pi\). Taking \(\delta\downarrow0\) gives \(r_*\ge\pi/k\ge2\pi R>25R/4\). The relatively open cap
\[
 P=\{x\in\Gamma:|x-c|>25R/4\}
\]
has positive area. The [physical far-zone estimate](one-small-obstacle.md#the-half-wavenumber-bound-using-three-exact-spherical-multipliers) gives \(|u_i(x)-p(x)|\le(189/32)R/|x-c|\) for \(|x-c|\ge9R/2\). Thus \(\operatorname{Re}(\overline{p(x)}u_i(x))>11/200\) on \(P\). At the farthest point the modulus bound is \( |u_i(x_*)|\ge 1-189kR/(32\pi)\).

**The actual separating functional.** Let \(G_i(x,y)\) be the outgoing Dirichlet Green function for the exterior of \(D_i\), normalized by \((\Delta_x+k^2)G_i(x,y)=-\delta_y\). It is the free outgoing fundamental solution plus its sound-soft scattered correction for the point source. On \(\Gamma\times\Gamma\) the correction is smooth because \(\Gamma\) has positive distance to \(\partial D_i\); the only local singularity is the integrable \(1/(4\pi|x-y|)\) of the free kernel. Existence and smooth parameter dependence here follow from the fixed-domain exterior Dirichlet solution operator applied to smooth point-source boundary data on \(\partial D_i\). Choose any smooth nonnegative density \(\eta\) compactly supported in \(P\) with \(\int_\Gamma\eta\,dS=1\). Form
\[
 W_\eta(y)=\int_\Gamma \eta(x)\overline{p(x)}\,G_i(x,y)\,dS_x,\qquad
 L_\eta(e)=\int_\Gamma W_\eta(y)e(y)\,dS_y .
\]
A finite cover by smooth wall charts gives a uniform bound on \(\int_\Gamma |x-y|^{-1}\,dS_x\) for \(y\in\Gamma\): in each local polar chart the singular factor cancels the radial area factor. Thus \(W_\eta\in L^\infty(\Gamma)\subset L^2(\Gamma)\), and the integrations may be exchanged for smooth traces. This patch average avoids point evaluation as a functional on \(L^2\).

For any complex classical Dirichlet shell solution \(w\), set \(e=g-\partial_\nu w\). Paste \(w\) inside the shell to \(u_o\) in the exterior, calling the result \(v\) on the exterior of \(D_i\). It is continuous across \(\Gamma\) with derivative jump \(e=\partial_\nu v_+-\partial_\nu v_-\). Therefore \((\Delta+k^2)(v-u_i)=e\,\delta_\Gamma\) in that exterior. The difference has homogeneous inner Dirichlet data and is outgoing. Uniqueness of the exterior Dirichlet problem gives \(v-u_i=-\int_\Gamma G_i(\cdot,y)e(y)\,dS_y\). Both traces of a single layer agree; \(v=0\) on \(\Gamma\). Consequently
\[
 \int_\Gamma G_i(x,y)\,[g(y)-\partial_\nu w(y)]\,dS_y=u_i(x),\qquad x\in\Gamma.
\]
This identity also follows by subtracting Green representations on both sides. It is valid at shell eigenfrequencies since the inverse used is the *exterior* Dirichlet Green function of \(D_i\). [Exterior Dirichlet solution and Green formula](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=10) · [Continuity of a single layer](https://users.flatironinstitute.org/~ahb/m126w12/public_html/Kress1991MCM_BIE_acoustic_scatt_numerics_review.pdf#page=2)

Averaging the identity and taking \(w=0\) shows \(L_\eta(\partial_\nu w)=0\) for every mode and \(\operatorname{Re} L_\eta(g)>11/200\). In particular \(W_\eta\ne0\), and Cauchy–Schwarz gives the certified fixed-pair estimate
\[
  \inf_{w\text{ Dirichlet shell mode incl. }0}
       \|g-\partial_\nu w\|_{L^2(\Gamma)}
       \ \ge\ \frac{11}{200\,\|W_\eta\|_{L^2(\Gamma)}}>0 .
\]
The weight uses the candidate geometry and the prescribed incident field. Its denominator can depend on both walls and the chosen patch. This is a separation of the physical outer Cauchy datum from the **whole** trace space at a genuine resonance. For larger \(kR\), the same Green functional separates whenever one can certify a patch with positive demodulated physical field, but the resonant-radius calculation alone no longer guarantees such a patch.

The [resonant-radius and cap lemmas](../InverseScattering/ResonantWallProbe.lean) apply the exact ball inequality to a classical shell mode. The [averaged Green probe](../InverseScattering/GreenTraceProbe.lean) verifies the Fubini identity and the product of surface \(L^2\) norms from the supplied integrable layer representation. The point-source construction and transmission identity are paper steps.

For a mirror-symmetric pair write \(g_\pm=(g\pm g\circ S)/2\), with \(S\) the reflection, and let \(W_\pm=(W_\eta\pm W_\eta\circ S)/2\). Area and the exterior normal are reflection covariant, so opposite parities integrate to zero. For every shell mode of parity \(\pm\) its Neumann trace is annihilated by \(W_\pm\). Since \(\operatorname{Re}\int W_+g_++\operatorname{Re}\int W_-g_-=\operatorname{Re}L_\eta(g)>11/200\), at least one sector has real probe value greater than \(11/400\). The two separate integrals identify a failing sector for the prescribed traveling beam. This conclusion holds even if both candidate trace spaces have dimension greater than two.

## A measured test at arbitrary frequency in the doubly resonant axial case

Let the axis and equatorial mirror have common center \(c\), assume the shell is connected and meets the mirror, and let both **real axisymmetric shell eigenspaces** at \(k^2\) have dimension at least two. Define \(a_{2,2}=9.09501133\ldots\) as the second positive zero of the spherical Bessel function \(j_2\). In this paragraph \(kR\) has no upper bound. Instead use any \(t>0\) for which the one-wave *inner* amplitude \(A_i\) gives a finite \(M_c(t)\) as defined in the [measured containing-ball construction](measured-containing-balls.md). Put
\[
 m=tM_c(t),\qquad L=a_{2,2}/k,\qquad \max(t,m)< L .
\]
Under this directly stated data condition the same Green functional has a strictly positive margin on the physical normal trace, with a cap chosen from the actual candidate walls.

Indeed, on this connected shell the first odd axisymmetric eigenvalue is simple and the ordered even eigenvalues are strictly below the corresponding odd ones. There is at least one odd level below \(k^2\), hence at least three even levels strictly below it and at least two even levels equal to it. The fifth even eigenvalue on the shell is therefore at most \(k^2\). Extend the corresponding five-dimensional trial space into the ball centered at \(c\) and containing the outer wall. Its fifth axisymmetric even eigenfrequency is \(a_{2,2}/r_*\). Thus \(r_*\ge L\), using balls of radii \(r_*+\delta\) and passing to the limit. This uses only the two actual multiplicities on the shell. [Strict parity ordering and ordering of the five ball roots](parity-spectral-count.md#ball-comparison-and-the-fifth-even-eigenvalue)

Let \(r_i=\max_{\overline D_i}|x-c|<r_*\), by strict nesting. Take any normalized smooth cap density on the nonempty part of \(\Gamma\) where
\[
             |x-c|>\max(r_i,t,(m+L)/2).
\]
There the actual inner scattered field is bounded by \(m/|x-c|\), from the outgoing spherical series of the measured amplitude. Consequently \(\operatorname{Re}(\bar p u_i)\ge (L-m)/(L+m)>0\) on this cap. The proof above gives the surface \(L^2\) lower bound \((L-m)/[(L+m)\|W_\eta\|_2]\) against **all** shell modes. The cap lies outside the entire inner solid even if the trial radius \(t\) does not enclose it. The series need only agree with the actual physical solution there. This derives a trace separation directly in the simultaneous double-resonance case. If all measured trial radii fail \(\max(t,tM_c(t))<a_{2,2}/k\), the estimate makes no general claim about matching.
