# Complex observation growth of the physical Neumann density

Fix \(k>0\). For the sound-soft total field of an axial plane wave on a smooth wall \(\Gamma\), let \(d\mu=g\,dS\) be its complex physical outward Neumann density. Write
\[
                  P(\xi)=\int_\Gamma e^{-i\xi\cdot y}\,d\mu(y),
                  \qquad \xi\in\mathbb C^3.
\]
Its restriction to \(\xi=k\omega\), \(\omega\in S^2\), is \(-4\pi\) times the far field, with the outgoing convention \(e^{ikr}/r\). For a strictly nested pair, equality of full far fields implies equality of \(P_o,P_i\) on the entire complex quadric \(\xi\cdot\xi=k^2\). In fact the real sphere is maximally totally real there: near a point with a nonzero third coordinate one can holomorphically solve for that coordinate and apply the one-variable identity theorem successively in the other two. The complex quadric is connected, so the equality propagates. For example each \(\xi=u+iv\) on it has \(u\perp v,\ |u|^2=k^2+|v|^2\), and can be joined to a real point by scaling \(v\) to zero and rescaling \(u\) to keep this relation.

The elementary bound \(|P(u+iv)|\le\|\mu\|_{\rm TV}e^{h_\Gamma(v)}\) uses the real support function \(h_\Gamma(v)=\sup_{\Gamma}v\cdot y\). The condition \(|u|^2=k^2+|v|^2\) means that the oscillatory tangential frequency grows with the exponential weight. The following physical example shows why an accompanying lower support bound is unavailable in general.

## A centered sphere hides its entire real support on the quadric

