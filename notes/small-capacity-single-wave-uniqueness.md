# One-wave uniqueness from the capacity of the reference alone

The [diameter-free proof](weighted-capacity-one-fifth.md) now gives the larger class \(k\operatorname{cap}(\overline D)\le1/4\). The locating-ball estimates below also bound the physical current and pointwise scattered wave in their original regime.

Let \(D\subset B_R(x_0)\subset\mathbb R^3\) be a nonempty bounded smooth connected sound-soft obstacle with connected exterior. Normalize Newtonian capacity by \(\operatorname{cap}(\overline B_a)=a\). The explicit universal constant \(b=10^{-4}\) has the following property. The condition
\[
       \frac{\operatorname{cap}(\overline D)}{R}(1+kR)^2\le b
       \tag{1}
\]
implies that **each single plane wave at this positive wavenumber identifies \(D\) among all bounded smooth connected sound-soft obstacles with connected exterior**. The competing obstacle has no locating ball, size, curvature, symmetry, clearance or capacity restriction. The constant is independent of direction and topology. The estimates below give this sufficient threshold without optimizing it.

One can take any containing radius. In particular, for a body of circumradius \(r\), taking \(R=\max(r,k^{-1})\) (or a slightly larger radius) shows that a universal smallness condition on \(k\operatorname{cap}(\overline D)\max(1,kr)\) suffices, after adjusting the constant. Translation and scaling reduce (1) to \(D\subset B_1(0)\), \(t=1+k\), \(c=\operatorname{cap}(\overline D)\), and \(ct^2\le b\). In the normalized coordinates \(k\) is the rescaled wavenumber. Translation changes the common incident normalization by a phase of unit modulus.

## A capacity cutoff with two different norms

