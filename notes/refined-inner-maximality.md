# Single-wave separation for all enclosures of the fitted inner obstacle

Take the first five exact decimals of the [Guo-initialized fit](../experiments/baseline/refined_pair.json) as the coefficients of the reference radius \(R_0\) in \(P_0,P_2,P_4,P_6,P_8\), evaluated at \(\omega_z\). At \(k=1\) and incidence \(e^{iz}\), its full complex far field distinguishes this obstacle from **every** smooth strictly enclosing solid with connected interior and exterior. It also distinguishes it from **every** smooth connected comparison with connected exterior that contains the centered open ball of radius \(13.335\). These conclusions use only the fitted inner radius. They apply to nonsymmetric comparisons and require no information about eigenvalue multiplicities.

More precisely the result holds simultaneously for any smooth positive radial graph \(R\), unit incidence \(d\), and wavenumber satisfying
\[
 \|R-R_0\|_\infty\le 5\cdot10^{-6},\quad
 \|\nabla_{S^2}(R-R_0)\|_\infty\le 0.05,\quad
 |k-1|\le10^{-6},\quad
 \min_{\sigma=\pm1}|d-\sigma e_z|\le10^{-6}.
\]
Hereafter lengths in the estimates are in the scaled coordinate \(X=kx\). The sphere and core ball in physical space have radii \(17.7/k\) and \(13.335/k\). Smooth graphs in this \(C^1\) neighborhood need not be even or axisymmetric. Independently varying each of the five coefficients by \(10^{-6}\) fits within the shape bounds. Reflection in \(z=0\) preserves the class and gives the negative axial cap from the positive one.

Given equal data, the [exterior collar theorem](exterior-collar-barrier.md) implies \(O\subseteq D\). Thus a disjoint or crossing comparison is excluded, even when it does not contain the core ball. In the remaining inclusion case, a distinct comparison containing the core would make the reference domain minus the core support a nonzero trial at Rayleigh quotient one. The positive spectral gap proved below excludes this. Smaller comparisons omitting part of the core remain possible under these tests. The inclusion theorem in both orders also proves injectivity within the displayed neighborhood.

## A smooth axial reference uniquely identified against every comparison

