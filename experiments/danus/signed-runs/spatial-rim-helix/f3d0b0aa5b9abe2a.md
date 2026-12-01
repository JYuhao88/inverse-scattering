---
fact_id: f3d0b0aa5b9abe2a
problem_id: single-wave-uniqueness
author: workspace_coordinator
predecessors: [b470ad99adf17865]
glossary_introduces: {}
external_refs: []
---

## statement
Let D1,D2 be nonempty bounded connected smooth sound-soft domains in R³ with connected exteriors. For k>0 and any incident unit direction d, use the Helmholtz total exp(ik d·x)+u^s, with zero Dirichlet wall trace and outgoing Sommerfeld condition. Full complex far field means the coefficient of exp(ikr)/r in the scattered field on all receiver directions. Suppose their walls meet along a smooth embedded unit-speed arc P(s) and, throughout the marked arc including the endpoints of any test subinterval, the transverse common exterior wedge belongs to the unbounded component of the common exterior. Fix a parallel orthonormal Bishop normal frame e1,e2, writing e_j'=-κ_j P'. In unchanged physical transverse coordinates X=P(s)+x e1(s)+y e2(s), x+i y=r exp(i θ), assume the two faces into the wedge have angles θ1=γ1(s) r⁴+O(r⁵) and θ2=π/2+γ2(s) r⁴+O(r⁵), with smooth remainders. If for some k,d the far fields match, then on each nondegenerate closed marked subinterval, for every nonzero real quadrature combination of the physical total there is a first transverse degree n, even and at least two, whose leading term is rⁿ A(s) sin(nθ), after multiplying the physical total by sqrt(q), q=1−κ1 x−κ2 y. This is the minimum order whose coefficient is nonzero somewhere in the subinterval interior. The nonzero real smooth amplitude solves (b A′)′+H A=6(n+1)(n+3)(γ2−γ1)A, with b=3κ1κ2 and H=(κ1²+κ2²)b/4+b″/4−κ1′κ2′/4. A version of the same conclusion holds on a closed rim with periodic frame and coefficients.

For a circular helix segment 0≤s≤π/(2τ) with curvature κ>0, torsion τ>0 and (κ1,κ2)=κ(cos τs,sin τs), let γ2−γ1=η b, with η real. Smooth amplitude solutions force (κ/τ)²/16−11/48=j(j+1)+3η(n+1)(n+3)/(2τ²) for some integer j≥0. At a selected n the real space of amplitudes is at most the one-dimensional Legendre mode P_j(cos(2τs)), using smooth arclength jets at both endpoints. If η=0 and κ/τ is rational, or if η/τ² is irrational and the pitch is arbitrary, the far fields differ for every k>0 and each single incident direction. These local helix hypotheses can be realized by bounded smooth obstacles with connected exteriors.

More generally, fix the framed curve and, for each real offset c, allow arbitrary smooth domains as above subject to γ2−γ1=g+c for a fixed smooth g. On a fixed interval with b=0 at both endpoints, or on a closed rim with periodic frame and all coefficients, at most countably many c admit any such matching experiment, allowing all positive k, all d, and all portions of the walls beyond the prescribed jets to vary. If b≥0 there and the prescribed defect difference has positive minimum with 90 times that minimum exceeding max H, no such match is possible.

## proof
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
Using \(\Delta(r^p\cos j\theta)=(p^2-j^2)r^{p-2}\cos j\theta\) gives particular ray values \(D=nL A/(12N_n)\) and \(-(-1)^{n/2}D\) after dividing by \(r^{n+4}\). The free cosine harmonic cancels when the second ray value is divided by \((-1)^{n/2}\) and the first is subtracted. The displacement of the leading term gives \(n(\gamma_2-\gamma_1)A\) in that difference. Thus (3) holds with no division by the amplitude. This is the unreflected two-ray calculation with the longitudinal differential operator retained. The analogous planar moving-frame calculation is previously signed fact b470ad99adf17865.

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

For any pitch, if \(\eta/\tau^2\) is irrational, (4) allows at most one \(n\): subtracting the equations at two different orders would give a rational value of \(3\eta/(2\tau^2)\). At the sole possible \(n\) both traveling quadratures have leading amplitudes in the same real line. A nonzero real combination cancels the leading term on the entire interval, yet still has finite boundary order and would require a new degree. Hence this fifth-order perturbation also gives separation at every single wave.

## A criterion on other arcs and a local realization

On any framed segment with \(b\) zero at both ends, or on a closed rim with periodic frame and coefficients, fix a smooth profile \(g(s)\) and prescribe \(\gamma_2-\gamma_1=g+c\). Only countably many constants \(c\) can permit a match, even when all \(k,d\) and all free portions of the walls are allowed to vary. For each fixed \(n\), two nonzero real smooth solutions at different offsets are orthogonal in \(L^2(ds)\) by multiplying (3) crosswise, subtracting, and integrating. The endpoint Wronskian term vanishes in either stated geometry. Separability allows only countably many offsets and there are countably many orders \(n\). This argument does not require a sign on \(b\). If instead \(b\ge0\) on such an interval, then strictly positive \(\gamma_2-\gamma_1\) with \(90\min(\gamma_2-\gamma_1)>\max H\) excludes all matches directly by integration of (3), since \(N_n\ge15\).

