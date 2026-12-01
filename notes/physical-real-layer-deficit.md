# A linear real layer deficit for actual plane-wave densities

Fix \(k>0\) and normalize Newtonian capacity by \(\operatorname{cap}(\overline B_a)=a\). There are smooth connected sound-soft solids \(D_a\) with connected exterior and \(c_a=\operatorname{cap}(\overline D_a)\downarrow0\) along a sequence, with the following property. For the actual physical plane wave \(p(x)=e^{ikx_2}\), let \(d\mu_a=\partial_{\nu_{D_a}}u_a\,dS\), let \(G_0\mu=(4\pi|\cdot|)^{-1}*\mu\), and use the energy norm \(\|\mu\|_{\mathcal E}=\|\nabla G_0\mu\|_2\). For \(Q_k(x)=(e^{ik|x|}-1)/(4\pi|x|)\), some constant \(b>0\) independent of \(a\) satisfies
\[
 -\operatorname{Re}\iint Q_k(x-y)\,d\mu_a(y)\,d\overline{\mu_a}(x)
                 \ge b\, k c_a\,\|\mu_a\|_{\mathcal E}^2. \tag{1}
\]
Thus the linear loss in a diameter-free real coercivity estimate persists after deleting the constant imaginary term, even for physical single-plane-wave densities. It comes from two separated positively charged lobes.

## Connected small lobes and electrostatic charge

Work at \(k=1\) by scaling. Let \(z=x_1\) and \(\rho=\sqrt{x_2^2+x_3^2}\). Center the two lobes at \(x_\pm=\pm(\pi/2)e_1\). Form a solid of revolution with cross section \(\rho^2<h_a(z)\). On the exterior side of either center its profile is exactly the corresponding sphere of radius \(a\), ending at a spherical pole. On the interior side interpolate the squared spherical radius \(a^2-t^2\), where \(t\) is the distance in \(z\) from that center, to the constant \(\epsilon_a^2\) between \(t=a/3\) and \(2a/3\) using a smooth cutoff taking values in \([0,1]\). Here \(\epsilon_a=a e^{-1/a^2}\). The two interpolations are disjoint for small \(a\). The same pattern at both ends gives reflection symmetry in \(z\). The profile is smooth and positive in the open axial interval, and the two pole neighborhoods are spherical. The resulting solid and its exterior are connected. For the latter, an exterior point on any fixed axial slice can move out radially to a cylinder enclosing the whole solid. The solid contains both radius-\(a/3\) balls. It is contained in the union of the radius-\(2a\) balls and the radius-\(\epsilon_a\) tube around the segment joining their centers.

Enlarge the tube plateau slightly, keeping its radius a fixed multiple of \(\epsilon_a\), and use a transverse logarithmic cutoff to zero at radius \(a\), multiplied by an axial cutoff equal to one on a neighborhood of the segment. The squared gradient norm is \(O(a^2)\) and the squared \(L^2\) norm is \(O(a^3)\). Indeed the transverse energy is \(O(1/\log(a/\epsilon_a))\), and the squared \(L^2\) radial integral is \(O(a^2/\log^2(a/\epsilon_a))\) plus the negligible plateau area. The latter estimate follows by substituting \(s=\log(a/\rho)\) in the transition integral. The derivative of the compact axial factor contributes only a fixed multiple of the radial squared \(L^2\) norm. In particular the closed neck tube has capacity \(O(a^2)\). Add cutoffs equal to one on neighborhoods of the two radius-\(2a\) balls, supported on the radius-\(3a\) balls, and truncate the sum at one. The resulting \(\eta_a\) is one near \(\overline D_a\), is supported in \(|x_2|\le3a\), and satisfies
\[
      \|\nabla\eta_a\|_2=O(\sqrt a),\qquad \|\eta_a\|_2=O(a^{3/2}). \tag{2}
\]
All cutoffs may be smoothed slightly with enlarged plateaus. Together with the contained balls, the capacity trial (2) gives \(a/3\le c_a\le C a\).

Let \(\mu_0\) be the positive electrostatic charge normalized by \(G_0\mu_0=1\) on \(\overline D_a\), so its mass and squared energy are \(4\pi c_a\). For any compact set \(S\), let \(\nu=\mu_0|_S\). Then \(0\le G_0\nu\le G_0\mu_0\le1\), so \(\|\nu\|_{\mathcal E}^2\le \nu(S)\). Testing against capacitary trials of \(S\) gives \(\nu(S)\le\|\nu\|_{\mathcal E}\sqrt{4\pi\operatorname{cap}(S)}\), hence \(\nu(S)\le4\pi\operatorname{cap}(S)\). In particular only \(O(a^2)\) of the charge is outside the two radius-\(2a\) balls. Electrostatic symmetry puts a positive multiple of \(a\) on each lobe for small \(a\). Distances between these two parts tend uniformly to \(\pi\), where \(\operatorname{Re}Q_1(\pi)<0\). The real kernel is nonpositive elsewhere, and the charge is positive. Thus for some \(b_0>0\),
\[
      -\operatorname{Re}\iint Q_1(x-y)\,d\mu_0(y)d\mu_0(x)\ge b_0 a^2. \tag{3}
\]

## Transfer to the physical outgoing charge

Write \(\mu=\mu_a\) for the actual normal density at \(k=1\). Its physical continuous layer trace is \((G_0+Q_1*)\mu=p\) on the wall. The diameter-free layer bound for \(c_a=O(a)\) gives \(\|\mu\|_{\mathcal E}=O(\sqrt a)\) and operator bound \(O(a)\) for the \(Q_1\) pairing on sources supported on \(\overline D_a\). The electrostatic charge is also supported on the smooth wall. [Diameter-free bilinear and physical-density bounds](diameter-free-layer-energy.md)

The propagation direction \(e_2\) is perpendicular to the lobe separation. On the support of \(\eta_a\) we have \(|p-1|\le3a\) and \(|\nabla p|=1\), so \(\|\nabla(\eta_a(p-1))\|_2=O(a^{3/2})\) from (2). Put \(\xi=\mu-\mu_0\). Subtract the two wall traces and pair with \(\overline\xi\) to obtain
\[
 \|\xi\|_{\mathcal E}^2
   =\int \eta_a(p-1)\,d\overline\xi
       -\iint Q_1(x-y)\,d\mu(y)d\overline\xi(x).
\]
Electrostatic energy duality and the bilinear layer estimate give \(\|\xi\|_{\mathcal E}=O(a^{3/2})\). In the quadratic layer pairing the replacement of \(\mu_0\) by \(\mu\) therefore costs \(O(a)\cdot O(\sqrt a)\cdot O(a^{3/2})=O(a^3)\). Equation (3) yields a real deficit at least \(b_0a^2/2\) for small \(a\). Since \(c_a\le Ca\) and \(\|\mu\|_{\mathcal E}^2\le Ca\), this is (1) at \(k=1\).

For general \(k\), dilate each dimensionless solid by \(1/k\). Both the quadratic layer pairing and the electrostatic squared energy of the physical normal measure scale by \(1/k\), while \(kc_a\) equals the original dimensionless capacity. This proves (1) at the stated frequency. A decreasing-capacity subsequence may be taken since \(c_a\asymp a\). These examples retain fixed separation in wavelengths as their capacity shrinks.
