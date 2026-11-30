# Touching nested sound-soft obstacles

Let \(D_i\subseteq D_o\) be bounded sound-soft domains with connected boundaries and connected exteriors. Suppose \(\partial D_i\) is \(C^{1,\mathrm{Dini}}\) and \(\partial D_o\) is \(C^1\). For the same incident plane wave at any \(k>0\), equality of the full complex far fields implies
\[
 D_i=D_o \qquad\text{or}\qquad \overline{D_i}\subset D_o.
\]
The statement requires no rotation or reflection symmetry. Here \(C^{1,\mathrm{Dini}}\) means that the first derivatives of the boundary graphs have a modulus \(\omega\) with \(\int_0^1 \omega(r)\,dr/r<\infty\).

## Selecting a contact with a positive gap

Rellich's lemma and continuation identify the total fields in the exterior of \(D_o\). By continuity, the inner total field vanishes on \(\partial D_o\setminus\partial D_i\), and it vanishes on the inner boundary by its Dirichlet condition. It is nontrivial because its outgoing scattered part decays while its incident part has modulus one. Take \(v\) to be any nontrivial real or imaginary component of the inner total field. Analytic continuation in the connected exterior ensures that \(v\) is nontrivial in each exterior boundary neighborhood.

Suppose the boundaries touch and the domains differ. Then \(\partial D_o\setminus\partial D_i\) is a nonempty proper relatively open subset of \(\partial D_o\). Indeed, if \(\partial D_o\subseteq\partial D_i\), invariance of domain and compactness make \(\partial D_o\) both open and closed in \(\partial D_i\); the connected boundaries would coincide, and the two bounded domains would be the same by Jordan–Brouwer separation. Connectedness of \(\partial D_o\) now supplies a point of the contact set approached by relatively open gap points. At that point the nested boundaries have the same tangent plane and the same outward side, so locally they are graphs \(z=f(y)\) and \(z=g(y)\) with \(h=g-f\ge0\). Both graphs are taken over one open base disk.

Choose a positive point \(y_1\) of \(h\) close to the center of the base disk. The distance from \(y_1\) to the zero set is positive and no greater than the distance to the center. Thus, for \(y_1\) sufficiently close, there is a ball in \(\{h>0\}\) whose closure stays inside the chart and is tangent to the zero set at a closest point \(y_*\). This ball gives an open cone of directions \(d\) with \(h(y_*+rd)>0\) for all sufficiently small \(r>0\). The closest zero can differ from the initial chart center. At \(y_*\), the minimum of \(h\) gives \(Dh(y_*)=0\).

## The boundary harmonic polynomial

