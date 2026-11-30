# Finite noncharacteristic cusps of the continued outer meridian

Fix a positive wavenumber and an axial incident plane wave. Consider strictly nested smooth sound-soft bodies of revolution with common equatorial mirror and connected exteriors. Continue a positive outer equatorial radius along \(z=-ih\) and write it as \(\rho=G(h)\) for \(0\le h<h_0\). Suppose \(h_0<\infty\), \(G(h)\to r_0>0\), and the branch and endpoint lie in a connected continuation of the actual inner field from the real outer equator. Require a holomorphic germ of that same field on a full neighborhood of the endpoint. The endpoint may lie on a signed inner cover, provided \(x_0=r_0-h_0>\alpha\) and the cover is locally biholomorphic there. The principal inner layer gives a direct way to verify these assumptions in the example below.

If the physical far fields agree, Rellich and strict enclosure make the actual inner total field vanish on the outer real wall. The zero follows the selected analytic meridian in the specified continuation. Locally set \(x=\rho-h\), \(y=\rho+h\). The gauged inner field \(U=\sqrt{\rho}\,u\) has the same wall zeros and solves \(U_{xy}=Q(x,y)U\) with \(Q\) holomorphic, since \(\rho=(x+y)/2\ne0\) at the endpoint. It is a nonzero germ by the identity theorem along its continuation from the physical field. [The gauged Helmholtz equation and the principal branch](refined-goursat-certificate.md#why-the-zero-curves-belong-to-the-same-physical-solution)

## Why the noncharacteristic branch must be smooth

Center \(X=x-x_0\), \(Y=y-y_0\). The first nonzero homogeneous jet \(H\) of \(U\) at the zero has positive degree \(N\) and satisfies \(H_{XY}=0\): the jet of this mixed derivative at degree \(N-2\) cannot be supplied by \(Q U\). Thus \(H=A X^N+B Y^N\). Suppose a tracked zero curve has finite nonzero slope \(s=\lim Y/X\). Its leading direction satisfies \(A+B s^N=0\), so \(A,B\ne0\). The convergent expression
\[
 \mathcal U(X,\xi)=X^{-N}U(X,X\xi)
\]
extends holomorphically over \(X=0\) and has a simple root \(\xi=s\) there, since \(\partial_\xi\mathcal U(0,s)=N B s^{N-1}\ne0\). The implicit function theorem gives exactly one zero graph near this direction. Its form is \(Y=X\xi(X)\) with \(\xi\) holomorphic near zero. Hence the germ of the tracked branch is smooth and \(X\) is a local parameter. This argument concerns the full zero set near the specified direction, even when the ambient zero has multiplicity \(N>1\). [Related local angle proof](complex-wall-intersections.md#the-local-obstruction)

For a finite algebraic branch, write its convergent primitive parametrization as
\[
 h=h_0-t^n,\qquad G(h_0-t^n)=r_0+b t^m+\cdots,
 \qquad t>0,\quad b\ne0 .
\]
Here primitive means the parametrization traces the complex irreducible curve once near its puncture, or equivalently admits no further holomorphic factorization through a ramified local parameter. Analyticity in \(t\) and the identity theorem give \(U(X(t),Y(t))=0\) on the complex curve germ, since this holds for small positive \(t\). If the preceding graph theorem applies and \(X(t)\) has order \(j>1\), then \(Y(t)\) factors through \(X(t)\) as well. An analytic \(j\)-th root of the nonvanishing unit in \(X(t)\) reparametrizes this factorization through \(t^j\), contrary to primitivity. [Analytic order and the two-thirds obstruction in Lean](../InverseScattering/MeridianCuspOrder.lean) Thus \(X(t)\) must have order one. [Greenblatt, convergent Puiseux parametrization](https://arxiv.org/abs/0807.2287)

- If \(m<n\), both \(X,Y\) have leading term \(bt^m\), so the tangent slope is \(+1\), away from the two characteristic axes. The graph theorem forces \(m=1\). In particular \(1<m<n\) cannot occur at a match.
- If \(v=\lim_{h\uparrow h_0} G'(h)\) exists, is finite and satisfies \(v\ne\pm1\), then \(X=-(v-1)t^n+o(t^n)\) and \(Y=-(v+1)t^n+o(t^n)\). Both have order \(n\) and their slope is finite and nonzero. Hence \(n=1\), and the branch is analytic in \(h\) across \(h_0\). Equivalently, \(h-h_0=(Y-X)/2\) is a local analytic parameter on the smooth zero graph because its slope \(s=(v+1)/(v-1)\) differs from one.

For \(m=1<n\), a smooth zero graph may still have a ramified projection to the height \(h\). Finite limits \(v=\pm1\) have characteristic tangents and need separate tests. The argument requires an ambient endpoint germ of the physical field. Pathwise continuation only along the punctured curve does not supply that germ.

## Explicit strictly nested nonspherical pairs

Take the inner and outer surfaces of revolution
\[
 D_i=\bigl\{|z|<1/2,\ \rho^2<4(1-4z^2)(1+4z^4)\bigr\},\qquad
 D_{o,\gamma}=\bigl\{|z|<1,\
       \rho^2<16(1-z^2)[1+(1+z^2)^\gamma]^2\bigr\},
 \qquad
 \gamma\in\{2/3,4/3\}.
\]
The real power \((1+z^2)^\gamma\) is positive and real analytic for real \(z\). Both squared-radius graphs are positive between their respective poles and have simple zeros at those poles. Each level equation \(\rho^2-R(z)^2=0\) has nonzero gradient there by the simple zeros and at every remaining wall point by \(\rho>0\). Thus the real surfaces are analytic, smooth at the axis and bounded. Both exteriors are connected, since each exterior point can move radially away from its wall section and then reach infinity. The solids have equatorial mirror and rotation symmetry. For \(|z|\le1/2\), the outer radius is at least \(4\sqrt{1-z^2}\ge2\sqrt3>2\). Writing \(s=4z^2\in[0,1]\), the squared inner radius is \(4(1-s)(1+s^2/4)\le4\), since \(s^2/4\le s\). Hence the outer solid strictly contains the closed inner solid. The outer equatorial radius is eight, and its polar radius is one. The inner squared radius has a nonzero sixth-order term in \(z\), ruling out an ellipsoid. The outer squared radius has a fractional term at the complex endpoint described below, ruling out an ellipsoid as well.

The selected outer positive imaginary meridian is
\[
 G_\gamma(h)=4\sqrt{1+h^2}\,[1+(1-h^2)^\gamma],\qquad 0\le h<1 .
\]
It limits to \(4\sqrt2\), with \(x_0=4\sqrt2-1\), and \(G_\gamma(h)-h\ge 4-h>3\) before the endpoint. In particular the entire path, including its endpoint, lies above the principal inner equatorial threshold \(E_i=2\) in both characteristic coordinates. For the explicit layer check, an inner wall source \((a\cos\phi,a\sin\phi,b)\) has \(a\le2\) and, at target \((\rho,0,-ih)\), the squared complex distance is
\[
 q=(\rho-a\cos\phi)^2+a^2\sin^2\phi+b^2-h^2+2ihb.
\]
If \(h>0\) and \(b\ne0\), it is off the closed negative real axis by its imaginary part. If \(b=0\), its real part is at least \((\rho-a)^2-h^2>0\) because \(\rho-h>2\). At \(h=0\) the target is a real exterior point, so all squared distances are positive. Compactness of the wall gives uniform cut clearance near each path point, including the endpoint. The compact physical single-layer integral with the principal square root gives the required common holomorphic neighborhoods. Differentiation or integration on small complex neighborhoods is justified by compact source domination. [Principal branch check](refined-goursat-certificate.md) · [Holomorphic physical layer bridge](../InverseScattering/HolomorphicLayer.lean)

Substitute \(h=1-t^3\). Then \(1-h^2=t^3(2-t^3)\) and \(4\sqrt{1+h^2}=4\sqrt2-2\sqrt2\,t^3+O(t^6)\).
For \(\gamma=2/3\), the first radius term after the constant is \(4\sqrt2\,2^{2/3}t^2\). The height and radius differences have orders three and two, so the parametrization is primitive, since a ramification index would divide both orders. This is the \(1<m<n\) obstruction. For \(\gamma=4/3\),
\[
 G_{4/3}(1-t^3)=4\sqrt2-2\sqrt2\,t^3+
                      4\sqrt2\,2^{4/3}t^4+O(t^6).
\]
The radius difference after subtraction of its linear-in-height part has order four. The height difference has order three, so the parametrization is again primitive. Here \(v=2\sqrt2\ne\pm1\) and the finite-slope obstruction applies. Therefore for either strictly nested pair, at every positive \(k\), the inner and outer axes-aligned physical far fields differ. Via the physical matching equivalence, the outer Neumann data cannot match the shell trace at any shell multiplicity. [Physical matching equivalence](shell-matching.md)
