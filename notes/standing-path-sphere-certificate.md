# A time-reversed channel extends the scattering path test

Fix \(k>0\) and concentric spheres with \(ka=1\), \(kb=27/4\). Along the path of expanding concentric spheres the [exact rational checker](../experiments/certify_standing_path_sphere.py) proves that the original traveling, cosine and sine effective actions all exceed \(71/10>2\pi\). A prescribed combination of the sine datum and its inner time-reversal correction has effective action less than \(591/100<2\pi\). This excludes a traveling plane-wave match by the path test at arbitrary shell multiplicity. The separation between the tests persists on a neighborhood of smooth nonspherical nested pairs with a common mirror plane.

## The additional channel

Let \(f=(\delta_d-\delta_{-d})/(2i)\) be the sine datum, with \(d\) normal to the mirror plane. The time-reversal involution is \(T_a=\mathcal C S_a\), where \((\mathcal C f)(\omega)=\overline{f(-\omega)}\). Put \(h=T_af-f\). It is a smooth angular density because \(\mathcal C f=f\) and \(S_a-I\) smooths these measures. A hypothetical traveling match would give a sine match by reflection, and would make both \(f\) and \(h\) common incident data for the two endpoints. Thus every fixed complex combination \(f+\alpha h\) would match. The time reversal is computed using only the inner direct solution for \(f\). [Time-reversed common incidence](time-reversal.md#the-corrected-incidence-is-an-involution)

On the spherical path, let \(s_l(s)=-h_l^{(2)}(ks)/h_l^{(1)}(ks)\) be the degree-\(l\) eigenvalue of \(S_s\). The projection of the standing datum to each degree is fixed by \(\mathcal C\), since the spherical Laplacian is real and commutes with the antipodal map. Writing \(f_l\) and \(h_l\) for the degree projections of the two angular data in this paragraph, we get
\[
                       h_l=(\overline{s_l(a)}-1)f_l.
\]
The scalar \(\overline{s_1(a)}-1\) is nonzero because \(j_1(1)=\sin(1)-\cos(1)>0\). Here \(\pi/4<1<\pi/2\), and the denominator in \(s_1\) is nonzero by the Hankel modulus formula. Choose the fixed scalar
\[
                       \alpha=-\frac{1}{\overline{s_1(a)}-1}.
\]
The datum \(g=f+\alpha h\) has zero degree-one projection. Its only angular degrees are odd \(l\ge3\), since both \(f\) and \(h\) have odd parity and are axisymmetric. It is nonzero because its atomic part is still \(f\). [NIST DLMF 10.49.2, spherical \(j_1\)](https://dlmf.nist.gov/10.49.E2) · [Scattering eigenvalues and modulus formula](scattering-path-spheres.md#exact-operator-actions)

At radius \(s\), the generator has eigenvalues \(q_l(s)=2k/P_l(ks)>0\), strictly decreasing with \(l\). The measured work for \(g\) is \(\sum_l q_l(s)\|g_l\|_2^2\) and its squared angular speed is \(\sum_l q_l(s)^2\|g_l\|_2^2\). The same uniform factorial bound as for the original atom justifies these sums, since the correction multiplies each projection of \(f\) by a bounded scalar. Taking the ratio shows
\[
               \ell_g\le \int_a^b q_3(s)\,ds <591/100<2\pi .
\]
The closed-curve area inequality alone requires \(\ell_g\ge2\pi\) for any endpoint return with positive work. It applies to this mixed measure by the same smoothed-atom approximation and derivative identity as for the original datum, keeping its smooth summand. Because the normal speed is positive and the incident field has a nonzero standing atomic part, boundary Cauchy uniqueness gives positive work. Thus \(g\) cannot match. [Scattering path work and closed-curve bound](monotone-scattering-path.md#normal-work-as-angular-area)

## Rational bounds on the actions

In dimensionless coordinates put \(r_l(x)=q_l(x/k)/k=2/P_l(x)\) and \(b_0=kb=27/4\). The angular weights of the original atoms are proportional to \(2l+1\), on every degree for traveling incidence and on the retained parity for sine or cosine. The checker keeps all relevant degrees \(l<13\). Every \(r_l\) is nondecreasing in \(x\), so on a panel the retained numerator \(\sum_l(2l+1)r_l^2\) is bounded below by its value at the left endpoint. The retained denominator \(\sum_l(2l+1)r_l\) is bounded above by its value at the right endpoint, plus a uniform bound on the omitted terms.

The highest inverse-power coefficient of \(P_l\) is \(((2l-1)!!)^2\). On \(1\le x\le b_0\) it gives
\[
 (2l+1)r_l(x)\le t_l:=
     \frac{2(2l+1)b_0^{2l}}{((2l-1)!!)^2},\qquad
 \frac{t_{l+1}}{t_l}
    =b_0^2\frac{2l+3}{(2l+1)^3}
    \le\frac{2b_0^2}{27^2}<1\quad(l\ge13).
\]
Thus \(t_{13}/(1-2b_0^2/27^2)\) bounds each denominator tail, including either parity. The code multiplies each rational panelwise lower ratio by \(10^6\), rounds down to an integer, and rescales the resulting sum to keep the arithmetic small. For the upper bound on \(\int_1^{b_0} r_3(x)\,dx\), the right endpoint in each panel bounds the entire panel. These operations on 128 equal panels verify all four rational inequalities. The comparisons with \(2\pi\) use just \(6<2\pi<7\). From the repository root run

~~~sh
python3 -B experiments/certify_standing_path_sphere.py
~~~

## Persistence with the physical corrected datum

Fix \(k,d\) and the scalar \(\alpha\) of the reference example. Take nearby smooth positive radial graphs preserving the same mirror and interpolate their radius functions as in the [spherical path stability argument](scattering-path-spheres.md#measured-actions-and-nearby-nonspherical-shapes). For each new pair, recompute \(h=\mathcal C S_{\rm inner}f-f\) from its actual inner scattering operator. Use this one \(h\) throughout the chosen path, while keeping \(\alpha\) fixed. The exact degree cancellation at the spheres is used only to bound the reference action.

On fixed charts the direct fields, their shape derivatives in the interpolation, and the smooth correction \(h\) depend continuously on the two endpoint graphs. The denominator in the work ratio for \(f+\alpha h\) is positive on the whole reference path and stays uniformly positive under sufficiently small perturbations. The same applies separately to the three original incidences. All four strict rational comparisons with \(2\pi\) therefore persist. At a hypothetical match on any such perturbed pair the actual recomputed \(h\) is still common by time reversal, so the strict mixed-channel action excludes the match. The argument requires reflection symmetry for the reduction to the two opposing axial directions, and it allows nonaxisymmetric mirror-preserving perturbations.