Set \(p=(y_*,f(y_*))\). After translating \(p\) to the origin, keep the original graph direction \(e_z\), which is transverse to the common tangent plane \(T\). The harmonic lift \(W(x,t)=e^{kt}v(x)\) solves \(\Delta_{x,t}W=0\) in the product of the inner exterior with \(\mathbb R\) and vanishes on the lifted boundary. Kenig–Zhao, Theorem 1.1 and estimates (1.1)–(1.3), give a nonzero homogeneous harmonic polynomial of degree \(N\) at \((p,0)\), with errors \(o(r^N)\) in value and \(o(r^{N-1})\) in gradient. The frequency in that theorem is finite at a sufficiently small positive radius for this nontrivial Dirichlet solution. By scaling \(W(rx,rt)=e^{krt}W(rx,0)\) in all directions of the interior tangent half-space, the leading polynomial is independent of \(t\). On \(t=0\) it gives a nonzero harmonic polynomial \(P\) in the original spatial coordinates. Its trace is zero on \(T\), by applying the value estimate on the inner graph and rescaling. In particular \(N\ge1\). [Kenig–Zhao, *Expansion of harmonic functions near the boundary of Dini domains*, Theorem 1.1](https://ems.press/content/serial-article-files/39111)

For each \(y=y_*+rd\) in the positive cone, the vertical segment between the two graphs is in the closure of the inner exterior. The fundamental theorem of calculus and zero traces at both ends give
\[
 0=\frac{v(y,g(y))-v(y,f(y))}{h(y)}
   =\int_0^1 \partial_z v\bigl(y,f(y)+s h(y)\bigr)\,ds .
\]
The quotient is defined for every positive gap however small. After dividing the integral by \(r^{N-1}\), the gradient estimate and \(h(y_*+rd)=o(r)\) give the limit \(\partial_z P(d,Df(y_*)d)\). This holds on an open cone in \(T\), so the polynomial \(\partial_z P\) vanishes on all of \(T\). Since \(P|_T=0\), the derivative in the transverse direction is a nonzero scalar times the normal derivative on \(T\). Thus \(P\) and its normal derivative both vanish there. A harmonic polynomial with these zero Cauchy data is zero. Indeed, in orthonormal coordinates with \(T=\{x_n=0\}\), writing \(P=\sum_j x_n^j p_j(x')\) gives \(p_0=p_1=0\) and \((j+2)(j+1)p_{j+2}=-\Delta_{x'}p_j\). This contradicts the nonzero leading polynomial.

## Tangency of interior nodal sheets

In a connected open set let \(v\) be a nontrivial real solution of \((\Delta+k^2)v=0\). Two distinct embedded real-analytic hypersurface germs in its zero set cannot have the same tangent plane at a common point. Write the germs there as graphs \(z=f(y)\) and \(z=g(y)\) over their common tangent plane \(z=0\), with zero first jets. Analytic division by \(z-f(y)\) writes \(v=(z-f)a\). The identity \(v(y,g(y))=0\) makes \(a(y,g(y))=0\) wherever \(g\ne f\), a dense set because the analytic germs differ. Continuity and a second division then give \(v=(z-f)(z-g)b\). Its least nonzero Taylor polynomial is harmonic by the Helmholtz equation and divisible by \(z^2\). The harmonic Cauchy uniqueness argument above rules this out.

The same conclusion applies to embedded \(C^\infty\) hypersurfaces. The germ of the zero set of a nontrivial real-analytic function that contains a hypersurface has dimension exactly \(n-1\), so Malgrange's theorem makes the contained smooth hypersurface real analytic. For a complex Helmholtz field it suffices to apply this to a nontrivial real component. [Malgrange's theorem, as stated and applied by Baouendi–Rothschild, p. 82](https://mathweb.ucsd.edu/~lrothsch/Reprints/Images%20of%20real%20hypersurfaces%20%201992.pdf)

At an exterior axial point, a rotation-invariant smooth obstacle boundary has horizontal tangent plane because its outward normal is fixed by every axial rotation. At an exterior equatorial point off the axis, a rotation- and mirror-invariant smooth obstacle has radial normal, since the outward normal is fixed by the mirror and perpendicular to the rotational orbit. In either case that site can support at most one smooth nodal obstacle boundary germ for a fixed field.

In particular, fix an inner obstacle and consider smooth matching outer obstacles with connected boundaries and the indicated symmetries. Each strict enclosure has an analytic boundary because the inner total field is analytic in a neighborhood of that boundary. If two such boundaries share one of the specified sites, their germs coincide there. Germ equality is also closed along either compact analytic hypersurface. At a limit of points of germ equality, the tangent planes agree, and the identity theorem for the two local graph functions gives equality of germs there. Connectedness therefore gives equality of the two boundaries and hence of the bounded obstacles. The argument leaves open the possibility of strictly nested boundaries with distinct axial and equatorial sites.

A [two-wall continuation argument](single-wave-finite-fiber.md#a-common-exposed-wall-patch-determines-the-connected-wall) allows smooth walls sharing an exposed open patch to exchange their vertical order arbitrarily often at the edge of the patch.
