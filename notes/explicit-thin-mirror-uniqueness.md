# An explicit thinness bound from one traveling plane wave

Fix \(k>0\). Suppose the reference sound-soft solid \(D\) is invariant under reflection \(S(x',z)=(x',-z)\), lies in \(|z|\le\delta\), and its projection onto the horizontal plane fits in a disk of radius \(a\). For either solid assume smooth boundary, boundedness, regular openness, and connected exterior. If
\[
                     (k\delta)\max(1,ka)\le \frac1{64},                    \tag{1}
\]
then one full complex far field at this frequency and **any** direction \(d=(d',d_z)\) with \(d_z\ne0\) identifies \(D\) among all such mirror-invariant solids. The comparison may cross \(D\), have disconnected components, and have arbitrarily large diameter. The constant is sufficient. The result includes the axial doubly resonant shell case, without measuring the comparison's eigenfunctions.

More generally let \(P\) be the compact horizontal projection of \(\overline D\), and let \(m\) be the area of its closed \(1/k\)-neighborhood. The same conclusion follows with \(a\) in (1) replaced by \(\sqrt{m/(4\pi)}\). This accommodates widely separated projected components. Indeed, in the disk version the enlarged area is at most \(\pi(a+1/k)^2\le4\pi\max(a,1/k)^2\). Below write \(A=\max(1/k,\sqrt{m/(4\pi)})\), so \(k^2A\delta\le1/64\).

## The odd physical field in a half-space

By covariance and linearity, reflecting the single measured traveling-wave field produces the incident wave with direction \(Sd\) on the same solid. Its odd part, divided by \(ikd_z\) after taking the half difference, has incident field
\[
               I(x',z)=e^{ikd'\cdot x'}\frac{\sin(kd_z z)}{kd_z}.
\]
Let \(s\) be the corresponding outgoing odd scattered field. Below we prove
\[
                 \sup_{|z|\ge 1/k}|s(x',z)|\le
                         \frac{135}{4}\,k A\delta .                        \tag{2}
\]

Put \(b=1/(2k)\) and use the infinite layer \(0<z<b\). Extend the odd total field by zero inside the obstacle, and set \(\widetilde s=-I\) there. This extension is \(H^1\) on the layer. Outside a sufficiently large horizontal disk the ordinary outgoing expansion and its differentiated form give \(s,\nabla s=O(|x'|^{-2})\), uniformly for \(0\le z\le b+1\). Indeed the leading far-field amplitude is smooth, odd in the vertical direction and vanishes at grazing, where \(z/|x|=O(1/|x'|)\). Inside the disk ordinary Lipschitz gluing across the smooth sound-soft wall applies.

Let \(\zeta(z)\) equal one for \(0\le z\le\delta\), decrease linearly to zero at \(2\delta\), and vanish above. Put \(\chi(x')=(1-k\,\operatorname{dist}(x',P))_+\), \(L=\chi\zeta I\), \(W=\widetilde s+L\). Both \(L,W\) vanish on the lower plane, \(W=0\) in \(D\), and \(L\) vanishes near the top of the layer. Use the form
\[
 {\cal B}(v,w)=\int_{0<z<b}(\nabla v\cdot\nabla\bar w-k^2v\bar w)
                       -\langle T_k v|_b,w|_b\rangle .
\]
The outgoing upper half-space Dirichlet-to-Neumann multiplier is \(i\sqrt{k^2-|\xi|^2}\) with the nonnegative imaginary branch of the square root. Its real part is nonpositive. It is the multiplier of the actual scattered field at this plane, by horizontal Fourier transformation of the outgoing free Green function from the compact wall source below. The ratio at the grazing circle has a removable numerator cancellation for an odd source, and the circle itself has measure zero. The exterior equation tested with \(W\) gives \({\cal B}(W,W)={\cal B}(L,W)\). The zero trace of \(W\) on the obstacle removes its Neumann source. The reflected extension and these tests require no bound on the curvature or area of the wall. [Chandler-Wilde and Monk, upper half-space angular spectrum and variational form](https://doi.org/10.1137/040615523)

For \(v=0\) at \(z=0\), vertical integration and Cauchy–Schwarz give \(\|v\|_2\le b\|\nabla v\|_2\). Thus
\[
 \tfrac34\|\nabla W\|_2^2\le\operatorname{Re}{\cal B}(W,W),\qquad
 |{\cal B}(L,W)|\le\tfrac54\|\nabla L\|_2\|\nabla W\|_2,\qquad
 \|\nabla\widetilde s\|_2\le\tfrac83\|\nabla L\|_2.                       \tag{3}
\]
Use \(|I|\le z,\ |\partial_z I|\le1,\ |\nabla' I|\le kz\). The vertical derivative of \(L\) has modulus at most one in \(0<z<\delta\), and at most two in \(\delta<z<2\delta\) since \(\zeta+z/\delta=2\) there. Its horizontal gradient has modulus at most \(2k\delta\) since \(z\zeta(z)\le\delta\). Its horizontal support has area at most \(4\pi A^2\). Hence
\[
             \|\nabla L\|_2^2\le4\pi A^2\delta(5+8(k\delta)^2),
       \qquad \|\nabla L\|_2\le\tfrac92\sqrt{\pi}\, A\sqrt\delta .        \tag{4}
\]

## Estimating the reflected Green function over the entire plane

Fix \(x=(x',h)\) with \(h\ge1/k\). Use \(\Phi(x,y)=e^{ik|x-y|}/(4\pi|x-y|)\), \(D_x(y)=\Phi(x,y)-\Phi(x,Sy)\), and \(\psi=\zeta D_x\) on the positive layer. For a source height \(v\in[-2\delta,2\delta]\) let \(H=h-v\ge31/(32k)\). If \(R=(|y'-x'|^2+H^2)^{1/2}\), then
\(\|R^{-j}\|_{L^2(dy')}=\sqrt{\pi/(j-1)}\,H^{1-j}\) for \(j>1\). Direct differentiation gives
\[
 \begin{aligned}
 \|\partial_v\Phi\|_2
 &\le (k+1/(\sqrt2 H))/(4\sqrt\pi)\le k/(2\sqrt\pi),\\
 \|\nabla'\partial_v\Phi\|_2
 &\le (k^2+3k/(\sqrt2 H)+3/(\sqrt3 H^2))/(4\sqrt\pi)
          \le 3k^2/(2\sqrt\pi).
 \end{aligned}
\]
For the second line differentiate \(H e^{ikR}(ik/R^2-1/R^3)\) in the horizontal variables and use \(|\nabla' R|\le1\). Integrating the derivatives from \(-z\) to \(z\) gives \(\|D_x\|_2\le kz/\sqrt\pi\), \(\|\partial_zD_x\|_2\le k/\sqrt\pi\), and \(\|\nabla'D_x\|_2\le3k^2z/\sqrt\pi\). Use the same linear cutoff calculation as in (4) to find
\[
             \|\nabla\psi\|_2^2\le (k^2\delta/\pi)(5+18(k\delta)^2),
       \qquad \|\nabla\psi\|_2\le \tfrac94 k\sqrt{\delta/\pi}.             \tag{5}
\]

The odd compact distribution \(f=(-\Delta-k^2)\widetilde s\) in full space is the physical single-layer density on the smooth boundary, up to the orientation sign. This follows by integrating the continuous piecewise smooth field by parts on both sides. Convolution with \(\Phi\) recovers the extended field by entire outgoing uniqueness. In the source pairing for \(s(x)\) one can replace \(\Phi(x,\cdot)\) by half its odd part difference \(D_x/2\), and multiply by the even cutoff \(\zeta(|z|)\), which equals one on the entire wall. Odd reflection then gives precisely one positive-layer integral
\[
 s(x)=\int_{0<z<b}\big(\nabla\widetilde s\cdot\nabla\psi-k^2\widetilde s\,\psi\big).
\]
The pairing is bilinear. Horizontal compact cutoffs tending to one justify the identity also for the displayed \(H^1\) test. Combining (3)–(5) and the vertical \(L^2\) bound gives (2), since \((5/4)(8/3)(9/2)(9/4)=135/4\). Odd reflection covers \(h\le-1/k\).

## One measurement excludes every different mirror realization

Let \(t=1/k\), and let \(E\) be the union of open slabs of half-width \(t\) centered at \(z=n\pi/(k|d_z|)\), \(n\in\mathbb Z\). On the complement of these slabs, \(|I|\ge 2/(\pi k)\) by the first-lobe sine bound. By (1) and (2), \(k|s|\le135/256<2/\pi\), so the physical odd total does not vanish on any excluded plane.

If a comparison with equal data met one of these planes, maximize a horizontal coordinate over its compact slice there. From the maximizing point a horizontal ray goes straight to infinity outside both obstacles. Equal far fields and mirror symmetry identify the odd fields on this ray. The comparison's Dirichlet condition forces the reference field to vanish at the endpoint, a contradiction. Thus both obstacles and their filled union are contained in \(E\). Every difference chamber has vertical Dirichlet gap at least \((\pi k/2)^2>k^2\), which is incompatible with the nonzero common-field discrepancy required for distinct obstacles. This also covers multiple separated components. In this symmetric case equality of just the measured odd amplitudes suffices throughout. Apply the discrepancy argument to the normalized odd field itself, which cannot vanish on any nonempty open subset of its connected physical exterior since its incident term is nonzero along a sequence tending to infinity and the scattered term decays. [Difference chambers and directions close to grazing](thin-mirror-slab-uniqueness.md)

For example take \(k=1\), \(a=20\), \(\delta=1/1280\). Every smooth mirror solid inside this cylinder, including nonconvex ones, is distinguished from every other mirror solid by one axial plane wave. The cylinder radius exceeds the [necessary ball radius at simultaneous double resonance](parity-spectral-count.md). The certificate uses the small physical odd response of the reference to infer the position of the comparison, whose size is unrestricted. A common mirror and geometric thinness enter this theorem; removing both restrictions would require another argument.

The [Lean estimate for the normalized odd field](../InverseScattering/ExplicitThinMirrorBounds.lean) composes the squared norm bounds and constants above with the [sine lower bound](../InverseScattering/PeriodicIncidenceGap.lean). The [coordinate slab theorem](../InverseScattering/VerticalSlabEnergy.lean) supplies the spectral gap for the comparison in three dimensions. Half-space coercivity for the obstacle field, its Green representation and the physical plane confinement are proved in this note.
