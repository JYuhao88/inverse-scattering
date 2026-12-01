# Anchored continuation paths through analytic reference walls

Fix one plane wave with \(k>0\). Let \(D\) and its allowed
comparison solids be bounded connected smooth sound-soft domains
with connected exteriors. Start with the physical total-field
germ in the far zone determined by the complete complex far
field and the specified incident wave. A *continued path* below
is a continuous path \(\gamma:[0,\infty)\to\mathbb R^3\) with
\(\lvert\gamma(t)\rvert\to\infty\), carrying that germ by real-analytic
continuation from its far end along \(t>0\). At every positive
parameter the continued field is analytic in a three-dimensional
neighborhood of the point, with compatible germs along the
parameter. The path may enter the known solid. Its initial
point need not be on the known wall. This only assumes
continuation along the stated path and makes no single-valuedness
claim on a larger region.

## A singular endpoint forces a last hit

Either of the following is an anchor for a family of continued
paths.

1. One path starts at a point \(s\), and the modulus of some
   fixed ambient Cartesian derivative of its continued field
   is unbounded as \(t\downarrow0\).
2. Two paths start at the same \(s\), and some fixed ambient
   derivative of their respective continued fields has
   incompatible finite limits there. The derivative may have
   order zero, so a bounded jump in values is sufficient.

If \(C\) realizes the same datum, at least one of the paths
of an anchor meets \(\overline C\) at a **positive** parameter.
Indeed a path avoiding \(\overline C\) for all positive
parameters is in the connected physical exterior of \(C\).
On its entire positive tail and then throughout the path,
analytic continuation identifies the continued germ with
\(u_C\), starting with Rellich equality in the far zone.
Its endpoint \(s\) lies in the closure of that exterior.
The actual field has each fixed derivative continuous and
locally bounded up to a smooth sound-soft wall by elliptic
boundary regularity. This rules out the unbounded derivative
in the first case and the different limits in the second.
In the second case the same physical derivative at \(s\)
must be approached on both routes, even if the routes approach
from different directions. This step uses ambient derivatives,
rather than derivatives of a possibly nonsmooth parametrization.

This anchoring subsumes the real-ray blowup argument at a
[polar logarithmic singularity](polar-axis-log-monodromy.md#the-physical-candidate-list-and-the-other-sheets)
and also applies to
[bounded jumps across a triaxial focal disk](flat-carrier-triaxial-gap.md#a-value-jump-at-an-obliquely-illuminated-focal-disk).
In each case an application still needs the path and the
absence or classification of alternative last-hit points.

## Local jet tests for every potential hit

Suppose a route in the family meets \(\overline C\). The set of
hit parameters is compact because \(C\) is bounded and the
path escapes to infinity. Write \(t_*>0\) for its last hit and
\(x=\gamma(t_*)\). Then \(x\in\partial C\), and the germ \(V\)
carried by the path at \(x\) agrees with \(u_C\) on the local
connected exterior side of a wall chart. In fact the path enters
this side continuously just after \(t_*\) and its tail avoids
the whole closed comparison. Analytic identity from an open
neighborhood of a point on that tail in the chart gives equality
on the exterior side. Thus \(V=0\) on the local smooth comparison
wall by continuity.

The real and imaginary parts of the germ are nontrivial as germs.
In the far zone, each has a unit-amplitude incident sinusoid
along an incident-axis sequence while the scattered field tends
to zero. A germ vanishing identically farther along the continued
path would propagate that identity back to the far germ.
At a joint zero let \(P,Q\) be the first nonzero homogeneous
Taylor polynomials of the real and imaginary parts. Parametrize
the smooth comparison wall near \(x\) and rescale. The leading
orders of each quadrature separately show that \(P,Q\) vanish
on its tangent plane. A real homogeneous linear form defining
that plane divides both polynomials. A nonzero germ value or the
absence of such a common factor excludes this last hit. In
particular a joint zero with two independent real gradients
does not stop the argument. [Exterior path version of the
tangent test](nonanalytic-wall-shadows.md#passage-through-zeros-with-no-common-tangent-factor)

Call a label \((\gamma,t,\ell)\) *discardable* if
\(x=\gamma(t)\) is on \(\partial D\), the whole later path is in
\(X_D\), and \(\ell=0\) defines the tangent plane of \(\partial D\)
there. No distinct matching comparison can use this label.
Its actual wall would have the same tangent, and the common path
tail makes the contact accessible from the unbounded common exterior.
The [accessible tangency theorem](../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)
then gives equality. In particular, at a wall crossing with
nonzero physical normal trace and with the stated outward tail,
the wall point cannot be a last hit for any distinct match. The
continued germ agrees there with the actual reference on the
local exterior, and a nonzero real or imaginary gradient makes
the reference tangent the only common linear factor. This case
does not require a nonanalytic point of \(\partial D\), nor a
nonzero Neumann trace elsewhere.

**Single-anchor certificate.** If every positive-parameter
point on the routes of an anchor either has no possible tangent
label or has only discardable labels, the original datum
identifies \(D\) among all the stated smooth connected
comparisons. This includes touching and crossing candidates.
The proof uses the singularity to force a hit and the real
ambient jets to identify its tangent. The routes need not be
straight or respect an axis or a reflection.

## Combining several finite sets of labels

Suppose there are finitely many anchors for this same measured
germ. Each has one or two specified routes, and after the
discardable labels are removed each anchor has a finite list
of remaining labels. Count a tangent linear form up to
nonzero real scalar. Form a graph with one class of vertices
per anchor. For two labels from different classes, keep an edge
only if they meet the following necessary conditions.

- Neither label's physical hit point is on the other label's
  route strictly after its selected hit time.
- If the physical hit points coincide, their tangent planes
  agree and the two continued germs there agree.

The first condition follows from the definition of a **last**
hit. For the second, a smooth wall has one tangent plane.
Both continued germs agree with the same actual \(u_C\) on
the connected exterior side of one sufficiently small wall
box, so analytic identity makes the two germs equal. One can
certify incompatibility by finding any differing derivative
of the given analytic germs. These tests do not assume
convexity of the comparison.

Every distinct comparison chooses a remaining label in each
anchor, and the chosen labels form a clique meeting all
classes. Thus the absence of such a clique excludes every
distinct comparison even when none of the anchor classes is
empty individually. There is also a finite bound on the number
of distinct comparisons. Within any fixed anchor, two
comparisons cannot use the same label: the common path tail
makes their contact accessible, and the shared tangent plane
forces equality. Therefore the number of distinct
comparisons other than \(D\) is bounded above by the minimum,
over anchor classes, of the number of vertices in transversals
that pass the graph test. Here a transversal means a clique
having one vertex in each anchor class. These tests give
necessary conditions on the last hits. They do not reconstruct
a wall from a clique of labels.

All these certificates use the exact continued field. If a
monodromy calculation supplies two limits at a bounded
singularity, it suffices to verify one unequal derivative
limit there. To finish uniqueness one must also control the
joint zeros and their tangent factors on the selected routes.
Analyticity of the wall alone provides neither the singular
anchor nor that control.


A real-analytic path segment with a slightly extended parameter
interval has only finitely many joint zeros on its compact
subinterval unless it is entirely in the joint zero set.
The far-zone modulus bound removes all sufficiently late
parameters. Near a singular anchor an asymptotic with a nonzero
leading term can remove the initial interval. An unbounded
ordinary parameter derivative on a smooth path through its
endpoint also supplies an anchor of the first kind if the path
extends smoothly with bounded derivatives there, by the chain
rule. These reductions leave finitely many actual joint
zeros at which the tangent factors or graph labels must be tested.
