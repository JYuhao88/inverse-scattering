# Cartesian derivatives on the wall and a finite test for every incident direction

Let \(O\) be a bounded connected smooth sound-soft obstacle in \(\mathbb R^3\) with connected exterior and boundary \(\Gamma\). Fix real \(k>0\), and let \(\nu\) point out of \(O\). All derivatives on either side use this same normal. Write \(Sg\) for the outgoing single layer of density \(g\), with kernel \(e^{ik|x-y|}/(4\pi|x-y|)\). Write \(\Lambda^+\) for the exterior Dirichlet-to-Neumann operator and \(H=\operatorname{div}_\Gamma\nu\) for the **sum** of the principal curvatures. For a real constant vector \(a\), define on smooth complex boundary densities
\[
 {\cal D}_a g=a_T\cdot\nabla_\Gamma g-H(a\cdot\nu)g
                   -\Lambda^+((a\cdot\nu)g),\qquad
 a_T=a-(a\cdot\nu)\nu .
\]
This uses one fixed exterior operator at the given frequency. It is well-defined at Dirichlet eigenvalues of both the solid and a nested shell. The new test computes the operator on shell eigentraces. It does not require the Neumann trace for a specified plane wave as input.

## Exact action on the interior fields

The map \(\mathcal P:g\mapsto Sg|_O\) is a bijection between smooth densities and smooth-up-to-the-wall solutions of the interior Helmholtz equation. Given such a solution, solve the exterior outgoing Dirichlet problem with its boundary value. The interior minus exterior normal derivative gives its representing density, by Green's identity and free-space outgoing uniqueness. The same argument proves injectivity. In particular the prescribed plane-wave trace \(g_d\) is the unique density satisfying \(\mathcal P g_d=e^{ikd\cdot x}\). [Interior layer characterization at resonance](resonant-incidence-test.md) · [Direct problem and jump identities](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

On these smooth spaces one has
\[
             \mathcal P{\cal D}_a g=\partial_a\mathcal P g.                 \tag{1}
\]
Indeed \(Sg\) has zero value jump and normal-derivative jump \(g\). Its derivative \(\partial_a Sg\) has value jump \(f=(a\cdot\nu)g\). The mixed Hessian jump against \(\nu\) and a tangent \(\tau\) is \(\partial_\tau g\): differentiating the normal adds a tangential vector paired with the gradient jump \(g\nu\), which contributes zero. The double-normal jump is \(-Hg\) by the Helmholtz equation in signed-distance coordinates, since the trace jump and its surface Laplacian vanish. Thus the normal-derivative jump of \(\partial_a Sg\) is \(a_T\cdot\nabla_\Gamma g-H(a\cdot\nu)g\). Add the outgoing solution of Dirichlet value \(f\) to the exterior piece only. The result has continuous value and new normal-derivative jump \({\cal D}_ag\), proving (1).

For the three Cartesian generators \({\cal D}_j\), injectivity and (1) give
\[
 [ {\cal D}_j,{\cal D}_l]=0,\qquad \sum_j {\cal D}_j^2=-k^2 I
\]
on smooth densities. For every \(\zeta\in\mathbb C^3\) their common eigenspace with eigenvalues \(\zeta_j\) is zero unless \(\zeta\cdot\zeta=-k^2\) (bilinear dot). On this complex quadric it is a line, namely the density of the interior wave \(e^{\zeta\cdot x}\). In fact the gradient of \(e^{-\zeta\cdot x}\mathcal P g\) vanishes, and \(O\) is connected. The phrase eigenvector here requires all three equations on the entire wall. An arbitrary eigenvector of just one compressed matrix can give a false candidate.

For axial incidence [one generator suffices](one-axial-generator.md) when the outer solid meets the axis. On a toroidal solid it needs one additional scalar sample.

## A finite descending sequence at an unperturbed shell

For \(D\Subset O\) with connected exterior, let \(T\) be the complex space of outer Neumann traces of all Dirichlet shell eigenfunctions at \(k^2\). With \(T_0=T\), compute
\[
 T_{r+1}=\{g\in T_r:{\cal D}_j g\in T_r,\quad j=1,2,3\}.
\]
These tests require the components outside \(T_r\), which can be kept as residuals in \(L^2(\Gamma)\). Each strict decrease costs at least one dimension. By \(r=\dim T\) the sequence is stationary; denote its value by \(V\). It is the largest subspace of \(T\) invariant under all three generators. Every common eigenvector initially in \(T\) remains in \(V\). On \(V\) simultaneous triangularization of the commuting complex endomorphisms gives common eigenvectors if \(V\ne0\). Equivalently, solve an ordinary eigensystem of the first matrix, restrict the second to each eigenspace, and restrict the third to the resulting common eigenspaces. By (1) **the common eigenvalue triples on \(V\) are exactly the exponential incidences that match**. A real plane wave requires \(\zeta=ikd\) with \(d\in S^2\). The [shell Cauchy criterion](shell-matching.md) supplies both implications. This is a finite number of exact subspace operations after computing the boundary fields. It does not presume a discretization has resolved the ranks.

