# A local thin-shell test of the physical outer Neumann trace

Let \(D\Subset O\) be smooth bounded sound-soft obstacles with connected exteriors, and put \(G=O\setminus\overline D\). Fix a wavenumber \(k>0\) and one plane wave. Use \(g=\partial_{\nu_o}u_O\) for the physical outer total-field trace, where \(\nu_o\) points out of \(O\). This test uses the actual \(g\) even at a frequency where the dimensions and multiplicities of the shell spectrum permit matching.

Let \(I=(a,b)\) be an interval of the coordinate \(z\). Suppose the horizontal Dirichlet form in almost every section \(G_z=\{x_T:(x_T,z)\in G\}\) has the lower bound \(B>k^2\). Explicitly,
\[
            \int_{G_z}|\nabla_T f|^2\,dx_T
                  \ge B\int_{G_z}|f|^2\,dx_T,\qquad f\in H^1_0(G_z).
\tag{1}
\]
Let \(0<\epsilon<L<(b-a)/2\), set \(T=b-a-2L\), and set \(\gamma=\sqrt{B-k^2}\). Take a smooth boundary test \(\psi\) supported on an outer patch in \(a+L<z<b-L\). Suppose it has a smooth lift \(\Psi\) in \(\overline G\), vanishing on the inner wall and supported in this same middle strip, with \(\Psi|_{\partial O}=\psi\).

At a match, let \(M\) be any upper bound on \(\|u_D\|_{L^2(G)}\), where \(u_D\) is the physical inner total field. Then necessarily
\[
 \left|\int_{\partial O}g\,\overline\psi\,dS\right|
 \ \le\
 2M\sqrt{T/\epsilon}\,e^{-\gamma(L-\epsilon)}
       \|(\Delta+k^2)\Psi\|_{L^2(G)} .
\tag{2}
\]
In particular, if \(D\) is star-shaped about \(c\in D\), an upper bound using only the measured outer trace is
\[
 M=\frac{1}{\sqrt2\,k}
        \left(\int_{\partial O}(x-c)\cdot\nu_o\,|g|^2\,dS\right)^{1/2}.
\tag{3}
\]
Under matching the expression under the square root is strictly positive. If it is nonpositive, matching is already impossible. Thus a strict reverse inequality in (2) is a direct trace exclusion with arbitrary shell multiplicities. Without star-shapedness one may use the actual inner volume norm or any independently established upper bound. If both physical Neumann traces are available, the full Rellich identity below gives that norm at a match even for a nonconvex inner obstacle. [Classical shell reduction and Cauchy matching](shell-matching.md)

## Exponential decay through the strip

