# An analytic inverted pair whose crossing mimics a local Helmholtz nodal pair

Fix \(R>0\), put \(k_*=7/R\), and prescribe any integer jet order \(L\ge1\). There are two distinct real-analytic positive radial graphs about zero, exchanged by \(x\mapsto-x\), with centered radii ranging from \(R/3\) to \(R\). Their entire common wall is one circle, with constant acute tangent-plane angle \(\pi/4\). All wall jets up to order \(L\) on this circle agree with those of **two actual local nodal sheets of two independent real Helmholtz solutions** at \(k_*\). Neither graph is a body of revolution about the axis of the circle. Nevertheless every single traveling plane wave distinguishes the pair for \(0<kR\le7\), by the [tenth annulus threshold](tenth-annular-incidence-threshold.md). The matching of local jets is asserted at \(k_*\).

## The local sheets

Use cylindrical variables \((\rho,\varphi,z)\) near the circle \(\rho=b=2R/3,\ z=0\). Take the analytic Cauchy solution \(v\) of
\[
 v_{zz}+v_{\rho\rho}+\rho^{-1}v_\rho+(k_*^2-\rho^{-2})v=0,
 \qquad v(\rho,0)=(\rho-b)^4,\quad v_z(\rho,0)=0 .
\]
The initial line is noncharacteristic for this analytic equation, and uniqueness makes \(v\) even in \(z\). Its first nonzero Taylor term at \((b,0)\) is \(\operatorname{Re}((\rho-b+iz)^4)\). Indeed solving recursively for the \(z\) derivatives, the lower-order coefficients of the equation cannot produce degrees smaller than four, and the degree-four term is the harmonic polynomial with the given Cauchy data. Substituting \(\rho=b+zt\) and dividing by \(z^4\) gives an analytic function of \((z,t)\). At \(z=0\) it equals \(t^4-6t^2+1\), with simple roots \(\pm(\sqrt2-1)\). The implicit function theorem gives crossing real-analytic sheets \(\rho_\pm(z)=b\pm(\sqrt2-1)z+O(z^2)\), with \(\rho_-(z)=\rho_+(-z)\). Their acute angle is \(2\arctan(\sqrt2-1)=\pi/4\). Both \(v(\rho,z)\cos\varphi\) and \(v(\rho,z)\sin\varphi\) solve the three-dimensional Helmholtz equation near the circle. They vanish on both sheets and are linearly independent over the reals on each adjacent open wedge. This is a local construction with no scattering or radiation assumption.

Write \(\mu=z/r\), \(r=|x|\). Since \(d\mu/dz=1/b\) on either sheet at \(z=0\), use \(\mu\) as coordinate on each local meridian. The positive-slope sheet has a radial profile \(f(\mu)\) with \(f(0)=b,\ f'(0)=b(\sqrt2-1)>0\). The conjugate sheet has profile \(f(-\mu)\).

## Analytic bounded solids with the prescribed jets

Choose a smooth strictly increasing profile on \([-1,1]\), with derivative bounded below by a positive number, equaling \(f\) near zero and attaining \(R/3,R\) at the two endpoints. To construct it, first extend \(f'\) positively from a sufficiently short neighborhood, using a small positive constant away from it, then add separate nonnegative smooth bumps in the remaining left and right intervals to obtain the two required integrals. Let \(H\) be a Hermite interpolating polynomial matching the profile's endpoint values and its order-\(L\) jet at zero. The difference divided by \(\mu^{L+1}(1-\mu^2)\) is smooth on the closed interval. Approximate this quotient in \(C^1\) by polynomials, for example by approximating its derivative uniformly and then integrating. Multiplying back and adding \(H\) gives an increasing polynomial \(P\) with the exact endpoint values and the prescribed jet.

For \(\omega\in S^2\), \(\mu=\omega_3\), take
\[
 r_+(\omega)=P(\mu)+\epsilon\,\mu^{2L+2}(1-\mu^2)\omega_1,\qquad
 r_-(\omega)=r_+(-\omega).
\]
For sufficiently small nonzero real \(\epsilon\), both define analytic walls of bounded smooth star-shaped solids with connected exteriors. At fixed azimuth, the perturbing factor is \(\mu^{2L+2}(1-\mu^2)^{3/2}\cos\varphi\), with uniformly bounded first derivative. Thus \(r_+\) remains strictly increasing with elevation and its centered extreme radii stay exactly \(R/3,R\). Moreover \(P(\mu)-P(-\mu)\ge2\mu\min P'\) for \(\mu>0\), while the odd difference of the perturbations has modulus at most \(2|\epsilon|\mu\). Hence \(r_+>r_-\) to the north, \(r_+<r_-\) to the south and the two meet only at the equator. The azimuthal dependence away from the equator breaks axial rotational invariance. In the common local spherical chart the perturbation vanishes beyond order \(L\), and the order-\(L\) jets of both walls agree with the original local sheets at every azimuth. Each protrudes beyond the other. Since both are radial about zero, their common exterior is connected.

Thus finite-order compatibility of two independent local Helmholtz quadratures on the only crossing circle, even along the entire circle, does not decide this example. The global argument would force both incidences \(d,-d\) to match on both protrusions from one presumed measured equality. Its ten variational trial directions exceed the available strict lower annular spectrum at \(k_*R=7\). The construction gives a distinct pair for each prescribed finite order; it asserts no equality of their infinite jets.

Native Danus reviewed the local construction and the global one-wave exclusion. [Signed review](../experiments/danus/signed-runs/tenth-annular-incidence-and-inverted-rim/receipt.json)
