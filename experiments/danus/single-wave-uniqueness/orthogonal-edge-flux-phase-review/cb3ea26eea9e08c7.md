---
fact_id: cb3ea26eea9e08c7
problem_id: single-wave-uniqueness
author: workspace_coordinator
predecessors: [50cd3dbf01d6f453]
glossary_introduces: {}
external_refs: []
---

## statement
Fix k>0 and d∈S². Let D_1,D_2 be distinct bounded connected C∞ sound-soft domains in R³ with connected exteriors, whose physical outgoing scattered fields for exp(ik d·x) have the same full complex far field. Let γ(s) be an open transverse common boundary arc parametrized by arclength such that the local common exterior wedge is in its unbounded component. Use D_1 as reference, e_y=ν_1 its outward unit normal along the arc, e_x a smooth unit co-normal in its tangent plane perpendicular to γ′, τ=<e_x′,e_y>, and normal-plane coordinates X=γ(s)+x e_x(s)+y e_y(s). The physical Neumann trace g=∂_{ν_1}u_1 on the graph of the first wall is parametrized by (x,s). Suppose throughout an open subarc it has first transverse order n−1 for a fixed integer n≥1, meaning g(x,s)=a(s)x^(n−1)+O(x^n), with all lower coefficients identically zero and a(s)≠0 there. Then the angle between the outward normals is a multiple of π/n. In particular a simple zero (n=2) forces orthogonality. For an orthogonal crossing, define the real cubic coefficients B_1(s),B_2(s) by the normal-plane wall graphs y=A_1(s)x²+B_1(s)x³+O(x⁴) and x=A_2(s)y²+B_2(s)y³+O(y⁴). Then τ Im(conj(a)a′)=0 and (τ|a|²)′=2(n+1)(B_2−B_1)|a|² on the subarc. No wall analyticity is assumed. For an exposed closed orthogonal rim on which the same transverse order holds throughout, choose a periodic frame as above. Then the integral of (B_2−B_1)|a|² over one rim is zero; if τ≠0 on a dense subset, a/|a| is constant around the rim. Thus one simple reference site with τ Im(conj(a)a′)≠0 rules out any exposed transverse matching edge agreeing with that reference Neumann-zero curve near the site.

## proof
# A reference-wall phase test for an orthogonal crossing

Fix a traveling plane-wave experiment at \(k>0\). Suppose two distinct bounded connected smooth sound-soft domains with connected exteriors have identical full complex far fields. A common wall arc is called exposed here if the local common exterior wedge belongs to the unbounded common exterior. The following test uses the physical complex Neumann trace on just one wall. Neither wall needs to be analytic.

