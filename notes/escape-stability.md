# Nonspherical inner obstacles with a zero-free escape curve

Fix \(a,k>0\) with \(ka\le 2\pi+1/20\) and \(0<\alpha<1\). There is a \(C^{2,\alpha}\) neighborhood of the identity among smooth ambient perturbations of \(B_a(c)\) such that each perturbed inner obstacle has a zero-free escaping curve for every incident plane-wave direction. Consequently none has the same complex far field as any smooth bounded sound-soft obstacle strictly enclosing it and having connected exterior, for the same \(k\) and incident direction. The neighborhood imposes no symmetry on the inner obstacle and no bound on the diameter or shape of the outer obstacle. In particular, it contains triaxial ellipsoids with three distinct semiaxes sufficiently close to \(a\).

Translate coordinates and normalize the incident phase so that \(c=0\) and the incident wave is \(e^{ikd\cdot x}\), with \(|d|=1\). Fix \(0<\ell<\pi/k\) and put \(b=a+\ell\). Multiplying the displacement of the ambient perturbation by a fixed smooth radial cutoff gives a diffeomorphism \(\Psi\) with the same action on \(\overline{B_a}\) and equal to the identity near and outside \(\partial B_b\). The cutoff is one on a neighborhood of \(\overline{B_a}\) and supported in \(B_b\). For sufficiently small original \(C^{2,\alpha}\) displacement, the cutoff displacement is still small in that norm and has Lipschitz constant less than one. Thus the cutoff map is a global diffeomorphism by the contraction argument for the inverse of \(x\mapsto x+(\Psi(x)-x)\). Set \(D_\Psi=\Psi(B_a)\) and write \(u_\Psi=e^{ikd\cdot x}+s_\Psi\) for its total field, with \(u_0\) denoting the ball solution.

For a unit \(e\perp d\), take
\[
 \gamma_\Psi(t)=\Psi((a+t)e),\qquad t\ge0 .
\]
It starts on \(\partial D_\Psi\), stays in the inner exterior for \(t>0\), and equals \((a+t)e\) for \(t\ge\ell\). The reference bound, with \(c_* = 993/251200\), is
\[
 \operatorname{Re}u_0((a+t)e)\ge c_*\,\frac{t}{a+t}>0\qquad(t>0).
\]
[Ball escape-ray bound](sphere-inner.md)

## Continuity through the inner collar

On the fixed annulus \(A=\{a<|x|<b\}\), let \(V_\Psi=u_\Psi\circ\Psi\). The pulled-back operator is
\[
 P_\Psi V=\frac1J\operatorname{div}\!\left(J(D\Psi)^{-1}(D\Psi)^{-\mathsf T}
       \nabla V\right)+k^2 V,\qquad J=\det D\Psi.
\]
Its coefficients give \(\|P_\Psi-P_0\|_{C^{2,\alpha}(\overline A)\to C^{0,\alpha}(\overline A)}
\le C\|\Psi-\mathrm{id}\|_{C^{2,\alpha}}\) near the identity, where \(P_0=\Delta+k^2\).

