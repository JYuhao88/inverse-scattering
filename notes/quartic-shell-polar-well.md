# Fixed-index axial eigenvalues of the quartic shell

Consider the [nested quartic pair](../experiments/danus/single-wave-uniqueness/benchmark-results/af5a7656bc615b94.md) with \(c=L^2>1/4\), and restrict the real Dirichlet Laplacian of its shell \(\Omega_L\) to functions invariant under rotations about the pair's axis. Let \(\lambda_j^{(0)}(L)\) be its ordered eigenvalues with multiplicity, starting at \(j=1\). For each fixed \(j\),
\[
 \lambda_j^{(0)}(L)
 =\pi^2-\frac{\pi^2}{L}
   +(4j-2)\frac{\pi}{\sqrt2}L^{-3/2}+o(L^{-3/2}).
 \tag{1}
\]
Thus the first \(J\) axisymmetric shell eigenvalues are simple for all sufficiently large \(L\), for each fixed \(J\). For axial incidence any strict match supplies two independent axisymmetric real Dirichlet eigenfunctions of the shell, so the levels covered by this assertion cannot support a match. This is a fixed-index statement.

## Reduction to a separated form

Let \(\mu=\cos\theta\), with \(\theta\) measured from the positive axis. The inner radius and thickness are
\[
 R_i=\frac{-1-\mu+\sqrt{(1+\mu)^2+4L^2}}2,\qquad
 h=R_o-R_i
 =1+\frac{\sqrt{(1-\mu)^2+4L^2}-\sqrt{(1+\mu)^2+4L^2}}2.
\]
Taylor expansion on \(|\mu|\le1\), also differentiated there, gives \(R_i=L+O(1)\), \(\nabla R_i=O(1)\), and \(h=1-\mu/(2L)+O(L^{-3})\) uniformly in \(C^1(S^2)\). In particular \(\nabla h=O(L^{-1})\).

Set \(t=(r-R_i)/h\), and write \(r u(r,\omega)=h(\omega)^{-1/2}v(t,\omega)\). The map preserves the \(L^2\) norm with flat radial measure \(dt\) and spherical area \(d\omega\). Radial integration by parts uses the two zero Dirichlet traces to give \(\int r^2|u_r|^2\,dr=\int|\partial_r(ru)|^2\,dr\) at each angle. Angular differentiation in the original spatial form is at fixed \(r\). Consequently the exact Dirichlet form is
\[
 \int_0^1\!\int_{S^2}\!\left[
 h^{-2}|v_t|^2+
 r^{-2}\left|\nabla_\omega v
 -h^{-1}(\nabla R_i+t\nabla h)v_t-\tfrac12(\nabla\log h)v\right|^2
 \right]d\omega\,dt .
 \tag{2}
\]
Here \(r=R_i+t h\). The common form domain has zero traces at \(t=0,1\). Rotational invariance is imposed in the angular variable, with the usual spherical Sobolev domain at the poles.

The inequality \(|X+Y|^2\ge(1-\epsilon)|X|^2-\epsilon^{-1}|Y|^2\), and its upper counterpart with \(1+\epsilon\) and \(1+\epsilon^{-1}\), apply to the angular term. Since \(r^{-2}=L^{-2}(1+O(L^{-1}))\) and the coefficients of \(v_t,v\) in the angular correction are bounded, take \(\epsilon=L^{-1/4}\). There is a constant \(C\) such that the exact form is between the two separated forms
\[
 \int_0^1\!\int_{S^2}\!\left[
 (h^{-2}\pm CL^{-7/4})|v_t|^2
 +L^{-2}(1\pm CL^{-1/4})|\nabla_\omega v|^2
 \pm CL^{-7/4}|v|^2
 \right]d\omega\,dt .
 \tag{3}
\]
Use the minus signs for the lower bound. Separation in \(t\) now diagonalizes in the ordinary Dirichlet sine basis. The \(n\ge2\) radial blocks start at \(4\pi^2-O(L^{-1})\), since the angular energy is nonnegative for large \(L\). In the first block, after shifting by \(\pi^2-\pi^2/L\), the angular potential is \(\pi^2(1+\mu)/L+O(L^{-7/4})\) uniformly. Its kinetic term is \(L^{-2}(1+O(L^{-1/4}))\) times the axial spherical energy.

