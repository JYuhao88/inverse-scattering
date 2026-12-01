---
fact_id: 94f4d1fdcedefdda
problem_id: single-wave-uniqueness
author: direct-variable-fifth-COhBj1
predecessors: [a25d15ab3759ba59]
glossary_introduces: {}
external_refs: []
---

## statement
Let D1,D2 be nonempty bounded connected open C-infinity sound-soft obstacles in R^3 with connected exteriors, and let G denote the unbounded component of the intersection of their exteriors R^3 minus the respective closed solids. Suppose they share the entire circle of cylindrical coordinates rho=R>0, z=z0 and that at each point of the circle their outward common-exterior wedge belongs to G. In the same local conformal chart x+iy=psi(zeta) in every transverse section at azimuth phi, put x=rho-R, y=z-z0, zeta=r exp(i theta), and assume psi is holomorphic with real Taylor coefficients, psi(0)=0, psi'(0)=1, psi(zeta)=zeta+a2 zeta²+a3 zeta³+O(zeta^4). Assume the two wall arcs have smooth periodic expansions theta_±(r,phi)=±pi/4+gamma_±(phi) r^4+O(r^5) and put beta(phi)=(gamma_+(phi)−gamma_−(phi))/2. Assume b_s=6a3/R²−6a2/R³+3/(2R^4)>0, the coefficient of r² cos(2theta) in S=|psi'|²/(R+Re psi)². At k>0 and real unit direction d, the physical total on each exterior is exp(ik d dot x)+u^s solving the Helmholtz equation with homogeneous Dirichlet data and an outgoing Sommerfeld-scattered part; the full complex far field is the coefficient of exp(ik|x|)/|x| in u^s over the whole observation sphere. If the full far fields agree for the same k,d, then each nonzero real combination of the two traveling quadratures, after multiplying by sqrt(rho) and composing with psi, has first transverse degree a finite even n≥2 nonzero somewhere on the circle, with leading term r^n H_n(theta)A(phi), where H_n=cos(n theta) for n=2 mod 4 and sin(n theta) for n=0 mod 4. The nonzero smooth real periodic A satisfies −b_s A''+12(n+1)(n+3) beta(phi) A=(6a3 k²+b_s/4) A.
For each fixed real delta≠0 and beta(phi)=b+delta cos(phi), there exists a countable subset of real offsets b, depending only on the chart data and delta and independent of k,d and all higher wall terms, outside which these two far fields differ for every k>0 and every real unit d. For the quartic chart data 2R³−2R−1=0, R>1, a2=2R²−1, a3=−R²+2R+1 and fixed b=beta0=1+2R−R²/2, all but countably many nonzero delta distinguish the obstacles simultaneously at every k>0 and every d. Moreover for every fixed finite K>0 there exists eta(K)>0 such that every 0<|delta|<eta(K) distinguishes the obstacles for every 0<k≤K and every d. Finally, for any fixed finite real b,delta these local hypotheses are realized by real-analytic admissible obstacles: put epsilon=(R²−1)², keep the lower quartic {( |x|²−1 )²+2z<epsilon}, and use the sublevel at epsilon of (|x|²−1)²−2z+z^5[32(b−beta0)+32 delta x_1/R] exp(−L z²−(rho²−R²)²) as the upper obstacle for all sufficiently large L>0, where rho²=x_1²+x_2² and z=x_3. These realizations retain the exposed rim at rho=R,z=0.

## proof
# A single exposed circle with an azimuth-dependent fifth derivative

