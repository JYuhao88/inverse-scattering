# Near-cylindrical walls at exact double resonance

There are strictly nested, smooth sound-soft tori with common rotational axis and equatorial mirror for which a fixed axisymmetric Dirichlet shell eigenvalue has multiplicity exactly two in each mirror parity, and a single clear axial line meets the outer wall transversely arbitrarily many times in a fixed short window. The tori may be taken real analytic. The inner meridian remains circular in a fixed compact radius interval, so the physical normal-density mass for unit axial incidence is uniformly bounded. A strip zero count on the clear line consequently excludes an exact far-field match for all sufficiently large crossing counts. No lower bound on the crossing amplitudes is needed.

## Reserving an outer patch while tuning the spectrum

Start with the planar annular crossing at \(t_*\in(1/2,3/4)\) of the angular degrees \(1\) and \(12\), with radial indices two and one, respectively. Its eigenvalue \(\lambda_*>0\) is isolated and exactly double in each \(z\)-reflection parity. Write \(x=\rho-R\) for the meridian coordinate of a torus of fixed large major radius \(R\). The axisymmetric Dirichlet problem on its shell, after multiplication by \(\sqrt{R+x}\), is the planar Dirichlet problem with the additional potential \(-1/[4(R+x)^2]\). At \(R^{-1}=0\) the potential is zero. [Isolation and transversality of the planar crossing](exact-double-ring-tuning.md#the-transverse-planar-crossing) · [Exact axisymmetric gauge](exact-double-ring-tuning.md#the-physical-gauge-and-exact-spectral-blocks)

Use all six scalar entries of the two parity matrices minus \(\lambda_* I\) as constraints. On the planar seed the outer-wall derivative depends on exactly the five moments of the normal velocity against
\[
                       1,\ \cos 2\theta,\ \cos24\theta,\ \cos11\theta,\ \cos13\theta .
\]
Each outer moment direction is independent in the five-dimensional image: the two diagonal differences and the two off-diagonal entries are controlled by the four nonconstant moments, and the constant controls a nonzero common diagonal. These functions remain independent on any nonempty open arc by the identity theorem. By duality the five moment map is onto on smooth velocities supported in that arc and its reflection. Symmetrizing bumps preserves all five moments. Thus five fixed smooth even outer controls can be chosen supported off a reserved patch about the outermost equatorial point \((1,0)\).

Use the inner circular radius as the sixth control. Its derivative is independent of the five outer columns. In fact a constant velocity on both circular walls has diagonal vectors proportional to squared normal derivatives of the two radial modes on the respective walls. The outer and inner vectors are independent by transversality and radial dilation. More precisely, for normalized radial modes and each branch \(j\) one has \(\lambda_j'(t_*)=t_* U_j'(t_*)^2\) and \(U_j'(1)^2-t_*^2U_j'(t_*)^2=2\lambda_*\). The two \(\lambda_j'(t_*)\) differ. The determinant of the two rows of squared derivatives is therefore nonzero. Localizing the five outer controls away from the marked patch preserves their image. [The full fixed-energy shape derivative](resonant-trace-constraint-rank.md#a-complete-two-wall-rank-test-for-circular-planar-seeds)

## A small-slope change can make a true cylindrical patch

Near the reserved point the outer circle is the graph \(x=b(z)=\sqrt{1-z^2}\). Take a smooth even cutoff \(\chi\) supported in \((-1,1)\) and equal to one on \([-1/2,1/2]\), and change this graph to
\[
                     b(z)+\chi(z/\varepsilon)(1-b(z)).
\]
The change is \(O(\varepsilon^2)\) in \(C^0\) and \(O(\varepsilon)\) in \(C^1\). The new arc is exactly \(x=1\) on \(|z|\le\varepsilon/2\). In particular this argument uses a perturbation small in first derivatives. The change of curvature at the center is of order one.

To set the exact eigenvalue after this change, transport the problem to the reference annulus with smooth diffeomorphisms that are small in \(C^1\). Such diffeomorphisms are obtained by extending the local horizontal graph displacement in a fixed outer collar. The outer controls have disjoint support from the reserved collar and the inner radius uses a separate collar. Work with the pulled-back energy form and mass form on \(V=H^1_0\), leaving the volume Jacobian in the mass form. The forms converge in \(\mathcal L(V,V^*)\) with the \(C^1\) diffeomorphisms. The coefficients need only the Jacobian, its inverse, and the bounded pulled-back potential. Along the six scalar controls the forms and their first control derivatives converge in the same norm. Each unperturbed resolvent point on the cluster contour gives an isomorphism \(V\to V^*\) of the form pencil. For small changes, a uniform Neumann series for its inverse gives convergence of the contour projections and of the first derivatives in the controls. Project a reference frame to each perturbed cluster and use the positive inverse square root of its mass Gram matrix. This gives continuous energy matrices with continuous first control derivatives, even when the \(C^2\) errors in the geometric perturbation are not small.

The six invertible columns at the planar seed thus give exact solutions of the six constraints for every sufficiently small flattening and \(R^{-1}\). For instance the parameter version of the implicit function theorem here follows by applying the contraction mapping theorem to the control variable, with the inverse of the seed Jacobian as the linear step. Continuity in the small base perturbation and uniform closeness of control derivatives suffice. The rank-two Riesz projections ensure that both multiplicities are exactly two. Fix one such \(\varepsilon>0\) and a sufficiently large but fixed \(R\). The corrections still leave the reserved graph exact where \(x=1\), and keep the inner circular radius \(t\) in a fixed small compact subinterval of \((1/2,3/4)\). [Reference contour and cluster construction](exact-double-ring-tuning.md#five-equations-with-independent-controls)

## Many crossings in the same strip and at the same frequency

On a fixed smaller part of the reserved patch add \(\eta_N\chi_1(z)\cos(Nz)\) to the outer graph, with \(\chi_1\) a smooth even cutoff equal to one on a fixed interval \([-b,b]\subset(-\varepsilon/2,\varepsilon/2)\). Choose \(\eta_N>0\) with \(\eta_NN\to0\), for instance \(\eta_N=e^{-N}\), which also gives convergence in every fixed derivative norm on the patch. The same local control construction retains \(\lambda_*\) exactly in both parities. The controls leave the oscillating graph untouched. On \([-b,b]\) the line of cylindrical radius \(R+1\) meets the outer graph at every zero of \(\cos(Nz)\), with nonzero derivative in \(z\). Their number tends to infinity. The entire line lies at transverse distance at least \(1/4\) from the inner torus, since the inner meridian radius is at most \(3/4\).

Each smooth profile can also be approximated in \(C^m\) for any finite \(m\) by a symmetric analytic radial graph about the meridian center, for instance by trigonometric polynomials in its polar angle. The profiles remain positive meridian radial graphs because the changes above are \(C^1\)-small. Approximate the five smooth controls by symmetric trigonometric polynomials. The invertible constraint derivative persists. The finite-dimensional implicit function theorem then restores the exact eigenvalue for the analytic graphs using the analytic controls and the same inner-radius control. For each \(N\) the approximation and final correction can be made arbitrarily small. In particular require outer graph \(C^0\) error less than \(\eta_N/4\) and \(z\)-derivative error less than \(\eta_NN/4\) on the chosen interval. On the two neighboring endpoints a phase distance \(\pi/4\) from each selected cosine zero the signs still differ, and the derivative has a fixed nonzero sign between them. This preserves one transverse crossing in each such interval. Strict nesting and the uniform clear line are open under these changes.

Fix \(k=\sqrt{\lambda_*}\) and axial unit incidence. By smooth direct-problem continuity for the circular inner torus with fixed \(R\) and \(t\) in the chosen compact interval, there is one finite \(M_*\) with \(\|\partial_\nu u_i\|_{L^1}/(4\pi)\le M_*\) for all these inner solids. The outgoing combined-field inverse on the fixed inner boundary after pullback is continuous and invertible at every radius. Elliptic boundary regularity or the direct Neumann trace formula gives continuous dependence of the physical \(L^1\) norm. Only the inner wall enters this bound. No inverse bound uniform over the oscillating outer profiles is required. [Smooth-shape dependence of the direct problem](https://arxiv.org/abs/2110.05393)

For completeness, on the clear line \(x=(R+1,0,z)\) the demodulated total field \(F(z)=e^{-ikz}u_i(x)\) is holomorphic on every strip \(|\operatorname{Im} z|<h<1/4\). For every real source on the inner wall its squared distance satisfies \(\operatorname{Re}Q\ge(1/4)^2-h^2\). The principal root also has \(|\operatorname{Im}\sqrt Q|\le|\operatorname{Im}z|\), since the transverse squared distance is nonnegative and real. Thus \(\sup |F|\le1+M_*e^{2kh}/\sqrt{(1/4)^2-h^2}\). On the real line choose a fixed \(z_0\) sufficiently far above the common source interval that \(|F(z_0)|\ge1/2\) by real scattered decay. Map the strip to the disk by \(\tanh(\pi(z-z_0)/(4h))\). The fixed real window maps inside a fixed radius \(r<1\). Jensen's formula then bounds the number of zeros in the real window by \(\log(2\sup|F|)/(-\log r)\). This does not depend on \(N\). At a match, every crossing would be an outer-wall zero of the same physical total field by Rellich and strict nesting. The family eventually exceeds the bound.

## A geometry-only mass bound for strictly star-shaped inner walls

A separate way to control the same line estimate applies when the actual inner wall is strictly star shaped about \(c\). Write \(X=x-c\), \(w=X\cdot\nu>0\), \(I=e^{ikd\cdot x}\), and \(q=\partial_\nu u_i\). Define
\[
 W=\int_{\Gamma_i}\frac{1}{w}\,dS,\qquad
 B^2=\int_{\Gamma_i}\frac{1+k^2(|X|-d\cdot X)^2}{w}\,dS,\qquad
 E=2k^2\int_{D_i}\left(1-\frac{d\cdot X}{|X|}\right)dx .
\]
Then the physical mass obeys the direct geometry-only bound
\[
 \frac{\|q\|_1}{4\pi}\le
 \frac{\sqrt W}{4\pi}\left(B+\sqrt{B^2-E}\right)
 \le\frac{\sqrt W B}{2\pi}.
\]
In fact the positive free single layer of \(q\) is \(I\) inside and minus the scattered field outside, with normal derivative jump \(q\). The Morawetz–Ludwig identity applied on both sides, with cancellation of the common tangential terms, gives
\[
 2\Re\int_{\Gamma_i}
       \bigl(X\cdot\nabla I+(1-ik|X|)I\bigr)\overline q\,dS
       -\int_{\Gamma_i} w|q|^2\,dS
   =\int_{\mathbb R^3}
       \bigl(|\nabla S^+q|^2-|\partial_r S^+q|^2+
                           |\partial_r S^+q-ik S^+q|^2\bigr)dx .
\]
Here \(r=|X|\). The right side dominates its interior value \(E\). Weighted Cauchy–Schwarz and completing the square yield the displayed bound. If \(D_i\) is centrally symmetric about \(c\), then \(E=2k^2|D_i|\) and the odd cross term in \(B^2\) integrates to zero. For \(h_0=\inf w>0\), \(R_0=\max |X|\), \(S_0=|\Gamma_i|\), this gives also the simpler \(M\le S_0\sqrt{1+2k^2R_0^2}/(2\pi h_0)\). The star-shaped bound is separate from the compactness estimate for the torus family. [Spence–Chandler-Wilde–Graham–Smyshlyaev, Theorem 4.4 and equation (4.12)](https://people.bath.ac.uk/eas25/papers/scom.pdf#page=15)
