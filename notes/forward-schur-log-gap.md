# A logarithmic bound on forward and Neumann near-matches for fixed walls

Use a fixed real unit incident direction \(d\), two smooth bounded strictly nested sound-soft solids \(D_i\Subset D_o\) with connected exteriors, and \(A_j(z)=A_{D_j}(z;d,d)\) in the convention \(u^s\sim e^{izr}A/r\). For \(\Im z>0\), \(H_j(z)=A_j(z)/z\) is holomorphic with positive imaginary part. Indeed the reduced scattered field \(w_j=e^{-izd\cdot x}u_j^s\), extended by \(-1\) inside the solid, satisfies \(4\pi\Im H_j=(\Im z)|z|^{-2}\int|\nabla w_j|^2\). The functions are continuous from above at nonzero real frequencies and obey \(H_j(-\bar z)=-\overline{H_j(z)}\). For \(\kappa>0\) write \(H_j(i\kappa)=ih_j\). The drifted hitting-probability comparison gives \(h_o>h_i>0\). These are values at purely imaginary wavenumber for the two *original* solids. [Physical energy identity and strict order](forward-imaginary-axis.md) · [Explicit order from clearance](imaginary-forward-finite-clearance.md)

Choose a scale \(\alpha>0\), let \(C_\alpha(h)=(h-i\alpha)/(h+i\alpha)\), and put \(F=(C_\alpha(H_o)-C_\alpha(H_i))/2\). Then \(|F|\le1\) in the upper half-plane. Direct subtraction gives, for \(k>0\),
\[
 |F(k)|\le \frac{|A_o(k)-A_i(k)|}{\alpha k},
 \qquad
 F(i\kappa)=q=\frac{\alpha(h_o-h_i)}{(h_o+\alpha)(h_i+\alpha)}>0 .
\]
The largest \(q\) occurs at \(\alpha=\sqrt{h_oh_i}\), giving \(q=(\sqrt{h_o}-\sqrt{h_i})/(\sqrt{h_o}+\sqrt{h_i})\). When only bounding geometry is known, one may instead use the explicit common upper scale and lower bound for \(q\) from the [clearance estimate](imaginary-forward-finite-clearance.md). [Lean Cayley inequalities](../InverseScattering/ForwardSchurGap.lean)

