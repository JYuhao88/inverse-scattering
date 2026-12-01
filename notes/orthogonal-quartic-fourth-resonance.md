# The orthogonal pinching quartics never match

Consider the reflected pair
\[
D_\pm(\epsilon)=\{ (|x|^2-1)^2\mp2x_3<\epsilon\},\quad
0<\epsilon\le 1/4 .
\]
There is a unique parameter in this interval for which the exposed outer equatorial crossing is orthogonal. **At that parameter the two full complex far fields differ for every \(k>0\) and every single incident direction.** The argument uses the first recurrence in the meridional Helmholtz equation at which the same mirror parity has a resonant harmonic on the two wall tangents. In fact the calculation gives a local test for an axially illuminated rotational reference and a comparison with suitable meridian jets, without a global reflection exchanging the walls.

The family has smooth bounded connected solids and connected exteriors. Its outer and inner equatorial intersections are at \(\rho^2=1\pm\sqrt\epsilon\). The outer rim is accessible by its outward horizontal rays and a local exterior wedge. The outward-normal angle is given by \(\cos\theta=(T-1)/(T+1)\), \(T=4\epsilon(1+\sqrt\epsilon)\). The function \(T(\epsilon)\) strictly increases from zero to \(3/2\). Orthogonality is \(T=1\). Nonaxial incidence already excludes matching by common-axis rotation covariance and the fixed-frequency azimuthal argument. [Geometry and earlier algebraic exclusions](bare-overlap-contact-ball.md#exact-separation-in-the-quartic-family-with-a-pinching-overlap) · [Nonaxial incidence, Borges–Lai Theorem 3.1](https://arxiv.org/pdf/2005.01541#page=6)

The [exact jet calculation](quartic-orthogonal-fifth-jet.md) and [checked scalar lemmas](../InverseScattering/MirrorMeridianResonance.lean) verify the algebra and the sign used below. The physical independence and meridian Taylor recurrence are proved here on paper.

## A local first-resonance identity

Use a planar complex normal coordinate \(\zeta=re^{i\varphi}\). Suppose two smooth wall branches are exchanged by \(\zeta\mapsto\bar\zeta\) and one is given for positive small \(r\) by
\[
                 \varphi=\varphi_0+\beta r^4+O(r^5),\qquad \varphi_0=\pi/4 .
\]
Suppose a nontrivial smooth real solution has finite Taylor jets on this pair of branches, with zero values on both, and solves
\[
 \Delta w+\bigl(V_0+V_1r\cos\varphi
              +r^2(A+B\cos 2\varphi)+O(r^3)\bigr)w=0 .
\]
Suppose its Taylor jets are even or odd under reflection. Here the two-dimensional operator and jet conditions may be interpreted formally through the orders used below. If \(n\) is its first nonzero degree, then
\[
 n\equiv2\pmod4\text{ in the even sector},\qquad
 n\equiv0\pmod4\text{ in the odd sector},\qquad
                     \boxed{\ \beta=\frac{B}{12(n+1)(n+3)}\ }.       \tag{1}
\]

Indeed, the first term is harmonic. Write \(H_j(\varphi)=\cos(j\varphi)\) for the even sector and \(H_j(\varphi)=\sin(j\varphi)\) for the odd sector, and normalize the leading term to \(r^nH_n\). Vanishing on the tangent line forces the stated congruences. Thus \(n\ge2\) for even and \(n\ge4\) for odd. The degree \(n+1\) term vanishes because it is harmonic, of fixed parity, with zero value at \(\varphi_0\), whereas \(H_{n+1}(\varphi_0)\ne0\). The degree \(n+2\) term is \(-V_0r^{n+2}H_n/[4(n+1)]\); its possible harmonic addition also has nonzero angular value at \(\varphi_0\) and is forced to vanish. The degree \(n+3\) term need not vanish but does not enter the forcing for degree \(n+4\).

In the equation for the degree \(n+4\) term, every forcing term is a multiple of \(r^{n+2}H_n\) except
\[
                      -\frac B2 r^{n+2}(H_{n+2}+H_{n-2}).
\]
The exception comes from the quadratic angular part of the potential. The product identity also holds for even \(n=2\), with \(H_0=1\). Solving with \(\Delta(r^a H_j)=(a^2-j^2)r^{a-2}H_j\), the only terms with potentially nonzero value at \(\varphi_0\) are
\[
 -\frac B2 r^{n+4}
      \left(\frac{H_{n+2}}{4(n+3)}
                         +\frac{H_{n-2}}{12(n+1)}\right).
\]
The free harmonic at degree \(n+4\) vanishes there in the selected parity. At \(\varphi_0\) the two angular functions in the last display are respectively \(H_n'(\varphi_0)/n\) and \(-H_n'(\varphi_0)/n\). The leading harmonic evaluated on the displaced boundary contributes \(\beta H_n'(\varphi_0)r^{n+4}\); every higher term's displacement contributes only at higher order. Since \(H_n'(\varphi_0)\ne0\), the degree \(n+4\) boundary equation is (1).

For any fixed potential coefficient \(B\), a nonzero geometric \(\beta\) allows **at most one** nonnegative order \(n\) satisfying (1), since \((n+1)(n+3)\) is strictly increasing. In particular the two mirror parities cannot both occur with finite nonzero leading terms.

## The quartic conformal defect is nonzero

At the orthogonal parameter put \(s=\sqrt\epsilon\), \(R=\sqrt{1+s}\), so \(2sR=1\), \(1<R<\sqrt{3/2}\), and \(2R^3-2R-1=0\). Write coordinates \(x=\rho-R\), \(z=x_3\) in the meridian. The upper wall's outer branch is
\[
 X(z)=\sqrt{1+\sqrt{s^2+2z}-z^2}-R
     =z+a z^2+b z^3+c z^4+d z^5+O(z^6).
\]
The other branch is its reflection at \(z=0\). Expand the inner square root using \(s^{-1}=2R\) and compare the coefficients in \((R+X(z))^2\). The identities
\[
\begin{aligned}
 2Ra&=-(2R)^3/2-2, &
 2Rb&=(2R)^5/2-2a,\\
 2Rc&=-5(2R)^7/8-a^2-2b, &
 2Rd&=7(2R)^9/8-2c-2ab
\end{aligned}
\]
give, reducing powers with \(R^3=R+1/2\) and \(R^{-1}=2R^2-2\),
\[
 (a,b,c,d)=
 (2-4R^2,\ 4+8R+4R^2,\ -10-44R-52R^2,\ 144+412R+316R^2).
\]

Make the conformal coordinate change \(x+iz=\psi(\zeta)=\zeta+A_2\zeta^2+A_3\zeta^3+A_4\zeta^4\) with real coefficients. Its derivative at zero is one and it commutes with reflection. On \(\zeta=(1+i)t\) the real and imaginary parts are \(t-2A_3t^3-4A_4t^4\) and \(t+2A_2t^2+2A_3t^3\). The defect \(\Re\psi-X(\Im\psi)\) vanishes to order five after choosing
\[
 A_2=-a/2,qquad A_3=(2a^2-b)/4,qquad
 A_4=-aA_3-aA_2^2-3bA_2/2-c/4.
\]
Its degree-five coefficient is \(-G\), where
\[
 G=-2a^4+7a^2b-3b^2/2-4ac+d=4R^2-16R-8.
\]
For the last reduction, substitute the displayed coefficients and replace each \(R^j\) with \(R^{j-2}+R^{j-3}/2\) for \(j\ge3\). On the ray \(r=\sqrt2 t\) the linear part of the defect has angular derivative \(-\sqrt2 r\) at \(\varphi_0\). Dividing the defect by \(r\) and using the implicit function theorem for the angle therefore gives the transformed wall
\[
            \varphi=\pi/4+\beta r^4+O(r^5),\qquad
            \beta=-G/8=1+2R-R^2/2>0.
\]
The last inequality follows already from \(R>1\) and \(R^2<3/2\). Only the finite Taylor coefficients enter this result.

## Two matching five-jets suffice

Take two bounded smooth sound-soft domains with connected exteriors, and let the reference be a body of revolution illuminated by an axial traveling plane wave. At an off-axis exposed transverse contact, take the reference meridian through the point. Assume the other wall also cuts this plane regularly and that the two section tangents are distinct. It suffices that the following is true in one real-coefficient conformal coordinate \(x+iz=\psi(\zeta)\), with \(\psi'(0)=1\), \(x=\rho-R\), and \(z\) measured from the contact height. The two section branches, followed into positive small \(r=|\zeta|\), have the angular expansions
\[
                  \varphi_\pm(r)=\pm(\pi/4+\beta r^4)+O(r^5),
                  \qquad \beta\ne0 .                           \tag{2}
\]
Under these hypotheses equal data are impossible. The comparison may have no rotational or reflection symmetry. The hypothesis of exposure refers to the open common exterior in three dimensions, as in the definition of an exposed crossing.

For a putative match, Rellich and continuation identify the two physical fields on the unbounded common exterior. Their one-sided spatial jets agree at the exposed contact. The reference total is axisymmetric by covariance and exterior uniqueness. Each real linear combination of its real and imaginary parts has a smooth meridian jet there. For nonzero coefficients this combination is nontrivial by the traveling incident phases at infinity. Its spatial jet has finite order by the harmonic boundary lift, and so does its meridian jet: away from the axis a rotationally invariant function with a flat meridian jet would have flat spatial jet by the local cylindrical coordinate change. The formal reference jet vanishes along both section germs. For the second germ this follows by differentiating the other physical field's zero trace on its section, using the matching spatial jets. This step needs no access to the unknown field through either solid. [Equality and finite-order jets at an exposed crossing](exposed-crossing-angle.md) · [Boundary finite order, Kenig–Zhao Theorem 1.1](https://arxiv.org/abs/2107.06324)

The axisymmetric equation is conjugated by multiplying by \(\sqrt{R+x}\) to give
\[
          \Delta_2 v+\left(k^2+\frac1{4(R+x)^2}\right)v=0 .
\]
Pulling back by \(\psi\) gives potential
\[
               |\psi'(\zeta)|^2
               \left(k^2+\frac1{4(R+\Re\psi(\zeta))^2}\right).
\]
It is real and even under \(\zeta\mapsto\bar\zeta\). Its quadratic Taylor term has the form in (1).

Let \(n\) be the leading degree of any nontrivial real linear combination of the reference quadratures after these changes. Its leading harmonic vanishes on the rays of angles \(\pm\pi/4\). If \(n\) is odd, neither the sine nor the cosine harmonic of degree \(n\) can contribute to a combination vanishing on both rays. For even \(n\) the two boundary values determine a one-dimensional real harmonic line: the cosine for \(n\equiv2\pmod4\) or the sine for \(n\equiv0\pmod4\). Project the Taylor polynomial through degree \(n+4\) to this parity by averaging with its conjugate-coordinate reflection with the appropriate sign. The projection preserves the equation through the required degree and retains the leading harmonic. It still vanishes through order \(n+4\) on the upper branch. Indeed the reflected upper branch and lower branch differ by \(O(r^6)\) in Cartesian coordinates by (2). Evaluation of a polynomial whose first degree is \(n\) changes by \(O(r^{n+5})\), using the \(O(r^{n-1})\) bound for its gradient there. Thus the projected jet satisfies all hypotheses of (1) through the orders used in its proof.

The nonzero \(\beta\) permits only one \(n\) at a fixed \(k\), and its leading harmonic line is one dimensional over \(\mathbb R\). Apply this to the two independent real traveling quadratures. If each has the permitted leading degree, a nonzero real combination cancels that leading term. This new combination still has finite order by the same harmonic lift, so it would require a second permitted degree. This contradiction proves the local test.

For the actual quartic, reflection gives (2) in the coordinates checked above, and the equatorial rim is exposed. Therefore the two quartics cannot match at axial incidence. The known common-axis argument excludes every other direction. This first-resonance test leaves arbitrary nonorthogonal rational angles open.

## First resonance without reflected section jets

There is a version for a real potential without reflection symmetry. Use a conformal coordinate in which the two branches are
\[
 \varphi_1(r)=\gamma_1 r^4+O(r^5),\qquad
 \varphi_2(r)=\pi/2+\gamma_2 r^4+O(r^5).
\]
This hypothesis requires absence of lower angular defects in the chosen coordinate. Let \(C\) be the coefficient of \(r^2\sin(2\varphi)\) in the Taylor expansion of the real potential. For any finite nonflat real solution jet that vanishes on both branches, its first degree \(n\) is positive even and
\[
                        \gamma_2-\gamma_1=\frac{C}{6(n+1)(n+3)}.       \tag{3}
\]

To check this in the absence of any parity hypothesis, the two tangent values give the first harmonic \(r^n\sin(n\varphi)\) up to a real nonzero scalar, normalized to one. They force the next harmonic, of odd degree \(n+1\), to vanish. At degree \(n+2\) the particular term is \(-V_0 r^{n+2}\sin(n\varphi)/[4(n+1)]\), and the only possible harmonic addition is a multiple of \(r^{n+2}\sin((n+2)\varphi)\). Both vanish on the tangent rays. The degree \(n+4\) equation has no contribution from the linear potential term because the degree \(n+1\) field is zero. The radial and cosine parts of the quadratic potential and the constant potential times the degree \(n+2\) terms give sine particular solutions vanishing on both rays. The sine part gives the angular forcing \(-C[\cos((n-2)\varphi)-\cos((n+2)\varphi)]/2\) after its radial power is factored out. The corresponding order-four correction has value
\[
 D_0=\frac{C n}{12(n+1)(n+3)}
\]
at angle zero, and value \(-(-1)^{n/2}D_0\) at \(\pi/2\), after division by \(r^{n+4}\). The free cosine harmonic at degree \(n+4\) has the same value on these two rays after the second value is divided by \((-1)^{n/2}\). It cancels in their difference. The displaced leading term contributes \(n(\gamma_2-\gamma_1)\) in that normalized difference. This gives (3).

For the physical rotational reference and exposed transverse meridian cuts described above, the finite-order and cancellation arguments still apply. If \(\gamma_2\ne\gamma_1\), (3) permits at most one degree, with a one-dimensional real leading harmonic line, and hence rules out matching. If \(\gamma_2=\gamma_1\), (3) forces \(C=0\) at a match. For a specified conformal chart of the physical meridian, \(C\) is affine in \(k^2\) because the transformed potential is \(|\psi'|^2(k^2+1/(4\rho^2))\). When the slope is nonzero, this contact permits at most one positive matching wavenumber even with zero fifth-order defect difference.

The [native review](../experiments/danus/single-wave-uniqueness/orthogonal-quartic-fourth-resonance-review/receipt.json) checks the local mirrored-jet test and the all-frequency conclusion for the orthogonal quartic. The final formula for two unreflected section curves is a separate written derivation.
