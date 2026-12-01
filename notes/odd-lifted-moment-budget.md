# An axial second-moment budget for the physical odd doublet

Let \(D_i\Subset D_o\) be bounded smooth mirror-symmetric sound-soft solids with connected exteriors and connected shell \(\Omega=D_o\setminus\overline{D_i}\). Use one axial plane wave \(e^{ikz}\), \(k>0\), with mirror plane \(z=0\). Axial symmetry is unnecessary for the bounds below. If the far fields match, then
\[
            \boxed{\displaystyle
               \int_{\Omega} z^2\,dx >
               \frac{8\pi}{15}\left(\frac{j_{3/2,1}}{k}\right)^5 .}    \tag{1}
\]
Here \(j_{3/2,1}\) is the smallest positive zero of \(J_{3/2}\). Its approximate value is \(4.493409\). An additional bound using actual wall pressures appears below. [NIST spherical Bessel relation](https://dlmf.nist.gov/10.47.E3) · [NIST explicit spherical Bessel formulas](https://dlmf.nist.gov/10.49.i)

## Lifting the two physical standing quadratures

Reflect the incident wave and take its odd standing channel, with real incident component \(\sin(kz)\). Rellich and the sound-soft conditions make this total field \(O\) zero on both shell walls. Its two real quadratures are independent even on any open subset of the shell, by the exterior standing-wave uniqueness argument. The change of variables from the [lifted odd pressure identity](lifted-odd-trace-pressure.md#from-the-odd-field-to-five-dimensions) gives two smooth Dirichlet eigenfunctions from \(W=O(x_T,|Y|)/|Y|\) in
\[
 \widehat\Omega=\{(x_T,Y)\in\mathbb R^2\times\mathbb R^3:
                        (x_T,|Y|)\in\Omega\}.
\]
The eigenvalue is \(k^2\). This lift is smooth at \(Y=0\) by odd division and the spherical radial Laplacian. The same odd division on a smooth equatorial wall chart gives zero lifted trace. Independence is preserved since division is invertible on the open upper shell away from \(z=0\). Connectedness follows by taking the continuous image of \(\Omega\times S^2\) under \((x_T,z,\omega)\mapsto(x_T,z\omega)\), using mirror symmetry.

Five-dimensional Dirichlet min–max therefore gives \(\lambda_2(\widehat\Omega)\le k^2\). By the Krahn–Szegő inequality, \(\lambda_2\) is at least the first eigenvalue of a five-ball of volume \(|\widehat\Omega|/2\), with strict inequality for this connected smooth domain. The five-ball eigenvalue is \(j_{3/2,1}^2/r^2\) for radius \(r\), and its unit volume is \(8\pi^2/15\). Finally \(|\widehat\Omega|=4\pi\int_{\Omega\cap\{z>0\}}z^2\,dx=2\pi\int_{\Omega}z^2\,dx\). These give (1). [Brasco–Pratelli, Krahn–Szegő inequality and equality case](https://cvgmt.sns.it/media/doc/paper/1034/brascopratelli_SI_revised.pdf#page=7)

The test can exclude geometries which pass the ordinary three-dimensional volume budget. For example, at \(k=1\), take coaxial ring tori with major radius \(13/4\), inner minor radius \(1/2\), and outer minor radius \(16/5\). For minor radii \(r_i,r_o\) and major radius \(R\), direct integration of the meridional disk difference gives volume \(2\pi^2 R(r_o^2-r_i^2)\) and axial second moment \((\pi^2 R/2)(r_o^4-r_i^4)\). These radii give volume \(12987\pi^2/200>16\pi^4/3=4|B_\pi|\) and axial second moment less than \((8\pi/15)4^5\). The moment comparison follows already from \(\pi<22/7<625/195\). The spherical degree-one numerator \(\sin x-x\cos x\) increases on \((0,\pi)\), decreases on \((\pi,4)\), and is positive at \(4\) since \(0<4-\pi<\pi/3\). Thus \(j_{3/2,1}>4\), and (1) excludes a match here. This compares the two volume tests, independently of other criteria available for these tori. [Three-dimensional volume test](capacity-obstruction.md#combining-the-capacity-and-spectral-inequalities)

## A stronger test from the physical two-wall pressure matrices

Let \(g_o,g_i\) be the outward obstacle normal traces of the two actual odd standing total fields of the respective solids. Each is complex, and put \(v_j=(\operatorname{Re} g_j,\operatorname{Im} g_j)^\mathsf T\) for \(j=i,o\). Form the two real symmetric matrices
\[
 \begin{aligned}
 H_z&=\int_{\Gamma_o}z\nu_{o,z}\,v_ov_o^\mathsf T\,dS
                -\int_{\Gamma_i}z\nu_{i,z}\,v_iv_i^\mathsf T\,dS,\\
 H&=\int_{\Gamma_o}x\cdot\nu_o\,v_ov_o^\mathsf T\,dS
                -\int_{\Gamma_i}x\cdot\nu_i\,v_iv_i^\mathsf T\,dS .
 \end{aligned}
\]
For a real coefficient vector \(c\ne0\), write \(w_c=\operatorname{Re}(W)c_1+\operatorname{Im}(W)c_2\) on a putative matching shell. Its two directional energies satisfy
\[
 E_Y(w_c)=\pi\,c^\mathsf T H_zc,\qquad
 E_T(w_c)+E_Y(w_c)=\pi\,c^\mathsf T Hc .
 \tag{2}
\]
In fact for a real Dirichlet eigenfunction \(w\) and a linear multiplier \(X(x)=Ax\) with \(A\) symmetric, the boundary integral of \((X\cdot\nu)|\partial_\nu w|^2\) equals \(2\int \nabla w\cdot A\nabla w\). In the divergence calculation the terms with the constant \(\operatorname{div}X\) cancel by the eigenfunction energy equality. Apply this in five dimensions with the projection onto the \(Y\) factor and with the identity. In the wall measure the factor \(z^2\) cancels the square of the \(1/z\) in the normal derivative of the lifted eigenfunction. Integrating lifted directions gives \(4\pi\) times the upper physical wall integral, or \(2\pi\) times the full wall integral by reflection. The inner minus sign is the shell orientation. Dividing by two gives (2). [Lifted wall normals and area normalization](lifted-odd-trace-pressure.md)

Each directional energy is strictly positive for a nonzero \(w_c\). Otherwise the zero extension in \(H^1(\mathbb R^5)\) has zero derivative in a nonzero coordinate direction, so it is constant on almost every line parallel to that direction and must vanish by square integrability. In particular \(H_z\) and \(H-H_z\) are positive definite at a match. Write \([\beta_-,\beta_+]\subset(0,1)\) for the range of \(c^\mathsf T H_zc/(c^\mathsf T Hc)\). Define \(\beta_*\) as the closest point of that closed interval to \(3/5\), and set
\[
 \theta=\left[\frac52(1-\beta_*)\right]^{2/5}
                   \left[\frac53\beta_*\right]^{3/5}.
\]
Then the necessary bound improves to
\[
       \boxed{\displaystyle
       \int_\Omega z^2\,dx >
       \frac{8\pi}{15}\left(\frac{j_{3/2,1}}{k}\right)^5
                                \theta^{-5/2}.}                      \tag{3}
\]

For the proof, transform the lifted domain by \((x_T,Y)\mapsto (a x_T,bY)\) with \(a,b>0\) and \(a^2b^3=1\). Its volume is unchanged. The transformed two-dimensional real trial space has largest Rayleigh quotient
\[
 k^2\max_{\beta\in[\beta_-,\beta_+]}
          \bigl[a^{-2}(1-\beta)+b^{-2}\beta\bigr].
\]
For any \(\beta\in(0,1)\), minimizing this linear expression at fixed \(\beta\) over \(a^2b^3=1\) gives its stationary and global minimum \(\bigl[\tfrac52(1-\beta)\bigr]^{2/5}\bigl[\tfrac53\beta\bigr]^{3/5}\). Indeed set \(s=a^{-2}\), so \(b^{-2}=s^{-2/3}\), and differentiate \((1-\beta)s+\beta s^{-2/3}\). If \(\beta_* >3/5\), its minimizing \(s>1\), so the expression then decreases in \(\beta\) and has its maximum at \(\beta_- =\beta_*\). If \(\beta_*<3/5\), reverse the inequalities and the maximum is at \(\beta_+=\beta_*\). If the interval contains \(3/5\), set \(a=b=1\). In all cases \(\lambda_2\) of the connected stretched domain is at most \(k^2\theta\). Krahn–Szegő now gives (3) as before. The gain is strict whenever the entire measured energy-ratio interval lies to one side of \(3/5\).

The unweighted spectral bound (1) also follows from any two independent odd shell eigenfunctions, without using matching. Once that multiplicity has already been verified, (1) provides a geometric consistency check; the anisotropic refinement uses the actual pressures. The refined test uses both actual wall traces for the prescribed incidence and the shell moment of the candidate pair. The pressure matrices require the wall traces in addition to optical or low-order far-field moments. General uniqueness for arbitrary thick shells remains open.
