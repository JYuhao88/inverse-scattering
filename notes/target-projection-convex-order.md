# An arcsine comparison for the normalized Helmholtz field

Let \(D_i\Subset D_o\) be smooth bounded sound-soft obstacles with connected exteriors, and set \(\Omega=D_o\setminus\overline D_i\). Fix a positive wavenumber and let \(U=(u_1,\ldots,u_m)\) consist of real solutions of the same Helmholtz equation on \(\Omega\), with zero trace on \(\partial D_i\). For the physical test take the real and imaginary parts of the actual inner traveling total field, or the four real standing quadratures when both opposite incidences match. A common mirror and axial incidence give the latter four fields from the one measured row. At a far-field match every selected field has zero outer trace as well. [Rellich and the physical shell reduction](shell-matching.md) · [Physical quadrature independence](time-reversal.md)

Put \(A=|U|\), \(N=U/A\) off the common zero set, and fix a unit coefficient direction \(a\in\mathbb R^m\). Write \(t=a\cdot N\) and define two positive measures on \([-1,1]\):
\[
 \nu=t_*(A^2|\nabla N|^2\,dx|_\Omega),\qquad
 \mu=t_*(A^2|\nabla t|^2\,dx|_\Omega).
\]
Assign the densities value zero at \(U=0\). These measures are finite by the chain-rule estimate \(A|\nabla N|\le|\nabla U|\). The pointwise tangency \(N\cdot\partial_j N=0\) and Cauchy–Schwarz imply
\[
                  0\le\mu\le(1-t^2)\nu .                       \tag{1}
\]
At a match, if the angular energy \(\nu([-1,1])\) is nonzero, **the probability \(\nu/\nu([-1,1])\) is dominated in convex order by the arcsine law** \(dt/(\pi\sqrt{1-t^2})\). This comparison is independent of the dimension and of the shell multiplicities. It is strict on every interior hinge function if the gradients of \(N\) have rank at least two on some open set. In particular the strict version holds for four independent physical quadratures. The arcsine distribution is the exact two-quadrature limit at a match, since then \(\partial_j N\) and \(a-tN\) lie in the same one-dimensional tangent line.

## The boundary term that decides the comparison

