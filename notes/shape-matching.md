# How a hypothetical match changes under shape deformation

Let \(D_i\Subset D_o\) be smooth bounded obstacles with connected exteriors, and let \(\Omega=D_o\setminus\overline{D_i}\). Write \(\Gamma_j=\partial D_j\) and let \(\nu_j\) point out of \(D_j\). The shell normal is \(\nu_o\) on \(\Gamma_o\) and \(-\nu_i\) on \(\Gamma_i\). Set \(\lambda=k^2>0\), and use the far-field convention \(s(r\omega)=r^{-1}e^{ikr}A(\omega)+o(r^{-1})\).

Consider a differentiable path of both obstacles, of the common frequency \(\lambda_t\), and of the common incident direction \(d_t\). For \(j=i,o\), let \(h_j=V_j\cdot\nu_j\) be the real normal boundary velocity and let \(A_j(t)\) be its scattered far field. Define \(F(t)=A_i(t)-A_o(t)\) and \(w_t=u_i(t)-u_o(t)\) in the common exterior. Assume \(F(0)=0\). Then \(w_0=0\) there by Rellich. The restriction \(v=u_i(0)|_\Omega\) is a nonzero shell eigenfunction and its outer normal derivative agrees with that of \(u_o(0)\). For each \(q\in E_\lambda=\ker(-\Delta_\Omega^{\rm Dir}-\lambda)\) write \(g_{j,q}=\partial_{\nu_j}q|_{\Gamma_j}\); in particular \(g_{i,v}\) and \(g_{o,v}\) are the physical normal traces. [Shell mode and trace matching](shell-matching.md)

## Radiation for the differentiated difference

Choose a fixed sphere \(\Sigma\) enclosing both moving obstacles for all small \(t\). The incident waves cancel in \(w_t\), so, outside \(\Sigma\), the difference is the outgoing single and double layer of its Cauchy traces on \(\Sigma\) at wavenumber \(k_t\). Both traces of \(w_0\) are zero. Differentiating this fixed-surface representation kills every differentiated-kernel term, leaving outgoing layers of the differentiated traces at \(k_0\). Differentiating the far-field layer formula gives \(\dot w^\infty=F'(0)\). The differentiated field satisfies \((\Delta+\lambda_0)\dot w=-\dot\lambda w_0=0\) throughout the common exterior at \(t=0\). In particular \(F'(0)=0\) implies \(\dot w=0\) there, including its exterior Dirichlet trace on \(\Gamma_o\).

