# An energy test for a prescribed or nearly covered core patch

Let \(B\) be a smooth bounded measuring core with \(\overline B_0\Subset B\)
a fixed smaller core. All comparison obstacles \(C\) below have
\(\overline C\subset\overline B_0\), smooth wall and connected exterior.
Assume the complement of \(\overline B_0\) is connected. Let
\(P\subset B\cap\{z=0\}\) be compact, with positive planar area. Use the
interior planar \(L^2\) trace, and define
\[
 X_P=\{v\in H^1_0(B):\ \operatorname{Tr}_P v=0\},\qquad
 q(v)=\int_B (|\nabla v|^2-k^2|v|^2).
\]
Suppose the first Rayleigh level on \(X_P\) is strictly above \(k^2\).
For a prescribed outer trace \(f\), let
\[
 \begin{split}
 m_P(f)&=\min\{q(v):v\in H^1(B),\
                \gamma_{\partial B}v=f,\ \operatorname{Tr}_P v=0\},\\
 Q_P(f,g)&=\operatorname{Re}\langle g,f\rangle_{\partial B}-m_P(f).
 \end{split}
\]
An outer collar lift of \(f\) makes the affine class nonempty.
Coercivity of \(q\) on \(X_P\) and Lax–Milgram give its unique minimizer
and bounded dependence on \(f\in H^{1/2}(\partial B)\). The test uses
the measured traces \((f,g)\) of a single real quadrature of the
continued total field on \(\partial B\).

If \(\overline C\) contains \(P\), the quadrature extended by zero
through \(C\) is an eligible competitor in \(m_P\). Green's identity
in \(B\setminus\overline C\) gives
\(q(u_C)=\operatorname{Re}\langle g,f\rangle\) at a data match, since
the physical trace on \(\partial C\) is zero. Thus \(Q_P(f,g)\ge0\)
is necessary. Strict measured negativity excludes all such
comparisons. This condition can hold independently of the number of
negative modes of the uncut core. [Unpinned core inertia](triaxial-core-k6-index.md)

