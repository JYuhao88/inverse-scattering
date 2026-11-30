# A lifted pressure identity for the physical odd standing field

Let \(D_i\Subset D_o\) be smooth bounded sound-soft obstacles with connected exteriors. Assume both are invariant under reflection through \(z=0\). Fix axial plane-wave incidence \(e^{ikz}\), \(k>0\). Equality of the full far fields gives equality of the total fields on the outer exterior. Applying the reflection to this equality gives a common odd standing field in the shell \(\Omega=D_o\setminus\overline D_i\). Denote it by \(O\), with incident part \(\sin(kz)\), and denote its physical outward obstacle normal trace on each wall by \(g_D\). The two real odd quadratures are linearly independent even on any open subset of the shell, by exterior unique continuation and the standing-wave independence argument. Rotational symmetry about the physical axis is unnecessary for the lift. [Standing modes at a match](uniqueness.md#axial-incidence-with-a-common-mirror-plane) · [Physical shell gluing](shell-matching.md)

## From the odd field to five dimensions

Write \(x=(x_T,z)\) with \(x_T\in\mathbb R^2\), put \(Y\in\mathbb R^3\), and set
\[
 \widehat\Omega=\{(x_T,Y):(x_T,|Y|)\in\Omega\},\qquad
 W(x_T,Y)=\frac{O(x_T,|Y|)}{|Y|}.
\]
Away from \(|Y|=0\) the radial identity
\[
 (\partial_z^2+2z^{-1}\partial_z)(O/z)=z^{-1}\partial_z^2O
\]
gives \((\Delta_5+k^2)W=0\). At an equatorial wall point the normal has zero \(z\) component by reflection. The wall can be represented by a smooth graph in one transverse direction with the \(z\) coordinate unchanged. The graph is even in \(z\). Straightening it in this transverse direction gives the local odd quotient of a smooth function on a fixed side of the graph. The quotient is smooth and even in \(z\) by division in the odd variable, and replacing \(z\) by \(|Y|\) preserves smoothness. This last assertion follows by using the even Taylor polynomials in \(z\), to arbitrarily high order, with the differentiated remainders. The same argument applies at interior equatorial points. Hence the lifted walls are smooth, the equation extends through \(Y=0\), and \(W\) has zero Dirichlet trace there as well. Equivalently the limiting value at an equatorial wall point is \(\partial_z O=0\) because \(e_z\) is tangent to the wall.

At an upper physical wall point \(x=(x_T,z)\), \(z>0\), write a lifted point as \(X=(x_T,z\omega)\), \(\omega\in S^2\). Its outward obstacle normal, normal derivative, and surface element are
\[
 \widehat\nu=(\nu_T,\nu_z\omega),\qquad
 \partial_{\widehat\nu} W=g_D/z,\qquad
 dS_{\widehat\Gamma}=z^2\,dS_{\Gamma_+}\,dS(\omega).
\]
For the derivative, the extra term from differentiating \(1/z\) vanishes since \(O=0\) on the wall. The surface element follows from the product of the physical tangential metric and the angular metric scaled by \(z^2\). In particular the two powers of \(z\) cancel in pressure integrals. The lifted incident wave is
\[
 \frac{\sin(k|Y|)}{|Y|}
   =\frac{k}{4\pi}\int_{S^2} e^{ik\theta\cdot Y}\,dS(\theta)
\]
with limiting value \(k\) at \(Y=0\). This is incidence supported on the embedded \(S^2\subset S^4\) of directions in the \(Y\) factor. At large five-dimensional radii \(R\), the three-dimensional scattered expansion \(e^{ikR}(A(\omega)+O(R^{-1}))/R\) and its remainders are odd in the axial direction cosine \(\mu=z/R\). Its smooth angular and radial remainders follow by differentiating the compact-source layer expansion. Dividing the amplitude and remainder by \(\mu\) is harmless across \(\mu=0\) by oddness and the uniform first angular derivative estimate. Thus the lifted scattered wave has the five-dimensional outgoing expansion with leading decay \(R^{-2}\). The pressure calculation uses only the lifted field on the bounded shell.

## The lifted multiplier and a physical trace test

For \(c=(c_T,a e)\in\mathbb R^2\times\mathbb R^3\), \(|e|=1\), \(a\ge0\), set \(r=|X-c|\), \(\widehat e=(X-c)/r\). Apply the gradient-multiplier identity with \(F=r\), or equivalently use \(\widehat e\cdot\nabla W+2W/r\). In five dimensions \(\Delta_5r=4/r\) and \(\Delta_5(4/r)=-8/r^3\). These formulas hold distributionally without a point mass. The resulting identity is
\[
 \int_{\partial\widehat\Omega}\widehat e\cdot\nu_{\widehat\Omega}
        |\partial_{\nu_{\widehat\Omega}}W|^2\,dS
 =\int_{\widehat\Omega}
    \left(\frac{2}{r}|\nabla W-\widehat e(\widehat e\cdot\nabla W)|^2
          +\frac{4}{r^3}|W|^2\right)dX. \tag{1}
\]
One justification at an interior or boundary center is to use \(F_\epsilon=\sqrt{r^2+\epsilon^2}\) in the smooth identity. Its Hessian is bounded by \(1/r\) and, writing \(R_\epsilon=\sqrt{r^2+\epsilon^2}\), one has
\[
 -\Delta_5^2F_\epsilon
 =8/R_\epsilon^3+12\epsilon^2/R_\epsilon^5+15\epsilon^4/R_\epsilon^7 .
\]
This is bounded by \(35/r^3\) off the center. Both \(r^{-1}\) and \(r^{-3}\) are locally integrable in five dimensions, so dominated convergence applies to the bulk terms. The absolute boundary weight is bounded by one and converges off the single point \(c\). This gives (1) for all centers. [Smooth gradient-multiplier identity](radial-pressure-gap.md#the-identity)

For \(z\ge0\), define the averaged physical wall weight
\[
 B_{a,c_T}(x,\nu)=\frac12\int_{-1}^{1}
 \frac{(x_T-c_T)\cdot\nu_T+(z-av)\nu_z}
 {\sqrt{|x_T-c_T|^2+z^2+a^2-2azv}}\;dv .
\]
It is the spherical average in the lift, where \(v=\omega\cdot e\). An isolated zero of the denominator may be assigned any value to the integrand at that point. With the upper physical walls denoted by \(\Gamma_{D,+}\), the left side of (1) is exactly
\[
 4\pi \left( \int_{\Gamma_{o,+}} B_{a,c_T}(x,\nu_o)|g_o|^2\,dS
             -\int_{\Gamma_{i,+}} B_{a,c_T}(x,\nu_i)|g_i|^2\,dS \right).
\]
The minus sign is the shell orientation on the inner wall. By reflection the expression in parentheses is half of the corresponding full-wall difference, with \(B\) extended evenly as a weight on reflected points and normals. In particular at a match the upper-wall pressure gap is strictly positive for both quadratures together, and its real \(2\times2\) trace matrix is positive definite. For the matrix replace \(|g_D|^2\) by \((\operatorname{Re}g_D,\operatorname{Im}g_D)^{\mathsf T}(\operatorname{Re}g_D,\operatorname{Im}g_D)\). The mass term in (1) is positive for each nonzero real combination by independence. If \(L\) bounds \(|X-c|\) over the lifted shell, the gap for such a combination is at least \(4L^{-3}\) times its physical \(L^2\) mass on the upper shell. This follows by \(\int_{\widehat\Omega}|W|^2=4\pi\int_{\Omega\cap\{z>0\}}|O|^2\).

A comparison class with known inner star-support margin supplies a test of the measured outer trace alone. If all admissible inner walls satisfy \((x_T-c_T)\cdot\nu_T+z\nu_z\ge a\) on their upper portions, the integrand defining \(B\) is nonnegative there, since \(|v\nu_z|\le1\). Hence the outer trace matrix must itself be positive definite. One nonzero vector with a nonpositive value of the computed outer quadratic form then excludes every match in that comparison class.

## Relation to the three-dimensional radial pressure test

The weight with \(a>0\) usually differs from that of a single physical center, but it is exactly a convex mixture of those weights. For fixed \(v\), put \(s=a\sqrt{1-v^2}\) and \(b=(c_T,av)\). The denominator in \(B_{a,c_T}\) is the softened distance \(\sqrt{|x-b|^2+s^2}\). For \(s>0\) define the radial probability density
\[
 m_s(y)=\frac{15s^4}{8\pi(|y|^2+s^2)^{7/2}}.
\]
Its mass is one by spherical integration, and its first moment is finite. The identity
\[
 \sqrt{|x-b|^2+s^2}=\int_{\mathbb R^3}|x-b-y|\,m_s(y)\,dy \tag{2}
\]
follows by applying \(-\Delta_3^2\) to each side. The distributional identity \(-\Delta_3^2|x|=8\pi\delta_0\) and the explicit softened-distance kernel give \(8\pi m_s(x-b)\) on both sides. Their difference is a bounded entire radial biharmonic function, using the finite first moment and the triangle inequality. It is constant by radial regularity at the center and the radial biharmonic equation. The constant is zero by dominated convergence at infinity, since \(|Re-y|-R\to-e\cdot y\) and the centered radial density has mean zero. At \(s=0\) use a point mass.

Differentiating (2) is justified by the unit bound on the gradient of the distance and the null measure of its singular point for \(s>0\). Average in \(v\) and take the normal component. This writes the weight as the convex mixture with physical center \(b+y\), \(v\) uniform on \([-1,1]\), and \(y\) distributed as \(m_s\) or a point mass. Thus the strict matrix inequality from the lift also follows by averaging the three-dimensional radial pressure inequalities for the standing quadratures. The three-dimensional identity is valid for each independent real combination of the odd quadratures. Its angular energy is strictly positive. Indeed, zero angular energy implies radiality about the chosen center throughout the far exterior by unique continuation of the rotational derivatives. The odd field vanishes at every exterior equatorial point, and the distances from those points to that center include all sufficiently large radii. Radiality would therefore force the field to vanish throughout the far exterior and then throughout the connected inner exterior. This contradicts independence. This establishes an equivalent averaged trace test and a separate representation of its positive bulk terms. [Original three-dimensional trace inequality](radial-pressure-gap.md)
