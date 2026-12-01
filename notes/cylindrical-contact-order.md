# Radial-contact order for axial Helmholtz data

A smooth common zero wall can have arbitrarily flat isolated radial contact, even with a nonzero transverse field derivative. The local Helmholtz equation and mirror parity permit this at every positive wavenumber. For fixed physical cylindrical Fourier data one can instead bound the contact order in terms of the measured majorant, its clearance from the test cylinder, and an axial height bound. This gives a jet limit for the radial flatness check in the [farthest-wall test](cylindrical-farthest-contacts.md).

## Equal finite jets with different radial contacts

Fix \(k,R>0\), an integer \(N\ge1\), and consider the axisymmetric meridional operator
\[
            L=\partial_\rho^2+\rho^{-1}\partial_\rho+\partial_z^2+k^2.
\]
Both graphs \(\rho=b_\pm(z)=R\pm z^{2N}\) are analytic and noncharacteristic near \((R,0)\). Prescribe Dirichlet trace zero and \(\partial_\rho U_\pm=1+iz^2\) on each graph. The radial derivative transverse to each graph completes the analytic Cauchy data, so Cauchy–Kowalevski gives complex analytic solutions of \(LU_\pm=0\) there. Both are even in \(z\) by uniqueness of the analytic Cauchy problem. Their two real quadratures are independent because the trace profiles \(1,z^2\) are independent. The regular real nodal branch is precisely the prescribed graph by the implicit function theorem. In one case it has a strict radial maximum, and in the other it has a strict radial minimum. [Kowalevsky's analytic Cauchy theorem](https://doi.org/10.1515/crll.1875.80.1)

On the cylinder \(\rho=R\) the two Dirichlet traces differ by \(O(z^{2N})\), by Taylor expansion from their graphs. Their radial derivative traces also differ by \(O(z^{2N})\), since those traces are equal on the graphs before shifting them. If \(W=U_+-U_-\) and \(w_j(z)=\partial_\rho^jW(R,z)\), differentiation of \(LW=0\) expresses \(w_{j+2}\) as \(-w_j''-k^2 w_j\) plus a constant-coefficient linear combination of \(w_1,\ldots,w_{j+1}\). It follows by induction that \(w_j=O(z^{2N-j})\) for \(0\le j\le 2N\). Thus the two fields have identical full jets of every total order less than \(2N\), including the conditions \(U=U_z=0\). The same construction can use \(1+iz\) for a profile without reflection parity. It can also use four separate real solutions with even profiles \(1,z^2\) and odd profiles \(z,z^3\). These are independent and realize the same jet ambiguity for a pair of complex standing fields.

Even at contact order two, whether the two quadratures share the real nodal arc can require arbitrarily high-order data. Start from the solution \(U\) above on \(\rho=b_-(z)\). Add \(iV\), where \(V\) is the real analytic solution with Dirichlet trace \(z^M\) and radial derivative zero on this graph. In coordinates \(s=\rho-b_-(z)\), its full jet below order \(M\) vanishes, by the noncharacteristic Cauchy recursion. For example, if \(v_j(z)=\partial_s^jV(0,z)\), the flattened equation determines \(v_{j+2}\) from \(v_j''\), \(v_{j+1}'\) and lower derivatives with analytic coefficients, yielding \(v_j=O(z^{M-j})\). Keeping \(M\) even preserves even parity. The real part has exactly the original graph as its local zero set, but the imaginary part of \(U+iV\) vanishes on it only at the marked point. These tests concern local germs. The outgoing condition for a prescribed incident wave and a second compact nodal wall impose further global requirements.

## Physical walls with arbitrarily high contact order

The actual sound-soft solids
\[
            \frac{\rho^2}{R^2}+\left(\frac z\ell\right)^{2N}<1,
            \qquad \ell>0,
\]
have smooth compact connected analytic boundaries, connected exteriors, and an isolated equatorial radial maximum. Near the equator their graph is
\[
             b(z)=R-\frac{R}{2\ell^{2N}}z^{2N}+O(z^{4N}).
\]
At \(k=0\) the total solves the exterior Laplace equation, is zero on the obstacle and tends to one. The Hopf lemma makes its outward radial derivative strictly positive at the equator. For the physical traveling incidence this derivative depends analytically on real \(k\), including continuously at zero, by the pulled-back acoustic Dirichlet-to-Neumann theorem applied to \(-e^{ikz}\) and addition of the incident derivative. Thus its real part is nonzero for positive \(k\) outside a discrete exceptional set. This includes possible choices with \(kR>j_{0,1}\); scaling yields examples at any one prescribed positive wavenumber if the dimensions may vary. The reflection-even standing field has exactly the same radial derivative on the equator, by averaging the traveling total with its mirror. For either of these fields,
\[
 U(R,z)=(R-b(z))\int_0^1 U_\rho(b(z)+\theta(R-b(z)),z)\,d\theta
]
has vanishing order exactly \(2N\) at a frequency with nonzero radial derivative. This uses actual one-sided regularity up to the wall. These examples concern the boundary of one physical realization. They do not produce a second obstacle with the same data. [Dalla Riva, Luzzini and Musolino, Theorem 4.3 and Corollary 4.4](https://arxiv.org/abs/2110.05393)


These physical contacts can also lie above a radius at which the cylindrical absolute majorant is finite. Analytic elliptic boundary regularity extends the zero-Dirichlet total field through the analytic wall into a collar. The local extensions agree there by uniqueness of analytic continuation, using a sufficiently thin normal collar. Subtract the incident wave and multiply this extended scattered field by a smooth cutoff that is zero in a smaller homothetic solid and one outside a slightly larger homothetic solid, both offset surfaces lying strictly inside the original wall and in its collar. The extended scattered field with the cutoff is outgoing and solves Helmholtz with a compact smooth volume source supported in that transition, hence has its usual outgoing Green representation. Its maximal source radius is strictly below \(R\). For any \(t\) between that source radius and \(R\), the propagating integral is finite by the grazing logarithm; the evanescent tail is integrable by the positive radial clearance and the \(K_0\) exponential bound. This establishes continuation of the actual physical data below the marked radius. The argument does not prescribe the size of the continuation collar. [Analytic elliptic regularity up to an analytic boundary, Morrey and Nirenberg](https://doi.org/10.1002/cpa.3160100204)

## A data-dependent upper bound

Return to the traveling cylindrical Fourier formula in the [farthest-wall test](cylindrical-farthest-contacts.md) and suppose its unweighted majorant at \(t>0\) is finite, say \(M_1(t)\). Fix \(a>0\). For each fixed real radius \(R\ge t+a\), the vertical trace \(z\mapsto U(R,z)\) is holomorphic on \(|\operatorname{Im}z|<a\) and bounded there by
\[
                    B=e^{ka}(1+M_1(t)).
\]
Indeed the propagating factor \(|e^{i\xi z}|\) is at most \(e^{ka}\). On the evanescent part \(|\xi|\le k+\gamma\), and the positive integral for \(K_0\) yields \(K_0(R\gamma)\le e^{-(R-t)\gamma}K_0(t\gamma)\). The same integrable majorant works throughout the strip. Compact substrips have additional exponential slack for differentiating. [Positive integral for \(K_0\)](https://dlmf.nist.gov/10.32.E9)

For contacts with \(|z_0|\le H\), choose a common axial reference height \(Z>H\) at which \(|U(R,Z)|\ge1/2\) for all \(R\ge t+a\). Such heights exist. The spectral integrands of the scattered field form a compact family in \(L^1(d\xi)\) as \(R\in[t+a,\infty]\), extending continuously at \(R=\infty\) by zero. This follows from the real radial monotonicity of the Hankel modulus and dominated convergence. Finite approximation of the compact family by an \(L^1\) net makes the Riemann–Lebesgue limit uniform, while the traveling incident wave has unit modulus on the real axis. When a bound on the height of one physical realization and its far-zone constant are known, its large-height estimate offers another choice of \(Z\). [Radial Hankel modulus monotonicity](https://dlmf.nist.gov/10.9.E30)

If the vertical trace has a zero of multiplicity \(m\) at \(z_0\), use the conformal map \(w=\tanh(\pi(z-z_0)/(4a))\) from that strip to the unit disk. The bounded holomorphic trace in disk coordinates is divisible by \(w^m\). Applying maximum modulus on disks of radius increasing to one bounds the quotient by \(B\). Evaluation at \(Z\) gives the uniform bound
\[
   m\le
    \frac{\log(2B)}
    {-\log\!\left(\tanh\left(\frac{\pi(Z+H)}{4a}\right)\right)} .
\]
Any radial graph through the contact on which the total field vanishes has radial-contact order at most \(m\), since factoring along its transverse segment gives the factor \(R-b(z)\) in the vertical trace. The bound applies even if the two quadratures have vanishing radial derivatives at the marked point. The same proof applies to either physical standing incidence using an axial antinode for \(Z\), or to a real quadrature with nonzero incident part using its holomorphic Schwarz symmetrization. This bounds the order of the radial contact only. To confirm a shared nodal branch, one still needs to establish equality of the two quadratures along that branch, or use other global information.
