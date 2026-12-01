# A full three-dimensional annular threshold for a strictly nested match

Let \(D_i\Subset D_o\) be distinct bounded smooth sound-soft obstacles with connected exteriors. Suppose for some center \(c\) and radii \(0<a<R\) that
\[
                 B_a(c)\subset D_i,\qquad D_o\subset B_R(c).
\]
No rotation, reflection or convexity of either obstacle is required. Write \(F(x)=x-\arctan x\), and let \(x_t\) be the unique positive solution of
\[
                 F(x_t)-F(t x_t)=\pi,\qquad t=a/R .
\]
For one traveling plane wave in any real unit direction, equality of the full complex far fields requires
\[
                           kR>x_t.                                  \tag{1}
\]
The center and radii may be chosen from known geometric bounds. In particular, if the known inscribed and circumscribed balls have different centers, one may keep the inscribed center and use the circumscribed radius plus the center separation.

## The exact full shell comparison

At a match the physical total of the inner obstacle vanishes on both walls, by Rellich and continuation in the connected exterior of \(D_o\). On any connected component \(W\) of \(D_o\setminus\overline D_i\), its two real quadratures are independent. A real relation in \(W\) would continue to the whole connected exterior of \(D_i\) and contradict the two recurrent incident phases on a far ray. The boundary of \(W\) lies on the two walls, so both quadratures vanish continuously there. Positive and negative value truncations then put the restrictions in \(H^1_0(W)\), giving Dirichlet modes at \(k^2\). This uses connectedness of the physical inner exterior for independence and the individual component \(W\) for the eigenvalue argument. The ground state on \(W\) is simple, so \(k^2>\lambda_1(W)\) and the ground state adds a third independent trial. Extension by zero to the concentric annulus \(\mathcal A=B_R(c)\setminus\overline{B_a(c)}\) gives \(\lambda_3(\mathcal A)\le k^2\), counting the full three-dimensional multiplicities. [Physical discrepancy modes and the third-level argument](physical-current-trapping.md#what-the-trapped-region-must-contain-at-a-multiple-resonance)

For the spherical harmonic of degree \(\ell\), set \(w(r)=r u_\ell(r)\). The separated one-dimensional operator on \((a,R)\) is \(-d^2/dr^2+\ell(\ell+1)/r^2\) with two Dirichlet endpoints. The constant-harmonic sector has eigenfrequencies \(j\pi/(R-a)\), \(j\ge1\). For \(\ell=1\), a complex fundamental solution of the reduced radial equation is
\[
                 W_1(r)=e^{ikr}\bigl(1+i/(kr)\bigr).
\]
Direct differentiation gives \(W_1''+(k^2-2/r^2)W_1=0\) and \(\operatorname{Im}(\overline W_1 W_1')=k\), so its real and imaginary parts give a basis. Its phase is \(kr+\pi/2-\arctan(kr)\). The two Dirichlet endpoints therefore require a phase increase that is an integer multiple of \(\pi\), with the first root given by \(F(kR)-F(ka)=\pi\). This phase is strictly increasing from zero to infinity in \(k>0\), since \(F'(x)=x^2/(1+x^2)\) is positive and increasing for \(x>0\). Its first root lies strictly between \(\pi/(R-a)\) and \(3\pi/[2(R-a)]\), because the arctangent difference is positive and less than \(\pi/2\). Hence this first \(\ell=1\) level lies above the \(\ell=0\) ground state and below the second \(\ell=0\) level. All \(\ell\ge2\) first levels are strictly higher by the positive difference of centrifugal potentials. The degree-one angular multiplicity is three, so \(\lambda_2(\mathcal A)=\lambda_3(\mathcal A)=\lambda_4(\mathcal A)=x_t^2/R^2\).

If \(W\ne\mathcal A\), the annulus has a nonempty open subset outside \(W\). Indeed, if \(W\) were dense in \(\mathcal A\), no point of either wall could lie inside \(\mathcal A\): near such a point, smoothness supplies an open side in \(\mathcal A\) lying outside \(\overline D_o\) or inside \(D_i\), respectively. Density would then give \(\mathcal A\subset D_o\setminus\overline D_i\), and connectedness of the annulus would give \(W=\mathcal A\). If \(k^2=\lambda_3(\mathcal A)\), choose a nonzero zero-extended vector in the three-dimensional trial space orthogonal to the annulus ground state. Its annulus Rayleigh quotient is at most \(k^2=\lambda_2(\mathcal A)\), so it attains equality and is an annulus eigenfunction. Since it vanishes on the omitted open set, unique continuation gives a contradiction.

If \(W=\mathcal A\), the inclusions force both obstacles to be the corresponding concentric balls. At the tested frequency the shell eigenspace lies purely in angular degree one. A matched total would therefore have zero spherical average for every \(r\in(a,R)\). Around \(c\) the incoming plane wave has spherical average \(e^{ikd\cdot c}\sin(kr)/(kr)\), whereas the average of the outgoing correction is a multiple of \(e^{ikr}/r\). Their sum cannot vanish on an open radial interval since the incident average has a nonzero incoming exponential coefficient. This excludes equality in (1) even for the exact concentric pair and avoids any assumption about general spherical comparison uniqueness.

## Explicit improvement for every positive core

Let \(\alpha\) be the first positive zero of the spherical Bessel function \(j_1\), equivalently the positive solution \(F(\alpha)=\pi\). Since \(F(t x_t)>0\), we have \(x_t>\alpha\). Also
\[
 x_t-\alpha > F(x_t)-F(\alpha)=F(t x_t)
        \ge F(t\alpha)
        \ge \frac{(t\alpha)^3}{3(1+(t\alpha)^2)} .
\]
The strict first inequality uses \(F'<1\) between \(\alpha\) and \(x_t\). The last uses \(F(y)=\int_0^y u^2/(1+u^2)\,du\) and \(1+u^2\le1+y^2\). Thus a geometry-only necessary test, requiring no root solve for \(t>0\), is
\[
 kR>\max\!\left\{\frac{\pi}{1-t},\
                 \alpha+\frac{(t\alpha)^3}{3(1+(t\alpha)^2)}\right\}.
\]
The first entry is the radial-width bound, while the second raises the full ball threshold for every positive centered core. The exact annular root is strictly larger than both entries. These are spectral exclusion thresholds for physical plane waves, including the concentric equality test. They do not assert a match or sharpness among physical experiments above the threshold.

The exact change at a small core is
\[
 x_t=\alpha+\frac{\alpha(1+\alpha^2)}{3}\,t^3+o(t^3)
 \quad\text{as }t\downarrow0 .
\]
Indeed \(x_t\) stays bounded by the phase bracket above and tends to \(\alpha\) by uniqueness of its limiting root. The integral formula for \(F\) sandwiches \(F(y)/y^3\) between \(1/[3(1+y^2)]\) and \(1/3\). Therefore \(F(t x_t)/t^3\to\alpha^3/3\). Divide the defining equation \(F(x_t)-F(\alpha)=F(t x_t)\) by \(x_t-\alpha\) and use \(F'(\alpha)=\alpha^2/(1+\alpha^2)\) to get the stated asymptotic.

When \(a/R=1/3\), one explicit excluded band is \(kR\le26/5\). At \(x=26/5\),
\[
 F(x)-F(x/3)=\frac{52}{15}-\arctan\!\left(\frac{260}{751}\right)
 \le\frac{52}{15}-\frac{260}{751}
                 +\frac13\!\left(\frac{260}{751}\right)^3
 <\frac{157}{50}<\pi .
\]
The arctangent difference uses its addition identity on positive arguments, and \(\arctan y\ge y-y^3/3\) follows by integrating \(1/(1+u^2)\ge1-u^2\) from zero. For example, take two centered triaxial ellipsoids with inner semiaxes \((R/3,2R/5,R/2)\) and outer semiaxes \((3R/4,4R/5,R)\). They are strictly nested even if their frames are rotated independently. This explicit interval extends beyond both the universal ball threshold and the radial-width threshold \(3\pi/2\) for the chosen core.

[FullAnnularThreshold.lean](../InverseScattering/FullAnnularThreshold.lean) checks the radial phase derivative and monotonicity, the integral cubic bounds and root gap, and the rational \(26/5\) phase test. The spectral identification and physical equality case are proved above. [DevCloud axiom audit](../experiments/devcloud/20261201T204049Z-9959a976/lean-target-axioms.log)
