# At most two angular degrees at a Dirichlet frequency of a three-dimensional spherical shell

Let \(0<a<b\) be arbitrary real radii. At every \(k>0\), at most **two distinct angular degrees** can contribute Dirichlet modes of the shell \(a<|x|<b\) at \(k^2\). If \(b/a\) is algebraic, at most one angular degree contributes. These are statements about the number of angular degrees, not the full multiplicity coming from the \(2\ell+1\) spherical harmonics of a single degree. This result in particular rules out a simultaneous axisymmetric double eigenvalue in each mirror parity for every concentric spherical shell.

## Two rational maps of the real projective line

Put \(s=ka,\ t=kb\). The Dirichlet condition at order \(\ell\) is \(j_\ell(s)y_\ell(t)-y_\ell(s)j_\ell(t)=0\). Equivalently the unit-modulus quantity \(C_\ell=h_\ell^{(1)}/h_\ell^{(2)}\) has \(C_\ell(s)=C_\ell(t)\). The real-axis Hankel Wronskian excludes any zero denominator at nonzero real arguments. The terminating spherical Hankel formula gives
\[
          C_\ell(x)=e^{2ix}R_\ell(x),\qquad R_\ell\in\mathbb Q(i)(x).
\]
For \(\ell<m\), set \(u_{\ell m}=C_\ell/C_m=R_\ell/R_m\). Its modulus is one on the real axis. Use its Cayley transform \(f_{\ell m}=i(1+u_{\ell m})/(1-u_{\ell m})\) as a map \(\mathbb{RP}^1\to\mathbb{RP}^1\), including the value infinity. This is a rational function over \(\mathbb Q\): conjugating its coefficients replaces \(u\) by \(1/u\) and changes \(i\) to \(-i\). The map is nonconstant by the derivative below. [Outgoing and incoming finite sums](https://dlmf.nist.gov/10.49) · [Spherical Wronskian](https://dlmf.nist.gov/10.50.E1)

For real \(x\ne0\) write
\[
 F_\ell(x)=x^2|h_\ell^{(1)}(x)|^2
 =\sum_{p=0}^{\ell}
     \frac{(2p)!(\ell+p)!}{4^p(p!)^2(\ell-p)!}\,x^{-2p}.
\]
Positive coefficients, increasing in angular order at every shared positive index, give \(F_m(x)>F_\ell(x)\). In local argument coordinates the derivative of \(u_{\ell m}\) is the angular velocity
\[
                    2(1/F_\ell-1/F_m)>0 .
\]
Consequently the rational map \(f_{\ell m}\) has local degree one at every such argument, even at poles, using an inverse target coordinate there. At infinity the angular velocity is \((m(m+1)-\ell(\ell+1))/x^2+O(x^{-4})\); the coordinate \(1/x\) thus also gives local degree one. At zero the *angular velocity* is \(c x^{2\ell}+O(x^{2\ell+2})\), \(c>0\), also for \(\ell=0\). Each \(C_j\) tends to \(-1\) there, so \(u_{\ell m}(0)=1\). Integrating the local argument with initial value zero shows that the first nonconstant term of \(u_{\ell m}\) has degree \(2\ell+1\). The Cayley transform has a pole at this value, so use \(1/f_{\ell m}=(1-u_{\ell m})/[i(1+u_{\ell m})]\) as the finite target coordinate. Its zero has order exactly \(2\ell+1\). Here the local degree means the order of the first nonconstant term in local source and target coordinates. [Hankel modulus polynomial](https://dlmf.nist.gov/10.49.iv)

## Why two relative phases can only repeat at algebraic arguments

Take three degrees \(\ell<m<n\), and put \(f=f_{\ell m},\,g=f_{mn}\). By Lüroth's theorem the subfield \(\mathbb Q(f,g)\subset\mathbb Q(x)\) has a generator \(H\in\mathbb Q(x)\). Write \(f=P\circ H,\ g=Q\circ H\) with \(P,Q\) rational over \(\mathbb Q\). All are nonconstant rational maps on the projective line. For each, homogenize its relatively prime real numerator and denominator to their maximum degree. They have no common projective zero, including at infinity, and define a real analytic map in the usual reciprocal charts at poles and at infinity. Local degrees of a composition multiply by direct substitution of the first nonconstant Taylor terms. Thus \(H\) has local degree one at every real point except possibly zero, and its degree at zero divides both \(2\ell+1\) and \(2m+1\). That degree is odd. A nonconstant real analytic map in one real variable of odd local degree is a local homeomorphism at the point, as follows by differentiating its leading term on the punctured interval. Thus the real map \(H:\mathbb{RP}^1\to\mathbb{RP}^1\) is everywhere a local homeomorphism. It is onto since its image is open and compact, and is a covering with a finite constant number of sheets by compactness of the source circle. [Lüroth's theorem in the pinned Mathlib](https://github.com/leanprover-community/mathlib4/blob/v4.35.0/Mathlib/FieldTheory/RatFunc/Luroth.lean)

Suppose a second real point maps to \(H(0)\). At that point both \(f\) and \(g\) have degree one, so \(P\) and \(Q\) each have degree one at \(H(0)\). This forces \(f\) and \(g\) to have equal degree at zero, contradicting \(2\ell+1\ne 2m+1\). The fiber of \(H(0)\) therefore has one point. By constancy of the sheet count, \(H\) is injective on the real projective line. This is a conclusion about its real values; no complex birationality of \(H\) is required.

If \(s\ne t\) are positive reals with \(f(s)=f(t)\) and \(g(s)=g(t)\) projectively, then both \(s,t\) are algebraic. Indeed, suppose \(s\) is transcendental. The reduced rational denominators of \(f,g,H\) are nonzero rational-coefficient polynomials, hence have no transcendental roots. Their values there are finite. Since \(H\in\mathbb Q(f,g)\), write \(H=N(f,g)/D(f,g)\) with rational bivariate polynomials and \(D(f,g)\) a nonzero rational function of \(x\). After reduction its numerator and denominator are both nonzero polynomials over \(\mathbb Q\), so its value at \(s\) is defined and nonzero. At \(t\) the same two finite values give the same nonzero denominator, so \(H(t)=H(s)\), a contradiction. Interchange \(s,t\) for the other assertion.

Three Dirichlet degrees would give exactly such a simultaneous repetition, and hence algebraic \(s,t\). But already the degree-\(\ell\) Dirichlet equation gives \(e^{2i(t-s)}=R_\ell(s)/R_\ell(t)\), a nonzero algebraic number at these positive real arguments. The exponent \(2i(t-s)\) is nonzero and algebraic. This contradicts the Hermite–Lindemann theorem. At positive real arguments the algebraic envelopes have no zeros or poles by the Hankel Wronskian. This step uses the physical radial phase, which was canceled out of the two rational maps. The special-fiber proof and the final polynomial determinant implication are checked separately in Lean. The latter takes Hermite–Lindemann as a hypothesis. [Covering-space argument](../InverseScattering/SphericalPhaseFactor.lean) · [Radial determinant lemmas](../InverseScattering/SphericalRadialTranscendence.lean) [Hermite–Lindemann for complex algebraic exponents, Lima, Lemma 1](https://arxiv.org/html/1310.7289v3)

For algebraic ratio \(r=b/a>1\), even two Dirichlet degrees would imply \(f_{\ell m}(s)=f_{\ell m}(rs)\). The two rational functions of \(s\) over \(\mathbb Q(r)\) are distinct: the first nonconstant coefficient in a regular target coordinate at zero is multiplied by \(r^{2\ell+1}\ne1\). Projective coincidence therefore forces \(s\) algebraic by clearing denominators, including a coincident pole. Then \(t=rs\) is algebraic too, giving the same exponential contradiction. For a solid ball the regular radial factors are \(j_\ell\). Two simultaneous zeros at \(t>0\) would give \(C_\ell(t)=C_m(t)=-1\), so the nonconstant rational relative phase takes the algebraic value 1 at \(t\). Thus \(t\) is algebraic and \(e^{2it}=-1/R_\ell(t)\) contradicts Hermite–Lindemann again.

## The bound two is attained

Choose \(d=N\pi\) for any integer \(N\ge2\). Define the positive numbers
\[
 p=\frac{\sqrt{40d^2-375}-15}{4},\qquad
 s=\frac{\sqrt{d^2+4p}-d}{2},\qquad t=s+d .
\]
They satisfy \(st=p\), \(2p^2+15p+75-5d^2=0\). Take \(k=1,\ a=s,\ b=t\), or dilate to any required positive frequency. The order-zero radial Dirichlet condition follows from \(t-s=N\pi\). For degree three the Hankel phase, apart from its exponential and real factors, is the phase of \(L(x)=x^3-15x+i(6x^2-15)\). This polynomial has no positive real zero. Direct multiplication gives
\[
 \operatorname{Im}\bigl(L(t)\overline{L(s)}\bigr)
 =3(s-t)\bigl[2(st)^2+15st+75-5(t-s)^2\bigr]=0 .
\]
Thus the degree-three Dirichlet condition holds too. The theorem excludes every other angular degree at this frequency. Each such example has one real axisymmetric mode in each parity, and the radius ratio is necessarily transcendental. A genuine double crossing in this class still falls short of the four independent physical standing quadratures. This construction concerns spherical shells in three space dimensions; circular planar annuli have a different radial equation. [Two-wall crossing in planar annuli](circular-shell-no-tangent-crossing.md)
