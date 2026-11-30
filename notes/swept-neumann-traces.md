# Bilinear Hadamard identity for swept Neumann traces

Fix \(k>0\) and a smooth family of bounded sound-soft obstacles \(D_t\), \(0\le t\le1\), with smooth walls \(\Gamma_t\) and connected exteriors. The normal points outward from the obstacle, and its speed is \(V_t\ge0\). Let \(F_tf\) be the coefficient of \(e^{ikr}/r\) in the outgoing field for angular incidence \(f\), and \(Q_tf\) the outward Neumann trace of the total field. Use ordinary angular surface measure. Both maps accept finite complex angular measures by integration against their incident-direction kernels, including traveling and standing plane waves.

## Stationary tests and running time reversal

Put \(\kappa=k/(2\pi)\), \(S_t=1+i\kappa F_t\) and \(\mathcal C h(\omega)=\overline{h(-\omega)}\), with reflected conjugation on measures. The angular pairing is linear in the first argument. For a finite measure \(\mu\) it gives \(\langle A,\mathcal C\mu\rangle=\int_{S^2}A(-\omega)\,d\mu(\omega)\). For any two **fixed** incident measures \(f,\mu\), the shape derivative and bilinear Green reciprocity give
\[
 \langle \dot F_t f,\mathcal C\mu\rangle
   =-\frac1{4\pi}\int_{\Gamma_t} V_t (Q_t f)(Q_t\mu)\,dS.
 \tag{1}
\]
Indeed the outgoing shape derivative has Dirichlet value \(-V_t Q_t f\), and the outgoing field with boundary value \(b\) has far field \((4\pi)^{-1}\int_{\Gamma_t} b(y)Q_t\delta_{-\omega}(y)\,dS_y\). The factor comes from \(e^{ikr}/(4\pi r)\). Interchanging the surface, angular and time integrals is justified by the continuous kernels on the compact pulled-back family. Alternatively approximate the measures by smooth angular densities. [Kirsch, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf#page=4) · [Mixed reciprocity and normalization](relative-factorization.md#reciprocity-flux-and-the-exact-matching-kernel)

In the wall-time Hilbert space with measure \(V_t\,dS\,dt\), set \(g(t)=Q_t f\) and \((\mathcal Q\mu)(t)=Q_t\mu\). Integration in time gives
\[
 \langle\mathcal Q\mu,\bar g\rangle_{\rm wall}
    =-4\pi\langle (F_1-F_0) f,\mathcal C\mu\rangle .
 \tag{2}
\]
At a match, \(\bar g\) is orthogonal to every swept trace of a stationary incidence. It suffices to test \(\mathcal C\)-real measures, since every complex measure decomposes as a real-form measure plus \(i\) times another. For standing incidence of a prescribed parity, a reflection-preserving path lets one restrict tests to the same parity.

Time reversal gives \(Q_t T_tf=\bar g(t)\) for \(T_t=\mathcal C S_t\). For smooth incidence, this follows by identifying the incoming part of the conjugated total field. For a finite measure it follows by smooth approximation and convergence of the scattered patterns and pulled-back wall traces. Thus \(\bar g\) is the response to a **running** incident measure with fixed atomic part, since \(T_t f=\mathcal C f+\mathcal C(i\kappa F_t f)\). [Scattering normalization and time reversal](monotone-scattering-path.md#normal-work-as-angular-area) · [Standing atom channels](time-reversal.md)

Choose a snapshot time \(\tau\) and use the fixed measure \(T_\tau f\) in (2). Set
\[
 W=\int_0^1\int_{\Gamma_t} V_t |g|^2\,dS\,dt,\qquad
 \epsilon_\tau^2=\int_0^1\int_{\Gamma_t}
       V_t |Q_t(T_\tau f-T_t f)|^2\,dS\,dt .
\]
Cauchy–Schwarz yields
\[
 4\pi|\langle (F_1-F_0)f,\mathcal C T_\tau f\rangle|
     \ge W-\sqrt W\,\epsilon_\tau .
 \tag{3}
\]
If \(W>0\) and \(\epsilon_\tau<\sqrt W\), (3) certifies mismatch. Division by \(4\pi\|T_\tau f\|_{\rm TV}\) gives the corresponding lower bound on the uniform angular discrepancy. The atomic parts cancel in \(T_\tau f-T_t f\), so the error involves only smooth angular input. The infimum of the error over all fixed measures equals \(\operatorname{dist}_{\rm wall}(\bar g,\overline{\operatorname{ran}\mathcal Q})\). This distance equals \(\sqrt W\) exactly at a match. Indeed equality is equivalent to orthogonality, and atomic tests in (2) detect each far-field angle. For a single traveling, cosine or sine incidence, positive speed on an open wall patch over an interval implies \(W>0\) by boundary Cauchy uniqueness.

## A phase test for standing illumination

For \(\mathcal C f=f\) the incident wave is real. Set \(z(t)=(S_t-1)f=i\kappa F_t f\) and \(c=\kappa/(4\pi)\). The positive-generator work identity and (1) give
\[
 \operatorname{Re}\langle i\dot z,S_t f\rangle
    =c\int_{\Gamma_t}V_t |g|^2\,dS,\qquad
 \langle i\dot z,f\rangle
    =c\int_{\Gamma_t}V_t g^2\,dS .
\]
Subtracting gives the pointwise uncentered area identity
\[
 \operatorname{Re}\langle i\dot z,z\rangle
    =2c\int_{\Gamma_t} V_t(\operatorname{Im}g)^2\,dS .
 \tag{4}
\]
At a return, (2) with \(\mu=f\) also gives \(\int V_tg^2\,dS\,dt=0\). Hence the two real quadratures are orthogonal in the swept wall space and each has squared norm \(W/2\). For a quantitative test, suppose \(g^2\) lies in a fixed sector of width \(2\beta<\pi\) at weighted-almost every point. Rotating that sector to the positive real direction gives
\[
 4\pi\|(F_1-F_0)f\|_\infty\|f\|_{\rm TV}
 \ge \left|\int V_t g^2\,dS\,dt\right|
 \ge (\cos\beta) W .
\]
These identities apply at any endpoint shell multiplicity and depend on the chosen path.

## The missing approximation step

Even for strictly expanding concentric spheres, the stationary swept traces do not span the wall-time space. In any spherical harmonic of degree \(\ell\), rotational separation gives a single radial time profile \(q_\ell(R(t))\) times the incident coefficient of that harmonic. On an interval with \(R'>0\), the wall-time space of the constant harmonic contains all scalar profiles in \(L^2(R'R^2\,dt)\). A nonzero scalar profile orthogonal to \(q_0(R(t))\) in this space gives a vector orthogonal to every stationary swept trace. A general uniqueness argument would consequently need control of the **specific** conjugated physical trace in (2), rather than full density. Neither the snapshot estimate nor the phase balance alone gives such control for arbitrary smooth nested walls.

For the [tuned three-dimensional rings](double-ring-polar-receivers.md), the two axial receivers certify a nonzero swept moment in each of the genuinely doubly resonant sectors.
