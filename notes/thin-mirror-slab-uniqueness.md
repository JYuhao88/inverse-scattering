# Uniqueness among mirror obstacles when one body is thin

Let \(P\) be a fixed closed disk of finite positive radius in the mirror plane \(z=0\), and fix \(K>0\). There is \(\delta_*>0\), depending on \(P,K\), with the following property. Let \(D\) be a nonempty smooth bounded sound-soft obstacle with connected exterior, mirror symmetry, and \(\overline D\subset P_\delta\), where \(P_\delta\) is the closed \(\delta\)-neighborhood of \(P\) and \(0<\delta<\delta_*\). For every \(0<k\le K\) and every incident direction \(d\) with \(d_z\ne0\), one traveling plane wave \(e^{ikd\cdot x}\) distinguishes \(D\) from every distinct bounded smooth mirror-symmetric sound-soft obstacle with connected exterior. The comparison can cross, touch, lie inside or enclose \(D\), and its solid need not be connected. No rotation, convexity, positive clearance, curvature control, or upper size bound is needed. The thin reference can be a body of revolution. Neither wall needs to be analytic. A version below removes the reference symmetry when \(|d_z|\) has a prescribed positive lower bound.

The proof uses the full complex far field. Reflection generates incidence direction \(Sd\) for each mirror obstacle, so matching also gives the same data for the normalized odd incident wave
\[
                I_{k,d}(x)=e^{ikd_T\cdot x_T}\frac{\sin(kd_z z)}{kd_z}.
\]
The normalization yields smooth limits for \(kd_z\to0\), although extracting this odd input from the traveling data requires \(d_z\ne0\). The key estimate says the physical odd scattered field of the thin obstacle is \(O(\delta)\), uniformly over observation points with \(|z|\ge t\), frequencies \(0<k\le K\), and all these directions, provided \(\delta<t/4\). The estimate strengthens the separated-observation portion of the [thin screen data bound](flattening-screen-data.md). We give its uniform variational and source estimates explicitly.

## Uniform inverse for a shrinking disk neighborhood

