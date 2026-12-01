# An odd Weyl test for uniqueness from measured data

Fix \(k>0\), the axial incident wave \(e^{ikz}\), and a full complex far field \(A\) in the convention \(u^s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\). Compare nonempty bounded smooth sound-soft solids with connected exteriors and with the known common reflection \(S(x',z)=(x',-z)\). Axial rotation symmetry is optional. For each realization the physical odd standing field is \((u-u\circ S)/(2i)=\sin(kz)+u_{\rm odd}^s\), with measured amplitude
\[
 A_{\rm odd}=(A-A\circ S)/(2i).
\]
Set \(h_0=\pi/(2k)\) and define
\[
 \begin{aligned}
 P&=\frac{k}{2\pi}\int_{\omega_z>0}|A_{\rm odd}(\omega)|\,d\omega,\\
 E(h)&=\frac{1}{2\pi}\int_0^\infty e^{-\gamma h}
      \int_{S^1}
      \left|A_{\rm odd}\left(\sqrt{1+(\gamma/k)^2}\,n,i\gamma/k\right)\right|
        \,dn\,d\gamma ,
 \end{aligned}
\]
where \(dn\) and \(d\omega\) are arclength and area, respectively. In the evanescent integral use analytic continuation of the exact data. The physical continuation there is unique. For fixed \(n\), the compact physical layer gives an entire function of \(\zeta\) upon evaluating \(A_{\rm odd}\) at \((n\cosh\zeta,i\sinh\zeta)\). Purely imaginary \(\zeta\) near zero samples real observation directions, and \(\zeta=\operatorname{arsinh}(\gamma/k)\) gives the required value.

**If \(P+E(h_0)<1\), the odd amplitude has at most one realization in this mirror class.** No containing radius or reference slab is prescribed, and the conclusion permits crossing comparisons. The test involves exact analytic continuation and a bound on an infinite evanescent integral. A finite set of noisy receivers does not by itself supply that bound.

## The Weyl continuation reaches the first antinode

