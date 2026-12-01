# A physical core flux exclusion at six

Normalize the reference sphere to radius one and fix \(k=6\).
Put
\[
       a=\frac{13}{25},\qquad \rho=\frac{157}{300},\qquad
       t=k\rho=\frac{157}{50}.
\]
Thus \(a<\rho\) and \(ka<t<\pi\). There is a positive \(L^2(S^2)\)
distance between the complex far field of the unit ball and the
far fields of **all** bounded smooth sound-soft obstacles with
connected exterior and closure contained in \(\overline B_a(0)\),
for the same incident plane wave. This gap is uniform over its
unit incident direction. It transfers to any sequence of reference
obstacles whose far fields converge uniformly in incidence to the
unit-ball data at this frequency. In particular an equal-data
comparison for a sufficiently thin analytic axial spike in such
a sequence must reach beyond \(a=0.52\). No symmetry, direct
resolvent bound or regularity modulus common to the comparisons
is required.

## Uniform compactness of the confined comparison fields

For a sequence of comparisons \(C_j\subseteq\overline B_a\), let
\(p_j(x)=e^{ikd_j\cdot x}\) be the incident field. Choose an
enclosing truncation sphere of radius \(R\) and a fixed smooth
cutoff \(\chi\) equal to one near \(\overline B_a\) and zero near
the sphere. On \(B_R\), use
\[
              W_j=\widetilde u_{C_j}-(1-\chi)p_j ,
\]
where the tilde denotes extension of the total field by zero
through \(C_j\). It vanishes on the solid, is the outgoing
scattered field near the sphere, and satisfies the usual
fixed-sphere variational equation against tests vanishing on
\(C_j\). The volume source from the incident lift is bounded
in \(L^2(B_R)\), independently of \(j\). The real quadratic
part of the outgoing spherical DtN is nonpositive, so
\[
 \|\nabla W_j\|_2^2-k^2\|W_j\|_2^2\le M\|W_j\|_2.
 \tag{1}
\]
The same Green identity on a smaller free sphere supplies the
imaginary flux, bounded in modulus by \(M\|W_j\|_2\).
The normal used in both sphere forms points out of the ball.
[Fixed-sphere variational formulation](hausdorff-near-ball.md#direct-fields-under-a-two-sided-squeeze)
· [Spherical DtN sign, Gräßle–Sauter, Theorem 3.4](https://arxiv.org/html/2503.18837v1#S3)

If the \(H^1(B_R)\) norms diverge, divide by them and take a
weak \(H^1\), strong \(L^2\) limit \(W\). The normalized fields
solve Helmholtz away from \(\overline B_a\) in the limit.
Interior estimates give convergence of their Cauchy data on
a free intermediate sphere outside the support of \(\chi\).
The outgoing Green formula on that sphere therefore gives
an outgoing exterior limit. Its imaginary flux is zero by the
normalized smaller-sphere energy identity, since the source
norm divided by the \(H^1\) normalizer tends to zero. The
outgoing flux identity and Rellich make the exterior limit
zero, so unique continuation gives \(W=0\) off \(\overline B_a\).
If the original sequence is already assumed to have bounded
far fields, vanishing of the normalized far fields gives the
same conclusion directly.

Consequently \(W|_{B_a}\in H^1_0(B_a)\), by the zero-extension
trace characterization on the round ball. Inequality (1) and
weak lower semicontinuity give
\[
 (\pi/a)^2\|W\|_2^2\le\|\nabla W\|_2^2\le k^2\|W\|_2^2 .
\]
The strict Dirichlet gap makes \(W=0\). Strong \(L^2\)
convergence and (1) now contradict the unit \(H^1\) norms.
Thus the original fields are uniformly \(H^1\)-bounded on
fixed balls, for all confined smooth comparisons and all
incidences at this \(k\).

To test separation, suppose their far fields approach the
unit-ball patterns for the same incidences \(d_j\).
Take a subsequence \(d_j\to d\) and apply this bound.
The unnormalized limit gives an outgoing correction with
the unit-ball far field at \(d\), by the same intermediate
sphere argument. Therefore the total field equals the
continued physical unit-ball total throughout \(|x|>a\)
by Rellich and unique continuation. The spherical expansion
of the physical ball total solves Helmholtz everywhere off
the center. Since \(a<\rho\), interior estimates in the fixed
free collar of \(\partial B_\rho\) give strong convergence
of both physical Cauchy traces to the continued ball traces
\((f,g)\) there.
[Continuation of the physical ball field](ball-nodal-rigidity.md)

## The measured defect must be nonnegative at a realization

Let \(\Lambda_\rho\) be the real regular Dirichlet-to-Neumann
operator for \(\Delta+k^2\) in the empty ball \(B_\rho\).
It is well defined because \(k\rho<\pi\). For exterior
comparison Cauchy data \((f_j,g_j)\) on \(\partial B_\rho\),
the zero-extended total satisfies
\[
 \operatorname{Re}\int_{\partial B_\rho}\overline{f_j}g_j\,dS
        =\int_{B_\rho}
          (|\nabla\widetilde u_{C_j}|^2-k^2|\widetilde u_{C_j}|^2).
\]
This follows by Green in the perforated ball, whose inner
Dirichlet trace is zero. The regular empty-ball filling of
\(f_j\) minimizes the shifted energy among functions with
that outer trace. Indeed its cross term with each zero-trace
variation vanishes, and the shifted energy on that variation
is positive by the Dirichlet gap. Its energy is the pairing
with \(\Lambda_\rho f_j\). Hence
\[
 \operatorname{Re}\int_{\partial B_\rho}
          \overline{f_j}(g_j-\Lambda_\rho f_j)\,dS\ge0 .
\]
The paired data converge on this fixed free sphere, so the same
inequality must hold for the continued ball traces \((f,g)\).
This is a physical flux comparison. It does not use a pointwise
free-wave approximation inside the comparison cavity.

## The ball defect is strictly negative

Let \(b=6\), \(j_\ell\), \(y_\ell\) be real spherical Bessel
functions and \(h_\ell=j_\ell+i y_\ell\). In the spherical
plane-wave expansion the radial coefficient in degree \(\ell\)
of the sound-soft total, apart from
\((2\ell+1)i^\ell P_\ell(\omega\cdot d)\), is
\[
 v_\ell(r)=j_\ell(kr)
             -\frac{j_\ell(b)}{h_\ell(b)}h_\ell(kr)
     =\frac{i[j_\ell(kr)y_\ell(b)-j_\ell(b)y_\ell(kr)]}{h_\ell(b)} .
\]
At \(r=\rho\) the regular boundary multiplier is
\(k j_\ell'(t)/j_\ell(t)\), with no zero denominator by
the empty-ball gap. The Wronskian
\(j_\ell y_\ell'-j_\ell' y_\ell=t^{-2}\) gives
\[
 v_\ell'(\rho)-k\frac{j_\ell'(t)}{j_\ell(t)}v_\ell(\rho)
    =-\frac{ik j_\ell(b)}{t^2 j_\ell(t)h_\ell(b)} .
\]
Pair with \(\overline{v_\ell(\rho)}\), multiply by physical
surface area from the angular orthogonality
\(\rho^2\,4\pi(2\ell+1)\), and sum. The defect multiplied
by \(k/(4\pi)\) is
\[
 \sum_{\ell\ge0}(2\ell+1)
  \frac{j_\ell(b)^2\,y_\ell(t)/j_\ell(t)-j_\ell(b)y_\ell(b)}
       {j_\ell(b)^2+y_\ell(b)^2}.                          \tag{2}
\]
Rotation of \(d\) changes none of the terms. The continued
ball field and its Cauchy data are smooth on the probe sphere,
and the free-ball DtN is bounded in the trace duality. Their
harmonic projections justify passage from finite sums to (2).
[Plane-wave spherical expansion](https://dlmf.nist.gov/10.60.E7)
· [Spherical Bessel Wronskians](https://dlmf.nist.gov/10.50)

For every \(\ell\ge5\), \(j_\ell\) has no zero on \((0,6]\).
Indeed a positive zero \(z\le6\) would furnish a unit-ball
Dirichlet eigenfunction of angular order \(\ell\) at energy
\(z^2\). The radial transform \(w(r)=r j_\ell(zr)\)
satisfies zero endpoint values at 0 and 1. Its form is
\(\int_0^1(|w'|^2+\ell(\ell+1)r^{-2}|w|^2)\,dr\),
so its eigenvalue is at least
\(\pi^2+\ell(\ell+1)\ge\pi^2+30>36\).
Thus \(y_\ell/j_\ell\) strictly increases from \(t\) to \(b\)
by the Wronskian. Every term of (2) in this tail is negative.

The finite contribution \(\ell=0,\ldots,4\) is less than
\(-70056/1000\). The following standard-library calculation
checks the strict rational bound. For \(\sin x,\cos x\) it
uses their Taylor polynomial through degree 60 and the Lagrange
error \(x^{61}/61!\) at the positive real arguments. It then
uses the exact three-term radial recurrence. All arithmetic
in the assertion is rational outward interval arithmetic.

    from fractions import Fraction as F
    from math import factorial

    def point(x): return (F(x), F(x))
    def add(a, b): return (a[0] + b[0], a[1] + b[1])
    def neg(a): return (-a[1], -a[0])
    def sub(a, b): return add(a, neg(b))

    def mul(a, b):
        products = [x*y for x in a for y in b]
        return min(products), max(products)

    def div(a, b):
        assert b[0]*b[1] > 0
        return mul(a, (1/b[1], 1/b[0]))

    def sq(a): return mul(a, a)

    def trig(x, parity):
        value = sum((-1)**((j-parity)//2)*x**j/factorial(j)
                    for j in range(parity, 61, 2))
        error = x**61/factorial(61)
        return value-error, value+error

    def radial(x):
        s, c = trig(x, 1), trig(x, 0)
        j = [div(s, point(x)),
             sub(div(s, point(x*x)), div(c, point(x)))]
        y = [neg(div(c, point(x))),
             sub(neg(div(c, point(x*x))), div(s, point(x)))]
        for seq in (j, y):
            for l in range(1, 4):
                seq.append(sub(mul(point(F(2*l+1)/x), seq[l]), seq[l-1]))
        return j, y

    jt, yt = radial(F(157, 50))
    jb, yb = radial(F(6))
    terms = []
    for l in range(5):
        numerator = sub(mul(sq(jb[l]), div(yt[l], jt[l])), mul(jb[l], yb[l]))
        denominator = add(sq(jb[l]), sq(yb[l]))
        terms.append(div(mul(point(2*l+1), numerator), denominator))
    assert sum(term[1] for term in terms) < F(-70056, 1000)

This contradicts the nonnegative limiting flux and proves
the asserted uniform positive far-field gap. The gap size
is implicit even though the test radius and limiting
defect bound are explicit.

For a disappearing tree attached to an unchanged unit ball,
direct convergence to the ball data follows by the fixed
truncating-sphere variational limit. The zero-extended fields
vanish inside the retained ball. A logarithmic capacity cutoff
of the finite tree removes it from the limiting exterior
equation. Normalization, the Gårding estimate and uniqueness
for the ball give a uniform bound, and Cauchy convergence on
a free enclosing sphere gives uniform far-field convergence.
The same argument works for analytic spike graphs
containing the unit ball and with this fixed limiting compact
set. The conclusion here excludes confined candidates in
\(\overline B_{13/25}\). It does not assert that all remaining
candidates are excluded.
[Capacity-zero segment and direct convergence](fixed-ball-diverging-spikes.md#convergence-while-the-spike-length-is-fixed)