Here the Eulerian derivative is differentiated at fixed spatial points and its trace is taken on the reference boundary. Smooth domain paths have differentiable pulled-back direct solutions by the standard domain derivative. For simultaneous frequency and incident changes, one can use the same pulled-back combined-field inversion: variation of the incident wave is smooth on the compact surface, and variation of the wavenumber differentiates the Helmholtz kernels with their leading singularity fixed. Restriction to the fixed \(\Sigma\), away from all source surfaces, gives differentiable Cauchy traces there. [Kirsch, domain derivative, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf#page=4) · [Potthast, pulled-back operators and far-field differentiability](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/POT94.pdf)

## The deformation moment on the whole shell eigenspace

The material Dirichlet identity \(u_j(t)(x+tV_j(x)+o(t))=0\) gives \(\dot u_j=-h_jg_{j,v}\) on its own boundary. Tangential derivatives vanish there. Consequently in the reference shell
\[
 (\Delta+\lambda_0)\dot u_i=-\dot\lambda\,v,\qquad
 \dot u_i|_{\Gamma_i}=-h_i g_{i,v},\qquad
 \dot u_i|_{\Gamma_o}=\dot w|_{\Gamma_o}-h_o g_{o,v}.
\]
For the last equality, strict containment places \(\Gamma_o\) in the interior of the domain of the inner total field. Take the limit from the common exterior of the difference defining \(\dot w\).

Test the differentiated equation against \(\overline q\), for any \(q\in E_\lambda\). As \(q\) has zero Dirichlet values, Green's second identity gives
\[
\begin{aligned}
 -\dot\lambda\int_\Omega v\overline q\,dx
 &=-\int_{\Gamma_o}(\dot w-h_o g_{o,v})\overline{g_{o,q}}\,dS
   +\int_{\Gamma_i}(-h_i g_{i,v})\overline{g_{i,q}}\,dS .
\end{aligned}
\]
Thus the exact derivative identity at a match is
\[
 \int_{\Gamma_o}\dot w\,\overline{g_{o,q}}\,dS
 =\dot\lambda\int_\Omega v\overline q\,dx
   +\int_{\Gamma_o}h_o g_{o,v}\overline{g_{o,q}}\,dS
   -\int_{\Gamma_i}h_i g_{i,v}\overline{g_{i,q}}\,dS. \tag{1}
\]
The sign on the inner term is set by the inward shell orientation there. Incident-direction variation gives no interior source because the Helmholtz operator depends on \(\lambda\) alone.

The last two terms of (1) define a Hermitian form \(B(v,q)\) on \(E_\lambda\). If \(F'(0)=0\), the matched mode lies in the kernel of \(B+\dot\lambda I\) in an orthonormal eigenbasis. In particular, for fixed \(\lambda\), the form \(B\) must be singular. If both obstacles have the same axial and mirror symmetries and the deformation preserves them, \(B\) respects the symmetry sectors. A stationary even or odd standing-wave mode must satisfy the same matrix equation in its own sector. For axial incidence, rotation and reflection give both standing-wave equalities from the one plane-wave equality along a path preserving the symmetries and axial incidence. Each standing-wave mode has linearly independent real and imaginary parts in its own real shell eigenspace. The form \(B\) has a real matrix in a real eigenbasis, so first-order far-field stationarity with an adjustable frequency requires \(-\dot\lambda\) to occur with multiplicity at least two in each of the two real symmetry-sector matrices. A matrix with simple spectrum in either sector excludes such stationarity for the chosen velocities. [Independence of the real standing-wave modes](uniqueness.md)

Take \(q=v\). If \(h_o\ge0\), \(h_i\le0\), and at least one of these velocities is nonzero somewhere, then \(B(v,v)>0\). A strictly moving point gives an open surface patch with strict velocity sign. A physical normal trace cannot vanish identically on any such patch. Indeed zero Dirichlet and Neumann traces on a patch permit extension by zero across it as a distributional Helmholtz solution. The extension vanishes on one side, so local regularity and unique continuation would force the total field to vanish on the connected obstacle exterior, contradicting its nonzero plane wave at infinity. Continuity and positive area on open patches then give a strictly positive weighted integral. The same reasoning applies to shell eigenfunctions if the shell is connected. The positivity step for the continuous weighted trace is machine-checked with integrability, positive area of open patches, and a point of nonzero trace on the moving patch as inputs. [Lean sign of the paired moment](../InverseScattering/ShapeMoment.lean)

Consequently \(F'(0)\ne0\) for a nontrivial first-order shell expansion at fixed or increasing frequency, even if the incident direction varies. At fixed frequency the reversed signs give the corresponding result for a contraction. More precisely, put \(H=F'(0)\), \(A=A_o(0)\), and \(L=\dot\lambda\|v\|^2+B(v,v)\). Apply exterior Green's identity to \(\dot w\) and \(\overline{u_o(0)}\). The incident contribution at infinity is \(-4\pi H(d_0)\) by the outgoing representation, and the conjugate scattered contribution is \(2ik_0\int_{S^2}H\overline A\). The inner term in this exterior identity is \(+\int_{\Gamma_o}\dot w\,\overline{g_{o,v}}\), since the truncated exterior normal on \(\Gamma_o\) is \(-\nu_o\). It follows that
\[
 4\pi H(d_0)-2ik_0\int_{S^2}H(\omega)\overline{A(\omega)}\,d\omega=L,
 \qquad
 \|H\|_\infty\ge\frac{|L|}{4\pi+2k_0\|A\|_{L^1(S^2)}}.
\]
For \(L\ne0\), differentiability gives \(\|F(t)\|_\infty\ge \tfrac12\|H\|_\infty |t|\) for sufficiently small \(|t|\). [Frequency-only case and far-zone pairing](trace-perturbation.md#frequency-derivative-at-a-hypothetical-match)

For a connected shell the determinant condition also has a spectral consequence independent of the incident direction. A nontrivial first-order expansion makes the form \(B\) positive definite on the entire eigenspace. The multiple-eigenvalue Hadamard formula gives the one-sided derivatives of the Dirichlet cluster as the eigenvalues of \(-B\). Every branch moves strictly below \(\lambda_0\) for positive small \(t\), and above \(\lambda_0\) for negative small \(t\) by reversing the path. The rest of the spectrum stays away by continuity and the gap at \(\lambda_0\). Along this path, for all sufficiently small nonzero \(t\), the shell has no eigenvalue at the fixed matching frequency, so there is no far-field match for any direction. [Benguria–Levitin–Parnovski, Theorem 8.1](https://www.homepages.ucl.ac.uk/~ucahlep/Papers/chile.pdf#page=24) · [Suzuki–Tsuchiya, general multiple-eigenvalue perturbations](https://arxiv.org/abs/2309.00273)

## A symmetry-preserving motion that precludes frequency compensation

Assume the shell is connected and restrict the two parity spaces to functions invariant under rotations about the axis. A smooth outer normal velocity \(h_o\) invariant under rotations and equatorial reflection can be chosen so that both parity matrices of \(B\) have simple spectrum, with \(h_i=0\). Such velocities are open and dense in the space of smooth symmetry-preserving outer normal velocities.

To see this, fix one parity and a real orthonormal shell basis \(q_1,\ldots,q_m\) of that parity. The vectors \(r(x)=(g_{o,q_1}(x),\ldots,g_{o,q_m}(x))\) span \(\mathbb R^m\) as \(x\) ranges over any open boundary patch. Otherwise a nontrivial linear combination of the \(q_j\) would have zero Cauchy data on that patch and vanish identically in the connected shell. Choose points \(x_1,\ldots,x_m\) giving a basis of such vectors. The rank-one matrix \(r(x_j)r(x_j)^{\mathsf T}\) is a limit of the matrices obtained by weighting a nonnegative normalized smooth bump near \(x_j\). Averaging the bump over the rotation and reflection group leaves every entry of its matrix unchanged, since all products \(g_{o,q_a}g_{o,q_b}\) within that parity are invariant.

There is a positive linear combination of the \(m\) rank-one matrices with simple spectrum. Starting with the first one, add each successive matrix with a sufficiently small positive coefficient. The earlier distinct positive eigenvalues remain distinct by continuity, and the new independent vector increases rank by one while its new positive eigenvalue lies below the earlier ones. After \(m\) additions the matrix is positive definite with simple spectrum. Approximating the rank-one matrices by the averaged bumps preserves simplicity. This constructs a smooth invariant velocity for the chosen parity. Along the line segment between the velocities constructed for the two parities, both discriminants are polynomials in the segment parameter. Each is nonzero at one endpoint, so any parameter outside their finite zero sets gives a velocity with both spectra simple. A line toward such a velocity from any other invariant velocity proves density. Continuity of the matrices and eigenvalue gaps gives openness.

For these perturbations, a stationary equal-far-field path through a hypothetical axial match cannot be restored by choosing \(\dot\lambda\). A scalar frequency derivative cannot place the two independent physical modes in the same one-dimensional kernel within either parity. This gives an open dense class of infinitesimal motions with this property. It tests paths through a match and leaves the existence of the original pair open.

## Common translations, rotations, and dilations

For a real affine vector field \(X\), use the first-order operator \(X\cdot\nabla\) on a homogeneous shell eigenfunction \(p\in E_\lambda\). Its boundary value is \((X\cdot\nu_j)g_{j,p}\) on \(\Gamma_j\). With the same Green identity,
\[
 B_X(p,q)
 :=\int_{\Gamma_o}(X\cdot\nu_o)g_{o,p}\overline{g_{o,q}}\,dS
  -\int_{\Gamma_i}(X\cdot\nu_i)g_{i,p}\overline{g_{i,q}}\,dS
 =-\int_\Omega\overline q\,[\Delta,X\cdot\nabla]p\,dx .
\]
For translations \(X=a\) and infinitesimal rotations \(X=b\times(x-x_0)\), the commutator is zero. These give equality of the two boundary force and torque integrals for every mode pair. For \(X=x-x_0\), the dilation commutator is \(2\Delta\), hence
\[
 B_{x-x_0}(p,q)=2\lambda\int_\Omega p\overline q\,dx .
\]
A common dilation therefore has nonzero far-field difference derivative at fixed frequency at a match, even when neither boundary is star-shaped. If the frequency varies, (1) implies stationarity along an infinitesimal common dilation only when \(\dot\lambda=-2\lambda\), the rate of inverse scaling of the frequency squared. [Rellich commutator method](https://arxiv.org/abs/math/0202140)

The force and torque equations already hold for all shell eigenfunctions at this eigenvalue. Common translations preserve any exact far-field equality, because translating both obstacles by \(a\) multiplies both amplitudes by the same factor \(e^{ik(d-\omega)\cdot a}\). Common rotations about the incident axis also preserve equality. The commutator identity alone provides no contradiction for a stationary shell with arbitrary multiplicity.

## One moving boundary at fixed frequency and incidence

For any smooth sound-soft obstacle, the far-field derivative in a normal direction \(h\) is the far field of an outgoing solution with Dirichlet data \(-h\,\partial_\nu u\). If the derivative is zero, Rellich and exterior unique continuation give a zero outgoing derivative field, hence \(h\,\partial_\nu u=0\). If \(h\) were nonzero, it would be nonzero on an open patch, contradicting boundary Cauchy uniqueness for the physical total field by the argument above. Thus the far-field derivative is injective on real normal velocities, including sign-changing ones. Tangential velocities give zero first-order shape change. In particular, varying either one of a putative matching pair's boundaries by any nonzero normal velocity, with the other boundary and the physical parameters fixed, breaks the match to first order. For simultaneous motions, a given velocity of one boundary can have at most one compensating velocity of the other at first order. [Kirsch, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf#page=4)

In a smooth normal-graph chart the matching set is closed by continuity and has empty interior by such a one-boundary perturbation. A local statement of arbitrary finite codimension follows in a \(C^1\) Banach chart of the forward map. For any \(N\), choose \(N\) independent smooth outer normal velocities. Their \(N\) far-field derivatives are independent over \(\mathbb R\). Real and imaginary evaluations separate their span, so \(N\) such evaluations can be chosen with an invertible matrix on the selected derivatives. Apply these evaluations to the nonlinear far-field difference and use the implicit function theorem. Their vanishing defines a local submanifold of codimension \(N\) that contains the matching pairs. This is a statement about local rarity. Isolated matching pairs may satisfy these conditions. [Potthast, differentiability of the forward map](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/POT94.pdf)
