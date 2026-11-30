# Where an unbounded sequence of matching scales and frequencies must accumulate

Take a fixed smooth strictly star-shaped inner obstacle \(D\), a fixed smooth template \(L\) strictly star-shaped about \(c\), and a fixed unit incident direction \(d\). Assume connected boundaries and connected exteriors. Write \(L_s=c+s(L-c)\) and \(s_*\) for its first enclosing scale, with strict enclosure precisely when \(s>s_*\). Let \(h_A(n)=\max_{x\in\overline A} n\cdot x\).

**If an infinite sequence of distinct scale–frequency pairs matches, its scales approach \(s_*\), its wavenumbers approach infinity, the limiting walls are distinct, and the projections of their convex hulls onto \(d^\perp\) are identical.** In particular for each \(\epsilon>0\) there are only finitely many matches over all positive frequencies and all \(s\ge s_*+\epsilon\). If a transverse support gap persists in even one orientation at first contact, there are only finitely many scale–frequency pairs over the entire family. This includes many nonconvex inner walls. In the special case that the two limiting walls coincide, there are also only finitely many such pairs.

## Keeping the estimates uniform in scale

For large \(s\), parametrize the outer patch by \(X_s(q)=c+s Z(q)\), with \(Z\) a fixed smooth chart of \(\partial(L-c)\) at a support point in a direction \(n\perp d\). The body contains a ball about its star center, so \(h_{L-c}(n)>0\). The normalized source coordinate \(z=(y-c)/s\) ranges in a small closed ball about zero, uniformly for every source \(y\in\partial D\) and sufficiently large \(s\). The normalized phase
\[
      |Z(q)-z|-d\cdot Z(q)
\]
has first chart derivative bounded away from zero on a common short patch. This follows at its center by taking the chart tangent \(d\) and using the positive transverse support margin, and then by continuity on compact sets. In the exact layer formula the amplitude is \(s^{-1}|Z-z|^{-1}\), the constant phase has unit modulus, and the oscillatory parameter is \(ks\). Repeated integration by parts against one fixed compactly supported smooth chart test of integral one gives
\[
              1\le C_N s^{-1}(ks)^{-N}\|g_{k,d}\|_{L^1(\partial D)}
\]
at any match. A finite set of chart choices gives the bound uniformly over all incident directions. The star-combined equation bounds the density by \(C(1+k)^P\) for a fixed \(P\), uniformly in direction. For \(k\ge1\) choose an integer \(N>P\) and then a fixed sufficiently large scale to contradict the inequality. On \(0<k\le1\) the same uniform scale bound follows from the capacity estimate and bounded density down to the static limit. Thus all matching scales are bounded by a common \(S\). [Transverse support test and polynomial bound](transverse-support-frequencies.md) · [Static bound and capacity](capacity-obstruction.md)

On each compact scale interval \([s_*+\epsilon,S]\) the strict support margin has a positive minimum. The same nonstationary estimates with finitely many charts exclude all \(k\) above a single threshold there. If \(h_{L_{s_*}}(n)>h_D(n)\) for even one unit \(n\perp d\), take the chart at that support point on the first-contact template. The distance between this patch and the source wall is positive even at first contact elsewhere. The same estimate excludes high frequencies up to and including the contact endpoint. If \(D=L_{s_*}\), the [real shape-diagonal argument](smooth-nested-diagonal.md) instead excludes every scale in a one-sided neighborhood of \(s_*\) at every frequency.

## What the remaining endpoint requires

For the fixed direction the [finite-band scale theorem](scale-finiteness.md) proves finiteness in every bounded positive-frequency range including its low end. Together with the compact bounds above, this gives the assertions. Indeed, any infinite sequence of distinct matches escapes every bounded frequency range and, for every \(\epsilon>0\), eventually leaves \([s_*+\epsilon,S]\). Failure of the gap criterion says \(h_{L_{s_*}}(n)=h_D(n)\) for every unit \(n\perp d\). Those are exactly the support functions of the two projected compact convex hulls, hence their equality identifies the projected hulls. Neither the illuminated depth profiles nor the complete real obstacles need agree.

For coaxial bodies of revolution and axial incidence these projections are disks. The remaining first-contact case therefore requires unequal touching obstacles with identical maximum cylindrical radius. Reflection in a common equatorial plane imposes no additional requirement on this deduction. The argument supplies an all-frequency obstruction at any shell multiplicity while leaving this silhouette-preserving endpoint open.
