# From equal far fields to a shell mode with prescribed outer trace

Fix one unit direction \(d\) and one wavenumber \(k>0\). Let \(D_i,D_o\) be open sound-soft obstacles with \(\overline{D_i}\subset D_o\), connected exteriors, and nonempty shell \(\Omega=D_o\setminus\overline{D_i}\). The exterior of \(D_o\) contains the complement of a ball. Write \(\Gamma=\partial D_o\) and choose the normal \(\nu\) pointing out of \(D_o\).

## The physical field realizes the mode

1. Let \(u_j=e^{ikd\cdot x}+s_j\) be the two total fields. Equality of the far-field amplitudes of \(s_i\) and \(s_o\) gives zero far-field amplitude of \(u_i-u_o\) on the exterior tail. The difference solves the homogeneous Helmholtz equation on the common exterior. Rellich uniqueness and continuation give \(u_i=u_o\) there. [Lean theorem for common incidence](../InverseScattering/ShellMatching.lean)
2. On \(\partial D_i\), the inner total field has zero Dirichlet data. On \(\Gamma\), the same field is smooth across the interface by strict nesting, and its exterior limit agrees with the zero boundary value of \(u_o\). The frontier of the shell is contained in the union of the two obstacle frontiers. Thus \(u_i|_{\Omega}\) is continuous up to the boundary, vanishes there, and satisfies \(-\Delta u_i=k^2 u_i\) in \(\Omega\).
3. If the restriction vanished identically, the classical unique continuation theorem would extend the zero to the inner exterior. Along any fixed ray to infinity the scattered part tends to zero and the incident part has modulus one. This proves nontriviality without a spectral assumption. [Plane-wave nontriviality](../InverseScattering/PlaneWaveExterior.lean)
4. At \(x\in\Gamma\) set \(p(t)=x+t\nu(x)\). For small positive \(t\) this ray lies in the common exterior. For small negative \(t\) it lies in the shell. A regular local defining function \(\rho\) for the outer boundary, positive in the exterior, gives both facts when \(D\rho(x)[\nu(x)]>0\). The two functions agree on the positive segment and at its endpoint. Differentiability of \(u_i\) across \(x\) then gives
   \[
   (u_o\circ p)'(0^+)= D u_i(x)[\nu(x)]=(u_i\circ p)'(0^-).
   \]
   In particular, the signs in these derivatives use the same orientation. The Lean theorem accepts a transverse direction with the stated ray-side properties, which applies to the outward unit normal of a smooth obstacle. [One-sided calculus](../InverseScattering/NormalTrace.lean) · [End-to-end theorem](../InverseScattering/ShellMatching.lean)

These steps prove a necessary condition on the actual exterior trace. The implementation uses classical solutions and pointwise one-sided derivatives. The weak gluing converse and the identification with the compact Dirichlet resolvent remain separate formal obligations. [Lean roadmap](lean-roadmap.md)

## Four physical real modes from the same measurement

For a bounded nonempty inner obstacle and a reflection preserving both obstacles and reversing the incident direction, set $E=(u+u\circ S)/2$ and $O=(u-u\circ S)/(2i)$. Their incident waves are real. If $a\operatorname{Re}E+b\operatorname{Im}E$ vanished on a nonempty open shell patch, unique continuation would propagate the relation through the inner exterior. Along a ray on which the cosine incidence returns to one the scattered field tends to zero, forcing $a=0$. If $b$ were nonzero the scattered field would be real throughout the exterior. The outgoing far-field expansion then forces zero amplitude, so Rellich forces zero scattering. A bounded open obstacle has a boundary point at a height where the standing incident wave is nonzero, contradicting the Dirichlet condition. The sine sector has the same argument with a different ray sequence. Reflection separates dependence between the two sectors.

In Lean the theorem yields the actual functions $\operatorname{Re}E,\operatorname{Im}E,\operatorname{Re}O,\operatorname{Im}O$ and their linear independence after restriction to the shell. Each solves the real Helmholtz equation there, extends continuously with zero boundary data, and has the same one-sided derivative as its corresponding exterior component on the outer wall. The theorem takes a single matched plane-wave pair, strict nesting, an open connected exterior containing a far zone, mirror geometry, boundary access and the two ray-side conditions for the normal. The incident equation, reflected fields, independence and Neumann matches are derived. [Plane-wave equation](../InverseScattering/PlaneWaveEquation.lean) · [Physical standing fields](../InverseScattering/MirrorStanding.lean) · [Matched classical shell modes](../InverseScattering/MirrorShellModes.lean)

