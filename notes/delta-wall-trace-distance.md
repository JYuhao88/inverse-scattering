# Recovering the Neumann trace distance with a fixed delta wall

Fix smooth strictly nested sound-soft solids \(D_i\Subset D_o\) with connected exteriors, wavenumber \(k>0\), and \(\Gamma=\partial D_o\). The far-field convention is the coefficient of \(e^{ikr}/r\). The incident field is the Herglotz wave of a finite complex angular measure \(\mu\), allowing the physical plane-wave datum \(\delta_d\). Write \(q=Q_o\mu\) for the outward total Neumann trace on the outer obstacle. The normal trace space \(Z\subset L^2(\Gamma)\) consists of the outer Neumann traces of all shell Dirichlet eigenfunctions at \(k^2\); write \(P\) for the orthogonal projection onto \(Z\) in surface-area norm.

Remove the hard outer boundary and put a repulsive delta layer of strength \(s\ge0\) on its fixed location. Keep the hard inner boundary, and let \(F_s^\delta\) denote the far-field operator for this transmission problem. The incident-specific scalar observable is
\[
 \boxed{\displaystyle
   \lim_{s\to+\infty} 4\pi s\,
     \bigl((F_s^\delta-F_o)\mu,\,S_o\mu\bigr)_{S^2}
                =\|(I-P)Q_o\mu\|_{L^2(\Gamma)}^2 .}                 \tag{1}
\]
Here \(S_o=I+ikF_o/(2\pi)\), and angular pairing against a measure means integration against the conjugate measure. The limit is real and provides a test at arbitrary finite shell multiplicity. The delta-layer fields are additional forward solves at the prescribed geometry and frequency. The formula requires these fields or the equivalent boundary-resolvent computations.

## Exact transmission identity

Let \(A\) be the trace on \(\Gamma\) of the outgoing Green single layer for the inner exterior Dirichlet problem, and \(G\) the exterior Dirichlet-to-far-field map for \(D_o\). In the notation of the [relative factorization](relative-factorization.md), the inner physical total field has trace \(Aq\), the kernel of \(A\) is \(Z\), and
\[
       Q_o=4\pi G^\dagger S_o,\qquad
       \operatorname{Im}(Ap,p)_{\Gamma}=k\|GAp\|_{S^2}^2 .
\]
The first equality extends to measures by the smooth angular kernels. The second shows that the imaginary part of \(A\) is nonnegative with kernel \(Z\), since \(G\) is injective. It follows that \(A\) and its \(L^2(\Gamma)\) adjoint have the same kernel. In fact, a vector in either kernel has zero imaginary quadratic form, so the imaginary operator annihilates it and the real operator does as well.

