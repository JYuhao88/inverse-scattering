# Complex angular growth of the physical two-wall trace

Fix \(k>0\), bounded smooth sound-soft obstacles \(D_i\Subset D_o\) with connected exteriors, and the same incident plane wave. Write \(g_i,g_o\) for the physical total Neumann traces with the individual solid outward normals and
\[
 P_jg_j(\zeta)=\int_{\Gamma_j}e^{-ik\zeta\cdot x}g_j(x)\,dS(x),
 \qquad \Gamma_j=\partial D_j .
\]
Equal far fields give \(P_o g_o=P_i g_i\) for real unit \(\zeta\). For a common shell mode this is the same two-wall zero-extension identity, with the inner shell normal carrying the opposite sign. The approach below uses the physical traces and does not assume a bound on the shell eigenspace multiplicity. [Physical layer and shell source identity](resonant-incidence-test.md#what-the-outgoing-layer-coefficients-detect)

## A characteristic line and a finite cap certificate

Fix orthonormal real vectors \(e_1,e_2,b\). The line \(\zeta_\lambda=e_2+\lambda(e_1+i b)\) lies on the complex unit quadric for every \(\lambda\in\mathbb C\). Equality on the real sphere implies equality on this whole line. Near the real point \(e_2\), the complex sphere has a holomorphic chart over the \(e_1,b\) coordinates. The two transforms agree on an open set of real chart coordinates and hence agree in a complex chart neighborhood by the one-variable identity theorem in each coordinate. Their restrictions to the line are entire in \(\lambda\), so agree everywhere. For \(\lambda\ge0\) the inner trace gives the bound
\[
 |P_i g_i(\zeta_\lambda)|\le M_i e^{k\lambda h_i(b)},\qquad
 M_i=\|g_i\|_{L^1(\Gamma_i)},\qquad
 h_i(b)=\max_{\overline D_i}b\cdot x . \tag{1}
\]
A larger growth rate for the physical outer trace excludes a match. There is no automatic lower bound by the outer support function, because the oscillatory frequency in \(e_1\) grows at the same rate as the real Laplace frequency in \(b\). For example, a constant density on a sphere of radius \(R\) has transform \(4\pi R^2 j_0(kR)\) on the quadric, despite support radius \(R\) and absence of real oscillation in the density. This follows from the spherical average on the real sphere and the local continuation argument. Related support bounds at fixed wavenumber are studied in the scattering-support literature. [Kusiak–Sylvester, *The Scattering Support*, especially §7](https://sites.math.washington.edu/~sylvest/papers/cscattsupp.pdf)

The failure of support saturation also occurs for the actual physical plane-wave trace of a ball. Center coordinates at the ball center. The Mie coefficients of its zonal far field in \(P_\ell(\omega\cdot d)\) are bounded by \(C B^\ell/(\ell!)^2\), with fixed \(C,B\); polynomial factors from the harmonic normalization are absorbed into \(B^\ell\). The Legendre recurrence gives \(|P_\ell(z)|\le(2|z|+1)^\ell\) by induction. Since \(|\zeta_\lambda\cdot d|=O(1+\lambda)\), the continued physical far field on any such line is bounded by
\[
 C\sum_{\ell\ge0}\frac{(C'(1+\lambda))^\ell}{(\ell!)^2}
 \ \le\ C e^{2\sqrt{C'(1+\lambda)}} .
\]
The last inequality follows from \(\binom{2\ell}{\ell}\le4^\ell\) and the even terms of the exponential series. The continuation agrees with the sum by local uniform convergence and the identity principle. Its linear exponential rate is thus at most zero, while the centered support function is the positive ball radius in every direction. [Physical factorial-squared Mie bound](ball-harmonic-data.md#the-ball-satisfies-the-spectral-bound)

One finite check avoids an asymptotic assumption about cancellation. Fix a real \(\lambda>0\), a patch \(C\subset\Gamma_o\) and a constant phase \(\vartheta\). Suppose a certified integrable function \(w\ge0\) on \(C\) satisfies
\[
 \operatorname{Re}\!\left(e^{-i\vartheta}e^{-ik(e_2+\lambda e_1)\cdot x}g_o(x)\right)\ge w(x)
 \quad(x\in C).
\]
If \(H_{\rm rest}\) bounds \(b\cdot x\) on the rest of the outer wall, then
\[
 |P_o g_o(\zeta_\lambda)|
 \ge \int_C e^{k\lambda b\cdot x}w(x)\,dS
       -e^{k\lambda H_{\rm rest}}\|g_o\|_{L^1(\Gamma_o\setminus C)} . \tag{2}
\]
Indeed take the indicated real part on \(C\) and bound the rest absolutely. A lower bound in (2) greater than the right side of (1) certifies nonmatching at this single \(k\). Phase coherence is a separate input involving both the trace and the exponential test. Nonvanishing of the trace at the real support point alone does not give it.

## A simple complex pole of the flux gives noncancellation

The following sufficient condition certifies a strict growth rate by one complex continuation of the actual outer trace. It applies to a nonseparable analytic surface chart. Suppose the exposed cap is parametrized for \(|s|\le a\), \(|t|\le d\) by
\[
 X(s,t)=s e_1+t e_2+\beta(s,t)b.
\]
Assume the exterior side is the increasing-\(b\) side. On the real chart let \(D(s,t)\,ds\,dt=g_o(X(s,t))\,dS(X(s,t))\). The quantity to continue is this flux density, including the surface element. Suppose \(\beta\) is holomorphic in \(s\) on a neighborhood of the closed rectangle with vertices \(\pm a,\ \pm a-i\eta\), uniformly for real \(|t|\le d\). Assume that \(D(\cdot,t)\) has a meromorphic continuation there with a single possible simple pole at \(s=s_*(t)\) in the rectangle's interior, that its boundary contour values are uniformly bounded, and that its residue \(r(t)\) is continuous with \(r(0)\ne0\).

Put \(\Phi(s,t)=\beta(s,t)-is\). Suppose \(F(t)=\Phi(s_*(t),t)\) is real and continuous for real \(t\), is \(C^2\) near zero, has its unique maximum \(H_*\) on \([-d,d]\) at zero, and \(F''(0)<0\). Assume
\[
 H_*>\max\left(h_i(b),\ H_{\rm rest},\
    \sup_{\substack{|t|\le d\\
           s\ \text{on bottom or vertical sides of the rectangle}}}
        \operatorname{Re}\Phi(s,t)\right). \tag{3}
\]
For instance, the reality condition follows when the pole is purely imaginary and the chart has real coefficients and even dependence on \(s\). The rest-of-wall and contour inequalities in (3), and the residue value, are the conditions to check for the prescribed geometry and outer direct solution.

On the cap the integrand is \(D(s,t)e^{-ikt}e^{k\lambda\Phi(s,t)}\). Deform the \(s\) contour downward for each real \(t\). Its bottom and sides, and the rest of the wall, contribute \(O(e^{k\lambda(H_*-\gamma)})\) for some \(\gamma>0\) by (3). With the sign fixed by the contour orientation the residue term is
\[
 \pm 2\pi i\int_{-d}^d r(t)e^{-ikt}e^{k\lambda F(t)}\,dt
  =\pm 2\pi i\,r(0)
     \sqrt{\frac{2\pi}{k\lambda |F''(0)|}}\,
     e^{k\lambda H_*}(1+o(1)).
\]
For the asymptotic, restrict to a small interval about zero, rescale \(t\) by \(\lambda^{-1/2}\), and use the local strictly negative quadratic upper bound to dominate the integrand by a Gaussian. The remainder of the interval is exponentially smaller by the strict maximum and compactness. The leading coefficient is nonzero. Consequently the physical outer transform has exponential rate \(H_*\), violating (1). This excludes equality at the given \(k\) regardless of multiplicity. It is a sufficient condition on a complex singularity of the actual flux. The continuation, simple-pole structure, and nonzero residue have not been established for arbitrary smooth walls.

For a quadratic graph \(\beta=H-\kappa_1 s^2/2-\kappa_2 t^2/2\), \(\kappa_1,\kappa_2>0\), with constant pole \(s_*=-i\delta\), the real exponent at the pole is \(H_* = H-\delta+\kappa_1\delta^2/2\), with \(F''(0)=-\kappa_2\). If \(0<\delta<\eta<1/\kappa_1\), this exponent is strictly above the bottom exponent. On the vertical sides \(\operatorname{Re}\Phi\le H-\kappa_1 a^2/2\), since \(u\mapsto\kappa_1 u^2/2-u\) is nonpositive for \(0\le u\le\eta\). Thus (3) is an explicit width and support comparison in this model cap. The quadratic calculation illustrates the bounds, while the residue test itself does not require a quadratic cap.

## Why a regular quadratic saddle need not give a lower bound

For a quadratic cap, the contour saddle of the phase \(\beta-is\) lies at \((s,t)=(-i/\kappa_1,0)\), with rate \(H-1/(2\kappa_1)\). An arbitrary analytic amplitude nonzero there would give a Gaussian leading term. The physical flux is constrained at this saddle. Suppose the physical total field \(u\) has a holomorphic continuation through a neighborhood of the complexified Dirichlet graph at the saddle. Let \(F_0(x)=x_3-\beta(x_1,x_2)\) in the coordinate frame \(e_1,e_2,b\). The continued wall value is zero, so \(u=F_0 v\) for a holomorphic \(v\). With \(\psi=v|_{F_0=0}\), the identity for the continued flux is
\[
 D(s,t)=\psi(s,t)\bigl(1+\kappa_1^2s^2+\kappa_2^2t^2\bigr).
\]
Indeed \(\nabla u=\psi\nabla F_0\) on the graph, and the oriented conormal in the graph surface element is \(\nabla F_0=(-\beta_s,-\beta_t,1)\). Thus \(D\) vanishes at the null saddle, regardless of the value of \(v\).

The first possible Gaussian correction vanishes as well. At the saddle, the Laplace coefficient after the leading one is proportional to
\[
 \frac{\partial_s^2 D}{\kappa_1}+\frac{\partial_t^2 D}{\kappa_2}
   =2(\kappa_1+\kappa_2)\psi+4(-i)\,\partial_s\psi .
\]
The factor \(e^{-ikt}\) contributes nothing to this coefficient because \(D=\partial_t D=0\) at the saddle. The Helmholtz equation on the graph is \(2\nabla F_0\cdot\nabla v+(\Delta F_0)v=0\). At the saddle \(\nabla F_0=(-i,0,1)\), and \((-i)\partial_s\psi=-i\partial_{x_1}v+\partial_{x_3}v=\nabla F_0\cdot\nabla v\) by the chain rule. The displayed correction is therefore zero. A real support-point sign does not address either of these two forced cancellations.

There is a stronger conditional explanation. Suppose the total field remains holomorphic on a neighborhood of the entire cap swept from the real graph to its \(s\)-shift by \(-i/\kappa_1\), and from there to its inward translation by \(-\epsilon b\), for some \(\epsilon>0\). Assume the continuation solves Helmholtz there. The holomorphic Green flux of \(u\) and \(e^{-ik\zeta_\lambda\cdot x}\) is a closed two-form, by the common homogeneous equation. On the Dirichlet graph it is exactly the above flux integrand. After the \(s\)-shift, the inward translation lowers the real exponential rate of all points by \(\epsilon\). The connecting side faces of that translation lose at least \(\min(\kappa_1 a^2,\kappa_2 d^2)/2\) compared with the saddle. In detail, on the shifted graph at depth \(h\in[0,\epsilon]\) the real phase is
\[
 H-\frac1{2\kappa_1}-\frac{\kappa_1 s^2+\kappa_2 t^2}{2}-h
\]
with \(s,t\) real after the shift, and at least one coordinate is an edge coordinate on each side face. Stokes' theorem transfers the shifted cap integral to these lower-rate surfaces. The derivatives of the exponential in the flux cost only \(O(1+\lambda)\) on these compact surfaces. The initial shift also has lower-rate vertical edges if \(\kappa_1 a^2/2>1/(2\kappa_1)\). Thus, under these continuation and width hypotheses, the cap integral is exponentially smaller than the putative saddle rate and all its power-law coefficients there must vanish. This leaves an actual trace singularity, or a separate finite noncancellation certificate such as (2), to establish a lower rate. Geometry and the sign of a smooth real trace alone do not establish the needed relative growth.
