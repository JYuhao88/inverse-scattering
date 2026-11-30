# Testing the two walls at a specified real frequency by positive resolvents

Let \(D_i\Subset D_o\) be bounded smooth sound-soft obstacles with connected exteriors in \(\mathbb R^3\). Write \(E_i=\mathbb R^3\setminus\overline D_i\), \(\Omega=D_o\setminus\overline D_i\), \(\Gamma=\partial D_o\), and \(\lambda=k^2>0\). The space \(\mathcal T_\lambda\) comprises all outer Neumann traces of complex Dirichlet shell modes at \(\lambda\), including zero. For one fixed incident plane wave use its actual outer total-field trace \(p=\partial_\nu u_o\), with \(\nu\) pointing out of \(D_o\). The [interface factorization](relative-factorization.md) identifies equality of the far fields with \(p\in\mathcal T_\lambda\). Here the two walls stay fixed and all frequencies in the physical experiment stay real and equal to \(k\).

## The range problem in the inner exterior

Let \(H\) be the nonnegative Dirichlet Laplacian on \(L^2(E_i)\) defined by its closed energy form with domain \(H^1_0(E_i)\). For \(p\in L^2(\Gamma)\) let \(q=\gamma^*p=p\,\delta_\Gamma\), where \(\gamma\) takes the trace on the embedded interface. The trace inequality puts \(q\) in the form dual. Set
\[
 T=(H+\lambda)^{-1},\qquad v=Tq,\qquad L=I-2\lambda T,\qquad B=I-L^2.
\]
The form resolvent maps \(q\) to \(H^1_0(E_i)\). On \(L^2\), \(L\) is self-adjoint with spectral coordinate \(x=(t-\lambda)/(t+\lambda)\in[-1,1]\), and \(0\le B\le I\). A vector \(\phi\in L^2(E_i)\) solves \(L\phi=v\) exactly when it solves \((H-\lambda)\phi=q\) in form sense. Indeed \(L\phi=v\) gives \(\phi=v+2\lambda T\phi\in H^1_0\), and applying \(H+\lambda\) as a form proves the claim.

Every such solution vanishes in the connected outer exterior. Outside a large ball its spherical harmonic coefficients are linear combinations of \(j_\ell(kr)\) and \(y_\ell(kr)\). Each nonzero combination has infinite radial \(L^2(r^2dr)\) norm by its sine and cosine asymptotics (valid for complex coefficients). Projecting the assumed \(L^2\) field forces each coefficient to vanish. Unique continuation extends vanishing to the full outer exterior. Thus \(\phi|_\Omega\) has zero traces on both walls. Integration by parts gives its outer derivative \(p\), since the shell-side normal derivative minus the exterior-side derivative is the delta density. Conversely zero extension of any matching shell mode gives such a solution. Applying the same exterior argument and unique continuation in all of \(E_i\) to the homogeneous problem gives \(\ker L=0\). Consequently a matching mode with prescribed trace is unique, regardless of the total dimension of the shell eigenspace. [Exterior Rellich derivation](rellich.md) · [Shell traces](shell-matching.md)

## A finite rejection criterion with a resonant shell

For \(N\ge1\) define
\[
 M_N(p)=\sum_{j=0}^{N-1}(B^jv,v).
\]
With \(\nu\) the \(L\)-spectral measure of \(v\), monotone convergence gives
\[
 M_N\uparrow\int_{[-1,1]}x^{-2}\,d\nu(x).
\]
There is no atom at zero since \(\ker L=0\). Finiteness is precisely the condition \(v\in\operatorname{ran} L\), by the measurable functional calculus for \(1/x\). At a match the limit equals the squared \(L^2(\Omega)\) norm of the matching eigenfunction. In fact \(M_N=\|\phi\|^2-(B^N\phi,\phi)\), by \(v=L\phi\) and telescoping the commuting operators.

Fix any \(\eta>0\). Let \(Kp\) be the shell Helmholtz solution with zero inner trace and outer impedance condition \((\partial_\nu-i\eta)Kp=p\). This problem defines a bounded \(K:L^2(\Gamma)\to L^2(\Omega)\), including at the Dirichlet eigenvalues. The homogeneous imaginary-part identity gives zero outer trace and then zero Cauchy data. Extension by zero across the outer wall and unique continuation in the connected inner exterior give uniqueness. The usual compact perturbation of the shifted coercive variational problem gives existence. At a match \(Kp\) equals the matching mode. Thus
\[
 \boxed{\quad p\notin\mathcal T_\lambda\quad\Longleftrightarrow\quad
           M_N(p)>\|Kp\|^2\ \text{for some finite }N.\quad}                    \tag{1}
\]
Any known finite upper bound on \(\|Kp\|^2\) may replace the right-hand threshold in (1). For iteration use \(y_0=v,\ y_{j+1}=4\lambda T(y_j-\lambda Ty_j)\) and accumulate \((y_j,v)\). Apart from the physical outer trace and the shell mass bound, (1) uses only modified Helmholtz solves at the same strictly negative energy. [Impedance solution operator](impedance-trace-distance.md) · [Explicit first-step example](yukawa-spherical-channel.md)

Let \(C_\lambda=\|T\gamma^*\|_{L^2(\Gamma)\to L^2(E_i)}\). The square root of \(M_N\) is a seminorm bounded by \(\sqrt N C_\lambda\|p\|_{L^2(\Gamma)}\). For any \(e\in\mathcal T_\lambda\) it is bounded by \(\|Ke\|\). Both triangle inequalities, then the infimum over \(e\), give
\[
 \operatorname{dist}_{L^2(\Gamma)}(p,\mathcal T_\lambda)
 \ge\frac{[\sqrt{M_N(p)}-\|Kp\|]_+}{\sqrt N C_\lambda+\|K\|}.                 \tag{2}
\]
The same calculation applies after polarization to several densities. In particular, any complex linear combination of the physical real and imaginary traces that fails the test excludes membership of the physical complex trace, because \(\mathcal T_\lambda\) is the complexification of the real trace space. Under reflection symmetry one can first project onto either parity. Dimension bounds alone control none of the strict inequalities in (1).

For continuous families on a compact parameter set, assume the finite-step quantities and mass caps are continuous under the chosen domain identifications. If every member fails to match, some common finite \(N\) detects the whole family. The open sets given by the strict inequalities in (1) cover it, and these sets increase with \(N\). For rigorous numerical rejection, enclose the two sides. For example, if \(\|\tilde v-v\|\le e_0\) and \(\|\tilde y_j-B\tilde y_{j-1}\|\le e_j\), with \(\tilde y_0=\tilde v\), contractivity gives \(\|\tilde y_j-y_j\|\le\sum_{l=0}^j e_l\). The error in a scalar summand is bounded by \(\|\tilde v\|\sum_{l=0}^j e_l+e_0\|v\|\).

[The spectral density and convergence rates](yukawa-iteration-rates.md) give \(M_N/\sqrt N\to\|u_i^\infty-u_o^\infty\|^2/(\sqrt\pi k)\) for the physical trace. An [accelerated polynomial test](yukawa-chebyshev-filter.md) gives linear growth with the polynomial degree. The [Lean operator identities](../InverseScattering/YukawaTraceIteration.lean) verify the finite telescope and scalar bounds. The domain, spectral-measure and impedance arguments above are paper proofs. Establishing that the physical trace of every admissible nested pair crosses the cap at some finite degree would prove fixed-frequency uniqueness in this class. That last assertion is open.