## The polar limit

Let \(s=\pi-\theta\) be distance to the south pole, \(\epsilon=L^{-1/4}\), and \(\rho=s/\epsilon\). Remove the common angular norm factor \(2\pi\epsilon^2\). After multiplication of the shifted first-block forms by \(L^{3/2}\), the kinetic coefficient is \(1+O(\epsilon)\), the radial measure density is
\[
 m_\epsilon(\rho)=\frac{\sin(\epsilon\rho)}{\epsilon},
 \qquad 0<\rho<\pi/\epsilon ,
\]
and the potential is \(\pi^2(1-\cos(\epsilon\rho))/\epsilon^2+O(\epsilon)\). The errors here are uniform form perturbations of the stated coefficient and potential. On every fixed bounded radial interval, \(m_\epsilon(\rho)/\rho\to1\) uniformly, and the potential tends uniformly to \((\pi^2/2)\rho^2\). Globally the principal potential is bounded below by \(2\rho^2\), since \(1-\cos s\ge 2s^2/\pi^2\) for \(0\le s\le\pi\).

Min–max convergence follows directly. For the upper bound use compactly supported radial approximations to the first oscillator eigenfunctions in its energy norm, then take \(\epsilon\to0\). These trials also show that the first fixed number of eigenvalues of (3) belong to the first transverse block for large \(L\). For the lower bound extract normalized low angular eigenfunctions of each comparison form along a liminf subsequence. Their energies bound the second radial moments uniformly, so their norm outside \(\rho\le R\) is \(O(R^{-2})\) in square. On each fixed disk their radial realizations are \(H^1\)-bounded in \(\mathbb R^2\) by local equivalence of \(m_\epsilon\) to \(\rho\). Rellich compactness, a diagonal subsequence and the tail bound give orthonormal limits for measure \(\rho\,d\rho\). Local weak lower semicontinuity and increasing exhaustion by disks then bound the oscillator form of every fixed linear combination by the limiting energy bound for that combination. Min–max proves the required lower bound. The \(O(\epsilon)\) terms do not affect either limit.

The limit is the radial subspace of \(-\Delta_{\mathbb R^2}+(\pi^2/2)|x|^2\). For \(\gamma=\pi/\sqrt2\), its radial eigenfunctions are \(e^{-\gamma\rho^2/2}L_n(\gamma\rho^2)\), where \(L_n\) are the Laguerre polynomials. Substitution in the radial ODE gives eigenvalues \((4n+2)\gamma\), \(n=0,1,\dots\), and their completeness follows from Laguerre orthogonality and completeness in \(L^2(e^{-t}dt)\) under \(t=\gamma\rho^2\). The eigenvalues are strictly ordered. Applying this to the two bounds (3) and then min–max to (2) gives (1).

## Why this does not imply generic simplicity for the whole spectrum

The wall maps and coefficients are analytic in \(L>1/2\), so the fixed-domain form representation has analytic spectral branches locally. The estimate (1) controls ordered indices held fixed as \(L\to\infty\). An analytic branch that stays multiple can cross simple branches and enter higher ordered indices; (1) gives no bound on that index.

For example, take the diagonal compact-resolvent analytic family on \(\ell^2(\mathbb N)\oplus\mathbb C^2\) with eigenvalues \(1+jL^{-3/2}\) on the coordinates \(j\ge1\), and eigenvalue \(2\) on the last two dimensions. Every fixed ordered initial segment is simple for all sufficiently large \(L\). The double branch at \(2\) nevertheless persists for every \(L\), with ordered index tending to infinity. The family can be taken on the common domain \(\sum j^2|u_j|^2<\infty\), and even its eigenbranches are nonincreasing. Thus a global generic conclusion for the quartic shell needs an additional argument that excludes persistent multiple branches or controls their ordered indices.
