# How many angular degrees resolve a near-monopole coincidence?

This is a calibration of the [two-wall spherical transfer](spherical-density-transfer.md) using the measured far field itself. Fix distinct radii \(0<a<b\), common center, unit beam and \(k\to\infty\), in fixed length units. Let \(A=A_b-A_a\), \(A_l\) its coefficient in the surface-orthonormal axisymmetric harmonic of degree \(l\), and \(P_{\le L}\) the projection onto degrees up to \(L\). Put \(D=k(b-a)\), \(c=(a^{-1}-b^{-1})/2>0\). The single-wave partial-wave expansion gives
\[
 \frac{k^2}{4\pi}\|P_{\le L}A\|_2^2
     =\sum_{l=0}^L (2l+1)\sin^2(D-\delta_l),
\]
where \(\delta_l\) is the difference at \(ka,kb\) of the phases of the polynomial factor in the outgoing spherical Hankel function. [Far-field coefficient normalization](spherical-two-channel.md)

For \(L\to\infty\), \(L=o(\sqrt{k})\), the worst-phase envelope satisfies
\[
 \min_{\theta\in\mathbb R}
 \left[\sum_{l=0}^L(2l+1)\sin^2(\theta-\delta_l)\right]^{1/2}
                  \sim \frac{c L^3}{\sqrt{12}\,k}.
\]
The minimum here varies only the common phase, keeping the physical \(k\) and the channel shifts fixed. It bounds the actual scaled far-field norm below for every large \(k\). At the physical sequence \(D\in\pi\mathbb Z\), where the monopole agrees exactly, the same norm \(k\|P_{\le L}A\|_2/\sqrt{4\pi}\) is asymptotic to \(c L^3/(\sqrt3\,k)\). Thus \(L\) proportional to \(k^{1/3}\) suffices for a uniform positive *scaled* norm, whereas \(L=o(k^{1/3})\) loses it along the monopole coincidences. A fixed absolute error on the unscaled far field uses a different normalization.

For the proof put \(J=l(l+1)\). The Hankel factor after removing \((-i)^{l+1}e^{ix}/x\) is
\[
 p_l(x)=\sum_{j=0}^l\frac{(i/2x)^j}{j!}
                 \prod_{h=0}^{j-1}(J-h(h+1)).
\]
The empty product is one. Each product lies between zero and \(J^j\). Hence for \(J/x=o(1)\), uniformly \(p_l(x)=1+iJ/(2x)+O((J/x)^2)\), with phase \(J/(2x)+O((J/x)^2)\). In particular \(\delta_l=cJ/k+O(J^2/k^2)\) on the full indicated range, taking the branch near zero. [NIST DLMF, terminating spherical Hankel formula](https://dlmf.nist.gov/10.49.E6)

Write \(w_l=2l+1,\ W=\sum w_l=(L+1)^2\). Minimizing over \(\theta\) gives the exact squared minimum \((W-|\sum w_l e^{-2i\delta_l}|)/2\). Multiply and divide by \(W+|\sum w_l e^{-2i\delta_l}|\). The double sum in the numerator now uses \(1-\cos(2(\delta_j-\delta_l))\), asymptotic uniformly to \(2(\delta_j-\delta_l)^2\) with its continuous relative value at zero. Since all shifts tend uniformly to zero, the squared minimum is asymptotic to \(W\) times their variance in weights \(w_l/W\). After multiplication by \(k/(cL^2)\) these shifts differ by \(o(1)\), uniformly, from \((l/L)^2\). Riemann sums send \(l/L\) to density \(2x\,dx\) on \([0,1]\), so the limiting square is uniform on \([0,1]\) with variance \(1/12\). At \(D\in\pi\mathbb Z\) the corresponding constant is the uncentered second moment \(1/3\).

For one selected row at a monopole coincidence and \(1\ll l\ll\sqrt k\), the scaled size is
\[
              \frac{k|A_l|}{\sqrt{4\pi}}
                      \sim \frac{\sqrt2\,c\,l^{5/2}}{k}.
\]
A single row then needs order \(k^{2/5}\) to have a positive limiting scaled size. This differs from the band threshold because the total squared norm accumulates many angular orders. The estimates concern measurement conditioning for this explicit geometry; the [noncircular double-resonance proof](cyclic-meridian-resonance.md) uses meridian symmetry and the full physical boundary generator instead.