Every smooth reference in the displayed neighborhood whose boundary fails to be real analytic at even one point is uniquely determined by this one incident wave among **all** bounded smooth connected obstacles with connected exterior. Let \(O\) have the same data. The accessible sphere first forces \(O\subseteq D\). If the two walls touch, the [nested contact theorem](touching-nodal-boundaries.md) gives \(O=D\). Its connected-wall hypothesis holds for these comparisons: each boundary component is a compact embedded separating surface, while the complement of the entire boundary has just the two connected components consisting of the solid and its exterior. For disjoint walls and a proper inclusion, the physical field of \(O\) is real analytic through \(\partial D\) and vanishes there. A nonzero real quadrature has a proper analytic zero set of dimension at most two. A smooth hypersurface contained in it has dimension two and must itself be real analytic by Malgrange's theorem. This contradicts the choice of \(D\). The conclusion needs no known interior ball for \(O\). [Boundary analyticity reduction](analytic-boundary.md) · [Boundary expansion used at a contact](https://ems.press/content/serial-article-files/39111) · [Malgrange's equal-dimension theorem](https://arxiv.org/abs/0710.3801)

For an explicit axially and equatorially symmetric example write \(\mu=\omega_z\) and take
\[
    R(\omega)=R_0(\mu)+10^{-6}h(\mu),\qquad
    h(0)=0,\qquad h(\mu)=\exp(-1/\mu^2)\quad(\mu\ne0).
\]
The even function \(h\) is smooth and all its derivatives vanish at zero, while \(h>0\) at every nonzero latitude. Thus the whole equatorial Taylor series remains that of \(R_0\). The perturbed surface is nonanalytic at the equator: radial projection is an analytic local diffeomorphism for a transverse analytic radial graph, so an analytic surface would give an analytic meridian radius. The perturbation satisfies the certificate since \(|h|\le1\), \(|\nabla_{S^2}\mu|\le1\) and \(|h'|\le 2(3/2)^{3/2}e^{-3/2}<1\), by maximizing \(2t^{3/2}e^{-t}\) at \(t=3/2\). This supplies a reference for which a single axial wave at \(k=1\) excludes every different smooth connected comparison, including at arbitrary shell multiplicities. The original frozen polynomial graph is analytic and has the separate conclusions below. [Flatness, smoothness and failure of analyticity in Lean](../InverseScattering/FlatReferencePerturbation.lean)

## Enclosures of the physical field

Write \(s=|X|\) in the scaled coordinate, and \(u=e^{id\cdot X}+u^s\). The [Arb checker](../experiments/certify_refined_exterior_collar.py) and the [whole-ray polynomial bound](../experiments/certify_refined_exterior_ray.py) check the following conservative bounds. The second column holds on the **entire sphere**, and the third holds at **every** real point \((s,0,0)\) with \(s\ge17.7\). Since the incident wave has unit modulus, the ray bound gives a positive lower bound on \(|u|\) there.

| Reference and incidence | Lower bound for \(\lvert u\rvert\) on sphere | Upper bound for \(\lvert u^s\rvert\) on ray |
|---|---:|---:|
| Frozen decimals, \(k=1,\ d=e_z\) | \(0.00796\) | \(0.711066\) |
| Shape and frequency neighborhood, \(d=e_z\) | \(0.0037\) | \(0.715325\) |
| Shape, frequency and direction neighborhood | \(0.000874\) | \(0.71814\) |

The checker bounds every scaled radius strictly between \(m=14.7\) and \(b=16.7\). Hence all radial intervals between the reference wall and the sphere have length \(<3\). The two-ended radial estimate gives \(\lambda_1(B_{17.7}\setminus\overline D_{\rm scaled})\ge\pi^2/9>1\). It uses \(w=rv\) on each ray to include the three-dimensional volume weight. [Sharp weighted interval estimate in Lean](../InverseScattering/RadialCollarPoincare.lean)

**Trial and wall error.** SciPy proposes a degree-70 outgoing spherical Hankel–Legendre expansion \(T\). Each resulting coefficient is taken as an exact dyadic number for the verification. On the frozen wall, the residual \(e^{iz}+T\), its first radial derivative and its second radial derivative have certified meridian root-mean-square bounds. The periodic trapezoidal estimate uses a complex strip, and a uniform third derivative controls the Taylor remainder when the evaluation radius changes. For a perturbed graph the scaled radial displacement obeys \(\|kR-R_0\|_\infty\le \|R-R_0\|_\infty+|k-1|(\|R_0\|_\infty+\|R-R_0\|_\infty)\). The unperturbed Taylor coefficients depend only on \(\theta\), and the displacement bound is pointwise in both angles. Minkowski's inequality therefore gives the same estimate for the root mean square in the flat product measure \(d\theta\,d\phi/(2\pi^2)\). Tilting the incident wave by chord \(\delta\) adds at most \(b\delta\) to the wall residual and \(17.7\delta\) to the sphere trial difference. [Residual construction and strip bounds](refined-farfield-certificate.md)

**Error propagation to all observation points.** For any trial wall residual with flat root-mean-square bound \(h\), set \(W=b+T_1^2/m\), where \(T_1\) bounds the scaled spherical radius gradient. With \(s\ge s_0=17.7\), \(g=s-b\) and \(a=sm\), weighted point-source reciprocity gives
\[
 |u-(e^{id\cdot X}+T)|\le
 W h\sqrt{(s^2 I_4+4b^2 I_2)/2},\qquad
 I_2=\frac{\pi}{a}\log(1+4a/g^2),\quad
 I_4=\frac{4\pi}{g^2(g^2+4a)}.
\]
Indeed the surface-to-support weight is \((R+|\nabla R|^2/R)d\omega\le Wd\omega\), and the squared source distance is at least \(g^2+sm|\omega-X/s|^2\). Integration of the reciprocal kernels gives \(I_2,I_4\). Both \(I_2\) and \(s^2 I_4\) are decreasing on this range, since \((s-b)^2/s\) increases there. The checker consequently evaluates only at \(s_0\). The tilted-box pointwise error is less than \(0.007183\). [Weighted Green-function estimate and constants](reciprocal-point-error.md) · [Spence–Chandler-Wilde–Graham–Smyshlyaev, two-sided identity](https://people.bath.ac.uk/eas25/papers/scom.pdf#page=15)

**Full sphere and unbounded ray.** On \(s=s_0\) the fixed axial trial depends only on the meridian angle. The checker encloses its endpoint values on 4,096 equal angular panels. A chord-interpolation lower bound for the modulus and a uniform second-derivative bound account for all interior points. The nonnegative cosine-series weights of \(P_\ell(\cos\theta)\) sum to one, bounding its \(j\)-th derivative by \(\ell^j\). The minimum trial total modulus exceeds \(0.008075\). On the equatorial ray \(T=e^{is}Q(s_0/s)\) with an explicit complex polynomial \(Q\) obtained from the finite spherical Hankel recurrence. Its Bernstein coefficients bound \(\sup_{0\le t\le1}|Q(t)|\) by \(0.710954\). This verifies also the region between consecutive observation radii and the entire tail to infinity.

## The interior core at radius 13.335

For the same scaled shapes set \(a_0=13.335\). An [exact rational checker](../experiments/certify_refined_inner_core.py) proves
\[
 \lambda_1(D_{\rm scaled}\setminus\overline B_{a_0})\ \ge\ 1.0004 .
\]
Only the uniform radius bound is needed for this part. Take the axisymmetric envelope \(H(\mu)=R_0(\mu)+0.000024\), \(\mu=\cos\theta\). The program verifies that \(a_0<kR(\omega)\le H(\mu)<b\). For smooth compact tests set \(w=rv\), extending by zero in \(r\) to the fixed interval \((a_0,b)\). The radial energy controls the angular potential \(V(\mu)=\pi^2/(H(\mu)-a_0)^2\) times \(|w|^2\) by the sharp interval inequality. The remaining energy is at least \(b^{-2}\int|\nabla_{S^2}w|^2\,dr\,d\omega\). At every fixed \(r\), it suffices to bound \(-b^{-2}\Delta_{S^2}+V\) from below on the full sphere.

The certificate gives an explicit positive polynomial \(\varphi(\mu^2)\) satisfying \((-b^{-2}\Delta_{S^2}+V)\varphi>1.0004\varphi\). In the variable \(x=\mu^2\) the spherical Laplacian on this witness is \((2-6x)\varphi'+4x(1-x)\varphi''\). After clearing the positive thickness denominator, the checker uses a rational lower bound on \(\pi\) and the Bernstein coefficients on a dyadic cover of \([0,1]\). The ground-state identity adds the nonnegative remainder \(b^{-2}\int\varphi^2|\nabla_{S^2}(w/\varphi)|^2\), so the bound holds in every azimuthal sector, even for nonaxisymmetric comparisons. Integrating in \(r\) and passing to the energy closure proves the claimed gap. In physical coordinates it is \(\lambda_1\ge1.0004\,k^2\).

A volume prior gives a second way to finish the inclusion. Any distinct smaller comparison at the same data costs at least \(2|B_{\pi/k}|=8\pi^4/(3k^3)\) in missing volume: on a connected difference component the two independent traveling quadratures give a sign-changing eigenfunction, and each of its two signs costs a ball volume by Faber–Krahn. In the common axial, mirror-symmetric case the odd standing field gives the two-sign bound already in the upper half-shell, hence doubles the cost. The exact checker also integrates \(H(\mu)^3\) to bound the scaled reference volume by \((4\pi/3)\int_0^1 H(\mu)^3d\mu\). It follows that **any** smooth connected comparison with \(k^3|O|\ge17400\) and the same data equals \(D\). If both solids share the equatorial mirror and axis and incidence is exactly axial, \(k^3|O|\ge17141\) suffices. These volume criteria require no prescribed core shape. [Two-sign volume bound](finite-compatible-obstacles.md#independent-patches-of-the-field-cost-volume) · [Odd-sector bound](analytic-boundary.md#shell-volume-in-the-mirror-symmetric-axial-case)

## All centered scale factors for nearby polynomial templates

Take two independent five-coefficient Legendre templates \(D_1,D_2\) within \(10^{-6}\) per coefficient of the frozen reference. Under the same bounds on \(k,d\), compare \(D_1\) with \(\lambda D_2\), at the same center and with aligned axes, for **any** \(\lambda>0\). Equal single-wave data force equality of the two physical solids. In particular only \(\lambda=1\) is possible for the identical template. Three estimates cover the entire positive scale axis.

- For \(0<\lambda\le0.768\) the candidate has physical circumradius less than \(0.768\,(16.7)/(1-10^{-6})<12.843\). Using \(D_1\) as the polynomial outer reference, the [characteristic-circle proof](radial-layer-escape.md) and the [rational clearance checker](../experiments/certify_refined_inner_escape.py) distinguish **any** obstacle of circumradius at most \(12.843\) at every positive frequency. Along \(t=s(115+252i)/277\), \(s\ge1\), the program certifies \(|R_1((t+t^{-1})/2)|/s>12.843\). The real and imaginary parts of the ninth power of the ray phase are both nonzero. Choose the meridian through the axial direction and the transverse component of the incident direction. Reversing its transverse axis if needed gives a nonzero leading imaginary coefficient in \(d\cdot X\), and reversing \(t\) chooses the growing sign since the profile is even. Compact subarcs have positive clearance even for a closed candidate of radius exactly \(12.843\); the degree-eight tail grows. The certificate needs analyticity of the reference here. A second test at \(|t|=741/500\) bounds all angular clearances there by \(12.844\), explaining the limited reach of this centered-radius argument alone.
- For \(0.768\le\lambda\le0.813\) a direct [Arb check of 64 closed scale intervals](../experiments/certify_refined_homotheties.py) compares the imaginary parts of the two amplitudes at the axial receiver nearest \(d\). The signed physical difference exceeds \(30.47\) throughout this scale, shape, frequency and incidence range. On a cell of midpoint \(c\) use the trial on \(cD_2\) with relative effective frequency \(K=k\lambda/c\). The normalized numerator \(KA\) in this coordinate is the physical numerator \(kA\); there is no unaccounted factor of \(\lambda\). The wall root-mean-square estimate and the reciprocal plane-wave bound give disks enclosing both physical numerators, including the incident tilt. A single observation direction distinguishes the two walls on this interval.
- For \(\lambda\ge0.813\), equality would force \(\lambda D_2\subseteq D_1\) by maximality. In every direction write \(R_1,R_2\) for the unscaled radii. Since \(|R_1-R_2|\le10^{-5}\),
  \[
           k(R_1-\lambda R_2)\le0.187\, kR_1+0.813\,k\,10^{-5}<\pi .
  \]
  Thus the candidate contains the whole radial core of \(D_1\) at inward thickness \(\pi/k\); the [reverse inclusion argument](exterior-collar-barrier.md#how-far-a-smaller-same-data-obstacle-would-have-to-retreat) forces equality. This estimate imposes no upper bound on the scale.

For the undilated frozen polynomial reference these tests restrict possible arbitrary competitors at \(k=1\) to smaller shapes that reach outside the centered ball of radius \(12.843\) and omit some part of the ball of radius \(13.335\). A star-shaped candidate would also have to retreat by more than \(\pi\) along at least one ray. The two radius conditions alone do not rule out every smaller shape.

For the frozen reference with exactly axial incidence, the remaining comparisons also inherit axial symmetry. Rotations around the beam preserve the measured pattern. For a hypothetical comparison its total field and its rotated field thus have equal far fields, and agree outside a sufficiently large sphere. The infinitesimal angular derivative \(Xu=(e_z\times x)\cdot\nabla u\) is real analytic in the whole connected physical exterior and vanishes on that far region. It vanishes throughout the exterior by analytic continuation. On the smooth Dirichlet boundary the tangential gradient vanishes, so \(((e_z\times x)\cdot\nu)\,\partial_\nu u=0\). The Neumann trace cannot vanish on an open boundary patch: zero Cauchy data there would allow extension by zero and local unique continuation, contradicting the incident wave at infinity. Thus the rotation generator is tangent everywhere by continuity. Uniqueness of its flow keeps the whole compact boundary and its bounded side invariant. This argument does not require an a priori symmetry of the comparison. [Far-field invariance and the exterior angular derivative in Lean](../InverseScattering/AxialDataSymmetry.lean) A connected-wall comparison whose data match and which differs from the reference must be strictly inside it by the contact result above. [Symmetries and finite ambiguity](single-wave-finite-fiber.md#a-second-direction-and-symmetries-of-the-data)

## Reproduction and proof scope

Run from the repository root with NumPy, SciPy and python-flint available for the first command. The core checker uses only the Python standard library. The complex clearance checker uses SymPy, and the homothety checker uses the same numeric dependencies as the first command.

```sh
OPENBLAS_NUM_THREADS=1 python experiments/certify_refined_exterior_collar.py
python experiments/certify_refined_inner_core.py
python experiments/certify_refined_inner_escape.py
OPENBLAS_NUM_THREADS=1 python experiments/certify_refined_homotheties.py
```

The trial fit can depend on the linear algebra backend. Acceptance checks the proposed coefficients anew at 256-bit Arb precision. The second checker uses rational arithmetic throughout. Lean verifies the sharp radial interval inequality, common-exterior confinement and the nested energy implication under its listed geometric hypotheses. The weighted reciprocity argument, three-dimensional polar integration, crossing-domain and supersolution applications above are mathematical proofs combined with the indicated checkers. The field enclosure does not use any recorded shell eigenvalue or the five outer-gap coefficients.
