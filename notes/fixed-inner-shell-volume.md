# A minimum shell volume for a fixed strictly star-shaped inner obstacle

Fix a bounded smooth strictly star-shaped sound-soft obstacle \(D\subset\mathbb R^3\) with connected exterior. The argument below gives a constant \(V_D>0\) such that a smooth bounded \(O\) with connected exterior and \(D\Subset O\) can match the full complex far field of \(D\) for one plane wave only if \(|O\setminus\overline D|\ge V_D\). The incidence direction and positive wavenumber may vary, and the outer obstacle need not be convex or close to a graph over the inner wall. The high-frequency step uses standard boundary propagation of singularities at strictly diffractive tangency for the **fixed** inner exterior, together with local Dirichlet regularity to control the actual normal derivative. Strict star shape is used for a polynomial physical-field bound. The ray geometry needs only the supporting cap constructed below.

## A cap that is strictly convex and globally supported

For a fixed reference incidence \(d_0\), enclose \(\overline D\) in the smallest ball centered at \(L d_0\), with \(L\) larger than twice the diameter of a fixed ball containing \(D\) and the coordinate origin. Let \(p\) be a point where its boundary touches \(\partial D\). With outward normal \(\nu\) one has \(\nu(p)=(p-Ld_0)/|p-Ld_0|\) and \(d_0\cdot\nu(p)<0\). Comparison with the supporting sphere gives \(S(p)=d\nu(p)\ge R^{-1}I\) on the tangent plane, where \(R\) is the enclosing radius. The supporting plane with normal \(\nu(p)\) touches the ball only at \(p\). Hence for obstacle points away from any chosen neighborhood of \(p\) there is a strict, uniform supporting-plane gap. No uniqueness of contact with the entire sphere is necessary.

Shrink to a strictly convex cap. Tangent planes at all points of a smaller cap are strict global supports: nearby points lie behind each plane by positive curvature on a local graph, and remote points remain behind by the gap and compactness. This cap remains illuminated for all \(d\) in a fixed small neighborhood of \(d_0\).

Choose a still smaller closed exterior collar of a cap about \(p\). A straight exterior segment from a point in this collar to the wall outside the supporting cap is impossible. Indeed the direction from \(p\) to any such remote wall point has a uniformly negative normal component, and a sufficiently short fixed fraction of each of these segments starting at \(p\) is strictly in \(D\). This property persists under small endpoint perturbations, including allowing the remote endpoint in a thin exterior neighborhood of the remote wall. Any ray through the target collar can therefore hit the inner wall only in the strictly convex supporting cap. After a transverse reflection, the ray leaves in the outward half-space of the tangent support plane. A tangent ray also stays outside the obstacle in both directions. In the exterior defining function the second Hamilton derivative at such a tangency is strictly positive, so this is diffractive glancing and the generalized ray continues along the straight tangent, with no gliding segment. Both directions of every generalized ray through the target collar escape after at most one wall encounter. This argument does not use the flow at glancing points elsewhere on \(\partial D\).

## The reflected amplitude at oblique illumination

Put \(h=k^{-1}\). For \(q\) on the illuminated cap write
\[
 c=-d\cdot\nu(q)>0,\qquad d_T=d+c\nu(q),\qquad v=d+2c\nu(q).
\]
The reflected phase is real and has gradient \(v\) at \(q\); its rays are \(q+s v(q)\). The projection to a short fixed exterior collar is a smooth local diffeomorphism, uniformly for \(d\) near \(d_0\), because \(v\cdot\nu=c>0\). The leading reflected amplitude is \(-A\), with \(A=1\) at the wall and \(2v\cdot\nabla A+(\operatorname{div}v)A=0\). For a tangent \(\tau\),
\[
 D_\tau v=2cS\tau-2\langle S\tau,d_T\rangle\nu.
\]
Extend the direction field along each straight ray, so \(D_vv=0\). Combining the tangential trace with \(\nu\cdot D_\nu v=-c^{-1}\nu\cdot D_{d_T}v\) gives
\[
 \operatorname{div}v=2c\,\operatorname{tr}S+
              2c^{-1}\langle S d_T,d_T\rangle .
\]
Since \(A|_{\partial D}=1\), its tangential derivatives vanish there. Its derivative in the true normal direction is consequently
\[
 \partial_\nu A=-\operatorname{tr}S-c^{-2}\langle S d_T,d_T\rangle<0.
\]
Thus in normal coordinates \(q+r\nu(q)\) there is a fixed \(a>0\) with \(0<A\le1-ar\) for \(0\le r\le r_0\), after shrinking the collar. This uses actual oblique transport, so the first curvature lower bound need not dominate an angular approximation error.

