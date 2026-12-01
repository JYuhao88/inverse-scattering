# Two crossing circles at scales one and two

Suppose two admissible smooth obstacles have two disjoint exposed circular crossings. In coordinates obtained separately at each circle by a rigid motion and a dilation by \(s_j>0\), assume their transverse five-jets are those of the orthogonal quartic in the [single-circle test](finite-jet-circle-resonance.md). Here dilation by \(s_j\) takes the unit model to physical space: the physical circle radius is \(s_j R\). Assume \(s_2=2s_1\). Then their complex far fields differ for every \(k>0\) and each individual incident plane wave. The circle axes may differ and all higher wall jets may depend on azimuth.

## Incompatibility at two scales

Set \(2R^3-2R-1=0,\ R>1\), \(H=4R^2-1\) and \(C=8R^2+2R-1\). In each normalized chart the physical equation has wavenumber \(s_j k\). The single-circle test applied to one nonzero real quadrature gives a positive even order \(n_j\), \(N_j=(n_j+1)(n_j+3)\), and an integer \(m_j\) with
\[
        Hs_j^2k^2=C N_j + m_j^2-1/4.
\]
The cubic of \(R\) is irreducible over the rationals by the rational-root test. Consequently \(C\) is irrational. Subtract four times the first equality from the second. If \(N_2-4N_1\) were nonzero, the equation would express \(C\) as a rational number. It follows that
\[
                    4m_2^2-1=4(4m_1^2-1).
\]
The left side is \(3\) modulo four and the right side is zero modulo four. This contradiction uses only the two local Dirichlet zeros, finite boundary order, and the physical \(k\) being the same at the two sites. Overall complex phases and incident directions after the two rigid motions do not affect the resonance identity. [Lean scalar incompatibility](../InverseScattering/AnnularModeCutoff.lean)

For instance, take two remote disjoint balls containing, respectively, a translated unit and a twice-enlarged copy of the orthogonal quartic pair, with parallel vertical axes. Join the two upper solids by a thin smooth tube between their upper lobes, and the lower solids by another between their lower lobes. The tubes can be routed above and below the equatorial planes and away from both crossing circles. Each individual obstacle is the boundary-connected sum of two ball-like solids, with connected exterior. Outward rays pointing away from both balls and away from the handles reach infinity from each wedge; the full angular wedge around each circle is connected. Small smooth wall changes of transverse order at least six can depend on azimuth even arbitrarily close to the circles. They preserve the prescribed five-jets, and may be supported away from the chosen escape rays. This supplies pairs with no rotationally invariant wall neighborhood at either contact.

## A single circle and a symmetry changing the incident direction

One unit-model circle also gives an all-frequency single-wave test whenever an isometry preserving the unordered pair sends the incident direction to a different one. Indeed the [single-circle identity](finite-jet-circle-resonance.md) allows at most one pair \((n,|m|)\) for each \(k\). At that order the leading amplitude along the circle is in the real span of \(\cos(m\phi),\sin(m\phi)\). Taking this coefficient is injective on the real solution space of common Dirichlet germs realized by the physical totals and their real linear combinations: cancellation forces a higher finite order, hence a second pair. Its real dimension is therefore at most two.

An isometry preserving the unordered obstacles transfers equal data at \(d\) to equal data at its rotated or reflected direction \(e\). Its translation part only contributes fixed phase factors. If \(e\ne d\), the real and imaginary parts of the two physical totals give four independent real solutions in the reference exterior. To see this, write any real relation as \(\Re(Au_d+Bu_e)=0\) and continue it to infinity. For \(e\ne\pm d\), on a generic ray the four frequencies from \(d,-d,e,-e\) are distinct. The outgoing corrections tend to zero, so mean-square averaging the incident trigonometric sum along that ray yields \(A=B=0\).

For \(e=-d\), vanishing of the real incident part at infinity instead gives \(B=-\bar A\). The incident combination \(Ae^{ikt}-\bar A e^{-ikt}\), \(t=d\cdot x\), is purely imaginary. Its scattered correction must be purely imaginary everywhere and outgoing, hence zero by the radiation condition and Rellich. For \(A\ne0\), there is an interior point of the obstacle at a nonnodal height \(t\); a line parallel to the plane of that height through this point exits the bounded obstacle at a boundary point of the same height, contrary to the homogeneous Dirichlet condition. Thus again \(A=B=0\). Both cases contradict the rank bound of two.

In particular central inversion preserving the unordered pair excludes all incident directions at a single such circle since it sends every \(d\) to \(-d\). The argument works for a discrete symmetry even when the walls vary with azimuth in each open neighborhood of the rim.

The [native review](../experiments/danus/signed-runs/two-scaled-crossing-circles/receipt.json) covers the two-scale and changed-direction statements. The joined-solid construction illustrates the two-scale hypotheses.