For a centered ball of radius \(a\), put \(b=ka\) and \(z=\xi\cdot d/k\), with \(d\) the unit incidence direction. Up to the fixed nonzero normalization \(-4\pi i/k\), \(P\) restricted to the quadric is the entire function
\[
                       \sum_{\ell\ge0}(2\ell+1)
                      \frac{j_\ell(b)}{h_\ell^{(1)}(b)}P_\ell(z).
\]
The spherical \(j_\ell\) power series gives \(|j_\ell(b)|\le e^{b^2/6}b^\ell/(2\ell+1)!!\). Indeed each product beyond the leading double factorial contributes at least \(3\) per extra series index, and the remaining absolute series is bounded by the exponential. The top coefficient in the positive Hankel modulus polynomial gives \(|h_\ell^{(1)}(b)|\ge (2\ell-1)!!/b^{\ell+1}\). The two double factorials in the resulting denominator are each at least \(\ell!\), including the convention \((-1)!!=1\). The Legendre recurrence gives \(|P_\ell(z)|\le(1+2|z|)^\ell\) by induction. With \(w=b\sqrt{1+2|z|}\) the series is bounded by a fixed constant times
\[
           \sum_{\ell\ge0}(2\ell+1)\frac{w^{2\ell}}{(\ell!)^2}
                         \le (1+2w)e^{2w}.
\]
The last inequality uses products of the two nonnegative sums \(\sum w^\ell/\ell!\) and \(\sum\ell w^\ell/\ell!\). Thus \(P=O((1+\sqrt{|\xi|})e^{C\sqrt{|\xi|}})\) on the entire quadric. The series identity continues from the real sphere by local uniform convergence. [NIST DLMF 10.53.1, spherical Bessel power series](https://dlmf.nist.gov/10.53.E1) · [NIST DLMF 10.49.17–18, positive modulus formula](https://dlmf.nist.gov/10.49.iv) · [Plane-wave Mie representation](spherical-two-channel.md#two-far-field-coefficients-and-radius-recovery)

The actual density has support the whole spherical wall: vanishing on an open patch together with homogeneous Dirichlet data would contradict Cauchy uniqueness and the nonzero incidence. Thus along \(\xi_\tau=\sqrt{k^2+\tau^2}\,e_1+i\tau e_2\) for any perpendicular real unit vectors, its exponential growth rate is at most zero, although the support bound has strictly positive rate \(a\). Replacing \(\mu\) by the autocorrelation \(\mu*\widetilde\mu\), with \(\widetilde\mu(E)=\overline{\mu(-E)}\), gives the entire function \(P(\xi)\overline{P(\bar\xi)}\) and the same sublinear growth order. This analytic autocorrelation also cancels the translation factor of the density. Hence an indicator comparison on the quadric cannot rely on the real support function of either density alone.

## A conditional saddle criterion for two actual densities

Let the outer obstacle be a mirror-symmetric body of revolution and take its axis \(d_0\) as the incident direction. Fix a real unit \(e\perp d_0\) and consider the complex observations
\[
                    \xi_\tau=\sqrt{k^2+\tau^2}\,d_0+i\tau e .
\]
On a real equatorial meridian portion \(|z|\le r\), write the outer radius as \(\rho=f(z)>0\). Here \(z=d_0\cdot y\). By symmetry the physical density is constant on each circle. Include the area factor in its meridian density
\[
                  \gamma(z)=2\pi\,f(z)\sqrt{1+f'(z)^2}\,g(z)
                   \qquad (z\ \text{real}).
\]
Assume \(f\) and the **product** \(\gamma\) both extend holomorphically to a neighborhood of the rectangle \(|\operatorname{Re}z|\le r,\ -h\le\operatorname{Im}z\le0\), where \(h>0\), and assume \(\operatorname{Re}f>0\) there. Require

1. \(f(-ih)\) and \(f''(-ih)\) are real, \(f'(-ih)=i\), \(f''(-ih)<0\), and \(\gamma(-ih)\ne0\).
2. With \(X=f(-ih)-h\), there is a \(\delta>0\) such that on the two vertical sides \(\operatorname{Re}(f(z)-iz)\le X-\delta\), and the real complementary portion of the outer wall has cylindrical radius at most \(X-\delta\).
3. On the shifted horizontal segment there is a constant \(c>0\) such that \(\operatorname{Re}(f(x-ih)-i(x-ih))\le X-cx^2\).

Then the actual outer transform has the asymptotic
\[
 P_o(\xi_\tau)=\frac{\gamma(-ih)}{\sqrt{f(-ih)(-f''(-ih))}}\,
                              \frac{e^{\tau X}}{\tau}\,(1+o(1)).
\]
Thus matching is impossible whenever \(\sup_{y\in\Gamma_i}e\cdot y<X\), by the elementary upper support bound for the inner density. If the actual inner transform has its own saddle certificate of the same form, different values of \(X\) suffice without the inner upper support condition. Neither test uses the dimension of a shell eigenmode. A physical conormal continuation to the rectangle is a separate hypothesis in both tests.

For the derivation, azimuthal integration on the cap gives exactly
\[
        \int_{-r}^r e^{-i\sqrt{k^2+\tau^2}\,z}
                          I_0(\tau f(z))\,\gamma(z)\,dz .
\]
The real complementary portion contributes \(O(e^{\tau(X-\delta)})\). Deform this one cap integral to the shifted horizontal segment. The vertical sides contribute the same exponential error up to a constant, since \(|I_0(\tau f)|\le e^{\tau\operatorname{Re}f}\) when \(\operatorname{Re}f\ge0\), and \(\sqrt{k^2+\tau^2}-\tau=O(\tau^{-1})\). On the shifted segment the sector asymptotic is \(I_0(\tau f)=e^{\tau f}(2\pi\tau f)^{-1/2}(1+O(\tau^{-1}))\), uniformly because \(f\) lies in a compact subset of the right half-plane. The phase \(f(z)-iz\) has the nondegenerate saddle at \(z=-ih\). The substitution \(x=\tau^{-1/2}v\), the negative real second derivative, and the Gaussian majorant in condition 3 give the displayed limit by dominated convergence. The square root of \(f\) uses its positive value at the saddle. [NIST DLMF 10.32, the integral for \(I_0\)](https://dlmf.nist.gov/10.32) · [NIST DLMF 10.40.1, large-argument expansion](https://dlmf.nist.gov/10.40.E1)

For example the three geometric conditions on \(f\) hold for the oblate reference \(f(z)=4\sqrt{1-z^2}\) with \(r=1/2\), \(h=1/\sqrt{15}\), \(X=\sqrt{15}\), and also for small real-even holomorphic perturbations with a uniform real complementary gap. On the sides the fourth power of \(|f|\) is at most \(256[(3/4+h^2)^2+h^2]<X^4\). The real complement has radius at most \(\sqrt{12}<X\). On the shifted horizontal line, put \(v=x^2\) and \(Y=h^2\). Twice the squared real part of \(\sqrt{1-(x-ih)^2}\) is \(1+Y-v+\sqrt{(1+Y-v)^2+4vY}\). Its derivative in \(v\) is strictly negative, because the square of the radical minus \((v+Y-1)^2\) is \(4Y>0\). On the compact interval in \(v\) this gives the required quadratic gap. The simple condition \(f'(-ih)=i\) is preserved by adjusting \(h\) using the real implicit function theorem, and strict gaps persist under small perturbations. This verifies the geometry, while a specific perturbation must still be checked for the physical weighted density.

The density condition involves more than real-analyticity of the real wall. At this saddle \(1+f'(z)^2=0\), so a separately continued unit-normal factor can have a square-root singularity. If the ambient total field happened to be holomorphic near the complex saddle point of the wall, differentiating \(u(f(z),z)=0\) there would give \(u_z+f'u_\rho=0\) and hence \(\gamma=2\pi f(1+f'^2)u_\rho\). In that case the displayed leading coefficient would vanish. A nonzero saddle coefficient rules out such an ambient holomorphic extension compatible with the continued wall data. One must verify the holomorphy and nonvanishing of \(\gamma\) itself or develop a different saddle estimate allowing its actual local behavior. This is the outstanding input for using the criterion on an explicit new fixed pair with both parity multiplicities at least two.
