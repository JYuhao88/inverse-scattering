# The volume trapped by the physical currents of a single experiment

Fix a nonempty bounded connected \(C^\infty\) sound-soft domain \(D\subset\mathbb R^3\) with connected exterior \(X_D=\mathbb R^3\setminus\overline D\), wavenumber \(k>0\) and incidence direction \(d\in S^2\). A comparison domain \(C\) belongs to the same class. Their physical totals \(u_D,u_C\) solve \((\Delta+k^2)u=0\) in the respective exteriors, are \(C^2\) up to the wall, vanish on the wall, and are \(e^{ikd\cdot x}\) plus an outgoing scattered field. Equality of data means equality of the complex scattered far fields on all of \(S^2\) at this one incidence. Let \(f_1,f_2\) be the real and imaginary parts of \(u_D\). If both solids are invariant under \(Sx=x-2(d\cdot x)d\), one may instead use the four real quadratures of \(u_+=(u_D+u_D\circ S)/2\), \(u_-=(u_D-u_D\circ S)/(2i)\), the physical cosine and sine totals, with corresponding fields for \(C\). In either choice every field vanishes on the corresponding wall and has bounded derivatives through order two on the closed exterior. The latter follows from the differentiable outgoing expansion at infinity and smooth wall regularity. Set
\[
 V_{ab}=f_a\nabla f_b-f_b\nabla f_a\qquad (a<b).
\]
For the two-field choice this is \(\operatorname{Im}(\overline u_D\nabla u_D)\).

## Discrepancy geometry and the two-ball volume bound

Choose \(R>0\) with \(\overline D\subset B_R\) and \(|u_D(x)|\ge 1/2\) for \(|x|\ge R\). Set \(K=\overline B_R\setminus D\). Suppose a matching \(C\) protrudes, meaning \(C\not\subset D\). Let \(G\) be the unbounded component of \(X_D\cap X_C\) and \(H=\mathbb R^3\setminus G\). Rellich's lemma and unique continuation give \(u_D=u_C\) on \(G\). In the mirror case \(S\) preserves \(G\), so this equality holds for both standing totals too. An open protruding \(C\) has a point in \(C\setminus\overline D\), since \(D=\operatorname{int}\overline D\) for a smooth domain. Choose a component \(W\) of \(\operatorname{int}H\setminus\overline D\) meeting that protrusion. In fact \(H\subset B_R\). Otherwise a farthest point \(p\) of \(\overline D\cup\overline C\) has \(|p|\ge R\) (all points beyond the maximum radius belong to \(G\)). It belongs to \(\partial C\cap X_D\), and the outward radial ray from \(p\), with \(p\) removed, lies in \(G\). Continuity from that ray gives \(u_D(p)=0\), contrary to the choice of \(R\).

Every boundary point of \(G\) is on one of the two walls. Indeed a point off both walls is either in one solid or has a neighborhood forming a connected open ball in the common exterior. The latter ball, if it meets \(G\), belongs to \(G\). A component of the open set \(\operatorname{int}H\setminus\overline D\) is relatively closed there, since the set is locally path connected. Hence \(\partial W\subset\partial D\cup\partial G\), where points of \(\partial W\cap X_D\) lie on \(\partial C\) and are approached from \(G\). These facts give \(f_a=0\) on \(\partial W\). The construction uses only the unbounded common exterior even when the common exterior has other components. [Related signed chamber result, Danus fact c595d892f496fc9c](../experiments/danus/single-wave-uniqueness/first-results/c595d892f496fc9c.md)

Each \(f_a|_W\) is in \(H^1(W)\) by its bounded first derivatives and is continuous on \(\overline W\). Its signed value truncation \((f_a-\epsilon)_+-(-f_a-\epsilon)_+\) has support compact in \(W\), by the boundary zero and compactness of \(\overline W\). It is \(H^1\) and is approximated by compactly supported smooth functions by mollification within \(W\). These truncations converge in \(H^1\) to \(f_a\) by the chain rule, dominated convergence and the vanishing of the weak gradient almost everywhere on a zero level set. Thus the restrictions belong to \(H^1_0(W)\), and their Helmholtz equation holds against all \(H^1_0(W)\) tests by density.

