# Localizing the fifth even ball mode at a multiple shell resonance

Assume strict nesting, axial incidence, a common rotation axis and equatorial mirror. Let \(B_R\) be an enclosing ball centered at their intersection. Scale space by \(R\), put \(B=B_1\) and \(\lambda=(kR)^2\). Write \(G\) for the mirror-invariant shell component in the [parity counting argument](parity-spectral-count.md). In particular the argument applies to a connected shell between two convex bodies. Let \(E=B\setminus G\); one can also use any known subset of \(E\).

Let \(\alpha=a_{2,2}\) be the second positive zero of the spherical Bessel function \(j_2\), and put \(\beta=3\pi\). In the axisymmetric even Dirichlet problem on \(B\), the fifth and sixth eigenvalues are \(\alpha^2\) and \(\beta^2\); the fifth is simple. Let its real unit eigenfunction be
\[
         \phi(r,\theta)=C j_2(\alpha r)P_2(\cos\theta),\qquad
         \|\phi\|_{L^2(B)}=1.
\]
The normalization is with three-dimensional volume. [Fifth eigenvalue](parity-spectral-count.md#ball-comparison-and-the-fifth-even-eigenvalue) · [Sixth eigenvalue](axial-phase-vortices.md#a-strict-radius-test-from-the-sixth-even-eigenvalue)

At any match one has the geometry-dependent test
\[
      \boxed{\quad (kR)^2\ \ge\ \alpha^2+
           (\beta^2-\alpha^2)\int_E |\phi|^2\,dx .\quad}                \tag{1}
\]
It uses the actual removed inner region and the part of the circumscribing ball outside the outer wall. For example it remains computable from an open subset known to be missing from the shell, without any shell eigenbasis. It holds for arbitrary multiplicities and does not require convexity.

## A normalized trial with large prescribed-mode overlap

A match supplies at least five even modes at or below \(\lambda\). Extend those trials by zero to the ball; energy and norm are preserved. Take a real unit combination \(w\) perpendicular to the first four ball modes, and choose its sign so \(c=\langle w,\phi\rangle\ge0\). Its energy is at most \(\lambda\). Write \(w=c\phi+e\), with \(e\) perpendicular to the first five ball modes. The spectral theorem yields
\[
    \lambda\ge\alpha^2c^2+\beta^2(1-c^2),\qquad
    c^2=|\langle w,1_G\phi\rangle|^2\le\int_G|\phi|^2 .
\]
This gives (1). [Orthogonal localization inequality in Lean](../InverseScattering/SpectralModeLocalization.lean)

If \(\alpha^2\le\lambda<\beta^2\), set \(s=(\lambda-\alpha^2)/(\beta^2-\alpha^2)\). Then \(c^2\ge1-s\), \(\|e\|_2^2\le s\), and \(\|\nabla e\|_2^2\le\lambda-\alpha^2c^2\le\beta^2s\). An excluded equatorial disk or patch \(P\) where the zero-extended trial has zero Sobolev trace therefore gives a second estimate
\[
        (1-s)\int_P|\phi|^2\,dA\le\beta s.                              \tag{2}
\]
Indeed for any \(H^1(\mathbb R^3)\) function, its squared plane trace norm is at most \(\|e\|_2\|\partial_z e\|_2\). For smooth compactly supported functions, integrate the derivative of \(|e|^2\) on both vertical half-lines and add the absolute bounds before integrating horizontally; density gives the stated result. Extend the ball functions by zero. On \(P\) the error trace is \(-c\phi\). Formula (2) detects an arbitrarily thin solid plate containing a fixed disk, even when (1) gives a small volume correction.

## A uniform improvement for convex axial pairs

There is a **universal** \(\delta>0\) such that for two smooth convex bodies with these symmetries a match requires \(kR\ge\alpha+\delta\). This conclusion uses joint spectral multiplicity. It does not assume a previously observed vortex, a parabolic ray estimate or any curvature bound. The following proof is nonnumerical.

Suppose distinct convex pairs matched with \(k_jR_j\to\alpha\). Normalize each containing ball to \(B\). By (1), \(\int_{B\setminus O_j}|\phi|^2\to0\) for the outer convex bodies. Every smaller closed concentric ball is eventually contained in \(O_j\). Otherwise a subsequence of separating planes cuts off caps of some fixed positive height from \(B\); taking a limit of their unit normals gives an open cap eventually excluded on which the integral of \(|\phi|^2\) is positive by analyticity.

For the inner convex bodies \(D_j\), let \(t_j\) be their maximum distance to the axis. Their equatorial sections contain the open disk of radius \(t_j\): rotate a point at maximal radius, reflect it across the equator, and take the convex hull. Smaller concentric disks lie in the interior, by the positive interior about the symmetry center and convexity. On the equator \(P_2(0)=-1/2\) and the radial Bessel factor has isolated zeros. Thus the trace integral on every fixed positive disk is nonzero. Estimate (2) forces \(t_j\to0\). The inner bodies may retain macroscopic axial length but lie in tubes of radii tending to zero about the axis.

The first four even ball eigenvalues are strictly less than \(\alpha^2\). Their span can be approximated in \(H^1_0(B)\) by smooth, compactly supported, even axisymmetric functions a positive distance from the axis. First approximate by compact smooth functions and average the symmetries. Then cut off in cylindrical radius, making the cutoff zero at \(\rho\le t^2\), one at \(\rho\ge t\), and affine in \(\log\rho\) between. On a fixed bounded cylinder its squared gradient integral is \(O(1/|\log t|)\). Smooth versions have the same vanishing cost. This approximates the whole finite family simultaneously and preserves strictness of its Rayleigh bound by continuity of the mass and energy matrices. Fix four independent trials from such an approximation with all Rayleigh quotients on their span strictly below \(\alpha^2\). For large \(j\) their compact supports lie inside \(O_j\) and outside \(\overline D_j\), hence in the connected convex-body shell. They yield **four strictly lower even modes**, and matching supplies at least two more at \(\lambda_j\). Zero extension then implies \(\beta^2=\lambda_6^+(B)\le\lambda_j\), contradicting \(\lambda_j\to\alpha^2\). This proves the uniform gap. The same deduction needs only the stated multiplicities and the parity comparison on the shell. It leaves resonances at larger normalized wavenumbers open.

## An explicit uniform gap from the equatorial disk and an outer cap

For normalized convex pairs one can take a strict gain of \(9\times10^{-9}\) above \(\alpha\). For any shell in the count, a missing equatorial disk of radius \(1/3\) with zero trial trace gives the larger, geometry-specific bound \(kR>9.10\). The small uniform gain is a certified lower bound; it does not estimate the optimal improvement.

Here are the three exhaustive alternatives for the uniform estimate. In the nontrivial range \(\alpha\le kR<\beta\) use the parameter \(s\) above. Put \(b=0.97,\ t=0.03\).

1. If the outer body misses a point of the open ball \(B_b\), convex separation gives an excluded cap \(n\cdot x>b\) for some unit \(n\). Formula (1) bounds \(s\) below by the modal mass of this cap.
2. If the inner body's maximum transverse radius is at least \(t\), it contains the equatorial disk of radius \(t\) up to its circular edge. Formula (2) gives \(s\ge T/(\beta+T)\), with \(T\) the squared plane trace integral of \(\phi\) on that disk.
3. Otherwise \(B_b\) is available inside the outer obstacle and the inner obstacle is contained in the axial cylinder \(\rho\le t\). The [four certified trial functions in the clipped ball](convex-shell-trials.md) give four dimensions with Rayleigh quotient strictly below \(82.6<\alpha^2\). Adding the two required even eigenfunctions at \(\lambda\) forces \(kR\ge\beta\), already outside this range. A boundary tangency at radius \(b\) does not affect zero extension of the trial functions supported in the open clipped ball.

To evaluate the weights use \(C^2=5/(2\pi j_1(\alpha)^2)\). Indeed the angular integral of \(P_2^2\) is \(4\pi/5\). Green's formula for the radial equation of \(j_2(xr)\) and its derivative in \(x\), evaluated at a Dirichlet root, gives \(\int_0^1 r^2j_2(\alpha r)^2dr=j_2'(\alpha)^2/2=j_1(\alpha)^2/2\). The elementary sine-cosine formula and the root equation give \(j_1(\alpha)^2=\alpha^2/(\alpha^4+3\alpha^2+9)\). The second root is an increasing crossing. The [rational check](../experiments/certify_convex_shell_gap.py) brackets it between \(9.095\) and \(9.1\) and checks \(j_1(\alpha)>1/10\).

