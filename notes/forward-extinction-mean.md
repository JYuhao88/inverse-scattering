# Real-frequency means of forward extinction

Let \(D\subset\mathbb R^3\) be a bounded smooth sound-soft obstacle with connected exterior, let \(d\in S^2\) be the plane-wave incidence direction, and let \(P_D=|\pi_{d^\perp}(D)|\) be its planar projection area. Write \(A_D(k;d,d)\) for the forward coefficient of \(e^{ikr}/r\), and
\[
                  \sigma_D(k)=\int_{S^2}|A_D(k;\omega,d)|^2\,dS_\omega
\]
for the total scattering cross section at \(k>0\). For a sound-soft obstacle this equals total extinction. The [imaginary-axis forward identity and shadow limit](forward-imaginary-axis.md) connect the physical data to the holomorphic forward function
\[
       H_D(z)=A_D(z;d,d)/z,\qquad
       \operatorname{Im}H_D(z)\ge0,\qquad
       \lim_{\tau\to+\infty}\operatorname{Im}H_D(i\tau)=P_D/(2\pi).
       \tag{1}
\]
The following argument uses precisely (1), boundary continuity of \(H_D\) at nonzero real wavenumbers, and the real optical theorem. It gives
\[
            \lim_{K\to+\infty}\frac1K\int_0^K\sigma_D(k)\,dk
                           =2P_D.                                  \tag{2}
\]
Trapping has no role in this passage from imaginary to real frequencies.

## An elementary Tauberian argument for (2)

Let \(\mu\) and \(b\ge0\) be the measure and linear coefficient of the Herglotz representation, with normalization
\[
 \operatorname{Im}H_D(x+iy)
       =by+\int_{\mathbb R}\frac{y}{(u-x)^2+y^2}\,d\mu(u),
             \qquad \int_{\mathbb R}\frac{d\mu(u)}{1+u^2}<\infty .
\]
Finiteness of the limit in (1) forces \(b=0\). The real symmetry \(A_D(-\overline z;d,d)=\overline{A_D(z;d,d)}\) follows by conjugating the equation, incoming wave, and outgoing fundamental solution. Thus \(H_D(-\overline z)=-\overline{H_D(z)}\) and \(\mu\) is even. At positive real \(k\), the optical theorem gives \(4\pi\operatorname{Im}H_D(k)=\sigma_D(k)\). The scattering solution is holomorphic across each positive real \(k\) in a neighborhood of that \(k\), by analytic dependence and invertibility at the real point of the exterior combined-field operator. The symmetry gives the analogous continuation on the negative axis. Local Stieltjes inversion therefore gives \(d\mu(u)=\sigma_D(|u|)\,du/(4\pi^2)\) on \(\mathbb R\setminus\{0\}\). An atom at zero is finite and will contribute only \(O(K^{-1})\) to the mean. [Optical-theorem normalization](data-symmetry.md) · [Herglotz representation and Stieltjes-transform normalization](https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/karamatas-theorem-for-regularized-cauchy-transforms/ABA8623327863300AD92FA45C94E2CC5)

Write \(L=P_D/(2\pi)\). For \(R>0\), set \(v=u/R\) and \(t=(1+v^2)^{-1}\). Push the weighted measure \(t\,d\mu(u)/R\) forward by \(u\mapsto t\) to a positive measure \(\nu_R\) on the compact interval \([0,1]\). Its total mass is \(\operatorname{Im}H_D(iR)\), hence is bounded for large \(R\). For every \(a>0\),
\[
       \int_{[0,1]}\frac{a}{1+(a^2-1)t}\,d\nu_R(t)
                         =\operatorname{Im}H_D(iaR)\longrightarrow L .
\]
These identities determine every subsequential weak limit. Indeed, for \(|a^2-1|<1\) divide by \(a\) and expand in a uniformly convergent power series in \(a^2-1\). Uniqueness of the coefficients determines all the moments of \(t\). Polynomials are uniformly dense in \(C([0,1])\), which determines the finite limit measure. The model \(\mu(du)=(L/\pi)du\) gives a constant Poisson integral \(L\) and hence gives exactly this limit \(\nu\), the push-forward of \((L/\pi)(1+v^2)^{-1}dv\). Weak compactness and uniqueness then give convergence of all the \(\nu_R\).

