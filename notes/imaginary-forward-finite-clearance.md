# A finite imaginary-frequency gap from enclosure clearance

Let \(D_i\Subset D_o\) be nonempty bounded smooth sound-soft obstacles with connected exteriors, after translation with \(\overline D_o\subset B_B(0)\), \(B>0\). Let \(\delta=\operatorname{dist}(\overline D_i,D_o^c)>0\). Fix a real unit direction \(d\), let \(\kappa>0\), and set \(h_j=-A_j(i\kappa;d,d)/\kappa\) in the convention of the [imaginary forward identity](forward-imaginary-axis.md). Thus \(2\pi h_j\) is the integral of a drift hitting probability over the downstream plane. Put \(\alpha=\delta/(16B)\). Then
\[
 \boxed{\quad
 \frac{\sqrt{h_o}-\sqrt{h_i}}{\sqrt{h_o}+\sqrt{h_i}}
 \ge
 \frac{\delta^2}{128(18 B^2+4B/\kappa)}
 \exp\!\left(-\frac{144\pi^2 B}{\kappa\delta^2}\right)
 \left(1-\exp\!\left[-\frac{\kappa\delta^2}{64B(1+\alpha^2)}\right]\right)>0 .
 \quad}
\]
The constants are uniform in the incident direction; connectedness of any meridian is unnecessary. Any containing closed ball can also be used by enlarging its radius slightly and taking a limit. The bound is deliberately conservative at low \(\kappa\).

## A transverse cap with a positive escape probability

Choose a transverse unit vector \(e\perp d\), a point \(y\in\overline D_i\) maximizing \(e\cdot y\), and
\[
                  c=y+(\delta/2)e,\qquad r=\delta/4 .
\]
The closed ball \(\overline B_r(c)\) lies in \(D_o\): its points are within \(3\delta/4\) of \(y\). In particular \(\delta\le B\), since each open radius-\(\delta\) ball centered in \(\overline D_i\) lies in \(D_o\).

