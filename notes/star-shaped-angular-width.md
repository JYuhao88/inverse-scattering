# A quadratic shell-width bound from dense latitudes

Let \(O\subset\mathbb R^3\) be the radial body about the origin with positive continuous radius \(R(\theta,\varphi)\). Assume \(r_{\min}\le R\le r_{\max}\), \(r_{\min}>0\), and
\[
  |R(\theta,\varphi)-R(\theta',\varphi)|\le M|\theta-\theta'|
\]
uniformly in the azimuth \(\varphi\). Let \(D\subset O\) be open, invariant under rotations about the polar axis, and star-shaped about the origin. No uniform star radius is assumed. Suppose every point of \(\partial O\) has distance at most \(\varepsilon>0\) from \(D\). Then the open shell \(\Omega=O\setminus\overline D\) satisfies
\[
                \|w\|_{L^2(\Omega)}^2
                      \le C(r_{\min},r_{\max},M)\,\varepsilon^2
                                  \|\nabla w\|_{L^2(\Omega)}^2
                             \qquad(w\in H^1_0(\Omega)).              \tag{1}
\]
The test function and outer radius need not be axisymmetric. In particular a shell Dirichlet resonance at \(k^2\) requires \(k\varepsilon\ge C^{-1/2}\).

The centering assumption holds for an axisymmetric, equatorially mirror-symmetric inner obstacle star-shaped about any interior point. The set of star centers is convex: for two centers \(c_1,c_2\) and any point \(x\) in the open body, the triangle with vertices \(c_1,c_2,x\) stays inside by first using \([c_1,x]\) and then segments from \(c_2\). Rotate a center by \(\pi\) to obtain an axial midpoint, then average that point with its equatorial reflection. Both midpoints remain interior star centers.

## From boundary distance to zero latitudes

It suffices by density to prove (1) for \(w\in C_c^\infty(\Omega)\), extended by zero to all of \(\mathbb R^3\). First take \(0<\varepsilon\le r_{\min}/16\). Set
\[
        \delta=2\pi\varepsilon/r_{\min},\qquad
        N=\lfloor\pi/(4\delta)\rfloor,\qquad h=\pi/N .
\]
Then \(N\ge2\), \(4\delta\le h\le8\delta\). Fix an azimuth \(\varphi\). At each midpoint \(\theta_l=(l+\tfrac12)h\), \(0\le l<N\), the boundary point \(R(\theta_l,\varphi)\omega(\theta_l,\varphi)\) has a point of \(D\) at distance at most \(2\varepsilon\). Write the latter's radius and polar angle as \(r_l,t_l\). These satisfy
\[
     r_l\ge R(\theta_l,\varphi)-2\varepsilon\ge r_{\min}/2,\qquad
     |t_l-\theta_l|\le\delta,\qquad r_l\le r_{\max}.
\]
For the angular bound, normalizing the two position vectors to unit length changes their chord distance to at most twice the original distance divided by the target radius. Geodesic angle is at most \(\pi/2\) times chord distance, and polar angle is 1-Lipschitz for geodesic distance. Rotation and star-shapedness now put all points of radius \(0<r\le r_l\) on latitude \(t_l\) inside \(D\). Thus \(w(r,t_l,\varphi)=0\). This is where continuous axial rotational symmetry is used.

The actual latitudes are ordered, separated by at least \(h/2\), and consecutive ones are at distance at most \(3h/2\). The two polar caps have angular lengths at most \(3h/4\), and the first and last latitudes are at distance at least \(h/4\) from the respective poles. Partition \([0,\pi]\) into those caps and the intervals between consecutive latitudes. On any such angular cell \(I\) let \(s_I\) be the smaller radius of its two neighboring zero latitudes, or the radius of its unique zero latitude for a polar cap.

## Angular control below the sampled radii

At fixed \(0<r\le s_I\), the angular profile \(f(\theta)=w(r,\theta,\varphi)\) is zero at the cell's sampled endpoints. On an interior cell one zero endpoint suffices for
\[
         \int_I |f|^2\,d\theta\le |I|^2\int_I |f'|^2\,d\theta
\]
by the fundamental theorem of calculus and Cauchy–Schwarz. The ratio of maximum to minimum \(\sin\theta\) on an interior cell is at most \(7\pi/2\). Indeed \(d(\theta)=\min(\theta,\pi-\theta)\) is 1-Lipschitz, has minimum at least \(h/4\) there and oscillation at most \(3h/2\), and \((2/\pi)d\le\sin\theta\le d\).

At the north cap \([0,b]\), \(f(b)=0\) gives for \(0<\theta<b\)
\[
    |f(\theta)|^2
         \le \log(b/\theta)\int_\theta^b t\,|f'(t)|^2\,dt .
\]
Since \(\int_0^b\theta\log(b/\theta)\,d\theta=b^2/4\), it follows that
\[
      \int_0^b \theta |f|^2\,d\theta
           \le (b^2/4)\int_0^b\theta |f'|^2\,d\theta .
\]
Here \(b\le3h/4\le3\pi/8\), so comparison of \(\sin\theta\) with \(\theta\) gives the analogous weighted estimate. At the south cap use \(\pi-\theta\). The interior and polar bounds give a common angular constant \(16\pi h^2\) with weight \(\sin\theta\). After multiplying by \(r^2\) and integrating in \(r\) from \(0\) to \(s_I\), the coefficient of the actual angular-energy integral is at most \(16\pi h^2r_{\max}^2\). This uses the spherical gradient term \(r^{-2}|\partial_\theta w|^2\). The real interval estimate also applies to complex \(w\) by its vector norm. [One-zero interval estimate in Lean](../InverseScattering/AngularIntervalPoincare.lean)

## Radial control above the sampled radii

For any \(\theta\in I\), its distance to the nominal midpoint corresponding to either endpoint used to define \(s_I\) is at most \(h+\delta\). Hence
\[
      R(\theta,\varphi)-s_I \le W:=2\varepsilon+M(h+\delta).
\]
Above \(s_I\), if the interval up to \(R(\theta,\varphi)\) is nonempty, the radial function \(w(r,\theta,\varphi)\) has zero value at the outer endpoint. The one-zero estimate on that radial interval bounds its squared mass by \(W^2\) times its derivative energy, before weighting. Both radii lie between \(r_{\min}/2\) and \(r_{\max}\), so with weight \(r^2\) the coefficient is bounded by \(4(r_{\max}/r_{\min})^2 W^2\).

Sum these two bounds over the angular cells. The resulting whole-slice inequality takes its right side over the entire meridian slice, with only the angular and radial parts of the physical Dirichlet energy. Its constant is independent of the particular points chosen at the sampled latitudes. Thus it holds for every fixed \(\varphi\) and can be integrated in \(\varphi\) without making a measurable choice of those points. Using \(h\le16\pi\varepsilon/r_{\min}\) gives, for instance, the constant
\[
  C=\left(\frac{r_{\max}}{r_{\min}}\right)^2
       \left[4096\pi^3+4(2+18\pi M/r_{\min})^2\right].
\]
For \(\varepsilon>r_{\min}/16\), extend the test function by zero into \(B_{r_{\max}}\) and use its first Dirichlet eigenvalue \(\pi^2/r_{\max}^2\). The corresponding coefficient divided by \(\varepsilon^2\) is at most \((16r_{\max}/(\pi r_{\min}))^2\), which is smaller than this same \(C\). Density then proves (1) on the full \(H^1_0\) form domain without an assumption on the shell boundary regularity.