If both obstacles are coaxial, rotations act on \(V\) and rotate its joint eigenvalue triples, by (1) and rotation covariance of the layer. The set of triples is finite, hence every orbit of the connected rotation group is a point. A complex vector fixed by all real rotations about \(d_0\) has zero transverse part. The only possible eigenvalues are consequently \(\pm ikd_0\). A nonzero \(V\) is then equivalent to at least one *physical* axial match. Common equatorial reflection exchanges the signs, so either sign matches exactly when \(V\ne0\). [BoundaryGeneratorSpace](../InverseScattering/BoundaryGeneratorSpace.lean) proves finite stabilization and the invariant subspace characterization. For a real trace space the [one-generator codimension bound](axial-invariant-space.md) excludes full invariance using only outgoing radiation. The [Jordan chain bounds](boundary-generator-chains.md) control the possible generalized eigenvectors by the available angular multiplicities. This argument applies at every finite multiplicity.

A shorter test uses the two axisymmetric parity trace spaces \(T_s\), \(s=\pm\), when both symmetries are present. For a real horizontal unit vector \(e\), use
\[
                   G_s(v,w)=({\cal D}_e v,{\cal D}_e w)_{L^2(\Gamma)}
                    \quad (v,w\in T_s).
\]
A nonzero vector in the Gram kernel gives an interior axisymmetric field with one horizontal derivative identically zero. Rotations give the other horizontal derivative as well. The field is locally a solution of the axial ODE, and unique continuation in connected \(O\) gives a global linear combination of \(e^{ikz},e^{-ikz}\). Parity selects just the cosine or the sine. Conversely either standing-wave match gives a nonzero null vector. Thus an axial traveling wave matches if and only if *both* Gram matrices are singular. An empty sector has no nonzero kernel. Each singular complex kernel has dimension exactly one even if the trace space has much higher dimension. In dimension two the test is the vanishing of two nonnegative Gram determinants computed from shell traces and the order-one azimuthal exterior Dirichlet solver on \(O\). No inner exterior scattering solve and no shape variation enter the construction. The [alternating flux conditions](transverse-mode-flux.md) provide necessary tests before evaluating these full Grams.

## Ellipticity and a quantitative angle with the shell space

At fixed \(k\) the principal symbol of \(\Lambda^+\) in this normal convention is \(-|\xi|\); the sign follows by differentiating the decaying half-space solution \(e^{-s|\xi|}\) along the exterior distance coordinate \(s\). The local elliptic boundary construction gives this same highest-order term on a smooth surface. Equivalently use the elliptic single layer, with principal symbol \(1/(2|\xi|)\), and the exterior jump \(-I/2+K'\) with lower-order \(K'\). [Galkowski–Marchand–Spence, normal convention and jump (3.20)](https://arxiv.org/pdf/2109.06017#page=13) · [Shen–Wang, radial DtN sign on a sphere](https://www.math.purdue.edu/~shen7/pub/SW_SINUM07.pdf#page=4)

Thus the principal symbol of the three-component system \({\cal D}\) is \(i\xi^\sharp+|\xi|\nu\). Subtracting \(ikd_jI\) changes only the order-zero part. For the two transverse components, with \(P=I-d_0d_0^{\mathsf T}\),
\[
 \|P(i\xi^\sharp+|\xi|\nu)\|^2
 =|\xi|^2\bigl(2-|\widehat\xi\cdot d_0|^2-|\nu\cdot d_0|^2\bigr)\ge|\xi|^2
\]
by orthogonality of the unit tangent and normal. Therefore the transverse system is overdetermined elliptic on the entire wall, including the poles of a surface of revolution. Its adjoint times itself is elliptic of order two. Parametrix estimates and compactness of \(H^1(\Gamma)\subset L^2(\Gamma)\) give
\[
  \operatorname{dist}_{H^1}(g,\ker{\cal D}_\perp)
          \asymp\|{\cal D}_\perp g\|_{L^2(\Gamma)^2}.
\]
For example, failure of the lower operator bound on the orthogonal complement would give unit \(H^1\) vectors with image tending to zero and a subsequence convergent in \(L^2\). The elliptic estimate upgrades this to \(H^1\) convergence; the limit lies in both the kernel and its complement. Elliptic regularity and (1) identify that smooth kernel with the two axial incident densities.

Within a single axisymmetric parity sector, equip the wall with \(H^1\) norm and its trace space with that inherited norm. Let \(\sigma_s\) be the minimum of \(\|{\cal D}_\perp v\|_2\) on its unit sphere, assuming \(T_s\ne0\). Let \(q_s\) be the actual standing trace. Its line is the full kernel *within that sector*. The sine of the angle from a line to a subspace is also the minimum sine from unit vectors of that subspace to the line (both squared cosines equal the squared norm of the projection of the unit line vector). Hence, for wall-dependent constants,
\[
 \sigma_s \asymp
       \frac{\operatorname{dist}_{H^1}(q_s,T_s)}{\|q_s\|_{H^1}} .
\]
This estimate is in \(H^1\). Converting a noisy finite matrix into a rigorously signed gap still requires approximation-error control. The operators characterize the physical lines at any real frequency; proving that every admissible shell misses at least one line remains open.
