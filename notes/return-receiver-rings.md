# Fixed southern rings testing the actual returning field

## A nonzero front ring

Use the \(c=1,\ k=6\) axially incident outer-quartic setting, with a fixed positive star margin \(h_0\) on the strictly contained comparison class that avoids the nonnegative axis. Let \(v=\operatorname{Re}(\xi U_C)\) be a mean-zero traveling quadrature on the common north observation ball. Let \(c_*>0\) be a common certified lower bound for \(\int_F |v|\,dS\) on the same chamber's nonzero return set. The [physical phase and propagation calculation](quartic-return-area-benchmark.md) supplies such a bound. The [southern cap geometry](quartic-visible-return.md) puts \(F\) in the part of \(\partial I\) below \(z=-19/36\), of area less than \(A_*=23\pi/36\).

Suppose the global bound is \(|U_C|\le M_0\), and the [boundary decay estimate](return-wall-clearance.md) gives, uniformly for all candidates,
\[
 |U_C(x)|\le M_1\left(4\,\operatorname{dist}(x,\partial C)/R_*\right)^\mu
 \quad (x\notin\overline C,\ \operatorname{dist}(x,\partial C)\le R_*),
 \qquad \mu,R_*,M_1>0 .
\]
Define
\[
 d_*=\tfrac14 R_*\,\min\{1,c_* /(2A_*M_1)\}^{1/\mu},\qquad
 \ell=\min\{d_*/4,\,c_*d_*/(32 A_* e^{k d_*/2}M_0)\}.
\]
Parametrize one fixed half-meridian of the auxiliary wall from its south pole up to the latitude \(z=-19/36\) by arclength. Divide it into equal intervals of length at most \(\ell\); use the midpoint of each as a test site and rotate it around the axis. This specifies finitely many nondegenerate circles using only the test solid and uniform bounds.

**Every matching candidate has at least one of these circles entirely in the return portion \(F\), a distance at least \(3d_*/4\) from its boundary, with \(|v|\ge c_* /(4 A_*)\) on the entire circle.** These are interior comparison-field constraints at the original incident wave. The prescribed experimental data are still just the exterior far field. Which test circle works can depend on the candidate.

Indeed there is \(p\in F\) with \(|v(p)|>c_* /(2A_*)\) by the integrated lower bound. The boundary decay forces \(\operatorname{dist}(p,\partial C)\ge d_*\). Rotate \(p\) into the chosen half-meridian using axial invariance of the field, candidate, and north chamber. At each real point within distance \(d_*/4\) of \(p\) the four-ball of radius \(d_*/2\) is source-free for the harmonic function \(w(x,t)=e^{kt}v(x)\). The harmonic mean-value identity for a directional derivative and the divergence theorem give
\[
     |\partial_e w(x,0)|\le
     \frac{|\partial B^4_{d_*/2}|}{|B^4_{d_*/2}|}
                    e^{k d_*/2} M_0
       =8 e^{k d_*/2} M_0/d_*
\]
for every spatial unit direction \(e\). Travel along the half-meridian from \(p\) to the closest grid midpoint, over arclength at most \(\ell\). The real quadrature changes by at most \(c_* /(4A_*)\). Every point of this arc has positive clearance, is in the same physical exterior, and is on the wall of the same chamber. For the last assertion, the smooth auxiliary wall has a connected interior collar along the compact arc disjoint from \(\overline C\); its interior side joins the local north-chamber side at \(p\). This applies also when \(p\) is the south pole. Rotation of the chosen midpoint proves the result.

This finite test retains the candidate's *actual* boundary distance and one signed physical quadrature. A contradiction would still require excluding all prescribed rings for every remaining candidate, for example through an independent field bound on each geometrically reachable ring. The number of sites can be extremely large for the explicit cone-chain lower bound.

## Testing the rings by continuation from infinity

One can also prescribe a finite set of **straight paths to the test rings from the measured exterior**. Let the axial weak star center be \(b=-he_3\), \(\sqrt c<h<h_D\). Mesh the closed depth interval so that each \(h\) has a mesh depth \(h_g\ge h\) with \(h_g-h\le d_*/4\), and put \(b_g=-h_ge_3\). For every meridian grid midpoint \(p_j\) above and mesh center \(b_g\), prescribe the tube
\[
        \bigcup_{\sigma\ge1}
        B_{\sigma d_*/2}\big(b_g+\sigma(p_j-b_g)\big).
\]
All radii and center lines are known before choosing a comparison. At least one tube is entirely in its true physical exterior, meets the large real exterior where its field agrees with the reference, and ends at a point with \(|v(p_j)|\ge c_* /(4A_*)\). The same statement holds on rotating the tube and site by any angle about the axis.