The fixed zero-Dirichlet operator \(P_0:C^{2,\alpha}_0(\overline A)\to C^{0,\alpha}(\overline A)\) is invertible, where the subscript means zero boundary trace on both spheres. Indeed for a smooth zero-trace \(v\), integration by parts in the radial variable gives \(\int_a^b r^2|\partial_r v|^2\,dr=\int_a^b |\partial_r(rv)|^2\,dr\) on each ray. The one-dimensional Dirichlet inequality for \(rv\) implies \(\int_A|\nabla v|^2\ge (\pi/\ell)^2\int_A|v|^2\). Hence the kernel is zero since \(\ell<\pi/k\). Schauder estimates and the Dirichlet Fredholm alternative give a bounded inverse, and the operator perturbation bound gives uniformly bounded inverses for \(P_\Psi\) on the same zero-trace space. [Gilbarg–Trudinger, Theorem 6.15](https://link.springer.com/book/10.1007/978-3-642-96379-7)

The exterior Dirichlet datum for \(s_\Psi\), pulled back by \(\phi=\Psi|_{\partial B_a}\), is \(g_\Psi(x)=-e^{ikd\cdot\phi(x)}\), which converges in \(C^{1,\alpha}\). On a fixed exterior annulus containing \(\partial B_b\) strictly in its interior, Theorem 4.1 therefore gives convergence of \(s_\Psi\). Its proof by separated layer kernels, or Remark 4.2, gives \(C^3\) convergence there. Since \(\Psi\) fixes \(\partial B_b\), the outer trace of \(V_\Psi-u_0\) converges to zero in \(C^{2,\alpha}(\partial B_b)\). Both fields have zero trace on the inner sphere. Lift the outer trace by multiplying its radial extension by a fixed smooth cutoff supported near \(\partial B_b\). The lift \(E_\Psi\) tends to zero in \(C^{2,\alpha}(\overline A)\) and has zero inner trace. Then
\[
 P_\Psi(V_\Psi-u_0-E_\Psi)=(P_0-P_\Psi)u_0-P_\Psi E_\Psi,\qquad
 (V_\Psi-u_0-E_\Psi)|_{\partial A}=0 .
\]
The inverse estimate proves \(V_\Psi-u_0\to0\) in \(C^{2,\alpha}(\overline A)\). The pulled-back fields have this boundary regularity for smooth obstacles by local Dirichlet regularity. This step uses a fixed-annulus inverse to reach the moving boundary. Theorems 4.1 and 4.3 concern a separated fixed set and the pulled-back normal trace, respectively. [Dalla Riva–Luzzini–Musolino, Theorem 4.1, Remark 4.2 and Theorem 4.3](https://arxiv.org/pdf/2110.05393#page=11)

Because \(V_\Psi-u_0\) vanishes at \(ae\), its absolute value at \((a+t)e\) is at most \(t\|\nabla(V_\Psi-u_0)\|_{L^\infty(\overline A)}\) for \(0\le t\le\ell\). Choose the perturbation so this derivative norm is less than \(c_* /(2b)\). The ball bound then gives \(\operatorname{Re}u_\Psi(\gamma_\Psi(t))\ge (c_* /(2b))t>0\) for \(0<t\le\ell\).

## The middle interval and the uniform tail

Theorem 4.3 gives locally bounded pulled-back scattered normal traces on \(\partial B_a\) in \(C^{0,\alpha}\). Adding the bounded incident normal derivative and using the uniformly bounded surface Jacobian yields
\[
 \frac1{4\pi}\int_{\partial D_\Psi}|\partial_\nu u_\Psi|\,dS\le M_*
\]
for a common \(M_*\) near the reference sphere. The outgoing total-field representation expresses \(s_\Psi\) as the negative Helmholtz single layer of \(\partial_\nu u_\Psi\). Since \(\partial D_\Psi\subset B_b\), it gives \(|s_\Psi(x)|\le M_*/(|x|-b)\) for \(|x|>b\). Fix \(R>b+2M_*\). On the escape curve at radius at least \(R\), the total field is nonzero by unit incident modulus and \(|s_\Psi|<1/2\). [Dalla Riva–Luzzini–Musolino, normal-trace continuity](https://arxiv.org/pdf/2110.05393#page=11) · [Colton–Kress, total-field representation, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

The portion \(b\le r\le R\) is fixed and separated from the moving obstacle. There the reference lower bound is at least \(c_*\ell/b\). Uniform convergence of \(u_\Psi\) on a slightly larger fixed annulus by Theorem 4.1 keeps this portion zero-free. All smallness choices can be made uniformly for \(d\in S^2\) by joint continuity in \(\phi,g_\Psi\) and compactness of the directions. The reference gap is uniform over every perpendicular \(e\), and the fixed-annulus estimate has direction-independent operator constants. [Dalla Riva–Luzzini–Musolino, Theorem 4.1](https://arxiv.org/pdf/2110.05393#page=11)

Finally, any strictly enclosing \(D_o\) contains \(\gamma_\Psi(0)\), and the curve leaves \(\overline{D_o}\) because \(D_o\) is bounded. It has a point on \(\partial D_o\) at a positive parameter. Equal far fields give equal total fields on the outer exterior by Rellich and continuation, so the zero outer Dirichlet trace forces \(u_\Psi=0\) at that crossing. This contradicts the three positive-parameter estimates. [Boundary crossing and equality of exterior fields](escaping-ray.md)

Lean verifies preservation of the linear collar margin from a bound on the derivative error and the common boundary value. It also verifies that a zero-free curved path rules out equal physical far fields once its endpoints lie in the required regions. The moving-boundary estimates above supply the analytic inputs on paper. [Lean collar estimate and path certificate](../InverseScattering/EscapeStability.lean)
