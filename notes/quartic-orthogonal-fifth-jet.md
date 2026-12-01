# The fifth-order conformal defect at the orthogonal quartic rim

Put \(F_+(\rho,z)=(\rho^2+z^2-1)^2-2z\), and take the outer equatorial contact \((\rho,z)=(R,0)\) at \(\epsilon=s^2\), with \(s=R^2-1>0\). Orthogonality of the reflected pair is \(2sR=1\). Consequently \(R\) is the unique root greater than one of \(2R^3-2R-1=0\), and \(\nabla F_+(R,0)=(2,-2)\).

Consider a holomorphic chart germ \(w=\psi(\zeta)\) with real Taylor coefficients, \(\psi(0)=0\), and \(\psi'(0)=1\). Put \(x+iz=\psi(t(1+i))\) for real \(t\), so the ray is tilted at angle \(\pi/4\) with the parameter \(t\) unnormalized. With \(\psi(\zeta)=\zeta+\sum_{j\ge2}a_j\zeta^j\), the coefficients through degree four are
\[
 x=t-2a_3t^3-4a_4t^4+O(t^5),\qquad
 z=t+2a_2t^2+2a_3t^3+O(t^5).
\]
A term \(a_5\zeta^5\) contributes the same increment \(-4a_5t^5\) to \(x\) and \(z\). Its contribution to the order-five coefficient in \(F_+\) is zero because that vector is tangent to the wall.

Using \(2sR=1\), matching \(F_+(R+x,z)-s^2\) through order four fixes
\[
 a_2=s+R^2,\qquad
 a_3=s a_2+R,\qquad
 a_4=s a_2^2-2R^2 a_3+2R a_2+\tfrac12 .
\]
Indeed the coefficients of \(H=(R+x)^2+z^2-1\) through order five, with \(a_5=0\), are \(s,2R,2,-4Ra_3+4a_2,-8Ra_4+4a_2^2,-8a_4+8a_2a_3\). Squaring \(H\) and subtracting \(2z\) gives the three equations above and the fifth coefficient
\[
 16\big[-(s+2R^2)a_4+s a_2a_3+R a_2^2-R a_3+a_2\big].
\]
Reduction using \(R^3=R+1/2\) and \(R^4=R^2+R/2\) gives
\[
 a_2=2R^2-1,\qquad a_3=-R^2+2R+1,\qquad
 a_4=R^2-R+\tfrac12,\qquad
 [t^5](F_+(R+x,z)-s^2)=-8R^2+32R+16>0 .
\]
The sign follows already from \(1<R<2\), by strict increase of \(2R^3-2R-1\) for \(R\ge1\) and its endpoint signs. If the ray is parameterized by \(t(1+i)/\sqrt2\), the coefficient is divided by \(2^{5/2}\). If the wall is instead written as a horizontal graph \(x=g(z)\) through the contact, its signed graph residual \(x-g(z)\) has half the stated coefficient, since \(\partial_\rho F_+(R,0)=2\).

In the chart's polar coordinates \(\zeta=\ell e^{i\theta}\), the wall angle is \(\pi/4+\beta\ell^4+O(\ell^5)\), where \(\beta=(-8R^2+32R+16)/16>0\). Indeed the first angular derivative of the residual at \(\theta=\pi/4\) is \(-2\sqrt2\,\ell+O(\ell^2)\), and the residual on that reference ray is the above fifth coefficient times \((\ell/\sqrt2)^5+O(\ell^6)\). The implicit function theorem applies after division by \(\ell\).

The exact checker expands the composed real boundary polynomial independently in the rational quotient ring and isolates the root by rational bisection. [Reproducible calculation](../experiments/certify_quartic_orthogonal_fifth_jet.py) · [Checked exact run](../experiments/devcloud/20261201T190454Z-2f1a009e/run.log) · [Lean coefficient and sign lemmas](../InverseScattering/MirrorMeridianResonance.lean)
