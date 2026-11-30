# A two-channel path test for the physical standing traces

Let \(D_0\Subset D_1\) be joined by a smooth increasing path with connected exteriors and some strictly moving patch, as in the [normal-work identity](monotone-scattering-path.md#normal-work-as-angular-area). Suppose the endpoints share a mirror plane and the incident direction \(d\) is its normal. Use either real standing incident measure \(f=(\delta_d+\delta_{-d})/2\) or \(f=(\delta_d-\delta_{-d})/(2i)\). A match for the original traveling incidence forces a match for \(f\). At frequency \(k\) write \(\kappa=k/(2\pi)\), \(\mathcal C v(\omega)=\overline{v(-\omega)}\), \(A_j=F_jf\), and set
\[
                  h=\mathcal C S_0 f-f=-i\kappa\mathcal C A_0 .
\]
This smooth density is fixed throughout the deformation and is determined by the initial wall's far field for \(f\). It is nonzero: a nontrivial bounded obstacle cannot have its whole boundary in the nodal planes of a real sine or cosine. For example, an interior ball contains an interval of heights, and at each such height some horizontal ray meets the boundary. Rellich therefore excludes a zero scattered pattern for \(f\).

If \(A_1=A_0\), both \(f\) and \(h\) are matched. Indeed, for \(h_j=\mathcal C S_j f-f\), unitarity, reciprocity and \(\mathcal C f=f\) give \(S_j h_j=-i\kappa A_j\); at equality \(h_0=h_1\). Every complex combination \(\mu=a f+b h\) must return. Those with \(a\ne0\) retain the standing atom. The goal is to test the whole two-dimensional space at once. No rank or cardinality assumption on the shell eigenspace is needed. Only the endpoints require mirror symmetry; an asymmetric intervening path still gives the full-angular estimates. [Corrected time reversal](time-reversal.md#the-corrected-incidence-is-an-involution)

## The Hermitian test

Choose any continuous positive function \(p(t)\) with \(\int_0^1 p(t)\,dt=1\). With the angular \(L^2\) norm, \(Q_t\) the physical Neumann map and \(V_t\) the outward normal velocity, form two Hermitian quadratic forms on the known channels:
\[
 W(\mu)=\frac{\kappa}{4\pi}\int_0^1\!\int_{\partial D_t}V_t|Q_t\mu|^2\,dS\,dt,
 \qquad
 D_p(\mu)=\int_0^1\frac{\|\dot S_t\mu\|_2^2}{p(t)}\,dt .
\]
Both require only direct solves for \(f,h\) and their shape derivatives; the derivative is smooth angular data even for the standing atom. For \(\mu\ne0\), \(W(\mu)>0\) by physical Cauchy uniqueness and Fourier injectivity for the incident measure. The path length \(L(\mu)=\int\|\dot S_t\mu\|_2\,dt\) obeys \(L(\mu)^2\le D_p(\mu)\). If the original traveling pattern matches, the area bound gives
\[
   H_p(\mu):=D_p(\mu)-2\pi W(\mu)\ \ge 0,
      \qquad H_p(a f+b h)>0\ \text{whenever }a\ne0.                \tag{1}
\]
For the strict inequality the [circle exclusion](monotone-scattering-path.md#a-closed-curve-and-its-equality-case) applies with a smooth Herglotz addition to a standing wave. The smooth incident wave tends uniformly to zero at infinity. Choose a real axial sequence with standing wave of absolute value one. The same continued modulus identity then has limiting left side \(|a|^2>0\). The pure smooth channel only has the non-strict estimate in general.

Write the real diagonals and the complex off-diagonal of \(H_p\) in the form
\[
   H_p(af+bh)=X|a|^2+2\operatorname{Re}(\overline a C b)+Y|b|^2 .
\]
For **every** such choice of \(p\), a physical match must have \(X>0,\ Y\ge0\), and
\[
   Y>0\implies XY>|C|^2,\qquad Y=0\implies C=0.                 \tag{2}
\]
When \(Y>0\), minimizing over \(b\) at \(a=1\) gives \(b=-\overline C/Y\); the minimum is \(X-|C|^2/Y\). For \(Y=0,\ C\ne0\) the linear term can be made arbitrarily negative. These implications are also sufficient for (1) as a two-dimensional algebraic condition. A violated inequality in just one parity excludes the actual outer Neumann trace from the entire shell trace space. The off-diagonal can detect a mismatch even when testing each available illumination individually gives positive diagonal entries. [Lean algebra of the test](../InverseScattering/StandingPathPencil.lean) · [Physical eigentrace equivalence](shell-matching.md)

A channel-specific test can minimize the parametrization penalty. For a fixed \(\mu\), take \(p_\varepsilon(t)=(\|\dot S_t\mu\|+\varepsilon)/(L(\mu)+\varepsilon)\). Then \(D_{p_\varepsilon}(\mu)\to L(\mu)^2\) by dominated convergence. Also \(L(\mu)^2\le W(\mu)\ell_\mu\), where \(\ell_\mu\) is the effective length defined in the [one-channel criterion](monotone-scattering-path.md). In particular, a mixed channel with \(\ell_\mu<2\pi\) supplies a finite \(p_\varepsilon\) violating (1). The [exact sphere example](standing-path-sphere-certificate.md) cancels the first odd partial wave this way. This cancellation uses the smooth density genuinely available from the hypothesized physical match.

## Transferring a negative test back to the single incident wave

The second density need not be measured independently at the final endpoint to infer a gap in the original data. Put \(x=i\kappa(A_1-A_0)\). Without assuming any match the same reversal identities give
\[
    (S_1-S_0)h=-x-S_1\mathcal C x,\qquad
    (S_1-S_0)(af+bh)=a x-b(x+S_1\mathcal C x).                  \tag{3}
\]
Hence its \(L^2\) norm is at most \((|a|+2|b|)\|x\|_2\). For the uniform norm use \(J=|a|+|b|(1+\|S_1\|_{C(S^2)\to C(S^2)})\); the operator is bounded there since \(F_1\) is smoothing. Normalize \((a,b)\ne(0,0)\), so \(J>0\). Let \(M_\mu=\|\mu\|_{\rm TV}+\kappa\sqrt{4\pi}\|F_0\mu\|_2\). If \(P=2\pi W(\mu)-D_p(\mu)>0\), put \(C_0=2\pi M_\mu+2\sqrt{4\pi}\sqrt{D_p(\mu)}\). Closing the mixed path by its chord gives the explicit bound
\[
  \kappa\|A_1-A_0\|_\infty\ \ge\
   \frac{2P}{J\big(C_0+\sqrt{C_0^2+16\pi P}\big)} .             \tag{4}
\]
Indeed the actual chord is at most \(\sqrt{4\pi}J\|x\|_\infty\), and the endpoint pairing in the work identity is at most \(M_\mu J\|x\|_\infty\). Apply the closed-curve area bound and \(L(\mu)\le\sqrt{D_p(\mu)}\), then solve the quadratic inequality. Reflection bounds the norm of this standing far-field discrepancy above by that of the original traveling-wave discrepancy. Thus (4) transfers to that one physical incidence and via the bounded interface factor to the Neumann-trace distance. [Endpoint-gap derivation](monotone-scattering-path.md#an-endpoint-gap-from-a-short-path)

A [bilinear test on the swept physical Neumann traces](swept-neumann-traces.md) supplies another choice of stationary test and an exact criterion for any path. At a [realized double resonance in each standing parity](double-ring-polar-receivers.md), two polar evaluations already detect those boundary moments.

The matched standing space being exactly two-dimensional at an exact double does not fix the signs of \(X,Y,XY-|C|^2\) for a general path. Establishing a failed test for some path, weight and parity for every nested pair would require a further geometric or PDE argument.

For the [long concentric interpolation](standing-path-long-shell.md), every weight and every linear combination in this pencil eventually passes the necessary test even though the two endpoint far fields differ. The same limitation holds for any fixed finite-dimensional augmentation of the atom by square-integrable incidences.