## Up-to-wall error estimate for the fixed operator

The needed estimate is
\[
 u^s_{k,d}(q+r\nu(q))=
 e^{i\phi(q,r)/h}\bigl[-A(q,r)+B_h(q,r)\bigr],
 \qquad B_h(q,0)=0,\qquad
 \|\partial_r B_h\|_{L^\infty}\le C h
 \tag{1}
\]
on a fixed smaller cap and \(0\le r\le r_0\), uniformly for \(d\) near \(d_0\) and \(h\) small. Here \(u^s\) is the physical outgoing scattered field. A pointwise \(O(h)\) error in the field alone would leave an uncontrolled interval next to the wall.

Construct the reflected WKB solution with the reflected phase above, leading amplitude \(-1\) on the physical wall and higher transport amplitudes zero there. Start those amplitudes with a smooth wall cutoff equal to one in a cap containing all possible hits from the target collar. The cutoff support can be propagated with the reflected ray labels. Use an upper cutoff along the rays, at a fixed positive distance beyond the target collar. Its commutator has only outgoing covectors on these rays, and the cap and collar can be chosen so that these rays at the commutator have crossed a supporting-plane level strictly beyond the entire target collar. They keep moving outward in that fixed support direction. This leaves a negligible transport residual near the target, to all orders if the series is Borel summed, and an upper commutator with no forward ray leading to the target. All WKB coefficients have fixed smooth bounds on compact pieces, uniformly in \(d\) in a smaller closed incidence neighborhood.