To recover the unweighted interval mass, use the bounded test \(t^{-1}\mathbf 1_{[1/2,1]}(t)\), taken as zero below \(1/2\). Its discontinuity at \(1/2\) has zero \(\nu\)-mass. Consequently
\[
                \frac{\mu([-R,R])}{R}
                   \longrightarrow\frac{2L}{\pi}.
\]
By the even measure formula above the left side equals \(\mu(\{0\})/R+(2\pi^2R)^{-1}\int_0^R\sigma_D(k)\,dk\), proving (2). This is also the exponent-\(\tfrac12\) Stieltjes case of Karamata's theorem applied to the push-forward of \(\mu\) by \(u\mapsto u^2\). [Langer–Woracek, Theorem A.7 and Remark A.8](https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/karamatas-theorem-for-regularized-cauchy-transforms/ABA8623327863300AD92FA45C94E2CC5)

## A forward receiver separates a fixed strictly nested pair on high bands

Fix \(D_i\Subset D_o\) as above, with the same \(d\). Put \(g=P_{D_o}-P_{D_i}>0\). The sign is strict because for every sufficiently small \(\delta>0\), \(\pi_{d^\perp}(D_i)+B_\delta^{(2)}\subset\pi_{d^\perp}(D_o)\). For instance choose \(\delta<\operatorname{dist}(\overline D_i,\mathbb R^3\setminus D_o)\). The planar Brunn–Minkowski inequality also gives \(\sqrt{P_{D_o}}\ge\sqrt{P_{D_i}}+\sqrt\pi\,\delta\).

Fix \(\Lambda>1\). Subtract the two prefix limits in (2) at both ends of \([K,\Lambda K]\) to obtain
\[
  \frac1{(\Lambda-1)K}\int_K^{\Lambda K}(\sigma_{D_o}-\sigma_{D_i})(k)\,dk
                       \longrightarrow 2g .
\]
For each \(0<\eta<2g\), every sufficiently late band \([K,\Lambda K]\) therefore contains a \(k\) with \(\sigma_{D_o}(k)-\sigma_{D_i}(k)\ge\eta\). At such a frequency the single forward receiver has the linear gap
\[
         \operatorname{Im}(A_{D_o}-A_{D_i})(k;d,d)
                         \ \ge\ \frac{\eta}{4\pi}\,k .                \tag{3}
\]
Thus the patterns cannot coincide at this \(k\), regardless of the two shell parity multiplicities. The band threshold depends on the pair, \(d,\Lambda,\eta\). These conclusions do not give a test at every prescribed \(k\) from the projection areas alone.

One can also bound the fraction of usable frequencies even when the outer exterior traps. Put \(E_K=\{k\in[K,\Lambda K]:\sigma_{D_o}(k)-\sigma_{D_i}(k)\ge\eta\}\). Then
\[
             \liminf_{K\to\infty}\frac{|E_K|}{(\Lambda-1)K}
                \ \ge\ \frac{2g-\eta}{4P_{D_o}-\eta}\ >0 .           \tag{4}
\]
Indeed the proof of the cross-section bound by Lakshtanov and Vainberg writes the outer scattered far field as \(u_0^\infty+v^\infty\), where for every \(\varepsilon>0\) and all large \(k\), \(\|u_0^\infty\|_2^2\le4(P_{D_o}+\varepsilon)\). The mean of \(\|v^\infty\|_2^2\) on fixed-size intervals tends to zero as their centers tend to infinity. Covering \([K,\Lambda K]\) by such intervals also gives a vanishing mean on the band. By Cauchy–Schwarz the band mean of
\[
       \bigl(\sigma_{D_o}(k)-4(P_{D_o}+\varepsilon)\bigr)_+
\]
tends to zero. On the complement of \(E_K\) the difference of cross sections is at most \(\eta\). On \(E_K\) it is at most \(\sigma_{D_o}\) since the inner cross section is nonnegative. Apply the vanishing-excess bound, pass to \(\liminf\), then let \(\varepsilon\downarrow0\) to obtain (4). This use of their decomposition needs no pointwise bound on the exact trapping cross section. [Lakshtanov–Vainberg, proof of Theorem 4, (31) and (33)](https://arxiv.org/pdf/1011.5261#page=13)
