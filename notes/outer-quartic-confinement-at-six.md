# The outer quartic confines every matching comparison at six

Let \(D\) be the actual outer quartic at \(c=1\), given by the positive radial wall \(r^2+z-1=r\), where \(z=x\cdot e_3\). At \(k=6\), for either one of the two axial traveling waves, every bounded connected smooth sound-soft comparison with connected exterior and the same full complex far field is contained in \(D\). A distinct matching comparison must also miss a point of \(B_{5/4}(-7e_3/10)\). The argument permits crossing, touching and disjoint geometries before the conclusion. It leaves open the case of strictly smaller comparisons that miss part of that ball.

A strictly smaller match must also enter the [analytic core](analytic-collar-penetration.md) and meet both open halves of \(z=-1/2\) by the [two meridian tests](quartic-north-all-parameters.md). For a convex smaller comparison the latter tests put \(-e_3/2\) in its closure.

## The shifted collar

Use \(b=-7e_3/10\) and the barrier sphere of radius \(S=11/5\) about \(b\). On the wall \(1\le r\le1+\sqrt2\), and
\[
 |x-b|^2
   =-\frac25r^2+\frac75r+\frac{189}{100}
   =\frac{623}{200}-\frac25(r-7/4)^2.
\]
The minimum on this radius interval is \(289/100\), attained at \(r=1\). The value at the other endpoint is \((209+60\sqrt2)/100>289/100\). Since \(b\) is inside \(D\),
\[
 B_{17/10}(b)\subset D,\qquad \overline D\subset B_{177/100}(b).
\]
In particular the exterior portion of \(B_S(b)\) has first Dirichlet eigenvalue at least \(4\pi^2>36\). Extend a compactly supported collar test by zero into the concentric annulus with inner radius \(17/10\) and outer radius \(11/5\). Multiplying its radial restriction by the radius about \(b\) converts the radial derivative energy to the unweighted one-dimensional Dirichlet energy. The radial interval has length \(1/2\). Integrating its Poincaré bound over directions and dropping the angular energy gives the claimed spectral bound. [Radial collar inequality](exterior-collar-barrier.md)

## The entire sphere and the upstream ray

For \(\sigma=\pm1\), let \(u_\sigma=e^{6i\sigma z}+s_\sigma\) be the actual total field. The [interval checker](../experiments/certify_quartic_outer_barrier.py) proves the strict rounded estimates in the table.

| Incidence | \(\min_{\partial B_S(b)}|u_\sigma|\) exceeds | \(\sup_{t\ge S}|s_\sigma(b-\sigma t e_3)|\) is below |
|---|---:|---:|
| \(+e_3\) | 0.03128 | 0.651204 |
| \(-e_3\) | 0.03177 | 0.669056 |

