# Certified physical quadratic trace moments on the unit disk

Use the unit disk in the meridian coordinates \((x,z)=(r\cos\alpha,r\sin\alpha)\), the normalized boundary measure \(d\mu=d\alpha/(2\pi)\), and the unit standing incidences \(\cos(kz)\) and \(\sin(kz)\). Write \(g_+\) and \(g_-\) for the resulting complex outward Neumann traces. Put
\[
 Q(w)=\big((\operatorname{Re}w)^2,\,
       \sqrt2\,\operatorname{Re}w\operatorname{Im}w,\,
       (\operatorname{Im}w)^2\big).
\]
The corresponding coordinates for real symmetric \(2\times2\) matrices are orthonormal for the Frobenius norm. Use the six real even probes \(\cos(h\alpha)\) at orders
\[
                      h\in\{0,2,4,6,10,36\}.
\]
The \(6\times6\) moment matrix \(M(g)\) has rows \(\int \cos(h\alpha)(Q(g_+),Q(g_-))\,d\mu\).

Throughout the [annulus crossing box](annulus-crossing-certificate.md), the [Arb script](../experiments/certify_disk_quadratic_traces.py) proves
\[
 \sigma_{\min}(M(g))>2.14,\qquad
 G=\left(\int(|g_+|^2+|g_-|^2)\,d\mu\right)^{1/2}<17.43,
 \qquad \frac{\sigma_{\min}(M(g))}{2\sqrt6\,G}>0.025 .
\]
Run the certificate with \(\texttt{python experiments/certify_disk_quadratic_traces.py}\) and \(\texttt{python-flint}\). The computed determinant enclosure is \(-2.5629011\cdot10^7\pm0.402\). The reciprocal inverse-Frobenius bound on the least singular value is \(2.1450429\pm1.99\cdot10^{-8}\). All assertions hold on the entire frequency box.

## Exact disk trace and uniform truncation

The generating function \(e^{ik r\sin\alpha}=\sum_{n\in\mathbb Z}J_n(kr)e^{in\alpha}\) gives coefficient two for each positive even cosine order of the first incident standing wave and each positive odd sine order of the second. The constant incident coefficient in the even sector is one. The outgoing radial correction at order \(n\) is proportional to \(H_n^{(1)}(kr)\), with coefficient fixed by the disk Dirichlet condition. Differentiating at \(r=1\), the \(J_n,Y_n\) Wronskian gives the complex trace coefficients
\[
 c_0=-\frac{2i}{\pi H_0^{(1)}(k)},\qquad
 c_n=-\frac{4i}{\pi H_n^{(1)}(k)}\quad(n\ge1).
\]
Thus \(g_+=\sum_{n\ {\rm even}}c_n\cos(n\alpha)\) and \(g_-=\sum_{n\ {\rm odd}}c_n\sin(n\alpha)\). [Bessel generating function](https://dlmf.nist.gov/10.12.E1) · [Bessel Wronskian](https://dlmf.nist.gov/10.5.E2)

For the cutoff \(N=46\), let \(b_n=-Y_n(k)\). Arb verifies \(b_N>b_{N-1}>0\) uniformly on the box. Set \(q=2N/k_+-1>1\), where \(k_+\) is the upper endpoint. The cylinder recurrence
\[
 b_{n+1}=(2n/k)b_n-b_{n-1}
\]
gives \(b_{n+1}\ge q b_n>0\) whenever \(n\ge N\) and \(b_n\ge b_{n-1}>0\). Induction therefore gives
\[
 \sum_{n>N}|c_n|
 \le \frac{4}{\pi}\sum_{j\ge1}\frac{q^{-j}}{b_N}
 =\frac{4}{\pi b_N(q-1)} .
\]
Arb bounds this tail by \(1.1\cdot10^{-14}\) on the whole box. The recurrence applies to exact real Bessel functions and the two seeds are certified intervals. The tail bound controls both uniform trace errors and their joint \(L^2(d\mu)\) error. [Cylinder recurrence](https://dlmf.nist.gov/10.6.E1)

For finite coefficients the script evaluates each Bessel function at the exact midpoint frequency. It encloses its variation using the full half-width times a certified derivative upper bound. For \(B=J,Y\), the identity \(2B_n'=B_{n-1}-B_{n+1}\) gives this bound from adjacent-order Arb evaluations over the full box. The order zero identity is \(B_0'=-B_1\). The actual coefficient divisions use the enclosures of \(J_n,Y_n\) and their squared modulus. [Bessel derivative recurrences](https://dlmf.nist.gov/10.6.E1)

## Moment and norm errors

The truncated products are trigonometric polynomials. Their probe integrals use the product-to-sum identities and exact trigonometric orthogonality. If \(E\) bounds the coefficient tail and \(B\) bounds the sum of absolute truncated coefficients, each exact moment entry lies within \(\sqrt2\,E(2B+E)\) of the corresponding truncated entry. This follows from the difference of squares and the two-term difference of products, with all probes bounded in modulus by one. The certified entrywise error is less than \(2.82\cdot10^{-12}\).

The full matrix enclosure has nonzero determinant and a bounded inverse. The lower bound \(1/\|M^{-1}\|_{\mathrm F}\le\sigma_{\min}(M)\) avoids a numerical singular value decomposition. Orthogonality gives the squared joint norm of the truncation exactly as \(|c_0|^2+\frac12\sum_{n=1}^{N}|c_n|^2\). Add the tail to its square root to bound \(G\).

If a fitted trace pair \(f\) has singular quadratic moment matrix and joint norm at most \(G\), its joint distance from \(g\) is greater than \(0.025\). Indeed, the difference of the rank-one symmetric squares of two real vectors \(a,b\) has Frobenius norm at most \((|a|+|b|)|a-b|\). Applying this to the two parity blocks and integrating against each probe gives
\[
 \|M(g)-M(f)\|_{\mathrm{op}}
 \le \sqrt6\,\big(\|g\|_2+\|f\|_2\big)\|g-f\|_2.
\]
A unit vector in the kernel of \(M(f)\) bounds this matrix difference below by \(\sigma_{\min}(M(g))\). For the planar circular shell at the crossing, the two eigentrace bases have angular factors \((\cos\alpha,\cos12\alpha)\) and \((\sin\alpha,\sin12\alpha)\), up to nonzero radial constants. Their quadratic products satisfy the common relation \(\cos^2\alpha+\sin^2\alpha=\cos^2(12\alpha)+\sin^2(12\alpha)\). Blockwise real recombinations preserve singularity of the fitted moment matrix.

These constants use probability measure on the disk wall. For large rings with unit limiting minor radius, the corresponding measure is \(dS/|\partial O_R|\), or asymptotically \(dS/(4\pi^2R)\), since \(|\partial O_R|\sim4\pi^2R\). Physical \(L^2\) norms are obtained from the probability norm by multiplying by the square root of the wall area. The certificate controls the planar limit at the crossing seed.
