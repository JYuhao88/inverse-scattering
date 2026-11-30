# Point and patch lower bounds for the physical Neumann trace distance

Let \(D\Subset O\) be smooth sound-soft obstacles with connected exteriors. At a real \(k>0\) and fixed plane-wave incidence, use their physical total fields \(u_D,u_O\). Write \(\Gamma=\partial O\), \(\Omega=O\setminus\overline D\), and \(g=\partial_\nu u_O|_\Gamma\) for the normal pointing out of \(O\). Let \(T\) be the outer normal traces of the full complex shell Dirichlet eigenspace at \(k^2\). All norms on \(\Gamma\) below use physical surface measure. A single verified nonzero point or patch average of the physical inner field on \(\Gamma\) can give a lower bound on \(\operatorname{dist}_{L^2(\Gamma)}(g,T)\). The method applies at every shell multiplicity.

## The signed source and the local testing kernel

For any shell Dirichlet mode \(v\), glue \(w=u_D-v\) in \(\Omega\) to \(w=u_D-u_O\) in the outer exterior. The interface value from each side is \(u_D\). The shell-side derivative along \(\nu\) minus the outer-side derivative is
\[
                    r=g-\partial_\nu v|_\Gamma.
\]
Thus \((-\Delta-k^2)w=r\,\delta_\Gamma\) in the exterior of \(D\). The field is outgoing and has zero trace on \(\partial D\). With \(G_D^+(x,y)\) the inner **outgoing Dirichlet Green function** normalized by \((-\Delta_x-k^2)G_D^+(x,y)=\delta_y\), outgoing uniqueness gives
\[
   w(x)=\int_\Gamma G_D^+(x,y)r(y)\,dS_y,\qquad
   u_D|_\Gamma = A_D r,\qquad A_D r=(G_D^+ r)|_\Gamma .
   \tag{1}
\]
The boundary formula uses the continuous single-layer trace. In a neighborhood of \(\Gamma\times\Gamma\), \(G_D^+(x,y)=e^{ik|x-y|}/(4\pi|x-y|)+H_D(x,y)\) with smooth \(H_D\), by strict separation and the fixed inner Dirichlet solve. The correction and its pointwise bounds can be obtained from the separated kernels and the invertible inner combined-field operator. This construction needs no shell Dirichlet inverse. [Interface formula and combined-field correction](relative-factorization.md#a-bounded-interface-operator-at-resonance)

For a smooth possibly complex patch density \(b\), define \(J_b=\int_\Gamma b(x)u_D(x)\,dS_x\) and \(K_b(y)=\int_\Gamma b(x)G_D^+(x,y)\,dS_x\). Fubini in (1) and the bilinear Cauchy–Schwarz estimate give
\[
        \operatorname{dist}(g,T)\ge \frac{|J_b|}{\|K_b\|_2}.
        \tag{2}
\]
The integral has no complex conjugate. In the convention \((f,h)=\int f\overline h\) this is \((r,\overline{K_b})\). If the kernel norm is zero, the numerator is zero too. The [Lean orbit and distance lemmas](../InverseScattering/RingTraceObservation.lean) implement the integral norm inequality and the logarithmic majorant used below. The same convention is used for the ring and cap tests below.

## Direct point evaluation away from the axis

Suppose the obstacles are coaxial and the wave is axial. At \(p\in\Gamma\) with radius \(\rho_p>0\), evaluate (1) along its orbit and average. Since \(u_D|_\Gamma\) is rotation invariant, this gives
\[
 u_D(p)=\int_\Gamma K_p(y)r(y)\,dS_y,\qquad
 K_p(y)=\frac1{2\pi}\int_0^{2\pi}G_D^+(R_\theta p,y)\,d\theta ,
 \qquad
 \boxed{\operatorname{dist}(g,T)\ge \frac{|u_D(p)|}{\|K_p\|_2}} .
 \tag{3}
\]
Here \(R_\theta\) is rotation about the axis. The equation is valid even for shell modes \(v\) that are not invariant. A point on the orbit is an exceptional set of surface measure zero for the definition of \(K_p\).

In fact, putting \(s^2=(\rho_y-\rho_p)^2+(z_y-z_p)^2\), the squared distance in the free kernel is \(s^2+4\rho_y\rho_p\sin^2((\theta-\arg y)/2)\), after choosing the origin of azimuth at \(p\). Near the relevant orbit \(\rho_y\ge\rho_p/2\). An angular integration of the absolute kernel is bounded by \(C_p(1+|\log s|)\), as follows by comparison on \([0,\pi]\) to \(\int_0^\pi(s^2+c_p\theta^2)^{-1/2}\,d\theta\). Locally the outer meridian is a regular embedded curve, so \(s\) is comparable to meridian arclength from \(p\), and the physical area weight \(2\pi\rho_y\) is smooth and positive. The logarithm is square integrable. Off the orbit the kernel is bounded, including the smooth inner correction. Hence \(K_p\in L^2(\Gamma)\), and Fubini with \(|r|\) is justified by the same square-integrable majorant. If reflection symmetry is also present, (3) can be applied to either complex physical total field for cosine or sine incidence, with the trace space of the corresponding parity. In each parity the squared complex trace distance equals the sum of the squared distances of its two real Neumann quadratures to the real trace space. This is orthogonal projection onto a real space and its complexification. Consequently a positive lower bound \(L\) from one standing field gives at least \(L/\sqrt 2\) for one of its two real quadratures. The outgoing Green kernel in (1) is applied to the complex physical solution, since taking its real or imaginary part alone generally destroys the outgoing condition.

## A cap or an exterior point at the critical \(L^2\) endpoint

For an arbitrary point \(p\) on a smooth outer wall, including an axial pole, let \(b_\epsilon\) be a smooth nonnegative unit-mass cutoff supported in \(\Gamma\cap B_\epsilon(p)\) with \(\|b_\epsilon\|_\infty\le C_p\epsilon^{-2}\). Choose \(r_0>0\) small enough to use a single graph chart for the cap and its doubled neighborhoods. The local area bound \(|\Gamma\cap B_s(y)|\le C s^2\) gives
\[
       |K_{b_\epsilon}(y)|
         \le C\big(1+(\epsilon+|y-p|)^{-1}\big).
\]
For \(|y-p|\ge 2\epsilon\) use the triangle inequality. For \(|y-p|<2\epsilon\), integrate \(1/|x-y|\) over dyadic annuli of radii \(3\epsilon\,2^{-j}\). The resulting geometric series is \(O(\epsilon)\) before multiplying by the cutoff bound. The smooth correction is bounded. Squaring the displayed estimate and summing dyadic annuli centered at \(p\) now gives
\[
        \|K_{b_\epsilon}\|_2\le C\sqrt{1+\log(r_0/\epsilon)}
              \qquad (0<\epsilon\le r_0).
\]
If \(|u_D(p)|\ge a>0\) and \(|u_D(x)-u_D(p)|\le M|x-p|\) on the wall cap of radius \(r_0\), take \(\epsilon\le\min(r_0,a/(2M))\), omitting \(a/(2M)\) when \(M=0\). The reverse triangle inequality gives \(|J_{b_\epsilon}|\ge a/2\) without choosing the phase of \(u_D(p)\). Thus
\[
     \operatorname{dist}(g,T)\ge
               \frac{a}{2C\sqrt{1+\log(r_0/\epsilon)}} .
     \tag{4}
\]
A local derivative bound for the physical inner field suffices for \(M\), since the whole patch is separated from the inner obstacle. The pointwise free kernel itself is outside \(L^2(\Gamma)\) at \(p\), so direct point testing as in (3) would fail with arbitrary \(L^2\) residuals there.

One may alternatively use a single actual near-wall observation from the two fields. For \(X_t=p+t\nu(p)\) with \(t>0\) small, (1) gives
\[
      \operatorname{dist}(g,T)\ge
      \frac{|u_D(X_t)-u_O(X_t)|}{\|G_D^+(X_t,\cdot)\|_2}.
      \tag{5}
\]
The denominator has the sharp leading order
\[
       \|G_D^+(X_t,\cdot)\|_2^2
                =\frac{1}{8\pi}\log(r_0/t)+O(1)
                \quad (t\downarrow0).
\]
In orthonormal graph coordinates \(y=p+\xi+F(\xi)\nu(p)\), one has \(F=O(|\xi|^2)\) and area Jacobian \(1+O(|\xi|^2)\). The squared distance has denominator \(|\xi|^2+(t-F(\xi))^2\), comparable to \(|\xi|^2+t^2\). Replacing it by the latter changes the inverse-square integral by a bounded amount, since the difference is bounded by \(C(t|\xi|^2+|\xi|^4)/(|\xi|^2+t^2)^2\). The planar integral of \(1/(|\xi|^2+t^2)\) is \(2\pi\log(r_0/t)+O(1)\) and the free fundamental solution has squared coefficient \(1/(16\pi^2)\). Cross terms with the smooth correction are uniformly bounded by the integrability of \(1/|X_t-y|\). In (5) a validated difference at the chosen exterior point can be used directly. Alternatively a bound on the normal derivatives of both fields from \(p\) to \(X_t\) transfers any positive wall value to that point.

## The all-frequency ring support test

On the separated radial support graph of a revolved outer ring, let \(p(z)=(R+H(z),0,z)\), \(\chi\ge0\) be the fixed axial test of unit integral, and \(J_R=\int\chi(z)e^{-ikz}u_D(p(z))\,dz\). Define
\[
               K_{\rm supp}(y)=\int\chi(z)e^{-ikz}K_{p(z)}(y)\,dz.
\]
This is exactly the boundary testing kernel in (2) for the rotationally averaged chart density. In surface coordinates the density is \(\chi(z)e^{-ikz}/(2\pi\rho(z)\sqrt{1+H'(z)^2})\), extended by zero. Where the ring support test certifies \(|J_R|\ge1/2\), one obtains
\[
                   \operatorname{dist}(g,T)\ge
                          \frac{1}{2\|K_{\rm supp}\|_2}.
\]
A certified upper bound of this fixed-k inner Green norm suffices. On a compact frequency band a nonzero physical wall value elsewhere can use (3) or (4). These bounds apply to the physical Neumann trace, and the kernel involves only the specified inner direct problem and the outer test geometry. They do not require a bound on the number of shell modes. The denominator can depend on \(R\), the frequency and the obstacle geometry. The estimate does not assert a uniform positive margin as these parameters leave compact sets. [All-frequency ring separation and high-frequency support average](all-frequency-large-rings.md)

The [reciprocal patch estimate](transverse-farfield-trace-growth.md) controls the denominator at high frequency and gives a growing lower bound at arbitrary shell multiplicity.
