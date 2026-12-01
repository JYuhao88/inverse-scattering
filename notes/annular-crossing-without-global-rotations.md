# Two locally rotational wall bands can distinguish globally asymmetric obstacles

Consider two bounded smooth sound-soft obstacles in three dimensions with connected exteriors. Suppose their boundaries intersect along the circle of cylindrical coordinates \(\rho=R>0,\ z=z_0\). In a full open tube about this circle, each boundary and its exterior side are surfaces and regions of revolution about the same axis. Assume the outward wedge bounded by the two meridian arcs belongs to the unbounded common exterior. The rest of either boundary is arbitrary.

Set \(x=\rho-R,\ y=z-z_0\). Suppose there is a local holomorphic chart \(x+iy=\psi(\zeta)=\zeta+a_2\zeta^2+a_3\zeta^3+\cdots\) with real Taylor coefficients and the two arcs bounding the wedge have angular expansions
\[
 \varphi_\pm(r)=\pm(\pi/4+\beta r^4)+O(r^5),
 \qquad \zeta=r e^{i\varphi}.
\]
Define
\[
 b_s=\frac{6a_3}{R^2}-\frac{6a_2}{R^3}+\frac{3}{2R^4}.
\]
**If \(\beta b_s>0\), the two obstacles give different complex far fields for every positive wavenumber and every single incident plane wave.** In particular this holds for any pair retaining the exposed orthogonal pinching-quartic wall bands. Neither whole obstacle needs a rotational axis or a reflection plane.

## The meridian condition bounds all azimuthal orders

Assume identical far fields. Rellich and unique continuation give a common total field on the unbounded common exterior. Use the first physical total \(u\) on its own side of the full tube. The circle Fourier coefficients \(u_m(\rho,z)\), \(m\in\mathbb Z\), are smooth up to the first wall. The coefficients vanish on both wedge arcs: on the first wall this is the sound-soft condition, and on the second exposed arc the common field is the second physical total with zero trace. Jets at the vertex can be evaluated from inside the wedge. All projections here are on full circles contained in the local physical region.

