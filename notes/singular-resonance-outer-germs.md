# Analytic outer-germ constraints at singular resonant matches

Fix \(k>0\), the axial plane wave \(e^{ikz}\), and a hypothetical match between smooth strictly nested coaxial, equatorially symmetric obstacles \(D\Subset O\) with connected boundaries and connected exteriors. Work in symmetric normal-graph charts around the pair. No rank assumption enters for the map of shell spectral multiplicities. In particular the results apply when the physical even and odd trace planes exhaust the two shell eigentrace spaces and the six fixed-frequency spectral constraints have singular derivative.

Two constraints follow from continuation of the **physical inner field**. Any first-order stationary motion of the pair has an analytically controlled outer velocity. At the nonlinear level, on a fixed marked patch all nearby matched outer graphs are bounded on a single complex meridian disk. Thus specific analytic outer perturbations tending to zero in the smooth topology cannot be compensated by any nearby inner shape.

## The linearized outer velocity

The common inner total field \(u_D\) is analytic on an ambient neighborhood of \(\Gamma=\partial O\), since the walls are strictly separated. It is nonzero by its incident wave at infinity and vanishes on \(\Gamma\) by Rellich and continuity. Malgrange's smooth analytic-graph theorem makes \(\Gamma\) analytic, including at singular zeros. The same argument applies to each nearby actual smooth matched outer wall. [Analyticity on the outer wall](analytic-boundary.md)

