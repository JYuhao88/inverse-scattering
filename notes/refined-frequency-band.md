# A validated frequency interval for the refined shape box

Use the exact decimal coefficients in [refined_pair.json](../experiments/baseline/refined_pair.json) as the center and independently vary each of its ten radius and gap coefficients by at most \(\delta=10^{-5}\). Fix axial unit plane-wave incidence. Let \(R_i\) be the inner radius, \(R_o=R_i+G\) the outer radius, and \(G\) the gap. Each is expressed in \(P_0,P_2,P_4,P_6,P_8\) evaluated at \(x=\cos\theta\). The effective outer coefficient uncertainty is at most \(2\delta\). Reflection covers the reversed axial incidence. No spectral multiplicity of the numerically fitted pair is an input.

The relevant code is [certify_refined_band.py](../experiments/certify_refined_band.py). Its first part is an exact radial eigenvalue bound. Its second part checks 2048 closed frequency intervals with rational endpoints covering \([0.94,1.08]\). Run it with the same NumPy, SciPy and python-flint environment as the [single-box far-field checker](../experiments/certify_refined_farfield.py):

```sh
OPENBLAS_NUM_THREADS=1 python -B experiments/certify_refined_band.py
```

The four-worker default can be changed with `--workers`. The script uses 192-bit Arb, 1536 periodic quadrature nodes per central wall, and outgoing multipoles through degree 70. The floating-point fits only propose trials.

The 2048-cell run at 192-bit precision certified a uniform forward amplitude separation greater than 42.1387 on \([0.94,1.08]\). The lowest certificate was on \([47/50,96263/102400]\). The [operator and parity bounds](fitted-pair-parity-trace-gap.md) give a traveling-wave Neumann distance greater than 0.1981, an even standing-wave distance greater than 0.1221 and an odd standing-wave distance greater than 0.1161 on that band. With the low-frequency proof below, **both standing-wave pressures are individually separated from their respective shell spaces at every \(0<k\le1.08\)** throughout the ten-coefficient box. The [complex-wall argument](refined-goursat-certificate.md) already gives qualitative separation of the traveling wave at every frequency on a larger shape box. The estimates here quantify the physical distance separately in both parities. A separate [rational eigenvalue count](refined-shell-bracketing.md) proves qualitative traveling-wave exclusion through \(k=1.050271\) by a different method.

## The low-frequency interval from the radial gap

Write \(a_j\) for the central inner radius coefficients and \(b_j\) for the central gap coefficients. The inequalities \(a_0>\sum_{j>0}|a_j|+5\delta\) and \(b_0>\sum_{j>0}|b_j|+5\delta\) give a positive inner radius and strict nesting throughout the box since \(|P_\ell|\le1\). To get a sharper upper bound on the gap, write \(t=x^2\), so the central gap is a degree-four polynomial on \([0,1]\). On each of the 32 rational intervals \([j/32,(j+1)/32]\), use the affine coordinate \(u\in[0,1]\). For local power coefficients \(c_i\), the Bernstein coefficient of index \(j\) in degree four is
\[
 B_j=\sum_{i=0}^j c_i\binom{j}{i}/\binom{4}{i}.
\]
The Bernstein basis is nonnegative and sums to one. Thus the largest coefficient across every subinterval bounds the central gap pointwise, and adding \(5\delta\) bounds all perturbed gaps. All these calculations use exact rational arithmetic, including the original decimal coefficient data. The certified upper bound is less than \(3.307921\).

