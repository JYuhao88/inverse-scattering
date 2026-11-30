# Growth rates of the real Yukawa trace iteration

Fix smooth strictly nested sound-soft obstacles \(D_i\Subset D_o\) with connected exteriors, and set \(\Gamma=\partial D_o\). Let \(H\) be the nonnegative Dirichlet Laplacian in the exterior of \(D_i\), and fix \(\lambda=k^2>0\). For a smooth density \(p\) on \(\Gamma\) put \(q=p\,\delta_\Gamma\), interpreted in the form dual of \(H\). In the [real Yukawa trace iteration](yukawa-trace-iteration.md), define
\[
 T=(H+\lambda)^{-1},\qquad v=Tq,\qquad L=I-2\lambda T,\qquad B=I-L^2,
 \qquad M_N=\sum_{j=0}^{N-1}(B^jv,v).
\]
Put \(d_n=M_{n+1}-M_n\) for \(n\ge0\). All iterations here use the same negative spectral parameter \(-\lambda\).

Write \(A(t)\) for the inner exterior Green single-layer trace on \(\Gamma\) and \(G(t)\) for the exterior Dirichlet-to-far-field map of \(D_o\), at energy \(t>0\). The far-field convention is the coefficient of \(e^{i\sqrt t r}/r\). In formulas without an argument the maps are evaluated at \(\lambda\). Then
\[
 \begin{aligned}
  \lim_{N\to\infty} M_N/\sqrt N
      &=\frac{\|G A p\|^2}{\sqrt\pi\,k},\\
  \lim_{n\to\infty} \sqrt n\,d_n
      &=\frac{\|G A p\|^2}{2\sqrt\pi\,k}.
 \end{aligned}                                                       \tag{1}
\]
If \(p\ne0\) and \(A p=0\), the sum has a finite limit \(M_\infty\), and
\[
 \begin{aligned}
  \lim_{n\to\infty} n^{3/2}d_n
       &=\frac{k^3\|G A'(\lambda)p\|^2}{\sqrt\pi}>0,\\
  \lim_{N\to\infty}\sqrt N\,(M_\infty-M_N)
       &=\frac{2k^3\|G A'(\lambda)p\|^2}{\sqrt\pi}.
 \end{aligned}                                                       \tag{2}
\]
In the last two formulas \(A'\) means energy differentiation with the density \(p\) fixed. For the physical outer Neumann trace \(p=Q_o(\lambda)\mu\) of a fixed incident plane wave or finite angular measure, (2) applies at a match. The factorization identifies the coefficient in (1) with the squared physical far-field discrepancy divided by the indicated constant.

## The weighted spectral measure

The Dirichlet form domain is \(H^1_0(\mathbb R^3\setminus\overline D_i)\). The interior trace to \(\Gamma\) is continuous there, so \(q\) is in its form dual. Let \(w=(H+\lambda)^{-1/2}q\in L^2\) and write \(\nu_w\) for the ordinary \(H\)-spectral measure of \(w\). Define \(d\nu_q(t)=(t+\lambda)\,d\nu_w(t)\). In particular \(\int (t+\lambda)^{-1}d\nu_q(t)<\infty\). By the spectral theorem, the dual resolvent pairing is
\[
 m_q(z)=\int_{[0,\infty)}\frac{d\nu_q(t)}{t-z},
           \qquad d\nu_v(t)=(t+\lambda)^{-2}\,d\nu_q(t).
\]
With the pairing linear in the wave, the outgoing boundary value \(m_q(t+i0)\) equals \(\langle A(t)p,p\rangle_\Gamma\). This follows by taking the outgoing limit of the free Green layer and of the separated inner-wall correction. On a compact energy interval about \(\lambda\), the correction is given by a locally analytic combined-field inverse near positive real energies. Hence the boundary value is locally continuous jointly in energy and the height of approach, permitting local Stieltjes inversion. In particular no singular measure remains on this interval. The outgoing flux of the inner Green layer gives
\[
                 \rho_q(t)=\frac{d\nu_q}{dt}(t)
                     =\frac{\sqrt t}{\pi}\|G(t)A(t)p\|_{S^2}^2 .
\]
Here the \(1/\pi\) is Stieltjes inversion, while the \(\sqrt t\) is the Green flux of the field with amplitude coefficient \(e^{i\sqrt t r}/r\). [Stone's formula](https://www.math.lsu.edu/~shipman/courses/12B-4997/Zworski2011.pdf#page=104) · [Interface flux and analytic combined-field representation](relative-factorization.md)

Use the Cayley coordinate \(x=(t-\lambda)/(t+\lambda)\in[-1,1)\), with inverse \(t=\lambda(1+x)/(1-x)\). In this coordinate the push-forward \(\nu\) of \(\nu_v\) has total mass \(\|v\|^2\) and an analytic density near zero,
\[
       a(x)=\frac{\rho_q(t(x))}{2\lambda},
       \qquad d_n=\int_{[-1,1]}(1-x^2)^n\,d\nu(x).
\]
Indeed \(dt/dx=2\lambda/(1-x)^2\), which cancels the two resolvent weights up to \(1/(2\lambda)\). All estimates below use only the density near zero and the total mass away from zero. They do not require a global spectral regularity assumption.

The leading value is \(a_0=a(0)=\|GA p\|^2/(2\pi k)\). When \(A(\lambda)p=0\), the derivative of \(t\mapsto G(t)A(t)p\) is \(G(\lambda)A'(\lambda)p\), because the differentiated \(G\)-term multiplies zero. Since \(t'(0)=2\lambda\),
\[
       a(0)=a'(0)=0,\qquad
       a_2=\tfrac12a''(0)=\frac{2k^3}{\pi}\|G A'(\lambda)p\|^2.
\]
The shell mass crossing identity gives \(\langle A'(\lambda)p,p\rangle_\Gamma=\|w_p\|_{L^2(D_o\setminus\overline D_i)}^2>0\). Here \(w_p\) is the shell eigenfunction with outer normal trace \(p\). Thus \(A'(\lambda)p\ne0\), and injectivity of \(G\) gives \(a_2>0\). [Positive shell mass crossing form](relative-factorization.md#the-full-crossing-form-at-a-multiply-resonant-value)

## Beta moments and finite iteration errors

For integers \(j,n\ge0\) put
\[
 b_{j,n}=\int_{-1}^1 x^{2j}(1-x^2)^n\,dx
       =\mathrm B(j+\tfrac12,n+1)
       =\frac{\Gamma(j+\tfrac12)\Gamma(n+1)}{\Gamma(n+j+\tfrac32)}
       =\Gamma(j+\tfrac12)n^{-j-1/2}\bigl(1+O(n^{-1})\bigr).
\]
The beta integral uses \(u=x^2\); the asymptotic uses the gamma-ratio form of Stirling's formula. Two exact summations are
\[
  \sum_{n=0}^{N-1} b_{0,n}=2(N+\tfrac12)b_{0,N}-2,\qquad
  \sum_{n=N}^\infty b_{j,n}=b_{j-1,N}\quad(j\ge1).
\]
For the first, \((n+\tfrac32)b_{0,n+1}=(n+1)b_{0,n}\) and \(b_{0,0}=2\), so the weighted difference telescopes. For the second, sum the nonnegative geometric series under the integral to divide out \(x^2\) almost everywhere. [Beta identity](https://dlmf.nist.gov/5.12.E1) · [Gamma ratios](https://dlmf.nist.gov/5.11.E12)

Choose \(0<r<1\) so that \(a\) is \(C^2\) on a neighborhood of \([-r,r]\), and put \(\beta=1-r^2\), \(C_2=\sup_{[-r,r]}|a''|/2\), and \(V=\|v\|^2\). In all cases,
\[
 \begin{aligned}
   |d_n-a_0b_{0,n}|&\le C_2 b_{1,n}+(V+2a_0)\beta^n,\\
   |M_N-a_0[2(N+\tfrac12)b_{0,N}-2]|
     &\le 2C_2+(V+2a_0)/r^2 .
 \end{aligned}                                                       \tag{3}
\]
On the symmetric interval the Taylor term \(a'(0)x\) integrates to zero and the error is at most \(C_2x^2\). Outside the interval the kernel is at most \(\beta^n\), for both the actual mass and the extended constant-density model. This proves the first error bound. Summing it gives the second, since \(\sum_{n=0}^\infty b_{1,n}=2\). It also gives (1), including the vanishing leading constant at a match.

At a match, use \(C_4=\sup_{[-r,r]}|a^{(4)}|/24\) on a neighborhood with \(C^4\) density, and let \(D_2=V+2a_2/3\). Then
\[
 \begin{aligned}
    |d_n-a_2 b_{1,n}|&\le C_4 b_{2,n}+D_2\beta^n,\\
    |(M_\infty-M_N)-a_2 b_{0,N}|
          &\le C_4 b_{1,N}+D_2\beta^N/r^2 .
 \end{aligned}                                                       \tag{4}
\]
The odd cubic term integrates to zero, and the quadratic model mass on \([-1,1]\) is \(2a_2/3\). The first bound is summable, which establishes \(M_\infty<\infty\) and gives the second bound. Since \(\Gamma(\tfrac12)=\sqrt\pi\) and \(\Gamma(\tfrac32)=\sqrt\pi/2\), (4) proves (2). Formulas (3) and (4) give finite-step enclosures when the indicated local density derivative bounds are supplied.

## Frozen density and the physical frequency derivative

The spectral transform varies \(t\) with \(p\) frozen. Differentiating the physical experiment instead holds the angular incidence \(\mu\) fixed, so its wall density is \(p(t)=Q_o(t)\mu\). In energy coordinates the physical far-field discrepancy is \(G(t)A(t)p(t)\), with energy derivative at a match
\[
       G(\lambda)\bigl(A'(\lambda)p+A(\lambda)p'(\lambda)\bigr).
\]
The second contribution can change the far-field norm, so that derivative norm is not the coefficient recovered in (2). Complete cancellation is impossible: if the derivative vanishes, injectivity of \(G(\lambda)\) makes the bracket zero, but its pairing with \(p\) is the positive shell mass. The \(A(\lambda)p'(\lambda)\) contribution pairs to zero because \(A(\lambda)^*p=0\) at a match in boundary duality. A derivative with respect to wavenumber, instead of energy, multiplies this physical derivative by \(2k\). [Relative far-field factorization and compression identity](relative-factorization.md#the-full-crossing-form-at-a-multiply-resonant-value)
