# Excluding crossings of a reference ball

Let \(B=B_a(c)\) be a sound-soft ball and \(D\) a bounded smooth sound-soft domain with connected boundary and connected exterior. For one unit incident plane wave of direction \(d\) and wavenumber \(k\), suppose their full complex far fields agree. For \(0<ka\le20\), the boundaries either coincide or are disjoint. In particular the comparison cannot cross the sphere. The [outward rays](sphere-upstream-extension.md) then exclude a strict enclosure, and the [inward ray and low-frequency variational argument](sphere-inside-equator.md) exclude a strictly interior comparison throughout the same range. These conclusions make no symmetry or star-shapedness assumption on the comparison.

## Why a crossing needs a zero of the ball's normal derivative

The ball's total field \(U\) continues analytically to \(\mathbb R^3\setminus\{c\}\). Equal far fields make it agree with the physical comparison field throughout the comparison exterior with \(c\) removed. The center is strictly inside \(D\), and the continued \(U\) vanishes on \(\partial D\). These are the [ball continuation and center exclusion](ball-reference.md#continuing-through-the-reference-sphere).

If \(\partial_r U(a,\omega)\ne0\) at a sphere point, the local identity
\[
 U(r,\omega)=(r-a)\int_0^1\partial_r U(a+s(r-a),\omega)\,ds
\]
makes the sphere the only zero set there. The integral is complex and nonzero in a neighborhood of that point. If \(\partial_r U\) is nonzero everywhere on the sphere, any intersection with \(\partial D\) therefore makes the two boundaries locally identical. The intersection is open and closed in both connected hypersurfaces, so they coincide, as do the bounded domains. With disjoint boundaries and \(c\in D\), either \(\overline D\subset B\) or \(\overline B\subset D\). Indeed the connected comparison boundary lies on one side of the sphere, and the comparison is bounded and contains the center. The latter enclosure is excluded through \(ka=20\) by the [equatorial](sphere-inner.md) and [upstream](sphere-upstream-extension.md) escape rays. The [combined proof](sphere-inside-equator.md) also gives a route through the certified band without the all-frequency center-contact estimate.

## Exact complex spherical trace

Normalize the incident phase to \(e^{ikd\cdot(x-c)}\), write \(b=ka\), and let \(\theta\) be the polar angle from \(d\). The spherical Hankel polynomial
\[
 D_\ell(b)=\sum_{p=0}^\ell\frac{(\ell+p)!}{p!(\ell-p)!2^p}(i/b)^p,\qquad
 h_\ell^{(1)}(b)=(-i)^{\ell+1}e^{ib}D_\ell(b)/b
\]
gives the exact normalized trace
\[
 G(b,\theta)=e^{ib}a\,\partial_r U(a,\theta)
       =\sum_{\ell\ge0}\frac{(2\ell+1)(-1)^\ell}{D_\ell(b)}
         P_\ell(\cos\theta).
\]
In fact the outgoing modal coefficient is fixed by the zero Dirichlet value at \(r=a\), and \(j_\ell'h_\ell^{(1)}-j_\ell(h_\ell^{(1)})'=-i/b^2\). This computes the trace coefficients by differentiation of each projected radial field. The absolute convergence estimate below and completeness then identify the smooth trace. The same nonvanishing condition appears as an assumption for a reconstruction method in Serranho's work, where it is illustrated numerically. [DLMF Hankel formulas](https://dlmf.nist.gov/10.49) · [DLMF Wronskian](https://dlmf.nist.gov/10.50.E1) · [Serranho, thesis, Remark 4.5](https://d-nb.info/988952734/34)

