# A single measured amplitude can bound the outer Neumann mismatch

Let \(D\Subset O\) be smooth coaxial sound-soft solids with connected exteriors. Suppose that the outer wall is connected and real analytic and that its complex meridian admits an [odd-winding loop](complex-wall-loop-radiation.md) for every inner source. Fix a positive wavenumber and one real axial standing incident field \(p=\cos(kz)\) or \(p=\sin(kz)\). Denote the physical far fields by \(A_D,A_O\), the physical outer Neumann trace by \(g_O\), and the space of outer normal traces of complex shell Dirichlet eigenfunctions at \(k^2\) by \(T\). No assumption on shell multiplicity is needed. Put
\[
 \delta=\operatorname{dist}_{L^2(\partial O)}(g_O,T),\qquad
 (\mathcal C A)(\omega)=\overline{A(-\omega)} .
\]

There are constants \(C>0\) and an integer \(N\ge1\) such that, for \(0\le\delta\le1\),
\[
           \|A_O+\mathcal C A_O\|_{L^\infty(S^2)}
                        \le C\delta^{1/2^N}.                       \tag{1}
\]
Consequently a nonzero signature at just one pair of opposite receivers gives a positive distance. For normalized units a lower bound valid at every residual is \(\min\{1,(|A_O(\omega)+\overline{A_O(-\omega)}|/C)^{2^N}\}\). The exponent and the prefactor require bounds on the complex continuation and on the direct problems. Neither is a universal numerical constant.

## Propagation around the loop