Specify the delta layer by
\[
     (-\Delta-k^2)u_s=-s\,h_s\,\delta_\Gamma,\qquad h_s=u_s|_{\Gamma},
\]
in the exterior of \(D_i\), with Dirichlet zero on the inner wall and with \(u_s-H_\mu\) outgoing. The field is continuous in trace across \(\Gamma\). Its interior-minus-exterior normal derivative jump is \(-s h_s\). The sign is that of the nonnegative potential in \((-\Delta+s\delta_\Gamma)u_s=k^2u_s\). Subtracting \(s\) times the inner Green layer with density \(h_s\) from the inner total field gives exactly
\[
       h_s=(I+sA)^{-1}Aq,\qquad (F_s^\delta-F_o)\mu=G h_s .        \tag{2}
\]
The second equality is the outgoing exterior Dirichlet solution for the difference between \(u_s\) and the hard outer total field. At real finite \(s\), \(I+sA\) is invertible on \(L^2(\Gamma)\). For \(s\ne0\) a kernel vector would satisfy \(Ap=-p/s\), making the imaginary quadratic form zero and hence \(Ap=0\), so \(p=0\). Surjectivity follows by compactness of \(A\) on \(L^2\), from the single-layer gain of one derivative. [Galkowski–Spence, regularity of the acoustic single layer](https://discovery.ucl.ac.uk/id/eprint/10083897/)

## The strong-coupling limit and its finite-strength error

Choose \(\alpha>0\) such that \(\operatorname{Re}A+\alpha\operatorname{Im}A\) is nonnegative. On \(H^{-1/2}(\Gamma)\) this is a boundary duality statement from the coercive Laplace principal term plus compact correction and the positive outgoing imaginary part. It restricts to the displayed \(L^2\) quadratic form. [Boundary coercivity after an imaginary tilt](relative-phase-crossing-rates.md#boundary-coercivity-after-a-positive-imaginary-tilt)

For \(T_s=(I+sA)^{-1}\), that tilted form gives
\[
 \|p\|^2\le\operatorname{Re}((I+sA)p,p)
                       +\alpha\operatorname{Im}((I+sA)p,p)
        \le\sqrt{1+\alpha^2}\,\|(I+sA)p\|\,\|p\|.
\]
Thus \(\sup_{s\ge0}\|T_s\|\le C_\alpha=\sqrt{1+\alpha^2}\). Also \(T_s=I\) on \(Z\) and \(sT_sA=I-T_s\), so \(T_s\) tends to zero on \(\operatorname{ran}A\). This range is dense in \(Z^\perp\) since \(\ker A^*=Z\). Uniform boundedness then gives \(T_s\to P\) strongly on \(L^2(\Gamma)\). In particular,
\[
             s h_s=(I-T_s)q\longrightarrow (I-P)q .
\]
The map \(G\) is bounded from \(L^2(\Gamma)\) to \(C(S^2)\) by mixed reciprocity and the smooth angular kernel. The scaled far fields therefore converge uniformly (also in any fixed angular differentiability norm). Pairing with \(S_o\mu\) and using reciprocity gives \(4\pi(G s h_s,S_o\mu)=(s h_s,q)_\Gamma\), which proves (1).

For the physical smooth traces, the estimate has an explicit finite-strength error once one linear boundary solve is bounded. Let \(r\in Z^\perp\) solve \(Ar=(I-P)q\). Such \(r\) is smooth: the outgoing single layer is elliptic of order \(-1\) with Laplace principal symbol and the correction from the separated inner wall is smoothing. It is Fredholm from \(H^{-1/2}\) to \(H^{1/2}\), and its cokernel is \(Z\) under boundary duality. The right-hand side is smooth and orthogonal to \(Z\), so the Fredholm solution is smooth by elliptic regularity and can be made orthogonal to \(Z\). Then \(T_s(I-P)q=(r-T_s r)/s\), and
\[
 \left|4\pi s\bigl((F_s^\delta-F_o)\mu,S_o\mu\bigr)
                  -\|(I-P)q\|^2\right|
          \le \frac{1+C_\alpha}{s}\,\|r\|\,\|(I-P)q\| .
\]
All boundary norms here are \(L^2(\Gamma)\). [Interface Fredholm property](relative-factorization.md#a-bounded-interface-operator-at-resonance) · [Acoustic single layer on a smooth surface](https://arxiv.org/abs/1807.09719)

The same procedure works with a prescribed smooth positive coating \(w\) and strength \(s w\). Use \(A_w=w^{1/2}Aw^{1/2}\), replace \(q\) by \(p=w^{-1/2}q\), and replace the trace \(h_s\) in the resolvent equation by \(w^{1/2}h_s\). The limiting square in (1) is then the distance of \(q\) to \(Z\) in \(L^2(\Gamma,w^{-1}dS)\). The observed scalar and its \(4\pi\) normalization are unchanged, since \((h_s,q)_\Gamma=(w^{1/2}h_s,p)_\Gamma\).

## The limit of a phase or pole argument on this path

For \(p=T_s q\), the same pairing satisfies
\[
 4\pi\bigl((F_s^\delta-F_o)\mu,S_o\mu\bigr)
      =(Ap,q)_\Gamma=(Ap,p)_\Gamma+s\|Ap\|^2 .
\]
Its fixed positive imaginary tilt is nonnegative for \(s\ge0\). The tilt vanishes precisely when \(Aq=0\), including at \(s=0\) by the coercive boundary tilt on the complement of \(Z\). On the angular Hilbert space, the entire relative difference is
\[
 B_s=(F_s^\delta-F_o)S_o^*=4\pi G A(I+sA)^{-1}G^\dagger .
\]
It has this same nonnegative tilt for every repulsive strength. The spectrum of the unitary \(I+ikB_s/(2\pi)\) therefore avoids the fixed open arc next to 1 on the negative-angle side. In fact an eigenphase \(\theta\) gives tilted scalar \((2\pi/k)[\sin\theta+\alpha(1-\cos\theta)]\), negative on that arc. This is a fixed-wall distinction from the [outward motion phase count](scattering-path-phase-count.md).

Every genuine hard-wall match already has \(Aq=0\). Equations (2) then give \(h_s=0\) and the same far field for the entire delta path. A finite real-strength pole is also excluded by the invertibility above. More generally, if the scalar boundary inverse has a complex pole at \(s=-1/a\), then \(a\ne0\) is an eigenvalue of the compact operator \(A\). The flux identity forces \(\operatorname{Im} a>0\) for its eigenvector, so \(\operatorname{Im} s>0\), and the tilted form gives \(\operatorname{Re} s\le\alpha\operatorname{Im} s\). At an actual match the angular response in that channel is identically zero after subtraction of the hard outer reference, so its meromorphic continuation has zero residues at all these operator poles.

The stationarity does not depend on taking a constant coating. For any bounded real multiplier on the same wall, the matched total field has zero trace there and still satisfies the modified transmission condition. Uniqueness follows from the imaginary flux identity for the homogeneous transmission problem: the real multiplier contributes no imaginary work, so the exterior outgoing field vanishes, followed by both zero wall traces and the shell field. Consequently the path gives an exact distance observable and a quantitative nonmatch test when its measured value is positive, while a matched physical atom would be stationary for all strengths. The calculation alone cannot exclude such an atom in a multiply resonant shell.
