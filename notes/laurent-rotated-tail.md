# One axial far field determines the three-parameter Laurent wall

Consider obstacles of revolution with the same axis, with signed meridian
\[
 L(w)=Aw+B/w+Cw^3,\qquad M(w)=L(1/w),\qquad |w|=1,
 \quad A>B>0,\quad 0<3C<A-B .
\]
At every fixed \(k>0\), one axial plane wave distinguishes any two such walls with different parameters or different axial centers. No nesting or bound on spectral multiplicities is needed. The [polar fold invariant](laurent-polar-fold.md) first identifies the upper fold coordinate \(z_0+H_*\) and lower reflected fold coordinate \(-z_0+H_*\), with \(H_*=\min_{s\ge1}M(s)\) in centered coordinates. Their difference identifies the center \(z_0\). We therefore assume common center zero and equal \(H_*\). The rest of the proof rotates the common post-fold determination of the field, rather than starting a straight seed through the projected carrier from the real equator.

## Rotating the common post-fold determination

Use incidence \(e^{ikz}\), since reflection handles the other axial sign. In the polar coordinates \(x=M(w),y=L(w)\), one has \(z=(x+y)/2,\rho=(y-x)/(2i)\). The returning inverse \(w=w_j(x)\) of wall \(j\), real and increasing at large positive \(x\), is holomorphic near \(x=\infty\). It comes from inverting \(1/M_j(1/u)\) near zero and has real odd Laurent coefficients. Consequently
\[
 w_j(x)=x/B_j+O(x^{-1}),\qquad S_j(x):=L_j(w_j(x))=c_jx^3+O(x),
 \qquad c_j=C_j/B_j^3>0 .
\]
For large positive \(X\), write \(S_j(iX)=-iY_j(X)\), with \(Y_j(X)=c_j X^3+O(X)\) real and strictly increasing. Its derivatives follow from the convergent Laurent series.

Here are domains that place both rotated wall values on the same determination. Fix a large \(X_0>0\) and a small angle \(0<\epsilon<\pi/4\). Use the common ordinate sector
\[
 \mathcal S=\{\,|y|>2X_0,\ -\epsilon<\arg y<3\pi/2+\epsilon\,\},
\]
where the argument is continued from zero. Choose \(X_0\) large enough that both entire arcs \(S_j(X_0e^{i\theta})\), \(0\le\theta\le\pi/2\), lie in \(\mathcal S\). The cubic Laurent asymptote guarantees this with a positive angular margin. Also take \(X_0\) larger than the moduli of all points on the canonical source contours in the polar proof.

In each real polar Goursat step up to \(x=X_0\), replace the bounded vertical interval with a thin horizontal half strip from the same lower endpoint, together with \(\mathcal S\). This union is simply connected because the half strip and sector are simply connected and have connected intersection along the positive ray. The half strip stays above the real diagonal for that step, and \(\mathcal S\) avoids \(y=x\) by modulus. The initial vertical contour field at \(x=x_1\) continues to this union: \(y-\zeta\) has no zero for each contour point \(\zeta\), and its square root continues unambiguously from the positive real ray. The gauged equation \(V_{xy}=(-k^2/4+1/[4(y-x)^2])V\) extends there with the continued gauge \(V=\sqrt{y-x}\,U\).

The curved-wall integral of the polar proof works on these domains, taking primitives in the simply connected vertical variable. For a compact set of ordinates and the compact wall image within one horizontal step, apply a conformal disk chart to the vertical domain and enclose both in a smaller concentric disk. Integrate along the images of straight segments inside that smaller disk. All such paths stay in the same compact subdomain and their lengths are uniformly bounded, also for every nested integration. The same ordered factorial estimate in the short horizontal variable gives a unique solution. Exhaustion by these disks gives a solution on the vertical domain. Neighboring real steps agree at their common wall germ and then throughout the connected overlap. The equality for matching walls holds on a common high positive strip across the signed fold coordinate, as both are continuations from the same physical incoming germ. It therefore holds near \(x=X_0\) throughout \(\mathcal S\).

Next proceed on \(x=X_0e^{i\theta}\), \(0\le\theta\le\pi/2\), in finitely many small complex \(\theta\) steps with the same vertical sector \(\mathcal S\). This time the whole traversed wall arc lies in \(\mathcal S\); the coefficient stays regular there. The curved-wall integral gives the continuation with zero value at \(y=S_j(x)\) for each wall. Adjacent steps agree near their own wall joints by local Goursat uniqueness and throughout the common vertical domain by identity. The two solutions agree at the start on an open product neighborhood and extend through overlapping product neighborhoods, so they agree at the end on an open product neighborhood of \(x=iX_0\) throughout the sector. This argument compares analytic germs, not arbitrary solutions with only a common vertical trace.