In fact the successful earlier midpoint has distance at least \(3d_*/4\) from \(\overline C\). For any \(x\notin\overline C\) and \(\sigma\ge1\), if \(b+\sigma(x-b)\) belonged to \(\overline C\), the segment back to the weak center would put \(x\) in \(\overline C\). Thus dilating the whole open ball \(B_{3d_*/4}(p_j)\) by this factor about \(b\) preserves its clearance from the obstacle in the sense that the resulting open ball stays in the complement. Moving the center of dilation from \(b\) to \(b_g\) shifts the ball center by at most \((\sigma-1)d_*/4\). The prescribed radius \(\sigma d_*/2\) fits inside the dilated ball at every \(\sigma\). Since \(p_j\) has positive cylindrical radius, its ray goes to spatial infinity. This proves tube access. It makes no claim that the reference itself is absent from the tube.

The reference's exterior total therefore supplies a test on each prescribed ray by analytic continuation of its germ starting sufficiently far out. Along a successful tube that continuation exists and is the actual candidate field, by uniqueness on successive overlapping balls. A certified singularity of the continued germ, or an endpoint value strictly below the threshold, excludes that tube as a witness. These are conditional tests on the given data; evaluating or obstructing every ray on the finite list is a further problem. Using the whole complex modulus below threshold suffices without knowing the phase. A bound for the chosen signed quadrature also suffices if its phase has been identified.

## A second, zero-valued ring on the same ray

Discard mesh pairs for which the test midpoint \(p_j\) is outside the open front cap as seen from \(b_g\). The successful pair survives. The [strict nesting of the visible caps in depth](quartic-visible-return.md) gives \(\mathcal F_h\subseteq\mathcal F_{h_g}\), since the mesh depth was rounded upward. Thus \(p_j\in F\subseteq\mathcal F_h\) is a transverse front intersection for the *known* ray from \(b_g\) through \(p_j\). Strict convexity and boundedness of the smooth \(I\) give a second, transverse rear intersection \(p'_j=b_g+\sigma'(p_j-b_g)\), \(\sigma'>1\). On the open interval between the two sites the ray lies in \(I\). This entire segment stays in the physical exterior by the tube test. Its interior is therefore in the same connected component \(W\) as the interior side at \(p_j\).

The rear normal product \(\nu_I(p'_j)\cdot(p'_j-b_g)\) is strictly positive: the ray passes through the open convex solid and the tangent plane at its exit supports that solid. Hence the rear point is outside \(\overline{\mathcal F_{h_g}}\). It is on \(\partial W\cap\partial I\cap X_C\), and every nonzero value there belongs to \(F\subseteq\mathcal F_{h_g}\). **Consequently \(U_C(p'_j)=0\)** as a complex value. The same argument applies on a neighborhood of \(p'_j\) in the smooth wall: its rear margin and physical clearance are strict and its connected interior collar belongs to \(W\). Rotating gives an open zero band about the rear ring. Both rings have positive radius because \(p_j\) does and \(\sigma'>1\).

The finite list now has an additional test at a prescribed point encountered *before* the returning midpoint when continuing from infinity. At least one ray must give a regular continuation, a complex Dirichlet zero on its computed rear band, and a nonzero quadrature at its front midpoint. Certifying a nonzero continued value at the rear site, or a nonzero derivative along the auxiliary meridian there, would reject that ray independently of how small the guaranteed front amplitude is. Some rear bands may be in the previously known north nodal cap; an untested point of such a cap supplies no exclusion on its own.

For computation the required value is a continuation of the **exterior germ along the tube**. Substituting a point of \(I\) directly in the reference obstacle's real single-layer formula instead gives the zero extension into the outer reference. Indeed extending its physical total by zero across the sound-soft boundary gives a distribution with \((\Delta+k^2)U^0=(\partial_\nu U)\,\delta_{\partial D}\); the vanished Dirichlet trace removes the double-layer source. The incident wave minus the outgoing single layer has the same distributional source and radiation condition. Their difference is an entire outgoing homogeneous solution and is zero. Thus this numerical shortcut would return zero throughout the interior, including at the required nonzero front ring.

The native Danus cold review verifies the paired-ring test under the stated amplitude and Hölder bounds. In particular it checks that the upward rounding of the depth preserves front visibility and that the rear band is a Dirichlet zero of the full physical complex field. [Signed fact](../experiments/danus/signed-runs/paired-return-rings/f1bd15037ab9d972.md) · [Verification report](../experiments/danus/signed-runs/paired-return-rings/verification.json) · [Receipt](../experiments/danus/signed-runs/paired-return-rings/receipt.json)