The helix hypotheses can occur on bounded smooth obstacles. Choose a narrow tubular coordinate neighborhood of a slightly longer embedded helix segment. In each transverse disk choose two smooth disk-shaped sections, one in \(y<0\) with a horizontal straight boundary through the origin and one in \(x<0\) with a vertical straight boundary there. The closed sections lie strictly inside a smaller transverse disk. Extrude each along the interval and round off the ends outside the marked segment to produce two smooth three-balls. Their common exterior contains the small positive quadrant along the arc. From that wedge go along \(x=y>0\) into the free outer annulus of the tube; the annulus connects past the rounded ends to the exterior of a closed tube, which is a three-ball with connected complement. This gives the required exposure. A smooth transverse deformation with cutoff, supported in the central disk and uniform along the marked interval, can prescribe an arbitrary fifth-order wall graph there: the graphs \(y=\gamma_1 x^5+O(x^6)\) and \(x=-\gamma_2 y^5+O(y^6)\) give (1). Shrinking the disk makes the changes small in \(C^1\), and the diagonal escape path persists. No assumption on the continuation of the rest of the intersection curve is needed. The regular-singular calculation leaves general walls with twisting tangent directions, and strict containment without a crossing, unresolved.


### Verification details for endpoints and global quantifiers

For two physical totals, Rellich applies to the scattered difference, which has zero far field and is outgoing on a containing exterior ball. Unique continuation extends the equality to the unbounded common component. At any marked wall point, smooth one-sided solutions have every derivative continuous to their own wall. Taking limits from the common wedge identifies their derivatives. This transfers both Dirichlet traces to one Taylor jet. A nonzero real linear combination of the total quadratures has nonzero real plane-wave sinusoid up to a decaying correction at infinity, hence cannot be zero on an exterior open set. Its lift is harmonic since \(\Delta v=-k^2v\), and applying the cited boundary expansion on the smooth product of the physical exterior with the new variable gives finite order. Multiplication by \(\sqrt q\) and use of the tube coordinates preserve full finite order. If the transverse coefficient functions vanished at every degree everywhere in the marked interval's interior, their tangential derivatives would vanish there as well, contradicting full finite order at an interior point. The same reasoning works on the entire closed curve, since coefficient functions are periodic in the given frame.

For the weighted spectral step let \(F(t)=A(t/(2\tau))\), \(\lambda=(f-6N_n\eta)/(4\tau^2)\) and \(p_j(t)=P_j(\cos t)\). Integration of \(-(\sin t F')'=\lambda\sin t F\) against \(p_j\) on \([h,\pi-h]\), followed by the corresponding integration of the Legendre equation against \(F\), yields \((\lambda-j(j+1))\int_0^\pi Fp_j\sin t\,dt=0\) on sending \(h\downarrow0\). The error terms are endpoint evaluations of \(\sin t(p_j F'-F p_j')\), which vanish since the two functions and derivatives in \(t\) are bounded. The function \(x\mapsto F(\arccos x)\) is square integrable on \([-1,1]\). The Legendre polynomials span all polynomials, dense in \(L^2([-1,1],dx)\). This establishes both existence of a spectral index and its one-dimensional coefficient space by completeness; continuity promotes equality almost everywhere to equality on the interior. There is no regularity premise on \(\arccos\)-composed derivatives at the endpoints. In the irrational case, every nonzero real quadrature combination has the same \(n\), so all lower coefficients are zero and taking \(A\) is a real linear map. A kernel element other than zero would have higher first degree, impossible. This injects the independent two-dimensional real space into a line.

For the countable shift fix \(n\) and set \(L A=(bA')'+(H-6N_n g)A\) on the very same interval or circle equipped with arclength measure. Any candidate offset \(c\) gives \(L A=6N_n c A\) for a smooth real nonzero \(A\) on it. If \(A_1,A_2\) correspond to unequal offsets, the crosswise identity between them and the vanishing endpoint Wronskian term give \(\int A_1 A_2=0\). This does not require choosing a selfadjoint domain for a possibly degenerate coefficient. Normalizing one solution for each offset would produce an orthonormal set in a fixed separable real \(L^2\), and so there are at most countably many offsets per \(n\). There are only countably many \(n\), regardless of how the global physical match might depend on \(k,d\) or the other wall patches. The strict positivity test follows from \(6N_n\ge90\) and the same vanishing endpoint term with \(A_1=A_2=A\).

For realization, one can work on a closed product tube over a slightly longer embedded helix arc than the marked interval. Choose planar \(C^\infty\) closed disks strictly inside a smaller normal coordinate disk, their interiors in \(\{y<0\}\) and \(\{x<0\}\), respectively, and their boundaries containing straight segments centered at \((0,0)\). Their products with a closed interval are balls with corners. Round only the product corners near the ends, staying inside the tube and away from the marked interval. The smooth solids are three-balls, so their exteriors are connected. In each marked section the positive diagonal bypasses both disks and reaches the free annulus. That annulus connects along the tube past the rounded ends, then to infinity in the complement of the enclosing three-ball. Fifth-order graph changes are small \(C^1\) cutoff deformations on the respective solids, preserve their topology, and keep the positive diagonal ray segment free, since their displaced heights are bounded by a constant times the fifth power of transverse distance. The required graphs \(y=\gamma_1(s)x^5\) and \(x=-\gamma_2(s)y^5\) can be chosen exactly near the origin, with smooth cutoffs in the extended arc and transverse coordinates. For the constant circular helix one may obtain the specified Bishop frame by rotating the Frenet normal and binormal by angle \(\tau s\), choosing \(e_1=\cos(\tau s)N-\sin(\tau s)B\) and \(e_2=\sin(\tau s)N+\cos(\tau s)B\). The required alignments therefore hold at the indicated marked points. [Rellich, Colton–Kress Lemma 2.2](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=8)
