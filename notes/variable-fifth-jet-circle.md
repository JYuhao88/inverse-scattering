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

Assume equal far fields. The physical totals agree in the unbounded common exterior by Rellich's lemma and continuation, and their smooth one-sided jets agree around the exposed circle. Each nonzero real combination of the first total's two quadratures has finite boundary order by harmonic lifting, and the two quadratures are independent by their far incident phases. Its transverse Taylor coefficients cannot all vanish identically along the entire circle: their azimuthal derivatives would then give a flat spatial jet. After the smooth gauge \(\sqrt\rho\) and the conformal chart, let \(n\) be its first transverse degree which is nonzero somewhere on the circle. The leading term is \(r^n A(\phi)H_n(\theta)\), where \(n\ge2\) is even, \(A\) is real, smooth and periodic and \(A\not\equiv0\). Here \(H_n=\cos(n\theta)\) if \(n=2\bmod4\) and \(H_n=\sin(n\theta)\) if \(n=0\bmod4\). These statements follow by harmonicity of the leading transverse term and the two zero traces on the tangent rays. [Finite transverse order on a ring](finite-jet-circle-resonance.md) · [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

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
For two such solutions \(c,d\) their determinant \(c_m d_{m+1}-c_{m+1}d_m\) is constant by the recurrence. It tends to zero as \(m\to+\infty\) because both sequences are square summable. A nonzero solution has a nonzero pair of consecutive coefficients, so the zero determinant there gives proportionality of the two pairs. The recurrence with nonzero off-diagonal propagates proportionality in both directions. Thus the eigenspace is one dimensional over \(\mathbb C\), and its real solutions span at most one real line. [Lean scalar lemmas](../InverseScattering/PeriodicRimWronskian.lean)

Putting the constant back in adds \(12N_n b\) to every eigenvalue. For \(n\ne n'\), an equality \(\lambda_{n,j}+12N_n b=\lambda_{n',j'}+12N_{n'}b\) selects at most one real \(b\), since \(N_n\ne N_{n'}\). Take the union over the countably many pairs. Away from this set each energy \(E\) permits at most one transverse order, with a one-dimensional real leading amplitude space. The two independent physical quadratures would have to attain that same order. A nonzero real combination cancels their entire leading coefficient on the circle and has a higher finite transverse order. This contradicts (1), including when \(E\) is already a periodic eigenvalue. This argument excludes a match at every individual \(k,d\), uniformly over the free parts of the walls.

## Keeping the mean fifth-order coefficient of the quartic

For the orthogonal quartic use its original mean \(\beta_0=1+2R-R^2/2>0\), where \(2R^3-2R-1=0,\ R>1\). Here \(b_s=3/R>0,\ a_3>0\) and \(b_s/(12\beta_0)\) is irrational. At \(\delta=0\) the eigenvalues in degree \(n\) are \(12N_n\beta_0+b_s m^2\), \(m\ge0\). Two distinct degrees have disjoint spectra by irrationality. At fixed \(n\) the two harmonics with \(m>0\) can have the same eigenvalue. [Quartic arithmetic](finite-jet-circle-resonance.md#orthogonal-quartic-jets)

For **each prescribed finite upper wavenumber \(K\)** there is a positive amplitude bound such that **every** \(0<|\delta|\) below that bound distinguishes the obstacles at all \(0<k\le K\) and all incident directions, with \(b=\beta_0\). To see this, take \(|\delta|\le\beta_0/2\). The lower bound \(12N_n\beta_0/2\) on (1) leaves finitely many degrees below \(E_{\max}=6a_3 K^2+b_s/4\). In those degrees, the min–max principle moves each ordered eigenvalue from its \(\delta=0\) value by at most \(12N_n|\delta|\). Only finitely many unperturbed indices could therefore reach this window, even using the initial bound \(|\delta|\le\beta_0/2\). Distinct degrees have a positive minimum gap among these finitely many levels whenever there is a pair to compare. Making twice the maximum permitted shift smaller than this gap retains separation across degrees. At each individual degree the Fourier recurrence has already split every multiplicity as soon as \(\delta\ne0\). Equation (1) and the two physical quadratures now give the same contradiction.

With the same fixed mean \(\beta_0\), **all but countably many amplitudes \(\delta\)** give separation simultaneously at every positive \(k\). Indeed label the eigenvalues in each transverse degree by increasing order. On \(\delta>0\) they are simple and real analytic. Locally, take a contour separating a simple eigenvalue: the resolvent on the contour has a norm-convergent Neumann series in the bounded multiplication perturbation, so its Riesz projection and the contour integral weighted by spectral parameter are analytic. Their scalar matrix elements on a fixed eigenvector at the center have analytic ratio equal to the nearby eigenvalue. Min–max gives convergence of each ordered eigenvalue at \(\delta=0\). For different degrees their limits there are distinct by irrationality. Each cross-degree eigenvalue difference is therefore nonidentically zero on \((0,\infty)\) and has only isolated zeros there. Take the countable union over indices; negative amplitudes are covered by the translation \(\phi\mapsto\phi+\pi\). The exceptional values could still give different far fields by another argument.

For a concrete interval, **\(b=\beta_0,\ 0<|\delta|\le1/10000\) separates every single wave with \(0<k\le10\)**. Here \(a_3=2-(R-1)^2<2,\ b_s/4<1\), so \(E<1201\). Since \(\beta_0>2\), every even \(n\ge6\) has spectral floor at least \(12\cdot63(2-1/10000)>1201\). Only \(n=2,4\) remain, with \(N_n=15,35\). At \(\delta=0\) the distance between any two levels in these different degrees is bounded below by \(b_s\,\mathrm{dist}(20C,\mathbb Z)\), where \(C=12\beta_0/b_s=8R^2+2R-1\). Substitution in the defining cubic gives \(1.19148<R<1.19149\), and rational arithmetic at these endpoints gives \(254.7<20C<254.9\). Thus the gap exceeds \(1/5\) since \(b_s>2\). The combined perturbation of two such levels is at most \(12(15+35)/10000=3/50\). They therefore cannot coincide, while the nonzero cosine amplitude splits all same-degree multiplicities. [Exact rational band check](../experiments/devcloud/20261201T193426Z-24f67664/run.log)

## Real-analytic obstacles with these jets

The [native Danus review](../experiments/danus/signed-runs/variable-fifth-jet-circle/receipt.json) covers the periodic equation, generic parameter statements, existence of a small-amplitude interval on each prescribed band, and the realization below. The explicit numerical endpoints for the band ending at ten follow from the separate rational check above.

For an explicit family, keep the lower quartic and replace the upper defining function \(F_+=(|x|^2-1)^2-2z\), at its original level \(\epsilon\), by
\[
 F_+(x)+z^5\bigl(32(b-\beta_0)+32\delta x_1/R\bigr)
       \exp\bigl(-Lz^2-(\rho^2-R^2)^2\bigr).
\]
On the upper tangent ray of unit meridian radius \(r\), \(z=r/\sqrt2+O(r^2)\) and \(x_1=R\cos\phi+O(r)\). The original angular derivative of the residual is \(-2\sqrt2\,r+O(r^2)\). Thus this perturbation adds \(2(b-\beta_0)+2\delta\cos\phi\) to \(\gamma_+\) and leaves \(\gamma_-\) unchanged. It realizes the required \(\beta\) exactly. At fixed finite \(b,\delta\) its global \(C^1\) norm tends to zero as \(L\to\infty\), since \(z^5 e^{-Lz^2}\) and its first derivative tend uniformly to zero and the horizontal Gaussian controls the remaining factors. The unperturbed level is compact and regular, and the defining function grows at infinity. Hence a sufficiently small \(C^1\) perturbation gives a normal graph in a collar of the level and adds no distant components. The new walls are admissible and real analytic. The perturbation vanishes everywhere in the equatorial plane, preserving the exposed outward rays. The conclusion tolerates arbitrary further smooth alterations preserving the stated jets and exposure. Arbitrary smooth crossings need not have this circular contact or these lower-order jets. [Original quartic geometry](bare-overlap-contact-ball.md#exact-separation-in-the-quartic-family-with-a-pinching-overlap)
