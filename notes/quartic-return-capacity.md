# A capacity bound on the return arcs from the north discrepancy chamber

Let \(D,I\) be the prescribed outer and inner quartics at a parameter \(c>0\). Fix one positive wavenumber \(k\) and an axial traveling plane wave. Assume \(\lambda_2(I)>k^2\), with multiplicity counted in the full three-dimensional Dirichlet spectrum. Suppose a smooth connected sound-soft comparison \(C\), with connected exterior and \(\overline C\subset D\), matches \(D\) and its wall avoids the nonnegative axis. In particular these spectral hypotheses are available at \(c=1,k=6\). Denote the actual comparison total by \(u_C\), and let \(W\) be the component of \(I\setminus\overline C\) adjoining the north pole of \(I\). The [quartic transfer and chamber argument](quartic-inner-wall-transfer.md) gives a nodal cap of the prescribed inner wall and an additional open arc on that same component where the comparison total is nonzero.

Fix a nonempty open observation set \(V\Subset W\), and put
\[
 m_V=\min_{\alpha^2+\beta^2=1}\int_V
                   (\alpha\Re u_C+\beta\Im u_C)^2 .
\]
This is the smaller eigenvalue of a real two-by-two Gram matrix. It is strictly positive because any vanishing real combination on \(V\) would vanish throughout the connected physical exterior of \(C\) by unique continuation. The phase values of the incident traveling wave and decay of the scattered wave then force both coefficients to be zero. For the nonempty subfamily of matches avoiding the nonnegative axis, one can choose \(V\) and \(m_V>0\) common to every member by taking \(V\) inside the common pole neighborhood in the exterior of their finite filled envelope. This common set is inside \(I\) and lies in each north component. [Common outward continuation and the filled envelope](quartic-inner-wall-transfer.md#the-north-discrepancy-chamber-must-reach-a-second-inner-wall-arc)

## The localized spectral inequality

Let \(\chi\) be any real bounded Lipschitz cutoff on a neighborhood of \(\overline I\), with \(\chi=1\) on \(V\) and \(\chi u_C=0\) on \(\partial W\), using the continuous extension of \(u_C\) by zero through \(C\). Then
\[
                 \int_W|\nabla\chi|^2\,|u_C|^2
                    \ \ge\ (\lambda_2(I)-k^2)\,m_V .                     \tag{1}
\]
To prove this, write \(v=\alpha\Re u_C+\beta\Im u_C\). Both \(\chi v\) and \(\chi^2v\) lie in \(H^1_0(W)\) since they are Lipschitz and zero on its boundary. For clarity, on a fixed convex ball the zero extension through \(C\) has bounded weak first derivatives, since its smooth pieces have bounded gradient and zero Dirichlet data cancel the boundary term. This gives the Lipschitz representative used here. To approximate a Lipschitz zero-boundary function in \(H^1_0(W)\), cut it off within distance \(\varepsilon\) from \(W^c\), keeping it unchanged beyond \(2\varepsilon\). Its size on the changing collar is \(O(\varepsilon)\), so the extra derivative has bounded magnitude and vanishing \(L^2\) norm as the collar measure tends to zero. Interior mollification completes the approximation. No boundary regularity is required of \(W\).

Test the Helmholtz equation weakly with \(\chi^2v\) to obtain the exact identity
\[
 \int_W|\nabla(\chi v)|^2-k^2\int_W|\chi v|^2
                       =\int_W|\nabla\chi|^2v^2.
\]
The zero extension of \(\chi v\) lies in \(H^1_0(I)\). Choose a unit coefficient vector \((\alpha,\beta)\) such that this extension is orthogonal to the first Dirichlet eigenfunction of \(I\). This is one real linear condition on the two coefficients. The variational bound by \(\lambda_2(I)\) and the mass on \(V\) give (1), since \(|v|\le |u_C|\). This gives a local quantitative restriction whenever a proposed geometry admits a cutoff whose transition is in a known part of the physical continuation. For example, if \(|\nabla\chi|\le L\) and the transition in \(W\) has volume at most \(S\), the supremum of \(|u_C|\) on that transition must be at least \(\sqrt{(\lambda_2(I)-k^2)m_V/(L^2 S)}\) when \(L,S>0\).

## Capacity of the nonzero part of the return boundary

Let \(F\) be the closure in \(\partial I\) of the set of points \(p\in\partial W\cap\partial I\cap X_C\) with \(u_C(p)\ne0\), where \(X_C=\mathbb R^3\setminus\overline C\). This compact set may include contact points in its closure. Normalize capacity here by
\[
 \operatorname{Cap}(F)
       =\inf\left\{\int_{\mathbb R^3}|\nabla\eta|^2:
             \eta\in C_c^\infty(\mathbb R^3;\mathbb R),\quad
             \eta\ge1\ \text{on a neighborhood of }F\right\}
\]
so that \(\operatorname{Cap}(\overline B_r)=4\pi r\). Choose \(0\le\zeta\le1\) smooth and compactly supported, equal to one on a neighborhood of \(\partial I\) and zero on \(V\). Such \(\zeta\) exists since \(\overline V\subset I\). For each admissible \(\eta\), clip it to \([0,1]\), obtaining \(\eta_0\), and put \(\chi=1-\zeta\eta_0\). This cutoff meets the hypotheses of (1). The cutoff is zero on \(F\), and on the rest of \(\partial W\) the physical total is zero, either by the definition of \(F\) or by the physical Dirichlet wall. Let \(M=\sup_{W\cap\operatorname{supp}\zeta}|u_C|\), which is finite for the fixed smooth comparison. It must be positive by (1). The three-dimensional Sobolev inequality \(\|\eta_0\|_6\le S_3\|\nabla\eta_0\|_2\) and Hölder give
\[
 \int_W|\nabla\chi|^2|u_C|^2
 \le 2M^2(1+S_3^2\|\nabla\zeta\|_3^2)\int_{\mathbb R^3}|\nabla\eta|^2 .
\]
Taking the infimum yields
\[
 \operatorname{Cap}(F)\ \ge\
 \frac{(\lambda_2(I)-k^2)m_V}{2M^2(1+S_3^2\|\nabla\zeta\|_3^2)}.         \tag{2}
\]
Thus a small-capacity return set would require large physical amplitude in the specified transition neighborhood. A uniform amplitude bound there would make (2) a uniform positive capacity bound across the subfamily. The common north continuation alone provides no such amplitude bound at the later arcs.

## The obstruction to using the same contour at nonnegative axial sources

The restriction on axial source positions in the north transfer is essential for the **specified real signed-radius route**, even though it need not obstruct the continued physical field. In the gap \(r\in[1-\sqrt{1+c},\sqrt c]\), let \(f=c+r-r^2\) and \(B^2=f^2-r^2\). For an actual source point on the nonnegative axis at height \(b\), the radicand on \((\rho,z)=(iB,f)\) is independent of azimuth:
\[
                             Q_b(r)=r^2-2bf(r)+b^2 .
\]
Strict containment gives \(0\le b<\sqrt c\). At \(b=0\), \(Q_0(0)=0\). At \(b>0\), \(Q_b(\sqrt c)=(\sqrt c-b)^2>0\), whereas \(Q_b(b)=2b(b^2-c)<0\). There is therefore a zero on the specified stem. No azimuth contour avoids a zero independent of that variable. This explains the exact limitation of the transfer proof. A zero of one ring radicand is not a proof that the integrated layer is singular, nor does it exclude a different complex path or a deformation in the meridional source variable.
