# A Laurent meridian converts axial width into an all-frequency test

Fix real \(A>B>0\) and \(C>0\) with \(3C<A-B\). Use the signed real meridian
\[
 w=e^{i\theta},\qquad L(w)=Aw+B/w+Cw^3,\qquad M(w)=L(1/w),
 \qquad z=(L+M)/2,\quad \rho=(L-M)/(2i).
\]
Rotating the upper half of this curve defines a smooth compact sound-soft body \(O\) with connected exterior. Its wall is real analytic and has an algebraic meridian. It is invariant under axial rotations and equatorial reflection. Set
\[
 s_*^2=\frac{A+\sqrt{A^2+12BC}}{2B},\qquad
 H_*=\frac A{s_*}+Bs_*+\frac C{s_*^3}.
\]
For any smooth sound-soft comparison with connected exterior, a match of the full complex far fields for one common plane wave at any \(k>0\) requires
\[
                  \max_{\overline D}z\ge H_*,
                 \qquad \min_{\overline D}z\le-H_* .
\]
In particular its axial width must be at least \(2H_*\). The argument applies to strictly nested shells of arbitrary multiplicity, including comparisons whose diameters are comparable to that of the reference. The reference is nonspheroidal for \(C>0\).

## The physical wall and one clear path

On the unit circle the parametrization is real, with
\[
 z=(A+B)\cos\theta+C\cos3\theta,\qquad
 \rho=\sin\theta\,\bigl(A-B-C+4C\cos^2\theta\bigr).
\]
The latter is positive for \(0<\theta<\pi\). Also
\[
 z'=-\sin\theta\,\bigl(A+B+3C(4\cos^2\theta-1)\bigr)<0
 \qquad (0<\theta<\pi).
\]
The derivative of \(\rho\) is nonzero at the two poles. There \(z\) is an even analytic function of the signed transverse variable by reflection and the analytic inverse function theorem. Rotation thus gives regular analytic poles. The projection is filled between the two meridian arcs. Laurent elimination gives a polynomial relation for the real meridian. One may make it a polynomial in \((\rho^2,z)\) by multiplying the relation in \((\rho,z)\) by its reflection. [Algebraic meridians and normalized curves](algebraic-meridian-monodromy.md)

Put \(w=s\ge1\). Both \(L(s)\) and \(M(s)\) are real. The function \(L(s)\) increases from \(A+B+C\), and
\[
 M(s)=A/s+Bs+C/s^3
\]
has its unique minimum at \(s_*>1\), by differentiating and solving \(Bs^4-As^2-3C=0\). Thus \(L,M\ge H_*\) along the entire real path. Suppose the comparison has \(\max_{\overline D}z<H_*\). Its filled meridian carrier \(K\), obtained by joining the two conjugate meridian coordinates of every source by a vertical segment, lies strictly to the left of this path in both endpoint coordinates.

Indeed the comparison's axial outgoing germ \(H(Z)=e^{-ikZ}u_D^{\rm sc}(0,Z)\) is single-valued outside \(K\), by the physical single-layer formula with cuts on those source intervals, and is \(O(1/Z)\) at infinity. At a putative match this is also the axial germ of the rotation average of the reference scattered field. The rotation average remains outgoing and has zero total Dirichlet trace on the reference wall. On the upper axial approach from real infinity to the reference tip \(z=A+B+C\), the two endpoint coordinates stay right of \(K\). The [axial Cauchy representation](axial-singularity-carrier.md#a-contour-representation-adapted-to-the-path) therefore starts from the actual averaged solution and continues to a nodal meridian germ near \(w=1\):
\[
 e^{ikd_z z}J_0(k|d_\perp|\rho)
  + \frac{1}{2\pi i}\int_{\partial N}
        H(a)e^{ika}\frac{e^{ik r_a}}{r_a}\,da=0,
 \qquad r_a^2=(L-a)(M-a).
\]
Here \(N\) is a compact contour neighborhood of \(K\) whose boundary has positive clearance from both endpoint paths. The germ at \(w=1\) vanishes by its nearby real meridian arc even though the tip itself is on the axis. The distance roots can be continued jointly for all contour sources along the positive real \(s\)-path. Only axial data of the comparison were used to construct the contour, so its shape and its physical density need not be rotationally invariant.

