# Zero-free rays and rough comparisons for a reference ball

Fix a sound-soft ball \(B_a(c)\) and one traveling plane wave at a positive wavenumber \(k\). Normalize its incident phase at \(c\), write \(r=|x-c|\) and \(\mu=d\cdot(x-c)/r\), and denote the continued ball total field by \(U_k(r,\mu)\). The [complex nodal rigidity proof](ball-nodal-rigidity.md) already shows that the only positive-dimensional component of the common complex zero set of \(U_k\) and its Schwarz conjugate on \(\mathbb C^*\times\mathbb C\) is the line \(r=a\). In particular its smooth comparison theorem already covers all distinct enclosing real-analytic axisymmetric walls, at every positive frequency. The deductions below give additional real nodal information and weaken the comparison regularity.

## Finitely many exceptional angles

Every off-sphere common zero in the \((r,\mu)\)-plane is isolated, and such isolated zeros are locally finite even near the reference line. In fact an analytic set is locally the union of finitely many irreducible analytic sets. Near a point of the reference line the only local positive-dimensional germ is the line, and zero-dimensional germs cannot contribute other points accumulating there. Away from that line the common zero set is discrete. [Demailly, local irreducible decomposition, §4](https://www-fourier.univ-grenoble-alpes.fr/~demailly/manuscripts/sheaves.pdf) · [Why only the reference line survives](ball-nodal-rigidity.md#from-the-complex-curve-to-the-obstacle)

For real \(-1\le\mu\le1\), the outgoing estimate in the rigidity proof gives \(U_k(r,\mu)-e^{ikr\mu}=O(1/r)\), uniformly in \(\mu\) for \(r\ge a\). There is therefore a radius \(R\) past which \(U_k\) has no zeros. The compact box \([a,R]\times[-1,1]\) contains only finitely many off-sphere zeros. In physical space, each gives a circular zero orbit or a point on the axis. Thus **all but finitely many polar angles give rays with no zeros for the entire range \(r>a\)**. On each punctured inner annulus the same local argument gives finitely many other circles and points.

The equatorial or upstream angle can be among the exceptional angles. The proof supplies zero-free rays at every frequency without selecting either named ray. Any bounded open enclosure containing the closed reference ball must meet each of the zero-free rays outside \(r=a\); its wall cannot be an additional nodal wall.

## Common ray certificates over a compact frequency band

Fix \(0<k_-<k_+\). The number of exceptional angles, including zeros of \(\partial_r U_k(a,\mu)\), admits a common finite upper bound \(N\) over this band. There is a uniform far-zone radius \(R\) from the Mie estimate, since \(ka\) ranges over a compact interval. The radial derivative on the reference sphere is analytic in \(\mu\) on a neighborhood of \([-1,1]\) and is not identically zero, by boundary Cauchy uniqueness or the nonzero degree-zero Wronskian. Hence it has finitely many zeros on \([-1,1]\) for each fixed \(k\).

Here is the joint analyticity needed for the uniform count. After extracting the highest inverse power from the finite spherical Hankel formula, write the remaining polynomial as
\[
 D_\ell(z)=\sum_{j=0}^{\ell}\frac{(2z/i)^j}{j!}
       \prod_{\nu=0}^{j-1}\frac{\ell-\nu}{2\ell-\nu}.
\]
On compact \(z\)-sets these polynomials converge uniformly to \(e^{-iz}\). Each product is at most \(2^{-j}\) and tends to \(2^{-j}\) for fixed \(j\), so the exponential series majorant proves the convergence. Thus the large-degree denominators \(D_\ell(ka)\) are uniformly separated from zero on a complex neighborhood of the real band. For the remaining finitely many degrees this follows from the Hankel Wronskian on the real band and compactness. The Hankel quotient is
\[
  \frac{h_\ell^{(1)}(kr)}{h_\ell^{(1)}(ka)}
    =\left(\frac a r\right)^{\ell+1}e^{ik(r-a)}
                         \frac{D_\ell(kr)}{D_\ell(ka)} .
\]
Together with the factorial bound on \(j_\ell(ka)\) this proves normal convergence of the Mie series on a complex neighborhood of the compact box in \((k,r,\mu)\), including \(r=a\). This also gives joint analyticity of the radial derivative there. [NIST, exact Hankel formulas](https://dlmf.nist.gov/10.49.E6) · [NIST, spherical Bessel power series](https://dlmf.nist.gov/10.53.E1) · [NIST, Wronskian](https://dlmf.nist.gov/10.50.E1)

The real zero equations, the inequalities \(a<r\le R\), and the radial-derivative zero equations at \(a\) now define restricted-analytic sets on compact boxes. Their projection to \((k,\mu)\) is globally subanalytic. Each frequency fiber is finite by the preceding arguments. Cell decomposition gives a uniform cardinality bound, since each finite-fiber cell contributes at most one angle to a given frequency. [Denef and van den Dries, real subanalytic sets](https://annals.math.princeton.edu/1988/128-1/p04) · [Finiteness for subanalytic families](https://library.slmath.org/books/Book39/files/denef.pdf#page=12)

Choose any \(N+1\) distinct polar directions \(\mu_j\). At each frequency one of these avoids both kinds of zeros. On \([a,R]\) the function
\[
       \frac{|U_k(r,\mu_j)|}{\min\{r-a,1\}}
\]
extends continuously at \(r=a\) with value \(|\partial_r U_k(a,\mu_j)|\). For the direction avoiding the two zero sets, the minimum on the compact interval is strictly positive. Each directional minimum is continuous in \(k\); the maximum over the finite family therefore has a positive minimum on the frequency band. Enlarge \(R\) if necessary so that \(R-a\ge1\) and \(|U_k|\ge1/2\) beyond \(R\). It follows that for some \(C>0\), at every frequency in the band at least one fixed ray has
\[
                |U_k(r,\mu_j)|\ge C\min\{r-a,1\}
                \qquad(r>a).
\]
This is a uniform lower bound on the physical ball field at some point of every strictly enclosing wall, with a bound at least \(C\min\{\delta,1\}\) when the shell clearance is \(\delta\). The argument gives existence of the finite family and margin. It does not compute their sizes.

## Comparison without a smooth wall

Let \(D\) be any nonempty bounded open comparison with connected exterior \(X=\mathbb R^3\setminus\overline D\). Suppose its classical exterior scattering solution is radiating after subtraction of the same incident wave and has continuous zero boundary values on \(\partial X\). If the complete far fields agree, Rellich and continuation identify the comparison solution with the positive real sheet of \(U_k\) throughout \(X\setminus\{c\}\); a point does not disconnect an open connected subset of \(\mathbb R^3\). Therefore \(\partial X\setminus\{c\}\) is contained in the real zero set of the ball field. [Rellich and common exterior identification](rellich.md) · [Ball continuation across its sphere](ball-reference.md#continuing-through-the-reference-sphere)

Take a small real open ball disjoint from \(\{c\}\cup\partial B_a(c)\). On a compact neighborhood of this ball only finitely many of the zero orbits occur. Removing these circles and points leaves the small ball path connected. Indeed, from any point outside them, the set of endpoints whose straight segment meets one of the circles lies in a countable union of images of two-dimensional Lipschitz charts, parametrized by the circle point and the distance multiplier along the segment. The analogous sets for the point orbits are rays. All these sets have three-dimensional Lebesgue measure zero. For two given points outside the zero orbits one can choose a third point in the small ball outside both bad sets and connect by two segments. If the small ball contained a point of \(\partial X\), it would meet both the open exterior \(X\) and the open set \(D\). Choosing a point of each away from the zero orbits would produce a path between them avoiding \(\partial X\), which is impossible. Thus \(\partial X\subseteq\partial B_a(c)\cup\{c\}\).

If \(c\) were a boundary point, a punctured small ball about it would meet both \(D\) and \(X\) yet contain no boundary point of \(X\). This is impossible by the same path argument with only the center removed. Consequently \(\partial X\subseteq\partial B_a(c)\). The connected outside of the sphere lies in \(X\), because the comparison is bounded. The connected inside lies entirely in \(X\) or entirely outside \(X\). The first possibility would confine the nonempty open \(D\) to the sphere. Hence \(\overline D=\overline{B_a(c)}\). If \(D\) is regular open, meaning \(D=\operatorname{int}\overline D\), then \(D=B_a(c)\). This conclusion uses the stated pointwise boundary condition. It does not assert that adding cracks or altering a domain while keeping its closure is detectable from an exterior problem.
