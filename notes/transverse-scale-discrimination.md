# Finitely many transverse scales can preserve a fixed nested pair's match

Fix two different strictly nested smooth bounded coaxial sound-soft bodies with connected exteriors and common equatorial reflection. Assume their regular outermost equatorial germs continue on the full \(z=-ih\) path as positive real analytic algebraic radii \(F_i(h),F_o(h)\), with \(F_j'(0)=0\). Apply the same transverse map
\[
               (x_1,x_2,z)\longmapsto(\lambda x_1,\lambda x_2,z),
               \qquad \lambda>0,
\]
to both bodies. It preserves strict enclosure and all the stated geometric conditions. The continued branch becomes \(\lambda F_j(h)\) at the original height \(h\).

**There is a finite, frequency-independent set of possible matching scales.** For every \(\lambda\) outside it and every \(k>0\), the two transformed physical far fields differ for one axial traveling plane wave. This uses the necessary shared positive minimum from [odd ordinate continuation](odd-ordinate-continuation.md). No proximity of the two profiles is assumed.

## Comparing equal-slope intercepts

At a shared stationary abscissa of the transverse profiles, \(\tau=1/\lambda>0\) and their heights \(s,t\) satisfy
\[
 F_i'(s)=\tau=F_o'(t),\qquad
 F_i(s)-\tau s=F_o(t)-\tau t .
\]
In particular \(s,t>0\), since the slopes at the equators are zero. We count \(\tau\) for such pairs of minima. The count can ignore the additional requirement that the shared abscissa be positive.

Derivatives of an analytic algebraic function are algebraic. One can differentiate its separable minimal polynomial over \(\mathbb R(h)\) on the open set where its derivative in the dependent variable is nonzero. This represents the derivative in the same algebraic function field. A nonzero analytic algebraic function has only finitely many real zeros: its minimal polynomial has a nonzero constant coefficient in that field, which becomes a nonzero polynomial in \(h\) after clearing denominators. Its zero values must lie over roots of that polynomial or one of the finitely many coefficient poles. If a profile has identically zero second derivative, its equatorial slope condition makes it constant and there is no positive common slope.

For nonconstant profiles, let \(C\) contain the positive values of \(F_i'\) and \(F_o'\) at zeros of their respective second derivatives. It is finite. Outside \(C\), any local minimum of \(\lambda F_j(h)-h\) must occur on an open interval where \(F_j''>0\). Each such interval is an inverse-slope branch of \(F_j'\), with open interval as its image. For a pair of branches, use their common positive slope interval, which is connected, to write \(s=s(\tau)\), \(t=t(\tau)\). Define
\[
 G(\tau) = F_i(s(\tau))-\tau s(\tau)-F_o(t(\tau))+\tau t(\tau).
\]
The chain rule and slope conditions cancel the differentiated heights and give
\[
                         G'(\tau)=t(\tau)-s(\tau).
\]
This identity and the Rolle implication are formalized in [MeridianSupportSlope.lean](../InverseScattering/MeridianSupportSlope.lean).

If \(F_i'-F_o'\not\equiv0\), the set \(S=\{h>0:F_i'(h)=F_o'(h)>0\}\) is finite by algebraicity. A critical point of \(G\) on any branch pair has \(s=t\in S\), and that height determines \(\tau\). Moreover it lies in at most one pair of the open slope branches. Thus the **sum** of numbers of critical points of the various \(G\)'s is at most \(|S|\). Rolle's theorem bounds the number of zeros of each \(G\) by one plus its number of critical points. Allowing \(C\) as exceptional slopes, the number of possible matching scales is therefore at most
\[
                  B+|S|+|C|,
\]
where \(B\) is the number of branch pairs with a nonempty common positive slope interval.

If \(F_i'\equiv F_o'\), the two profiles differ by the nonzero constant \(E_i-E_o\), because the real equatorial radii are strictly ordered. On the same inverse branch the two heights agree and \(G=E_i-E_o\), which has no zero. On different inverse branches, their height intervals are disjoint and ordered, so \(G'\) has one strict sign and there is at most one zero. The bound in this case is \(B+|C|\). If the common slope function is already injective at positive slopes, every candidate has \(s=t\), and all transverse scales are excluded directly.

These are necessary, geometry-only candidates. Further first-passage, sign and field tests can remove some scales in the finite set.

## Uniform spatial scaling has a different effect

A uniform dilation by \(L>0\) replaces each meridian by \(L F_j(h/L)\), so all its characteristic critical abscissas are multiplied by \(L\) together. It does not separate their critical values. In the physical exterior problem the change \(x\mapsto x/L\) identifies a frequency-\(k\) experiment for the uniformly enlarged bodies with a frequency-\(Lk\) experiment for the original pair, and multiplies their 3D far-field amplitudes by \(L\). The transverse map here changes the critical equations to the common-slope problem above. The exceptional set is finite independently of the frequency because that argument uses a necessary geometric condition for every positive frequency.