Consider two bounded connected smooth sound-soft obstacles with connected exteriors. Suppose their walls cross on a circle of cylindrical radius \(R>0\), and the common wedge along the circle belongs to the unbounded common exterior. Use a single real-coefficient conformal chart \(x+iy=\psi(\zeta)=\zeta+a_2\zeta^2+a_3\zeta^3+\cdots\) in the transverse meridian planes, where \(x=\rho-R,\ y=z-z_0,\ \zeta=r e^{i\theta}\). Denote the azimuth around the circle by \(\phi\). The two arcs bounding the wedge have smooth angular expansions
\[
 \theta_\pm(r,\phi)=\pm\pi/4+\gamma_\pm(\phi)r^4+O(r^5).
\]
Write \(\beta(\phi)=(\gamma_+(\phi)-\gamma_-(\phi))/2\), and
\[
 S=\frac{|\psi'|^2}{(R+\Re\psi)^2},\qquad
 b_s=[r^2\cos2\theta]S=\frac{6a_3}{R^2}-\frac{6a_2}{R^3}+\frac{3}{2R^4}.
\]
Assume \(b_s>0\). Fix any real \(\delta\ne0\) and take \(\beta(\phi)=b+\delta\cos\phi\). **Outside a countable exceptional set of offsets \(b\), any two obstacles with these local data are distinguished by each incident plane wave at every positive wavenumber.** The exceptional set depends only on the local coefficients and \(\delta\). Neither obstacle needs a rotational band or global symmetry. The common part of the two fifth-order angular shifts and all higher-order wall terms are free.

## A periodic equation for the first common boundary coefficient

Assume equal far fields. The physical totals agree in the unbounded common exterior by Rellich's lemma and continuation, and their smooth one-sided jets agree around the exposed circle. Each nonzero real combination of the first total's two quadratures has finite boundary order by harmonic lifting, and the two quadratures are independent by their far incident phases. Its transverse Taylor coefficients cannot all vanish identically along the entire circle: their azimuthal derivatives would then give a flat spatial jet. After the smooth gauge \(\sqrt\rho\) and the conformal chart, let \(n\) be its first transverse degree which is nonzero somewhere on the circle. The leading term is \(r^n A(\phi)H_n(\theta)\), where \(n\ge2\) is even, \(A\) is real, smooth and periodic and \(A\not\equiv0\). Here \(H_n=\cos(n\theta)\) if \(n=2\bmod4\) and \(H_n=\sin(n\theta)\) if \(n=0\bmod4\). These statements follow by harmonicity of the leading transverse term and the two zero traces on the tangent rays. [Finite transverse order and the orthogonal-chart constants, signed Danus fact a25d15ab3759ba59] · [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

In this chart the jet equation is
\[
 \Delta_\zeta w+k^2|\psi'|^2 w+S(1/4+\partial_\phi^2)w=0 .
\]
Put \(t=\pi/4\) and let \(\sigma\) denote the parity of \(H_n\). Project the transverse Taylor polynomial through degree \(n+4\) to that parity. Its boundary values at \(t\) are zero below degree \(n+4\). At degree \(n+4\) the upper and lower unprojected values are respectively \(-\gamma_+ A H_n'(t)\) and \(-\gamma_- A H_n'(-t)\), by taking the traces on the displaced rays. Since \(H_n'(-t)=-\sigma H_n'(t)\), their parity projection at \(t\) is \(-\beta A H_n'(t)\).

The transverse recurrence can now be evaluated on each Fourier coefficient of these jets. In the equation the \(m\)-th coefficient has scalar potential \(k^2|\psi'|^2+(1/4-m^2)S\). Its \(r^2\cos(2\theta)\) coefficient is \(B_m=6a_3k^2+(1/4-m^2)b_s\). In the [orthogonal meridian recurrence](orthogonal-quartic-fourth-resonance.md#a-local-first-resonance-identity) the degree \(n+1\) term is zero, the \(n+2\) term is proportional to the leading \(H_n\) and the free \(n+4\) harmonic vanishes on the ray. Thus, before any division by a leading amplitude, the equation at that degree is
\[
 12(n+1)(n+3)\widehat{\beta A}(m)=B_m\widehat A(m).
\]
This holds also for modes where \(\widehat A(m)=0\), since every surviving forcing term at that order is linear in that coefficient. Only the smooth jet coefficients on the circle have been Fourier transformed. Fourier inversion gives the necessary periodic equation
\[
   -b_s A''+12N_n\beta(\phi)A=EA,\qquad
   N_n=(n+1)(n+3),\qquad E=6a_3 k^2+b_s/4.                      \tag{1}
\]

## Simplicity and the exceptional offsets

For fixed \(n\), first omit the constant \(12N_n b\). The operator on periodic \(H^2(S^1)\) is a bounded real multiplication perturbation of the periodic Laplacian with coefficient \(b_s>0\). It is self-adjoint with compact resolvent. Write its countable real spectrum as \(\{\lambda_{n,j}\}\). Each eigenvalue is simple. In fact the Fourier coefficients \(c_m\) of an eigenfunction obey
\[
   6N_n\delta(c_{m-1}+c_{m+1})=(\lambda-b_s m^2)c_m,\qquad m\in\mathbb Z .
\]
For two such solutions \(c,d\) their determinant \(c_m d_{m+1}-c_{m+1}d_m\) is constant by the recurrence. It tends to zero as \(m\to+\infty\) because both sequences are square summable. A nonzero solution has a nonzero pair of consecutive coefficients, so the zero determinant there gives proportionality of the two pairs. The recurrence with nonzero off-diagonal propagates proportionality in both directions. Thus the eigenspace is one dimensional over \(\mathbb C\), and its real solutions span at most one real line.

Putting the constant back in adds \(12N_n b\) to every eigenvalue. For \(n\ne n'\), an equality \(\lambda_{n,j}+12N_n b=\lambda_{n',j'}+12N_{n'}b\) selects at most one real \(b\), since \(N_n\ne N_{n'}\). Take the union over the countably many pairs. Away from this set each energy \(E\) permits at most one transverse order, with a one-dimensional real leading amplitude space. The two independent physical quadratures would have to attain that same order. A nonzero real combination cancels their entire leading coefficient on the circle and has a higher finite transverse order. This contradicts (1), including when \(E\) is already a periodic eigenvalue. This argument excludes a match at every individual \(k,d\), uniformly over the free parts of the walls.

## Keeping the mean fifth-order coefficient of the quartic

For the orthogonal quartic use its original mean \(\beta_0=1+2R-R^2/2>0\), where \(2R^3-2R-1=0,\ R>1\). Here \(b_s=3/R>0,\ a_3>0\) and \(b_s/(12\beta_0)\) is irrational. At \(\delta=0\) the eigenvalues in degree \(n\) are \(12N_n\beta_0+b_s m^2\), \(m\ge0\). Two distinct degrees have disjoint spectra by irrationality. At fixed \(n\) the two harmonics with \(m>0\) can have the same eigenvalue. [Quartic arithmetic, signed Danus fact a25d15ab3759ba59]

For **each prescribed finite upper wavenumber \(K\)** there is a positive amplitude bound such that **every** \(0<|\delta|\) below that bound distinguishes the obstacles at all \(0<k\le K\) and all incident directions, with \(b=\beta_0\). To see this, take \(|\delta|\le\beta_0/2\). The lower bound \(12N_n\beta_0/2\) on (1) leaves finitely many degrees below \(E_{\max}=6a_3 K^2+b_s/4\). In those degrees, the min–max principle moves each ordered eigenvalue from its \(\delta=0\) value by at most \(12N_n|\delta|\). Only finitely many unperturbed indices could therefore reach this window, even using the initial bound \(|\delta|\le\beta_0/2\). Distinct degrees have a positive minimum gap among these finitely many levels whenever there is a pair to compare. Making twice the maximum permitted shift smaller than this gap retains separation across degrees. At each individual degree the Fourier recurrence has already split every multiplicity as soon as \(\delta\ne0\). Equation (1) and the two physical quadratures now give the same contradiction.

With the same fixed mean \(\beta_0\), **all but countably many amplitudes \(\delta\)** give separation simultaneously at every positive \(k\). Indeed label the eigenvalues in each transverse degree by increasing order. On \(\delta>0\) they are simple and real analytic. Locally, take a contour separating a simple eigenvalue: the resolvent on the contour has a norm-convergent Neumann series in the bounded multiplication perturbation, so its Riesz projection and the contour integral weighted by spectral parameter are analytic. Their scalar matrix elements on a fixed eigenvector at the center have analytic ratio equal to the nearby eigenvalue. Min–max gives convergence of each ordered eigenvalue at \(\delta=0\). For different degrees their limits there are distinct by irrationality. Each cross-degree eigenvalue difference is therefore nonidentically zero on \((0,\infty)\) and has only isolated zeros there. Take the countable union over indices; negative amplitudes are covered by the translation \(\phi\mapsto\phi+\pi\). The exceptional values could still give different far fields by another argument.

## Real-analytic obstacles with these jets

For an explicit family, keep the lower quartic and replace the upper defining function \(F_+=(|x|^2-1)^2-2z\), at its original level \(\epsilon\), by
\[
 F_+(x)+z^5\bigl(32(b-\beta_0)+32\delta x_1/R\bigr)
       \exp\bigl(-Lz^2-(\rho^2-R^2)^2\bigr).
\]
On the upper tangent ray of unit meridian radius \(r\), \(z=r/\sqrt2+O(r^2)\) and \(x_1=R\cos\phi+O(r)\). The original angular derivative of the residual is \(-2\sqrt2\,r+O(r^2)\). Thus this perturbation adds \(2(b-\beta_0)+2\delta\cos\phi\) to \(\gamma_+\) and leaves \(\gamma_-\) unchanged. It realizes the required \(\beta\) exactly. At fixed finite \(b,\delta\) its global \(C^1\) norm tends to zero as \(L\to\infty\), since \(z^5 e^{-Lz^2}\) and its first derivative tend uniformly to zero and the horizontal Gaussian controls the remaining factors. The unperturbed level is compact and regular, and the defining function grows at infinity. Hence a sufficiently small \(C^1\) perturbation gives a normal graph in a collar of the level and adds no distant components. The new walls are admissible and real analytic. The perturbation vanishes everywhere in the equatorial plane, preserving the exposed outward rays. The conclusion tolerates arbitrary further smooth alterations preserving the stated jets and exposure. Arbitrary smooth crossings need not have this circular contact or these lower-order jets.


### Direct scalar recurrence with possible zero Fourier coefficients

Put \(\theta_0=\pi/4\). In one Fourier mode let \(a=\widehat A(m)\), and keep the chosen parity throughout. Its homogeneous part of degree \(n+1\) is zero since it is harmonic and the unique parity harmonic of that degree is nonzero at \(\theta_0\). The degree \(n+2\) part is the constant potential times \(-a r^{n+2}H_n/[4(n+1)]\); this vanishes at \(\theta_0\), so the possible parity harmonic addition is also zero there and hence has zero coefficient. At degree \(n+4\) all forcing terms have a radial primitive proportional to \(H_n\), except the anisotropic coefficient \(B_m\). Its particular primitive is
\[
 -\frac{aB_m}{2}r^{n+4}
  \left(\frac{H_{n+2}}{4(n+3)}+\frac{H_{n-2}}{12(n+1)}\right).
\]
This follows from \(\Delta(r^p H_j)=(p^2-j^2)r^{p-2}H_j\) and the cosine product identity, also for the even case \(n=2,\ H_0=1\). The free harmonic at \(n+4\) vanishes at \(\theta_0\). Using \(H_{n+2}(\theta_0)=H_n'(\theta_0)/n\) and \(H_{n-2}(\theta_0)=-H_n'(\theta_0)/n\), evaluation of the primitive gives \(-aB_m H_n'(\theta_0)/[12(n+1)(n+3)]\), after removing \(r^{n+4}\). Equating this with the known projected trace gives the Fourier identity in the main proof. The derivation divides only by \(H_n'(\theta_0)\ne0\) and the positive integer denominators.

For the quartic constants, \(R\in(1,\sqrt{3/2})\) and the irreducible cubic \(2R^3-2R-1=0\) give \(b_s=3/R>0\) and \(b_s/(12\beta_0)=1/(8R^2+2R-1)\notin\mathbb Q\). If the ratio were rational, the latter formula would contradict the cubic's irreducibility. The leading harmonic line and the finite-order conclusion used here follow from the harmonic lift \(e^{kt}v(x)\) for a real quadrature combination \(v\) and finite Dirichlet vanishing order on a smooth patch. The proof of the same local ingredients for constant beta is in signed fact a25d15ab3759ba59; the variable-beta projection and Fourier product have been derived here independently.

### Admissibility of the analytic realization

For \(0<\epsilon<1/4\), the original upper level is contained in \(r_{\rm phys}<\sqrt 3\), where \(r_{\rm phys}=|x|\), because the lower bound \((r_{\rm phys}^2-1)^2-2r_{\rm phys}\) increases beyond \(\sqrt 3\) and is strictly above \(1/4\) there. At \(F_+=\epsilon\) put \(w=r_{\rm phys}^2-1\in[-1,2)\). Then \(\nabla F_+\cdot(x-e_3)=3w^2+4w-2w^3+2+\epsilon(1+2w)>0\): for \(w\ge0\), the first three terms are \(2w^2(2-w)+w(4-w)\ge0\); for \(w=-t\le0\), the expression is at least \(3(t-2/3)^2+2/3-\epsilon>0\). The center \(e_3\) lies in the sublevel. Hence every radius from \(e_3\) has exactly one outward regular level intersection. Compactness gives a regular radial graph with connected interior and exterior, and reflection gives the corresponding lower obstacle. The orthogonal parameter indeed satisfies \(0<\epsilon<1/4\) from \(1<R<\sqrt{3/2}\). After the uniform small C¹ perturbation, the same properties follow from level collar isotopy, or the preserved strictly positive radial normal derivative together with preservation of the signs away from the original level. At the outer contact \(\rho=R,\ z=0\), the outward equatorial rays are outside both closed solids as the perturbation vanishes exactly on that plane; the local common exterior wedge connects to those rays, verifying exposure everywhere on the ring.
