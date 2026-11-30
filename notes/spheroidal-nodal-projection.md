# Axial spheroids among smooth sound-soft obstacles

Fix any \(k>0\). Let \(D_0\) be a prolate or oblate spheroid in \(\mathbb R^3\), with boundary \(\Gamma_0\) and polar axis parallel to the incident direction \(d\). If a nonempty bounded smooth sound-soft obstacle \(D\) with connected exterior has the same full complex far field for the incident plane wave \(e^{ikd\cdot x}\), then \(D=D_0\). The comparison need not be symmetric, convex, analytic or nested. This is a paper proof. It uses separation for the reference field and unique continuation in the exterior of the arbitrary comparison.

Translate and rotate so that the reference is centered at zero and \(d=e_3\). A translation contributes only the same constant phase to the incident amplitudes in both direct problems. Write \(\sigma=1\) for prolate and \(\sigma=-1\) for oblate, \(\gamma=kc>0\) for focal parameter \(c\), and \(K\) for the closed focal segment or disk. Off \(K\) the real chart is
\[
 X=c\bigl(\sqrt{\xi^2-\sigma}\,\omega_1,\sqrt{\xi^2-\sigma}\,\omega_2,\xi\eta\bigr),
 \quad \eta=\omega_3,\quad \omega\in S^2.
\]
Here \(\xi>1\) in the prolate case and \(\xi>0\) in the oblate case. The boundary is the level \(\xi=b\). By forward uniqueness the reference scattered field is zonal. The regular zonal angular eigenfunctions \(S_n\) are real and orthonormal for \(d\eta\), and its projected radial modes satisfy
\[
 A S_n=\lambda_n S_n,\quad
 A=-\partial_\eta((1-\eta^2)\partial_\eta)+\sigma\gamma^2\eta^2,\qquad
 ((\xi^2-\sigma)Y_n')'=(\lambda_n-\gamma^2\xi^2)Y_n .
\]
Min–max gives \(|\lambda_n-n(n+1)|\le\gamma^2\). [DLMF prolate chart](https://dlmf.nist.gov/30.13) · [DLMF oblate chart](https://dlmf.nist.gov/30.14) · [Projection and boundary estimates](spheroidal-focal-obstruction.md#continuation-from-a-spheroid)

## Factorial angular bounds

Write \(L_m\) for the orthonormal Legendre functions. There are constants \(C,B>0\) independent of \(n,m\) such that
\[
 |\langle S_n,L_m\rangle|\le C\frac{B^{|n-m|}}{|n-m|!}.
 \tag{1}
\]
To see this, multiply by \(\eta^2\) in the Legendre basis. It couples only degrees differing by at most two. If \(P_{\le m}\) and \(P_{\ge m}\) are the low and high projections, projecting \(A S_n=\lambda_n S_n\) gives
\[
 \begin{aligned}
 \|P_{\le m} S_n\|_2
 &\le\frac{\gamma^2}{\lambda_n-m(m+1)}\|P_{\le m+2}S_n\|_2
       &&\text{if }\lambda_n>m(m+1),\\
 \|P_{\ge m} S_n\|_2
 &\le\frac{\gamma^2}{m(m+1)-\lambda_n}\|P_{\ge m-2}S_n\|_2
       &&\text{if }\lambda_n<m(m+1).
 \end{aligned}
\]
For the indicated side of \(n\), once \(d_*=|n-m|\) exceeds a fixed integer depending on \(\gamma\), each denominator is at least \(d_*^2/2\). Iterate towards \(n\) in steps of two and stop just before that fixed threshold, using \(\|S_n\|_2=1\). For either parity, the product \(d_*^2(d_*-2)^2\cdots\) down to the last positive integer of that parity is at least \(d_*!\), by pairing each integer of that parity with its predecessor. The factors omitted at the stopping threshold cost a fixed constant. Enlarging the constants for smaller \(d_*\) yields (1), as well as the same bounds on the low and high projection norms with the corresponding cutoff \(m\).

For \(M=C_0(1+|\eta|)\ge1\), the Legendre recurrence and normalization give \(|L_m(\eta)|\le C_0M^m\) on \(\mathbb C\). The Legendre expansions of \(S_n\) consequently converge locally normally on \(\mathbb C\) and extend the real eigenfunctions. Summing (1) with \(m\ge n\) and \(m<n\) gives
\[
 |S_n(\eta)|\le C M^n e^{BM}.
 \tag{2}
\]
In fact for \(m=n+d_*\), \(M^m=M^nM^{d_*}\), and for \(m=n-d_*\) the corresponding factor is at most \(M^n\). The plane-wave data \(f_n=\langle e^{i\gamma b\eta},S_n\rangle\) satisfy
\[
 |f_n|\le C\frac{B_1^n}{n!}.
 \tag{3}
\]
Indeed, Taylor's term of degree \(m<n\) is paired only with \(P_{\le m}S_n\), giving a bound by \(C(\gamma b)^mB^{n-m}/[m!(n-m)!]\). The remainder of degree \(m\ge n\) is bounded by the absolute exponential tail, using \(\|\eta^m\|_2\le\sqrt 2\). [DLMF Legendre recurrence](https://dlmf.nist.gov/18.9)

## The radial extension and outgoing growth

Use the complex coordinate \(q\) with
\[
 \xi(q)=\tfrac12(q+\sigma/q),\qquad \sqrt{\xi(q)^2-\sigma}=\tfrac12(q-\sigma/q).
\]
The physical radial chart corresponds to \(q>1\) and has boundary at \(q_b=b+\sqrt{b^2-\sigma}>1\). Both \(p(\xi(q))=\xi(q)^2-\sigma\) and \(d\xi/dq\) are nonzero for \(|q|>1\). We now take \(Y_n\) to be the **scattered** mode, so \(Y_n(b)=-f_n\). Its \(\xi\)-derivative at \(b\) is \(-M_n f_n\), with \(M_n\) the scalar outgoing Dirichlet-to-Neumann multiplier in the \(S_n\) basis for \(\partial_\xi\). The exterior DtN bound and the metric pairing give \(|M_n|\le C(n+1)^2\). More explicitly, the unique radiating Dirichlet solution with datum \(S_n\) has no other angular modes, since projecting onto such a mode and reconstructing yields a radiating solution with zero Dirichlet data. The pairing against \(S_n\) computes the \(\xi\)-multiplier after division by \(2\pi c\,p(b)\), using \(h_\eta h_\varphi/h_\xi=c\,p(b)\). For the outgoing projection explicitly, along real spheroidal slices \(X=c\xi\omega+O(\xi^{-1})\), \(|X|=c\xi+O(\xi^{-1})\), and \(\partial_\xi X=c\omega+O(\xi^{-2})\) uniformly on the sphere. The differentiable far-field expansion, or differentiation of the fixed physical layer, gives \(Y_j=O(\xi^{-1})\) and \(Y'_j-i\gamma Y_j=O(\xi^{-2})\). Along a fixed Euclidean radial ray \(\partial_{|x|}\xi=c^{-1}+O(|x|^{-2})\) and \(\partial_{|x|}\omega=O(|x|^{-3})\), so reconstructing \(Y_jS_j\) preserves Sommerfeld radiation. On the real unit sphere the eigenfunction energy identity bounds \(\|\nabla S_n\|_2^2\le|\lambda_n|+\gamma^2\). The boundary parametrization at \(b\) is a nonsingular diagonal linear image of the sphere, hence its pulled-back smooth metric is uniformly equivalent to the spherical metric, also at the poles. Thus \(\|S_n\|_{H^{1/2}(\Gamma_0)}\le C\|S_n\|_{H^1(S^2)}\le C(n+1)\). Boundedness of the DtN map in its dual pairing gives the polynomial bound. This also computes the coefficient for general data, by linearity and boundedness on smooth angular expansions. [Exterior DtN estimate, Baskin–Spence–Wunsch](https://arxiv.org/abs/1504.01037) · [Detailed spheroidal DtN pairing](spheroidal-focal-obstruction.md#why-the-physical-cauchy-coefficients-decay-rapidly-enough)

The radial equation has analytic coefficients on \(|q|>1\), so mode germs can be continued along paths there. Their monodromy is trivial. For each real \(\omega\in S^2\), the physical single-layer formula with the actual fixed real source wall gives a function holomorphic near complex infinity after multiplication by \(q e^{-i\gamma\xi(q)}\). Indeed, with \(\omega\) kept real,
\[
 Q_y(q)=(X(q,\omega)-y)\cdot(X(q,\omega)-y)
       =c^2\xi(q)^2+O(q)
\]
uniformly in \((\omega,y)\) on their compact real domains. The root with physical sign at positive \(q\) is \(c\xi(q)(1+O(q^{-1}))\), obtained from a convergent root expansion near \(q^{-1}=0\). Its difference from \(c\xi(q)\), and \(q/\sqrt{Q_y(q)}\), are holomorphic through \(q^{-1}=0\), uniformly on a smaller disk. Integrating the demodulated kernel and projecting onto \(S_n\) preserve this property. Thus the continued \(q e^{-i\gamma\xi(q)}Y_n(\xi(q))\) is single-valued on a neighborhood of infinity. A loop there generates the fundamental group of \(|q|>1\), so uniqueness of the analytic ODE makes every outgoing mode single-valued on that exterior domain. [Physical Green formula, Colton–Kress](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

For any fixed \(q_0>1\), propagate the Cauchy data from \(q_b\) to \(|q|=q_0\) along a positive real segment and circular arcs. The first-order system for \((Y_n,Y_n'/(n+1))\), using \(\xi\)-derivative in its second entry, has norm at most \(C(q_0)(n+1)\) on these compact paths, since \(\lambda_n=O((n+1)^2)\). Therefore the continuation to the circle costs at most \(e^{C(q_0)(n+1)}\), which preserves the factorial bound (3) after enlarging its base. Apply the maximum principle to \(q e^{-i\gamma\xi(q)}Y_n(\xi(q))\) on \(|q|\ge q_0\), including infinity. This yields uniform constants on that domain:
\[
 |Y_n(\xi(q))|
 \le \frac{C B_2^n}{n!\,|q|}\exp(-\gamma\Im \xi(q)).
 \tag{4}
\]
By (2) and (4) the scattered series \(V(q,\eta)=\sum_n Y_n(\xi(q)) S_n(\eta)\) converges locally normally on \(\{|q|>1\}\times\mathbb C\), since \(q_0\) can be chosen arbitrarily close to 1. Summing gives
\[
 |V(q,\eta)|\le\frac{C}{|q|}\exp\!\bigl(-\gamma\Im\xi(q)+C(1+|\eta|)\bigr)
 \qquad (|q|\ge q_0).
 \tag{5}
\]
The constants may depend on the reference, on \(k\), and on \(q_0\). On the real physical chart the sum agrees with the reference scattered field outside the reference by projection and angular completeness. The series is locally uniformly convergent for real \(\xi,\eta\) throughout the chart. Each summand solves Helmholtz and is smooth even at the polar axis. Distributional convergence and elliptic regularity therefore give a Helmholtz continuation on \(\mathbb R^3\setminus K\).

## Curves of common zeros

Write \(w=(1-\eta)\xi(q)\). This is a holomorphic change of angular coordinate on \(|q|>1\), since \(\xi(q)\ne0\) there. In these coordinates let
\[
 U(q,w)=e^{i\gamma(\xi(q)-w)}+V(q,1-w/\xi(q)),\qquad
 U^\#(q,w)=\overline{U(\bar q,\bar w)}.
\]
Both are holomorphic on \(\{|q|>1\}\times\mathbb C\). For any \(w\) fixed, along real \(q\to+\infty\) the first term has constant modulus \(e^{\gamma\Im w}>0\), while the second tends to zero by (5). Thus no entire fiber \(w=\mathrm{const}\) is a zero curve. If \(U=U^\#=0\) and \(|q|\ge q_0>1\), dividing (5) by the incident modulus at the two conjugate points gives, for a constant \(A>0\),
\[
 \log |q|+\gamma|\Im w|\le A(2+|w|/|q|).
 \tag{6}
\]
Here \(|\xi(q)|\ge (1-q_0^{-2})|q|/2\).

Consider a closed irreducible one-dimensional component \(C_*\) of the common zero set. Its projection to \(w\) is nonconstant by the fixed-\(w\) test. Two consequences of (6) hold uniformly on \(C_*\). First \(|q|\le A_1+|w|\), by applying (6) whenever \(|q|>\max(q_0,|w|)\). Second \(|q|\le A_2\) on the imaginary \(w\)-axis, by applying (6) whenever \(|q|\ge\max(q_0,A/\gamma)\) and canceling the term at most \(\gamma |\Im w|\) from the right.

Choose \(R>\max(1,A_2)\). On each \(w\)-fiber take the supremum of \(0\) and \(\log(|q|/R)\) over \(C_*\). The resulting envelope \(v(w)\) is finite, upper semicontinuous, and every positive value is attained. In fact, on a compact set of \(w\)'s the fiber radii are bounded, and any sequence giving a positive limiting supremum stays bounded away from \(|q|=1\), so closedness applies. At a maximizing point choose a local normalized branch with parameter \(z\) and \(w=w_0+z^m\). The \(w\)-coordinate is nonconstant on each such branch by the identity theorem on the connected normalization of the irreducible curve. The function \(\log(|q(z)|/R)\) is harmonic and agrees with \(v\) at \(w_0\). The normalized branch wraps each small parameter circle \(m\) times around the base circle, giving the submean inequality for \(v\) at \(w_0\). At a zero of \(v\) the same inequality follows from nonnegativity. Thus \(v\) is subharmonic on \(\mathbb C\). [Demailly, analytic-set decomposition and normalization](https://www-fourier.ujf-grenoble.fr/~demailly/source_files/analgeom/agbook.pdf)

The envelope vanishes on the imaginary axis and grows at most as \(O(\log(2+|w|))\). On right half-disks the positive harmonic function \(\varepsilon\Re\sqrt{1+w}\) dominates it on their boundaries for sufficiently large radii, since on the semicircle its size is bounded below by a positive multiple of \(\varepsilon |w|^{1/2}\). Apply the maximum principle and let the radii tend to infinity and then \(\varepsilon\downarrow0\). Reflect the barrier on the left. It follows that \(v=0\), hence \(|q|\le R\) on \(C_*\).

Now take the envelope \(\sup(\{1\}\cup\{|q|:(q,w)\in C_*\})\) over each fiber. The same argument, using subharmonicity of the modulus in a normalized parameter, shows it is a bounded subharmonic function on \(\mathbb C\). It is constant by Liouville's theorem and is strictly greater than \(1\) because \(C_*\) is nonempty. A maximum of \(|q|\) is therefore attained on the connected normalization of \(C_*\), so \(q\) is constant by the maximum modulus principle.

Any constant-\(q\) curve at positive real \(q_*>1\) implies that the whole physical confocal slice \(\xi(q_*)\) is nodal, by analytic continuation in \(w\). The only such slice is \(\xi=b\). Indeed, if \(\xi(q_*)\ne b\), each full radial mode has zero values at the two levels. For all sufficiently high \(n\), \(\lambda_n>\gamma^2\max(b,\xi(q_*))^2\). The radial energy identity between the levels forces this mode to vanish, then radial ODE uniqueness forces it to vanish in the exterior. But the projection of the incident plane wave has a nonzero incoming coefficient
\[
 -\frac{S_n(-1)}{i\gamma}\frac{e^{-i\gamma\xi}}{\xi}.
\]
This follows by integration by parts in \(\eta\) and by \(S_n(-1)\ne0\) for the nontrivial regular angular eigenfunction. An outgoing correction cannot cancel that coefficient. [Detailed radial exclusion and incoming coefficient](confocal-spheroids.md#a-boundary-test-for-every-sufficiently-high-degree)

It follows that every smooth two-dimensional wall patch off \(K\) on which the continued field vanishes lies in \(\Gamma_0\). To check this, first take a point away from the axis, so that physical coordinates \((q,w,\varphi)\) are smooth and the projection to the real \((q,w)\)-plane has one-dimensional kernel. Its restriction to the two-dimensional patch has rank at least one at the point. Its image therefore gives an accumulating family of common zeros in the real \((q,w)\)-plane. The holomorphic common zero set has local complex dimension at most one because \(U\) is not identically zero. A non-isolated point lies on a one-dimensional irreducible component by local analytic decomposition, and the preceding argument gives \(q=q_b\). The axis points follow by continuity, since the axis cannot contain an open subset of the smooth wall patch.

## Arbitrary comparison obstacles

Suppose \(D\) has the reference far field. Let \(E\) be the component containing infinity of \(\mathbb R^3\setminus(\overline D\cup K)\). Rellich and unique continuation identify the continued reference field with the comparison total field in \(E\). At any point \(x\in\partial E\setminus K\), one has \(x\in\partial D\), because the components of the open set \(\mathbb R^3\setminus(\overline D\cup K)\) are open and relatively closed. Locally the smooth exterior of \(D\) is connected on one side of its boundary. In a boundary neighborhood disjoint from \(K\), this local exterior therefore lies in \(E\). Continuity to the Dirichlet wall gives a smooth nodal patch of the reference continuation there. By the local result,
\[
 \partial E\subseteq \Gamma_0\cup K.
\]
The connected exterior of \(D_0\) is wholly contained in \(E\), since it contains the far tail and avoids \(\partial E\). The open set \(D_0\setminus K\) is connected as well. In the centered spheroid, a point outside \(K\) can follow its outward real radial ray to an inner collar of \(\Gamma_0\) disjoint from \(K\), and the collar is connected. Thus \(D_0\setminus K\) either lies entirely in \(E\) or misses \(E\). The first alternative would force the nonempty open obstacle \(D\) to lie in \(\Gamma_0\cup K\), an impossibility. Hence \(E\) is exactly the reference exterior. In particular \(\Gamma_0\subseteq\partial D\) and \(D\subseteq D_0\). If the comparison exterior had any point in \(D_0\), a path in that connected open exterior from the point to infinity would cross \(\Gamma_0\subseteq\partial D\). Therefore \(D_0\subseteq\overline D\), and the interior of \(\overline D\) is \(D\) by its smooth boundary. This proves equality.

The factorial angular estimates and the exterior \(q\)-coordinate are essential to the extension. The same common-zero argument with angular growth faster than \(\exp(C|\eta|)\) gives no bound on large \(|q|\) over the imaginary \(w\)-axis. Axial incidence makes the reference field zonal, so its two real meridian coordinates are represented by just two complex variables. The argument leaves nonaxial incidence and general reference surfaces open.
