# The positive Yukawa tests in the spherical radial channel

Let two concentric sound-soft balls have radii \(0<a<b\), let \(k>0\), and put \(d=b-a\), \(\lambda=k^2\). Work first with the \(l=0\) channel alone. Write the field as \(Y_{00}u(r)\) with \(\|Y_{00}\|_{L^2(S^2)}=1\), and set \(w(x)=(a+x)u(a+x)\) for \(x>0\). This is a unitary radial reduction to \(L^2(0,\infty;dx)\). The exterior Dirichlet Laplacian becomes \(H=-\partial_x^2\) with \(w(0)=0\). Choose the outer-wall Neumann datum \(p=Y_{00}/b\), so the surface source \(p\,\delta_{\partial B_b}\) becomes the unit point source \(q=\delta_d\). Indeed its pairing with a radial-channel test is \(b\) times the coefficient of \(p\), multiplied by the test's reduced value at \(d\). Multiplying \(p\) by any complex constant multiplies all the squared masses below by its modulus squared.

Let \(T=(H+\lambda)^{-1}\), \(v=Tq\), \(B=4\lambda T(I-\lambda T)\), and \(M_N=\sum_{j=0}^{N-1}\langle B^j v,v\rangle\). Let \(M_{\rm imp}\) be the squared volume norm of the shell solution with zero inner Dirichlet value and outer condition \((\partial_r-i\eta)u=1/b\) for the scalar radial coefficient, with \(\eta>0\). At a match, its outer Dirichlet value is zero and it supplies the shell eigenfunction with Neumann datum \(p\). Thus rejection occurs if any \(M_N>M_{\rm imp}\). [Forced shell problem](impedance-trace-distance.md)

## Explicit first term, matched mass and a finite rejection

The half-line resolvent has
\[
 v(x)=\frac{e^{-k|x-d|}-e^{-k(x+d)}}{2k},\qquad
 M_1=\frac{1-(1+2kd)e^{-2kd}}{4k^3}.
\]
For the second identity one can integrate \(|v|^2\), or apply \(-\partial_\lambda\) to the kernel's diagonal value \((1-e^{-2kd})/(2k)\). The latter differentiates one resolvent into its square.