At complex infinity, \(L(w)\sim Cw^3\) and \(M(w)\sim Bw\), uniformly in argument. Both stay far from every contour point on any sufficiently large circular arc and radial tail. The contour roots satisfy \(c_1|w|^2\le |r_a|\le c_2|w|^2\) on either sheet. The continued scattered term is thus \(O(|w|^{-2}e^{C_1 k|w|^2})\). For axial incidence choose a terminal ray with argument \(-\operatorname{sgn}(d_z)\pi/6\), joining it to the positive real ray on a sufficiently large circle. The leading term of \(z\) gives growth \(e^{(kC/2+o(1))|w|^3}\) of the incident modulus. For nonaxial incidence keep \(w=s\to+\infty\). Then \(z\) is real and \(\rho\) is purely imaginary with \(|\rho|\sim Cs^3/2\). The cylindrical average \(J_0(k|d_\perp|\rho)\) equals the positive average of \(e^{k|d_\perp||\rho|\cos\phi}\). Integration on a fixed interval with \(\cos\phi\ge1/2\) gives growth at least \(c_3 e^{c_4 s^3}\), with \(c_4>0\) for this direction and frequency. In both cases the normalized scattered term tends to zero relative to the incident term, contradicting the zero trace. Reflecting the whole test gives the lower bound at the negative end. [Contour clearance and growth for both root sheets](lemniscate-focal-test.md#comparing-the-outgoing-and-incident-fields)

The reference is not a spheroid. With \(x=\cos\theta\), both \(z^2\) and \(\rho^2\) are cubic polynomials in \(x^2\), with leading coefficients \(16C^2\) and \(-16C^2\). An elliptical equation \(z^2/a^2+\rho^2/b^2=1\) would thus imply \(a=b\). But \(|L(e^{i\theta})|^2\) is not constant because its \(\cos4\theta\) coefficient is \(2BC\ne0\).

## One thick-shell example and one obstruction to universal accessibility

Take \(A=2\), \(B=1\), \(C=1/100\), and denote the filled meridian by \(U\). It is strictly convex. The signed curvature numerator of the unperturbed ellipse is \(A^2-B^2=3\). The perturbation changes it in absolute value by at most
\[
                     12C(A+B)+27C^2<3,
\]
using the bounds \(3C\) and \(9C\) on the added first and second derivatives. Therefore the meridian curvature stays positive. Since \(z'<0\) in the upper arc, the radius as a function of height is strictly concave. Its outward normal has positive radial component away from the poles, so the hoop curvature of the rotated body is positive there. At the regular poles the two principal curvatures agree with the meridian curvature.

A comparison obtained by scaling \(O\) by \(9/10\) about zero is strictly enclosed. Its positive axial support is \((9/10)(A+B+C)<2\sqrt{AB}\le H_*\). Thus this pair of distinct strictly convex nonellipsoidal obstacles is separated at every frequency and every direction. The same criterion applies to arbitrary other enclosed shapes of this axial height.

For the same reference, a different strictly smaller carrier blocks **every** characteristic escape path on the normalized algebraic meridian. Let \(K\) be the filled projected meridian of the \(49/50\) homothetic copy, and set \(s_0=\sqrt{A/B}=\sqrt2\). On the whole circle \(|w|=s_0\),
\[
 M(s_0e^{i\theta})=2\sqrt{AB}\cos\theta+C s_0^{-3}e^{-3i\theta}.
\]
Its image lies in the rectangle \(|\operatorname{Re}M|\le57/20,\ |\operatorname{Im}M|\le1/100\). This rectangle lies strictly inside \(K\). After scaling by \(50/49\), adding a disk of radius \(1/50\) at any point keeps it in the unperturbed ellipse with semiaxes \(3,1\), since the resulting absolute coordinates are less than \(2.93,0.031\), respectively. The actual meridian moves by at most \(C=1/100\) through the homotopy from that ellipse to \(U\). Winding number about every point of the rescaled rectangle is therefore unchanged and equal to one. The reciprocal circle \(|w|=s_0^{-1}\) likewise satisfies \(L(w)\in K\). Consequently on the parameter sphere the component where both endpoints avoid \(K\) and which meets the physical circle cannot reach \(w=0\) or \(w=\infty\), the only poles.

This barrier also applies to the compact normalization of the image curve. The rational parametrization induces a finite map from the parameter sphere onto that normalization. An alleged path in the open avoidance set from the physical germ towards a pole can detour around the finitely many branch values, then lift starting at a unit-circle parameter. Its terminal approach must lift towards a pole of one of the two Laurent functions. The two blocking circles make this impossible. The example refutes an unconditional accessibility statement for strictly nested algebraic meridians. It concerns the fixed-carrier continuation method and gives no matching far-field example.

The rectangle estimate also places each separator image at distance at least \(49/5000\) from the boundary of \(K\). Before rescaling back, the open disk of radius \(1/50\) about each rectangle point lies in the original ellipse, and the boundary displacement is at most \(1/100\). Thus an inward erosion of the carrier by at most \(49/5000\), retaining its new boundary, still contains both separator images. A deeper continuation of the axial germ may have a smaller carrier. [Explicit bounds in Lean](../InverseScattering/LaurentMeridianWidth.lean) · [Analytic carrier shrinkage](analytic-axial-carrier-collar.md)
