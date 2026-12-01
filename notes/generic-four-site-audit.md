# Independent audit of the two- and four-site genericity proof

The [generic smooth-shape argument](generic-shape-extensions.md) works
classically on an open \(C^\infty\) normal-graph chart of bounded
connected sound-soft domains with connected exteriors. For a residual
set in the unrestricted chart, every positive \(k\) and every unit
incidence \(d\) identify the reference among smooth sound-soft
competitors with connected exteriors. In particular, this is a
one-experiment uniqueness conclusion on each member of a residual
set. The proof uses separate residual conditions on the reference
field in the exterior and on the reference wall itself.

At **fixed** \(k,d\), only one observation site and five boundary
marks are needed. The two- and four-site counts address the extra
continuous experiment parameters.

For each tested pair the total field is the prescribed plane wave plus its outgoing scattered part. It solves the scalar Helmholtz equation on the exterior and has zero Dirichlet trace on the whole wall. The data compared for that pair are the complex far-field coefficients for that same frequency and direction.

The [revised native submission](../experiments/danus/single-wave-uniqueness/benchmark-results/2a679c2d68ca9a20.md) received a positive model verdict after its standalone statement made the sound-soft equation and all quantifiers explicit. A separate [native rank derivation](../experiments/danus/single-wave-uniqueness/benchmark-results/3e8c0a335791c6ba.md) handles all finite site counts. These records are internal reviews. The formalized implications are identified below.

## The analytical rank input

