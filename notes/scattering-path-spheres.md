# Scattering path lengths on expanding spheres

Fix \(k>0\), radii \(0<a<b\), and use the sphere's radius \(s\in[a,b]\) as deformation time. Its outward normal speed is one. Write \(S_s=I+ikF_s/(2\pi)\) for the scattering operator with ordinary sphere area and outgoing coefficient \(e^{ikr}/r\). The [monotone path criterion](monotone-scattering-path.md#a-closed-curve-and-its-equality-case) excludes equality of the two complete endpoint patterns if the measured effective action \(\ell_f\) is at most \(2\pi\). For a common mirror symmetry this suffices for just one standing component of the axial wave.

## Exact operator actions

The degree-\(l\) partial wave is a sum of the regular wave \(j_l(kr)\) and an outgoing multiple of \(h_l^{(1)}(kr)\). Enforcing Dirichlet data at \(s\) gives outgoing-to-incoming scattering factor \(S_l(s)=-h_l^{(2)}(ks)/h_l^{(1)}(ks)\), normalized to one for the free regular wave. Put \(x=ks\), and define \(q_l(s)\) by \(S_l'(s)=-i q_l(s)S_l(s)\). From \(j_l y_l'-j_l'y_l=x^{-2}\), the derivative in \(x\) of a continuous phase of \(h_l^{(1)}=j_l+iy_l\) is \(1/(x^2|h_l^{(1)}(x)|^2)\). Consequently
\[
 q_l(s)=\frac{2k}{P_l(ks)},\qquad
 P_l(x)=x^2|h_l^{(1)}(x)|^2
       =\sum_{m=0}^l\frac{(2m)!(l+m)!}{4^m(m!)^2(l-m)!}\,x^{-2m}.
\]
Every coefficient is positive and the constant coefficient is one. For each fixed \(m\ge1\) the nonzero coefficient increases with \(l\), and the next degree always adds a positive term. Thus \(q_l(s)>q_{l+1}(s)>0\). [NIST DLMF 10.49.17–18, exact squares](https://dlmf.nist.gov/10.49.iv) · [NIST DLMF 10.50.1, Wronskian](https://dlmf.nist.gov/10.50.E1)

The generator \(B_sB_s^*=iS_s'S_s^*\) has these eigenvalues on the spherical harmonics. The full operator and its axial even restriction have norm \(q_0=2k\). The axial odd restriction has norm \(q_1=2k(ks)^2/(1+(ks)^2)\). Their integrated actions are
\[
 \ell_{\mathrm{full}}=\ell_{\mathrm{even}}=2k(b-a),\qquad
 \ell_{\mathrm{odd}}
   =2\big[\,x-\arctan x\,\big]_{ka}^{kb}.
\]
The odd test suffices to exclude an axial traveling match whenever
\[
                k(b-a)-\big(\arctan(kb)-\arctan(ka)\big)\le\pi .
\]
For fixed \(a,k\), equality defines a unique \(b_\mathrm{odd}>a+\pi/k\), since \(x-\arctan x\) is strictly increasing for \(x>0\) and tends to infinity. In the limit \(ka\downarrow0\), \(kb_\mathrm{odd}\) tends to the unique solution of \(x-\arctan x=\pi\), equivalently the first positive zero of \(j_1\) in \((\pi,3\pi/2)\). [NIST DLMF 10.49.2, finite formula for \(j_1\)](https://dlmf.nist.gov/10.49.E2)

## Measured actions and nearby nonspherical shapes

For a plane-wave atom the squared norm of its projection on degree \(l\) is the weight \(w_l=(2l+1)/(4\pi)\), by the spherical harmonic addition formula. The cosine atom keeps the even \(l\), and the sine atom keeps the odd \(l\); their surviving weights have the same normalization. Let \(\mathcal L\) be all degrees for the traveling atom, or the corresponding parity for either standing atom. For each of these inputs the pointwise work \(e_s\) and the squared speed in the [path-length normalization](monotone-scattering-path.md#normal-work-as-angular-area) are
\[
      e_s=\sum_{l\in\mathcal L}w_l q_l(s),\qquad
      \|\dot v(s)\|_2^2=\sum_{l\in\mathcal L}w_l q_l(s)^2.
\]
These follow term by term from the diagonal generator and \(|S_l|=1\). They also follow by approximating the atom by the rotation-invariant heat kernel centered at its direction, with the corresponding standing combination if needed. For convergence, the top coefficient of \(P_l\) is \(((2l-1)!!)^2\). It gives \(q_l(s)\le 2k(ks)^{2l}/(l!)^2\), using \((-1)!!=1\). The sums converge uniformly on the whole compact radius interval, including in the atom limit, since the heat kernel multiplies the degree \(l\) coefficients by \(e^{-t l(l+1)}\). [NIST DLMF 14.30.9, harmonic addition formula](https://dlmf.nist.gov/14.30.E9)

In particular
\[
        \ell_f=\int_a^b
           \frac{\sum_{l\in\mathcal L} w_l q_l(s)^2}
                {\sum_{l\in\mathcal L} w_l q_l(s)}\,ds
        < \int_a^b q_{\min\mathcal L}(s)\,ds .
\]
The integrand is an average of the \(q_l\) with positive weights \(w_lq_l\), including a mode strictly below the maximum. The factorial bound makes this strict margin computable by a finite truncation with a uniform tail bound.

At \(b-a=\pi/k\), the full operator action is exactly \(2\pi\). The traveling effective action is strictly smaller. The even effective action is also strictly smaller there. At the larger odd endpoint \(b=b_\mathrm{odd}\), the odd effective action is strictly below \(2\pi\) as well. Both strict effective margins persist for small smooth nonspherical endpoint perturbations, and for sufficiently small increases in the respective endpoint radius gaps. To see this, take the perturbed endpoints as positive radial graphs about the same center and interpolate their radial functions linearly on \([0,1]\). The graphs stay strictly ordered and the resulting normal speed has a uniform positive lower bound in a sufficiently small smooth neighborhood. The direct far-field and normal-trace maps and the shape derivative are continuous along this compact path, by the fixed-chart combined-field inverse and its differentiated kernels. The work denominator is uniformly positive on the reference path, and remains so by continuity. The measured action therefore varies continuously. For the odd criterion retain reflection symmetry in the perturbed radial graphs and keep \(d\) normal to the mirror plane. For the traveling criterion no symmetry of the perturbed graphs is required. This proves exclusion by the same action test on the corresponding open sets of strictly nested pairs, at the fixed \(k\) and at arbitrary shell multiplicity. [Shape derivative and pulled-back operators](shape-matching.md#radiation-for-the-differentiated-difference) · [Limitation of the full operator action](monotone-scattering-path.md#a-limitation-on-optimizing-over-paths)

## Exact example beyond both operator thresholds

At \(ka=1\) and \(kb=11/2\) the [standard-library certificate](../experiments/certify_sphere_path_action.py) verifies
\[
      \ell_{\mathrm{odd},f}<23/4<2\pi<77/10<\ell_{\mathrm{odd}},
      \qquad \ell_{\mathrm{full}}=9 .
\]
The odd effective-action test excludes matching with dimensionless margin greater than \(1/4\). Both operator-action thresholds are exceeded. The measured margin persists for sufficiently small mirror-preserving smooth nonspherical changes of the endpoints, with axial incidence normal to the mirror.

In the dimensionless variable \(x=ks\), the rates used for the action are \(q_l(x/k)/k=2/P_l(x)\). The certificate keeps odd degrees \(1,3,5\). Every omitted odd rate is smaller than each retained rate, so removing the omitted terms increases the weighted average. Each retained rate increases in \(x\) by positivity of the coefficients of \(P_l\). On each of 256 equal panels, the right endpoint bounds the retained numerator from above and the left endpoint bounds its positive denominator from below. The left endpoint also bounds the first odd rate from below for \(\ell_{\mathrm{odd}}\). Summing these bounds uses only exact rational arithmetic. Inscribed and circumscribed regular hexagons give the required bounds \(6<2\pi<7\).

There is also an explicit bound on the endpoint patterns. Write \(f=(\delta_d-\delta_{-d})/(2i)\) for the sine incidence, \(n=\sqrt{4\pi}\), \(M=\|f\|_{\rm TV}+n\|(S_a-I)f\|_2\), and \(d_*=(k/(2\pi))\|A_b^{\rm odd}-A_a^{\rm odd}\|_\infty\). The first odd mode gives \(E\ge(3/(4\pi))\ell_{\mathrm{odd}}>33/20\). By the small-argument Bessel limits \(S_l(0)=1\), with the value at zero defined by continuous extension. Integrating the factorial rate bound from \(x=0\) to \(x=ka=1\) gives \(|S_l(a)-1|\le2/((2l+1)(l!)^2)\). The harmonic weights and \(l!\ge2^{l-1}\) for \(l\ge1\) yield
\[
       4\pi\|(S_a-I)f\|_2^2
          \le \frac43\sum_{l\ge1} 2^{-4(l-1)}
          =\frac{64}{45}.
\]
Since \(\|f\|_{\rm TV}=1\), it follows that \(M<5/2\). [NIST DLMF 10.52(i), small-argument limits](https://dlmf.nist.gov/10.52.i)

The [open-chord inequality](monotone-scattering-path.md#an-endpoint-gap-from-a-short-path), divided by \(E\), with \(L^2/E\le\ell_{\mathrm{odd},f}<23/4\), gives
\[
 \frac14 <
       \left(\frac{2\pi M}{E}+2\sqrt{4\pi}\sqrt{\frac{\ell_{\mathrm{odd},f}}{E}}\right)d_*
       +\frac{4\pi}{E}d_*^2
       <27d_*+9d_*^2 .
\]
The rational inequalities for the two coefficients use \(E>33/20\), \(M<5/2\) and \(2\pi<7\). The last polynomial at \(d_*=1/110\) is less than \(1/4\), so \(d_*>1/110\). Equatorial reflection sends the pattern for \(d\) to the pattern for \(-d\), and taking the sine combination divides their difference by \(2i\). The bound therefore holds for a single traveling pattern as well:
\[
        \|A_b(\,\cdot\,,d)-A_a(\,\cdot\,,d)\|_\infty>
                  \frac{2\pi}{110k}.
\]
The same strict far-field bound persists for sufficiently small smooth mirror-preserving changes of the two walls at fixed \(k\), by continuity of the endpoint direct problems. Converting the far-field gap to a Neumann trace distance by the transfer inequality also uses the norm of that operator.

From the repository root run

~~~sh
python3 -B experiments/certify_sphere_path_action.py
~~~