With the horizontal Fourier convention whose inverse has prefactor \((2\pi)^{-2}\), the free outgoing Green function \(e^{ik|x|}/(4\pi|x|)\) has transform \(i e^{i\kappa |z|}/(2\kappa)\), where \(\kappa=\sqrt{k^2-|\xi|^2}\) has nonnegative real and imaginary parts. Indeed, its transformed equation is \((\partial_z^2+\kappa^2)\widehat G=-\delta_0\), with the jump fixing the stated constant and the outgoing choice given by limiting absorption. Apply this representation to the compact physical layer. The far field is \(1/(4\pi)\) times its source transform at \(k\omega\). Above the source support this gives
\[
 V(x',z)=\frac{i}{2\pi}\int_{\mathbb R^2}
         e^{i\xi\cdot x'+i\kappa z}
         \frac{A_{\rm odd}((\xi,\kappa)/k)}{\kappa}\,d\xi
       =u_{\rm odd}^s(x',z).
\]
The grazing singularity is locally integrable and the height separation gives absolute convergence on the evanescent tail there. On \(|\xi|<k\) the change of variables \(\xi=k\omega'\) gives \(d\xi/\kappa=k\,d\omega\). On \(|\xi|>k\), write \(\xi=\sqrt{k^2+\gamma^2}\,n\) and \(\kappa=i\gamma\), so \(d\xi/\kappa=d\gamma\,dn/i\). These two pieces give \(|V(x',z)|\le P+E(z)\) for real \(z\ge h_0\). [Upper half-space angular spectrum, Chandler-Wilde and Monk](https://www.personal.rdg.ac.uk/~sms03snc/Monk1_final.pdf#page=4)

Finiteness of \(E(h_0)\) gives continuity throughout the closed half-space by dominated convergence. On \(z>h_0\), a little extra decay in \(\gamma\) absorbs polynomial derivative factors, so the formula solves Helmholtz there. It equals the physical odd scattered field on the component of the actual exterior in \(z>h_0\) reached from above the whole solid, by unique continuation. This argument establishes a real continuation on the required half-space independently of how high the realized solid extends.

For any \(h\ge h_0\), suppose a closed solid meets the plane \(z=h\). Choose a point \(x_h\) in its horizontal slice maximizing \(|x'|\). It lies on the wall. The horizontal ray proceeding radially outward from \(x_h\) misses the entire closed solid at that height. If \(x'_h=0\), any horizontal direction works. For \(h>h_0\) the ray joins the upper far region by moving vertically beyond a cylinder containing the solid. For \(h=h_0\), any compact segment of that ray starting strictly beyond \(x_h\) and ending beyond the cylinder has positive clearance from the solid. Raise that segment slightly into \(z>h_0\), then take the limit down using continuity. Finally approach \(x_h\) along the ray and use the physical boundary trace. Thus \(V=u_{\rm odd}^s\) at the selected wall point, even on the first plane \(z=h_0\).

If \(h=h_0+j\pi/k\) with \(j\ge0\), the trace condition would require \(|u_{\rm odd}^s(x_h)|=|\sin(kh)|=1\). Since \(E\) is decreasing and \(P+E(h_0)<1\), this is impossible. Mirror symmetry treats the negative antinode planes. In fact the same proof forbids every horizontal level \(h\ge h_0\) satisfying \(|\sin(kh)|>P+E(h)\), together with its reflection. The propagating part can be evaluated with its phase instead of taking the full modulus integral. A uniform bound for the resulting total on a plane can replace \(|\sin(kh)|-P\) by the infimum over the horizontal plane of the modulus of \(\sin(kh)\) plus the computed propagating field.

## From plane avoidance to uniqueness and a wall probe

The union of the closed solids of any two realizations is compact and misses the closed antinode-plane family. Its vertical projection therefore has positive distance from \(\pi/(2k)+(\pi/k)\mathbb Z\). Both solids lie in pairwise disjoint common open slabs of uniform width strictly below \(\pi/k\). For every height outside these slabs the entire horizontal plane escapes to infinity in the common exterior, so the bounded common fill also stays in the slabs. Any nonempty connected discrepancy chamber fits one slab, in which the vertical Dirichlet energy gap exceeds \(k^2\). Rellich for the two odd scattered fields gives equality of the odd total fields in the unbounded common exterior. The resulting odd Dirichlet field on the discrepancy chamber is nonzero by unique continuation in the connected physical exterior and the far axial sequence on which the sine incident wave is one. Thus the chamber gap gives equality of the solids using only the odd amplitude. The linked Lean theorem checks the same chamber geometry and energy argument for physical traveling fields. [Lean physical thin-slab comparison](../InverseScattering/VerticalSlabEnergy.lean)

For a measured inner realization \(D_i\) under this same test, consider any smooth strictly enclosing mirror wall \(\Gamma_o\) whose shell admits a nonzero Dirichlet mode at \(k^2\). The closure of such a shell cannot avoid an entire antinode-plane family, by the same sharp vertical energy inequality. The closed outer solid therefore has a nonempty horizontal slice at an antinode height, which can be taken positive by reflection. Choose a horizontally farthest point of that outer slice. Its outward ray also escapes the inner solid, and strict nesting gives a neighborhood of the point in the inner exterior. The same Weyl argument now gives
\[
 \operatorname{sgn}(\sin(kh))\,
       \operatorname{Re}\!\big(\sin(kh)+u_{\rm odd}^s(x_h)\big)
       \ \ge\ m,\qquad m=1-P-E(h_0)>0 .
\]
For each \(0<m'<m\), continuity gives an open outer-wall patch with phase-corrected real part greater than \(m'\). The odd Green surface-average functional on that patch annihilates the normal traces of all shell eigenmodes. With unit patch mass, its numerator on the actual outer odd Neumann trace exceeds \(m'\), so it gives lower trace-distance bound \(m'/\|W\|_{L^2(\Gamma_o)}\) with the same weight convention as the earlier physical probe. This application uses the measured inner amplitude in place of a geometric smallness condition. [Lean antinode existence](../InverseScattering/ResonantPhaseCoverage.lean) · [Physical odd Neumann functional](thin-mirror-odd-trace-probe.md#choosing-the-patch)

## Nonzero data from flattening obstacles satisfy the test

Fix a bounded horizontal footprint, and let the smooth mirror solids have that footprint bound and satisfy \(|z|\le\delta\). Enclose the footprints in one fixed disk. On any fixed compact positive frequency band \(J\), the [thin-support odd-source estimate](thin-mirror-slab-uniqueness.md#pointwise-odd-scattering-on-the-two-separated-half-spaces) gives a wall-supported source \(f_\delta\) for \(u_{\rm odd}^s\) with \(\|f_\delta\|_{H^{-1}(B)}\le C\sqrt{\delta}\) on a fixed larger ball. The estimate cited there uses incident wave \(\sin(kz)/k\) at axial incidence. Multiplication by \(k\), bounded on \(J\), gives the asserted estimate for \(\sin(kz)\).

Write \(h_{\min}=\pi/(2\max J)>0\). Choose a fixed smooth cutoff equal to one near all the thin walls, supported in \(B\cap\{|z|<h_{\min}/2\}\) for sufficiently small \(\delta\). In the distributional far-field formula \(4\pi A_{\rm odd}(\omega)=\langle f_\delta,e^{-ik\omega\cdot y}\rangle\), multiply the plane wave by this cutoff. The cutoff wave has \(H^1_0(B)\) norm bounded by \(C(1+k)\) for real \(\omega\), and by \(C(1+k+\gamma)e^{\gamma h_{\min}/2}\) for \(\omega=(\sqrt{1+(\gamma/k)^2}\,n,i\gamma/k)\). The latter follows from the modulus \(e^{\gamma z}\) and derivatives in the source variables. Thus \(P\) and \(E(h_0)\) are both \(O(\sqrt{\delta})\), uniformly on \(J\), since \(h_0\ge h_{\min}\) and \((1+k+\gamma)e^{-\gamma h_{\min}/2}\) is integrable. For each nonempty such solid the odd amplitude is nonzero. If it vanished, Rellich would leave \(\sin(kz)\) zero on the entire wall, whereas every height of an interior point is also reached by a boundary point and the sine has discrete zero heights. Hence genuine nonzero scattering data satisfy the criterion for small enough \(\delta\). [Compact-source far-field formula and nonzero odd data](flattening-screen-data.md#applying-the-bound-to-oblate-reference-data) · [Lean wall point at a prescribed coordinate level](../InverseScattering/ResonantPhaseCoverage.lean)

## A finite antinode test without an amplitude smallness hypothesis

Suppose the measured odd amplitude is rotationally invariant about the \(z\)-axis and \(E(h_*)<\infty\) for some \(h_*<h_0\). The Weyl continuation now solves Helmholtz in an open neighborhood of every positive antinode plane, including the first. It inherits rotational invariance by changing the horizontal integration variable. Set \(U(\rho,h)=\sin(kh)+V((\rho,0),h)\). The continuation is real analytic in \((\rho,h)\) for \(h>h_*\) and extends in the signed variable \(\rho\) across zero.

A physical realization of the datum supplies \(V(x)=O(1/|x|)\) in the part of this half-space beyond a sufficiently large radius, by equality with the actual outgoing field there. A certified radius can instead come from the measured far-field coefficients. Apply the harmonic sum from [measured containing balls](measured-containing-balls.md) at the origin to \(A_{\rm odd}\), denoting the value by \(M_{\rm odd}(t)\). If it is finite, the outgoing harmonic series for \(r\ge t\) gives a bound \(tM_{\rm odd}(t)/r\). That series agrees with the Weyl continuation for \(|x|>t\) and \(z\ge h_0\), by their common equality to the physical field near infinity and unique continuation in the upper region outside the sphere. The bound confines possible antinode zeros to \(r\le t\max(1,M_{\rm odd}(t))\). With either radius bound there are finitely many positive antinode heights to consider. At each height \(|\sin(kh)|=1\) and \(V\to0\) as \(|\rho|\to\infty\), so the analytic function \(\rho\mapsto U(\rho,h)\) has only finitely many real zeros in the bounded search interval.

The following tests suffice to exclude the whole antinode family. At each retained height check \(U(0,h)\ne0\), and at each nonaxial zero check
\[
       \det\frac{\partial(\operatorname{Re}U,\operatorname{Im}U)}
                       {\partial(\rho,h)}\ne0 .
\]
Indeed, if a realization met the plane, a radially farthest point of its horizontal slice would be an accessible wall point. Since this plane is strictly inside the Weyl continuation region, the horizontal escape ray meets a connected exterior flank in a small smooth wall chart. Equality with the physical odd field holds on that flank, and continuity forces \(U=0\) on the entire wall patch. At a nonaxial zero the rank test instead confines the local three-dimensional zero set to a single azimuthal circle, which cannot contain a wall patch. There is no restriction on the rotational symmetry of a realizing wall itself in this argument. The negative planes and the uniqueness conclusion follow as before.

This version uses finitely many isolated meridional zero locations and first derivatives once a radius bound and full zero isolation have been certified. Discrete point samples without error control, or a search that leaves other possible zeros unexamined, do not verify these tests.
