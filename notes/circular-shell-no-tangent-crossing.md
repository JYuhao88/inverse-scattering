# No tangent crossings at circular Dirichlet seeds

In a concentric planar Dirichlet annulus, every crossing of distinct angular-order radial branches is transverse as the inner radius varies with the outer radius fixed. In particular the shape derivative of the two fixed-frequency symmetric-matrix constraints is onto at any isolated circular exact \((2,2)\) seed. Such a seed cannot produce a singular branch by sufficiently small three-dimensional ring perturbations. The radial crossing result also holds for concentric spherical shells.

## A strict order comparison for Bessel moduli

Set \(M_\nu(x)^2=J_\nu(x)^2+Y_\nu(x)^2\) for \(x>0\). If \(0\le\mu<\nu\), the ratio \(M_\nu(x)^2/M_\mu(x)^2\) strictly decreases in \(x\). To see this, start from the positive integral
\[
 M_\nu(x)^2=\frac{8}{\pi^2}\int_0^\infty K_0(2x\sinh t)\cosh(2\nu t)\,dt.
\]
[Nicholson's formula, NIST DLMF 10.9.30](https://dlmf.nist.gov/10.9.E30)

For \(s>0\), define \(D(s)=-sK_0'(s)/K_0(s)\). Differentiating the positive integral for \(K_0\) gives \(-K_0'=K_1>K_0\), since \(\cosh t>1\) except at \(t=0\). In particular \(D(s)>s\). The order-zero modified Bessel equation gives \(D'(s)=(D(s)^2-s^2)/s>0\). Therefore for \(0<x_1<x_2\), the function
\[
 B(t)=\frac{K_0(2x_2\sinh t)}{K_0(2x_1\sinh t)}
\]
is strictly decreasing for \(t>0\): its log derivative with respect to \(\log(2\sinh t)\) equals \(D(2x_1\sinh t)-D(2x_2\sinh t)<0\). Meanwhile \(A(t)=\cosh(2\nu t)/\cosh(2\mu t)\) strictly increases, since \(b\tanh(2bt)\) strictly increases for \(b\ge0\), \(t>0\). [Modified Bessel equation and integral, NIST DLMF 10.25.1 and 10.32.9](https://dlmf.nist.gov/10.25.E1), [integral](https://dlmf.nist.gov/10.32.E9)

Normalize \(K_0(2x_1\sinh t)\cosh(2\mu t)\,dt\) to a probability measure \(\mathbb P\). It has full support on \((0,\infty)\). The ratio of the two Nicholson integrals at \(x_1\) is \(\mathbb E A\); at \(x_2\) it is \(\mathbb E(AB)/\mathbb E B\). All expectations are finite by the integral formula and \(0<B<1\). The latter ratio is strictly smaller because
\[
 2\bigl(\mathbb E(AB)-\mathbb E A\,\mathbb E B\bigr)
  =\iint (A(t)-A(s))(B(t)-B(s))\,d\mathbb P(t)d\mathbb P(s)<0.
\]

## Wall slopes and the crossing sign

In spatial dimension \(d\ge2\), use radii \(0<a<b\) and angular order \(\ell\). Put \(\nu=\ell+(d-2)/2\). At a radial Dirichlet eigenvalue \(k^2\), let \(U_\nu\) be real with \(\int_a^b r^{d-1}U_\nu^2\,dr=1\). The function \(r^{(d-2)/2}U_\nu(r)=c_1J_\nu(kr)+c_2Y_\nu(kr)\) has a fixed nonzero real coefficient vector \(c=(c_1,c_2)\). At either Dirichlet radius \(r\), that vector is orthogonal to \((J_\nu(kr),Y_\nu(kr))\). The Wronskian gives the magnitude of the ordinary radial derivative:
\[
 |U_\nu'(r)|=\frac{2|c|}{\pi r^{d/2}M_\nu(kr)},\qquad r\in\{a,b\}.
\]
Consequently the weighted wall-slope ratio is independent of the unknown coefficient norm:
\[
 S_\nu:=\frac{a^d|U_\nu'(a)|^2}{b^d|U_\nu'(b)|^2}
       =\frac{M_\nu(kb)^2}{M_\nu(ka)^2}.
\]
For the same \(a,b,k\), the strict Bessel comparison gives \(S_\nu<S_\mu\) whenever \(\nu>\mu\). [Bessel Wronskian, NIST DLMF 10.5.2](https://dlmf.nist.gov/10.5.E2)

On each simple radial branch, differentiating the Dirichlet eigenvalue in \(a\), with \(b\) fixed, gives \(\partial_a\lambda_\nu=a^{d-1}|U_\nu'(a)|^2\). The derivative in \(b\) is \(-b^{d-1}|U_\nu'(b)|^2\). Both follow by differentiating the wall condition and integrating the differentiated radial eigen-equation against \(U_\nu\) with weight \(r^{d-1}\). Differentiating common dilation, under which \(\lambda\) scales with degree \(-2\), yields
\[
 b^d|U_\nu'(b)|^2-a^d|U_\nu'(a)|^2=2k^2 .
\]
Thus \(0<S_\nu<1\) and \(\partial_a\lambda_\nu=(2k^2/a)S_\nu/(1-S_\nu)\). At any crossing of branches of orders \(\mu<\nu\), the lower-angular-order branch has strictly larger derivative in \(a\). In particular a fixed two branches can cross at most once as \(a\) ranges in \((0,b)\): every zero of their difference is simple and changes from negative to positive.

In the planar circular annulus, an isolated exact \((2,2)\) seed consists of two distinct positive angular orders, each supplying one cosine and one sine radial mode. The two-wall Fourier rank test applies even when the two orders are in the exceptional trigonometric ratio \(1:3\), because it uses distinct normalized wall slopes. The sign just proved verifies its hypothesis for every circular seed without numerically checking any radial levels. Pulling the two spectral clusters and the chosen six shape controls to fixed meridional charts gives a continuous constraint derivative under the large-ring gauge perturbation. Its invertibility persists near each such seed. This rules out a tangent circular seed and singular rank along its small continued three-dimensional ring branches. It does not settle arbitrary noncircular shells or make a scattering comparison claim. [Two-wall Fourier rank test](resonant-trace-constraint-rank.md#a-complete-two-wall-rank-test-for-circular-planar-seeds) · [Ring gauge and spectral continuation](exact-double-ring-tuning.md)

## The exact polynomial cylinder germs cannot attain a second wall

There is also a direct obstruction for the particular rank-four [cylinder model](singular-resonance-outer-germs.md#a-local-helmholtz-model-attaining-product-rank-four). Its even fields are \(v_0=a_0(\rho)\) and \(v_2=a_0(\rho)z^2+b_0(\rho)\), with
\[
 L a_0=0,\qquad L b_0=-2a_0,\qquad
 L=\partial_\rho^2+\rho^{-1}\partial_\rho+k^2 .
\]
Both coefficients vanish at \(\rho=R\), with \(a_0'(R)=1\) and \(b_0'(R)=0\). The ODE solutions extend uniquely for all \(\rho>0\). Their forced Wronskian satisfies
\[
 \left[\rho(a_0 b_0'-a_0'b_0)\right]'=-2\rho a_0^2 .
\]
Thus at any other positive radius \(s\) with \(a_0(s)=0\),
\[
 s a_0'(s)b_0(s)=2\int_R^s\rho a_0(\rho)^2\,d\rho\ne0.
\]
The nonvanishing uses \(a_0'(R)=1\) on either side of \(R\), including the sign for \(s<R\). Hence the simultaneous zero set of these two even solutions in \(\rho>0\) is exactly the initial cylinder. Their continued exact germs cannot realize a second wall. Other trace functions satisfying a quadratic product relation remain open. [Forced Wronskian and nonzero integral in Lean](../InverseScattering/ForcedRadialWronskian.lean)
