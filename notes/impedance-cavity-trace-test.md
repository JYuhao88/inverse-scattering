# A fixed-frequency collar test using modified Helmholtz inverses

Fix two bounded smooth strictly nested sound-soft obstacles \(D_i\Subset D_o\) with connected exteriors in \(\mathbb R^3\). Fix the real wavenumber \(k>0\), one incident plane wave, and the full exact complex far-field amplitude from \(D_o\). Take radii \(R_1<R_2<R\) strictly enclosing both obstacles already in \(B_{R_1}\). Let \(U\) be the known physical total field in the exterior of \(B_{R_1}\). It can be recovered there by adding the plane wave to the outgoing spherical harmonic expansion with the measured coefficients. Only ordinary exterior spheres physically beyond the obstacles are needed. All balls in this construction are auxiliary; the two sound-soft walls stay fixed.

Choose a smooth radial cutoff \(\chi\) which is zero on a neighborhood of \(\overline{B}_{R_1}\) and one near and beyond \(R_2\). Put \(w=\chi U\), extended by zero into the inner ball, and \(f=(\Delta+k^2)w\) in \(G=B_R\setminus\overline{D_i}\). The known forcing is supported in a free annulus. Let \(H=-\Delta\) on \(L^2(G)\), with zero Dirichlet condition at the inner wall and \(\partial_\nu v=ikv\) on the auxiliary sphere. Its adjoint changes the sign of \(i\) in this last condition. For any nonempty open ball \(C\) compactly contained in \(R_2<|x|<R\),
\[
            \text{the one-wave far fields match}
       \quad\Longleftrightarrow\quad y|_C=0,\qquad
                        (H-k^2)y=f .                                 \tag{1}
\]
Indeed \(y+w\) solves Helmholtz with zero boundary on the inner obstacle. If the far fields match, the actual inner field equals \(U\) in the remote annulus; subtracting \(w\) gives the unique impedance solution \(y\). Conversely a zero on \(C\) propagates through the connected homogeneous annulus, so \(y+w\) agrees with \(U\) near the auxiliary sphere and glues to it outside. Outgoing uniqueness identifies this glued field as the physical inner total field. This works for disconnected outer walls and shells, at arbitrary shell Dirichlet multiplicity, without a real-analytic wall hypothesis. The impedance condition is used on the artificial sphere only.

## Certifying the inversion with coercive solves

Write \(\tau=k^2\), \(K=(H+\tau)^{-1}\), \(B=I-2\tau K\). The forms for \(K,K^*\) have real part \(\|\nabla v\|^2+\tau\|v\|^2\), so both are coercive modified Helmholtz inverses at the same real \(k\) in the auxiliary boundary condition. They obey \(\|K\|\le1/\tau\). For \(v=Kx\), integration by parts gives
\[
 \|(H+\tau)v\|^2-\|(H-\tau)v\|^2=4\tau\Re(Hv,v)=4\tau\|\nabla v\|^2 ,
\]
so \(\|B\|\le1\). The map \(B\) is invertible. It is identity plus compact, and a vector in its kernel yields a homogeneous real Helmholtz solution with the artificial impedance. The imaginary part of its energy identity forces zero trace on the sphere, and the impedance gives zero Neumann trace there. Boundary continuation and connectedness of \(G\) give zero everywhere. This still holds if the corresponding cavity with a *Dirichlet* outer sphere happens to resonate.

The inverse \(K\) is Hilbert–Schmidt. Elliptic boundary regularity gives a bounded map from \(L^2(G)\) to \(H^2(G)\); the two smooth boundary types are on disjoint components and the impedance is lower order. The embedding \(H^2(G)\to L^2(G)\) is Hilbert–Schmidt: extend on a larger cube, cut off and periodize, then use \(\sum_{n\in\mathbb Z^3}(1+|n|^2)^{-2}<\infty\). Thus
\[
 E=I-B^*B=2\tau(K+K^*)-4\tau^2K^*K
\]
is positive and Hilbert–Schmidt. It has \(\|E\|<1\), since \(B\) is boundedly invertible. Search for an \(N\ge1\) and a certified \(e_N<1\) with \(\|E^N\|_{\rm HS}\le e_N\). Some finite \(N\) works in exact arithmetic, since \(\|E^N\|_{\rm HS}\le\|E\|^{N-1}\|E\|_{\rm HS}\). In particular all calibration operators can be formed using only \(K,K^*\); the squared Hilbert–Schmidt norm is the volume integral of the squared integral kernel on \(G\times G\). Then
\[
                  \|B^{-1}\|\le d_N^{-1},\qquad
                  d_N=\sqrt{1-e_N^{1/N}}>0,                           \tag{2}
\]
because \(E\) is positive selfadjoint. A certified finite-rank approximation plus an explicit remainder in Hilbert–Schmidt norm is also sufficient to bound \(e_N\). An unbounded discretization error cannot certify (2).