The restrictions of \(\Re u_D,\Im u_D\) to \(W\) are independent over \(\mathbb R\). A real linear relation extends to \(X_D\) by unique continuation, and evaluating along \(x=t d\) on two sequences with \(kt\) equal to \(0\) and \(\pi/2\) modulo \(2\pi\) gives zero coefficients, since the scattered part is \(O(t^{-1})\). In the standing choice these traveling quadratures belong to the real span of the four fields by \(u_D=u_++i u_-\). Choose a nonzero real combination \(v\) of the two traveling quadratures with \(\int_W v=0\). Both \(\Omega_+=\{x\in W:v(x)>0\}\) and \(\Omega_-=\{x\in W:v(x)<0\}\) are nonempty open sets. The tests \(v_+=(v)_+\) and \(v_-=(-v)_+\) are nonzero and give Rayleigh quotient \(k^2\) for each sign set by the weak eigenfunction equation and the chain rule. The positive truncations \((\pm v-\epsilon)_+\) have compact support in the respective sign sets and converge in \(H^1\), proving \(v_\pm\in H^1_0(\Omega_\pm)\). Faber–Krahn gives \(|\Omega_\pm|\ge |B_{\pi/k}|\), since \(\lambda_1(B_r)=\pi^2/r^2\) in three dimensions (the positive radial mode is proportional to \(\sin(\pi |x|/r)/|x|\)). Therefore every such \(W\) satisfies
\[
 |W|\ge 2|B_{\pi/k}|=\frac{8\pi^4}{3k^3}.
\]
[Faber–Krahn, Brasco–De Philippis–Velichkov, equation (1.1)](https://arxiv.org/pdf/1306.0392#page=1)

Extend each current by zero through the solid. These extensions are globally \(C^1\), bounded, and have bounded first derivatives. Indeed, on a smooth Dirichlet wall each gradient is a real normal multiple; the derivative of \(V_{ab}\) reduces there to an antisymmetric difference of the two parallel gradient products and is zero. In the exterior the boundedness follows from smoothness on compact sets and the differentiated plane-wave and outgoing expansions at infinity for the indicated physical fields. Each extension has zero divergence by the real Helmholtz equation. Its flow \(\Phi_{ab}^t\) is consequently complete and preserves Lebesgue measure, by uniqueness and the Jacobian equation. On \(\partial W\) every \(V_{ab}\) vanishes, so a trajectory starting in \(W\) cannot meet that boundary at any finite positive or negative time: reversing the flow from a boundary point would give its stationary trajectory.

## An exact variational formula and finite tests

Let \(\mathcal G\) consist of all finite compositions of these flows in either time direction, including the identity. The closed set
\[
 T=\bigcap_{g\in\mathcal G} g^{-1}K
\]
is invariant under the group and contains \(W\). For any nonnegative \(h\in L^1(K)\), with Lebesgue measure on \(K\), one has
\[
 \boxed{\quad
 \int_T h\,dx =
 \inf_{\psi_{ab}\in C_c^\infty(\mathbb R^3;\mathbb R)}
     \int_K \left(h+\sum_{a<b} V_{ab}\cdot\nabla\psi_{ab}\right)_+dx .
 \quad}                                                       \tag{1}
\]
The potentials have independent signs and can cross the artificial boundary of \(K\). This boundary convention tests escape from the search window.

To prove (1), use the weak-star compact convex interval \(0\le F\le1\) of \(L^\infty(K)\), dual to \(L^1(K)\). The positive-part integral on the right is the supremum over \(F\) of the integral of \(F\) times its argument, by taking the indicator of the positive set. This pairing is affine in \(F\) and in the list of potentials. It is weak-star continuous in \(F\) and continuous in the potentials, for example under the uniform \(C^1\) norm on \(C_c^\infty\). The one-compact-set minimax theorem interchanges the infimum and the supremum. After that interchange the inner infimum equals \(\int_K Fh\) if the zero extension of \(F\) satisfies \(\operatorname{div}(FV_{ab})=0\) on all of space for every pair. Otherwise rescaling a single test makes the infimum minus infinity. [Sion, Corollary 3.3](https://msp.org/pjm/1958/8-1/pjm-v8-n1-p14-p.pdf)

For such a feasible \(F\), the finite positive measure \(F\,dx\) is invariant under each flow. Differentiate its pairing with \(\zeta\circ\Phi_{ab}^t\) for a compact smooth test \(\zeta\). The derivative is the integral of \(V_{ab}\cdot\nabla(\zeta\circ\Phi_{ab}^t)\), hence zero; these compact \(C^1\) tests are allowed by smooth approximation. Its closed support is invariant under every composition and contained in \(K\), so it lies in \(T\). This bounds the objective above by \(\int_T h\). Conversely \(F=\mathbf1_T\) is feasible by volume preservation and invariance of \(T\), giving equality.

Time-continuity and closedness of \(K\) allow restriction to the countable group of rational-time words without changing \(T\). If \(g_1,g_2,\ldots\) enumerate them starting with the identity, then \(K_n=\bigcap_{j\le n}g_j^{-1}K\) decreases to \(T\), and \(\int_{K_n}h\downarrow\int_T h\). Thus if the trapped volume is strictly less than \(2|B_{\pi/k}|\), **both** a finite list of words and a finite list of smooth potentials in (1) exist which certify a volume strictly below that threshold. Either witness rules out every protruding match sharing the selected fields, since its chamber would have at least that volume. This assertion concerns existence of witnesses with strict margins. Evaluating a proposed witness for a particular obstacle requires bounds for its actual physical fields or flows.

## What the trapped region must contain at a multiple resonance

The connected open chamber lies in one connected component \(A\) of \(\operatorname{int} T\), and in the same way in a component of each \(\operatorname{int}K_n\). Suppose \(q\) of the shared real fields are independent on \(W\), and include the two traveling quadratures in their real span. Their restrictions to \(W\) are Dirichlet modes at \(k^2\). The Dirichlet ground state on \(W\) is simple by connectedness, so \(q\ge2\) forces its eigenvalue to be strictly lower. Adjoining it and extending all these trials by zero into \(A\) gives
\[
                      \lambda_{q+1}(A)\le k^2.                 \tag{2}
\]
This uses the Dirichlet min–max principle on bounded open sets, including nonsmooth ones. Consequently if every component in one finite test has its \((q+1)\)-st level above \(k^2\), it already excludes the matching chamber. The same conclusion holds for any open outer enclosure of \(K_n\) passing this componentwise spectral test. One can therefore use volume or spectral enclosures before identifying the limiting trapped set.

For mirror-symmetric matching at the axial traveling wave the four real standing quadratures are independent. In each parity write its total as \(u_s=p_s+s_s\) with real standing incidence. If a real linear combination of its two quadratures vanished in a chamber, it would vanish on the whole exterior by continuation. A sequence at infinity with nonzero standing incidence and decaying scattering forces the coefficient of the real part to vanish. A real outgoing scattered field is zero, and neither cosine nor sine can vanish on the entire boundary of a bounded solid (a line perpendicular to the incidence direction through a nonnodal interior point meets that boundary). This gives two independent fields per parity. Reflection separates the parities globally, so the four are independent on any chamber. Equation (2) now requires a **single** component of the region trapped by all six currents to have \(\lambda_5\le k^2\). Each of the six uses the same one traveling experiment and the stated mirror symmetries. Any composition that drives a point outside the window excludes it, even if the point remains inside under some individual currents forever. [Mirror-sector physical fields](resonant-scattering-channel.md)

The criterion applies with arbitrarily high shell multiplicities. Whether the joint trapped region of a given unrestricted reference can support the required chamber remains an analytic question about its actual fields.

[Lean4 flow-word and finite-volume exhaustion](../InverseScattering/PhysicalCurrentTrapping.lean) checks chamber containment from generator invariance, dense-time sampling on a closed window, and passage from a strict limiting volume bound to a finite-prefix witness. The physical chamber, Faber–Krahn and minimax arguments above are classical.

## Signed plane tests in the exterior window

Use the traveling current \(J=\operatorname{Im}(\overline{u_D}\nabla u_D)\) and the enclosing radius \(R\) chosen above. Fix a unit vector \(e\) and heights \(-R=t_0<t_1<\cdots<t_N=R\). On each interior plane \(e\cdot x=t_j\), test the sign of \(J(x)\cdot e\) only in the known exterior window \(X_D\cap B_R\). Suppose it is strictly positive almost everywhere there or strictly negative almost everywhere there, with the sign allowed to differ between planes. Empty slices impose no condition. If every consecutive spacing is at most \(\pi/k\), no equal-data comparison can protrude beyond \(D\).

To see this, take a discrepancy component \(W\) from the exposed-reference construction above. Write \(v=u_D|_W\in H^1_0(W)\). Testing its weak Helmholtz equation with \(\psi v\) for a real-valued \(\psi\in C_c^\infty(\mathbb R^3)\) and taking imaginary parts gives
\[
                     \int_W J\cdot\nabla\psi=0 .
\]
Thus \(J_W=\mathbf1_W J\) is divergence-free on all of space. This avoids any divergence theorem on the possibly irregular chamber. The zero extension is continuous and compactly supported because \(v\) vanishes continuously on \(\partial W\) and the reference gradient is bounded there. The planar flux
\[
             F(t)=\int_{e^\perp}J_W(y+te)\cdot e\,dy
\]
is therefore continuous by dominated convergence on a fixed disk. Test the weak divergence equation with a function of \(t\) times a transverse cutoff equal to one near the support. This yields \(F'=0\) distributionally. Compact support then gives \(F(t)=0\) on every plane. If \(W\) met a certified plane, its intersection would contain a relatively open planar disk. The strict almost-everywhere sign and zero flux are incompatible on that intersection.

Connectedness now places \(W\) inside one open slab of width \(L=t_{j+1}-t_j\). Extend the nonzero \(v\) by zero from \(W\) into the slab. For compact smooth slab tests the one-dimensional Dirichlet inequality on lines parallel to \(e\), followed by integration over \(e^\perp\), gives \(\|\partial_e v\|_2^2\ge(\pi/L)^2\|v\|_2^2\) by density. The transverse gradient has strictly positive squared norm. Otherwise almost every transverse slice of the extension is constant and square integrable on \(e^\perp\), hence zero. The chamber energy identity then gives
\[
                    k^2\|v\|_2^2
          =\|\partial_e v\|_2^2+\|\nabla_{e^\perp}v\|_2^2
          >(\pi/L)^2\|v\|_2^2 .
\]
A discrepancy chamber would require \(L>\pi/k\), even at the endpoint of the one-dimensional inequality. [Sharp coordinate-slab energy in Lean](../InverseScattering/VerticalSlabEnergy.lean)

The tests are clipped to disks of radius \(\sqrt{R^2-t_j^2}\), with the reference solid removed. No field inside the reference is used. This combines the [planar flux identity in the axial shell](current-obstruction.md) with a slab spectral gap, using the sign of the actual traveling current in place of the [odd-field plane exclusions](odd-weyl-antinode-data.md). The conclusion uses the exposed exterior of the fixed reference and only excludes protrusions, including crossing comparisons. It does not test a strictly smaller comparison hidden inside the reference. This section supplies a certificate criterion. No specific obstacle is numerically certified by it here.