For a differentiable shape path with inner and outer real normal speeds \(h_i,h_o\), write \(\dot u_i,\dot u_o\) for the fixed-point Euler derivatives. At fixed frequency and incidence they solve homogeneous Helmholtz, are outgoing, and have Dirichlet data \(-h_j\partial_{\nu_j}u_j\) on their own walls. If the derivative of the complete far-field difference is zero, Rellich identifies them in the outer exterior. Hence, with the common physical Neumann trace \(g=\partial_\nu u_D|_\Gamma\),
\[
                    \dot u_i|_\Gamma=-h_o\,g .                     \tag{1}
\]
Here \(\dot u_i\) is analytic across \(\Gamma\); the smooth boundary normal and \(g\) are analytic there as well. The complex function \(g\) is nonzero on a dense subset of each open patch, since vanishing on an open patch would give zero Cauchy data for the total field. [Euler derivative and first-order matching](shape-matching.md#one-moving-boundary-at-fixed-frequency-and-incidence)

In an analytic meridian coordinate \(s\), (1) expresses \(h_o\) as a quotient of two holomorphic germs. At a real zero \(s_*\) of the denominator of order \(j\), smoothness of \(h_o\) forces the numerator to vanish to order at least \(j\). Division thus gives a holomorphic germ at \(s_*\) too. Near an axis pole the wall is an analytic graph \(z=z_*+f(x_1^2+x_2^2)\), since its normal is vertical by rotation symmetry. Use a signed horizontal meridian coordinate there. Its even analytic quotient is a convergent power series in the square of that coordinate and defines an analytic function on the whole wall chart. This proves that \(h_o\) is real analytic on \(\Gamma\).

There is a uniform linear estimate in these charts. On any fixed smaller separated complex neighborhood of \(\Gamma\), the inner Euler derivative obeys a supremum bound by \(C\|h_i\|_{C^{m,\alpha}}\), for a fixed sufficiently smooth boundary norm. Indeed its layer density is bounded by the inner combined-field inverse applied to \(-h_i\partial_{\nu_i}u_D\), and the kernel is holomorphic and uniformly bounded in the target variable by wall separation. In each fixed one-dimensional complex chart, divide by the fixed factors of \(g\) at its real zero if necessary. After shrinking to disks containing no other zeros, the maximum modulus principle applied to the quotient bounds its supremum by a constant times the numerator supremum on the outer circle. A finite chart cover gives common chart radii and bounds \(C_j\|h_i\|_{C^{m,\alpha}}\) on the \(j\)-th derivatives of \(h_o\) for each \(j\), with factorial growth bounds from Cauchy estimates. In particular a nonzero compensating outer speed cannot be supported away from an open patch.

A direct argument handles stationary paths retaining an open outer patch. If \(h_o=0\) on any nonempty open patch, (1) makes the analytic trace of \(\dot u_i\) vanish on all of connected \(\Gamma\). Exterior Dirichlet uniqueness and continuation then give \(\dot u_i=0\) in the connected inner exterior. Its inner Dirichlet trace and the dense nonzero set of \(\partial_{\nu_i}u_D\) force \(h_i=0\). Equation (1) gives \(h_o=0\) on \(\Gamma\). Thus every nonzero outer velocity supported on a proper patch, even with an arbitrary inner velocity, separates to first order. This constraint remains true for localized velocities in the kernel of all finite first-order spectral constraints. [Analytic product and localized speed in Lean](../InverseScattering/LocalizedOuterSpeed.lean)

The finite analogue follows at once for wall motions leaving a shared open patch. If a nearby pair matches, its outer boundary is analytic by the same smooth analytic-graph theorem. It shares an open analytic wall germ with \(\Gamma\), and two connected compact analytic embedded boundaries with a shared open germ coincide. Indeed, the points where the germs coincide form an open subset of each wall. At a limit point, both walls have the same tangent plane and are locally analytic graphs on it. The graphs agree on an open subset and therefore throughout the local chart. Thus a nontrivial finite outer bump leaving an open patch fixed cannot be compensated by nearby inner motion.

## A uniform complex disk for nearby matched outer graphs

Choose an off-axis, off-equator point \(p\) of \(\Gamma\) where \(g(p)\ne0\). Write a real-analytic meridian parametrization \(\gamma(s)\) with its real-analytic normal \(\nu(s)\), and use \(X(s,t)=\gamma(s)+t\nu(s)\). Take a positive product disk in complex \((s,t)\) about the marked point. Shrink it so that the image of \(X\) has a complex tube of positive clearance from the real inner wall, uniformly for all inner normal graphs in a fixed small \(C^{m,\alpha}\) neighborhood. More explicitly, the squared distances \((X-y)\cdot(X-y)\) to all real inner sources there have positive real part, since the complex displacement from a separated real patch can be made smaller than a fixed fraction of its real clearance. The square root on that half-plane gives a single holomorphic branch for every inner layer kernel. The densities are uniformly bounded and vary continuously by the fixed-chart combined-field inverse. Thus \(u_{D'}(X(s,t))\) is holomorphic and varies locally uniformly with nearby \(D'\). [Fixed-chart combined-field dependence, Dalla Riva–Luzzini–Musolino, §3 and Theorem 4.1](https://arxiv.org/pdf/2110.05393#page=10)

Choose a complex phase so that \(a=\partial_t\operatorname{Re}(e^{-i\phi}u_D(X))(p,0)>0\). Let \(F_{D'}\) be the holomorphic extension of this phase-rotated real part, formed by averaging \(e^{-i\phi}u_{D'}(X(s,t))\) and its Schwarz conjugate in \((s,t)\). At the reference shape \(F_D(s,0)=0\). On smaller fixed disks \(|s-s_*|<r,\ |t|\le b\), continuity and shrinking the graph neighborhood give
\[
              |\partial_t F_{D'}-a|\le a/4,\qquad
              |F_{D'}(s,0)|\le ab/4 .
\]
For each \(s\), the map \(t\mapsto t-F_{D'}(s,t)/a\) is a contraction of the closed disk \(|t|\le b\) into itself. Iteration from zero converges locally uniformly in \(s\), giving a unique holomorphic root \(h_{D'}(s)\) there with \(|h_{D'}|\le b\). It is real on the real axis by conjugation symmetry. The same contraction estimate bounds the difference of two such graphs by a constant times the uniform difference of the two holomorphic fields on the fixed product disk.

In any nearby actual match the outer graph obeys the preceding zero equation, so its local graph is precisely \(h_{D'}\). This has two consequences.

* At most one nearby matched outer obstacle can correspond to a given nearby inner obstacle. Two candidates would have the same analytic germ on the marked patch. Their connected compact analytic boundaries then coincide by analytic continuation of local graphs. This is a local description of the matching locus as a graph over a subset of inner shapes, independent of the rank of the spectral constraints.
* There are real-analytic symmetric outer perturbations converging in \(C^\infty\) to \(O\) that cannot be compensated by any inner shape in the fixed neighborhood. Take the meridian coordinate \(s\) to be either \(z^2\) or \(\rho^2=x_1^2+x_2^2\) restricted to \(\Gamma\), whichever has nonzero tangent derivative at \(p\). At least one works off the axis and equator. Both are globally analytic and symmetry invariant. The outer displacements \(h_n=e^{-\sqrt n}\cos(n(s-s_*))\) define full outer normal graphs and tend to zero in every finite smooth norm. On the marked meridian they have unique holomorphic extensions, with value \(e^{-\sqrt n}\cosh(nr/2)\) at \(s=s_*+ir/2\). This exceeds the uniform bound \(b\) for large \(n\). Such graphs therefore cannot occur in a nearby match.

The nonlinear graph bound controls actual matching pairs even on singular spectral loci. The explicit analytic perturbations are made in the ambient shape chart, and preserving the exact multiplicities along them would require a separate spectral argument. The matched reference is a hypothesis throughout.

## A local Helmholtz model attaining product rank four

For every \(k>0\) and \(R>0\), there are two independent real analytic axial Helmholtz germs in each mirror parity at the equatorial circle of the cylinder \(\rho=R\), with all four Dirichlet traces zero and with normal products of rank exactly four. Use cylindrical coordinates \((\rho,z)\). For \(j=0,1,2,3\) solve
\[
 \partial_\rho^2 v_j+\rho^{-1}\partial_\rho v_j+
       \partial_z^2 v_j+k^2v_j=0,qquad
 v_j(R,z)=0,\qquad \partial_\rho v_j(R,z)=z^j.
\]
These are genuine analytic solutions in a neighborhood of the circle. They can be constructed in descending powers,
\[
 v_j(\rho,z)=\sum_{m=0}^{\lfloor j/2\rfloor} a_m(\rho)z^{j-2m}.
\]
The coefficient \(a_0\) solves \(L a_0=0\), where \(L=\partial_\rho^2+\rho^{-1}\partial_\rho+k^2\), with data \((a_0,a_0')(R)=(0,1)\). For \(m\ge1\), solve
\[
 L a_m=-(j-2m+2)(j-2m+1)a_{m-1},\qquad
 (a_m,a_m')(R)=(0,0).
\]
These analytic ordinary differential equations have local analytic solutions since \(R>0\). The displayed expansion proves reflection parity directly. Independence follows by taking the four normal traces. In fact each parity pair is independent on every open subset by Helmholtz unique continuation.

For the ordered even and odd trace vectors \(q=(1,z^2)\), \(r=(z,z^3)\), the two product spans are \(\operatorname{span}\{1,z^2,z^4\}\) and \(\operatorname{span}\{z^2,z^4,z^6\}\). Their intersection has dimension two, with relations \(q_1q_2=r_1^2\) and \(q_2^2=r_1r_2\). This attains the lower bound of the [equatorial order test](resonant-trace-constraint-rank.md) on one entire open wall strip. Both complex fields \(v_0+i v_2\) and \(v_1+i v_3\) have genuine independent quadratures and the prescribed mirror parity. Their sum has nonzero normal derivative on the equator.

The normal product relation need not propagate into the field products by Cauchy uniqueness. Write \(s=\rho-R\), \(a=a_0\) for the common top radial coefficient, and \(b=a_1\) for \(j=2\). Then
\[
 v_0v_2-v_1^2=a(az^2+b)-(az)^2=ab
             =-s^4/3+O(s^5).
\]
Here \(a'(R)=1\), and \(b''(R)=0\), \(b'''(R)=-2\) follow from \(Lb=-2a\) and the zero initial data for \(b\). In particular the bulk product difference can have all jets of order below four zero on the wall while being nonzero just off it. A homogeneous second-order Cauchy argument for that difference would require an equation that the product does not satisfy.

Even algebraic compatibility with the simultaneous-dilation trace constraint survives. In these unnormalized bases that constraint for a product relation \((A,B)\) is \(\operatorname{tr}(AM_+)+\operatorname{tr}(BM_-)=0\), using the positive definite mass matrices in any hypothetical shell. Both local relations satisfy that algebraic condition for the example matrices
\[
 M_+=\begin{pmatrix}2&1\\1&2\end{pmatrix},\qquad
 M_-=\begin{pmatrix}1&2\\2&5\end{pmatrix}.
\]
Indeed the two conditions in these coordinates are \((M_+)_{12}=(M_-)_{11}\) and \((M_+)_{22}=(M_-)_{12}\). These are possible positive Gram matrices, with determinants three and one. The model supplies no domain realizing these matrices as actual shell masses. It also supplies no second Dirichlet wall, no global outgoing remainder for the standing incidents, and no spectral claim about the exact dimensions of a bounded shell. An exclusion of all singular exact-double physical matches must use a constraint beyond the local Helmholtz germs and this algebraic positivity and trace condition.