After multiplying by \(\sqrt{\rho}\) and composing with \(\psi\), each coefficient solves a planar Schrödinger equation with real reflection-even potential
\[
 V_m=|\psi'|^2\left(k^2+\frac{1/4-m^2}{(R+\Re\psi)^2}\right).
\]
Take a nonzero real quadrature of \(u_m\). It has a finite first meridian order \(n\). Indeed its product with \(\cos(m\phi)\) in the physical tube solves the three-dimensional real Helmholtz equation and vanishes on the first wall. Multiplication by \(e^{kt}\) in a fourth coordinate gives a nonzero harmonic function with zero trace on a smooth boundary patch. Boundary finite order at a point with \(\phi=0\) rules out flatness of its meridian jet. The nonvanishing smooth gauge and invertible chart preserve finite order. This uses only the first physical side. [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

The first homogeneous meridian term is harmonic and vanishes on the two tangent rays. Thus \(n\) is positive and even and its leading space is a real line. The [fourth-order recurrence](orthogonal-quartic-fourth-resonance.md#a-local-first-resonance-identity) applies after projecting the finite jet to the parity of that leading line. Indeed reflection changes a point on one arc into a point within \(O(r^6)\) of the other, changing a degree-\(n\) jet by \(O(r^{n+5})\). The projection preserves the equation through the required order. The recurrence yields
\[
 12\beta(n+1)(n+3)=B_m,\qquad B_m=6a_3 k^2+(1/4-m^2)b_s .
 \tag{1}
\]
To check the coefficient, the \(r^2\cos(2\varphi)\) coefficient of \(|\psi'|^2\) is \(6a_3\). In the expansion of \(|\psi'|^2/(R+\Re\psi)^2\), the \(\cos(2\varphi)\) contributions come from \(6a_3/R^2\), from the quadratic term in \(\Re\psi\) and the linear cross term giving \(-2a_2/R^3-4a_2/R^3\), and from the square of the linear radial displacement giving \(3/(2R^4)\).

Since \(b_s/\beta>0\), \(B_m/\beta\) becomes negative as \(|m|\to\infty\). Thus for this fixed \(k\) there is an integer \(M\ge0\) beyond which every Fourier coefficient vanishes in the local tube on the first physical side. If it vanished just on the wedge, the same conclusion on an open set would already suffice below.

## Propagating a finite angular spectrum through an asymmetric exterior

Let \(L=-x_2\partial_{x_1}+x_1\partial_{x_2}\), in Cartesian coordinates with the stated axis. It commutes with the free Helmholtz operator. The finite differential operator \(P(L)=\prod_{m=-M}^M(L-im)\) annihilates \(u\) on the open wedge by Fourier expansion. The function \(P(L)u\) is a Helmholtz solution everywhere in the connected exterior of the first obstacle, hence vanishes throughout. This step only differentiates within open sets. It requires no invariance of the full exterior under finite rotations. On every complete circle outside a ball enclosing the obstacle, taking angular Fourier coefficients of \(P(L)u=0\) now gives \(u_m=0\) for all \(|m|>M\).

For nonaxial incidence fix a horizontal radius \(\rho>0\) and let \(z\to+\infty\). The angular scattered field tends uniformly to zero since it is outgoing and \(O(1/|z|)\). Multiplication by the unit phase \(e^{-ikd_z z}\) makes the incident angular profile independent of \(z\). The limiting profile \(e^{ik\rho |d_\perp|\cos(\phi-\phi_d)}\) must then belong to the finite-dimensional space of trigonometric polynomials with orders at most \(M\). This is impossible: its holomorphic expression in \(t=e^{i(\phi-\phi_d)}\) is \(\exp(i k\rho |d_\perp|(t+t^{-1})/2)\), which has an essential singularity at zero.

For axial incidence use the real differential operator
\[
 Q(L)=\prod_{j=1}^M(1+L^2/j^2)
\]
(the empty product is the identity). In the tube and on every full far circle \(w=Q(L)u\) equals the angular average. It is defined and solves the Helmholtz equation in the entire first exterior. On circles of fixed \(\rho>0\) tending to infinity in the positive axial direction, \(w=e^{ikd_z z}+O(1/|z|)\) by averaging the scattered field itself. The real and imaginary parts of \(w\) are therefore linearly independent on each open subset: a real relation continues to the entire exterior, and axial sequences with incident phases \(1,i\) force both coefficients to vanish.

Locally \(w\) is the zeroth mode, so all its real linear combinations vanish on both meridian arcs. By (1) with \(m=0\), every nonzero such combination must have the same leading order, because \((n+1)(n+3)\) increases strictly for \(n>0\). Its leading harmonic lies in the same one-dimensional real line. A nonzero real linear combination cancels that term and has a higher finite order by the boundary result above. This contradiction finishes the axial case.

## Explicit circle and nonsymmetric examples

For the orthogonal pinching quartics the outer-rim radius satisfies \(2R^3-2R-1=0,\ 1<R<\sqrt{3/2}\). The local quartic calculation gives
\[
 a_2=2R^2-1,\qquad a_3=1+2R-R^2,\qquad \beta=1+2R-R^2/2>0 .
\]
Using \(R^4=R^2+R/2\) gives \(R^4 b_s=3R+3/2>0\). Thus the sign test holds at every \(k\). For concrete globally asymmetric pairs one may deform each wall a small distance inward by smooth nonnegative bumps supported away from this band. Small normal graphs preserve the topology of either solid and its exterior. Shrinking the solids preserves the path from the outer wedge to infinity, while arbitrarily placed unequal bumps can break the global rotation and reflection symmetries. The proof applies to each such pair. [Quartic jet computation](quartic-orthogonal-fifth-jet.md) · [Lean scalar checks](../InverseScattering/AnnularModeCutoff.lean)

For two arbitrary smooth obstacles the exposed contact need not contain a circular band. The argument also leaves open bands whose angular potential does not give the sign in (1), as well as pairs whose walls never meet.
