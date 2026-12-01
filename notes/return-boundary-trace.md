# A lower bound for the actual boundary values on a returning arc

Let \(I\) be a bounded smooth connected test domain in three dimensions with \(\lambda=\lambda_2(I)>k^2>0\). Let \(C\) be a smooth sound-soft obstacle with connected exterior \(X_C\) and physical total \(U\) for one traveling incident plane wave. Choose a connected component \(W\) of \(I\setminus\overline C\) and a nonempty open \(V\Subset W\). Set \(E=\partial W\cap\partial I\cap X_C\) and \(F=\{x\in E:U(x)\ne0\}\). Only these points on \(\partial I\) can carry nonzero boundary values from \(W\).

Choose a real phase \(v=\Re(\xi U)\) with \(|\xi|=1\) and \(\int_V v=0\). Such a phase exists and \(v\) is nontrivial in \(V\) by unique continuation and the traveling incident phases at infinity. Put \(a=\min(\|v_+\|_{L^2(V)},\|v_-\|_{L^2(V)})>0\). Then
\[
             \int_F |v|\,dS\ \ge\
  \frac{a}{C_I\left(|V|^{1/2}C_V+
          k^2 S/[(1-k^2/\lambda)\sqrt\lambda]\right)}=:c_V>0 .
 \tag{1}
\]
Here \(S\) is the zero-extension Sobolev constant \(\|z\|_6\le S\|\nabla z\|_2\) in \(\mathbb R^3\). The fixed-domain constant \(C_I\) bounds \(\|\partial_\nu(-\Delta_{I,D})^{-1}g\|_\infty/\|g\|_6\), where the inverse is the zero-Dirichlet Poisson solver. One may take \(C_V=|B_{d/2}|^{-5/6}\) for \(d=\operatorname{dist}(\overline V,\partial I)>0\). The lower bound uses the actual field on \(V\) and no upper bound for its amplitude elsewhere. In particular it applies if the unknown chamber's first Dirichlet eigenvalue is exactly \(k^2\).

## Positive and negative tests on the unknown chamber

Set \(f=|v|\) on \(E\), zero on the rest of \(\partial I\). It is continuous: on \(\partial I\cap X_C\) the component of \(I\setminus\overline C\) adjoining the local interior side is locally constant, and at \(\partial C\) the physical field tends to zero. It is zero in a neighborhood of each point in \(C\). Choose smooth nonnegative majorants \(f_\epsilon\) converging to \(f\) uniformly on the fixed compact surface. Let \(h\ge0\) be the harmonic extension of \(f_\epsilon\) to \(I\). The quantities \(z_\pm=(\pm v-h)_+\) vanish continuously on all of \(\partial W\) and belong to \(H^1_0(W)\). Their positive-level truncations have compact support inside \(W\) and converge in \(H^1\) by the Sobolev chain rule. This permits irregular boundary contacts.

Testing the two equations for \(v,h\) gives, for each sign,
\[
    \|\nabla z_\pm\|_2^2=k^2\int_W(z_\pm+h)z_\pm .
\]
If both are nonzero, their disjoint positive sets and the Sobolev chain rule give zero mass and gradient cross terms. Extend them by zero to \(I\). Their two-dimensional trial space has maximal Rayleigh quotient at least \(\lambda_2(I)\); consequently at least one sign satisfies \(\|\nabla z\|_2^2\ge\lambda\|z\|_2^2\). For that sign Hölder and Sobolev give
\[
 (1-k^2/\lambda)\|\nabla z\|_2^2
       \le k^2\|h\|_{6/5}\|z\|_6
       \le k^2 S\|h\|_{6/5}\|\nabla z\|_2 .
\]
Thus its \(L^2\) norm is bounded by \(k^2 S\|h\|_{6/5}/[(1-k^2/\lambda)\sqrt\lambda]\). If some sign gives \(z=0\), that sign already satisfies the same upper bound. On \(V\), \((\pm v)_+\le z+h\); hence \(a\le\|z\|_2+|V|^{1/2}\sup_V h\).

For \(g\in L^6(I)\) elliptic \(W^{2,6}\) regularity on the fixed smooth domain and the Sobolev embedding in dimension three bound the normal derivative of the Dirichlet Poisson solution by \(C_I\|g\|_6\). Green's identity gives \(\int_I hg=-\int_{\partial I} f_\epsilon\,\partial_\nu(-\Delta_{I,D})^{-1}g\), first for smooth \(g\) and then by density. Duality yields \(\|h\|_{6/5}\le C_I\|f_\epsilon\|_{L^1(\partial I)}\). The harmonic mean-value property and Hölder on balls of radius \(d/2\) give \(\sup_V h\le C_V\|h\|_{6/5}\). Letting \(\epsilon\to0\) proves (1).

## Area of the return and physical Neumann pressure

