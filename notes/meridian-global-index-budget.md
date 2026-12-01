# A global meridian index budget from the physical odd standing wave

Suppose smooth strictly nested sound-soft obstacles with a common rotation axis and equatorial mirror give the same far field for one axial plane wave. Let \(G\) be a connected rotation- and reflection-invariant shell component meeting the equator. Write \(G^+=G\cap\{z>0\}\), and suppose its off-axis meridian
\[
          M=\{(\rho,z):\rho>0,\ z>0,\ (\rho,0,z)\in G\}
\]
has a compact planar manifold closure with \(b\) disjoint piecewise smooth Jordan boundary components. Its boundary consists of physical wall arcs, segments of the equator or axis, and their junctions. This includes the disk meridian of nested positive radial graphs. The results below allow holes with the explicit correction \(b-1\). No analyticity of the inner wall is assumed.

Let \(O\) be the physical odd standing total field in the inner exterior, with real input \(\sin(kz)\). Put \(f_\vartheta=\operatorname{Re}(e^{-i\vartheta}O)\), and let \(r_-\) count the axisymmetric Dirichlet eigenvalues on \(G^+\) strictly below \(k^2\), with multiplicity. The two real odd quadratures are independent on every open subset by unique continuation and radiation. Each \(f_\vartheta\) is therefore a nonzero Dirichlet eigenfunction on \(G^+\) at \(k^2\). [Shell reduction and parity](parity-spectral-count.md) · [Strict nodal-domain count](axial-phase-vortices.md#nodal-domains-and-the-strict-spectral-index)

## One graph counts all projected critical zeros and boundary ends

Fix a projection \(f=f_\vartheta\). Include every interior nodal critical point \(p\) of order \(m_p\ge2\). Let \(E_f\) be the number of ends of interior meridian nodal arcs at the boundary, counted with multiplicity even when several meet the same point. An entire Dirichlet boundary arc is not an interior nodal arc. Collapse each boundary component to one vertex, retaining isolated boundary vertices. Count the connected components \(C_f\) of the resulting nodal graph, including all these vertices. Then
\[
                  r_-\ \ge\
                 \sum_p(m_p-1)+\frac{E_f}{2}+C_f-b .                 \tag{1}
\]
If \(b=1\), the term \(C_f-b\) is precisely the number of nodal graph components which do not meet the boundary. If only some ends and critical points are known, they already give the weaker test
\[
 r_-\ \ge\
  \sum_{p\ {\rm observed}}(m_p-1)
   +\left\lceil\frac{E_{\rm obs}}{2}\right\rceil
   + C_{\rm int,obs}-(b-1),                                        \tag{2}
\]
where \(C_{\rm int,obs}\) counts observed compact components known to be whole components of the nodal graph. A closed cycle inside a bigger component can still contribute through the vertices and other observed ends of that component. The term \(E_f/2\) is integral because all interior vertex degrees are even.

### Finiteness up to the wall and axis

At ordinary interior meridian points, the leading part of the Taylor series at a zero of order \(m\) is planar homogeneous harmonic, with \(2m\) simple angular zeros. Normalize the expansion by the polar radius to the power \(m\). On a small circle the \(C^1\)-small error preserves the simple angular zeros, and the implicit function theorem follows them as finitely many regular arcs. Away from the axis the meridian current equation has smooth coefficients, and the Helmholtz field is analytic in the physical inner exterior.

At a point of either physical wall, the smooth Dirichlet field is \(C^\infty\) up to that wall from the available side. Its first nonzero Taylor degree is finite by boundary unique continuation. For the relevant version, lift to the harmonic function \(f(x)e^{ks}\) on the local product of the physical exterior with an interval in a fourth coordinate. It has zero boundary value on a smooth wall patch and is nontrivial on either neighborhood in use. The finite-order boundary expansion of Kenig and Zhao applies. This is done at the smooth physical wall, before cutting by the equator or taking the quotient by rotations. The leading physical Taylor polynomial is harmonic by the equation and vanishes on the tangent plane by the boundary value. [Kenig–Zhao, Theorem 1.1](https://doi.org/10.4171/RMI/1380)

For the meridian picture, off-axis flatten a physical wall with a smooth chart whose linear part preserves the tangent and normal directions. The leading meridian harmonic has simple angular roots also in the tangent directions, and there the boundary itself accounts for the root. Smoothness up to the wall gives a smooth extension in these coordinates for the local polar implicit-function argument. There is thus no additional interior arc approaching tangent to the boundary direction. At a wall–equator junction the meridian wall is transverse to the equator: its normal is horizontal by reflection, which preserves the local interior side. Use a flattening \(x=\rho-R(z)\) of the wall that leaves the equator unchanged. The same polar argument applies in the resulting quadrant. The equator is already nodal for the odd projection.

At a point of the axis the leading invariant harmonic polynomial, when the field vanishes, is a nonzero zonal harmonic \(c\,r^mP_m((z-z_0)/r)\). Its zeros in the open half-meridian have simple angles by the Legendre equation and simplicity of the roots, and its values on the two axial directions are nonzero on the unit circle. The same polar argument therefore works at the ordinary axis, at an axis–equator corner, and at a pole of a physical wall. At a pole the smooth wall is a graph \(z=R(\rho^2)\), by rotation symmetry and its horizontal tangent plane, so the flattening preserves the axis and the leading zonal polynomial. Its root on the wall direction is simple and is already supplied by the flattened wall. At a point where \(f\) itself is nonzero there are no nearby nodal arcs. [Legendre equation and zeros](https://dlmf.nist.gov/14.2) · [Local meridian order and branch patterns](meridian-branch-spectral-cost.md)

Thus every point of the compact closure has a neighborhood containing only finitely many local branches, regular away from that point. In particular the interior critical points and boundary ends cannot accumulate: such an accumulation would contradict the local finite-branch neighborhood at its limit. A finite cover also excludes infinitely many regular circle components, since a single branch in any neighborhood belongs to only one component. This proves that the closure of the interior nodal set, with these ends and interior vertices, is a finite embedded graph, allowing regular loops and multiple boundary ends. No extension of the physical field through a nonanalytic inner wall is required.

### Euler count and the strict spectral bound

Collapsing each boundary circle of the compact planar domain to its own point gives a sphere. The complement of the collapsed nodal graph is exactly the sign complement of \(f\) in \(M\), since each collapsed boundary point has been included as a vertex. Insert a degree-two vertex in any regular closed nodal loop with no vertex. At an interior critical point the degree is \(2m_p\), and the collapsed boundary vertices together have degree \(E_f\). The degree sum yields
\[
 \#\text{edges}-\#\text{vertices}=\sum_p(m_p-1)+E_f/2-b .
\]
Euler's formula for a graph with \(C_f\) components on the sphere gives the exact number of complementary regions
\[
                    N_f=1+\sum_p(m_p-1)+E_f/2+C_f-b .
\]
For disconnected graphs this is the usual planar Euler formula including the component term, with regions counted as connected components of the complement. It follows also by successively joining components by new edges in their common complementary regions before applying the connected formula.

Each region is a meridional nodal domain. Its rotation gives a three-dimensional axisymmetric sign component. Distinct components cannot join through the axis: a compact sign path along or crossing the axis can be moved slightly into \(\rho>0\) on projection, staying in the same open sign set. Conversely a meridional sign path lifts to the full component. Restriction of \(f\) to each nodal domain and extension by zero gives an axisymmetric neutral trial at \(k^2\), with the usual \(H^1_0\) justification by value truncation. If \(r_-<N_f-1\), a nonzero combination of \(N_f-1\) such trials can be made orthogonal to every strictly lower eigenfunction. Its shifted quadratic form is zero, forcing it to be an eigenfunction at \(k^2\). It vanishes on the omitted open nodal domain, contradicting unique continuation. This proves (1), and (2) follows from \(C_f\ge 1+C_{\rm int,obs}\). [Nodal truncation and axisymmetry](axial-phase-vortices.md#nodal-domains-and-the-strict-spectral-index)

## A shared phase-variation budget on observable boundary traces

On each sampled regular boundary arc use the complex function
\[
 g=\begin{cases}
      \partial_\nu O,&\text{on a physical wall},\\
      \partial_z O,&\text{on the open equator},\\
      O,&\text{on the open axis}.
    \end{cases}
\]
On the outer wall the first function is the physical outer Neumann value at a match. Derivatives on each arc are with respect to its meridional arclength \(s\). Reverse choices of wall normal and arc orientation do not change the absolute integrand below. For any disjoint collections of such sampled subarcs,
\[
 \boxed{\qquad
 \sum_{\rm arcs}\int_{\{g\ne0\}}
             \frac{|\operatorname{Im}(\bar g\,\partial_s g)|}{|g|^2}\,ds
                        \ \le\ 2\pi\bigl(r_-+b-1\bigr).\qquad}        \tag{3}
\]
In particular for a disk meridian and \(r_-=1\), a total variation greater than \(2\pi\) on the measured outer wall alone excludes the match. The axis and equator, when available, consume the same budget. No assumption that all projected nodal curves are regular in the interior is needed.

At a point where \(g\ne0\), a projected trace zero \(\operatorname{Re}(e^{-i\vartheta}g)=0\) with nonzero tangential derivative produces an end of an interior nodal arc. On the physical wall and the equator, divide \(f_\vartheta\) by the inward normal coordinate, using the zero Dirichlet value. The quotient has the indicated simple tangential zero at the boundary, so its zero curve is transverse there. On the axis, a simple zero of the function \(f_\vartheta(0,z)\) gives a regular curve \(z=z(\rho)\) meeting the axis transversely, since axisymmetry gives \(\partial_\rho f_\vartheta=0\) there. In all cases distinct sampled zeros give distinct counted ends, even if the same nodal curve connects two of them.

The map \(s\mapsto \arg g(s)\pmod\pi\) is smooth on each nonzero subarc with derivative of absolute value \(|\operatorname{Im}(\bar g\,\partial_s g)|/|g|^2\). The one-dimensional area formula identifies the integral in (3) with the integral over \(\vartheta\in[0,\pi)\) of the number of these simple projected zeros. Critical target values may be ignored by Sard's theorem, and exhaustion covers open subarcs and common zeros of \(g\). By (1) the total number of measured simple ends at each phase is at most \(E_f\le2(r_-+b-1)\). Integration over the phase circle proves (3). A strict violation can therefore be certified from finitely many measured arcs without completing the nodal graph. [One-dimensional area formula in the general coarea framework](https://doi.org/10.1090/S0002-9947-1959-0110078-1) · [Previous endpoint charges for regular projected curves](odd-vortex-trace-index.md)

These are necessary budgets for a physical match at any parity multiplicity. They can charge simultaneous interior critical zeros, boundary ends and compact components. They do not force a violation for every fixed axial pair. The topology hypothesis is on the meridian closure, and the proof makes no claim for a meridian with self-touching or non-Jordan boundary components.
