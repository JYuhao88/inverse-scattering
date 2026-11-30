# Forward intensity for a band of planar annulus crossings

Let \(a<b\) be the radii of two concentric sound-soft disks and let \(k>0\). Set \(x_i=ka\), \(x_o=kb\), and define the normalized forward amplitude
\[
 C(x)=\sum_{n=0}^\infty (2-\mathbf1_{n=0})\,\frac{J_n(x)}{H_n^{(1)}(x)}.
\]
The physical planar far field at the forward direction is \(-e^{-i\pi/4}\sqrt{2/(\pi k)}\,C(x)\). Its phase-adjusted extinction is proportional to \(\operatorname{Re} C(x)\). Its forward intensity is proportional to \(|C(x)|^2\). The latter is what a forward phaseless receiver sees. [Disk normalization and three-dimensional polar scaling](double-ring-pole-certificate.md#normalization-and-bounds)

If \(x_o\le32\) and the annulus \(a<r<b\) has a Dirichlet mode of any angular order \(n\ge1\) at \(k^2\), then
\[
             \operatorname{Re} C(x_o)-\operatorname{Re} C(x_i)>\pi/2,
             \qquad |C(x_o)|^2-|C(x_i)|^2>\pi .
\]
In particular this covers every true crossing of distinct angular orders in the band. After conjugation of the radial equation by \(\sqrt r\), the potential is \((n^2-1/4)/r^2>0\), so the Dirichlet interval Poincaré inequality gives \(k(b-a)>\pi\). There is no need to isolate a zero of a crossing determinant for this forward comparison. The bound also supplies the forward limiting input for any large-ring family whose two physical meridians converge to such disks at the crossing frequency. In the ring normalization the squared intensity gap has a strict lower bound \(4\pi\) for all sufficiently large radii: their divided amplitudes converge to \(2i C(x_i)\), \(2i C(x_o)\). The ring construction, multiplicity and convergence required for that step remain separate from the disk certificate. [Transfer for the tuned double-ring family](double-ring-polar-receivers.md)

## Whole-band derivative certificate

The [Arb checker](../experiments/certify_disk_forward_monotonicity.py) verifies on the entire closed interval \([1/2,32]\) that
\[
                (\operatorname{Re} C)'(x)>1/2,\qquad
                (|C|^2)'(x)>1 .
\]
Integration proves the displayed disk gaps if \(x_i\ge1/2\). Below is the finite-interval error calculation. Write \(H=H_n^{(1)}\), \(u=J_n/H\). The Wronskian gives \(u'(x)=-2i/(\pi x H(x)^2)\). On a panel \([a_0,b_0]\) put \(c=(a_0+b_0)/2\), \(\delta=(b_0-a_0)/2\) and \(B=1+(n+1)/a_0\). The Bessel ODE is a first-order system on \((H,H'/B)\) with matrix
\[
        \begin{pmatrix}0&B\\ (n^2/x^2-1)/B&-1/x\end{pmatrix}.
\]
Its maximum absolute row sum is at most \(2B\), since \((n^2/a_0^2+1)/B\le B\) and \(1/a_0\le B\). Grönwall in either direction from \(c\), followed by integrating \(H'\), bounds
\[
 |H(x)-H(c)|\le V:=B\delta e^{2B\delta}\bigl(|H(c)|+|H'(c)|/B\bigr).
\]
The code obtains \(H'(c)\) from the order recurrence at the midpoint. Write \(M=|H(c)|\) and \(L=M-V\). On a panel with \(L>0\), the first derivative formula gives
\[
 \begin{aligned}
 |u(x)-u(c)|&\le \frac{2\delta}{\pi a_0 L^2},\\
 |u'(x)-u'(c)|&\le \frac{2}{\pi a_0}
   \left(\frac{\delta}{cM^2}+\frac{(2M+V)V}{L^2M^2}\right).
 \end{aligned}
\]
The second estimate follows by separating the change of \(1/x\) and of \(1/H^2\), with \(|H(x)^2-H(c)^2|\le(2M+V)V\). [NIST DLMF 10.2.1, Bessel ODE](https://dlmf.nist.gov/10.2.E1) · [NIST DLMF 10.6.2, derivative recurrence](https://dlmf.nist.gov/10.6.E2) · [NIST DLMF 10.5.3, Hankel Wronskian](https://dlmf.nist.gov/10.5.E3)

For the first omitted order \(N\), the same variation bounds certify \(-Y_N>-Y_{N-1}>0\) throughout the panel, with a positive lower bound \(m\) for \(-Y_N\). The order recurrence gives \(|Y_{N+j}|\ge m\,2^j\), using \(2N/b_0-1>2\). The [Bessel series majorant](double-ring-pole-certificate.md#certified-remainder) with \(b_0\) in place of \(17\) gives \(|J_{N+j}|\le J_* 3^{-j}\), where \(J_*=(b_0/2)^N e^{b_0^2/[4(N+1)]}/N!\). Therefore the omitted tails in \(C\) and \(C'\) are bounded by \( (2J_*/m)/(1-1/6)\) and \( [4/(\pi a_0 m^2)]/(1-1/4)\), respectively. This also justifies termwise differentiation. The finite-mode estimates and these geometric tails enclose the deviation of \(C,C'\) from their respective truncated midpoint values by numbers \(E_0,E_1\). The estimate for \(2\operatorname{Re}(C'\overline C)\) uses their product error \(2(|C'_{\rm mid}|E_0+|C_{\rm mid}|E_1+E_0E_1)\). Arb encloses all quantities and the midpoint samples. Rational dyadic bisection gives a covering: the verified consecutive subbands \([1/2,2]\), \([2,6]\), \([6,12]\), \([12,20]\), \([20,32]\) use \(70,256,665,1490,3677\) panels.

## Very small inner argument

For \(0<x\le1/2\), Nicholson's integral and positivity and monotone decrease of \(K_0\) give \(|H_n^{(1)}(x)|\ge |H_n^{(1)}(1/2)|\). Bound the zeroth term in \(C\) by one and bound all other terms by the Bessel series majorant with \(b_0=1/2\). At this endpoint Arb checks \(-Y_1>-Y_0>0\), so the order recurrence gives growth of at least a factor of three for each succeeding order, and the \(J_n\) majorant decreases by at least \(1/8\) per order starting at one. The resulting geometric bound yields \(|C(x)|<3/2\) on the entire small interval. The first four nonnegative terms of \(\operatorname{Re} C(3)\) already give \(\operatorname{Re} C(3)>7/2\). For an annulus mode of nonzero angular order, \(x_o>x_i+\pi>3\). Thus the derivative certificate gives \(|C(x_o)|\ge\operatorname{Re} C(x_o)>7/2\). Both stated gaps follow, using \(\pi<7/2\). [NIST DLMF 10.9.30, Nicholson's integral](https://dlmf.nist.gov/10.9.E30) · [NIST DLMF 10.32.9, integral for \(K_0\)](https://dlmf.nist.gov/10.32.E9)

Run from the repository root with Python and python-flint.

~~~sh
python -B experiments/certify_disk_forward_monotonicity.py
~~~

## An unbounded-band consequence with bounded inner argument

For fixed order \(n\), the leading Hankel asymptotic gives \(J_n(x)/H_n^{(1)}(x)=\frac12(1+e^{-2i(x-n\pi/2-\pi/4)})+O_n(x^{-1})\). The real parts in each adjacent pair tend in sum to one. All real parts in the extinction series are nonnegative. Taking any finite number of adjacent pairs of positive orders therefore gives arbitrarily large eventual lower bounds on \(\operatorname{Re} C(x)\), proving \(\operatorname{Re} C(x)\to+\infty\). For any fixed upper bound on \(x_i\), the small-\(x\) estimate and the uniformly convergent series on compact positive intervals bound \(|C(x_i)|\) uniformly. Thus sufficiently large \(x_o\) gives forward intensity separation for such pairs, with a threshold depending on the inner bound. This asymptotic and the finite-band certificate leave open strict global monotonicity and pairs where both arguments grow with bounded difference. [NIST DLMF 10.17.5, fixed-order Hankel asymptotic](https://dlmf.nist.gov/10.17.E5)