For a smooth real function \(\psi\), the weak Green test vector is \(A\psi(t)(a-tN)\). It is a Lipschitz degree-one homogeneous function of \(U\), so its inner trace vanishes, and its derivative satisfies the ordinary chain rule off the common zero set. For a direct regularization multiply the test by a smooth amplitude cutoff vanishing for \(A\le\epsilon\). Derivatives of the cutoff are multiplied by \(O(A)\) and stay bounded by a constant times \(|\nabla U|\). Dominated convergence in the weak Green identity and the traces gives the same test in the limit. Write \(G=\partial_{\nu_o}U\). Since \(U\cdot(a-tN)=0\), the potential terms cancel. In the gradient product the cross terms involving \(\nabla A\) cancel using \(N\cdot\partial_j N=0\); the remaining identity is
\[
 \int\psi'\,d\mu-\int t\psi\,d\nu
       =\int_{\Gamma_o} A\psi(t)(a-tN)\cdot G\,dS.              \tag{2}
\]
An expansion in one spatial direction verifies this directly. Set \(N_j=\partial_jN\), \(A_j=\partial_jA\) and \(t_j=a\cdot N_j\). Then \(\partial_j U=A_jN+AN_j\), \(N_j\cdot(a-tN)=t_j\), and \(N\cdot\partial_j(a-tN)=-t_j\). Thus the terms with \(A_j\) cancel and the product becomes \(A^2[\psi'(t)t_j^2-t\psi(t)|N_j|^2]\). Identity (2) applies to \(C^1\) probes by approximation in \(C^1([-1,1])\).

For \(b\in(-1,1)\) let \(h_b(t)=(t-b)_+\) and
\[
 m_b=\frac{\sqrt{1-b^2}-b\arccos b}{\pi},
\]
its average under the arcsine law. The solution of
\((1-t^2)\psi_b'(t)-t\psi_b(t)=h_b(t)-m_b\) used here is
\[
 \psi_b(t)=
 \begin{cases}
 -m_b\,(\arcsin t+\pi/2)/\sqrt{1-t^2},& t\le b,\\
 -1+(b+m_b)\,\arccos t/\sqrt{1-t^2},& t\ge b.
 \end{cases}                                                   \tag{3}
\]
Indeed multiplying by the integrating factor \(\sqrt{1-t^2}\) and integrating from the left or right endpoint gives these two formulas. They agree at \(b\) since \(m_b\) is precisely the arcsine average. The differential equation and continuity of \(h_b\) make the first derivatives agree there as well. The endpoint quotients extend \(C^1\), by writing their numerators as angles \(u\downarrow0\) and using the even analytic function \(u/\sin u\). The function \(u/\sin u\) increases strictly on \(0<u<\pi\), since \(\sin u-u\cos u=\int_0^u s\sin s\,ds>0\). Also \(m_b>0\) and \(b+m_b=\mathbb E[\max(b,Y)]>0\) for arcsine \(Y\). Thus \(\psi_b'<0\) throughout \((-1,1)\).

By (1)–(3),
\[
 \boxed{\displaystyle
   \int h_b\,d\nu-m_b\nu([-1,1])
    \ \le\ C_b\,\|U\|_{L^2(\Gamma_o)}\|G\|_{L^2(\Gamma_o)},\qquad
 C_b=\sup_{-1\le t\le1} \sqrt{1-t^2}\,|\psi_b(t)|.
 }                                                               \tag{4}
\]
Indeed the difference on the left equals the boundary term in (2) plus
\(\int\psi_b'\,d[(1-t^2)\nu-\mu]\), whose second term is nonpositive. This is an explicit sufficient fixed-pair mismatch test using the true inner solution even once both parity multiplicities have been verified to be two. A normalized projected phase-energy distribution more spread than arcsine in any hinge violates the necessary condition. The constant can be evaluated explicitly. Since \(h_b\) is nondecreasing, the cumulative integral of \((h_b-m_b)/\sqrt{1-t^2}\) from \(-1\) stays nonpositive and reaches its minimum at \(\beta=b+m_b\in(0,1)\). Formula (3) then gives \(C_b=\sqrt{1-\beta^2}-\beta\arccos\beta\le1\). The mean is zero at a match by taking \(\psi=1\) in (2). The hinges and the mean characterize convex order on this compact interval, by the piecewise-linear approximation of convex functions.

For strictness, if \(\nabla N\) has rank at least two in an open set where \(A>0\), choose a point there with \(N\ne\pm a\). Otherwise \(N\) would be constant on a smaller open neighborhood. At this point at least one \(\partial_j N\) fails to be parallel to \(a-tN\), so (1) has a strict pointwise gap that persists on an open neighborhood. The strict inequality in (4) at a match follows for every \(b\in(-1,1)\). For at least three globally independent real fields, rank two must occur somewhere on every open shell component: if the maximal rank were zero, \(N\) would locally be constant. If its maximal rank were one, the constant-rank theorem would write \(N=\gamma(\phi)\) locally near a point of rank one with \(\gamma\) unit speed and \(d\phi\ne0\). Substitution of \(U=AN\) in the Helmholtz equation yields
\[
                \operatorname{div}(A^2\nabla N)
                         +A^2|\nabla N|^2N=0 .
\]
Its projection perpendicular to \(\gamma'\) then gives \(\gamma''+\gamma=0\). The image locally lies in a great circle in either case. This gives a nontrivial constant linear relation among the fields on an open set, contrary to global independence by unique continuation.

## Even moments and a concentration consequence

Let \(M_j=\int t^{2j}\,d\nu\). Apply (2) with \(\psi=t^{2j-1}\) for \(j\ge1\). At a match, (1) gives
\[
  M_j=(2j-1)\int t^{2j-2}\,d\mu
      \ \le\ (2j-1)(M_{j-1}-M_j),\qquad
  M_j\le 4^{-j}{2j\choose j} M_0 .
\]
For \(j=1\) this bounds the largest eigenvalue of the normalized phase-energy covariance \(\int NN^{\mathsf T} A^2|\nabla N|^2/M_0\) by \(1/2\). If there are three independent fields, it is strictly below \(1/2\), uniformly over the unit projections by compactness. The choice \(b=0\) applied to both \(a\) and \(-a\) also gives \(\int |t|\,d\nu\le(2/\pi)\nu([-1,1])\) at a match. For general \(j\), a violation can also be turned into a quantitative outer-trace bound by retaining the boundary term of (2). All these tests are valid for any fixed real change of basis of the physical fields. [Lean comparison inequality and central-binomial moment hierarchy](../InverseScattering/TargetProjectionMoments.lean)

The inequality is genuinely global. The weighted harmonic map equation already rules out a locally convex immersed target sheet for any physical Helmholtz vector, regardless of the outer trace. That local observation gives no match certificate. The hinge integral instead uses cancellation of the actual outer boundary term. The result leaves open whether an arcsine comparison must be violated for every candidate with simultaneous doubled parity modes.

## Check on a real doubly resonant shell

Take a tuned strictly convex shell with spherical inner wall and the reserved rational equatorial cap on the outer wall from the [exact double-resonance construction](convex-shell-resonance-tuning.md#a-reserved-rational-cap-and-all-frequency-separation). At \(k_*=\pi\sqrt{23}\), take real bases \(E_1,E_2\) and \(O_1,O_2\) of its axisymmetric even and odd eigenspaces. These four independent smooth Helmholtz fields have zero trace on both walls, so \(U=(E_1,E_2,O_1,O_2)\) satisfies (2) with zero right-hand side, every strict arcsine hinge bound, and the even-moment inequalities. Set \(E=E_1+iE_2,\ O=O_1+iO_2,\ u=E+iO\). For \(u\) and for either standing pair \(E,O\) separately, the two real quadratures are independent, so the current cannot vanish identically: on an open set with one quadrature nonzero, zero current would make their ratio constant, and unique continuation would make them dependent on the connected shell. Extend the current by zero through both Dirichlet walls. It is divergence-free, axisymmetric and has no azimuthal component. If \(n\cdot e_z>0\) and \(J_n\) vanished throughout the shell, rotational averaging would give \(J_z=0\). Conservation would then give \(\partial_\rho(\rho\widetilde J_\rho)=0\), and compact support would force the whole current to vanish. Real analyticity in the shell and exact zero plane flux therefore force both signs of \(J_n\) in every open height interval meeting the shell, as in the [backflow support test](backflow-support.md). Thus the strict arcsine constraints and the shell backflow sign requirements are compatible on one genuine smooth \((2,2)\) example.

The physical far fields of this pair differ for axial incidence at every positive frequency. Its rational cap continues along a real meridian curve to infinity while staying outside the inner sphere. The inner total cannot be zero all along that curve, since its scattered part decays and the incident wave has modulus one. Equivalently, the prescribed outer traveling-wave Neumann trace lies outside the complex shell trace space, by [physical shell gluing](shell-matching.md). It is this coupling to the prescribed incident wave and outgoing exterior field that the abstract four modes lack. In particular, backflow bounds using the *actual* inner far-zone current do not follow from the bounded-shell sign changes.
