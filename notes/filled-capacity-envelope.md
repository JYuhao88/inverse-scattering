# A filled capacity envelope from one reference field

Fix a bounded connected smooth sound-soft domain \(D\subset\mathbb R^3\)
with connected exterior, a unit incident direction \(d\), and \(k>0\).
Let \(u_D=e^{ikd\cdot x}+u_D^s\) be the physical total field, with incident
amplitude one. Write \(\nu_D\) for the normal pointing into the exterior
and set
\[
 d\mu_D(y)=\frac{|\partial_{\nu_D}u_D(y)|}{4\pi}\,dS_y,\qquad
 M=\mu_D(\partial D),\qquad
 P(x)=\int_{\partial D}\frac{d\mu_D(y)}{|x-y|}.
\]
Define \(L=\{P\ge1\}\) and \(H=\operatorname{int}L\setminus\overline D\).
Both sets are bounded. Capacity is normalized for the kernel
\(1/|x-y|\), so \(\operatorname{cap}(\overline B_r)=r\).

For any smooth bounded connected sound-soft \(C\) with connected
exterior and the same complex far field at \((k,d)\), write \(G\)
for the unbounded component of
\((\mathbb R^3\setminus\overline D)\cap
 (\mathbb R^3\setminus\overline C)\). Its closed filled complement
\(K=\mathbb R^3\setminus G\) satisfies
\[
 \overline D\cup\overline C\subseteq K\subseteq L,\qquad
 \operatorname{cap}(K)\le\operatorname{cap}(L)=M.             \tag{1}
\]
If \(C\not\subset D\), the stronger necessary inequalities are
\[
 \lambda_3(H)<k^2,\qquad
 |H|>2|B_{\pi/k}|,\qquad
 M^3>\frac{3|D|}{4\pi}+2\left(\frac{\pi}{k}\right)^3.       \tag{2}
\]
The Dirichlet eigenvalues here include multiplicity and use
\(H^1_0\) on the stated open set. An empty set has infinite
Dirichlet levels. Neither \(K\) nor \(H\) needs a smooth boundary.

## Layer bound and the exact envelope capacity

The outgoing single-layer representation with density equal
up to sign to the total normal derivative gives
\(\lvert u_D^s(x)\rvert\le P(x)\) in the exterior of \(D\),
also on its wall by continuity. The representation follows
by outgoing Green's formula for the scattered field and
interior Green's formula for the entire incident wave.
The potential \(P\) is continuous on all of \(\mathbb R^3\),
superharmonic in distributions, harmonic off \(\partial D\),
and \(P(x)=M/|x|+O(|x|^{-2})\) at infinity. Continuity through
the wall follows from the locally integrable \(1/|x-y|\)
singularity and the bounded density on a smooth surface.
[Physical single-layer normalization](capacity-obstruction.md)

Rellich and unique continuation give \(u_D=u_C\) in \(G\).
Each point of \(\partial K=\partial G\) belongs to at least
one of the physical walls and to neither open solid. Indeed
a point in the open common exterior has a connected small
ball there, so cannot be a boundary point of its component
\(G\). Thus \(u_D\) has zero exterior trace on \(\partial K\)
by continuity from \(G\) and the appropriate obstacle's
Dirichlet condition. Since the incident amplitude is one,
\(P\ge1\) there. The minimum principle for continuous
superharmonic functions on the bounded open
\(\operatorname{int}K\) gives \(P\ge1\) throughout \(K\).
No assumption that the common exterior itself is connected
was used. In particular \(\partial D\subset L\), also directly
from the reference Dirichlet trace. [Filled discrepancy
chambers](matching-inner-envelope.md)

To prove the exact capacity in (1), let \(v=\min(P,1)\).
The bounded surface density has finite Newtonian energy,
so \(P\) has square-integrable gradient and \(v\) belongs to
the homogeneous Sobolev energy space \(D^{1,2}(\mathbb R^3)\).
The potential equation \(-\Delta P=4\pi\mu_D\) gives
\[
 \int_{\mathbb R^3}|\nabla v|^2
     =\int_{\mathbb R^3}\nabla P\cdot\nabla v
     =4\pi\int v\,d\mu_D=4\pi M.                            \tag{3}
\]
The first equality uses the gradient of the truncation
almost everywhere. For the second, use energy approximation
and the ordinary continuous trace on the smooth source wall.
The compact support of \(\mu_D\) is in \(L\), where \(v=1\).

