# Boundary and size obstructions for strictly nested obstacles

Let `D_in` and `D_out` be nonempty bounded sound-soft obstacles with connected exteriors and with \(\overline{D_{\rm in}}\subset D_{\rm out}\). Fix a wavenumber \(k>0\) and one incident plane wave of unit amplitude. Equality of the complete complex far fields is equivalent to the Cauchy trace matching in the [uniqueness notes](uniqueness.md).

## The outer boundary must be real analytic

Suppose \(\partial D_{\rm out}\) is an embedded \(C^\infty\) hypersurface. If the far fields agree, the outer boundary is real analytic at every point. This holds at any spectral multiplicity and for arbitrary incident direction, without convexity or symmetry assumptions.

1. Rellich uniqueness and continuation give equality of the two total fields on the exterior of \(D_{\rm out}\). Continuity up to its boundary gives \(u_{\rm in}=0\) on \(\partial D_{\rm out}\). Every point of this boundary lies in the open exterior of \(D_{\rm in}\) by strict nesting.
2. The real and imaginary parts of \(u_{\rm in}\) are real analytic there by interior regularity for the constant-coefficient Helmholtz equation. The function \(F=(\operatorname{Re}u_{\rm in})^2+(\operatorname{Im}u_{\rm in})^2\) therefore defines a real-analytic zero set locally. Its germ at any outer boundary point is nonzero. A zero germ would imply \(u_{\rm in}=0\) on a neighborhood and hence throughout its connected exterior. This contradicts \(\lvert u_{\rm in}(x)\rvert\to 1\) at infinity, since the scattered field decays. [Alessandrini–Rondi, interior analyticity and the total-field limit](https://arxiv.org/pdf/math/0307004)
3. Near a boundary point, a rigid change of variables writes the hypersurface as the graph of a \(C^\infty\) function \(x_3=f(x_1,x_2)\). It satisfies \(F(x_1,x_2,f(x_1,x_2))=0\). Malgrange's real-analytic graph theorem shows that \(f\) is real analytic. In the germ formulation, the nonzero real-analytic zero set has dimension at most two and contains a smooth hypersurface of dimension two, which is the equal-dimension condition. These arguments also cover points where both real and imaginary normal derivatives vanish. [Malgrange, Chapter VI, Proposition 3.11 and Example 3.11.2](https://mathweb.tifr.res.in/Documents/Publications/Studies/SM_03-Ideals-of-Differentiable-Functions.pdf) · [Lebl, Theorem 2.1](https://arxiv.org/pdf/0710.3801#page=4)

A single nonanalytic point of a smooth outer boundary thus rules out equal far fields and normal-trace matching. Ramm used the continuation observation in the nested case of a 2005 paper on strictly convex, \(C^2\) obstacles whose boundaries are excluded from being analytic sets. Under the \(C^\infty\) hypothesis, Malgrange's theorem justifies the inference from containment in an analytic zero set to analyticity of the boundary as a submanifold. [Ramm, 2005, Case 2.2](https://www.math.ksu.edu/~ramm/papers/487j.pdf#page=3)

The same continuation argument excludes an outer boundary that shares a nonempty open patch with a connected, unbounded real-analytic surface lying entirely in the inner exterior. The restriction of \(u_{\rm in}\) to that surface would vanish everywhere by the analytic identity principle, contradicting the total-field limit. The connectedness and avoidance of the inner obstacle are properties of the whole extending surface. Alessandrini and Rondi use this for planes in their analysis of flat nodal patches. [Alessandrini–Rondi, Lemma 3.1 and Lemma 3.7](https://arxiv.org/pdf/math/0307004)

## Shell volume in the mirror-symmetric axial case

Assume the geometry and axial incidence of the [mirror-symmetric case](uniqueness.md#axial-incidence-with-a-common-mirror-plane). Write \(\Omega=D_{\rm out}\setminus\overline{D_{\rm in}}\) and \(\Omega^+=\Omega\cap\{z>0\}\). If the traces match, the real and imaginary components of the odd total field span a two-dimensional subspace of the real Dirichlet eigenspace at \(k^2\) in the odd sector of the shell.

Restriction to \(\Omega^+\) is injective on odd functions, since their values on both halves are determined by reflection. The restrictions have zero Dirichlet trace both on the original shell boundaries and on the plane \(z=0\). For smooth mirror-invariant shell boundaries, the normal at a fixed point of reflection is itself fixed by reflection. Hence it is horizontal, so the boundary meets the plane transversely and the restricted domain is Lipschitz at the intersection. The restrictions are thus Dirichlet eigenfunctions in \(H^1_0(\Omega^+)\). Their two-dimensional span shows that the second Dirichlet eigenvalue of \(\Omega^+\), counting multiplicity, is at most \(k^2\).

Let \(B_a\) be a ball of volume \(\lvert\Omega^+\rvert/2\). The Krahn–Szegő inequality and the first eigenvalue of a three-dimensional ball give

\[
  k^2\ \geq\ \lambda_2(\Omega^+)\ \geq\ \lambda_1(B_a)
    =\frac{\pi^2}{a^2}.
\]

Here \(a\geq\pi/k\) and mirror symmetry gives \(\lvert\Omega\rvert=2\lvert\Omega^+\rvert\). The following necessary condition applies even if the even eigenspace is also multiply resonant. [Brasco–Pratelli, Krahn–Szegő inequality](https://cvgmt.sns.it/media/doc/paper/1034/brascopratelli_SI_revised.pdf)

\[
  \lvert\Omega\rvert\ \geq\ 4\lvert B_{\pi/k}\rvert .
\]

If \(D_{\rm out}\subseteq B_R\), its volume bounds the sum of the shell and the positive inner volume. Thus matching requires \(kR>4^{1/3}\pi\approx 4.987\). This rules out small-volume shells independently of their diameter. Keeping the axisymmetry in the variational comparison gives a sharper threshold for the circumscribing radius.

## A sharper circumscribing radius under both symmetries

Place the origin at the intersection of the symmetry axis and mirror plane. Axisymmetry and reflection give invariance under central inversion \(x\mapsto -x\). A circumscribing ball of radius \(R\) with arbitrary center can therefore be replaced by the origin-centered ball \(B_R\). Indeed, for every \(x\in D_{\rm out}\) and any center \(c\) of such a ball, both \(\lvert x-c\rvert\) and \(\lvert x+c\rvert\) are less than \(R\), and so is their average, which bounds \(\lvert x\rvert\).

Extend the two independent odd shell eigenfunctions by zero to \(B_R\). Their span remains axisymmetric and odd, with Dirichlet Rayleigh quotient \(k^2\) on every nonzero vector. The second eigenvalue of the Dirichlet Laplacian on the ball within that symmetry sector is therefore at most \(k^2\). The first eigenvalue in the sector is simple. If equality held at the second eigenvalue, a nonzero vector in the extended span orthogonal to the first eigenfunction would attain the second variational minimum and would be a ball eigenfunction. It vanishes on the open inner obstacle, contradicting unique continuation. Thus this comparison is strict.

To compute the comparison eigenvalue, let \(a_{\ell,m}\) be the \(m\)-th positive zero of the spherical Bessel function \(j_\ell\). Separation of variables on the ball yields eigenvalues \(a_{\ell,m}^2/R^2\). Axisymmetry leaves the single angular mode \(P_\ell(\cos\theta)\) per degree, and odd mirror parity requires \(\ell\) odd. The roots \(a_{\ell,m}\) increase with \(\ell\) for each fixed \(m\). This follows from the min–max principle applied to the normalized radial problem with potential \(\ell(\ell+1)/r^2\). At positive zeros of \(j_1\), the spherical Bessel recurrence gives \(j_3(x)=-5j_0(x)/x\). That expression is positive at \(a_{1,1}\in(\pi,3\pi/2)\) and negative at \(a_{1,2}\in(2\pi,5\pi/2)\). Thus \(a_{1,1}<a_{3,1}<a_{1,2}\), so the second eigenvalue in the axisymmetric odd sector is \(a_{3,1}^2/R^2\). [DLMF, Bessel recurrences](https://dlmf.nist.gov/10.51.1) · [Spherical Bessel zeros](https://dlmf.nist.gov/10.58.1)

Trace matching consequently requires

\[
  kR>a_{3,1}\approx 6.987932.
\]

If the shell meets the equator, the [strict comparison of even and odd spectra](parity-spectral-count.md) further raises the necessary radius to \(kR>a_{2,2}=9.095011330\ldots\). The volume and radius inequalities impose necessary conditions. The trace-matching question for analytic outer boundaries meeting them remains open when both parity spaces have dimension at least two.

## Number of nested candidates with the same measurement

Fix an inner reference obstacle with the axial and mirror symmetries above. Let \(B_*\) be a far-zone radius for its total field, beyond which the field has modulus at least \(1/2\). Any larger strictly nested obstacle with the same measured far field has the reference total field zero on its boundary, so it is contained in the ball of radius \(B_*\). Indeed, the maximum of \(|x|\) on the closure of a nonempty bounded open obstacle is achieved on its boundary. [Uniform far-zone lemma](../InverseScattering/FarZone.lean)

For any chain \(D_0\Subset D_1\Subset\cdots\Subset D_m\) starting at the reference obstacle and giving that same far field, apply the half-shell volume inequality to each adjacent pair. Their shells are disjoint and smooth boundaries have zero volume, so
\[
  4m\,|B_{\pi/k}|\ \le\ |D_m|-|D_0|\ \le\ |B_{B_*}|-|D_0|.
\]
This gives a finite upper bound on the length of such a chain even for general nonconfocal analytic meridians. The bound can allow a single distinct pair.