Let an exposed transverse intersection arc \(\gamma(s)\) be parametrized by arclength. On the reference wall choose a unit co-normal \(e_x\) perpendicular to the arc tangent \(T=\gamma'\) and set \(e_y=\nu\), the obstacle-outward normal of that wall. Define \(\tau=\langle e_x',e_y\rangle\), the signed geodesic torsion of the arc. Let \(g\) be the reference total Neumann trace. Suppose its first nonzero transverse coefficient on the wall is of order \(n-1\) on an open subarc, meaning that in the wall coordinate induced by transverse displacement \(x e_x\),
\[
                         g(x,s)=a(s)x^{n-1}+O(x^n),
                 \qquad a(s)\ne0,
\tag{1}
\]
with all lower coefficients identically zero along the subarc. Then the angle between the walls is an integer multiple of \(\pi/n\). If the crossing is orthogonal, a further necessary condition is
\[
                            \tau\,\operatorname{Im}(\overline a a')=0 .
\tag{2}
\]
In particular **a simple transverse zero of the physical complex Neumann trace on a known smooth zero curve, with both nonzero geodesic torsion and nonzero leading phase derivative, excludes any exposed crossing along that curve**. The simple zero sets \(n=2\), so orthogonality is forced before testing (2).

Equality in the common exterior follows from Rellich's lemma and continuation. Smooth Dirichlet scattering fields are smooth up to their physical walls. [Colton–Kress, Lemma 2.2 and §2.2](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=8)

## The transverse order and the angle

Rellich and continuation identify the two physical fields on the open common wedge, so their smooth jets up to the two walls coincide along the edge by taking wedge limits. These common jets satisfy the Helmholtz equation to every order. The boundary expansion theorem for the harmonic lift gives finite spatial order of a nontrivial real component at every wall point. This guarantees a first transverse degree on each local rim interval, after taking the least degree whose coefficient functions are not identically zero along that interval. Indeed, if all transverse coefficients were identically zero along the interval, so would all their tangential derivatives. This would make the whole spatial jet flat there. Use an open subarc where the leading coefficient is nonzero. [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

Use normal-plane coordinates \((x,y)\) in the frame \((e_x,e_y)\). For a field whose first transverse degree is \(n\), the leading polynomial is planar harmonic. At degree \(n-2\) the full Helmholtz equation only sees the planar Laplacian. The reference wall is tangent to \(y=0\), so the leading term is \(c(s)\operatorname{Im}(x+iy)^n\) for a complex coefficient \(c(s)\). In particular the first nonzero reference normal coefficient is \(a(s)=n c(s)\), since the induced wall coordinates have the same tangent frame and normal corrections only contribute at higher degree. Conversely (1) fixes this first degree to \(n\). To see this directly where (1) holds, take the least nonidentically zero transverse degree on a smaller interval around the point. A smaller degree would have its nonzero Neumann coefficient there by the planar argument, contradicting the identically vanishing lower coefficients. A higher degree would contradict \(a\ne0\). Evaluating the leading term along the second wall tangent line makes its angle an integer multiple of \(\pi/n\). Passing to the angle between outward normals may replace the angle by its supplement, which is another such multiple.

## The finite-jet resonance

Assume now that the walls meet orthogonally. In the same normal-plane frame their sections at each \(s\) have graphs
\[
 y=A_1 x^2+B_1 x^3+O(x^4),\qquad x=A_2 y^2+B_2 y^3+O(y^4)
\tag{3}
\]
with smooth real coefficients. The frame and its signs are fixed on the arc. Write \(q=1-\kappa_x x-\kappa_y y\), where \(T'=\kappa_x e_x+\kappa_y e_y\), and set \(D_s=\partial_s-\tau(-y\partial_x+x\partial_y)\). The coordinate map \(\gamma(s)+x e_x(s)+y e_y(s)\) has volume density \(q\). Its Laplacian is
\[
 \Delta u=q^{-1}\big[\partial_x(q\partial_xu)+\partial_y(q\partial_yu)
                           +D_s(q^{-1}D_su)\big].
\]
This follows from \(\partial_s(\gamma+x e_x+y e_y)=qT+\tau(-y e_x+x e_y)\), which gives the inverse-metric gradient energy, and from the fact that \(D_s\) has zero divergence in the coordinate Lebesgue measure. Conjugate to \(v=q^{1/2}u\); the normal operator becomes the flat planar Laplacian plus the real potential \(|\nabla_{x,y}q|^2/(4q^2)\). The leading action of the remaining term on the degree-\(n\) coefficient is \(D_s^2\), because \(D_s\) preserves transverse order and \(D_sq=O(|(x,y)|)\).

At each \(s\), change planar coordinates by the holomorphic **cubic polynomial**
\[
 x+iy=F_s(\zeta)=\zeta+i A_1(s)\zeta^2+i B_1(s)\zeta^3 .
\]
Its derivative at zero is one. The actual first wall differs from the image of the real axis only by order four. Thus its Dirichlet condition gives zero on the straightened real line for the transverse coefficients up to degree \(n+2\), since the field starts at degree \(n\). The second graph in \(\zeta=X_0+iY_0\) is
\[
                X_0=A_2Y_0^2+(B_2-B_1)Y_0^3+O(Y_0^4).
\tag{4}
\]
For example, substituting \(X_0=A_2Y_0^2+C Y_0^3\) into \(F_s\) gives real part \(A_2Y_0^2+(C-2A_1A_2+B_1)Y_0^3\) and imaginary part \(Y_0-A_1Y_0^2+O(Y_0^4)\); (3) gives \(C=B_2-B_1\). In this conformal coordinate the normal Laplacian is again flat after multiplying by \(|F_s'|^2\). The leading portion of \(D_s\) is still \(\partial_s-\tau\partial_{\arg\zeta}\): the higher coordinate terms contribute at least one extra degree.

Write \(v_j\) for the transverse terms. The first two are \(v_n=c(s)\operatorname{Im}\zeta^n\) and \(v_{n+1}=d(s)\operatorname{Im}\zeta^{n+1}\), since each is planar harmonic and zero on the reference line. Orthogonality gives even \(n\). At degree \(n\), the equation gives
\[
 \Delta_{\zeta}v_{n+2}=P(s)\operatorname{Im}\zeta^n
                      +Q(s)\operatorname{Re}\zeta^n,
 \qquad Q=n(2\tau c'+\tau'c).
\]
The indicated cosine component comes from applying \(-D_s^2\) to \(v_n\); the mass and potential terms are multiples of the sine component. A particular solution with zero on the horizontal line uses \((|\zeta|^2\operatorname{Re}\zeta^n-\operatorname{Re}\zeta^{n+2})Q/[4(n+1)]\) for the cosine forcing, and \(|\zeta|^2\operatorname{Im}\zeta^n P/[4(n+1)]\) for the sine forcing. The homogeneous remainder is a multiple of \(\operatorname{Im}\zeta^{n+2}\). On the graph (4), the order \(n+2\) contribution of \(v_n\) is \(-(-1)^{n/2}nc(B_2-B_1)Y_0^{n+2}\). The quadratic displacement term of \(v_n\) is real before taking the imaginary part, and the linear displacement term of \(v_{n+1}\) vanishes since the derivative of its sine harmonic in \(X_0\) is zero at \(iY_0\). The contribution of \(v_{n+2}\) is \((-1)^{n/2}QY_0^{n+2}/[2(n+1)]\). Their sum must be zero, which yields
\[
                2\tau c'+\tau' c=2(n+1)(B_2-B_1)c .
\tag{5}
\]
All computations concern finite Taylor polynomials of the coinciding physical jets. In particular the cubic coordinate only needs smooth dependence on \(s\). This reasoning requires no analytic reflection or analytic continuation through either physical wall. Multiplying (5) by \(\overline c\) and taking imaginary parts proves (2). Since \(a=nc\), the real part of the same product gives
\[
             (\tau |a|^2)'=2(n+1)(B_2-B_1)|a|^2 .
\tag{6}
\]
On a closed orthogonal rim with the same transverse order everywhere, take the co-normal continuously from the oriented arclength tangent and the reference normal. The frame and coefficients are periodic. Integration yields
\[
             \oint (B_2-B_1)|a|^2\,ds=0 .
\]
If the cubic difference has one weak sign and is nonzero somewhere on that rim, its weighted integral excludes a match. This test does not divide by \(\tau\), so the torsion may vanish.

## Reference-only consequences

On an open portion where \(a\ne0\), the ordinary derivative of a local argument of \(a\) is \(\operatorname{Im}(\overline a a')/|a|^2\). Condition (2) says that where this derivative is nonzero, an orthogonal intersection curve must be a line of curvature of the reference wall. Indeed \(\tau=-\langle e_x,\partial_s\nu\rangle\) vanishes precisely when the wall shape operator takes \(T\) into its own span. The condition is independent of the choice of orientation or constant phase of the experiment. If a closed orthogonal rim has nonzero leading coefficient at constant transverse order and \(\tau\) is nonzero on a dense subset, its leading flux phase is constant and has zero winding around the rim. Flat orthogonal planes allow a varying phase. For instance \(u=\sin(Ax)\sin(By)e^{i\gamma s}\), with positive \(A,B,\gamma\) and \(A^2+B^2+\gamma^2=k^2\), is a local Helmholtz model with \(\tau=0\) and a leading coefficient of phase \(\gamma s\). It is a model for the two wall jets.
