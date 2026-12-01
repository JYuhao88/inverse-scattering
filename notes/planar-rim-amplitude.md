# The leading amplitude on an exposed planar crossing rim

Let two bounded smooth sound-soft obstacles with connected exteriors meet along a smooth embedded closed planar curve \(\Gamma\). Assume the local common exterior at every point of \(\Gamma\) contains a transverse wedge belonging to the unbounded common exterior. Write \(s\) for arclength modulo the length of \(\Gamma\), \(P(s)\) for the curve, and \(N(s)\) for the chosen horizontal unit normal. Use tubular coordinates
\[
 X=P(s)+xN(s)+z e_z,\qquad N'=-\kappa P',\qquad q=1-\kappa(s)x>0.
\]
Here \(\kappa\) is the signed curvature for this choice of normal. Use the same real-coefficient transverse conformal chart \(x+iz=\psi(\zeta)\) at each \(s\), with \(\psi(\zeta)=\zeta+a_2\zeta^2+a_3\zeta^3+O(\zeta^4)\). In polar coordinates \(\zeta=re^{i\theta}\) suppose the actual outward arcs of the two walls have angles
\[
 \theta_\pm(r,s)=\pm\pi/4+\gamma_\pm(s)r^4+O(r^5)
\]
with smooth remainders. Set \(\beta=(\gamma_+-\gamma_-)/2\). A putative equal-data traveling experiment at wavenumber \(k\) forces a nonzero smooth periodic amplitude \(A(s)\) and an even integer \(n\ge2\) satisfying
\[
 (b A')'+\left(6a_3 k^2+\frac{\kappa^2 b}{4}
                  +\frac{b''}{4}-\frac{(\kappa')^2}{8}\right)A
   =12\beta(s)(n+1)(n+3)A,\qquad
 b=6a_3+6a_2\kappa+\frac32\kappa^2.                      \tag{1}
\]
All primes on these coefficients denote arclength differentiation. For a circle with outward normal, \(\kappa=-1/R\), \(b/R^2=b_s\), and the arclength Fourier frequency \(m/R\) recovers the circular test. [Finite-jet circle resonance](finite-jet-circle-resonance.md)

## Longitudinal coefficient and boundary recurrence

If the far fields match, Rellich identifies the physical totals on the unbounded common exterior. Smoothness to each wall makes their spatial jets agree at every point of \(\Gamma\), and the common jet has zero trace on both arcs to every order. Choose a nonzero real quadrature \(u\) of the total. The nontriviality follows from the incident sinusoid on the far ray and decay of the scattered part. The harmonic lift \(e^{kt}u\) has finite boundary order at the smooth Dirichlet wall. In particular there is a first transverse Cartesian degree \(n\) whose coefficient is nonzero somewhere on \(\Gamma\). If every transverse coefficient vanished identically along \(\Gamma\), so would its tangential derivatives and hence the full spatial jet. [Common boundary jets](exposed-crossing-angle.md) · [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

The coordinate metric is \(dx^2+dz^2+q^2ds^2\). Conjugate by \(w=q^{1/2}u\) before pulling back by \(\psi\). The transverse drift \(q_x q^{-1}\partial_x\) becomes the scalar term \(\kappa^2/(4q^2)\). Since the longitudinal Laplacian before conjugation is \(q^{-1}\partial_s(q^{-1}\partial_s)\), the pulled-back equation is
\[
 \Delta_\zeta w+|\psi'|^2\left[
      k^2 w+\partial_s(q^{-2}\partial_s w)
       +\left(\frac{\kappa^2}{4q^2}-\frac{q_{ss}}{2q^3}
                   +\frac{5q_s^2}{4q^4}\right)w\right]=0,
 \qquad q=1-\kappa(s)\Re\psi(\zeta).
 \tag{2}
\]
For the scalar longitudinal term, differentiating \(q^{-1/2}w\) twice gives the \(q_{ss}\) contribution, and the \(q_s^2/q^4\) terms sum to \(3/4+1/2=5/4\). The conjugated first-derivative coefficient is \(-2q_s/q^3=(q^{-2})_s\). The pullback preserves this divergence form since \(\psi\) is independent of \(s\).

To extract the \(r^2\cos2\theta\) coefficient, write \(U=\Re\zeta\) and \(W=\Re(\zeta^2)\). To quadratic order,
\[
 x=U+a_2 W+O(r^3),\qquad
 |\psi'|^2=1+4a_2U+4a_2^2 r^2+6a_3W+O(r^3),
 \qquad U^2=(r^2+W)/2 .
\]
The coefficient of \(W\) in \(|\psi'|^2q^{-2}\) is \(b\) in (1). For the last two scalar terms of (2), \(q_{ss}=-\kappa''x\) and \(q_s=-\kappa'x\). The coefficient of \(W\) from these terms is \((6a_2+3\kappa)\kappa''/4+5(\kappa')^2/8=b''/4-(\kappa')^2/8\). Thus the full quadratic anisotropic operator on an amplitude \(A\) is the left-hand side of (1), denoted \(\mathcal B A\).

All lower transverse degrees are identically zero along the rim, including their \(s\)-derivatives. The degree-\(n\) term is therefore transversely harmonic and vanishes on both straight tangent rays. This forces even \(n\ge2\) and the leading term \(r^n A(s)H_n(\theta)\), where \(H_n=\cos(n\theta)\) when \(n\equiv2\bmod4\) and \(H_n=\sin(n\theta)\) otherwise. Project the transverse polynomials onto the reflection parity \(\sigma\) of \(H_n\). This commutes with (2), since its coefficients are even in \(\theta\) and the reflection is independent of \(s\). On the two straight rays the boundary conditions have zero coefficients through degree \(n+3\). At degree \(n+4\), the upper straight-ray value of the projected jet is \(-\beta A H_n'(\pi/4)\): the upper and lower unprojected values are \(-\gamma_+ A H_n'(\pi/4)\) and \(+\sigma\gamma_- A H_n'(\pi/4)\), using \(H_n'(-\pi/4)=-\sigma H_n'(\pi/4)\). Smooth position errors of order \(r^6\) affect the trace only at order \(r^{n+5}\).

The transverse Laplace recurrence can now be taken pointwise in \(s\). The degree \(n+1\) term is zero by its harmonic boundary condition in the selected parity. The degree \(n+2\) term is \(-r^{n+2}H_n\,\mathcal V_0 A/[4(n+1)]\), where \(\mathcal V_0\) is the order-zero transverse coefficient of the longitudinal operator in (2), including the constant potential. At degree \(n+4\), applying the longitudinal operators to the lower coefficients leaves all angular frequencies proportional to \(H_n\) except those from the quadratic anisotropic term. The latter have particular primitive
\[
 -\frac{\mathcal B A}{2}\,r^{n+4}\left(
                 \frac{H_{n+2}}{4(n+3)}+
                 \frac{H_{n-2}}{12(n+1)}\right).
\]
The formula includes \(n=2\) with \(H_0=1\). The free degree \(n+4\) harmonic vanishes on the ray in this parity. Using \(H_{n\pm2}(\pi/4)=\pm H_n'(\pi/4)/n\), the primitive's ray value is \(-\mathcal B A\,H_n'(\pi/4)/[12(n+1)(n+3)]\). Comparing with the projected trace yields (1). This calculation only projects the jets and applies equally when neither physical wall has a reflection symmetry. [Orthogonal meridian recurrence](orthogonal-quartic-fourth-resonance.md#a-local-first-resonance-identity)

## All-frequency exclusion and a noncircular realization

For the identity chart \(\psi(\zeta)=\zeta\), define
\[
 M(s)=\frac{3}{8}\kappa^4+\frac34\kappa\kappa''
                              +\frac58(\kappa')^2 .
\]
Then \(b=3\kappa^2/2\ge0\), and (1) has no \(k\)-dependent term. Multiplying by \(A\) and integrating around the closed curve gives
\[
 12(n+1)(n+3)\int_\Gamma\beta A^2\,ds
 =-\int_\Gamma b(A')^2\,ds+\int_\Gamma M A^2\,ds.
\]
Consequently a sufficient condition for unequal full far fields at **every positive wavenumber and each individual incidence** is
\[
                    180\,\min_\Gamma\beta>\max_\Gamma M,
             \qquad \min_\Gamma\beta>0 .
 \tag{3}
\]
The proof uses \(n\ge2\), and \(k^2\) enters only the discarded constant angular frequency. More generally, for a non-identity chart with \(b\ge0\) the same test holds with \(M=6a_3k^2+\kappa^2 b/4+b''/4-(\kappa')^2/8\), which also gives a bounded-band condition.

For an explicit noncircular edge take the ellipse \((2\cos t,\sin t,0)\). Its speed is \(g(t)=(1+3\sin^2 t)^{1/2}\) and \(|\kappa|=2g^{-3}\). The identities for \(g_t\) and \(g_{tt}\) give \(1\le g\le2\), \(|g_t|\le3/2\), and \(|g_{tt}|\le21/4\). Applying \(g^{-1}\partial_t\) twice to \(\pm2g^{-3}\) yields \(|\kappa'|\le9\), \(|\kappa''|\le99\). Hence \(M\le1641/8<360\), so the constant \(\beta=2\) meets (3).

To realize these jets on actual walls, apply \((X_1,X_2,z)\mapsto(2X_1,X_2,z)\) to the two balls of radius \(\sqrt2\) centered at \((0,0,\pm1)\). Their common rim and each horizontal interior section at \(z=0\) are the specified ellipse and its interior, respectively. Choose \(x\) positive in the outward horizontal normal direction. Near the rim, the relevant walls are the lower graph of the upper solid and the upper graph of the lower solid, with respective positive and negative heights for \(x>0\) and opposite signs for \(x<0\). Replace these heights by \(f(x)\) and \(-f(x)\) near \(x=0\), where \(f(x)=x+8\beta x^5\), using a smooth cutoff interpolation inside a small planar annulus. The interpolated graphs retain the same height signs on either side. The change is implemented on each solid by a vertical translation with a smooth vertical cutoff supported near the marked graph. Its height increment tends uniformly to zero with the planar annulus width, so the vertical derivative stays positive and this is a smooth diffeomorphism of that solid and its exterior. The other sheet of each ellipsoid is separated in height and unaffected.

For \(x>0\), \(\arctan(f(x)/x)=\pi/4+\beta r^4+O(r^8)\), with \(r^2=x^2+f(x)^2\). The reflected graph has the lower angle and thus the prescribed \(\beta\). The horizontal slice at \(z=0\) is unchanged, so every outward planar normal ray is in the unbounded common exterior past the rim. Each such ray enters the local exterior wedge. Smooth \(s\)-dependent wall modifications of order \(x^6\) preserve these properties if small in the annulus and still preserving the graph height signs. This yields smooth nonrotational obstacles with the all-frequency exclusion.

The [periodic spectral argument](noncircular-band-stability.md) treats variable profiles and compact bands. The [shape-neighborhood application](open-crossing-shape-neighborhood.md) constructs a strictly star-shaped ellipse pair for which all-frequency separation persists under small unrestricted smooth wall perturbations in the stated topology.