If \(P\subset P'\Subset B\) then \(m_P(f)\le m_{P'}(f)\) and
\(Q_{P'}\le Q_P\), since the enlarged pin reduces the admissible set.
For increasing pins \(P_j\) that cover \(P'\) up to planar measure
zero and start with a coercive pin, \(m_{P_j}(f)\uparrow m_{P'}(f)\).
In fact their minimizers have a common upper energy bound from an
outer collar lift. Subtract that lift and use coercivity on the
first pinned space to bound the minimizers in \(H^1\). A weak limit
has zero trace on every \(P_j\) and therefore on \(P'\). Strong
\(L^2\) convergence and weak lower semicontinuity of the gradient
give the matching lower bound on the limiting energies. In
particular, a strictly negative full-disk test already gives a
strictly negative proper pin in any coercive exhaustion of the disk.

## Approximate pins by vertical coverage

Assume the reference data have a Helmholtz realization on the
connected exterior of \(\overline B_0\), so that the core Cauchy traces
of the tested quadrature are determined there by the far field. If
\(Q_P(f,g)<0\), there exist \(\delta,b>0\) such that every comparison
in the above fixed core class with
\[
 \left|P\setminus
 \left\{x'\in P:\ \exists t\in[-\delta,\delta],\
                         (x',t)\in\overline C\right\}\right|
 \le\delta
\]
has complex far field at \(L^2(S^2)\) distance at least \(b\) from
the reference. The two occurrences of \(\delta\) are tolerances for
height and planar area, respectively. Separate tolerances can be
used. The obstacle can have arbitrary holes in the covered portion
and need not contain any fixed point of \(P\) itself.

Suppose otherwise that a sequence has far fields converging to the
reference, height tolerances \(\delta_j\to0\), and uncovered areas
tending to zero. Write \(G_j\) for the covered horizontal points.
It is measurable as the compact projection of the closed
obstacle intersected with a compact vertical slab. The zero
extensions of physical fields are continuous and are \(H^1\)
on the fixed ball. On almost every vertical line the
absolutely continuous representative equals the continuous one.
At each covered coordinate on those lines there is a zero at
some height of modulus at most \(\delta_j\), hence the
one-dimensional fundamental theorem and Cauchy–Schwarz give
\[
 \int_{G_j}|\operatorname{Tr}_P u_j|^2
       \le\delta_j\int_{P\times[-\delta_j,\delta_j]}
                                  |\partial_z u_j|^2 .
\]
No measurable selection of heights is used. This is the same
slice estimate as for the [projected disk](projected-focal-disk.md)
and its [Lean interval theorem](../InverseScattering/ProjectedDiskTrace.lean).
For every \(H^1\)-bounded sequence to which it applies, the weak
limit has zero trace on \(P\). On \(G_j\) the trace converges to
zero in \(L^2\); on the omitted sets its integral against any
bounded test tends to zero by the uniform \(L^2\) trace bound
and their vanishing area.

To get the needed uniform bound, use the complex physical
fields, subtract an incident lift supported near the truncating
sphere, and apply the [fixed-sphere energy identity](subcritical-carrier-triaxial-gap.md).
More explicitly, if \(p\) is the fixed incident wave, put
\(w_j=u_j-(1-\chi)p\) with \(\chi=1\) near \(\overline B_0\cup P\)
and zero near a large truncating sphere, using zero extension
through \(C_j\). Near the sphere this is the outgoing scattered
field. The fixed smooth volume source and the real part of the
outgoing spherical DtN give
\[
       \|\nabla w_j\|_2^2-k^2\|w_j\|_2^2\le C\|w_j\|_2.
\]
If the \(H^1\) norms were unbounded, normalize by them and
take weak \(H^1\), strong \(L^2\) limits. In the fixed exterior of
\(\overline B_0\) the limit is zero by Rellich and continuation.
This uses the outgoing Green formula on an intermediate free
sphere and the fact that the normalized far fields tend to zero.
The normalized limit therefore lies in \(H^1_0(B)\). The same
slice estimate applies after normalization and forces it into
\(X_P\), since the lift vanishes near the relevant slices.
The normalized energy inequality and the strict Rayleigh bound
force the limit to be zero, contradicting the unit \(H^1\) norms
by strong \(L^2\) convergence and the energy inequality.

For the unnormalized sequence we can now pass to a weak \(H^1\)
limit \(u\) and identify it with the reference on the fixed
exterior of \(\overline B_0\) by the same far-field argument.
Interior estimates on the free collar of \(\partial B\)
upgrade convergence of both Cauchy traces there to strong
convergence. The limit has zero trace on \(P\) by the slice
estimate. For the tested real quadrature, weak lower
semicontinuity in the exact physical Green identities gives
\[
   m_P(f)\ \le\ q(u)\ \le\
       \lim_j q(u_j)=\operatorname{Re}\langle g,f\rangle_{\partial B},
\]
where \(u,u_j\) in this last formula denote that quadrature.
This contradicts \(Q_P(f,g)<0\).

## An explicit coercive partial disk and a one-dimensional bound

For the triaxial core in the \(k=6\) benchmark, let \(r_0=9/25\),
\(A^2=8+r_0^2\), \(D^2=3+r_0^2\), and put
\[
 s(x')=x_1^2/A^2+x_2^2/D^2,\qquad
 P=\{z=0,\ s(x')\le1/2\}.
\]
This is a proper patch strictly inside the filled reference focal disk.
In fact the maximum of \(x_1^2/8+x_2^2/3\) over \(P\) is
\(\frac12\max(A^2/8,D^2/3)<1\). A vertical fiber at \(s<1\)
is \((-h,h)\) for \(h=r_0\sqrt{1-s}\). On \(P\), zero trace at
zero splits the fiber into two Dirichlet intervals of lengths
at most \(r_0\). Outside \(P\), its full length is at most
\(\sqrt2\,r_0\). One-dimensional Poincaré applied on these
fibers, followed by Fubini, proves
\[
      \inf_{v\in X_P\setminus\{0\}}\frac{\|\nabla v\|_2^2}{\|v\|_2^2}
         \ge \frac{\pi^2}{2r_0^2}>36 .
\]
This follows for \(H^1\) functions by the almost-everywhere
trace and slice relations with zero outer trace. The pin may
also be any larger compact subset of the plane inside \(B\).

There is a direct sufficient test with no pinned
three-dimensional boundary solve. At each fiber let \(f_+\)
and \(f_-\) be the measured real values at its top and bottom.
For the vertical part of the energy use the exact minimizing
solution of \(y''+k^2y=0\) on each interval with the indicated
end values. It is the minimizer by the strict interval
Dirichlet gap. On a pinned fiber the resulting minimum is
\[
        k\cot(kh)(f_+^2+f_-^2).
\]
On an unpinned fiber it is
\[
        k\cot(2kh)(f_+^2+f_-^2)-2k\csc(2kh) f_+ f_- .
\]
These expressions follow from evaluating \(yy'\) at the
endpoints. Dropping the nonnegative horizontal gradient
energy and integrating against \(dx'\) bounds \(m_P(f)\)
from below by this explicit fiber integral. There is no extra
surface Jacobian on this bound, since these are volume
coordinates. The measured \(\langle g,f\rangle\) still uses
physical surface measure. For smooth traces the integrand is
integrable at the projected rim: the unpinned expression is
\(\frac k2[\cot(kh)(f_+-f_-)^2-\tan(kh)(f_++f_-)^2]\) and
\(f_+-f_-=O(h)\). If the fiber integral exceeds the measured
boundary flux, it certifies \(Q_P<0\).

The same fiber test can use a known nonzero allowance for the
height of the obstacle crossing, without prescribing the crossing
height. Suppose that almost every horizontal ray over \(P\) meets
\(\overline C\) at some \(\lvert z\rvert\le d\), where
\(k(r_0+d)<\pi\). For a ray with a chosen zero \(t\), the two split
lengths are \(h+t\) and \(h-t\). They are each at most \(h+d\),
and \(k\cot(k\ell)\) decreases for \(0<k\ell<\pi\). The fiber
lower bound on any physical zero extension is therefore
\[
                k\cot(k(h+d))(f_+^2+f_-^2).
\]
If the zero is at an endpoint, that endpoint value is zero
and the surviving interval gives the same bound. This argument uses
only a pointwise bound independent of the selected zero. All
unpinned fibers keep the preceding two-endpoint formula.
At \(k=6\) one may take \(d=4/25\), for which the split lengths
are at most \(13/25<\pi/6\). In this subclass the shifted energy
is also coercive on zero-outer-trace functions whose vertical
representatives vanish at the chosen obstacle intersections.
Indeed their Rayleigh quotient is at least
\(\pi^2/\max\{r_0+d,\sqrt2\,r_0\}^2>36\).

The coercivity and approximation steps are unconditional.
No numerical sign of \(Q_P\) for this smaller explicit patch
is asserted here. In particular, the criterion does not prove
that a near-fitting candidate must cover the patch.