Use the physical inner layer \(h=p-S_D^+g_D\). On a compact ordinary outer meridian arc \(J\) of positive cylindrical radius containing the base of the loop,
\[
                          \sup_J |h|\le C_0\delta .
\]
Indeed, for each \(p_0\in J\), orbit averaging the inner outgoing Green function gives an \(L^2(\partial O)\) testing kernel for \(h(p_0)\). Its norm is bounded uniformly on this arc. In a tubular neighborhood the logarithmic bound for the free kernel has uniform constants since the radius stays positive and the meridian is embedded. Away from the orbit the kernel is smooth. The identity holds against the residual from every trial shell mode. Taking the infimum proves the estimate. [Orbit kernel and signed interface source](local-neumann-trace-distance.md#direct-point-evaluation-away-from-the-axis)

Choose chart neighborhoods whose closures avoid all the squared-distance zeros for \(y\in\partial D\), shrinking the neighborhoods if necessary. On either lifted sheet the analytic layer and the standing incidence have a finite common bound \(M\ge1\) there. For example, if \(m\le |Q_y|\le L^2\), then the absolute kernel is at most \(e^{kL}/(4\pi\sqrt m)\) and the layer bound follows from \(\|g_D\|_{L^1}\). Use such neighborhoods also along the real meridian. Real separation gives positive clearance on finitely many complex neighborhoods covering it. At an axial pole use the analytic meridian extended by signed radius. The physical layer is rotationally invariant and has an analytic restriction through this chart.

Here is a quantitative version of the identity theorem needed at the base. Suppose \(|h|\le M\) on a disk of radius \(r\) with \(|h|\le e\le M\) on a real diameter. On each half disk the two-constants bound gives \(|h(z)|\le M(e/M)^{\omega(z)}\), where \(\omega\) is the harmonic measure of the diameter. On the upper half disk
\[
 \omega(z)=1-\frac{2}{\pi}\arg\frac{r+z}{r-z}.
\]
For \(|z|\le r/4\) the absolute argument is at most \(2\arctan(1/4)<\pi/4\). Reflection treats the lower half disk. Thus \(|h|\le\sqrt{Me}\) on the initial complex subdisk. Zero residual follows also by analytic identity. For the next step, bounds \(e_j,M\) on concentric disks of radii \(a,4a\) yield \(\sqrt{Me_j}\) on the disk of radius \(2a\) by Hadamard's three-circles theorem. This contains the disk of radius \(a\) centered at any shift of at most \(a\). At chart changes take a smaller subdisk contained in the overlap before starting the next chain. A compact path has a finite such subdivision. After \(N\) square-root steps the bound is \(M(e/M)^{2^{-N}}\). [Three-circles estimate and conditional stability](https://doi.org/10.1007/s10543-020-00802-7)

Along the odd loop the return germ is \(h_{\rm ret}=p+S_D^-g_D\). Propagate both this germ and the original physical restriction along the real meridian. A finite cover of the compact real meridian bounds both traces everywhere by \(C_1\delta^{1/2^N}\) for some common \(N\). In doing this cover a finite set of arcs by disks, not just their centers. Rotation gives the whole real wall estimate. Conjugation on the real wall gives
\[
                 h_{\rm ret}-\overline h
                           =2S_D^-\operatorname{Re}g_D .
\]
Complex conjugation is used only after returning to the real wall. Its conjugate gives the same bound there for the outgoing layer \(2S_D^+\operatorname{Re}g_D\).

## From a real density to the measured outer far field

For the outgoing Dirichlet solution of the fixed outer obstacle with value \(b\), the far field at \(\omega\) is a boundary pairing of \(b\) with the smooth physical total normal derivative for reciprocal incidence \(-\omega\), up to the fixed factor \(1/(4\pi)\) and sign. This follows by Green's identity; the unknown Neumann derivative cancels against the reciprocal total field's zero Dirichlet trace. The reciprocal trace norms are bounded over the compact observation sphere. Hence the far-field supremum is bounded by \(C_O\|b\|_{L^2(\partial O)}\). Applied to the preceding outgoing layer this bounds \(\|A_D+\mathcal C A_D\|_\infty\), since \(A_D=-(4\pi)^{-1}\int e^{-ik\omega\cdot y}g_D(y)\,dS_y\). Smoothness suffices here even though propagation gave only a bound in the supremum norm.

To transfer to the measured outer amplitude, the exterior difference has Dirichlet value \(h=A_D^{\rm wall}(g_O-t)\) for every \(t\in T\), with \(A_D^{\rm wall}\) the interface Green single layer. It is bounded on \(L^2(\partial O)\): the weak singularity \(1/|x-y|\) has uniformly bounded surface integrals in each variable, and the separated correction is smooth. Taking the infimum and using the reciprocal estimate once more gives \(\|A_O-A_D\|_\infty\le C_2\delta\). The triangle inequality proves (1). Constants are uniform on any family with a common finite chart chain, uniform complex clearance and kernel bounds, bounded physical density norms, and bounded real orbit, interface and reciprocal operator norms. Compact frequency intervals for one fixed pair satisfy these requirements. The constants may deteriorate sharply when the paths approach a source cone.

## One axial incidence with mirror symmetry

Use the reflection center as origin and write \(P(\omega)\) for the measured traveling-wave far field and \(J\omega=(\omega_x,\omega_y,-\omega_z)\). For two bodies each preserving the reflection, the standing-wave amplitudes are
\[
       E=(P+P\circ J)/2,\qquad H=(P-P\circ J)/(2i).
\]
Axial symmetry identifies evaluation at \(-\omega\) with evaluation at \(J\omega\). Thus \(E+\mathcal C E=2\operatorname{Re}E\) and \(H+\mathcal C H=2i\operatorname{Im}H\). Together these two signatures vanish precisely when \(\operatorname{Re} P\equiv0\). In particular, a single receiver with \(\operatorname{Re}P(\omega)\ne0\) excludes a matching inner under the loop hypothesis. Quantitatively \(\operatorname{Re}P=\operatorname{Re}E-\operatorname{Im}H\), so the maximum of the two signatures at this angle is at least \(|\operatorname{Re}P(\omega)|\). Orthogonal parity projection then bounds the traveling-wave Neumann distance below by the distance in the detected parity. Translating the coordinate origin can change the measured phase; the reflection-centered convention is part of the test.

For every mirror-symmetric solid of revolution at least one receiver has \(\operatorname{Re}P(\omega)\ne0\). Otherwise both standing real densities would be nonradiating, contradicting the [opposed-atom projection theorem](opposed-atomic-projection.md#an-unconditional-radiation-rank-requirement-at-a-nested-match). Thus, given the loop, a fixed obstacle never has an exceptional frequency when the full aperture is available. On a compact positive frequency interval the supremum signature has a positive minimum by continuity. Even a finite receiver set suffices on that interval: choose a nonzero receiver at each frequency, keep it on a small frequency neighborhood and take a finite subcover.

For a *prescribed* single receiver \(\omega\) there can instead be isolated blind frequencies. For a fixed outer solid, \(f(k)=\operatorname{Re}P(k,\omega)\) is real analytic for \(k>0\). At zero frequency the unit incident wave has electrostatic scattered amplitude equal to a negative multiple of the positive Newtonian capacity, independent of receiver. Hence \(f\) is nontrivial and its positive zeros are locally finite. On a compact band \(I\) with nonempty finite zero set \(Z\) in that band, Taylor expansion at those zeros gives \(|f(k)|\ge c\operatorname{dist}(k,Z)^m\), with \(m\) the largest order of vanishing there. If \(Z\) is empty the signature has a positive minimum instead. For fixed geometry (or a family with the uniform bounds above), (1) gives a positive trace distance away from these finitely many frequencies, with a power lower bound as they are approached. The receiver zeros depend only on the outer body. A zero at one angle requests another receiver or a separate test. At a blind frequency another receiver always detects a nonzero real part for this mirror geometry. [Combined-field analyticity](relative-factorization.md#a-bounded-interface-operator-at-resonance) · [Static capacity normalization](axial-capacity-without-clearance.md)

## A positive numerator without mirror symmetry

Use the same axial loop with the traveling wave itself, \(I=e^{ikz}\), without splitting it into standing waves. The original and returned germs now obey
\[
 \tfrac12 (h+h_{\rm ret})=I-i\frac{S_D^+-S_D^-}{2i}g_D
                     = I+\frac{ik}{4\pi}H_{A_D}.
\]
Thus the same disk propagation and far-field transfer give
\[
        \sup_{x\in\partial O}
        \left|e^{ikz}+\frac{ik}{4\pi}H_{A_O}(x)\right|
                     \le C\delta^{1/2^N}\qquad (0\le\delta\le1),
\]
where now \(\delta\) uses the traveling outer Neumann trace. In the transfer use \(\|H_{A_O-A_D}\|_{L^\infty(\mathbb R^3)}\le4\pi\|A_O-A_D\|_\infty\). The left side is strictly positive at **every** positive frequency by the [corrected traveling-wave theorem](opposed-atomic-projection.md). It is computed with the specified outer wall and a single measured far-field pattern. Over a compact positive band for fixed walls the left side has a positive minimum, hence so does the actual trace distance. The existence statement requires no singular value or phase-gap hypothesis. An explicit numerical bound would also require certified continuation and direct-problem constants.

[WallObservationPropagation](../InverseScattering/WallObservationPropagation.lean) proves three-circles bounds on actual shifted complex disks, their iteration under compatible changes of germ, and the scalar implication from a terminal observation to an initial lower bound. The initial half-disk harmonic-measure estimate and the PDE boundary operators above are paper arguments.
