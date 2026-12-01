# An explicit separating test in the odd Neumann sector

Let \(D_i\Subset D_o\) be smooth bounded sound-soft solids with connected exteriors, invariant under the same reflection \(S(x',z)=(x',-z)\). Illuminate both with one traveling plane wave \(p=e^{ikd\cdot x}\), \(d_z\ne0\). Suppose the inner solid satisfies the [explicit thinness condition](explicit-thin-mirror-uniqueness.md), and the shell admits **any** nonzero Dirichlet mode at \(k^2\). Write \(\Gamma=\partial D_o\), \(g=\partial_{\nu_o}u_o\), and \(g^-=(g-g\circ S)/2\). Then there is a geometry-dependent odd weight \(W\in L^2(\Gamma)\) with
\[
 \inf_{v\in E(k^2)}\|g^--\partial_{\nu_o}v\|_{L^2(\Gamma)}
 \ \ge\ \frac{|d_z|}{\|W\|_{L^2(\Gamma)}}
              \left(\frac2\pi-\frac{135}{256}\right)>0.                 \tag{1}
\]
Here \(E(k^2)\) is the entire complex Dirichlet eigenspace of the shell, including its zero element. The same lower bound holds with \(g\) in place of \(g^-\). In particular at axial incidence this identifies the odd part of the measured traveling wave as a failing trace, even if each parity has arbitrarily many eigenmodes.

## Choosing the patch

Set \(t=1/k\) and \(L=\pi/(k|d_z|)\). The outer solid must contain a point at a height with \(\operatorname{dist}(z,L\mathbb Z)>t\). Otherwise the entire shell is contained in the closed union of the width-\(2t\) slabs. Enlarge them slightly while keeping disjointness and width less than \(\pi/k\). The vertical Dirichlet inequality contradicts the nonzero shell eigenmode. On a horizontal slice at such a height, a horizontal coordinate maximum on the closed outer solid lies on \(\Gamma\). Thus a relatively open wall patch has heights strictly outside the slabs. Choose a smooth nonnegative density \(\eta\) of integral one supported on this patch. This choice uses the candidate geometry, incidence and frequency alone. [Sharp coordinate-slab energy](../InverseScattering/VerticalSlabEnergy.lean)

For \(x\) in its support put \(b(x)=\sin(kd_z z)/(kd_z)\) and \(q(x)=e^{-ikd'\cdot x'}\operatorname{sgn}(b(x))\), so \(|q|=1\). The physical odd field of the inner solid is
\[
 \frac{u_i(x)-u_i(Sx)}{2ikd_z}=e^{ikd'\cdot x'}b(x)+s(x).
\]
The first-lobe sine bound gives \(|b|\ge 2/(\pi k)\), while \(k|s|\le135/256\) on this patch by the thinness estimate. Its phase-corrected real part therefore exceeds zero with margin \((2/\pi-135/256)/k\).

## Testing arbitrary shell modes

Use the actual outgoing exterior Dirichlet Green function \(G_i\) of the inner solid and define
\[
 W(y)=\frac12\int_\Gamma \eta(x)q(x)
                         [G_i(x,y)-G_i(Sx,y)]\,dS_x .
\]
Simultaneous reflection preserves \(G_i\), making \(W\) odd in \(y\). Its two patch averages lie in \(L^\infty(\Gamma)\) by local integrability of the \(1/|x-y|\) singularity on the smooth surface and separation from the inner wall. For any \(v\in E(k^2)\), the transmission identity is
\[
 \int_\Gamma G_i(x,y)[g(y)-\partial_{\nu_o}v(y)]\,dS_y=u_i(x).
\]
It follows by gluing \(v\) in the shell to the outer physical total in the exterior and applying the inner exterior Green function to the derivative jump. Subtract the same identity at \(Sx\), average, and first take \(v=0\). Then \(W\) annihilates the normal trace of every shell mode. Oddness gives \(\int Wg=\int Wg^-\), and the real-part margin gives \(|\int Wg|\ge |d_z|(2/\pi-135/256)\). In particular \(W\ne0\). Cauchy–Schwarz proves (1). The denominator depends on both walls and the patch. The numerator is about \(0.1093\) at axial incidence. [Green transmission identity and surface averaging](resonant-wall-probe.md)

## Stronger axial margin

At \(d=\pm e_z\) one can choose the patch so that the numerator of (1) is at least \(15/32\). Indeed for *every* offset \(\theta\) the closed outer solid of a resonant shell meets the family of horizontal planes \(kz=\theta\pmod\pi\). Otherwise its compact vertical projection has positive distance from these planes, so all its points lie in disjoint slabs of a common width strictly less than \(\pi/k\). The sharp vertical inequality rules out the shell eigenmode. At a height reached by the solid its horizontal slice has a boundary point on \(\Gamma\). Take \(\theta=\pi/2\) to obtain a wall point with \(|\sin(kz)|=1\). Around it one may choose a patch with \(|z|>1/k\) and \(|\sin(kz)|>255/256\), using \(\pi/2>1\). After normalization to unit patch mass, the traveling odd trace has a separating numerator larger than \((255-135)/256=15/32\). The weight norm still depends on that patch. Even without a thin reference, any axial mirror pair yielding identical far fields must cancel a unit odd incident amplitude at every such antinode wall point. This latter necessary condition imposes no smallness assumption on the scattered field.

The same odd-pair construction works for the [arbitrarily tall references joined by a thin bridge](separated-nodal-screens.md). Use the slabs with \(t=\pi/(5k)\) and the cylinder of radius \(a=1/(4k)\). If the outer solid were entirely in their closed union, a sufficiently small simultaneous enlargement would preserve the strict spectral gap \(2k^2>k^2\) established there, contradicting the shell mode. Some outer wall patch has height strictly outside the slabs and radius strictly beyond the cylinder: choose a horizontal slice with a violating point and maximize its outward horizontal linear functional. The source estimate in that note gives \(|s|<t/\pi\) on this patch for sufficiently small reference thickness. Since \(|b|\ge2t/\pi\), the resulting lower bound in (1) has numerator \(k|d_z|t/\pi=|d_z|/5\). The thickness threshold in this connected multi-layer case depends on the chosen screens and segment.

[ResonantPhaseCoverage](../InverseScattering/ResonantPhaseCoverage.lean) proves the existence of a physical outer-wall antinode given a shell mode. [ThinMirrorTraceProbe](../InverseScattering/ThinMirrorTraceProbe.lean) evaluates the ordinary traveling-wave half difference, subtracts the two Green identities and proves both norm margins. The physical layer representation and the construction of the smooth patch density supply the analytic inputs to these results.