The outgoing trial is a degree-36 spherical Hankel and Legendre sum centered at \(b\), with arguments \(6|x-b|\) and \((z+7/10)/|x-b|\). A least-squares fit proposes coefficients, used afterwards as exact binary64 dyadics. The actual wall RMS of the residual \(f=(e^{6i\sigma z}+T)|_{\partial D}\) is enclosed using 4,096 equispaced nodes in the original meridian angle and a holomorphic-strip alias bound. More precisely, on \(|\operatorname{Im}\theta|\le1/16\) put \(t=1-\cos\theta\) and \(r=(t+\sqrt{t^2+4})/2\) with the physical branch. The real part of \(t^2+4\) is bounded below by \(4-\sinh^2(1/16)>0\), and \(|r|<5/2,\ |r'|<11/10\) there. The shifted squared radius is the same displayed quadratic in \(r\). It differs from its positive real-edge value by at most \((17/5)(11/10)(1/16)\), by integrating \(r'\) and comparing the quadratic. Thus the shifted radius uses a single analytic positive-real branch on the strip. Bounds from the Hankel and Legendre recurrences enclose the full residual there by \(M\), giving RMS squared no greater than the sampled square mean plus \(2M^2/(e^{4096/16}-1)\). This follows by Fourier aliasing for \(f(\theta)\overline{f(\bar\theta)}\). [The periodic strip estimate](refined-farfield-certificate.md#checking-the-entire-boundary-and-parameter-box)

The reciprocal point error is uniform for all \(|x-b|\ge S\). Use the original origin for the star multiplier. The real radial bounds \(1\le r<5/2\), \(|r_\theta|\le1\) give \(J/h\le145/8\) for the area and star-support bounds. With \(\delta=S-177/100\), each observation point is at least \(\delta\) from the source wall. The outgoing free kernel satisfies
\[
 |(y\cdot\nabla_y+1-6i|y|)\Phi(x-y)|
 \le \frac{31+(5/2)/\delta}{4\pi\delta}
\]
there, by the pointwise radial derivative bound \(|\nabla\Phi|\le(6+\delta^{-1})|\Phi|\) and \(|y|<5/2\). The weighted reciprocal estimate therefore bounds \(|u_\sigma-e^{6i\sigma z}-T|\) everywhere on these observations by
\[
 \sqrt{2\pi}\frac{145}{8}\frac{31+(5/2)/\delta}{\delta}
                       \operatorname{rms}(f)
 < 2.87\cdot10^{-10}.
\]
Here \(dS\le J\sin\theta\,d\theta\,d\varphi\), \(y\cdot\nu\ge h\), and the flat periodic meridional RMS give the weighted boundary norm bound used in the reciprocal estimate. [Physical point-source bound](reciprocal-point-error.md#weighted-reciprocity-and-a-scalar-point-source-bound)

On the shifted sphere the Hankel argument is constant. The \(P_\ell(\cos\theta)\) trigonometric coefficients are nonnegative and sum to one, so their second derivative in the angle is bounded in modulus by \(\ell^2\). The corresponding incident bound is \(6S+(6S)^2\). The checker uses the resulting global second-derivative bound to enclose the trial between the endpoints of all 4,096 meridian panels. The chord modulus is bounded below by the smaller endpoint modulus minus half the chord length. On the ray with \(x=b-\sigma t e_3\) the Legendre factor is \((-\sigma)^\ell\). The finite Hankel formula, after removing the unit exponential \(e^{6it}\), makes the scattered trial a polynomial in \(S/t\). Its Bernstein coefficients of degree 80 bound its modulus on the full \(0\le S/t\le1\). Adding the reciprocal error proves the table on the complete observation sets. [Spherical Hankel formulas](https://dlmf.nist.gov/10.49)

The sphere bound gives nonvanishing directly. The ray is also zero-free because the scattered modulus is below one and the incident modulus is one. These bounds and the first spectral gap give the claimed containment by the [accessible sphere theorem](exterior-collar-barrier.md). If a distinct contained comparison contains \(B_{5/4}(b)\), its discrepancy chamber lies in the shifted annulus \(B_{177/100}(b)\setminus\overline{B_{5/4}(b)}\). That annulus has width \(13/25\) and hence first Dirichlet eigenvalue greater than \(36\), since \(6(13/25)=3.12<\pi\). A nonzero real quadrature of the comparison total field on the discrepancy chamber is a Dirichlet eigenfunction at \(36\). Its zero extension to the annulus contradicts this bound. [Discrepancy chamber tests](traveling-chamber-scattered-mass.md)

## Nearby smooth shapes and a nonanalytic family

The containment persists for sufficiently close \(C^{2,\alpha}\) radial perturbations of the reference, with \(k\) near six and the incident direction near either axial sign. Use the same shifted sphere and the same signed geometric ray. The strict shifted circumball bound persists, and the smaller inball \(B_{169/100}(b)\) persists, leaving a collar width \(51/100\) with \(6(51/100)<\pi\). Direct-field continuity on separated compact sets preserves the strict field inequalities on the sphere and an initial long compact piece of the ray. Continuity of the pulled-back Neumann trace gives a locally uniform bound on its \(L^1\) norm, so the physical single layer is uniformly \(O(|x|^{-1})\) on the rest of the ray. The common positive star support of these radial graphs also gives the trace bound directly by star-combined coercivity. The perturbation size here is implicit. [Direct-field and Neumann continuity, Theorems 4.1 and 4.3](https://arxiv.org/html/2110.05393v2) · [Star-combined bound, Theorem 1.1 and equation (1.18)](https://people.bath.ac.uk/eas25/papers/scom.pdf)

Every such \(C^\infty\) reference with a nonanalytic wall point is uniquely identified among the indicated smooth comparisons. Connectedness of a smooth solid and of its exterior imply connectedness of its wall by Jordan–Brouwer separation. Indeed, each wall component has the connected exterior on its unbounded side and the solid on its bounded side, so no further wall can lie inside that bounded side. If a distinct contained comparison matched, nested contact rigidity would then make its inclusion strict. Its Helmholtz field would vanish on the full outer wall and be analytic in a neighborhood of it, forcing that smooth wall to be analytic. A concrete choice is to add \(\varepsilon\psi(\omega_3)\) to the quartic radial function, where \(\psi(t)=0\) for \(t\le0\) and \(\psi(t)=e^{-1/t^2}\) for \(t>0\), and \(0<|\varepsilon|\) is sufficiently small. The radial function is nonanalytic at the equator by its flat but nonzero perturbation on the north side. The wall shares that failure because radial projection is an analytic local diffeomorphism on an analytic strictly star-shaped wall. This perturbation argument gives full uniqueness for these smooth nearby examples. The unchanged analytic outer quartic has the two confinement conclusions above. [Nested contact](touching-nodal-boundaries.md) · [Analyticity of the larger wall](analytic-boundary.md)

## Reproduction

```sh
python3 experiments/run_remote.py python experiments/certify_quartic_outer_barrier.py
```

The final run uses 256-bit Arb precision and asserts both rows of the table and the strict reciprocal error bound. [DevCloud output](../experiments/devcloud/20261201T183341Z-8b7be0ad/run.log) · [Exit status](../experiments/devcloud/20261201T183341Z-8b7be0ad/exit-code) · [Source hashes](../experiments/devcloud/20261201T183341Z-8b7be0ad/source-sha256)