Finally, on \(x=iX,y=-iY\) use \(X\ge X_0\) and \(Y\ge Y_j(X)\). The curved-wall integral again continues the outgoing determination on each compact \(X\) interval to arbitrarily high finite \(Y\), since the graphs increase and \(X+Y>0\). Comparison first on a strip above both graphs and then down vertical segments gives a common outgoing determination wherever both are defined, including the higher ordinate graph at each fixed \(X\). The canonical physical contour determination continues to this quadrant as well. Along the quarter-circle the \(x\)-endpoint stays outside the contours, and the \(y\)-endpoint moves within \(\mathcal S\). On the final real quadrant both factors stay nonzero, so the roots continue there with their arriving determinations. The two canonical fields agree by continuation from the same physical germ using the same endpoint paths. Only the magnitude of the canonical scattered field will be used, which does not require a particular sign for its continued kernel root.

## Removing the null edge with a smooth cutoff

Subtract the continued gauged incident field from the outgoing determination. This scattered part alone solves the homogeneous gauged equation in the preceding continuation. Its initial vertical seed at \(x=x_1\) is bounded by \(C e^{C\sqrt{|y|}}\) on the final ordinate ray and a fixed-width complex strip around it. This uses \(|r_\zeta|\asymp\sqrt{|y|}\) uniformly on the contour and the polynomial gauge factor.

This bound propagates through the finite horizontal construction up to and a little past \(X=X_0+1\) on the rotated real quadrant. In each compact horizontal step use the ordinary rectangular integral identity for the scattered part with data at the left horizontal endpoint and at a fixed \(y_0\) on the final ordinate ray high enough to be above every wall in the step. The second datum is bounded because the horizontal step is compact. The coefficient is bounded throughout the product of the horizontal step with that tail strip. Integrating along straight segments from \(y_0\), the \(n\)-fold integral is bounded in norm by \((C |y-y_0|)^n/(n!)^2\), because both integrations are ordered. The series is at most \(e^{2\sqrt{C|y-y_0|}}\), by the square of the exponential series. Multiplying by the inherited seed bound through finitely many steps yields \(O(e^{C\sqrt{|y|}})\) uniformly in a fixed complex neighborhood of \(X\in[X_0+1/4,X_0+3/4]\). Cauchy estimates give the same bound for all derivatives through order three there. The canonical scattered field has the same bound in that band directly from its compact contour. Subtracting the canonical total from the outgoing total cancels the incident term and leaves a difference with that bound.