Lift the remaining scattered Dirichlet data smoothly in an arbitrarily thin exterior collar of the remote wall, supported away from the target, and subtract it as well. The resulting remainder \(E_h\) has homogeneous Dirichlet boundary conditions on the **whole fixed inner wall**. It is outgoing and locally bounded by a power of \(h^{-1}\) in \(L^2\). Indeed the star-combined coercive equation gives a polynomial \(L^2(\partial D)\) bound on the physical total normal trace, uniformly in \(d\). The outgoing single layer of that trace has a polynomial \(L^2\) bound on every fixed ball: its kernel modulus is at most \(1/(4\pi|x-y|)\), whose square is integrable over bounded volume in three dimensions, with a uniform integral in \(y\in\partial D\). The WKB field and the smooth lifting are polynomially bounded there as well. Ordinary local Dirichlet regularity then gives polynomial \(H^m\) bounds on the homogeneous remainder for each fixed \(m\). The remote lifting source cannot feed the target along a generalized ray, by the segment obstruction and the global support of each possible reflection plane. The remaining commutator source cannot feed it because its covectors are outgoing beyond the target. Outside a large sphere the incoming ordinary wavefront is absent. This last point also follows directly from the outgoing layer representation with polynomial density: the phase gradient at a sufficiently distant \(x\) is \((x-y)/|x-y|\), outward for every wall source \(y\). [Star-shaped coercivity and the Dirichlet trace bound](https://people.bath.ac.uk/eas25/papers/scom.pdf)

The propagation implication being used is local along the generalized ray, with forcing permitted off that ray. For the fixed operator it can be obtained from classical inhomogeneous Dirichlet propagation by the lacunary time lift. If a desired rapid estimate fails, pass to \(k_{j+1}\ge2k_j\) and form
\[
     U(t,x)=\sum_j k_j^{-M}e^{-ik_jt}E_{1/k_j}(x),
\]
with \(M\) chosen large so that the lift is locally in the classical energy space. It satisfies the ordinary wave equation with homogeneous boundary condition and with the correspondingly lifted Helmholtz residual as source. At nonzero time frequency the classical compressed wavefront of the lift on the time-frequency slice, normalized by \(|\tau|\), is precisely the semiclassical compressed wavefront of the sequence. Localization in \(t\) and lacunarity separate the frequencies. At the source and incoming sphere the lifted wavefront is disjoint from all the corresponding backward rays by the support checks above. Classical propagation with forcing transports this absence through the local transverse or strictly diffractive encounter. In the collar itself the forcing is smooth, so boundary ellipticity excludes the remaining noncharacteristic covectors, including directions with zero time frequency. These arguments are local along rays, so no global hypothesis on the type of tangencies elsewhere in the exterior is being imposed. This use of the lacunary correspondence and inhomogeneous propagation is the analogue for the stationary lift of Lafontaine's Appendix A.3, Proposition A.4. His Appendix A.4, Proposition A.5 gives the quantitative stationary version with globally small forcing. The latter proposition alone would not suffice here because the remote and upper commutator sources need not be small globally. [Lafontaine, Appendix A.3–A.4](https://arxiv.org/pdf/1709.03836) · [Melrose–Sjöstrand, Singularities of boundary value problems II](https://doi.org/10.1002/cpa.3160350202) · [Vasy, classical boundary propagation](https://annals.math.princeton.edu/2008/168-3/p02)

For clarity, recovering the ordinary remainder from this argument does not use a microlocal boundary trace restriction. The absence of classical boundary wavefront throughout the collar makes \(U\) smooth in time there with values in local \(L^2\), up to the wall. Multiply by a spatial cutoff in a smaller collar, and pair with \(\chi(t)e^{ik_jt}\) for a fixed smooth compactly supported time cutoff \(\chi\) of nonzero integral. The contribution of the \(j\)-th term is \(k_j^{-M}\widehat\chi(0)E_{1/k_j}\). All other terms are rapidly decreasing in \(k_j\) in \(L^2\) by lacunarity, Fourier decay of \(\chi\), and the polynomial norms. Integration by parts in time bounds the whole pairing by arbitrarily high negative powers of \(k_j\). This gives localized \(E_h=O(h^\infty)\) in \(L^2\) through the fixed wall along every sequence, hence uniformly. Standard local unscaled Dirichlet elliptic estimates on successively smaller collars apply to
\[
             -\Delta E_h=h^{-2}(E_h+P_hE_h),\qquad E_h|_{\partial D}=0,
             \qquad P_h=-h^2\Delta-1.
\]
The polynomial factor \(h^{-2}\) does not affect rapid decay. Iteration and Sobolev embedding give \(E_h=O(h^\infty)\) in true \(C^1\) on a still smaller closed collar. Thus \(\partial_r(e^{-i\phi/h}E_h)\) is rapidly small too. The higher WKB amplitudes have derivatives \(O(h)\) in their summed contribution and vanish at \(r=0\). This gives (1).

## From the collar to a lower bound for every outer shell

Using (1) and \(B_h(q,0)=0\), for all sufficiently high \(k\),
\[
       |u^s_{k,d}(q+r\nu(q))|
       \le A(q,r)+Ch r
       \le 1-\tfrac12 a r <1\qquad(0<r\le r_0).
\]
The incident plane wave has modulus one, so the total field has no zeros anywhere in this fixed open collar. At a match it vanishes on the entire outer wall by Rellich and unique continuation. Every normal interval issuing from the inner cap starts inside \(O\) by strict enclosure. Since it contains no point of \(\partial O\) up to \(r_0\), its whole collar segment lies inside \(O\). The collar therefore gives a positive lower bound on \(|O\setminus\overline D|\) from the normal-coordinate Jacobian. Finitely many of the incidence neighborhoods cover \(S^2\). Taking the smallest collar volume and the largest frequency threshold yields uniform high-frequency constants for this fixed inner obstacle.

For \(k\) below that threshold, a match supplies a nonzero Dirichlet Helmholtz mode in the shell. Faber–Krahn in three dimensions gives \(|O\setminus\overline D|\ge 4\pi^4/(3k^3)\), so the bounded-frequency range has a positive lower bound as well. Combining the two bounds gives \(V_D\). The proof uses no eigenvalue multiplicity restriction or shape assumption on the enclosing wall beyond those stated. [Shell reduction](shell-matching.md)
