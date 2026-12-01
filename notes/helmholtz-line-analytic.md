# From the spherical mean to a real-analytic axial field

Inside a three-dimensional open set let \(u\) be a classical complex solution of
\(\Delta u+k^2u=0\), \(k>0\). Its restriction to a straight line is real analytic on every interval contained in that set. This gives the continuation input in the axial tip test directly from the classical PDE.

For a closed ball contained in the open set, integrating the spherical mean in the radial variable gives the actual reproducing coefficient
\[
 \int_{B_b(p)}u(y)\,dy=c(k,b)u(p),\qquad
 c(k,b)=\int_{B_b(0)}\operatorname{sinc}(k|y|)\,dy.
\]
When \(kb\le\pi/3\), the sinc is at least \(1/2\) throughout the real ball. The coefficient is therefore at least half its volume. [Spherical mean](../InverseScattering/HelmholtzSphericalMean.lean) · [Ball mean and positivity](../InverseScattering/HelmholtzBallMean.lean)

Take two centers \(p,q\) at distance \(h<b\). The balls of radius \(b\) contain the common ball \(B_{b-h}(p)\). If \(|u|\le M\) on their union, cancel the integral on this common core and use the volume of the two remainders to get
\[
 \left|\int_{B_b(q)}u-\int_{B_b(p)}u\right|
 \le 2M\frac{4\pi}{3}\{b^3-(b-h)^3\}
 \le 6M\frac{4\pi}{3} b^2 h.
\]
Consequently the directional derivative along any unit vector is bounded in modulus at \(p\) by \(12M/b\). For an interior ball of radius \(s\) on which \(|u|\le M\), take \(b=s/2\). All centers at distance less than \(b\) from \(p\) then have their closed averaging balls in the original open ball. [Moving-ball estimate](../InverseScattering/MovingBallEstimate.lean)

All fixed directional derivatives are Helmholtz solutions on the same open set. Interior smoothness permits commuting derivatives with the Laplacian and differentiating the equation. Iterating the \(24M/s\) first-derivative estimate over \(n\) equal radius losses inside a sufficiently small ball \(B_R(p)\) gives, for \(0<r<R\),
\[
 \sup_{B_r(p)} |D_e^n u|
 \le M\left(\frac{24n}{R-r}\right)^n
 \le M\,n!\left(\frac{24e}{R-r}\right)^n ,
 \qquad M\ge \sup_{B_R(p)} |u|.
\]
Choose \(R\) so the short-radius bound for the sinc holds on the averaging balls. The exponential series gives \(n^n/n!\le e^n\). Along the line these are the actual iterated derivatives of the restricted function; the Taylor remainder bound for its real and imaginary parts yields real analyticity. These estimates apply to any unit-speed straight line. [Directional derivatives](../InverseScattering/HelmholtzDirectionalDerivative.lean) · [Nested bounds and Taylor convergence](../InverseScattering/AxialInteriorAnalyticBound.lean) · [Line analyticity](../InverseScattering/HelmholtzLineAnalytic.lean)

For a hypothetical regular normal-trace match, classical gluing produces the inner-obstacle exterior total field on the full unbounded component. The analytic reference axis germ and the actual inner-axis field coincide sufficiently far out, by gluing. On an axis ray missing the inner solid above its last contact, the identity theorem now identifies the physical field with the reference continuation down to that contact. Its Dirichlet value forces a zero there whenever the contact is above the first singularity. The existence and strength of a particular reference singularity, such as the [Laurent polar fold](polar-axis-abel.md), is a further input for recognizing an obstruction.
