# One axial boundary operator suffices on the full axisymmetric trace space

Let \(D\Subset O\) be smooth sound-soft solids of revolution with common axis, connected exteriors and \(O\) connected. Let \(T\) be the complex axisymmetric Dirichlet shell eigentrace space on \(\Gamma=\partial O\) at a given \(k^2>0\). A mirror plane is optional. Only the axisymmetric part of the exterior Dirichlet-to-Neumann operator is needed in this test. Write \(\mathcal P g=S_\Gamma g|_O\) and \(Z=\mathcal D_{e_z}\) as in the [boundary generator identity](boundary-generators.md). Let \(q\ne0\) be the outer Neumann trace for the incident beam \(e^{ikz}\).

* If \(O\) meets the axis, the two obstacles have identical far fields for that beam if and only if \((Z-ik)g=0\) for some nonzero \(g\in T\).
* If \(\overline O\) misses the axis, choose *any* interior point \(p\) with cylindrical radius \(\rho_p>0\) and put \(\ell(g)=\rho_p e^{-ikz_p}\partial_\rho\mathcal P g(p)\). The exact test is \((Z-ik)g=0,\ \ell(g)=0\) for some nonzero \(g\in T\). This extra scalar is an integral against the known free kernel on the outer wall. It requires no inner or exterior field sample.

In either case the surviving space on the whole wall is precisely \(\mathbb C q\). In particular, the tests apply at arbitrary even and odd multiplicity. In a surface-orthonormal shell trace basis, form the Gram matrix of \((Z-ik)g\) and, when specified, add the rank-one matrix \(\ell^*\ell\). A zero smallest eigenvalue is equivalent to a match if \(T\ne0\). Exterior Dirichlet solves have only azimuthal order zero. The rectangular [parity contraction](parity-generator-pencil.md) gives an alternative normalization with an explicit angular distance bound.

## Removing the one spurious solution on a torus

For smooth axisymmetric \(g\), \(Zg=ikg\) is equivalent to \(\partial_z u=ik u\) for \(u=\mathcal P g\). On the subset of \(O\) off the axis write \(h=e^{-ikz}u\). The axial equation gives \(h_z=0\); the cylindrical Helmholtz equation gives \(\partial_\rho(\rho h_\rho)=0\). Rotation invariance and \(h_z=0\) then make all components of the gradient of \(\rho h_\rho\) zero. Removing the axis from the connected three-dimensional open set leaves it path connected: one can perturb the interior vertices of any polygonal path inside finitely many small open balls so each segment avoids the axis. Subdivide first if necessary, and choose generic off-axis vertices; horizontal projections of endpoints of each segment then avoid a segment through the origin. Thus \(\rho h_\rho=B\) and \(h-B\log\rho=A\) globally, with complex constants \(A,B\). This argument allows meridian sections with disconnected vertical fibers.

[AxialLogMode](../InverseScattering/AxialLogMode.lean) proves the two-variable radial formula on an open preconnected meridian and both tests eliminating its logarithmic coefficient. An interior point on the axis forces \(B=0\) by smoothness. If a smooth rotational wall meets the axis, its tangent plane there is horizontal by rotation invariance, and the solid contains nearby axial points on one side of the wall graph. Thus when \(O\) misses the axis its compact closure is separated from it. In that case *both* \(e^{ikz}\) and \(e^{ikz}\log\rho\) are smooth interior solutions and have independent representing densities by the layer bijection. The functional \(\ell\) extracts exactly \(B\) on this two-dimensional kernel. This explains the extra scalar at toroidal topology. Finally the exact shell Cauchy criterion identifies \(q\in T\) with equality of the two far fields. [Shell gluing and its Lean formulation](shell-matching.md)

## A surface norm for the scalar test

Write \(X=-x_2\partial_{x_1}+x_1\partial_{x_2}\), a globally smooth vector field tangent to \(\Gamma\). The stacked boundary operators \((Z-ik,X)\) form an injectively elliptic first-order system. Away from the axis choose an orthonormal meridian tangent and an azimuthal tangent and decompose a real cotangent vector as \((\xi_s,\xi_\varphi)\). From the exterior DtN symbol the squared symbol norm is
\[
 \xi_s^2(\tau_z^2+\nu_z^2)+(\nu_z^2+\rho^2)\xi_\varphi^2
                =\xi_s^2+(\nu_z^2+\rho^2)\xi_\varphi^2 .
\]
At a pole \(|\nu_z|=1\), so the first component alone is elliptic there. This proves global injectivity on nonzero cotangent vectors, hence a uniform lower bound on the compact unit cosphere. On axisymmetric \(H^1\) densities \(Xg=0\). The elliptic estimate with an \(L^2\) remainder, compact embedding, and elliptic regularity give
\[
 \operatorname{dist}_{H^1}(g,\mathbb C q)
 \asymp \big(\|(Z-ik)g\|_{L^2}^2+|\ell(g)|^2\big)^{1/2},
\]
omitting \(\ell\) in the axis-intersecting case. The functional is bounded even on \(L^2\), since \(p\) has positive wall distance. For the lower residual bound, otherwise take unit vectors orthogonal to the smooth kernel with residual tending to zero. A subsequence converges in \(L^2\), the elliptic estimate upgrades this to \(H^1\) convergence, and the limit is both a unit kernel vector and orthogonal to the kernel. The reverse inequality follows by boundedness. The implicit constants depend on the actual wall, \(k\), and the point if used. [Exterior DtN sign and elliptic estimate](boundary-generators.md#ellipticity-and-a-quantitative-angle-with-the-shell-space)