Choose a fixed ball \(B_R\) containing the disk and the cutoffs below. Let \(T_k\) be the exact outgoing spherical Dirichlet-to-Neumann map on \(\partial B_R\), with the decaying harmonic map at \(k=0\). On spherical harmonics of degree \(\ell\) its multipliers are \(k(h_\ell^{(1)})'(kR)/h_\ell^{(1)}(kR)\) for \(k>0\) and \(-(\ell+1)/R\) at zero. The squared Hankel polynomial gives
\[
       -\frac{\ell+1}{R}\le\operatorname{Re} t_\ell(k)\le-\frac1R,
       \qquad 0<\operatorname{Im}t_\ell(k)\le k\quad(k>0).
\]
The imaginary part is the Wronskian quotient. The real part follows by writing \(|h_\ell^{(1)}(x)|^2=x^{-2}p_\ell(x^{-2})\), with a positive polynomial of degree \(\ell\). These bounds and fixed-degree continuity at \(k=0\) give uniform \(H^{1/2}\to H^{-1/2}\) boundedness. The adjoint applied to a fixed trace varies strongly by finite harmonic approximation. [NIST squared Hankel modulus](https://dlmf.nist.gov/10.49.E18) · [NIST Wronskians](https://dlmf.nist.gov/10.50)

For each smooth \(D\) set \(V_D=\{w\in H^1(B_R):w=0\text{ a.e. in }D\}\) and
\[
  a_k(w,v)=\int_{B_R}(\nabla w\cdot\nabla\bar v-k^2w\bar v)
                         -\langle T_k\gamma w,\gamma v\rangle.
\]
There are \(C,\delta_0>0\) such that for every smooth \(D\subset P_{\delta_0}\), each \(0<k\le K\) and \(w\in V_D\),
\[
          \|w\|_{H^1(B_R)}\le C\|a_k(w,\cdot)\|_{(V_D)^*}.       \tag{1}
\]
If no such constants existed, choose \(\delta_j\downarrow0\), \(w_j\in V_{D_j}\) with unit \(H^1\) norm and residual tending to zero, and pass to \(k_j\to k_*\in[0,K]\). Take a weak \(H^1\), strong \(L^2\) limit \(w_*\). Testing with \(w_j\) makes the imaginary part of the spherical boundary form tend to zero. If \(k_*>0\), each fixed spherical harmonic has a limiting strictly positive imaginary multiplier. All contributions have the same sign. Thus every harmonic coefficient of the limiting trace vanishes. Tests supported away from \(P\), including arbitrary tests in the outer collar, are eventually in \(V_{D_j}\). Their limit proves Helmholtz and the outgoing boundary equation away from \(P\). The zero trace therefore also gives zero weak normal derivative at \(\partial B_R\). Extend the limit by zero into a collar outside the sphere. Unique continuation on the connected ball minus the interior flat disk yields \(w_*=0\) there. The disk has volume zero, so the whole \(L^2\) limit vanishes. Taking the real part of the residual tested against \(w_j\) now gives \(\|\nabla w_j\|_2\to0\), contradicting normalization. If \(k_*=0\), the real part directly gives \(\|\nabla w_j\|_2^2+R^{-1}\|\gamma w_j\|_2^2\to0\). The limit is constant with zero trace, and strong \(L^2\) convergence again contradicts normalization. This proves (1) uniformly, with no bound on the inradius or derivatives of any obstacle wall. [Related compactness proof for incident data](flattening-screen-data.md#a-shape-independent-local-energy-bound-near-the-disk)

## Pointwise odd scattering on the two separated half-spaces

Write \(s_k\) for the outgoing scattered field of \(D\) with incidence \(I_{k,d}\). Extend \(s_k\) inside \(D\) by \(-I_{k,d}\), to obtain \(\widetilde s_k\in H^1(B_R)\). Choose a fixed horizontal cutoff \(\chi_T\) equal to one near the projection of \(P_{\delta_0}\), and a smooth even real cutoff \(\chi\) equal to one near \([-1,1]\), supported in \((-2,2)\). Put \(\eta_\delta(x)=\chi_T(x_T)\chi(z/\delta)\). The function \(w=\widetilde s_k+\eta_\delta I_{k,d}\) belongs to \(V_D\) and obeys \(a_k(w,v)=a_k(\eta_\delta I_{k,d},v)\) for \(v\in V_D\). Exterior homogeneous Dirichlet tests justify the equality, since they vanish on the inner surface and inside \(D\), and \(s_k\) satisfies the outgoing map at \(\partial B_R\). The lift is supported in a set of volume \(O(\delta)\); there \(|I_{k,d}|\le |z|\le2\delta\), \(|\partial_z I_{k,d}|\le1\) and \(|\nabla_T I_{k,d}|\le K|z|\). Its \(H^1\) norm is therefore \(O(\sqrt\delta)\). The variational estimate gives
\[
    \|\widetilde s_k\|_{H^1(B_R)}\le C\sqrt\delta,
    \qquad \|f_k\|_{H^{-1}(B_R)}\le C\sqrt\delta,
    \qquad f_k=(-\Delta-k^2)\widetilde s_k .                    \tag{2}
\]
The source is supported on the true inner wall and is odd under reflection. Both statements use the extension by \(-I_{k,d}\) and the exterior equation. Outside the wall the scattered field is the outgoing free potential of this compact source, with kernel \(G_k(x,y)=e^{ik|x-y|}/(4\pi|x-y|)\). Indeed the difference solves the entire homogeneous equation and is outgoing. [Compact distributional source representation](flattening-screen-data.md#the-thin-support-estimate)

For any \(x\) with \(|z_x|\ge t>4\delta\), oddness and the source cutoff yield the bilinear pairing
\[
 s_k(x)=\frac12\langle f_k,\eta_\delta(y)\,[G_k(x,y)-G_k(x,Sy)]\rangle,
 \qquad S(y_T,z_y)=(y_T,-z_y).
\]
In the cutoff region the observer is at distance at least \(t/2\) from both kernel arguments. All first and second source derivatives of the kernels are bounded uniformly for arbitrary \(x_T\in\mathbb R^2\) and \(0<k\le K\). The difference is \(O(\delta)\) by the source-height derivative bound. Its first derivatives are bounded, and the cutoff derivatives that cost \(1/\delta\) multiply the difference of size \(O(\delta)\). Thus the test has \(H^1_0(B_R)\) norm \(O(\sqrt\delta)\). Combining with (2) gives
\[
         \sup_{|z_x|\ge t}|s_k(x)|\le C(t,P,K)\delta \qquad(0<k\le K),      \tag{3}
\]
including arbitrarily small positive wavenumbers. This estimate keeps the exact physical field and holds in both unbounded half-spaces. The incident wave solves Helmholtz because \(d\) is unit.

## Confining every comparison and excluding difference chambers

Take \(t=\pi/(4K)\), write \(L=\pi/(k|d_z|)\ge4t\), and let \(mathcal S=\bigcup_{m\in\mathbb Z}\{|z-mL|<t\}\). When \(x\notin\mathcal S\), put \(s=\operatorname{dist}(z_x,L\mathbb Z)\in[t,L/2]\). The first-lobe bound gives \(|I_{k,d}(x)|=\sin(k|d_z|s)/(k|d_z|)\ge2t/\pi\). Choose \(\delta_*\) small enough for (3) to be strictly below \(t/\pi\) and for \(4\delta_*<t\). Since \(|z_x|\ge t\) for every such point, the normalized odd total field of \(D\) is nonzero on every plane in the complement of \(\mathcal S\).

Suppose a comparison \(C\) has the same traveling-wave data. By mirror symmetry and linearity the normalized odd far fields also agree. If \(\overline C\) met any plane in the complement of \(\mathcal S\), choose a maximizer of \(x_1\) in the compact slice \(\overline C\) at that height. It is a boundary point. The open positive horizontal ray from it stays outside \(\overline C\) by maximality and outside \(\overline D\) by thinness. This ray lies in the unbounded common exterior, where Rellich and continuation identify the physical normalized odd totals. Continuity forces the inner odd total to vanish at the ray endpoint, contrary to (3). Thus \(\overline C\subset\mathcal S\), as does \(\overline D\). This argument handles disconnected comparison solids and disconnected common exteriors.

Let \(F\) be the union of \(\overline D\cup\overline C\) with all its bounded complementary chambers. The filled set is compact and lies in \(\mathcal S\), because every excluded plane is wholly disjoint from both solids and every point on it escapes to infinity horizontally. If the two smooth solids are distinct, either \(C\setminus\overline D\) or \(D\setminus\overline C\) has nonempty interior by regular openness. In the first case take \(H=\operatorname{int}F\setminus\overline D\). The traveling total field of \(D\) is Helmholtz there. It vanishes continuously on \(\partial H\): the old wall has its own zero Dirichlet trace, and a boundary point on \(\partial F\) outside \(\overline D\) lies on \(\partial C\), approached by the unbounded common component where the totals agree. In the second case interchange the bodies. The resulting field on the nonempty open \(H\) is nontrivial by continuation in its body exterior and the traveling incident wave at infinity. Its bounded gradient up to its own smooth wall and its zero boundary values on \(\partial H\) qualify it for an \(H_0^1(H)\) energy test even at intersections of the walls. One can zero-extend the original smooth-wall field, use a distance cutoff across the boundary of \(H\), and mollify inside. [Filled difference chambers and the distance cutoff](matching-inner-envelope.md#successive-filled-unions)

Extend the tested field by zero into \(\mathcal S\). Apply the one-dimensional Dirichlet Poincaré inequality vertically within each strip of width \(2t\), integrate in \(x_T\), and sum over the strips to obtain \(\|\nabla w\|_2^2\ge(\pi/(2t))^2\|w\|_2^2=4K^2\|w\|_2^2\). Helmholtz and the zero trace give equality with \(k^2\|w\|_2^2\), a contradiction. This proves uniqueness on the whole bounded band and against arbitrary smooth mirror comparisons of the stated topology. The threshold depends on the band. The proof supplies no positive threshold uniform as \(K\to\infty\).


## When only the comparison has mirror symmetry

Keep the disk and frequency bound, drop mirror symmetry of \(D\), and impose \(|d_z|\ge\varepsilon>0\). One may then use a single tolerance depending on \(P,K,\varepsilon\). To see this, take any positive lower frequency bound \(k_0\le k\le K\) first. For the ordinary traveling incident wave, the estimate (1) with a fixed smooth cutoff around \(P_{\delta_0}\) gives a uniformly bounded \(H^1(B_R)\) norm of the extended traveling scattered field. Its compact source has bounded \(H^{-1}(B_R)\) norm. The same cutoff for the kernel difference as in (3) gives
\[
 \sup_{|z_x|\ge t}|u_D^{\rm sc}(x)-u_D^{\rm sc}(Sx)|\le C(t,P,K)\sqrt\delta.
\]
Indeed \(G_k(Sx,y)=G_k(x,Sy)\) and the source pairing uses the odd kernel difference directly, without parity of the source. Outside \(\mathcal S\) the modulus of the difference of the two incident values is \(2|\sin(kd_z z)|\ge 4k_0\varepsilon t/\pi\). At any exposed comparison point of a plane outside \(\mathcal S\), its mirror point is also exposed by the reflected horizontal ray, and both rays miss the thin reference. The **traveling** field of \(D\) must therefore be zero at both points if its data agree with those of \(C\), contrary to the difference estimate. This again confines both bodies to \(\mathcal S\). The traveling-field chamber test is unchanged.

Finally fix a containing radius \(R_1\) for \(P_{\delta_0}\). The [one-small-obstacle theorem](one-small-obstacle.md) already gives uniqueness for all comparison solids when \(0<k\le1/(2R_1)\), including nonsymmetric references and arbitrary incidence. Taking \(k_0=1/(2R_1)\) when this is below \(K\) covers the rest of the band by the preceding difference estimate. The version with a symmetric thin reference uses the normalized odd input and does not need a prescribed lower bound on \(|d_z|\).

Lean checks the [periodic standing-wave margin](../InverseScattering/PeriodicIncidenceGap.lean) and the [filled-chamber implication for separated slabs](../InverseScattering/PeriodicSlabChambers.lean). The uniform inverse, compact-source bound and actual slab Poincaré application are given on paper above.