In the impedance problem the outer condition on \(w\) is \(w'(d)-(b^{-1}+i\eta)w(d)=1\). The term \(b^{-1}\) comes from differentiating \(u=w/r\). Solving the interior ODE gives
\[
 \begin{aligned}
 w_{\rm imp}(x)
   &=\frac{\sin(kx)}{k\cos(kd)-(b^{-1}+i\eta)\sin(kd)},\\
 M_{\rm imp}
   &=\frac{d/2-\sin(2kd)/(4k)}
           {(k\cos(kd)-b^{-1}\sin(kd))^2+\eta^2\sin^2(kd)} .
 \end{aligned}
\]
The denominator is nonzero since \(\eta>0\) and \(\sin(kd)=0\) forces \(|\cos(kd)|=1\). This channel matches precisely when \(kd=m\pi\), \(m\ge1\). In that case \(M_{\rm imp}=d/(2k^2)\). Extending the reduced shell mode \(\sin(kx)/(k\cos(kd))\) by zero beyond \(d\) gives \((H-\lambda)w=\delta_d\) distributionally, since its derivative at \(d\) from the left is one. This proves the mass comparison directly in the matched case.

There is a rationally enclosed one-step mismatch at \(k=\eta=1\), \(a=1\), \(b=5/4\). Since \(e^{1/2}>1+1/2+1/8=13/8\), one has \(M_1>1/52\). Also
\[
 \cos(1/4)-(4/5)\sin(1/4)
       \ge 31/32-1/5=123/160>3/4,
 \qquad
 \int_0^{1/4}\sin^2 x\,dx\le 1/192 .
\]
Therefore \(M_{\rm imp}<1/108<1/52<M_1\). The example uses fixed finite impedance and exact inequalities.

For any prescribed mismatch \(\sin(kd)\ne0\), one can also make the first step reject by choosing
\[
 \eta>\frac{1}{|\sin(kd)|}
     \sqrt{\frac{d/2-\sin(2kd)/(4k)}{M_1}} .
\]
This holds because the impedance denominator is at least \(\eta^2\sin^2(kd)\). Near a nonzero matched thickness this sufficient impedance scale grows like the reciprocal of the detuning.

## Fixed impedance close to a matching thickness

In the unitary sine transform, \(H\) has spectral variable \(s^2\) and the unit point source has transform \(\sqrt{2/\pi}\sin(ds)\). Equivalently, in the spectral variable \(t=s^2\) its squared density is \(\sin^2(d\sqrt t)/(\pi\sqrt t)\). The finite geometric sum gives the positive formula
\[
 M_N=\frac2\pi\int_0^\infty \sin^2(ds)
       \frac{1-\big(4k^2s^2/(s^2+k^2)^2\big)^N}{(s^2-k^2)^2}\,ds .
\]
The integrand at \(s=k\) has its removable value. If \(kd=m\pi\), the limiting integrand is integrable, and the sine transform of the zero extension above identifies its mass as \(M_\infty=M_{\rm imp}\). Each finite \(M_N\) is strictly below this mass, since the factor subtracted inside the numerator is positive almost everywhere and \(\sin^2(ds)\) is positive almost everywhere.

Put \(\theta=kd\), \(y=(s^2-k^2)/(s^2+k^2)\), and define
\[
 f_\theta(y)=\sqrt{\frac{1-y}{1+y}}\,
          \sin^2\!\left(\theta\sqrt{\frac{1+y}{1-y}}\right),\qquad
 g_\theta(y)=\frac{f_\theta(y)+f_\theta(-y)}2 .
\]
After change of variables and symmetrization,
\[
 M_N=\frac1{2\pi k^3}\int_{-1}^{1}
       g_\theta(y)\frac{1-(1-y^2)^N}{y^2}\,dy .
\]
Let \(I_N\) be the integral of the same kernel without \(g_\theta\). Split off \(g_\theta(0)=\sin^2\theta\), and write the result as
\[
 2\pi k^3 M_N=\sin^2\theta\, I_N+R(\theta)+O(N^{-1/2}),\qquad
 R(\theta)=\int_{-1}^1\frac{g_\theta(y)-\sin^2\theta}{y^2}\,dy .
\]
Here the error is uniform for \(\theta\) in any fixed compact interval. Near zero the symmetrized difference is \(O(y^2)\) uniformly. Away from zero the quotient is dominated by an integrable constant times \((1-|y|)^{-1/2}\). Multiplying these two bounds by \((1-y^2)^N\) gives \(O(N^{-1/2})\) on a fixed neighborhood of zero by \((1-y^2)^N\le e^{-Ny^2}\), and exponential decay off that neighborhood. The same local quadratic estimate applies to the \(\theta\)-derivative after subtracting \(\partial_\theta\sin^2\theta\). Off the neighborhood the derivative \(\partial_\theta f_\theta(y)=\sin(2\theta\sqrt{(1+y)/(1-y)})\) is bounded by one. These bounds prove that \(R\) is locally Lipschitz.

In particular \(I_N\ge\sqrt N\): on \(|y|\le N^{-1/2}\), \(1-(1-y^2)^N\ge Ny^2/2\). Integration by parts also gives \(I_N=-2+2N\,\mathrm{B}(1/2,N)\), where \(\mathrm B\) is the Euler beta function. Thus \(I_N\sim2\sqrt{\pi N}\) and, at each fixed mismatch,
\[
           M_N\sim\frac{\sin^2(kd)}{\sqrt\pi\,k^3}\sqrt N .
\]

For fixed \(k,a,\eta\), vary \(d\) near \(d_0=m\pi/k\) and write \(\epsilon=k(d-d_0)\). At \(\epsilon=0\) one has \(R(kd_0)=2\pi k^3 M_{\rm imp}(d_0)\). The impedance mass is smooth as a function of \(d\) near \(d_0\), including the dependence \(b=a+d\). For small \(|\epsilon|\), \(\sin^2\epsilon\ge\epsilon^2/4\). Consequently there is a pair-dependent \(C\) such that
\[
 2\pi k^3(M_N-M_{\rm imp})
   \ge \tfrac14\,\epsilon^2\sqrt N-C|\epsilon|-C/\sqrt N .
\]
Choosing \(N=\lceil L^2/|\epsilon|^2\rceil\) with one sufficiently large fixed \(L\) gives strict rejection for every sufficiently small nonzero detuning. Thus the sufficient number of terms at fixed impedance is \(O(|\epsilon|^{-2})\) near a nonzero matched thickness. This is a one-sided bound on how soon rejection can be certified.

## Relation to the plane wave

The exact match here is a match for the \(l=0\) Herglotz incidence \(j_0(kr)\). A traveling plane wave contains this channel along with higher degrees. Both concentric obstacles and the direct problems commute with spherical harmonic projection. Its \(l=0\) outer Neumann coefficient is nonzero, since the corresponding radial field vanishes at \(b\) and a zero derivative there would force the radial solution to vanish identically despite its prescribed incoming term. Thus any radial-channel rejection above also rejects a traveling match for the concentric pair. At \(kd=m\pi\) this particular channel provides no obstruction and says nothing by itself about the other angular degrees. [Single-wave uniqueness with a ball reference](ball-nodal-rigidity.md)