The four matched normal traces are also linearly independent after restriction to any regular, nonempty open patch of the outer wall. A linear dependence would give a real Helmholtz combination with zero Dirichlet and Neumann data there. Differentiating the zero gradient along wall curves kills all tangential Hessian entries. The PDE kills the remaining normal entry. Extension by zero across the patch is then twice continuously differentiable, and interior unique continuation propagates zero into the inner exterior, contradicting the four-mode independence. [Wall derivatives](../InverseScattering/WallCauchyJets.lean) · [Zero extension and continuation](../InverseScattering/CauchyPaste.lean) · [Independence of the outer Neumann traces](../InverseScattering/CauchyWallTrace.lean)

The same physical hypotheses imply that there are four distinct sampling points in every such patch at which the four normal traces form an invertible real matrix. This follows by selecting a basis among the point evaluations of the four-dimensional space. The points depend on the fields and patch. A nonzero determinant measures independence of these four fields. A mismatch certificate uses a prescribed exterior trace together with a full basis of the candidate shell trace space, as described below. [Finite evaluation theorem](../InverseScattering/PointEvaluationMatrix.lean) · [Four physical Neumann observations](../InverseScattering/WallPointProbe.lean)

## A finite certificate at arbitrary multiplicity

Let \(T\) be the complex vector space of attainable classical shell traces on \(\Gamma\), including the zero solution. For a reflection \(S\) preserving the shell, interface, and normal, pullback preserves \(T\). Write \(g\) for the prescribed complex exterior trace. It belongs to \(T\) precisely when \(g+g\circ S\) belongs to the even sector and \(g-g\circ S\) belongs to the odd sector. Under axial incidence and reflection in the equatorial plane, the incident waves of those combinations are \(2\cos(kz)\) and \(2i\sin(kz)\), respectively. [Shell trace space](../InverseScattering/ShellTraceSpace.lean) · [Mirror-sector theorem](../InverseScattering/ShellParity.lean)

For any finite-dimensional space of pointwise traces \(T_0\) of dimension \(m\), a prescribed function \(q\) lies outside \(T_0\) exactly when some boundary points \(x_1,\ldots,x_s\), with \(s\le m+1\), and weights \(c_1,\ldots,c_s\) satisfy
\[
\sum_{j=1}^s c_jt(x_j)=0\quad(t\in T_0),\qquad
\sum_{j=1}^s c_j q(x_j)=1.
\]
To see completeness, evaluate \((t,b)\in T_0\times\mathbb C\) using the functionals \(t(x)+bq(x)\). If all evaluations vanish and \(q\notin T_0\), then \(b=0\). Thus the functional \((t,b)\mapsto b\) lies in their span and can be expressed in a basis of at most \(m+1\) evaluations. This applies to either parity at resonance. The sufficiency of any supplied certificate for mismatch requires no dimension bound. Point evaluations here use classical boundary functions. [Lean certificate](../InverseScattering/PointTraceWitness.lean)

For a two-dimensional sector with basis \(t_1,t_2\), three points suffice. A nonzero determinant with sampled columns \(t_1,t_2,q\) certifies failure of matching. For multiplicity above two, a complete basis of the relevant trace space is needed in this test. Showing that at least one sector has such a witness for **every** physical axial pair is the outstanding step. [Boundary witness formulation](trace-witness.md)

On a connected analytic outer wall, the [meridional ordinary differential equation](meridian-trace-ode.md) tests the entire boundary using one regular arc. For an exactly two-dimensional sector a nonzero second-derivative determinant at one point rules out a match, with symmetry-adjusted versions for poles and the equator. [Local Lean obstruction](../InverseScattering/TraceODEWitness.lean)

## Global restrictions on a possible match

The inner scattered field is uniformly \(O(r^{-1})\). In Lean, boundedness of the far-field amplitude follows from uniform convergence and continuity on one compact sphere. Consequently there is an inner-field-dependent radius beyond which the total field has modulus at least \(1/2\). An accessible point of the proposed outer boundary beyond this radius excludes equality. [Far-zone proof](../InverseScattering/FarZone.lean)

The outer boundary must also be real analytic at every point when it is smooth. In the mirror-symmetric axial problem, the two odd eigenfunctions impose lower bounds on shell volume and circumscribing radius. The derivations and the scope of these paper results are in the [boundary and size notes](analytic-boundary.md).