The minimum of two superharmonic functions is superharmonic.
Since \(v=1\) on \(L\) and agrees with \(P\) and is harmonic
off \(L\), the nonnegative measure
\(\nu=-\Delta v/(4\pi)\) is supported on \(L\).
It has total mass \(M\), as follows by integrating the normal
derivative over a large sphere where \(v=P\), or by testing
its distribution against cutoffs equal to one on \(L\).
For any smooth compactly supported \(w\ge1\) near \(L\),
\[
  \int\nabla v\cdot\nabla w=4\pi\int w\,d\nu\ge4\pi M .
\]
Cauchy–Schwarz and (3) make the energy of \(w\) at least
\(4\pi M\). Conversely \(v\) is an admissible limit in the
Dirichlet variational characterization of capacity: multiply
by \(1+\epsilon\), cut off at large radius, then mollify
with small radius. Continuity and compactness ensure the
approximants are at least one on a neighborhood of \(L\).
Letting the errors tend to zero yields
\(\operatorname{cap}(L)=M\). This is the standard
Dirichlet-energy normalization \(\inf\|\nabla w\|_2^2/(4\pi)\).
Monotonicity proves the capacity bound for \(K\). This
argument also gives \(v\) as the equilibrium potential
of \(L\). [Newtonian capacity and its energy convention,
De Philippis–Marini–Mukoseeva, §1](https://arxiv.org/pdf/1901.11309#page=2)

## A strict gap beside the protruding wall

Assume \(C\not\subset D\). Since smooth domains are regular
open, some point of \(C\) lies outside \(\overline D\).
Join it to infinity in the connected exterior of \(D\).
The path has a last hit on \(\partial C\) at positive
distance from \(\overline D\). A local smooth chart there,
disjoint from \(\overline D\), has its exterior side in
\(G\) and its interior side in \(C\). In particular it
gives a smooth exposed patch \(\Sigma\subset\partial K\)
in the exterior of \(D\), with \(u_D=0\) on \(\Sigma\).

The inequality \(P\ge1\) cannot be equality throughout
such a patch. Suppose otherwise and take a connected
smaller patch. For each \(x\) on it the Green layer triangle
inequality must be equality. Its unit complex integrand
phase is therefore constant on the source support,
for \(\mu_D\)-almost every source point. Set
\(g(y)=\partial_{\nu_D}u_D(y)\); it is nonzero on some
open patch of the source wall by boundary Cauchy
uniqueness, and is smooth there. Continuity in the source
variable upgrades the phase relation to every point of
this source patch. For any fixed \(y_0\) on the patch
and any \(y\) on it, the relation says
\[
 e^{ik(|x-y|-|x-y_0|)}\frac{g(y)}{g(y_0)}
                   \quad\hbox{is positive real}.
\]
Tangential differentiation in \(x\) then gives equality
of the tangential projections of
\((x-y)/|x-y|\) and \((x-y_0)/|x-y_0|\).
At a fixed \(x\) a given tangential projection allows
at most two unit directions in \(\mathbb R^3\). The
entire two-dimensional open source patch cannot lie
in the corresponding two rays. This contradiction
gives a point of \(\Sigma\) with \(P>1\).

A small ball about this point lies in \(H\) and contains
both an open portion of \(G\) and an open portion of the
local interior side of \(C\). Let \(\Omega\) be the connected
component of \(\operatorname{int}K\setminus\overline D\)
containing that interior side after shrinking the ball.
It lies in one component of \(H\) which also contains
the open portion in \(G\), disjoint from \(\overline\Omega\).
In particular \(H\) has an open region beyond this
discrepancy component.

The same ball gives an open subset of \(G\) on which
the equilibrium potential of \(L\) is one. The equilibrium
potential of the compact set \(K\) is harmonic and strictly
less than one in the connected unbounded \(G\), by the
maximum principle and its decay at infinity. If the two
capacities in (1) were equal, the equilibrium potential
of \(L\) would also minimize the energy under the
\(K\)-constraint. Strict convexity in the homogeneous
energy space would identify the two potentials, a
contradiction on this open subset. Thus protrusion
forces \(\operatorname{cap}(K)<M\). This step concerns
the potential only in \(G\), so irregular points of
\(\partial K\) cause no difficulty.

## Dirichlet and volume costs of the discrepancy chamber

The boundary of \(\Omega\) is contained in
\(\partial K\cup\partial D\): an open-set component in
Euclidean space has no frontier in that open set.
Both real quadratures of \(u_D\) vanish there. They
are in \(H^1_0(\Omega)\), including for a nonsmooth
chamber. The classical gradient is bounded on this
bounded reference exterior up to its wall. A nearest
boundary segment therefore gives
\(\lvert u_D(x)\rvert\le C\,\operatorname{dist}(x,\partial\Omega)\).
Multiplying by a distance cutoff that removes a
shrinking boundary collar gives convergence in \(H^1\).
For the gradient error use this linear bound and the
vanishing volume of the interior collar. Each cutoff
field then has compact support in \(\Omega\) and can be
mollified there. The two quadratures solve the weak
Dirichlet eigenvalue equation at \(k^2\).

They are linearly independent over \(\mathbb R\), since a
dependence on \(\Omega\) would continue throughout the
reference exterior and contradict the two independent
nondecaying incident sinusoidal phases. The first
Dirichlet eigenvalue of the connected \(\Omega\) is
simple, so its ground state lies strictly below \(k^2\).
Thus the ground state and the two real quadratures yield
three independent trials of shifted energy at most zero
on their span. Extend them by zero to \(H\). If
\(\lambda_3(H)\ge k^2\), there are at most two strict
lower eigenfunctions. A nonzero vector in the
three-dimensional trial span orthogonal to them must
have shifted energy zero and be a \(k^2\)-eigenfunction
of \(H\), by its spectral decomposition. It vanishes
on the open portion of the same \(H\)-component in \(G\)
found above. Unique continuation on that component
gives a contradiction, since the vector is supported
in \(\overline\Omega\). This proves the strict first
inequality in (2).

Choose a nonzero real combination of the two quadratures
with zero integral on \(\Omega\). Its positive and negative
parts are both nonzero. Each is a Dirichlet trial
on its open sign set with Rayleigh quotient \(k^2\).
For the zero-trace assertion, truncate first at a
positive level and use continuity and the zero outer
trace, then let the truncation level tend to zero.
Testing the eigenvalue equation with the two sign
parts gives their Rayleigh quotients. The
Faber–Krahn inequality bounds each sign set's volume
below by \(|B_{\pi/k}|\), since the first Dirichlet
frequency of a ball of radius \(b\) is \(\pi/b\).
Thus \(|\Omega|\ge2|B_{\pi/k}|\). The open gap in \(H\)
makes \(|H|>|\Omega|\) and \(K\) contains the disjoint
open sets \(D,\Omega\), so
\(|K|\ge |D|+2|B_{\pi/k}|\).
The isocapacitary inequality and \(\operatorname{cap}(K)<M\)
give the last inequality in (2). See the normalization
\(\operatorname{cap}(\overline B_r)=r\) above.
[Chamber sign-set bound](nodal-count.md) ·
[Isocapacitary inequality,
De Philippis–Marini–Mukoseeva, §1](https://arxiv.org/pdf/1901.11309#page=2)

## From a one-sided test to identification

Any one of
\[
 \lambda_3(H)\ge k^2,\qquad
 |H|\le 2|B_{\pi/k}|,\qquad
 M^3\le\frac{3|D|}{4\pi}+2\left(\frac{\pi}{k}\right)^3
\]
rules out protrusion. A certified enclosing open set for \(H\)
can supply a lower bound on \(\lambda_3(H)\) by domain
monotonicity. The last test uses only the reference wall
flux integral and volume of \(D\). It need not evaluate
the level set \(L\).

To exclude a proper smaller competitor as well, one
sufficient condition is \(\lambda_3(D)\ge k^2\). A component
of \(D\setminus\overline C\) supports the two independent
candidate quadratures and its simple ground state as
above. They vanish on the component's whole boundary,
since \(G\) is now the exterior of \(D\). Zero extension
to \(D\), projection off the strictly lower modes of
\(D\), and unique continuation from the open set \(C\)
give the same contradiction at the equality endpoint.
Alternatively assume that one point of the wall of \(D\) is nonanalytic.
Containment gives \(G=\mathbb R^3\setminus\overline D\), so
each shared boundary point is accessible from \(G\). At a
contact the two tangent planes coincide by containment. The
[accessible tangency theorem](../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)
then gives equality. Thus any distinct match satisfies
\(\overline C\subset D\). The [analyticity of strictly enclosing
comparisons](../experiments/danus/single-wave-uniqueness/benchmark-results/11869d7475e9851c.md)
applied with inner reference \(C\) makes all of \(\partial D\)
real analytic, contrary to its prescribed nonanalytic point.
Either route, combined with the one-sided test, certifies
uniqueness among all smooth connected comparisons with
connected exterior, including those initially allowed to
cross or touch the reference.
[Nested contact exclusion](touching-nodal-boundaries.md) ·
[Analytic outer-wall obstruction](analytic-boundary.md)