Set \(T=(Y+X)/2,\ H=(Y-X)/2\), so \(z=-iH,\rho=-T\) and \(X=T-H\). In the sector the gauge is determined by \(\sqrt{y-x}=\sqrt y\sqrt{1-x/y}\), with the first root following the stated argument and the second near \(1\). On the rotated slice this is a common constant times \(\sqrt T\). Remove that constant so that \(V=\sqrt T\,U\). Write \(M_0=V_+-V_-\) for the difference of the returning and canonical determinations in this normalization. It solves
\[
 (\partial_T^2-\partial_H^2+v(T))M_0=0,\qquad v(T)=k^2+\frac1{4T^2}.
\]
The wall of either body on this slice is \(H=l(T)\), obtained from \(2T=X+Y_j(X)\), with
\[
 l(T)=T-(2T/c_j)^{1/3}+O(T^{-1/3}),\quad
 1-l'(T)\asymp T^{-2/3},\quad
 |(1-l')^{(m)}|\le C(1-l')T^{-m}\quad(1\le m\le3).
\]
These are convergent expansion estimates. Since \(T-l(T)\to\infty\), the wall eventually misses the fixed \(X\)-band above. Choose a smooth cutoff \(\chi(X)\) equal to zero for \(X\le X_0+1/4\) and one for \(X\ge X_0+3/4\). On \(H\ge l(T)\), extend \(\chi(T-H)M_0\) by zero past the characteristic edge \(X=X_0\). It is smooth across that edge because the cutoff vanishes on a neighborhood, and keeps the true difference at the lower wall. Its forcing is the commutator with the wave operator, supported in a unit-width strip. The forcing and its first time derivative at fixed \(s=H-l(T)\) have \(L^2_s\) norm \(O(e^{C\sqrt T})\) by the compact continuation estimate and \(l'\) bounded. Restoring the cutoff error on the actual domain \(X\ge X_0\) costs \(O(e^{C\sqrt T})\) in value and vanishes near the lower wall.

## Strict sign above the returning wall

The incident gauged field is exactly \(\sqrt T\,e^{kH}\). The canonical scattered term on \(X_0\le X\le T-l(T)\), \(Y=2T-X\), is \(O(e^{C\sqrt T})\) after gauging, and the same bound holds for its first height derivative near the wall and its first three wall derivatives. Indeed
\[
 r_\zeta^2=XY+i(Y-X)\zeta+\zeta^2,\quad
 |r_\zeta|\asymp\sqrt{XY},\quad |\operatorname{Im}r_\zeta|\le C\sqrt{Y/X}.
\]
The estimates follow by expanding the square root near \(1\) after factoring \(XY\), uniformly for bounded \(\zeta\) and large \(X_0\). Derivatives of the kernel introduce at most polynomial factors. The same holds on the cutoff band near the edge.

For completeness, the [near-characteristic moving-wall estimate](characteristic-fold-tail.md#a-wall-whose-speed-tends-to-one) applies on the half-line \(s=H-l(T)\ge0\) after this smooth edge removal. Set \(a=l'\), \(\lambda=k(1+a^2)/(1-a^2)\asymp T^{2/3}\), and \(D=\sqrt T e^{kl(T)}\). From the cutoff difference subtract the incident lifting \(-D e^{-\lambda s}\) and the scattered lifting \(-[V_-(T,l(T))-D]e^{-ks}\). The residual \(b\) vanishes at \(s=0\). The incident lift has residual and first straightened time derivative of \(L^2_s\) size \(O(G)\), \(G=D\sqrt\lambda/T\), by the dispersion cancellation and the estimates for \(l'\). The compactly supported edge forcing and scattered lift also satisfy these bounds since \(l(T)\sim T\) and their sizes are \(O(e^{C\sqrt T})\). Thus both \(b\) and \(b_T\) satisfy the same fixed-wall energy identities as in that estimate. At finite \(T\), the cutoff difference has bounded support in \(s\), and the two liftings have exponential tails. The proof gives
\[
 \|b\|_\infty=O(D\lambda^{3/4}/T)=o(D),\qquad
 \|b_s\|_\infty=O(D\lambda^{3/2}/T)=o(\lambda D).
\]
In \(0<s\le1/\lambda\), the real derivative of incident plus incident lift is at least \(e^{-1}\lambda D\), which strictly dominates all other derivatives there. The returning total is zero at the wall and thus has strictly positive real part in this collar. For \(s\ge1/\lambda\), the incident plus incident lift has real value at least \(D(1-e^{-1})\), strictly dominating the uniform \(o(D)\) errors in value throughout \(X\ge X_0\). The outgoing branch therefore has no second zero above the lower wall at any sufficiently large time.

If the two returning heights at a large fixed \(T\) differed, the higher one would lie in the lower wall's domain and carry a common outgoing zero. Indeed a graph \(Y_j(X)\) is increasing, so at fixed \(T\) its domain \(2T-X\ge Y_j(X)\) extends upwards in \(H=T-X\) toward \(X=X_0\). The common-sheet comparison above gives equality at the second zero. The sign estimate excludes this, even when the two heights are arbitrarily close. Hence the two rotated inverse graphs agree on a full tail.

## Recovering the real Laurent wall

Equality of the rotated inverse graphs implies \(S_1(iX)=S_2(iX)\) for all large real \(X\), hence equality of their holomorphic Laurent germs. This alone identifies \(C_j/B_j^3\). It also identifies the full algebraic meridian. The rational image \((x,y)=(M_j(w),L_j(w))\) is an irreducible algebraic curve, and the common open graph germ makes the two images the same curve. The induced map from the parameter sphere to its normalization is birational. To see this, the point reached at \(w=\infty\) has a preimage where \(x\) has a simple pole and \(y\) a triple pole. The other possible preimage of a point where \(x\) has a pole is \(w=0\), with pole orders three and one, respectively. These ratios differ, so the points on the normalization are distinct. The first point has just the preimage \(w=\infty\), and that preimage is unramified because the pole order of \(x\) there is one. Thus the map has degree one.

The two rational parameters are consequently related by a Möbius transformation preserving zero and infinity, as their two pole-order ratios distinguish these points. Write \(w_2=\kappa w_1\). Matching the coefficients of \(w_1\) in \(M_2(\kappa w_1)=M_1(w_1)\) and of \(w_1^{-1}\) in \(L_2(\kappa w_1)=L_1(w_1)\) gives \(B_1=B_2\kappa=B_2/\kappa\). Positivity gives \(\kappa=1\), and the other coefficients then agree.

The growing incident wave on the rotated slice is used in the strict sign argument. The proof here is for axial incidence; the first polar fold alone remains valid for all incidence directions.
