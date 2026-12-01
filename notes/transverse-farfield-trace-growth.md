# Growth of the actual Neumann trace distance at high frequency

Let \(D\Subset O\) be a fixed pair of smooth coaxial sound-soft obstacles with connected exteriors. Fix one axial plane wave. Let \(g=\partial_\nu u_O\) in physical surface area on \(\Gamma=\partial O\), and \(T(k)\) be the entire complex outer Neumann trace space of the Dirichlet shell at \(k^2\). On any unbounded frequency set on which the cutoff outgoing Dirichlet resolvent of the inner obstacle is polynomially bounded, there are \(K,c>0\) such that
\[
             \operatorname{dist}_{L^2(\Gamma)}(g,T(k))\ge c\sqrt k
                          \qquad(k\ge K \text{ in that set}).       \tag{1}
\]
This is an absolute distance for the unit-amplitude incident wave. Both \(c\) and \(K\) can depend on the pair and the polynomial resolvent bound. It holds **at all sufficiently high frequencies** if \(z n_z\ge0\) on the inner wall. More generally, for each fixed smooth pair and every \(\epsilon>0\), it holds outside a set of positive frequencies of Lebesgue measure at most \(\epsilon\), with constants allowed to depend on \(\epsilon\). This follows from the cutoff resolvent estimate of Lafontaine, Spence and Wunsch. Local energy estimates on a slightly larger cutoff give the required polynomial \(L^2\to H^1\) estimate from their \(L^2\to L^2\) estimate by integration by parts with a smooth cutoff, using the homogeneous inner Dirichlet boundary condition. Shell eigenvalues are discrete; an exceptional frequency set of small measure need not avoid them. [Polynomial estimate with parabolic trapping](https://arxiv.org/abs/1708.08415) · [General obstacle estimate with an exceptional set](https://arxiv.org/abs/1903.12172)

## The physical patch and the reciprocal field

Strict nesting gives a positive gap between the maximum cylindrical radii of the two solids. On the outer wall choose a smooth meridian patch \(X(z,\phi)=(p(z)\cos\phi,p(z)\sin\phi,z)\) near a maximum radius. There \(p>0\) and \(|p'|\) can be made as small as desired. Set \(\chi\ge0\) smooth, compactly supported strictly within this graph, \(\int\chi=1\), and
\[
        b_k(X(z,\phi))=
            \frac{\chi(z)e^{-ikz}}{2\pi p(z)\sqrt{1+p'(z)^2}}.
\]
Use incidence \(e^{ikz}\); reversing the axis proves the other sign. In a neighborhood of the inner obstacle all phases \(|X(z,\phi)-Y|-z\) have a strictly negative \(z\)-derivative, uniformly in azimuth. Cutting the inner scattered wave off at positive distance outside its wall gives a compact source of polynomial \(L^1\) norm on this neighborhood by the resolvent hypothesis. Any chosen number of integrations by parts in \(z\) gives, on the frequency set under consideration,
\[
                J_k=\int_\Gamma b_k u_D\,dS=1+O_N(k^{-N})
                        \quad\text{for each fixed }N.               \tag{2}
\]
This also works with the [separate axis and plane neighborhoods](axial-capacity-without-clearance.md) when no uniform wall gap is available. [Transverse kernel test](large-ring-high-frequency.md)

The [Green test](local-neumann-trace-distance.md) gives \(|J_k|\le\|K_k\|_{L^2(\Gamma)}\operatorname{dist}(g,T(k))\). Here \(K_k\) is the trace of the outgoing inner Dirichlet potential with density \(b_k\) on \(\Gamma\), by bilinear reciprocity. Let \(L_k\) be its free-space counterpart. The same phase estimate as in (2), now with the observation and source roles interchanged, makes \(L_k\) and its first derivatives \(O_N(k^{-N})\) near the inner obstacle. The [reciprocal correction argument](transverse-green-correction.md) then compares \(K_k\) with the trace of \((1-\psi)L_k\) up to \(O_N(k^{-N})\) in \(L^2(\Gamma)\), where \(0\le\psi\le1\) is fixed and equals one near \(D\). This step uses the resolvent for a general compactly supported volume source.

## Decay of the free layer on the entire wall

It remains to bound \(L_k(y)\) even for receivers on the test patch itself. For \(\rho_y\) less than a fixed small positive number the test lies at a fixed radial distance from the receiver; the axial directional cosine stays below one by a fixed margin. The support patch can be chosen with slope small enough for this margin as well as for (2). Integrations in \(z\) therefore give rapid decay uniformly for those receivers. For \(\rho_y\) bounded below define
\[
 s^2=(p(z)-\rho_y)^2+(z-y_z)^2,\qquad S^2=s^2+4p(z)\rho_y .
\]
Here \(S\) is bounded from above and below, and \(S-s\ge c_0>0\) uniformly. The angular integral in the free layer, apart from constant factors, is exactly
\[
   4\int_s^S\frac{e^{ikr}}{\sqrt{(r^2-s^2)(S^2-r^2)}}\,dr .
\]
Fix \(s>0\). Its positive amplitude decreases to its unique minimum at \(r_m=\sqrt{(s^2+S^2)/2}\), then increases. The two half-intervals have uniformly positive lengths by the bounds above. On the first half the amplitude is bounded by \(C s^{-1/2}(r-s)^{-1/2}\); on the other it is bounded by \(C(S-r)^{-1/2}\). Integrate absolutely within \(1/k\) of each endpoint. One integration by parts on each remaining monotone interval costs at most a fixed multiple of its larger endpoint amplitude divided by \(k\) (total variation is its endpoint difference). For \(k\) large the resulting angular bound is \(Ck^{-1/2}(1+s^{-1/2})\). When \(s=0\) the angular integral alone is singular, but this occurs at most at \(z=y_z\). Since \(s\ge|z-y_z|\), the bound is integrable in \(z\), with a uniform integral on the compact support of \(\chi\). The original surface kernel is absolutely integrable there. Thus the bound holds for the whole surface potential:
\[
                   \sup_{y\in\Gamma}|L_k(y)|\le C k^{-1/2}.
\]
The [Lean interval estimate](../InverseScattering/AzimuthalTraceGrowth.lean) controls the translated inverse-square-root singularity even when the receiver lies on the integration interval. The area of the fixed wall and its small smooth perturbations is bounded. This estimate, the reciprocal correction and (2) give (1). The argument does not use an upper bound on either parity multiplicity.

## A uniform estimate even as the walls approach

For the small-capacity class of [axisymmetric inners with no prescribed clearance](axial-capacity-without-clearance.md), (1) holds with \(K,c\) depending on the fixed outer geometry and uniform over all those inner obstacles. The two possible source regions and their cutoffs are fixed, the parabolic multiplier is the same, and the free layer estimate depends only on the outer patch. Up to the high threshold, the scattered fields of the inner and outer bodies differ by a uniform amount somewhere on a fixed enclosing sphere on every compact positive band, after choosing the capacity cutoff small enough. This difference also gives a uniform positive Neumann distance on such a band: for \(x\) on the enclosing sphere take the inner outgoing Dirichlet kernel with pole at \(x\), by reciprocity. Near the entire outer solid its free incident kernel and its first derivatives are uniformly smooth, with bounded norms on the band. The [small-capacity variational lift](small-inner-capacity.md) gives an \(H^1\) correction of size \(O(\sqrt{\operatorname{cap}(\overline D)})\) on a fixed ball containing \(\overline O\), upon extending the correction inside the inner solid as the negative of the incident kernel. In detail, take the variational truncation sphere inside the enclosing receiver sphere, with positive separation from both \(O\) and all receivers. The capacitary lift of the free kernel has the same bound as that of the plane wave by the product rule. Its corrected zero-wall field solves the same bounded form with this lift's residual, so the same inf-sup estimate applies. The fixed outer trace theorem bounds the \(L^2(\Gamma)\) norm of this Green observation uniformly. Now use the exterior-point version of the [local trace test](local-neumann-trace-distance.md). This compact-band bound concerns a positive lower frequency cutoff. The elementary shell-spectrum argument treats exact mismatch down to zero.

For the near-circular torus family [tracking the major radius](large-ring-neumann-growth.md) makes the lower bound uniform in that extra length scale. The complex distances here suffice to rule out the axial plane-wave match. A lower bound for each real quadrature separately requires additional information about the incoming part of its field. [Corrected real standing waves](standing-corrected-nodes.md)

## General three-dimensional walls

There is also a quantitative consequence without rotational symmetry. For fixed smooth strictly nested obstacles and any unit direction \(d\), the same polynomial inner resolvent hypothesis gives a Neumann distance at least \(c\sqrt{k}/\log k\) at sufficiently large frequencies in the specified set. If the outer wall is smooth convex with positive-definite second fundamental form everywhere, the bound is \(c k^{2/3}\). The constants for a fixed pair may be chosen uniformly in the incident direction.

Indeed choose any support direction \(n\perp d\) and an outer point maximizing \(n\cdot x\). Strict nesting gives a positive supporting-plane gap to the entire inner solid. In a local surface chart use coordinates along \(d\), a transverse tangent vector and the normal \(n\). The longitudinal chart derivative equals \(d\) at the support point. For all inner sources the supporting-plane gap bounds their displacement direction away from \(d\), giving a strictly negative longitudinal derivative of \(|X-Y|-d\cdot X\) there. This survives on a small two-dimensional patch, and the same patch and test direction work for all sufficiently close directions of incidence. A finite cover of the incident sphere suffices. Use an incident-demodulated smooth area test of unit mass and bounded \(L^2\) norm on each such patch. The physical estimate and reciprocal correction are unchanged. For the free layer trace use the general outgoing single-layer operator estimate \(\|S_k\|_{L^2\to L^2}\le Ck^{-1/2}\log k\) on compact embedded smooth walls. For a smooth convex outer body with strictly positive curvatures use \(\|S_k\|_{L^2\to H^1_{1/k}}\le Ck^{-2/3}\), whose target norm dominates the ordinary \(L^2\) norm. Substitution into the physical Green test proves the claims. [Han–Tacy with Galkowski, Theorem A.1](https://arxiv.org/pdf/1403.6576#page=14) · [Galkowski–Spence, semiclassical boundary estimate, Theorem 2.10(c)](https://arxiv.org/pdf/1807.09719#page=10)
