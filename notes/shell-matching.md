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

## A finite certificate at arbitrary multiplicity

Let \(T\) be the complex vector space of attainable classical shell traces on \(\Gamma\), including the zero solution. For a reflection \(S\) preserving the shell, interface, and normal, pullback preserves \(T\). Write \(g\) for the prescribed complex exterior trace. It belongs to \(T\) precisely when \(g+g\circ S\) belongs to the even sector and \(g-g\circ S\) belongs to the odd sector. Under axial incidence and reflection in the equatorial plane, the incident waves of those combinations are \(2\cos(kz)\) and \(2i\sin(kz)\), respectively. [Shell trace space](../InverseScattering/ShellTraceSpace.lean) · [Mirror-sector theorem](../InverseScattering/ShellParity.lean)

For any finite-dimensional space of pointwise traces \(T_0\) of dimension \(m\), a prescribed function \(q\) lies outside \(T_0\) exactly when some boundary points \(x_1,\ldots,x_s\), with \(s\le m+1\), and weights \(c_1,\ldots,c_s\) satisfy
\[
\sum_{j=1}^s c_jt(x_j)=0\quad(t\in T_0),\qquad
\sum_{j=1}^s c_j q(x_j)=1.
\]
To see completeness, evaluate \((t,b)\in T_0\times\mathbb C\) using the functionals \(t(x)+bq(x)\). If all evaluations vanish and \(q\notin T_0\), then \(b=0\). Thus the functional \((t,b)\mapsto b\) lies in their span and can be expressed in a basis of at most \(m+1\) evaluations. This applies to either parity at resonance. The sufficiency of any supplied certificate for mismatch requires no dimension bound. Point evaluations here use classical boundary functions. [Lean certificate](../InverseScattering/PointTraceWitness.lean)

For a two-dimensional sector with basis \(t_1,t_2\), three points suffice. A nonzero determinant with sampled columns \(t_1,t_2,q\) certifies failure of matching. For multiplicity above two, a complete basis of the relevant trace space is needed in this test. Showing that at least one sector has such a witness for **every** physical axial pair is the outstanding step. [Boundary witness formulation](trace-witness.md)

## Global restrictions on a possible match

The inner scattered field is uniformly \(O(r^{-1})\). In Lean, boundedness of the far-field amplitude follows from uniform convergence and continuity on one compact sphere. Consequently there is an inner-field-dependent radius beyond which the total field has modulus at least \(1/2\). An accessible point of the proposed outer boundary beyond this radius excludes equality. [Far-zone proof](../InverseScattering/FarZone.lean)

The outer boundary must also be real analytic at every point when it is smooth. In the mirror-symmetric axial problem, the two odd eigenfunctions impose lower bounds on shell volume and circumscribing radius. The derivations and the scope of these paper results are in the [boundary and size notes](analytic-boundary.md).