Let \(v\) be a Dirichlet shell eigenfunction at \(k^2\). Along each ray, set \(w(r,\omega)=r v(r,\omega)\) on \(R_i(\omega)<r<R_o(\omega)\). Its Dirichlet endpoint values vanish. Expanding \(|\partial_r w|^2\) and integrating the derivative \(\partial_r(r|v|^2)\) gives
\[
 \int_{R_i}^{R_o} r^2|\partial_r v|^2\,dr
 =\int_{R_i}^{R_o}|\partial_r w|^2\,dr
 \ge\frac{\pi^2}{G(\omega)^2}\int_{R_i}^{R_o}|w|^2\,dr.
\]
Upon integrating over directions and using the nonnegative angular gradient energy, one obtains
\[
 k^2\ge\frac{\pi^2}{(\sup G)^2}.
\]
The certified lower bound for \(\pi/\sup G\) throughout the box exceeds \(0.94971823\). Thus spectral necessity alone excludes a match for all \(0<k\le0.94\), with an overlap into the numerical band. [Shell spectral necessity](uniqueness.md#exact-cauchy-matching-criterion)

There is a quantitative trace bound even below the first numerical cell. There the shell trace space is \(\{0\}\). The physical single-layer equation is \(S_k g_o=e^{ikz}|_{\Gamma_o}\). For any two radial directions \(u,w\), the distance between the wall points is at least \(m_o|u-w|\), with \(m_o=R_{\min,o}\). The surface density is at most \(J_o\) per unit solid angle. The integral of \(1/|u-w|\) over the unit sphere in \(w\) is \(4\pi\). Thus the absolute kernel of \(S_k\) has row and column integrals at most \(J_o/m_o\), and the \(L^2\) Schur test gives the same operator bound uniformly in \(k\). Since \(|\Gamma_o|\ge4\pi m_o^2\),
\[
 \|g_o\|_{L^2(\Gamma_o)}\ \ge\ \sqrt{4\pi}\,m_o^2/J_o>1 .
\]
The last strict inequality is evaluated by the checker over the whole shape box. Combining the two frequency ranges gives a physical traveling-wave trace distance greater than \(0.1981\) on **all** \(0<k\le1.08\). [Dirichlet layer equation](capacity-obstruction.md)

## Finite far-field certificates beyond the radial cutoff

In a rational cell \([a,b]\), take \(c=(a+b)/2\) and \(\varepsilon=(b-a)/(b+a)\). Dilation gives
\[
 A_D(k,\omega)=c^{-1}A_{cD}(k/c,\omega)
\]
for the outgoing convention \(u^s(r\omega)=e^{ikr}A_D(k,\omega)/r+O(r^{-2})\). Indeed \(u_D^s(k,x)=u_{cD}^s(k/c,cx)\). The scaled wavenumber lies in \([1-\varepsilon,1+\varepsilon]\). The unit-center certificate applies to the scaled central radius coefficients, with coefficient uncertainties \(c\delta\) for the inner radius and \(2c\delta\) for the outer radius. These are exact rational inputs.

For each scaled wall, the shared checker fits a central finite outgoing series, then encloses its spherical argument residual and its first two derivatives using the analytic-strip trapezoidal estimate. It uses an argument third-derivative bound to cover the whole interval. The exterior residual estimate bounds the physical far-field error for that trial. If the two trials have forward numerators \(N_i,N_o\) and error radii \(E_i,E_o\) in the scaled geometry, the claimed bound in original units is
\[
 |A_{D_i}(k,d)-A_{D_o}(k,d)|
 \ge c^{-1}\!\left(\frac{|N_i-N_o|}{1+\varepsilon}-E_i-E_o\right).
\]
Every cell must pass a strict Arb positivity check. The exact rational partition guarantees coverage at the shared endpoints as well. There is no interpolation of the physical amplitudes between pointwise numerical samples. [Shared validation of wall residual and far field](../experiments/certify_refined_farfield.py)

## Uniform shell trace bound on the numerical band

The forward separation bound also gives a normal-trace residual via the reciprocal probe \(b=u_i(\cdot;-d)|_{\Gamma_o}\). Use the unscaled radius and gap bounds and the largest frequency \(1.08\) to bound \(\|b\|_{L^2(\Gamma_o)}\) uniformly, then divide \(4\pi\) times the certified forward separation by that bound. This applies to the entire exact shell trace space, even at resonance. [Reciprocal trace identity and probe estimate](refined-farfield-certificate.md#turning-the-observed-gap-into-a-shell-trace-distance)

For the norm bound let \(g>0\) be the uniform radial gap lower bound, \(m_i,m_o\) the two radius lower bounds, and \(T_i\) the inner polar derivative upper bound. For directions \(\xi,\eta\in S^2\) and corresponding outer and inner points, the squared distance equals
\[
 (R_o(\xi)-R_i(\eta))^2+R_o(\xi)R_i(\eta)\|\xi-\eta\|^2.
\]
On the other hand, \(g\le |R_o(\xi)-R_i(\eta)|+(\pi T_i/2)\|\xi-\eta\|\). Since both radii are at least \(m_i\), Cauchy–Schwarz gives the Euclidean distance lower bound \(d_*=g/\sqrt{1+(\pi T_i/(2m_i))^2}\). The same squared distance is at least \(m_i m_o\|\xi-\eta\|^2\). The sphere integral of the reciprocal of the maximum of these two squared lower bounds is
\[
 \frac{\pi}{m_i m_o}\left(1+\log\frac{4m_i m_o}{d_*^2}\right).
\]
The checker verifies \(d_*^2<4m_i m_o\), then combines the integral, the surface Jacobian bounds and the physical inner normal-derivative estimate to bound the reciprocal probe norm by \(30269\).

The improved bounds use the [quadratic inner Green-layer estimate](fitted-pair-parity-trace-gap.md). Each frequency-cell pair of trials is split into even and odd Legendre coefficient sums before restoring physical units. The lower bounds for the half-sum and half-difference of the two axial receivers over the whole band are 16.0090 and 14.4720. The same unscaled upper bound for the inner Green operator at the largest frequency applies across all cells.

## Low-frequency standing traces

For \(0<k<0.94\) the radial spectral cutoff makes both shell target spaces zero. On the outer wall the free single layer applied to the corresponding total Neumann trace equals its incident cosine or sine. Its operator norm is at most \(J_o/m_o\) as above. Write \(M_o\) for the outer radius upper bound, and use the direction cosine \(\mu\) about the incident axis. The physical surface area density is at least \(m_o^2\) per unit solid angle. On \(|\mu|\le s_e=\min(1,\pi/(4kM_o))\) we have \(\cos^2(kz)\ge1/2\). On \(|\mu|\le s_o=\min(1,\pi/(2kM_o))\), sine concavity gives \(\sin^2(kz)\ge4k^2m_o^2\mu^2/\pi^2\). Integrating these true incident fields on the two belts proves
\[
 \|g_e\|_2\ge (m_o^2/J_o)\sqrt{2\pi s_e},\qquad
 \|g_o^{\rm odd}\|_2\ge (4km_o^3/J_o)\sqrt{s_o^3/(3\pi)}.
\]
Taking \(k=0.94\) only in the two belt widths gives a uniform even distance greater than 0.20548 and an odd distance greater than \(0.18258 k\) for every \(0<k\le0.94\). The odd total field vanishes in the static limit, so the factor of \(k\) is essential. Combining the two ranges gives even distance greater than 0.1221 and odd distance greater than \(0.1161\min(k,1)\) on the entire interval \(0<k\le1.08\). [Angular integrals in Lean](../InverseScattering/LowFrequencyParityBelt.lean)
