# A mixed flux determinant for the two physical standing modes

Assume the smooth strictly nested obstacles are coaxial, share an equatorial mirror, and have connected exteriors. Fix \(k>0\). A match for one axial plane wave gives matching standing fields \(E,O\) for \(\cos(kz),\sin(kz)\) by reflection and linearity. Denote their scattered amplitudes by \(A_E(\mu),A_O(\mu)\), with \(\mu=\omega_z\). The individual [alternating shell moments](transverse-mode-flux.md) detect their equatorial vanishing orders. A mixed moment also tests the relative complex angular profile of the two fields.

For \(L=\partial_x+i\partial_y\), integer \(m\ge1\), and nonnegative integers \(a,b\), form \(U=L^m\partial_z^a E,\ V=L^m\partial_z^b O\). Their incident parts vanish. The Hermitian matrix on these two fields with entries
\[
 H_{m,ij}=\frac1{2ik}\int_{\Gamma_o}
   \big(\overline{U_i}\,\partial_\nu U_j-\overline{\partial_\nu U_i}\,U_j\big)\,dS,
 \qquad (U_1,U_2)=(U,V)
\]
must equal the one obtained on the inner wall, using outward obstacle normals on both walls. This follows by Green's identity in the shell. Under matching the fields are outgoing in the outer exterior, so evaluating the same current on large spheres gives
\[
 \frac{H_m}{2\pi k^{2m}}=
 \left(\int_{-1}^1(1-\mu^2)^m\overline{F_i(\mu)}F_j(\mu)\,d\mu\right)_{ij},
 \quad F_1=(ik\mu)^a A_E(\mu),\quad F_2=(ik\mu)^b A_O(\mu).
\]
The far-field multipliers follow by differentiating the compact-wall kernel. Thus every order uses the same two physical modes in the fixed shell eigenspaces. One can compute the left side from proposed shell modes and their Cauchy jets, and the right side from the one measured traveling pattern and its reflection. Both diagonal entries are strictly positive because both standing incidences scatter. If \(a+b\) is even, the opposite parities make the off-diagonal entry zero. Write \(\delta_m=\det H_m/(H_{m,11}H_{m,22})\).

## Equatorial limits and their strict coefficient

For \(p=\operatorname{ord}_0 A_E,\ q=\operatorname{ord}_0 A_O\), put \(r=p+a,\ s=q+b\). These orders are finite by analyticity and nonzero scattering. Suppose \(a+b\) is odd, so the two shifted functions have the same parity. If \(r\ne s\), then
\[
  1-\delta_m\ \longrightarrow\
   \frac{\Gamma((r+s+1)/2)^2}{\Gamma(r+1/2)\Gamma(s+1/2)} < 1 .
\]
Indeed each leading integral is a beta integral; the strict inequality is strict Cauchy–Schwarz for the two different powers against the Gaussian weight. One can align the orders by choosing \(a=(q-p)_+\), \(b=(p-q)_+\). Then \(r=s=n\) and \(\delta_m\to0\). If \(F_2/F_1=(g/f)(1+c\mu^{2l}+O(\mu^{2l+2}))\) at the equator, where \(f,g\) are the leading coefficients and \(l\ge1\) is the first deviation from proportionality, then
\[
 m^{2l}\delta_m\ \longrightarrow\
   |c|^2\big[(\alpha)_{2l}-(\alpha)_l^2\big]>0,\qquad
 \alpha=n+\tfrac12 ,
\]
where \((\alpha)_j=\Gamma(\alpha+j)/\Gamma(\alpha)\). In particular the leading constant for \(l=1\) is \(\alpha |c|^2\). If there is no deviation, analyticity gives global proportionality and \(\delta_m=0\) at every order.

To see the coefficient, replace \(F_2\) by \((f/g)F_2\) and subtract \(F_1\) from that column in the Gram determinant. The residual has leading term \(fc\mu^{n+2l}\). Put \(J_j=B(n+j+1/2,m+1)\), the integral of \(\mu^{2n+2j}(1-\mu^2)^m\). The residual squared norm has leading term \(|fc|^2J_{2l}\) and its pairing with the original column has leading term \(|f|^2cJ_l\). Both original squared norms after rescaling are asymptotic to \(|f|^2J_0\). Higher Taylor terms introduce one extra power of \(1/m\); away from the equator the integrals are exponentially small. The beta asymptotic gives the formula. The positive difference in brackets is the variance of \(t^l\) under a gamma distribution of shape \(\alpha\) and scale one. This proof allows zeros of either amplitude elsewhere on the sphere.

## An obstruction with just one axial derivative

For \((a,b)=(1,0)\) and \((0,1)\), \(\det H_m>0\) for *every* \(m\ge1\) for the physical columns. The [first axial derivative independence](mixed-parity-jet-rank.md#the-first-axial-derivative-cannot-interchange-the-scattered-parities) gives both statements. For example, if \(A_O=c\,ik\mu A_E\), Rellich gives \(O=c\partial_z E+(1+ck)\sin(kz)\). On a cap with \(\nu_z\ne0\), the zero Dirichlet traces force \(\nu_z\partial_\nu E\) into one fixed real line in \(\mathbb C\). A nonzero real combination of the two quadratures then has zero Cauchy data there, contradicting independence. The reverse relation follows using \(\partial_z\sin(kz)=k\cos(kz)\). [Lean cap argument](../InverseScattering/AxialDerivativeNonproportional.lean) · [Independence of physical Neumann traces](../InverseScattering/CauchyWallTrace.lean)

Consequently, if \(|p-q|=1\), the aligned positive determinant always has a finite first deviation and the displayed strictly positive leading coefficient. For higher differences the nonproportionality argument above only addresses a single axial derivative. A violation of the mixed current test rejects the proposed common modes. It remains to show that every hypothetical nested pair violates such a condition.