For the cap take \(r_0=197/200\) and \(u=b/r_0\). The product of \(r_0<r<1\) with \(n\cdot\omega>u\) is excluded. The plane-wave integral formula for \(j_2\) and \(|P_2(v)|\le1\) give \(|j_2''|\le(1/2)\int_{-1}^1v^2dv=1/3\). Taylor expansion at \(\alpha\) therefore gives \(|j_2(\alpha r)|\ge(3/4)j_1(\alpha)\alpha(1-r)\) on that interval. The normalized cap mass is at least
\[
        5(3\alpha/4)^2\,r_0^2(1-r_0)^3\, A_{\min}/3 ,
\]
where \(A_{\min}\) is the minimum of the cap integral of \(P_2(d\cdot\omega)^2/(2\pi)\) over unit normals. To bound it, expand \(P_2^2=P_0/5+2P_2/7+18P_4/35\). Azimuthal averaging around \(n\) replaces each \(P_\ell(d\cdot\omega)\) by \(P_\ell(d\cdot n)P_\ell(n\cdot\omega)\) by the zonal addition formula. Integrating in \(n\cdot\omega\) from \(u\) to one gives a quadratic polynomial in \((d\cdot n)^2\), bounded below by its minimum on the real line. All coefficients are rational.

For the equatorial disk of radius \(t\le1/3\), the alternating series gives \(j_2(x)\ge(x^2/15)(1-x^2/14)>0\) for \(0<x\le9.1t\). Use \(P_2(0)^2=1/4\) and \(j_1(\alpha)^2<1/\alpha^2\) in (2). With \(q=9.1^2/14\) and \(A=9.095\) this yields
\[
       T\ge \frac{5 A^6}{900}
        \left(\frac{t^6}{6}-\frac{q t^8}{4}+\frac{q^2t^{10}}{10}\right).
\]
The checker takes the smaller of the cap and disk bounds for \(s\) and uses \(kR-\alpha=s(\beta^2-\alpha^2)/(kR+\alpha)\) when \(kR<\beta\). Run both checkers to verify the trial and numerical parts independently. [Clipped-ball certificate](../experiments/certify_convex_shell_trials.py) · [Gap certificate](../experiments/certify_convex_shell_gap.py)