At \(n\) distinct points of the current exterior, use ordinary
outgoing Dirichlet Green functions. The shape derivative with real
normal velocity \(h\) is the outgoing solution with Dirichlet value
\(-h\,\partial_\nu u\). A failure of surjectivity onto
\(\mathbb C^n\) as a real space is equivalent to the existence of
\(c\in S^{2n-1}\subset\mathbb C^n\) for which
\[
 \operatorname{Im}(gp)=0,\qquad
 g=\partial_\nu u,\qquad p=\partial_\nu\sum_j c_jG_{x_j},
\]
on the entire wall. A sign convention in Green's formula changes the
sign of the functional, with no effect here. The pairing is bilinear.
To differentiate the Green normal trace, keep \(x_j\) fixed, subtract
the free-space source potentials, and differentiate their outgoing
homogeneous Dirichlet corrections. In a shape slice whose velocities
vanish near the selected marks, the physical marks and normals are
fixed. The derivative of each normal trace at its mark is exactly
the normal derivative of the corresponding differentiated field.
Smooth joint dependence on deformation and wave data on separated
parameter sets follows from the pulled-back solution and normal-trace
maps in the cited direct problem. Those theorems are stated for a
connected reference with connected exterior. For a multi-component
reference the same argument needs the corresponding combined-field
dependence on the finite union of wall components. [Kirsch's
shape formula](https://doi.org/10.1088/0266-5611/9/1/005) ·
[Potthast's differentiability proof](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/POT94.pdf) ·
[Dalla Riva–Luzzini–Musolino, Theorems 4.1 and 4.3](https://arxiv.org/pdf/2110.05393#page=11)

On a boundary coordinate patch where \(g\ne0\), write
\(g=a e^{i\theta}\) and \(p=b e^{-i\theta}\), with \(a>0\) and \(b\)
real. The differentials of \(\theta\) and \(b/a\) are nonzero on
dense open subsets of this patch. Otherwise one of the scalar
functions is locally constant. A constant phase for \(g\) gives
zero Cauchy data for the imaginary part of a constant phase rotation
of \(u\). Extend that field by zero through the patch to apply
constant-coefficient unique continuation. Its imaginary incident
plane wave has nondecaying values along the incident ray, contrary
to the outgoing scattered \(O(r^{-1})\) bound. Likewise a locally
constant \(b/a=B\) gives zero Cauchy data for
\(\sum_j c_jG_{x_j}-B\overline u\). Its equality to zero throughout
the punctured connected exterior contradicts its nonzero
distributional source. Finitely many punctures do not disconnect the
open exterior in dimension three, and the Green singularities are
locally integrable. No analyticity of the shape chart wall was used.

Choose a mark \(y_0\) where these two differentials are nonzero,
and a tangent vector \(v\) where both evaluations are nonzero.
Along \(y=y_0+tv\) in local coordinates the imaginary cross
bracket has leading term
\[
 \operatorname{Im}\bigl(g(y)p(y_0)+p(y)g(y_0)\bigr)
   =-a(y_0)^2\,d_v(b/a)\,d_v\theta\,t^2+O(|t|^3).
\]
On the two-dimensional wall the normal kernel, with normal into the
exterior, has principal symbol \(-|\xi|\) in orthonormal coordinates
at \(y_0\). The fixed-output kernel therefore has leading singularity
\(C|y-y_0|^{-3}\) with \(C\ne0\), and an order-zero error bounded by
\(O(|y-y_0|^{-2})\) off the diagonal. The last bound follows by
dyadic integration of the symbol estimate. The imaginary part of
the outgoing kernel is smooth. One way to see this is to compare
with the real Dirichlet solution on an annular truncation at a
nonresonant radius. The difference factors through the outer
sphere, separated from the inner wall. The inner-to-sphere and
sphere-to-inner trace maps are smoothing by elliptic regularity for
separated boundary components. Nonresonant radii exist by strict
domain monotonicity of the Dirichlet eigenvalues of the connected
truncation. [Girouard–Karpukhin–Levitin–Polterovich,
Helmholtz DtN principal symbol](https://arxiv.org/pdf/2102.06594#page=12)

Consequently the row differentiating the real phase constraint
at \(y_0\) has a nonzero \(|t|^{-1}\) term along this ray, plus
a bounded error. Rows at all other finitely many marks have smooth
kernels there. Testing compactly supported velocities away from
the marks therefore makes these rows linearly independent. This
suffices for surjectivity onto the selected finite set of rows.
One can choose separated supports using the finite-linear-algebra
argument in [LocalizedRows.lean](../InverseScattering/LocalizedRows.lean).
The one-dimensional meridional analogue cannot infer independence
from this principal power: \(t^2\) cancels its \(|t|^{-2}\) kernel.
It requires the distinct lower-order logarithmic term of the
[meridional argument](meridian-phase-jets.md#the-logarithmic-term-in-the-localized-normal-kernel).

## Compact nuisance tests and the count

Let \(b\) count the continuously varied experiment parameters.
A putative loss of \(n\)-site real shape rank has nuisance dimension
\(3n+(2n-1)+b\), accounting for the sites and the normalized
annihilator. Use \(5n+b\) independent mark rows at a bad tuple.
Their full-rank minor persists on a product of an open shape
neighborhood \(U\) and an open nuisance neighborhood. Shrink the
second factor to a compact coordinate box contained in the
admissible region of distinct exterior sites, with the original
tuple in its interior. The zero projection over this box is
relatively closed in \(U\). Through any point of \(U\), vary the
shape along the finitely many fixed directions realizing the minor.
The finite-dimensional implicit function theorem makes the joint
zero set a \(C^1\) submanifold of codimension equal to the row count.
Its projection into the shape slice has measure zero because the
codimension exceeds the nuisance dimension. Thus the closed bad
projection has empty interior in \(U\), and is nowhere dense in the
whole chart. The latter follows by taking its closure and noting
that the extra points lie in \(\partial U\). The smooth chart and
the nuisance space are second countable, so a countable collection
of such tests covers every bad tuple. This avoids projecting over
unbounded frequency, over site collisions, or up to the obstacle
wall in a single step.

For the second step, fix \(n\) rational Cartesian lines and use
one site parameter on each line. The observations give \(2n\)
real equations and \(n+b\) nuisance variables. Apply the same
argument at each full-shape-rank observation tuple whenever
\(n>b\). The residual set from the first step excludes the
remaining bad tuples. The integer counts are as follows.

| Experiment parameters varied | \(b\) | Sites \(n\) | Boundary marks \(5n+b\) |
| --- | ---: | ---: | ---: |
| Neither \(k\) nor \(d\) | 0 | 1 | 5 |
| \(k\), with \(d\) fixed | 1 | 2 | 11 |
| Both \(k\) and \(d\) | 3 | 4 | 23 |

There are countably many tuples of rational lines. A smooth surface
patch has a coordinate two-plane projection that is a local
diffeomorphism on a subpatch, since one of the three \(2\times2\)
coordinate minors is nonzero. Choose \(n\) distinct rational
coordinate pairs in its open image. Their preimages are distinct
sites on \(n\) lines in the countable family. This step requires
lines with any of the three coordinate directions, rather than one
prescribed line direction.

## Exposed and smaller competitors

If a competitor protrudes, choose an interior point of it outside
the closed reference and a path to the far zone within the reference
exterior. The last intersection with the compact competitor is a
boundary point at positive distance from the reference. A local
surface box there has a connected exterior side. It meets the
subsequent path segment and hence lies in the unbounded common
exterior. Equal data force the reference total field to vanish on
the exposed patch by Rellich and continuity. The rational-line
condition rules this out, also for a crossing competitor.

For a proper smaller competitor reverse this exposure argument.
The competitor field is analytic across an exposed patch of the
reference wall and vanishes there. Its complex normal derivative
cannot vanish on that entire patch, by zero-Cauchy continuation and
nontrivial incident plane wave. At a point where a real or imaginary
quadrature has nonzero derivative, the analytic implicit function
theorem gives a local analytic hypersurface. The smooth reference
patch is locally an open piece of that hypersurface by the
dimension and local graph theorem. Generic absence of all analytic
patches is a separate residual condition in the \(C^\infty\) chart.
On any fixed graph box an analytic patch would give finite uniform
bounds \(A B^j j!\) for one sequence of tangential derivatives.
Each closed class with prescribed \(A,B\) is nowhere dense by a
localized high-frequency perturbation small in the finitely many
seminorms defining a chart neighborhood. Count over rational boxes
and integers \(A,B\). This smaller-competitor argument does not
carry over to a chart of analytic reference walls. A zero-free
escape path in place of the exposed-patch argument only handles
competitors that necessarily cross that path.

## Formalization boundary

[ShapePathAvoidance.lean](../InverseScattering/ShapePathAvoidance.lean)
checks the lower-dimensional-image step once the countable
differentiable chart cover of the bad projection is supplied.
[LocalizedRows.lean](../InverseScattering/LocalizedRows.lean) checks
normalization of a velocity outside the span of nuisance rows,
and [MeridianPhaseJet.lean](../InverseScattering/MeridianPhaseJet.lean)
checks the quadratic bracket and meridional logarithmic obstruction.
[ExteriorRellich.lean](../InverseScattering/ExteriorRellich.lean)
checks equality of the physical fields on the connected common
exterior from equal physical far fields. [RationalLineWitness.lean](../InverseScattering/RationalLineWitness.lean)
now lifts any finite number of distinct rational pairs from an open
coordinate projection to distinct physical sites on the surface.
Its four-site theorem deduces containment from equal far fields,
given that local projection property and the explicit absence of four
simultaneous rational-line zeros in the comparator's exterior.
The [DevCloud audit](../experiments/devcloud/README.md) covers all
three declarations. [RegularWallProjection.lean](../InverseScattering/RegularWallProjection.lean) now proves the open projection property itself from a local C¹ parametrization whose derivative is injective. Its physical corollary uses those charts and the explicit four-zero exclusion. The physical
shape derivative, DtN kernel expansion, compact-cover category
argument in the smooth chart, and analytic-wall conclusion above
remain paper inputs. The residual theorem gives neither a
certificate for a prescribed individual wall nor openness of
global uniqueness against unrestricted comparisons.