Solve \(By=Kf\) by
\[
 y_0=0,\qquad y_{n+1}=y_n+B^*(Kf-By_n),\qquad y-y_n=E^n y.
\]
For any trial \(\tilde y\), including a numerical iterate, let \(r=Kf-B\tilde y\). The following is a certificate at the **original** real frequency:
\[
        b=\|\tilde y\|_{L^2(C)}-\|r\|_{L^2(G)}/d_N>0
           \quad\Longrightarrow\quad \|y\|_{L^2(C)}\ge b>0.           \tag{3}
\]
Whenever the far fields differ, (1) gives a positive collar norm. The exact iterations converge, so some finite iterate passes (3). For a realization, the exact collar norm is zero, and every certified lower bound in (3) is nonpositive. This provides no finite universal stopping time and no conclusion of equality from an unresolved interval. The comparison does not require computing shell eigenfunctions or a resonance-free neighborhood of the physical wave number. [Example with an exactly blind monopole](impedance-cavity-spherical-channel.md) · [Validated negative-energy iteration](impedance-cavity-shifted-channel.md) · [Geometric calibration](star-cavity-calibration.md) · [Direct far-field error bound](cavity-to-far-field.md)

## What the collar norm measures on the actual wall

Let \(\Gamma=\partial D_o\) and \(T\) be the outer traces \(\partial_\nu v\) of all complex Dirichlet shell modes at \(k^2\), including the zero element. The normal points out of \(D_o\). Let \(g_o\) be the outer physical total Neumann trace. Given such a mode \(v\), glue \(Y=y+w-v\) inside the shell to \(Y=y+w-u_o\) outside \(D_o\) and within \(B_R\). The value is continuous across \(\Gamma\). The shell-side normal derivative minus the outer-side derivative is \(g_o-\partial_\nu v\). The remaining boundary conditions are inner Dirichlet and homogeneous outer-sphere impedance. In the collar \(Y=y\). For every \(\psi\in L^2(C)\), duality against \(V=(H^*-k^2)^{-1}(1_C\psi)\) therefore gives
\[
           (y,\psi)_{C}=(g_o-\partial_\nu v,V|_\Gamma)_\Gamma
\]
with inner products linear in the first argument. This follows directly by integration by parts, first against smooth \(\psi\), then by density. It is the bounded-cavity version of the [signed interface formula](local-neumann-trace-distance.md).

Let \(C_\Gamma\) bound the trace \(H^1(G)\to L^2(\Gamma)\). It can be taken from any fixed two-sided tubular neighborhood in \(G\): for a tube of half-width \(a\) with Jacobian at least \(j>0\), one may use \(C_\Gamma^2=\max(1/a,2a)/j\). In each normal segment integrate \(|V(0)|^2\le2|V(s)|^2+2|s|\int_{-a}^a|V'|^2\) over \(-a<s<a\) and divide by \(2a\). By (2), \(\|V\|\le L\|\psi\|\) with \(L=1/(\tau d_N)\). The real part of its energy identity further gives \(\|\nabla V\|^2\le k^2\|V\|^2+\|\psi\|\|V\|\). Taking the supremum over unit \(\psi\) gives
\[
 \boxed{\displaystyle
 \operatorname{dist}_{L^2(\Gamma)}(g_o,T)
       \ \ge\ \frac{\|y\|_{L^2(C)}}{C_\Gamma\sqrt{(1+k^2)L^2+L}}
       \ \ge\ \frac{\max(0,b)}{C_\Gamma\sqrt{(1+k^2)L^2+L}} .}
\]
This is a fixed-pair physical trace estimate at simultaneous even and odd resonance. The remaining universal question is whether the collar field can vanish for a distinct strictly enclosing wall. Elliptic iteration certifies a positive gap when the physical fields differ; invertibility of the auxiliary problem alone gives no contradiction in the zero-collar case.