Let \(v\) be any complex Dirichlet eigenfunction on \(G\) at \(k^2\) and extend it by zero to \(\mathbb R^3\). Set \(m(z)=\int_{\mathbb R^2}|v(x_T,z)|^2\,dx_T\). The zero extension belongs to \(H^1(\mathbb R^3)\). By approximation with compact smooth shell functions and Fubini, its horizontal slices belong to \(H^1_0(G_z)\) almost everywhere. The squared slice norm is absolutely continuous, with \(m'=2\operatorname{Re}\int v_z\overline v\,dx_T\). In the shell equation take a real compactly supported height test \(\zeta(z)\) times \(v\), and then take real parts. This gives in distributions on \(I\)
\[
 m''(z)=2\int_{\mathbb R^2}
                   (|v_z|^2+|\nabla_T v|^2-k^2|v|^2)\,dx_T .
\tag{4}
\]
In particular \(m\in W^{2,1}_{\rm loc}(I)\), and (1) gives
\[
 m''\ge2\|v_z(z)\|_2^2+2\gamma^2 m,\qquad
                   (m')^2\le4m\|v_z(z)\|_2^2 .
\]
For \(\eta>0\) differentiate \(F_\eta=\sqrt{m+\eta}-\sqrt{\eta}\). These two inequalities imply \(F_\eta''\ge\gamma^2m/\sqrt{m+\eta}\ge\gamma^2 F_\eta\) almost everywhere. The first inequality uses cancellation of the term \((m')^2/[4(m+\eta)^{3/2}]\) against \(\|v_z\|_2^2/\sqrt{m+\eta}\). Letting \(\eta\downarrow0\) proves \(F''\ge\gamma^2 F\) in distributions for \(F=\sqrt m\). This continuous function also belongs to \(H^1(I)\), since it is the Hilbert norm of the \(H^1\) slice map in \(z\). [Related cross-section decay for finite branches](https://pmc.polytechnique.fr/pagesperso/dg/publi/2012_08.pdf#page=2)

There exist \(a'\in(a,a+\epsilon)\), \(b'\in(b-\epsilon,b)\) at which \(F(a'),F(b')\le\|v\|_2/\sqrt\epsilon\). This follows by averaging \(m\) in each buffer. On \([a',b']\), compare \(F\) with
\[
 W(z)=\frac{\|v\|_2}{\sqrt\epsilon}
              \big(e^{-\gamma(z-a')}+e^{-\gamma(b'-z)}\big).
\]
Here \(W''=\gamma^2 W\) and \(W\ge F\) at the endpoints. The weak maximum principle follows by testing \((F-W)''-\gamma^2(F-W)\ge0\) with \((F-W)_+\), which has zero endpoint values. Thus in the middle strip \(F(z)\le 2\|v\|_2 e^{-\gamma(L-\epsilon)}/\sqrt\epsilon\). Integrating its square over the middle strip gives the decay factor in (2). This argument allows a thin portion of the shell between two wide portions and makes no assumption on where the global mode concentrates.

Now suppose the far fields match. The shell restriction \(v=u_D|_G\) is a nonzero Dirichlet eigenfunction and \(\partial_{\nu_o}v=g\) on \(\partial O\). Green's second identity gives
\[
       \int_{\partial O}g\,\overline\psi\,dS
             =-\int_G v\,\overline{(\Delta+k^2)\Psi}\,dx .
\]
There is no inner term because the lift vanishes on the inner wall. The localized volume bound proves (2). For (3), the Dirichlet Rellich identity with \(X=x-c\) gives
\[
 2k^2\|v\|_2^2
   =\int_{\partial O} X\cdot\nu_o\, |g|^2\,dS
       -\int_{\partial D} X\cdot\nu_D\,|\partial_{\nu_D}v|^2\,dS .
\tag{5}
\]
Indeed the divergence of \(2\operatorname{Re}((X\cdot\nabla\overline v)\nabla v)-X(|\nabla v|^2-k^2|v|^2)\) integrates to \(2k^2\|v\|_2^2\) by the eigenfunction energy identity. Its boundary value uses that the tangential derivative of \(v\) is zero and that the shell outward normal on \(\partial D\) is \(-\nu_D\). Star-shapedness gives \(X\cdot\nu_D\ge0\), and the full integral on the outer wall can be retained with its sign even if the outer body is not star-shaped about \(c\).

## A computable thin ring and a local approach theorem

Suppose in \(I\) all radial intervals of \(G_z\) have length at most \(h\), with cylindrical radius \(\rho\ge r_0>0\). This applies to an axisymmetric shell, and the same radial bound can be used if the intervals depend on azimuth. With \(f\) a Dirichlet trial and \(w=\sqrt\rho\,f\) on an interval, integration by parts gives
\[
 \int \rho|\partial_\rho f|^2\,d\rho
  =\int\left(|\partial_\rho w|^2-\frac{|w|^2}{4\rho^2}\right)\,d\rho
  \ \ge\ \left(\frac{\pi^2}{h^2}-\frac1{4r_0^2}\right)\int |w|^2\,d\rho .
\]
In this estimate all interval endpoints have zero values by compact trial approximation. Summation and integration in azimuth prove (1) with \(B=\pi^2/h^2-1/(4r_0^2)\), since the remaining angular energy is nonnegative.

As an application, fix a smooth axisymmetric outer obstacle \(O\) with a wall strip of positive radius written \(\rho=R_o(z)\) over a fixed \(I\), and fix \(K<\infty\). Let smooth strictly enclosed star-shaped inner obstacles \(D_h\) have the radial interval bound above for the entire shell in \(I\). Suppose on a fixed patch compactly inside the middle strip there is a full inward radial collar of width \(c_0 h\) in \(G\), with \(c_0>0\) independent of \(h\). In particular, an annular graph gap between \(c_0h\) and \(h\) over this patch supplies such a collar. The rest of the shell may have a macroscopic width. Then for all sufficiently small \(h>0\), no \(D_h\) matches \(O\) at \(0<k\le K\) and any plane-wave direction.

To verify this, at any match \(k\) is bounded away from zero by the first Dirichlet eigenvalue of a fixed ball containing \(O\), since a nonzero shell eigenfunction extends to that ball by zero. It suffices to work on the resulting compact positive frequency band. Choose a nonnegative nonzero smooth cutoff \(\omega\) on the fixed patch and put \(\psi=\omega g\). The pairing on the left of (2) is \(\int\omega|g|^2\,dS\), with a common positive lower bound on the compact frequency and direction set. The trace \(g\) cannot vanish on an open wall patch by boundary Cauchy uniqueness, exterior continuation and the nonzero incident wave at infinity. Its dependence on frequency and incidence is continuous with bounded smooth norms on this compact set by the fixed smooth exterior Dirichlet problem. For a lift use \(\psi(z,\varphi)\) times a fixed smooth bump of \((R_o(z)-\rho)/(c_0h)\), equal to one at zero and supported before the inner end of the collar. This lift is smooth up to the wall and vanishes on the inner wall. Its second derivatives are \(O(h^{-2})\) pointwise, and its support volume is \(O(h)\), so \(\|(\Delta+k^2)\Psi\|_2=O(h^{-3/2})\). Formula (3) bounds \(M\) uniformly, since \(c\in D_h\subset O\). With fixed \(\epsilon,L\), the right of (2) tends uniformly to zero like a polynomial times \(e^{-c/h}\) for some \(c>0\). This proves the claimed exclusion, even if spectral mode counts in other portions of the shell permit resonance. In a family without star-shapedness the same reasoning applies with a uniform bound on the actual inner volume norm in place of (3).

[ForbiddenStripComparison](../InverseScattering/ForbiddenStripComparison.lean) checks the exponential barrier for a twice differentiable scalar mass bound with the stated differential inequality. The weak strip reduction and physical trace estimate above are paper arguments.