Let \(g_C=\partial_{\nu_C}U\) be the physical total Neumann trace, with the obstacle-outward normal. Put \(A=\mathcal H^2(F)\), \(L_I=\sup_{y\in\mathbb R^3,r>0}|\partial I\cap B_r(y)|/r^2<\infty\). A finite smooth graph cover and compactness give this uniform area growth for all centers. For any \(y\), layer-cake integration bounds \(\int_F |x-y|^{-1}\,dS_x\) by \(\int_0^\infty\min(A,L_I/t^2)\,dt=2\sqrt{L_I A}\). The outgoing single-layer representation \(U=e^{ikd\cdot x}-S_k g_C\) on \(F\subset X_C\) therefore gives
\[
                 c_V\le A+\frac{\sqrt{L_I A}}{2\pi}
                              \|g_C\|_{L^1(\partial C)} .           \tag{2}
\]
If \(G\) is any upper bound for \(\|g_C\|_1\) and \(B=\sqrt{L_I}\,G/(2\pi)\), this implies the positive geometric lower bound \(A\ge[2c_V/(\sqrt{B^2+4c_V}+B)]^2\). A shrinking return must cost physical Neumann mass of order at least \(A^{-1/2}\) when \(c_V\) stays fixed. Formula (2) does not use the minimum separation of the two walls and tolerates contacts on the boundary of \(F\).

For example, for candidates strictly star-shaped about points \(z_C\), with common support margin \(\inf_{\partial C}(x-z_C)\cdot\nu_C\ge h_0>0\), radius \(\sup_{\partial C}|x-z_C|\le R_0\) and \(|C|\le V_0\), one may take \(G=6V_0(1+2kR_0)/h_0^2\). The star-combined coercivity bound and plane-wave forcing give \(\|g_C\|_2\le2(1+2kR_0)|\partial C|^{1/2}/h_0\); the divergence theorem gives \(h_0|\partial C|\le3|C|\). The interior volume and radius bounds hold with fixed values for candidates contained in a fixed outer obstacle and centers inside each candidate. [Spence–Chandler-Wilde–Graham–Smyshlyaev, Theorem 1.1 and Eqs. (1.16)–(1.18)](https://people.bath.ac.uk/eas25/papers/scom.pdf)

## Common observation set for axis-avoiding quartic matches

Fix \(c>0\), \(k>0\), and \(d=\pm e_3\). With \(r=|x|\) and \(z=x_3\), take the outer and inner radial solids
\[
 D=\{r^2+z-c<r\},\qquad I=\{r^2+z-c<-r\}.
\]
Require \(\lambda_2(I)>k^2\) for the full three-dimensional variational Dirichlet spectrum, counting multiplicities. At \(c=1,\ k=6\) this follows from the [certified shifted circumball](quartic-inner-unrestricted-at-six.md#shifted-balls-and-the-two-spectral-bounds). Consider a nonempty subfamily of bounded connected smooth sound-soft comparison domains \(C\) with connected exteriors, \(\overline C\subset D\), and \(\partial C\) disjoint from the nonnegative axis. Each comparison has the same full complex far field as \(D\) for the specified traveling wave \(e^{ikd\cdot x}\).

The signed [physical first-transfer theorem, fact 44da4a40bd3ba0e6](../experiments/danus/single-wave-uniqueness/quartic-inner-wall-transfer-review/44da4a40bd3ba0e6.md) gives rotation invariance and a physical nodal cap on the known inner wall through its north pole \(p_N=(\sqrt{1+c}-1)e_3\). Take \(W\) to be the component of \(I\setminus\overline C\) adjacent to that cap. The part of the free half-meridian connected to \(p_N\) has zero comparison trace by analytic continuation within \(X_C\). Thus the nonzero wall set \(F\) in (1) lies on returning wall portions of that same \(W\).

The signed [finite-realization theorem, fact d8352ab801b2abc0](../experiments/danus/signed-runs/return-boundary-trace/predecessors/d8352ab801b2abc0.md) applies to the fixed reference \(D,k,d\) and the connected smooth class with connected exteriors. In particular this subfamily is finite. Let \(G\) be the unbounded component of the complement of the union of its closed solids. The nonnegative axis lies in \(G\): it misses all the walls, each candidate is bounded, and the ray reaches infinity. At \(p_N\) a small ball lies outside the finite union and belongs to \(G\) by connectedness and the clear ray. Its interior side in the convex \(I\) is nonempty and connected, and lies in \(W\) for every candidate. Choose a nonempty open \(V\) compactly inside this side. Rellich's lemma and continuation identify all the physical totals on \(G\); thus they have the same values on \(V\). We may use one phase \(\xi\), one \(a>0\), and one positive constant \(c_V\) in (1) for the entire subfamily.

Equations (1) and (2) then give the same strictly positive return-trace threshold for all these candidates. They give a uniform positive return-area bound in any subclass with the stated uniform Neumann-mass bound, including the strictly star-shaped class described above. The common \(V\) and the field values on it are implicit even at \(c=1,\ k=6\).

The revised native review verifies both estimates and the common quartic observation set, using the two signed prerequisites above. [Signed fact](../experiments/danus/signed-runs/return-boundary-trace/2485c8ba7f3cae8b.md) · [Accepted review receipt](../experiments/danus/signed-runs/return-boundary-trace/receipt.json) · [Original review receipt](../experiments/danus/signed-runs/return-boundary-trace/original/receipt.json)

The [Lean integral bounds](../InverseScattering/ReturnBoundaryKernel.lean) include the layer-cake split, its optimized constant and the reciprocal-distance corollary under quadratic ball growth. The geometric and elliptic estimates above are paper arguments.