Let \(n=e-\alpha d\). For \(x\in\overline B_r(c)\) and \(y'\in\overline D_i\), the transverse support inequality and the bounding ball give
\[
          n\cdot(x-y')\ge \delta/4-2B\alpha=\delta/8.
\]
For the process \(X_s=x-sd+\kappa^{-1/2}\mathcal B_s\) with standard three-dimensional Brownian motion, the coordinate \(n\cdot X_s\) is Brownian motion with positive drift \(\alpha\) and variance rate \((1+\alpha^2)/\kappa\). The probability that it ever drops by \(\delta/8\) is \(\exp[-\kappa\alpha\delta/(4(1+\alpha^2))]\). This follows by stopping the exponential martingale with exponent \(-2\kappa\alpha/(1+\alpha^2)\) at the lower barrier or a high upper barrier, then sending the latter to infinity. Hitting \(\overline D_i\) requires such a drop. Thus on the entire cap
\[
              1-p_i(x)\ge
              1-\exp[-\kappa\delta^2/(64B(1+\alpha^2))] ,
\]
where \(p_i\) is the inner hitting probability. [Drift representation and scattering normalization](forward-imaginary-axis.md#a-downstream-plane-and-the-projected-area) · [Knessl and Keller, Brownian hitting interpretation](https://doi.org/10.1137/S003613998346270)

## Reaching the cap from the observation plane

Use the downstream plane \(d\cdot x=B\). Start at any point whose transverse projection is within \(r/2\) of that of \(c\). At deterministic time \(T=B-d\cdot c\in(0,2B)\), its unperturbed trajectory has axial coordinate \(d\cdot c\). Consider the event that each of three orthogonal Brownian coordinates stays in \((-a,a)\) up to time \(T\), where \(a=\sqrt\kappa\,r/(2\sqrt3)\). On this event the noise has Euclidean norm at most \(r/2\) throughout. The actual path stays beyond the transverse support plane of \(D_i\), since its \(e\)-coordinate is at least \(e\cdot y+\delta/2-r\), and at time \(T\) is in \(\overline B_r(c)\). It has therefore hit the outer solid and avoided the inner solid so far.

For one standard Brownian coordinate started at zero, the killed test function \(\cos(\pi x/(2a))\) has initial value one, takes values in \([0,1]\), and has generator eigenvalue \(-\pi^2/(8a^2)\) on \((-a,a)\). Stopping Itô's formula proves that its killed expectation at time \(T\) is \(e^{-\pi^2T/(8a^2)}\). The survival probability is at least this value. Independence of coordinates and \(T\le2B\) bound the three-coordinate event below by
\[
                  \exp[-144\pi^2B/(\kappa\delta^2)].
\]
By the Markov property at \(T\) and the cap escape estimate, multiply this probability by the cap lower bound for \(1-p_i\). The result is a lower bound for hitting the outer solid and never hitting the inner solid, an event of probability \(p_o-p_i\) by nesting.

The tested disk in the plane has area \(\pi(r/2)^2=\pi\delta^2/64\). Integrating there and dividing by \(2\pi\) proves
\[
          h_o-h_i\ge\frac{\delta^2}{128}
             e^{-144\pi^2B/(\kappa\delta^2)}
             \left(1-e^{-\kappa\delta^2/(64B(1+\alpha^2))}\right).
\]

## Normalizing the gap

On the plane \(d\cdot x=B\), the dominating radial Yukawa solution from the containing ball gives
\[
       p_o(x)\le \frac{B}{|x|} e^{-\kappa(|x|-3B)}
                         \qquad (|x|\ge B).
\]
Indeed the decaying field before demodulation has boundary values at most \(e^{\kappa B}\); compare outside the radius-\(B\) sphere with the radial decaying solution of that constant boundary value and then demodulate by \(e^{\kappa B}\). On the transverse disk of radius \(3B\) use \(p_o\le1\). Outside it, use \(|x|\ge|x-(d\cdot x)d|\) and integrate the exponential pointwise estimate in the transverse radius. The integral bound is \(9\pi B^2+2\pi B/\kappa\), so \(h_o\le (9/2)B^2+B/\kappa\). Finally
\[
       \frac{\sqrt{h_o}-\sqrt{h_i}}{\sqrt{h_o}+\sqrt{h_i}}
       =\frac{h_o-h_i}{(\sqrt{h_o}+\sqrt{h_i})^2}
       \ge\frac{h_o-h_i}{4h_o}.
\]
Combining the two estimates gives the stated finite-\(\kappa\) lower bound. It is a separation in physically decaying imaginary-frequency data.

## A polynomial alternative at small imaginary frequency

The cap-reaching probability also has a polynomial lower bound. Keep the same starting disk and time \(T\), but set \(a_0=\min(\sqrt\kappa r/4,\sqrt T)\). Require the \(e\)-coordinate of Brownian motion to stay above \(-a_0\) and finish in \([0,a_0]\); require each of the two other coordinates only to finish in \([-a_0,a_0]\). The path avoids the inner transverse support until time \(T\). Its endpoint distance from \(c\) is at most \(r/2+\sqrt3\,r/4<r\). By reflection at \(-a_0\), the killed one-dimensional transition density on \([0,a_0]\) equals
\[
 (2\pi T)^{-1/2}
  \left(e^{-u^2/(2T)}-e^{-(u+2a_0)^2/(2T)}\right).
\]
Writing \(\eta_T=a_0/\sqrt T\le1\), its integral is at least \(e^{-1/2}\eta_T(1-e^{-2\eta_T^2})/\sqrt{2\pi}\). Each unrestricted coordinate has terminal probability at least \(2e^{-1/2}\eta_T/\sqrt{2\pi}\). Thus in all the lower bounds above the cap-reaching exponential may be replaced by the larger of itself and
\[
     \frac{4e^{-3/2}}{(2\pi)^{3/2}}\,\eta^3(1-e^{-2\eta^2}),
        \qquad \eta=\min\!\left(1,\frac{\delta\sqrt\kappa}{16\sqrt{2B}}\right).
\]
Here \(T\le2B\) gives \(\eta_T\ge\eta\). This improves the small-\(\kappa\) dependence while keeping the high-\(\kappa\) cap estimate.

## Explicit calibration for a finite real-frequency band

Let \(M=(9/2)B^2+B/\kappa\) and let \(L_\kappa>0\) be the displayed geometric lower bound for \(h_o-h_i\), optionally with the improved cap probability. Take \(\ell=L_\kappa/(4M)\). This also calibrates a Cayley transform without any lower bound on \(h_i\). For \(H_j(z)=A_j(z;d,d)/z\), put
\[
 C_M(w)=\frac{w-iM}{w+iM},\qquad
 F(z)=\frac{C_M(H_o(z))-C_M(H_i(z))}{2}.
\]
Then \(|F|\le1\) in the upper half-plane and \(F(i\kappa)=M(h_o-h_i)/((M+h_o)(M+h_i))\ge\ell\). The real symmetry gives \(|F(-k)|=|F(k)|\). On a prescribed band \(I=[k_-,k_+]\subset(0,\infty)\) of positive length, the harmonic measure of \(I\cup(-I)\) at \(i\kappa\) is
\[
         \omega=\frac2\pi\left(\arctan(k_+/\kappa)-\arctan(k_-/\kappa)\right).
\]
The Poisson upper estimate for \(\log|F|\) shows that the set \(E=\{k\in I:|F(k)|\ge\ell^{2/\omega}\}\) has symmetric harmonic measure at least \(\omega/2\). Indeed the complement of \(E\cup(-E)\) inside the symmetric band contributes at most \(2\log(\ell)/\omega\) per unit harmonic measure, and the rest contributes at most zero. Consequently
\[
    |E|\ge\frac{\pi\omega(\kappa^2+k_-^2)}{4\kappa},
      \qquad
    |A_o(k;d,d)-A_i(k;d,d)|\ge k_-M\ell^{2/\omega}\quad(k\in E).
\]
For the amplitude inequality use \(|F(k)|\le|A_o(k;d,d)-A_i(k;d,d)|/(kM)\), obtained by subtracting the Cayley transforms and using \(|H_j(k)+iM|\ge M\). This is an explicit unsigned forward-discrepancy bound in every finite positive band. The high-band extinction result concerns a signed difference. [Real-frequency extinction means](forward-extinction-mean.md)