The leading inverse power in \(|D_\ell(b)|^2\) has coefficient \(((2\ell-1)!!)^2\), and all its other coefficients are nonnegative. Thus the \(\ell\)-th term is bounded in modulus by \((2\ell+1)b^\ell/(2\ell-1)!!\). For \(0<b\le1/4\), the \(\ell=0\) term is \(1\), the absolute first term in the remaining series is at most \(3/4\), and consecutive majorants after that term have ratio at most \(5/36\). In particular \(|G|\ge4/31\) on this low-frequency band. On \(b\le20\) the code below uses the same majorant to bound the tail above degree 53 by a geometric series. [DLMF squared Hankel amplitude](https://dlmf.nist.gov/10.49.iv)

## Box bounds for the remaining frequencies

Write \(s_\ell=1/D_\ell\) and \(L_\ell=D_\ell'/D_\ell\). The positive sum for \(|D_\ell|^2\) gives \(|(\log |D_\ell|)'|\le\ell/b\). The Wronskian gives \((\arg D_\ell)'=1/|D_\ell|^2-1\), of magnitude at most one. Thus on a frequency cell with left endpoint \(b_-\), \(|L_\ell|\le M_\ell=1+\ell/b_-\). If \(b_0\) and \(\delta_b\) are the midpoint and radius, this also gives \(|s_\ell|\le |s_\ell(b_0)|e^{M_\ell\delta_b}\) throughout that cell. The radial equation for \(e^{ib}D_\ell\) yields
\[
 s_\ell'=-s_\ell L_\ell,\qquad
 s_\ell''=s_\ell\left(2L_\ell^2+2iL_\ell-\ell(\ell+1)/b^2\right).
\]
The angular derivatives of \(P_\ell(\cos\theta)\) are bounded in order \(m\) by \(\ell^m\) for \(m=1,2\). To see this, factor the Legendre generating function as \((1-e^{i\theta}z)^{-1/2}(1-e^{-i\theta}z)^{-1/2}\). Its \(\ell\)-th coefficient is a trigonometric polynomial with nonnegative Fourier coefficients summing to one and frequencies of magnitude at most \(\ell\). [DLMF Legendre generating function](https://dlmf.nist.gov/18.12.E11)

At each box center the finite sum and its two first derivatives are evaluated with Arb complex balls. The displayed bounds give uniform upper bounds \(H_{bb},H_{b\theta},H_{\theta\theta}\) for the three second derivatives of the finite sum across that entire box. For frequency and angle radii \(\delta_b,\delta_\theta\), the first-order Taylor estimate gives a lower bound
\[
 |G_N|-\delta_b|\partial_b G_N|-\delta_\theta|\partial_\theta G_N|
 -\tfrac12\delta_b^2 H_{bb}-\delta_b\delta_\theta H_{b\theta}
 -\tfrac12\delta_\theta^2 H_{\theta\theta}-\text{tail}.
\]
The center values are the first three terms. Each accepted box has strictly positive lower bound. The standalone checker uses Python with \(\texttt{python-flint==0.6.0}\). It covers \([1/4,20]\times[0,22/7]\) with exact rational subdivisions, including \(0\le\theta\le\pi\). It raises an error if subdivision fails. [Johansson, rigorous Arb interval arithmetic](https://fredrikj.net/math/arbpaper.pdf)

Run the [wall-trace checker](../experiments/certify_sphere_wall.py) in a disposable environment from the repository root.

```sh
python3 -m venv /tmp/sphere-wall-cert
/tmp/sphere-wall-cert/bin/python -m pip install python-flint==0.6.0
/tmp/sphere-wall-cert/bin/python experiments/certify_sphere_wall.py
```

The checker completed with 329,668 accepted boxes.

## A necessary core-radius restriction at higher frequencies

Suppose \(\overline D\subset B\), and let \(r_*=\operatorname{dist}(c,\partial D)>0\). The shell \(B\setminus\overline D\) is contained in \(r_*<r<a\). A match makes \(D\) rotation invariant and supplies two independent real axisymmetric shell modes at \(k^2\). The shell is connected since each of its points can reach the full spherical collar by following an exterior path to infinity as far as its first entry into the collar. Its positive ground state is axisymmetric with smaller eigenvalue. Extending their three-dimensional trial space by zero to the annulus thus bounds its third axisymmetric Dirichlet eigenvalue by \(k^2\). [Inherited symmetry and independence](ball-reference.md#clipping-the-physical-field-to-the-part-of-the-ball-outside-the-comparison)

For spherical degree \(\ell\), multiplying the radial factor by \(r\) gives the interval potential \(\ell(\ell+1)/r^2\) on \((r_*,a)\). Every mode with radial index at least two has eigenvalue at least \(4\pi^2/(a-r_*)^2\). For \(\ell\ge2\) the first eigenvalue strictly exceeds \(\pi^2/(a-r_*)^2+6/a^2\), because the potential strictly exceeds \(6/a^2\) in the open interval. At most the first radial modes of degrees zero and one can lie at or below this threshold. The necessary inequality is therefore
\[
 (ka)^2>\frac{\pi^2}{(1-r_*/a)^2}+6.
\]
This rules out a comparison that contains a sufficiently large concentric core. Above \(ka=20\), this estimate leaves the case of a sufficiently small core undecided.
