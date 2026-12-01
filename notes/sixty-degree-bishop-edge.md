# The first sixty-degree resonance on a spatial edge

Let two bounded smooth sound-soft obstacles with connected exteriors have a common smooth boundary arc, parametrized by arclength \(s\mapsto\gamma(s)\). Suppose their common exterior contains the local open wedge at the arc in its unbounded component. Use a Bishop normal frame \(N_1,N_2\) along the arc, so \(\gamma''=\kappa_1 N_1+\kappa_2 N_2\) and \(N_i'=-\kappa_i\gamma'\). In the normal-plane coordinates \(x+iy=re^{i\theta}\) assume that the two wall arcs bounding the exposed wedge have expansions
\[
 \theta_-(s,r)=\beta_-(s)r^3+O(r^4),\qquad
 \theta_+(s,r)=\alpha+\beta_+(s)r^3+O(r^4),\qquad \alpha=\pi/3.
\]
The angular expansions are smooth in \((s,r)\) down to \(r=0\). In particular, the two wedge rays are parallel in the normal connection and the first two angular wall coefficients vanish. Put
\[
 B=\beta_-+\beta_+,\qquad \eta=(\sin\alpha,-1-\cos\alpha),\qquad K=\eta\cdot\kappa.
\]
Here \(\eta\) is perpendicular to the wedge bisector. The first resonance is at transverse degree \(n+3\), applied to a leading transverse normal harmonic \(A(s)r^n\sin(n\theta)\), where \(n=3,6,9,\ldots\). At any match the necessary amplitude equation is
\[
 \boxed{\quad 16(n+1)(n+2)BA
 =2(KA')'+\tfrac12(K''+|\kappa|^2K)A .\quad}                 \tag{1}
\]
It holds on intervals at a first nonzero transverse order and as a formal longitudinal-series identity at an individual exposed edge point. The earlier [meridian calculation](sixty-degree-meridian-resonance.md) treats reflected walls with the lower resonance suppressed. Here neither global reflection nor rotational symmetry is required. The conditions on the transverse wall jets and the parallel frame are local.

## Physical jets and the curvature term

Suppose the full complex far fields agree for one prescribed traveling plane wave at \(k>0\). Their totals agree on the exposed wedge by Rellich and unique continuation. A real quadrature of the common total has a smooth one-sided Taylor jet at the edge from the first physical exterior and satisfies the two Dirichlet jet conditions. Indeed, its restriction to either face from the wedge is zero by equality of the physical limits. For formal work at one point use the entire Taylor jet there, written as homogeneous transverse polynomials with coefficients in the formal real series in \(s-s_0\). This jet is nonflat for a nontrivial real quadrature. The harmonic lift \(e^{kt}v\) of a physical quadrature \(v\) vanishing on the first smooth wall has finite boundary order by the homogeneous Dirichlet boundary expansion. The lift can only be flat if \(v\) is flat, and nontriviality of \(v\) follows from the traveling phase at infinity and unique continuation in the connected exterior. [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

The coordinate map is \(\gamma(s)+xN_1(s)+yN_2(s)\). Set \(a=1-\kappa_1 x-\kappa_2 y\), which is positive in a sufficiently narrow tube. Its metric is \(a^2ds^2+dx^2+dy^2\). The Laplacian is
\[
 \Delta_\perp + a^{-1}\nabla_\perp a\cdot\nabla_\perp
 +a^{-2}\partial_s^2-a_s a^{-3}\partial_s.
\]
Conjugating the Helmholtz equation by multiplication by \(\sqrt a\), put \(w=\sqrt a\,v\). It obeys
\[
 \Delta_\perp w+a^{-2}w_{ss}-2a_s a^{-3}w_s+
 \left(k^2+\frac{|\kappa|^2}{4a^2}-\frac{a_{ss}}{2a^3}
                   +\frac{5a_s^2}{4a^4}\right)w=0.                  \tag{2}
\]
For example, the transverse conjugation cancels the first derivatives and adds \(|\nabla_\perp a|^2/(4a^2)\) since \(\Delta_\perp a=0\). The tangential derivative of \(a^{-1/2}w\) and the coefficient \(-a_s a^{-3}\) give the two displayed tangential potential terms. This positive scalar gauge preserves the zero data.

Take the least transverse degree \(n\) whose coefficient is nonzero, either formally or as a function on an interval. Equation (2) makes its transverse polynomial harmonic. Its vanishing on both tangent rays gives \(n\in3\mathbb N_{>0}\) and the stated angular line. The entire degree \(n+1\) vanishes since it is harmonic and \(\sin((n+1)\alpha)\ne0\). The degree \(n+2\) forcing only uses the constant transverse coefficients in (2), and is a multiple of \(r^n\sin(n\theta)\); its radial primitive already vanishes on both rays. These two steps use the absence of lower angular wall offsets. At degree \(n+3\) the Laplacian forcing is the negative of
\[
 r^{n+1}(L_x\cos\theta+L_y\sin\theta)\sin(n\theta),\qquad
 L=2\kappa A''+2\kappa' A'+\tfrac12(\kappa''+|\kappa|^2\kappa)A .
\]
Only the linear transverse coefficients in (2) acting on the leading term contribute, since the degree \(n+1\) term is zero. In particular the wavenumber term does not enter this resonance.

Let \(j=n/3\), \(D_+=4(n+2)\), and \(D_-=8(n+1)\). A particular angular solution at degree \(n+3\) is
\[
 P(\theta)=-\frac{L_x}{2}\left(\frac{\sin((n+1)\theta)}{D_+}
                               +\frac{\sin((n-1)\theta)}{D_-}\right)
 -\frac{L_y}{2}\left(\frac{\cos((n-1)\theta)}{D_-}
                       -\frac{\cos((n+1)\theta)}{D_+}\right).
\]
The boundary functional \(P(0)+(-1)^jP(\alpha)\) kills both free degree-\(n+3\) harmonics because \((n+3)\alpha=(j+1)\pi\). On the particular solution it equals
\[
 -\tfrac12(D_+^{-1}-D_-^{-1})(L_x\sin\alpha-L_y(1+\cos\alpha)).
\]
Changing the leading term by the two wall offsets contributes \(nA(\beta_-+\beta_+)\) to this functional. Since \(D_+^{-1}-D_-^{-1}=n/[8(n+1)(n+2)]\), their sum must vanish, which gives (1).

## Geometric exclusions

At an exposed point suppose \(B(s_0)\ne0\) and \(K(s_0)=K'(s_0)=K''(s_0)=0\). In the full formal jet, let the nonzero \(A\) start at longitudinal order \(p\ge0\). Each term on the right of (1) has order at least \(p+1\), while the left has order exactly \(p\). This contradiction separates the two full complex far fields for every positive \(k\) and every single traveling incidence. It permits nonplanar edges and a transverse order that increases at the marked point. In particular, for a planar arc whose wedge bisector lies in the plane of the arc, the curvature and the bisector are parallel in the normal plane, so \(K=0\) along the arc. A nonzero \(B\) at any exposed point suffices even on a noncircular planar arc.

If instead \(K(s_0+t)=K_2t^2+O(t^3)\), with \(K_2\ne0\), the coefficient at longitudinal order \(p\) gives
\[
 16(n+1)(n+2)B(s_0)=K_2\big(2p(p+1)+1\big),
 \qquad n\in3\mathbb N_{>0},\quad p\in\mathbb N.
\]
Thus \(B(s_0)/K_2\le0\), or \(B(s_0)/K_2\notin\mathbb Q\), suffices for all-frequency, all-incidence separation. This is a necessary finite-jet condition, with no assertion of a physical match when the equality holds.

The wall jets are realizable as smooth germs. In normal coordinates \((p,q)\) aligned with each ray and its increasing-angle normal, take its wall to be \(q=\beta_\pm(s)p^4\). For \(p>0\) its angular displacement is \(\beta_\pm(s)r^3+O(r^4)\). Take the lower and upper solids locally on \(q_-<\beta_-(s)p_-^4\) and \(q_+>\beta_+(s)p_+^4\), respectively, so their common exterior contains the bisector direction. In particular one can take a straight line and a constant nonzero coefficient on just one wall. For bounded examples start with two smooth rounded bodies in the two solid-side half-spaces, each with a flat wall patch across the same line segment. Realize the small quartic graph by a smooth normal deformation supported in a narrow neighborhood of the marked patch on that wall, leaving the edge fixed. A ray along the wedge bisector has positive distance from both supporting planes proportional to arclength, whereas the deformation is quartic near the edge and uniformly small on its compact support. Hence it continues into the exterior free of both bodies. A compactly supported smooth coordinate deformation of the entire configuration takes a sufficiently short central part of the straight segment to a small noncircular planar arc, using its Bishop tubular coordinates near the arc and preserving the unbounded exterior. One may obtain that deformation by multiplying the difference from the identity map by a smooth cutoff and taking the arc sufficiently close to the straight segment that the resulting difference has Lipschitz constant below one. This preserves the stipulated wall jets in the new frame. A concrete nonplanar choice is \(\kappa(s)=\varepsilon e_{\rm bis}+\varepsilon s^2\eta/|\eta|\) with \(\varepsilon>0\) in the Bishop frame, where \(e_{\rm bis}\) is the unit bisector. Integrate the smooth skew-symmetric orthonormal frame equations and then the unit tangent to obtain an embedded short arc. Its curvature direction is not constant in the parallel frame, so the arc is nonplanar. Here \(K_2=\varepsilon|\eta|>0\), and \(\beta_-=0,\ \beta_+=-\varepsilon\) give the nonpositive-ratio obstruction. With small \(\varepsilon\), the same compactly supported coordinate construction realizes this arc starting from the straight model. The exclusions themselves are local and allow any continuation of both walls away from the marked arc for which the wedge remains exposed.

The native cold review verifies (1), both pointwise formal-jet exclusions, and the planar specialization. [Signed Bishop-frame fact](../experiments/danus/signed-runs/sixty-degree-bishop-edge/c97478d658ab8e44.md) · [Verification receipt](../experiments/danus/signed-runs/sixty-degree-bishop-edge/receipt.json)

## Rotating sections, including arbitrary twists on a straight edge

The fixed angle hypothesis can also be imposed in a moving adapted normal frame with twist \(\tau=\langle N_1',N_2\rangle\). The two wall rays still make constant angles \(0\) and \(\alpha=\pi/3\) in that frame and retain the same cubic offsets \(\beta_\pm\). Let \(J(x,y)=(-y,x)\), \(D=\partial_s-\tau\partial_\theta\), and \(H=\kappa'+\tau J\kappa\). The coordinate metric is
\[
 a^2ds^2+(dx-\tau y\,ds)^2+(dy+\tau x\,ds)^2.
\]
Its volume factor is \(a\). The horizontal derivative \(D\) has zero divergence for the coordinate Lebesgue measure \(ds\,dx\,dy\). The Laplacian in divergence form is therefore
\[
  a^{-1}\operatorname{div}_\perp(a\nabla_\perp)+a^{-1}D(a^{-1}D).
\]
Consequently the gauged equation (2) holds with each tangential derivative \(\partial_s\) replaced by \(D\), including \(a_s=Da\) and \(a_{ss}=D^2a\). The operator \(D\) preserves degree in the transverse Taylor variables. The steps through degree \(n+1\) are unchanged. At degree \(n+2\) a constant-coefficient cosine term can occur, but both boundary values at that degree can be canceled by the two homogeneous harmonics, since \(\sin((n+2)\alpha)\ne0\). The degree \(n+2\) term does not enter the next calculation.

At degree \(n+3\), the negative of the Laplacian forcing is
\[
 r^{n+1}\big[(L_s\cdot(\cos\theta,\sin\theta))\sin(n\theta)
       +(L_c\cdot(\cos\theta,\sin\theta))\cos(n\theta)\big],
\]
where
\[
\begin{aligned}
 L_s&=2\kappa(A''-n^2\tau^2 A)+2H A'
           +\tfrac12(H'+\tau JH+|\kappa|^2\kappa)A,\\
 L_c&=-2n\kappa(2\tau A'+\tau'A)-2n\tau H A .
\end{aligned}
\]
Indeed \(D^2(A\sin n\theta)=(A''-n^2\tau^2A)\sin n\theta-n(2\tau A'+\tau'A)\cos n\theta\). The linear transverse part of \(a^{-2}\) is \(2\kappa\cdot(x,y)\), that of \(-2a^{-3}Da\) is \(2H\cdot(x,y)\), and the potential contributes \((H'+\tau JH+|\kappa|^2\kappa)\cdot(x,y)/2\) at that degree. The sine part gives the same boundary functional as above. For the cosine part use the product-to-sum identities for \(\cos(n\theta)\cos\theta\) and \(\cos(n\theta)\sin\theta\); after the radial Laplace inverses and the boundary functional, its contribution is
\[
  -\tfrac12(D_+^{-1}+D_-^{-1}) L_c\cdot\zeta,
  \qquad \zeta=(1+\cos\alpha,\sin\alpha).
\]
Because \(D_+^{-1}+D_-^{-1}=(3n+4)/[8(n+1)(n+2)]\), the full resonance in the rotating frame is
\[
 16(n+1)(n+2)BA=\eta\cdot L_s+\frac{3n+4}{n}\zeta\cdot L_c .
\]
This reduces to (1) in the Bishop frame.

For a straight edge, \(\kappa=H=0\), so **any smooth twist \(\tau\) is allowed**: nonzero \(B(s_0)\) anywhere on the exposed arc rules out a match. More directly, the straight twisted equation is \(\Delta_\perp w+D^2w+k^2w=0\), whose forcing at degree \(n+3\) is zero since the degree \(n+1\) term vanished. The same exclusion holds at an individual bent point if \(\kappa,\kappa',\kappa''\) all vanish there. In the formal identity, for \(A\) starting at longitudinal order \(p\), the \(L_s\) terms start at order at least \(p+1\) and the \(L_c\) terms at order at least \(p+2\). Smooth examples of twisted straight arcs follow by realizing the same quartic wall graphs in the rotating frame. For a prescribed twist on a compact subsegment, integrate it to a rotation angle \(\phi(s)\) and extend that angle with compact longitudinal support. The coordinate map at each fixed \(s\) rotates the normal plane by \(\chi(r^2)\phi(s)\), with a radial cutoff \(\chi\) equal to one near the axis and zero at large radius. It is smooth and invertible since it preserves \(r\) and its inverse uses the opposite angle. Applying it to the untwisted bounded model preserves unbounded common-exterior access while realizing the prescribed rotating wall jets.

The second native cold review verifies the full rotating-frame formula, the arbitrary-twist straight-edge exclusion, and the exclusion at a bent point where curvature vanishes through second order. The smooth wall realizations above were checked separately by their coordinate constructions. [Signed rotating-frame fact](../experiments/danus/signed-runs/sixty-degree-rotating-edge/81f5cdc9715cd261.md) · [Verification receipt](../experiments/danus/signed-runs/sixty-degree-rotating-edge/receipt.json)
