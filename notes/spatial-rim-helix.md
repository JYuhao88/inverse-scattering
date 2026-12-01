# A nonplanar crossing segment that excludes a single-wave match

Let two bounded connected smooth sound-soft obstacles in three dimensions have connected exteriors. Suppose their walls meet along a smooth embedded arc \(\Gamma\), with the common exterior wedge belonging to the unbounded common exterior along the arc. Write \(P(s)\) for its unit-speed parametrization. Take a parallel normal frame \(e_1,e_2\) (Bishop frame), so \(T=P'\), \(e_j'=-\kappa_j T\) and \(T'=\kappa_1e_1+\kappa_2e_2\). In the transverse plane put \(x+iy=r e^{i\theta}\) for the displacement \(xe_1+ye_2\). Assume the two faces bounding the common wedge have angles
\[
  \theta_1=\gamma_1(s)r^4+O(r^5),\qquad
  \theta_2=\pi/2+\gamma_2(s)r^4+O(r^5)
  \tag{1}
\]
with smooth remainders. The tangent directions and lower transverse wall derivatives in (1) are hypotheses. In particular this frame does not twist about the tangent. The rest of the shapes and all higher derivatives of the sections are free.

**Helix example.** Suppose the marked arc contains the closed interval \(0\le s\le\pi/(2\tau)\) of a circular helix of curvature \(\kappa>0\) and torsion \(\tau>0\), and the frame in (1) has \((\kappa_1,\kappa_2)=\kappa(\cos\tau s,\sin\tau s)\). Suppose \(\gamma_1=\gamma_2\) on this interval. If \(\kappa/\tau\) is rational, every individual plane wave has different full complex far fields for these two obstacles, at every positive wavenumber. For a helix \((a\cos t,a\sin t,h t)\) this ratio is \(a/h\), with \(a,h>0\). A helix with \(a=h\) is one example. The two ends are interior points of the smooth exposed wall patches, with the curvature components aligned as specified. No matching over a second incident wave or over a band is used.

## The equation along a space curve

If the far fields agreed at some \(k,d\), Rellich and unique continuation would identify the two physical totals on the unbounded common exterior. Their one-sided spatial jets would agree at the rim and satisfy the two Dirichlet trace equations there. Each nonzero real combination of the two quadratures is nontrivial in the first connected exterior, by its incident phases at infinity, and has finite spatial order at each wall point. The latter follows by applying the harmonic boundary expansion to the lift \(e^{kt}v\) in one extra variable at the smooth first wall. [Kenig–Zhao, Theorem 1.1](https://arxiv.org/abs/2107.06324)

In the tube \(X=P(s)+xe_1(s)+ye_2(s)\), put \(q=1-\kappa_1 x-\kappa_2 y>0\) and \(v=\sqrt q\,u\) for a real quadrature \(u\). The metric is \(q^2 ds^2+dx^2+dy^2\). Conjugating the Helmholtz equation gives
\[
  \Delta_{x,y}v+\partial_s(q^{-2}\partial_s v)
   +\left[k^2+\frac{\kappa_1^2+\kappa_2^2}{4q^2}
      -\frac{q_{ss}}{2q^3}+\frac{5q_s^2}{4q^4}\right]v=0.
 \tag{2}
\]
This follows by expanding \(q^{-1}\partial_s(q^{-1}\partial_s u)\) and \(q^{-1}\sum_{j=x,y}\partial_j(q\partial_j u)\). Smooth Taylor jets suffice on the common wedge.

Take the smallest transverse degree \(n\) whose coefficient is nonzero somewhere on the interior of the interval under consideration. It exists since coefficients flat transversely along the entire interval would have zero tangential derivatives there too. All lower coefficient functions are zero on that interval, and the jets extend smoothly to its endpoints. The transverse equation and traces imply a leading term \(r^n A(s)\sin(n\theta)\) with even \(n\ge2\) and \(A\not\equiv0\). Set
\[
 b=3\kappa_1\kappa_2,\qquad
 H=\frac{|\kappa|^2 b}{4}+\frac{b''}{4}-\frac{\kappa_1'\kappa_2'}4,\qquad
 N_n=(n+1)(n+3).
\]
The necessary equation is
\[
              (bA')'+H A=6N_n(\gamma_2-\gamma_1)A.                 \tag{3}
\]
In particular the wavenumber drops out of this identity in the stated physical transverse coordinates.

To verify (3), the \(r^2\sin(2\theta)\) coefficient of \(q^{-2}\) is \(3\kappa_1\kappa_2\). The same coefficient of the scalar term in (2) is
\[
 |\kappa|^2b/4+
  3(\kappa_1''\kappa_2+\kappa_1\kappa_2'')/4+5\kappa_1'\kappa_2'/4=H .
\]
Let \(L A=(bA')'+HA\). The term of degree \(n+1\) is zero by harmonicity and the two ray values. At \(n+2\) the constant transverse coefficient of the longitudinal operator gives a particular solution proportional to \(r^{n+2}\sin(n\theta)\), plus a possible sine harmonic of degree \(n+2\). At \(n+4\), its image under the constant transverse operator and the radial and cosine parts of the quadratic operator still give sine angular terms vanishing on both rays after inversion of the planar Laplacian. The linear term acts on the zero degree-\(n+1\) coefficient. The contribution with nonzero ray values therefore comes only from the forcing
\[
  -\tfrac12 (L A)r^{n+2}\bigl(\cos((n-2)\theta)-\cos((n+2)\theta)\bigr).
\]
Using \(\Delta(r^p\cos j\theta)=(p^2-j^2)r^{p-2}\cos j\theta\) gives particular ray values \(D=nL A/(12N_n)\) and \(-(-1)^{n/2}D\) after dividing by \(r^{n+4}\). The free cosine harmonic cancels when the second ray value is divided by \((-1)^{n/2}\) and the first is subtracted. The displacement of the leading term gives \(n(\gamma_2-\gamma_1)A\) in that difference. Thus (3) holds with no division by the amplitude. This is the unreflected two-ray calculation with the longitudinal differential operator retained. [Scalar recurrence](orthogonal-quartic-fourth-resonance.md#first-resonance-without-reflected-section-jets) · [Planar moving-frame calculation](planar-rim-amplitude.md)

## A pitch condition from two regular ends

On the marked helix, \(b=(3\kappa^2/2)\sin(2\tau s)\) is positive inside and zero at both ends. Also \(b''=-4\tau^2 b,\ \kappa_1'\kappa_2'=-\tau^2 b/3\), so \(H=f b\) for \(f=\kappa^2/4-11\tau^2/12\). More generally than equal \(\gamma_j\), prescribe \(\gamma_2-\gamma_1=\eta b\) with a real constant \(\eta\). Equation (3) gives
\[
       -(bA')'=(f-6N_n\eta)bA .
\]
In \(t=2\tau s\) the weight is \(\sin t\), \(0\le t\le\pi\). The smoothness of \(A\) as a function of \(s\) bounds it and its derivative at both ends. The Legendre polynomials \(P_j(\cos t)\) solve \(-(\sin t\,P')'=j(j+1)\sin t\,P\), with prime here denoting the derivative in \(t\). Testing against each of them and integrating twice gives zero boundary terms, since the weight vanishes. They span a dense space for \(L^2(\sin t\,dt)\) by the change of variable \(\cos t\) and polynomial density. Thus a nonzero solution requires
\[
 \frac{(\kappa/\tau)^2}{16}-\frac{11}{48}
              = j(j+1)+\frac{3\eta}{2\tau^2}N_n,\qquad j\in\mathbb N_0 .
 \tag{4}
\]
For a selected \(n\) the admissible real amplitude space is at most the line spanned by \(P_j(\cos 2\tau s)\), by the same orthogonality argument. This computation uses physical smoothness at both marked points, without assuming smoothness in the variable \(\cos t\). [Legendre differential equation](https://dlmf.nist.gov/14.2.E1)

For \(\eta=0\) this gives \((3\kappa/\tau)^2=33+144j(j+1)\). A rational number whose square is an integer is an integer, but the right side is \(6\bmod 9\), which is not an integer square modulo nine. This proves the rational-pitch assertion. More generally if the arithmetic fails for every nonnegative \(j\), one nonzero quadrature already rules out matching.

For any pitch, if \(\eta/\tau^2\) is irrational, (4) allows at most one \(n\): subtracting the equations at two different orders would give a rational value of \(3\eta/(2\tau^2)\). At the sole possible \(n\) both traveling quadratures have leading amplitudes in the same real line. A nonzero real combination cancels the leading term on the entire interval, yet still has finite boundary order and would require a new degree. Hence this fifth-order perturbation also gives separation at every single wave. [Lean arithmetic](../InverseScattering/HelicalRimResonance.lean)

## A criterion on other arcs and a local realization

On any framed segment with \(b\) zero at both ends, or on a closed rim with periodic frame and coefficients, fix a smooth profile \(g(s)\) and prescribe \(\gamma_2-\gamma_1=g+c\). Only countably many constants \(c\) can permit a match, even when all \(k,d\) and all free portions of the walls are allowed to vary. For each fixed \(n\), two nonzero real smooth solutions at different offsets are orthogonal in \(L^2(ds)\) by multiplying (3) crosswise, subtracting, and integrating. The endpoint Wronskian term vanishes in either stated geometry. Separability allows only countably many offsets and there are countably many orders \(n\). This argument does not require a sign on \(b\). If instead \(b\ge0\) on such an interval, then strictly positive \(\gamma_2-\gamma_1\) with \(90\min(\gamma_2-\gamma_1)>\max H\) excludes all matches directly by integration of (3), since \(N_n\ge15\).

The helix hypotheses can occur on bounded smooth obstacles. Choose a narrow tubular coordinate neighborhood of a slightly longer embedded helix segment. In each transverse disk choose two smooth disk-shaped sections, one in \(y<0\) with a horizontal straight boundary through the origin and one in \(x<0\) with a vertical straight boundary there. The closed sections lie strictly inside a smaller transverse disk. Extrude each along the interval and round off the ends outside the marked segment to produce two smooth three-balls. Their common exterior contains the small positive quadrant along the arc. From that wedge go along \(x=y>0\) into the free outer annulus of the tube; the annulus connects past the rounded ends to the exterior of a closed tube, which is a three-ball with connected complement. This gives the required exposure. A smooth transverse deformation with cutoff, supported in the central disk and uniform along the marked interval, can prescribe an arbitrary fifth-order wall graph there: the graphs \(y=\gamma_1 x^5+O(x^6)\) and \(x=-\gamma_2 y^5+O(y^6)\) give (1). Shrinking the disk makes the changes small in \(C^1\), and the diagonal escape path persists. No assumption on the continuation of the rest of the intersection curve is needed. The regular-singular calculation leaves general walls with twisting tangent directions, and strict containment without a crossing, unresolved.

The [native review](../experiments/danus/signed-runs/spatial-rim-helix/receipt.json) records the hypotheses and the paper derivation. The [twisting-rim test](twisting-rim-period.md) treats rotating wall directions on a closed orthogonal crossing.
