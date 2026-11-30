# Outgoing Green correction for a transverse wall test

Let \(D\Subset O\) be smooth sound-soft obstacles with connected exteriors, \(\Gamma=\partial O\), and \(g=\partial_\nu u_O|_\Gamma\) for the outward normal of \(O\) and the physical axial plane wave \(e^{ikz}\). Write \(T\) for the outer normal trace space of the full complex shell eigenspace at \(k^2\). Suppose \(O\) is rotational about the \(z\)-axis. On its wall choose a rotational chart with meridian
\[
     p(z)=(P(z),0,z),\qquad P(z)>0,\qquad z\in I .
\]
With a fixed smooth \(\chi\ge0\) of compact support in \(I\) and unit integral, let
\[
 b_k=\frac{\chi(z)e^{-ikz}}{2\pi P(z)\sqrt{1+P'(z)^2}}
 \quad\text{on the rotated patch},\qquad
 J(k)=\int_\Gamma b_k(x)u_D(x)\,dS_x .
\]
Thus \(b_k\,dS=\chi(z)e^{-ikz}\,dz\,d\theta/(2\pi)\) on the patch. If the inner field is rotationally invariant, \(J\) reduces to the meridian test. Rotation of the inner obstacle is unnecessary for the correction estimate itself.

Suppose all candidate inner obstacles satisfy \(zn_z\ge0\), are contained in a common compact subset of a bounded open neighborhood \(U\), and \(U\) is positively separated from \(\operatorname{supp}b_k\). Require the transverse phase estimate
\[
  \partial_z\bigl(|R_\theta p(z)-y|-z\bigr)\le-\gamma<0
      \quad (z\in\operatorname{supp}\chi,\ \theta\in[0,2\pi],\ y\in \overline U).
 \tag{1}
\]
Here \(R_\theta\) is axial rotation. One may use a slightly smaller \(U\) for the later cutoff. For an ordinary radial gap, (1) follows from bounded axial distances and the positive horizontal gap, with \(\|P'\|_\infty\) small enough. It also holds with \(U\) a common thin neighborhood of the bounded union of the axis and equator. Take the support patch strictly below the equator and a positive distance from the axis. For equatorial sources near \(z=0\) the axial component of the distance gradient is nonpositive. For sources near the axis, the horizontal component of the displacement has uniform positive modulus, so the axial component of the unit direction is strictly below one. A sufficiently small \(\|P'\|_\infty\) handles both parts with one margin. These statements concern the chosen patch, so a collar of the entire outer wall away from all inner obstacles is unnecessary. [Source and phase geometry for expanding rings](large-ring-high-frequency.md#a-compact-tube-source-and-a-transverse-trace-test)

## Separating the free term and the correction

Write \(P_k=-\Delta-k^2\), \(\Phi_k(x)=e^{ik|x|}/(4\pi|x|)\), and form the free and inner Dirichlet potentials
\[
 L_k(y)=\int_\Gamma\Phi_k(y-x)b_k(x)\,dS_x,\qquad
 G_k(y)=\int_\Gamma G_D^+(y,x)b_k(x)\,dS_x .
\]
The outgoing Dirichlet Green kernel is symmetric in its two real exterior arguments. This is the bilinear Green identity with no conjugation: both kernels have zero inner trace, their pair of outgoing terms on a large sphere cancels in the limit, and their point sources give the swapped kernel values. Consequently \(G_k|_\Gamma\) is exactly the kernel \(K_{b_k}\) in the bilinear residual pairing. In this normalization
\[
 J(k)=\int_\Gamma (g-t)(y)G_k(y)\,dS_y
      \quad (t\in T),\qquad
 \operatorname{dist}_{L^2(\Gamma)}(g,T)\ge \frac{|J(k)|}{\|G_k\|_{L^2(\Gamma)}}.
 \tag{2}
\]
The signs follow from gluing \(u_D-v\) in the shell to \(u_D-u_O\) outside. The shell-side normal derivative minus the exterior-side derivative of the glued field equals \(g-\partial_\nu v\), and hence this is its \(P_k\) source density. [Signed interface and local test identity](local-neumann-trace-distance.md#the-signed-source-and-the-local-testing-kernel)

Choose one smooth \(0\le\psi\le1\) equal to one near the common location set for \(D\), with compact support in \(U\). The free potential satisfies, for any fixed derivative order \(j\) and integer \(N\ge0\),
\[
             \|L_k\|_{C^j(\operatorname{supp}\psi)}\le C_{N,j} k^{-N}
                        \qquad(k\ge1).
 \tag{3}
\]
Indeed, after using the coordinate form of \(b_k\,dS\), the potential has phase \(|R_\theta p(z)-y|-z\). On the separated product, differentiating up to \(j\) times in \(y\) gives smooth amplitudes of size \(O(k^j)\), with all needed derivatives in \(z\) of the same order after removing the exponential. Integration by parts \(N+j\) times in \(z\) using (1) gives (3). The test has no endpoint terms. The constants use only the common separation, phase margin, test, and finitely many derivatives of the outer chart.

Set \(V_k=G_k-(1-\psi)L_k\) in the exterior of \(D\). The cutoff vanishes on \(\operatorname{supp}b_k\), so multiplication leaves the entire surface source unchanged. Therefore
\[
 P_k V_k=[P_k,\psi]L_k=-2\nabla\psi\cdot\nabla L_k-(\Delta\psi)L_k,
 \qquad V_k|_{\partial D}=0.
 \tag{4}
\]
The difference is outgoing, and its right side is compactly supported with \(L^2\) norm \(O(k^{-N})\) for any fixed \(N\). In particular the volume source has no distributional wall term. The support of (4) need not lie in the far annulus of the multiplier.

## The uniform estimate with general compact forcing

Enclose \(D,\operatorname{supp}\psi,\Gamma\) in \(B_{R_0}\) for one \(R_0\). Use one cutoff with multiplier radii \(R_0,2R_0\) and observation radius \(S> \max(2R_0,\sqrt{13}R_0)\). The multiplier boundary value is \(z e_z\) on every candidate, with the required positive normal sign. The large-frequency threshold of Lemma 3.5 in the cited proof depends on \(q=(4-\sup r\chi_{\rm mult}'(r))/8\), the fixed radii, the intermediate radius \(R_*\) and the derivatives of this one multiplier cutoff. All are independent of the candidate inner boundary. For arbitrary forcing supported in \(B_{R_0}\), use the **general** bound (3.21), or (3.29), which gives
\[
 \|V_k\|_{H^1_k(B_S\setminus\overline D)}
    \le C k(1+k)\|[P_k,\psi]L_k\|_{L^2}.
\]
Here the norm contains \(\|\nabla V_k\|_2\) and \(k\|V_k\|_2\). The stronger estimate (3.30) has an exterior support requirement and is unnecessary. This explicit high-frequency estimate contains no geometric chart constant for the inner wall. [Chandler-Wilde, Spence, Gibbs and Smyshlyaev, Lemma 3.5 and (3.29)](https://www.personal.rdg.ac.uk/~sms03snc/sima_trapping2020.pdf)

Zero extension of \(V_k\) across the inner wall belongs to \(H^1(B_S)\), by its homogeneous Dirichlet trace, with the same volume norm. The ordinary fixed smooth hypersurface trace inequality on \(\Gamma\) then gives
\[
             \|G_k-(1-\psi)L_k\|_{L^2(\Gamma)}=O(k^{-N})
                         \quad\text{for every fixed }N .
 \tag{5}
\]
No positive lower bound on \(\operatorname{dist}(D,\Gamma)\) is used in this trace estimate. The outer trace constant is uniform on a small smooth graph neighborhood. A finite-order version is enough for the usual high-frequency application. Four integrations in (3) for \(j=1\) give forcing \(O(k^{-3})\) and hence \(O(k^{-1})\) in (5), with uniform chart derivatives through order five.

Combining (2) and (5) shows that a certified transverse incident test \(|J(k)|\ge1/2\) and a free estimate \(\|L_k\|_{L^2(\Gamma)}\le C_0 k^{-1/2}\) give a lower bound \(c\sqrt k\) on the physical outer Neumann trace distance for all sufficiently large \(k\). The norms here are unnormalized physical surface norms. Both the phase condition and the bound on \(J\) must hold for the selected chart. The correction estimate works at any shell multiplicity.
