---
fact_id: aa9a1f98b6ebd8ed
problem_id: single-wave-uniqueness
author: workspace_coordinator
predecessors: [741297a820991d79, bc4270826eed634a]
glossary_introduces: {}
external_refs: []
---

## statement
For fixed k=6 with incident exp(6i x_3), let D_n be the sound-soft analytic radial solid 0≤r<1+exp[-n(1−ω_3)] in R³. For all sufficiently large n any distinct bounded smooth connected sound-soft solid C with connected exterior giving the same complete complex far field at this one incidence has closure strictly inside D_n, is axisymmetric about the x_3 axis, and does not contain the entire open ball B_(1/3)(0). The degree-two annulus endpoint determinant j₂(2)y₂(6)−y₂(2)j₂(6) exceeds 0.00633 at energy 36, with j₂,y₂ the degree-two spherical Bessel and Neumann functions. These are necessary conditions only.

## proof
These radial graphs are positive and real analytic. They strictly contain the closed unit ball, and the closures converge in Hausdorff distance to that ball with the finite vertical segment from e₃ to 2e₃ attached, by monotone convergence of compact sets. They have connected exteriors. Applying accepted fact 741297a820991d79 on any compact positive k interval containing 6 gives C⊂D_n for every sufficiently large n. If the walls touch then their tangent planes coincide by nesting, and the contact is accessible from the exterior of D_n, which is the full common exterior. Accepted fact bc4270826eed634a forces equality, so any distinct match has closure strictly contained.

The reference data are invariant under every rotation about the x₃ axis, since those rotations preserve the obstacle and incident wave. For a matching C the same invariance holds in its far tail by Rellich and rotational covariance. Let X=(-x₂,x₁,0) be the rotational generator. X·∇u_C solves Helmholtz because X commutes with the Laplacian, and is zero throughout the exterior by unique continuation from that tail. Its smooth wall trace is (X·ν)∂ν u_C. The derivative ∂ν u_C is nonzero on a dense wall subset: otherwise zero Dirichlet and Neumann data on a wall patch would let the field extend by zero across locally (Green's identity), and interior unique continuation would contradict the traveling far tail. Thus X is tangent everywhere, and its rotation flow preserves the wall and the solid. A connected rotation group preserves each open component of the difference D_n minus the closure of C since every point's rotation orbit is connected.

By Rellich u_C equals the reference total field on the exterior of D_n. Its trace on ∂D_n is consequently zero, in addition to the inner trace on ∂C. The strictly nested smooth walls give bounded Dirichlet discrepancy components. The two real parts in the following argument solve the corresponding Dirichlet eigenvalue equation there, and zero extensions to any larger comparison annulus belong to its H¹₀ space. Indeed they have zero trace and are smooth up to the walls; equivalently use the value truncations sign(v)(|v|−ε)_+ with support compact in the component to approximate in H¹. If B_(1/3)⊂C then the whole difference is inside D_n minus the closed B_(1/3). It is nonempty because C is strictly contained. That makes the containing domain itself axial, so axisymmetric Dirichlet min–max applies to the zero-extended trial space.

On any connected discrepancy chamber the inner total field yields two independent real quadratures at \(k^2\). Indeed, a real linear relation \(a\operatorname{Re}u_C+b\operatorname{Im}u_C=0\) on the chamber would extend to the whole connected exterior of \(C\) by unique continuation. At each fixed height \(z\), let the horizontal position go to infinity. The scattered part then tends to zero, so \(a\cos(6z)+b\sin(6z)=0\) for every real \(z\). Taking \(z=0\) and \(z=\pi/12\) gives \(a=b=0\).

Both quadratures are axisymmetric by rotation covariance and uniqueness of the direct problem. The connected rotation group preserves each chamber component. The positive Dirichlet ground state of a connected chamber is simple, is axisymmetric for the same reason, and has eigenvalue strictly below \(k^2\) since the two quadratures are independent. Zero extension gives three independent axisymmetric trials with Rayleigh quotients at most \(k^2\) throughout their span. Thus if \(B_{1/3}\subseteq C\), the third axisymmetric Dirichlet eigenvalue of \(D_n\setminus\overline B_{1/3}\) is at most 36.

For \(n\to\infty\) this third eigenvalue converges to that of the concentric annulus \(A=\{1/3<|x|<1\}\). Inclusion gives the upper bound. For the lower bound use zero extensions, bounded \(H^1\) norms, and strong \(L^2\) compactness of the first three normalized axisymmetric modes in a fixed containing ball. The limiting orthonormal functions are axisymmetric and supported a.e. in \(\overline A\), since the attached segment has volume zero; the annulus has smooth boundary, so these limits are in \(H_0^1(A)\). Apply weak lower semicontinuity on their span and min–max.

In the annulus each angular degree \(l\) contributes exactly one axisymmetric angular mode per radial index. After multiplying the radial function by \(r\), the Dirichlet operator on \((1/3,1)\) is \(-d^2/dr^2+l(l+1)/r^2\). Its second eigenvalue is at least \((3\pi)^2>36\). Potentials are ordered in \(l\). It suffices to show the first eigenvalue in degree two exceeds 36, since then at most the first modes of degrees zero and one can be at or below 36.

The real degree-two solution at energy 36 satisfying the left endpoint condition is proportional (with positive normalization near that endpoint) to
\[
 r\big[j_2(2)y_2(6r)-y_2(2)j_2(6r)\big].
\]
Its initial derivative is positive by the Wronskian. To evaluate its right-endpoint value \(\Delta\), write \(A(x)=3-x^2\), \(B(x)=3x\), so \(x^3j_2(x)=A(x)\sin x-B(x)\cos x\) and \(x^3y_2(x)=-A(x)\cos x-B(x)\sin x\). Substituting \(x=2,6\) and using the angle-difference identities gives \(\Delta=(47\sin4-60\cos4)/576\). At argument four the absolute values of the sine and cosine Taylor terms decrease after the truncations below, since the ratios of successive terms are \(16/((2j+2)(2j+3))\) and \(16/((2j+1)(2j+2))\), respectively. The alternating remainders give
\[
 \sin 4>\sum_{j=0}^{9}\frac{(-1)^j4^{2j+1}}{(2j+1)!}
 =-\frac{2205250156}{2913904125}>-\frac{75681}{100000},\qquad
 \cos 4<\sum_{j=0}^{10}\frac{(-1)^j4^{2j}}{(2j)!}
 =-\frac{866617933453}{1325826376875}<-\frac{65364}{100000}.
\]
Consequently \(\Delta>40537/6400000=633/100000+1/256000>0.00633\). [Spherical Bessel formulas](https://dlmf.nist.gov/10.49)

An interior zero is simple. Starting positive and ending positive would require at least two interior zeros. Two would already give two independent Dirichlet trials of quotient 36 supported on the first two zero intervals, contradicting the strict lower bound on the second radial eigenvalue. The solution therefore has no zero up to and including the right endpoint. Sturm oscillation gives first degree-two eigenvalue \(>36\). Hence the limiting third axisymmetric eigenvalue is strictly above 36, contradicting the proposed comparator for large \(n\).
