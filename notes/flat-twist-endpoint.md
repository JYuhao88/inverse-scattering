# A smooth twisting arc with planar jets to every order at its endpoint

Let the two smooth sound-soft walls bound an orthogonal wedge exposed to the unbounded common exterior, along an arclength interval containing \([0,\delta]\). As in the [closed-rim calculation](twisting-rim-period.md), let \(\tau=\langle e_x',e_y\rangle\) be the twist of the normal-plane axes adapted to the walls, and \(B=b_2-b_1\) the difference of their transverse cubic graph coefficients. Assume \(\tau\ne0\) on \(0<s<\delta\), and \(\tau(0)=0\). There is no restriction on how rapidly it vanishes.

If the full complex far fields of one prescribed traveling wave agree, then for any \(s_*\in(0,\delta)\)
\[
                  \lim_{s\downarrow0}\int_{s_*}^s B(t)/\tau(t)\,dt=-\infty .
\]
The same orientation convention (integrating from the interior to the end) applies to a right endpoint. In particular, if \(B/\tau\) has even a conditionally convergent one-sided improper integral, the measured fields differ at every wavenumber and incidence. The criterion also applies to an endpoint where both geometric coefficients and every derivative there vanish.

Indeed choose the smallest transverse degree \(n\) whose coefficient on the open interval is not identically zero for a nonzero real physical quadrature. It exists by non-flatness of the harmonic lift at interior wall points. The cubic trace identity gives a real smooth amplitude \(A\), extending smoothly from the wedge to the endpoint. Off the zero of \(\tau\), the first-order ODE implies \(A\) never vanishes on this interval. Integration gives
\[
  2(n+1)\int_{s_*}^s B/\tau
     =\log|\tau(s)|+2\log |A(s)|
                   -\log|\tau(s_*)|-2\log|A(s_*)| .
\]
The first term tends to minus infinity while the second is bounded above. The leading transverse order is allowed to increase at the endpoint. [Smooth cubic trace computation](orthogonal-edge-flux-phase.md#the-finite-jet-resonance)

**Example.** Mark an interior part of a straight spatial segment. Rotate its fixed normal pair by \(\phi(s)=e^{-1/s^2}\) for \(s>0\) and by zero for \(s\le0\). In this frame prescribe two straight transverse wall sections \(y=0\) and \(x=0\) near the marked interval. Then \(B=0\) and \(\tau=\phi'\ne0\) for \(s>0\). At \(s=0\) all jets of both physical walls are those of two perpendicular planes. The constant-coefficient plane model admits nonzero common local Dirichlet fields at every positive \(k\), for example \(\sin(kx/\sqrt2)\sin(ky/\sqrt2)\). Yet no nonzero common physical quadrature can exist on the twisting arc with a smooth limit at the flat point. To make bounded examples, sweep two small smooth disks in the respective negative half-planes with straight boundary segments through the axis, along a slightly longer segment, and round the ends outside the marked interval. Their interiors are smooth three-balls after end smoothing; the common positive quadrant has an escape path through the free outer tube annulus and beyond either end. The obstruction uses only the arc and this exposure, allowing arbitrary wall geometry away from it. [Tube construction](spatial-rim-helix.md#a-criterion-on-other-arcs-and-a-local-realization)

## Closed rims with zeros of arbitrary finite order

If all zeros \(s_j\) of \(\tau\) on a closed rim have finite order \(\ell_j\), there are finitely many. Write \(\tau=t^{\ell_j}u_j(t)\), \(u_j(0)\ne0\), \(t=s-s_j\). At any possible match \(B\) must have order precisely \(\ell_j-1\) there. One way to see this is to take the full nonzero formal boundary jet of a real physical quadrature at \(s_j\). Its first nonzero transverse term over \(\mathbb R[[t]]\) has some even degree \(n_j\) and coefficient of finite order \(p_j\). Equation \(2\tau A'+\tau'A=2(n_j+1)BA\) holds in the formal series ring at that transverse degree. Its left leading coefficient is \((2p_j+\ell_j)u_j(0) A_{p_j}\ne0\) at degree \(p_j+\ell_j-1\). This proves the asserted order before passing to a global amplitude. [Local formal jet proof](orthogonal-edge-flux-phase.md#a-smooth-pointwise-test-at-a-zero-of-the-geodesic-torsion)

Set \(B=t^{\ell_j-1}v_j(t)\). For the global leading degree \(n\), the actual logarithmic derivative has a simple pole with residue
\[
                m_j=(n+1)v_j(0)/u_j(0)-\ell_j/2 ,
\]
or a removable singularity when that residue is zero. A nonzero smooth global amplitude exists for this cubic equation at order \(n\) exactly when all \(m_j\) are nonnegative integers, their sum is even, and the symmetric principal value of \(\int B/\tau\) is zero. In fact subtracting \(m_j/t\) leaves a smooth local remainder. The two-sided smooth continuation and the periodic product proof for simple twist zeros apply verbatim, since \(\log|\tau|\) still has matching regular parts across each symmetric hole. This proves the finite-order criterion with a single global \(n\), including the condition tested by the actual arclength period. Sufficiency here is for the scalar cubic equation. The one-sided criterion above also covers some infinitely flat endpoints for which the regular-singular reduction is unavailable.

The one-sided divergence test, finite-order extension, and smooth realization received a native Danus model review. [Review receipt](../experiments/danus/signed-runs/flat-twist-endpoint/receipt.json)