Choose a smooth compact neighborhood \(K\) of \(\overline D\) in \(B_{3/2}\) with \(\operatorname{cap}(K)\le 2c\). This follows from outer regularity, or by taking a smooth level inside a variational test equal to one near \(\overline D\). Write \(V_K(x)=\int_K |x-y|^{-1}d\mu_K(y)\) for its equilibrium potential, extended by one on \(K\), where \(\mu_K(K)=\operatorname{cap}(K)\). It takes values in \([0,1]\) and its full-space gradient energy is \(4\pi\operatorname{cap}(K)\). With a fixed smooth cutoff equal to one on \(B_{3/2}\) and zero outside \(B_2\), form \(\eta=\chi V_K\). Uniformly for \(c\le1\),
\[
 0\le\eta\le1,\quad\eta=1\text{ near }\overline D,\qquad
 \|\eta\|_2\le Cc,\quad \|\nabla\eta\|_2\le C\sqrt c .
 \tag{2}
\]
The first norm bound follows by Minkowski since \(\||x-y|^{-1}\|_{L^2(B_2)}\le C\) for every \(y\in B_{3/2}\). The gradient product rule and the equilibrium energy give the second. Only fixed ball radii occur in \(C\). [Capacity convention and variational argument](capacity-obstruction.md) · [De Philippis–Marini–Mukoseeva, §1](https://arxiv.org/abs/1901.11309)

## A uniform estimate for the actual scattered wave

Let \(p=e^{ikd\cdot x}\). Write \(W=\widetilde u_D-p\), using zero extension of the physical total field inside \(D\). Thus \(W=-p\) in \(D\) and equals the outgoing scattered wave \(s_D\) outside. On \(B_4\) use the energy norm \(E(v)^2=\|\nabla v\|_2^2+t^2\|v\|_2^2\) and the sesquilinear form, linear in its first argument,
\[
 B(v,w)=\int_{B_4}(\nabla v\cdot\nabla\bar w-k^2v\bar w)
          -\langle T_k\gamma v,\gamma w\rangle .
\]
Here \(T_k\) is the outgoing Dirichlet-to-Neumann map on the sphere with the normal pointing out of \(B_4\). Its real quadratic part is nonpositive, as follows from the moduli of the spherical Hankel functions. Consequently
\[
 E(v)^2\le \operatorname{Re}B(v,v)+2t^2\|v\|_2^2 .
 \tag{3}
\]
The direct scattering equation gives \(B(W,v)=0\) whenever \(v\in H^1(B_4)\) vanishes a.e. on \(D\). Integration on the punctured ball has zero wall term because the test has zero trace there. [Spherical DtN sign, Theorem 3.4](https://arxiv.org/abs/2503.18837) · [Direct problem and test space](small-inner-capacity.md#small-capacity-on-the-remaining-band)

For \(f\in L^2(B_4)\) extended by zero, take the free incoming solution \(z=(e^{-ik|\cdot|}/(4\pi|\cdot|))*f\) of \((-\Delta-k^2)z=f\). It satisfies the adjoint condition on the outer sphere. Green's identity gives \(B(v,z)=\int v\bar f\) for every \(v\in H^1(B_4)\). By the squared integrability of the three-dimensional kernel on a bounded ball, \(\|z\|_{L^\infty(B_4)}\le C\|f\|_2\), uniformly in \(k\). Test its free equation with \(\eta^2 z\) and take real parts. Young's inequality absorbs the product with \(2\eta\nabla\eta\), giving
\[
 \int\eta^2|\nabla z|^2
 \le C\left(k^2\|\eta\|_2^2\|z\|_\infty^2+
      \|f\|_2\|\eta^2\|_2\|z\|_\infty+
      \|\nabla\eta\|_2^2\|z\|_\infty^2\right).
\]
These compactly supported tests are in \(H^1\) since \(\eta,z\) are bounded and locally \(H^1\). Now \(\|\eta^2\|_2\le\|\eta\|_2\le Cc\). It follows that
\[
 E(\eta z)\le C(\sqrt c+tc)\|f\|_2,\qquad
 E(\eta p)\le C(\sqrt c+tc).
 \tag{4}
\]
The second inequality uses \(|p|=1\) and \(|\nabla p|=k\). Under \(ct^2\le1\), both parenthesized factors are at most \(2\sqrt c\).

The test \((1-\eta)z\) vanishes on \(D\). Hence \(\int W\bar f=B(W,\eta z)\). Its sphere term vanishes by compact support, and (4) gives
\[
                 \|W\|_2\le C\sqrt c\,E(W).
 \tag{5}
\]
Also \(W+\eta p=0\) on \(D\), so \(B(W,W)=-B(W,\eta p)\). In (3) this gives \(E(W)^2\le C\sqrt c\,E(W)+C t^2c E(W)^2\). Shrink the universal \(b\) to absorb the last term. In particular
\[
                     E(W)\le C\sqrt c,\qquad
                     \|W\|_{L^2(B_4)}\le Cc.
 \tag{6}
\]

To control unknown distant comparisons, cut \(W\) off to zero on \(B_{3/2}\) and to itself outside \(B_{5/2}\), using a fixed smooth multiplier. The resulting outgoing wave is the free potential of a commutator supported in this fixed annulus. Move the derivative of \(W\) onto the kernel and cutoff by integration by parts. For \(|x|\ge3\), all source points stay at least \(1/2\) away, so the kernel and its first derivatives are bounded by \(Ct/(1+|x|)\). Equation (6) gives
\[
               |s_D(x)|\le Ct c/(1+|x|)\quad(|x|\ge3).
 \tag{7}
\]
All steps to this point use only the given reference and its physical field.

## Excluding every competing shape

Write \(v_k=4\pi^4/(3k^3)\). If a matching \(C\) protrudes beyond \(D\), the physical field \(u_D\) restricts to a nonzero complex Dirichlet eigenfunction on a bounded open discrepancy chamber in \(X_D\). Its two real quadratures are independent. Their two-sign volume estimate gives chamber volume at least \(2v_k\). The [traveling-wave chamber inequality](traveling-chamber-scattered-mass.md) gives
\[
 \int_{X_D} (|s_D|^2-1/4)_+>v_k/2.
 \tag{8}
\]
For clarity, the ingredient specific to the traveling wave is the Dirichlet identity \(U\perp\partial_dU\) on that chamber. It follows by testing the eigenfunction equation with \((d\cdot x)U\) and using the conjugate equation, or equivalently by its commutator. Integration by parts gives \( |\langle\partial_dU,p\rangle|=k|\langle U,p\rangle|\). Bessel on these two orthogonal functions and \(\|\partial_d U\|^2<k^2\|U\|^2\) yield \(\|U-p\|_2^2>|\Omega|/2\). The argument applies to an enclosing wall and to mutually noncontained walls.

But (7) gives \(|s_D|<1/2\) for \(|x|\ge3\) after decreasing \(b\). By (6) the left-hand side of (8) is at most \(C c^2\). Since \(c^2 k^3\le b^2 k^3/(1+k)^4\le b^2\), these inequalities contradict (8) for one universal \(b\). This proves \(C\subseteq D\).

If \(C\subsetneq D\), exchange the roles of the bodies in the discrepancy construction. A nonempty chamber in \(D\setminus\overline C\) has volume at least \(2v_k\), including if the walls touch. The three-dimensional isocapacitary inequality gives \(|D|\le4\pi c^3/3\). Under (1), \(ck\le b\), which contradicts this chamber volume upon decreasing \(b\) once more. This proves equality. [Discrepancy volume proof](single-wave-finite-fiber.md) · [Isocapacitary inequality](https://arxiv.org/abs/1901.11309) · [Faber–Krahn inequality](https://arxiv.org/abs/1306.0392)

## An explicit numerical threshold

Work on the normalized balls and assume \(ct^2\le10^{-4}\), so \(\sqrt c\le 0.01\). Use a cutoff equal to one on \(B_{3/2}\), zero outside \(B_2\), linear in radius between them. Minkowski gives \(\|\eta\|_2\le 2c\sqrt{14\pi}<14c\). The product rule yields \(\|\nabla\eta\|_2\le\sqrt{8\pi c}+28c<5.3\sqrt c\). For \(\|f\|_2=1\), the squared kernel integral on the radius-eight ball gives \(\|z\|_\infty\le\sqrt{2/\pi}<1\). Put \(A=\|\eta\nabla z\|_2\). Testing the free equation gives
\[
 A^2\le196 k^2c^2+14c+10.6\sqrt c\,A
      \le14.0196c+10.6\sqrt c\,A.
\]
At \(A=12\sqrt c\), \(A^2-10.6\sqrt c\,A=16.8c\), and this expression increases for all larger \(A\). Thus \(A<12\sqrt c\), \(E(\eta z)\le18\sqrt c\) and \(E(\eta p)\le6\sqrt c\), using \(tc\le0.01\sqrt c\). In particular \(\|W\|_2\le18\sqrt c\,E(W)\). Equation (3) now gives \(E(W)^2\le6\sqrt c E(W)+0.0648 E(W)^2\). Hence \(E(W)\le7\sqrt c\) and \(\|W\|_2\le126c\).

For the exterior cutoff use \(3s^2-2s^3\) with \(s=r-3/2\) on \(3/2<r<5/2\), extended constantly by zero and one on the two sides. It is \(C^{1,1}\), with \(|\nabla\chi|\le3/2\) and \(|\Delta\chi|\le8\) a.e.; its first derivatives have no jumps. For \(|x|\ge3\) and \(y\) in the transition annulus, \(|\Phi_k(x-y)|\le1/(2\pi)\), \(|\nabla\Phi_k(x-y)|\le t/\pi\). The integrated-by-parts commutator kernel has modulus at most \(3t/\pi+4/\pi<3t\). Since \(|B_{5/2}|^{1/2}<9\), this gives \(|s_D(x)|\le27t\|W\|_2\).

In particular \(27t(126)c\le0.3402<1/2\). The interior clipped integral times \(k^3\) is bounded by \((126\cdot10^{-4})^2 k^3/t^4<2\pi^4/3\), strictly below the necessary bound (8). The smaller-body volume test holds since \(kc\le10^{-4}\). All these constants refer to the normalization \(\operatorname{cap}(B_a)=a\).

## Long, thin reference bodies

For any compact smooth embedded closed curve of positive reach in \(B_R\), sufficiently narrow solid tubes around it satisfy (1), uniformly for \(0<k\le K\) and every individual incident direction for each fixed finite \(K\). The tubes can follow knotted curves. The reference and its exterior are connected, and the logarithmic cutoff in the normal disk fibers has energy \(O(1/|\log a|)\) as the tube radius \(a\downarrow0\). Its proof uses bounded Jacobians in tubular coordinates and applies to nonplanar curves. No restriction is placed on the competitor's diameter or topology. For example, take a nonplanar torus knot, fix \(k\\) after selecting its desired diameter in wavelengths, and then make the tube sufficiently thin. [Logarithmic cutoff computation](thin-planar-wire-scattering.md#the-positive-width-tube-disappears-on-bounded-frequency-intervals)

More explicitly, let the center curve have length \(\ell\). Choose a comparison tube radius \(h\) smaller than the reach and the distance of the curve from the outside of \(B_R\). For \(0<a<h\), the radial capacitary trial is one through radius \(a\), zero beyond \(h\), and \(\log(h/s)/\log(h/a)\) in between. In normal polar coordinates at arclength \(l\), the angular integral of the volume Jacobian is exactly \(2\pi s\): the two normal curvature terms are multiples of \(\cos\theta\) and \(\sin\theta\). Integration gives trial energy \(2\pi\ell/\log(h/a)\), hence
\[
 \operatorname{cap}(\overline{D_a})\le\frac{\ell}{2\log(h/a)} .
\]
To meet the neighborhood version of the capacity definition one may first use a plateau radius \(a'>a\) and then let \(a'\downarrow a\). Thus \(a\le h\exp[-5000(\ell/R)(1+KR)^2]\) guarantees the single-wave assertion for the entire indicated band. This explicit width is only a sufficient bound.

Another consequence is a uniform band of individual measurements for any sequence in a fixed locating ball satisfying \(c/R\to0\). Condition (1) admits \(kR\\) growing on the scale \(\sqrt{R/c}\) with a sufficiently small universal prefactor. This result establishes a capacity-based class of references. For general positive capacity at the prescribed scale the discrepancy chamber can still satisfy the estimates.

## Analytic references dense in the Hausdorff metric on closed solids

Fix a locating open ball \(B_R\) and a finite upper wavenumber \(K>0\). Among all admissible smooth domains compactly contained in this ball, use the Hausdorff distance between the **closed solids**. The strict sublevel
\[
 \mathcal U_{K,R}=\{D:\operatorname{cap}(\overline D)
                          < bR/(1+KR)^2\}
\]
is open and dense in this topology. Every member is identifiable against arbitrary admissible smooth competitors, including ones outside the locating ball, by each individual measurement with \(0<k\le K\). Every Hausdorff neighborhood contains an explicit type of reference in this class, a thin solid tube with real-analytic boundary.

Openness follows from outer regularity and monotonicity of capacity. Given a compact solid strictly below the threshold, put it inside a bounded open neighborhood whose closure is still below the threshold. Every sufficiently Hausdorff-close closed solid is contained in that neighborhood.

For density choose a finite \(\delta\)-net of the target closure by points of the target interior. Within this connected open subset of \(\mathbb R^3\), join the net by a closed polygonal path. It can be approximated there by a simple closed polygon: use a finite subdivision with at least four vertices, move its vertices independently by arbitrarily small amounts, and avoid parallel adjacent edges and coplanar pairs of nonadjacent edges. The exceptional vertex tuples lie in a finite union of proper algebraic sets. Compact containment keeps the perturbed edges in the target. Smooth its corners and use periodic trigonometric approximation in \(C^2\) to obtain a real analytic regular embedded closed curve visiting the \(\delta\)-neighborhood of every net point. Embedding persists by local regularity and compact separation for pairs outside a neighborhood of the parameter diagonal. Its sufficiently small tubular neighborhoods have closure in the target and Hausdorff distance at most \(2\delta\) from the target solid. They have real analytic boundary: in a normal neighborhood the nearest-point parameter is analytic by the implicit function theorem, and the gradient of the squared distance is nonzero on a positive small level. The exterior of the solid tube is connected; its connected torus boundary separates space into a bounded and an unbounded side. The capacity estimate above lets the tube width meet any prescribed positive threshold after the curve is fixed.

One may take \(K\) tending to infinity while shrinking the widths, producing a single sequence approaching any target and eventually covered on each fixed bounded band. This is a statement about the Hausdorff geometry of closed solids. For these examples the scattered waves themselves tend to zero on fixed observation spheres at fixed frequency by (6)–(7). One cannot use this approximation to transfer uniqueness to the limit obstacle.

For a nonzero limiting datum, [analytic spikes on a ball](analytic-spike-near-data.md) give distinct individually identifiable obstacles at a fixed positive Hausdorff distance from the ball whose complex far fields approach its far field uniformly. The competitors in each pair have exact data that differ.

## A certificate using the physical current on the same reference

The physical current gives a second volume test on the same class. Put \(J=\operatorname{Im}(\overline u_D\nabla u_D)\) and use
\[
 B_{1/2,0}=2\int_{X_D}(1/2-J\cdot d/k)_+ .
\]
Any bounded discrepancy chamber has \(\int_\Omega J\cdot d=0\) by testing the Dirichlet eigenfunction equation with \((d\cdot x)u_D\) and taking imaginary parts. Therefore \(B_{1/2,0}\ge|\Omega|\ge2v_k\) for a protruding match. In fact the dimensionless bound from (1) gives \(k^3 B_{1/2,0}<0.012\), uniformly in the incident direction.

One can enlarge the physical locating ball to \(1/k\) when \(kR<1\), since \(4kR\le(1+kR)^2\) makes the new smallness parameter no larger. Scaling back to radius one thus gives \(k\ge1\), \(t=1+k\ge2\) throughout this calculation. Write \(a=|s_D|\), \(b_1=|\nabla s_D|/k\); then \(|1-J\cdot d/k|\le a+b_1+a b_1\). For \(|x|\ge4\) all sources in the annular commutator are at distance at least one. The free Green kernel there satisfies
\[
 |\Phi|\le(4\pi)^{-1},\quad |\nabla\Phi|\le t/(4\pi),\quad
 \|\nabla^2\Phi\|_{\rm op}\le 2t^2/(4\pi).
\]
For the Hessian, take the larger of the radial and tangential eigenvalue moduli of the complex symmetric radial Hessian. Differentiating the integrated-by-parts kernel therefore bounds it and its spatial gradient by \(t\) and \(t^2\), respectively: \((3t+8)/(4\pi)<t\) and \((6t^2+8t)/(4\pi)<t^2\). Cauchy–Schwarz in the source annulus gives \(a\le9t(126c)\le0.0567\), \(b_1\le9t^2(126c)/k\le0.1134\). Thus the integrand vanishes outside \(B_4\).

Inside \(B_4\), \((a+b_1+a b_1-1/2)_+\le a^2+b_1^2+a b_1\) by \((x-1/4)_+\le x^2\). Equations (5)–(6) with the explicit constants give
\[
 \tfrac12 k^3 B_{1/2,0}
 \le 126^2 c^2 k^3+49ck+882c^{3/2}k^2
 \le 0.00015876+0.0049+0.000882<0.006 .
\]
The dimensionless product is invariant under the preceding rescaling. This verifies the current test for, in particular, long nonplanar knotted tube references under the explicit width bound above.

The [capacity theorem](../experiments/danus/single-wave-uniqueness/benchmark-results/48f8a880149cba27.md) and the [physical-current corollary](../experiments/danus/single-wave-uniqueness/benchmark-results/e93c122202644e83.md) have separate native model reviews. The [Lean module](../InverseScattering/ChamberScatteredMass.lean) verifies the Hilbert-space inequality and the terminal numerical and energy-absorption steps. The scattering, trace, compactness and capacity arguments above are paper proofs.
