# An interval certificate for upstream scattering by a Dirichlet ball

For a sound-soft ball of radius \(a\) and a unit plane wave of wavenumber \(k\), set \(b=ka\). On the open upstream axis \(x=-rd\), \(r>a\), the scattered field satisfies
\[
 |u^s(-rd)|<1 \qquad (6\le b\le12).
\]
Thus the total field is nonzero on this ray, and no strictly enclosing bounded smooth obstacle with connected exterior can match the ball's full complex far field in this band. Equal far fields would make the ball's total field zero on the enclosing boundary by Rellich and continuity. That boundary crosses the ray. No symmetry of the comparison is needed. Together with the [even equatorial certificate](sphere-inner.md), this gives exclusion of strict enclosures throughout \(0<ka\le12\).

If the comparison boundary is connected, the same frequency range excludes distinct weak enclosures by the [no-contact theorem](touching-nodal-boundaries.md).

## Compactifying the ray

Put \(v=a/r\in(0,1]\), \(t=b/v\), and
\[
 D_\ell(t)=\sum_{p=0}^\ell \frac{(\ell+p)!}{p!(\ell-p)!2^p}(i/t)^p,\qquad
 H_\ell(b,v)=\frac{D_\ell(b/v)}{D_\ell(b)},\qquad
 w_\ell(b)=(2\ell+1)(-i)^\ell j_\ell(b).
\]
These follow from \(h_\ell^{(1)}(t)=(-i)^{\ell+1}e^{it}D_\ell(t)/t\) and \(P_\ell(-1)=(-1)^\ell\). The partial wave expansion becomes
\[
 e^{-i(t-b)}(-u^s(-rd))=v C_b(v),\qquad
 C_b(v)=\sum_{\ell\ge0} w_\ell(b)H_\ell(b,v).
\]
Every \(H_\ell(b,\cdot)\) is a polynomial, including at \(v=0\). The wall condition gives \(|C_b(1)|=1\). Define
\[
 Q_b(v)=\operatorname{Re}\big((vC_b(v))'\,\overline{C_b(v)}\big)
 \quad\text{so that}\quad
 \frac{d}{dv}|v C_b(v)|^2=2vQ_b(v).
\]
The certificate proves \(Q_b(v)>0\) on the closed rectangle \([6,12]\times[0,1]\). Positivity at the wall avoids estimating a small difference of two nearly equal moduli. [DLMF Hankel formulas](https://dlmf.nist.gov/10.49) · [DLMF plane-wave expansion](https://dlmf.nist.gov/10.60.E7)

## Uniform bounds for truncation

Write \(F_\ell(t)=|D_\ell(t)|^2=\sum_{p=0}^\ell c_{\ell p}t^{-2p}\), with \(c_{\ell0}=1\) and
\[
 c_{\ell p}=\frac{(2p)!(\ell+p)!}{4^p(p!)^2(\ell-p)!}.
\]
Thus \(F_\ell\) is positive and nonincreasing in \(t\), and \(|H_\ell(b,v)|\le1\). The Hankel Wronskian gives
\[
 \frac{d}{dt}\arg D_\ell(t)=\frac1{F_\ell(t)}-1.
\]
The coefficient ratio \(c_{\ell p}/c_{\ell,p-1}\le\ell(\ell+1)\) for \(p\ge1\) implies \(1-1/F_\ell(t)\le\min(1,\ell(\ell+1)/t^2)\). Differentiation of the amplitude gives \(0\le -t(\log|D_\ell|)'(t)\le\ell\). Consequently the amplitude contribution to \(|(vH_\ell)'|\) is at most \(\ell+1\) and the phase contribution is at most
\[
 (b/v)\min(1,\ell(\ell+1)v^2/b^2)\le\sqrt{\ell(\ell+1)}.
\]
Hence \(|(vH_\ell)'|\le 2(\ell+1)\) on the whole compactified interval by continuity. [DLMF squared Hankel amplitude](https://dlmf.nist.gov/10.49.iv) · [DLMF Wronskian](https://dlmf.nist.gov/10.50.E1)

The Poisson integral for \(j_\ell\) gives \(|w_\ell(b)|\le b^\ell/(2\ell-1)!!\), taking absolute values in the integral and evaluating the beta integral. The Legendre integral also gives \(|j_\ell|\le1\) and \(|j_\ell''|\le1/3\). For truncation after \(N=32\) set \(A=12^{N+1}/(2N+1)!!\), \(q=12/(2N+3)\). The ratio of each weight majorant to the preceding one in the tail is at most \(q\), so the tails of \(C_b\) and \((v C_b)'\) are bounded by
\[
 E_0=\frac A{1-q},\qquad
 E_1=2 A\left(\frac{N+2}{1-q}+\frac{q}{(1-q)^2}\right).
\]
This also justifies termwise differentiation. For the retained terms the bounds \((N+1)^2\) and \(2(N+1)^3\) follow by \(|j_\ell|\le1\). The difference between the exact and truncated \(Q_b\) is bounded in absolute value by
\[
 2(N+1)^3 E_0+(N+1)^2 E_1+E_0E_1.
\]
All these tail bounds are computed with exact rational arithmetic. [DLMF Poisson and Legendre integrals](https://dlmf.nist.gov/10.54)

## Interval verification

The checker divides \([6,12]\) into rational frequency cells and represents each cell's truncated \(C_b(v)\) by an interval enclosure of its power coefficients. At the midpoint \(b_0\) it encloses \(j_\ell(b_0)=\sqrt{\pi/(2b_0)}\,J_{\ell+1/2}(b_0)\) with Arb. The derivative recurrence \(j_\ell'=\ell j_\ell/b-j_{\ell+1}\) and \(|j_\ell''|\le1/3\) enclose the variation up to the cell radius \(\delta\) by \(\delta|j_\ell'(b_0)|+\delta^2/6\). For the reciprocal Hankel polynomial factor, \(|D_\ell'/D_\ell|\le\ell/b+1\) bounds its variation by
\[
 |1/D_\ell(b_0)|\big(\exp(\delta(1+\ell/b_{\rm left}))-1\big).
\]
This follows by integrating the logarithmic derivative of \(1/D_\ell\) along the real frequency interval. The numerator coefficients are enclosed by interval powers of \(i/b\). [DLMF derivative recurrence](https://dlmf.nist.gov/10.51.E2) · [Johansson, rigorous arithmetic and special functions in Arb](https://fredrikj.net/math/arbpaper.pdf)

For the scalar polynomial of degree at most \(2N\), subtract the uniform tail bound from its constant coefficient and convert the resulting coefficient balls to the Bernstein basis on \(v\in[0,1]\). For degree \(m\), the \(j\)-th Bernstein coefficient of \(\sum a_p v^p\) is \(\sum_{p=0}^j a_p\binom{j}{p}/\binom{m}{p}\). The basis is nonnegative and sums to one, so positive lower endpoints certify the entire radial interval. Any inconclusive frequency cell is bisected. The script reports failure if a cell reaches its depth limit without a proof.

The run below certified the full rectangle with 50,798 boxes. Its smallest certified lower bound for \(Q_b\) exceeded \(1/10{,}000\), giving \(1-|u^s(-rd)|^2\ge (1-v^2)/10{,}000\) in that run.

Run from the repository root in a disposable environment. [Executable checker](../experiments/certify_upstream_sphere.py)

```sh
python3 -m venv /tmp/sphere-cert
/tmp/sphere-cert/bin/python -m pip install python-flint==0.6.0
/tmp/sphere-cert/bin/python experiments/certify_upstream_sphere.py
```
