# A finite-jet resonance test on an exposed orthogonal circle

Let two bounded smooth sound-soft obstacles with connected exteriors have a common circle \(\rho=R>0,\ z=z_0\), where \((\rho,\phi,z)\) are cylindrical coordinates. Assume their local common exterior wedge at every point of the circle belongs to the unbounded common exterior. Use the same real-coefficient conformal chart \(x+iy=\psi(\zeta)\) in every transverse plane, with \(x=\rho-R,\ y=z-z_0,\ \psi(0)=0,\ \psi'(0)=1\). Write \(\psi(\zeta)=\zeta+a_2\zeta^2+a_3\zeta^3+O(\zeta^4)\) and \(\zeta=re^{i\theta}\). The two outward transverse wall arcs have angles
\[
 \theta_\pm(r,\phi)=\pm(\pi/4+\beta r^4)+O(r^5),\qquad \beta\ne0,
 \tag{1}
\]
with smooth remainders around the circle. Equivalently their Cartesian arc positions agree, through order five in \(r\), with the displayed angular model. The actual walls may depend on \(\phi\) in every neighborhood of the circle.

Write \(b_s\) for the coefficient of \(r^2\cos 2\theta\) in
\[
 S=\frac{|\psi'|^2}{(R+\operatorname{Re}\psi)^2}.
\]
If full complex far fields agree for a traveling plane wave at \(k>0\), there are integers \(n\ge2\) even and \(m\ge0\) satisfying
\[
 12\beta(n+1)(n+3)=6a_3k^2+(1/4-m^2)b_s .
 \tag{2}
\]
If the only allowed pair \((n,m)\) at a given \(k\) has \(m=0\), a match is also impossible. Both tests apply to each individual incident direction. When \(b_s/(12\beta)\) is irrational, at most one pair \((n,m)\) satisfies (2) at a fixed \(k\).

## Proof on the ring

Rellich and unique continuation identify the two physical total fields on the unbounded common exterior. At each ring point their smooth one-sided spatial jets agree by continuity from the common wedge. Hence the common jet satisfies both Dirichlet trace conditions, by using the physical field of each obstacle on its own wall. The smooth jet coefficients around the ring can be taken from either field. [Exposed crossing jets](exposed-crossing-angle.md)

The real and imaginary parts of the first physical total are linearly independent over \(\mathbb R\). Any real relation would force a nonzero real linear combination of \(\cos(kt)\) and \(\sin(kt)\) on the far ray \(td\) to tend to zero, since the scattered part tends to zero. For any nonzero real combination \(v\), its harmonic lift \(e^{ks}v\) has finite vanishing order at the smooth Dirichlet wall. It follows that the transverse Taylor coefficients cannot all vanish identically on the circle: otherwise all their \(\phi\)-derivatives would vanish there too, making the full spatial jet flat. [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

Multiply \(v\) by \(\sqrt{\rho}\) and pull back by \(\psi\) to obtain \(w\). Its smooth jets satisfy
\[
 \Delta_\zeta w+k^2|\psi'|^2 w+S(1/4+\partial_\phi^2)w=0 .
 \tag{3}
\]
Take the first transverse degree \(n\) with a coefficient that is nonzero somewhere along the ring. All lower coefficients are identically zero. By (3) the degree-\(n\) term is harmonic transversely and by the two leading trace conditions it vanishes on the rays \(\pm\pi/4\). These conditions force even \(n\ge2\) and a single real angular line \(H_n\), where \(H_n=\cos(n\theta)\) for \(n\equiv2\bmod4\) and \(H_n=\sin(n\theta)\) for \(n\equiv0\bmod4\). Thus that term is \(r^n H_n(\theta)A(\phi)\) with \(A\not\equiv0\).

Project the jet through degree \(n+4\) to the reflection parity of \(H_n\) under \(\zeta\mapsto\bar\zeta\). The coefficients in (3) are reflection-even so this preserves the equation. Reflection of either arc differs from the other by \(O(r^6)\) in Cartesian position at the same \(\phi\). The projected jet still vanishes through degree \(n+4\) on the model arcs, since the transverse gradient of the jet is \(O(r^{n-1})\). This replacement only uses smooth transverse jets.

For any Fourier coefficient of \(A\) that is nonzero, take the same Fourier coefficient in all the jet equations. At this stage the model trace angles are independent of \(\phi\), so Fourier projection commutes with each trace equation. In (3) it replaces \(\partial_\phi^2\) with \(-m^2\). The resulting scalar Taylor jet has a reflection-even potential \(k^2|\psi'|^2+(1/4-m^2)S\). Its quadratic \(\cos 2\theta\) coefficient is \(B=6a_3k^2+(1/4-m^2)b_s\). The orthogonal fourth-order recurrence gives \(B=12\beta(n+1)(n+3)\). It applies over \(\mathbb C\) by linearity, or to a nonzero real or imaginary part of the Fourier jet. This projection uses only smooth periodic coefficients on the circle. [Orthogonal meridian recurrence](orthogonal-quartic-fourth-resonance.md#a-local-first-resonance-identity)

Subtracting (2) for two pairs shows that an irrational ratio \(b_s/(12\beta)\) forces the same \(m\), then the same \(n\). Whenever the pair is unique, the degree-\(n\) coefficient \(A\) maps the real two-dimensional space of physical quadratures injectively into the real \(m\)-th circle harmonics. Indeed a nonzero combination whose degree-\(n\) term cancels has a higher finite transverse degree, contradicting uniqueness of \(n\). The target consists of constants when \(m=0\), which is impossible. For \(m>0\), the two real leading amplitudes form a basis of \(\operatorname{span}\{\cos(m\phi),\sin(m\phi)\}\). The complex leading amplitude is therefore nowhere zero on the circle and has winding \(m\) or \(-m\), according to the orientation of its real coefficient matrix. If either physical obstacle is invariant under an axial-plane reflection that fixes the incidence, covariance makes both amplitudes even in the corresponding angular coordinate. This reduces the real target dimension to one even for \(m>0\), again excluding a match in the unique-pair case.

## Orthogonal quartic jets

For the orthogonal pinching quartics, take the same chart and retain only their transverse five-jets. Here \(R\) is the root greater than one of \(2R^3-2R-1=0\), with \(R^2<3/2\), and
\[
 a_2=2R^2-1,\qquad a_3=-R^2+2R+1,\qquad
 \beta=1+2R-R^2/2.
\]
The expansion of \(S\) gives \(b_s=6a_3/R^2-6a_2/R^3+3/(2R^4)=3/R\), using the cubic. Thus (2), with \(N=(n+1)(n+3)\ge15\), is
\[
 k^2(4R^2-1)=(8R^2+2R-1)N+m^2-1/4 .
 \tag{4}
\]
The cubic is irreducible over \(\mathbb Q\) by the rational root test. Hence \(1,R,R^2\) are rationally independent, so \(b_s/(12\beta)=1/(8R^2+2R-1)\) is irrational. Equation (4) forces \(k^2\in\mathbb Q(R)\). It admits no rational \(k^2\), since the coefficient of \(R\) on the right is \(2N>0\). Moreover the entire real band \(0<k\le6\) is excluded: the right-hand side of (4) minus \(36(4R^2-1)\) is at least \(-24R^2+30R+83/4>0\). These conclusions hold for azimuth-dependent walls retaining (1) with these chart data and with the full circle still exposed. Beyond this band the remaining candidates are contained in the locally finite set (4) with \(m\ge1\). The winding condition is necessary at those candidates. [Exact quartic chart calculation](quartic-orthogonal-fifth-jet.md)