Let \(d\omega_\kappa(k)=2\kappa\,dk/[\pi(k^2+\kappa^2)]\) on \(k>0\), and \(\log^+ x=\max(\log x,0)\). With zeros counted with their multiplicities in the *open* upper half-plane,
\[
 \sum_{F(z)=0}\log\left|\frac{z+i\kappa}{z-i\kappa}\right|
 +\int_0^\infty
       \log^+\frac{\alpha k}{|A_o(k)-A_i(k)|}\,d\omega_\kappa(k)
 \ \le\ \log(1/q).                                                     \tag{1}
\]
At a real zero the integrand is \(+\infty\); isolated real zeros are allowed. To prove (1), move \(i\kappa\) to disk center with \(w=(z-i\kappa)/(z+i\kappa)\). Apply Jensen's formula to zero-free **circles** of radius \(r\uparrow1\). The boundary integrand \(-\log |F|\) is nonnegative. The interior sum increases, and Fatou gives the boundary inequality from the real-axis limits except at zero and infinity, which have zero harmonic measure. Symmetry makes the two real half-axes contribute equally. Finally \(\log^+(\alpha k/|\Delta A|)\le-\log|F(k)|\). [Jensen's formula and proof](https://www-users.cse.umn.edu/~garrett/m/mfms/notes_2019-20/05g_Jensen_formula.pdf)

On \(J=[a,b]\), \(0<a<b\), write \(w_J=\omega_\kappa(J)\). The geometric mean bound gives
\(\sup_J |\Delta A(k)|/k\ge\alpha q^{1/w_J}\). Moreover at least half of the band's harmonic measure satisfies \(|\Delta A(k)|/k\ge\alpha q^{2/w_J}\), by Markov's inequality applied to (1). These statements apply on every finite band at its actual endpoints. They also give a test at a *specified* frequency when one has a certified bound \(|(\Delta A(k)/k)'|\le M\) on \(J=[k_0-h,k_0+h]\). In that case
\[
 |\Delta A(k_0)|/k_0\ge \alpha q^{1/w_J}-Mh.
\]
A sharper test uses \(s=|\Delta A(k_0)|/k_0\): necessarily
\(\int_J\log^+[\alpha/(s+M|k-k_0|)]\,d\omega_\kappa\le\log(1/q)\). If the left side evaluated at zero exceeds the budget, continuity from below as \(s\downarrow0\) gives a positive lower bound on \(s\). Actual derivative bounds can enter from a validated direct solver. No universal smallness of \(M\) is assumed.

## A squared distance at the prescribed wave

For \(k>0\) let \(S\) be the single layer of the **inner outgoing Dirichlet Green function**, traced on the outer wall \(\Gamma\) on both variables. Let \(r_d\) be the orthogonal residual of the actual outer Neumann trace \(g_d\) after projection onto the full complex shell Neumann trace space \(T\), zero space allowed. The shell gluing identity gives \(S r_d=u_i(\cdot,d)|_\Gamma\). In the exterior of \(D_o\) the layer of \(r_d\) equals \(u_i(\cdot,d)-u_o(\cdot,d)\). Its far field in direction \(\omega\) is the integral against \(u_i(y,-\omega)/(4\pi)\). This mixed-reciprocity normalization follows by writing \(G_i^+(x,y)=\Phi(x,y)+G_i^s(x,y)\), using Green symmetry and taking \(4\pi |x|e^{-ik|x|}\) times the kernel as \(x/|x|\to\omega\) at fixed direction: the free incident limit is \(e^{-ik\omega\cdot y}\) and the scattered correction solves the corresponding outgoing inner Dirichlet problem. Thus the exact **bilinear** identity is
\[
 4\pi (A_i-A_o)(\omega,d)=\int_\Gamma r_d(y)(S r_{-\omega})(y)\,dS_y .
                                                                        \tag{2}
\]
All kernels and residuals in (2) are at the one real frequency. The inner function on \(\Gamma\) is smooth by strict separation. For the back receiver \(\omega=-d\), the two residuals are identical; for the forward receiver and a common mirror taking \(d\) to \(-d\), they have the same norm by covariance and invariance of \(T\). In the latter case, putting \(e(k)=\operatorname{dist}_{L^2(\Gamma)}(g_d,T)\), one obtains
\[
 4\pi |\Delta A(k)|\le \|S(k)\|_{L^2\to L^2}\,e(k)^2.
\]
The weak surface singularity bounds this operator (Schur's test). In particular the forward term in (1) can be replaced by the smaller \(\log^+[4\pi\alpha k/(\|S(k)\|e(k)^2)]\). Measurability follows from smooth dependence off the discrete shell spectrum; all values at those eigenvalues are covered pointwise by (2). A positive forward estimate at a specified \(k_0\) yields the square-root Neumann-distance estimate there at any multiplicity. At a real isolated match the integral in (1) alone gives no contradiction. [Signed Green layer](local-neumann-trace-distance.md) · [Relative factorization](relative-factorization.md)

The [fitted nonspherical pair](fitted-pair-parity-trace-gap.md) admits separate even and odd numerical lower bounds from the forward and back receivers of the same experiment.

## A scalar obstruction to a stronger conclusion from passivity

Given any \(k_0>0\) and integer \(N\ge1\), set
\[
 r(z)=\frac{z^2-k_0^2}{(z+i k_0)^2},\quad H_i=iL-a/z,\quad
 H_o=H_i+(iB-c/z)r(z)^N ,
\]
with \(a,B,c>0\) and \(L>B+2Nc/k_0\). The rational function \(r\) has modulus at most one in the upper half-plane, by its real-axis bound and the maximum principle (or the disk map). Also \((1-r)/z=2ik_0/(z+ik_0)^2\), hence \(|(1-r^N)/z|\le2N/k_0\). In \(H_o=iL-(a+c)/z+iB r^N+c(1-r^N)/z\) the strictly positive background dominates the last two terms' potentially negative imaginary part. Both functions are Herglotz, have the required real symmetry, positive static residues in the convention \(-a/z\), and positive imaginary high-frequency limits. Since \(r(i\kappa)=(\kappa^2+k_0^2)/(\kappa+k_0)^2>0\), their imaginary-axis values are strictly ordered for every \(\kappa>0\). Nevertheless their difference vanishes to order \(N\) at \(k_0\). This is an analytic scalar model. The incident-wave boundary conditions and full angular far fields of an actual obstacle pair impose further constraints.
