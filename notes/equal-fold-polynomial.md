# Resolving coincident fold coordinates in the polynomial family

Take two [polynomial folded meridians](folded-polynomial-meridian.md) with parameters \(L,a>0\), a common center and axis, and put \(c=a/L^4\). Write \(H\ge0\) for the imaginary axial height and \(T\) for the transverse radius along the continued wall. Its two equivalent descriptions are
\[
 z=-iH,\qquad T^2=(L^2+H^2)(1+cH^4),
 \qquad x=T-H,\quad y=T+H.
\]
The minimal \(x\) coordinate \(\alpha(L,c)>0\) is attained at a unique finite point. The [fold branch invariant](returning-schwarz-branches.md) distinguishes different values of \(\alpha\). For equal values of \(\alpha\), the second parameter detected by the [outgoing-sheet wave estimate](fold-wave-energy.md) is
\[
 B=c^{-1/6}=L^{2/3}a^{-1/6}.
\]
Thus no two different parameter pairs have the same full complex far field for a single axial traveling plane wave at any fixed positive wavenumber. The equal-fold argument does not impose an ordering or a separation of their physical walls.

## The returning heights

The returning wall is a graph \(H=H_{L,c}(T)\) for sufficiently large \(T\), since \(T(H)\) is strictly increasing for \(H>0\) and unbounded. Put \(t=T^{-1/3}\) and \(\eta=tH_{L,c}(T)\). The transformed equation is
\[
 1=(L^2t^2+\eta^2)(t^4+c\eta^4).
\]
As \(T\to\infty\), the wall equation gives \(T/H^3\to\sqrt c\), so \(\eta\to B\). The derivative of the right-hand side with respect to \(\eta\) at \((0,B)\) is \(6cB^5>0\). The analytic implicit function theorem gives an even analytic branch \(\eta(t)\) around zero, and uniqueness identifies it with the returning heights at small positive \(t\). The coefficient of \(t^2\) in the equation gives
\[
 \eta(t)=B-\frac{L^2}{6B}t^2+O(t^4),\qquad
 H_{L,c}(T)=B T^{1/3}-\frac{L^2}{6B}T^{-1/3}+O(T^{-1}).
\]
Differentiating the convergent expansion gives \(H_{L,c}'(T)=O(T^{-2/3})\), \(H_{L,c}''(T)=O(T^{-5/3})\), and more generally \(H_{L,c}^{(j)}(T)=O(T^{1/3-j})\). In particular \(|H'|<1\) at large \(T\) and \(H''\) is absolutely integrable there. The lower and higher returning walls, when their \(B\)'s differ, have a fixed ordering for all sufficiently large \(T\), with
\[
 H_{\rm high}(T)-H_{\rm low}(T)=|B_1-B_2| T^{1/3}+O(T^{-1/3}).
\]
This gap grows faster than \(\log T\). Both walls have \(x=T-H\) and \(y=T+H\) larger than the equatorial radii at large \(T\), so the principal physical layer and its derivatives there are on the same branch used in the outgoing-sheet comparison.

In particular, for a compact source point of height \(z_b\) and radius \(b\), the kernel argument on either wall is
\[
 q(T)=T^2-H(T)^2+z_b^2+b^2-2Tb\cos\phi+2iH(T)z_b .
\]
The estimates above give \(\operatorname{Re}q\asymp T^2\), \(\operatorname{Im}q=O(T^{1/3})\), \(q'=O(T)\), and \(q''=O(1)\), uniformly on the source wall. Thus the root has \(r'=O(1)\), \(r''=O(T^{-1})\), and \(\operatorname{Im}r=O(T^{-2/3})\). The scattered trace and its first two derivatives along the path are \(O_k(T^{-1})\) before gauging by \(\sqrt T\). The gauged incident trace is \(\sqrt T e^{kH(T)}\) for axial incidence directed from negative to positive real \(z\), with its first two derivatives bounded by \(C_k\sqrt T e^{kH(T)}\). Equatorial reflection covers the opposite axial direction. These are the principal-layer estimates needed in the wave comparison.

## Identifiability and the equal-fold geometry

For fixed \(c>0\) and \(L_1<L_2\) the function
\[
 X_{L,c}(H)=\sqrt{(L^2+H^2)(1+cH^4)}-H
\]
strictly increases from \(L_1\) to \(L_2\) at every fixed \(H\ge0\). Evaluate the strict inequality at the actual minimizer \(H_2\) for \(L_2\). Then
\[
 \alpha(L_1,c)\le X_{L_1,c}(H_2)<X_{L_2,c}(H_2)=\alpha(L_2,c).
\]
Thus equality of \(\alpha\) and \(B\) fixes \(c\), then \(L\), then \(a=cL^4\). [Parameter injectivity and a direct algebraic inversion bound in Lean](../InverseScattering/FoldedPolynomialParameters.lean)

Conversely any distinct equal-fold pair has the growing returning-height gap just computed, with the integrable-curvature and subluminal graph estimates needed by the outgoing-sheet wave comparison. For axial illumination, that comparison excludes such a gap between two zeros of the same continued field.

There is a finite projected crossing that by itself does not diagnose the equal-fold case. If \(L_2>L_1\) and the fold coordinates agree, necessarily \(c_2<c_1\) and \(a_2<a_1\). The second assertion follows because, at fixed normalized height \(h=H/L\), \(X/L=\sqrt{(1+h^2)(1+a h^4)}-h\) increases in \(a\), while the positive minimum scales by \(L\). Consequently the difference of squared transverse radii at a common \(H\) is
\[
 (L_2^2-L_1^2)+(c_2L_2^2-c_1L_1^2)H^4+(c_2-c_1)H^6,
\]
with both nonconstant coefficients strictly negative. It has a single positive crossing \(H_c\). At the fold height \(H_1\) of wall 1 it is nonnegative, while at \(H_2\) it is nonpositive, since both functions \(X_{L_j,c_j}\) have the same global minimum. The inequalities are strict. Otherwise both walls would attain their minimum at the same height, requiring the derivative of the difference of squared radii to vanish there, whereas it is strictly negative for every positive \(H\). Hence \(H_1<H_c<H_2\). At the projected crossing wall 1 is already on its returning sheet while wall 2 is still on its inward sheet. The wave comparison instead compares both at large \(T\) on the same outgoing sheet.
