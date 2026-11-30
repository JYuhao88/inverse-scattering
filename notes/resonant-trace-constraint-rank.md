# Rank tests for double resonances in both mirror parities

Let \(\Omega=D_o\setminus\overline D_i\) be a connected smooth strictly nested shell, invariant under rotations about the \(z\)-axis and reflection through \(z=0\). Fix an eigenvalue \(\lambda>0\) that has real dimension two in each axisymmetric parity. Let \(q=(q_1,q_2)\) and \(r=(r_1,r_2)\) be the outer-normal trace vectors of real orthonormal even and odd bases of the shell eigenspaces, taken on both walls. Either normal convention can be used on the inner wall in the quadratic expressions below. Assume at least one wall meets the equator. The normal there is horizontal by reflection, and the equatorial points are off axis by rotational invariance of the normal. The equatorial intersection is therefore locally a circle. [Fixed-frequency constraint and its Hadamard derivative](fixed-frequency-resonant-shapes.md)

## Equatorial orders detect part of the constraint rank

The derivative of the two matrix constraints fails to be onto precisely when a nonzero pair \(A,B\in\mathrm{Sym}_2(\mathbb R)\) satisfies
\[
 q^{\mathsf T}Aq+r^{\mathsf T}Br=0
                  \quad\text{pointwise on both walls}.             \tag{1}
\]
Indeed the products have the prescribed symmetries, and symmetric smooth localized normal speeds test all their values on each wall separately. Neither block can be zero by itself. A nonzero real quadratic form in two variables has zero set contained in finitely many real lines or just the origin. If a single block vanished on a wall, continuity would trap its nonzero trace vector in one such line on some open patch. A corresponding nonzero combination would have zero Dirichlet and normal values there, contrary to boundary Cauchy uniqueness. Simultaneous dilation multiplies every eigenvalue by the inverse length squared, so (1) additionally requires \(\operatorname{tr}A+\operatorname{tr}B=0\) in the orthonormal bases.

Near an equatorial circle use \(z\) as the local meridian parameter on the wall. Every nontrivial trace combination has finite order at that circle. In fact, a flat normal trace, together with the zero Dirichlet value, gives a flat field by the elliptic equation in boundary coordinates. Differentiate the equation successively in the normal direction, starting with the all-order tangential jets of the value and first normal derivative. Rotational invariance provides the other tangential derivatives. Boundary strong unique continuation then excludes flatness for a nonzero mode. It follows, for example, by applying the Kenig–Zhao finite-order theorem to the harmonic lift \(e^{\sqrt\lambda b}u(x)\) on the smooth boundary cylinder. [Kenig–Zhao, Theorem 1.1](https://doi.org/10.4171/RMI/1380)

Choose an orthonormal basis in each sector with successive trace orders
\[
 \operatorname{ord}(q_1)=2a<\operatorname{ord}(q_2)=2b,\qquad
 \operatorname{ord}(r_1)=2c+1<\operatorname{ord}(r_2)=2d+1 .
\]
This uses the kernel of the lowest nonzero Taylor coefficient on each sector, and its orthogonal complement. The product-order lists at this circle are
\[
 S_+=\{4a,\,2(a+b),\,4b\},\qquad
 S_-=\{4c+2,\,2(c+d+1),\,4d+2\}.
\]
Within a list the orders are distinct. Each product span therefore has a basis with distinct orders, and each of its nonzero elements has one of those orders. The intersection of the two spans has dimension at most \(|S_+\cap S_-|\): eliminate leading Taylor coefficients to choose a basis with distinct orders in the intersection. Because the square terms from opposite sectors have different residues modulo four, there are at most two cross-list coincidences. In particular the four squares alone are independent: their orders have different residues across parities. Thus the full shape-constraint derivative has rank at least \(6-|S_+\cap S_-|\), hence at least four. One circle with disjoint order lists proves full rank. This includes the case where each sector's two trace orders differ by a multiple of four. The corresponding formal-product independence test is verified in Lean. [Formal jet orders](../InverseScattering/ResonantTraceOrders.lean)

Another necessary condition for (1) is that **at least one block is indefinite**. A nonzero semidefinite even block gives, up to sign, a sum of squares of independent or single nonzero even trace combinations. Its order is divisible by four because the lowest square terms have the same sign. The corresponding odd semidefinite block has order two modulo four. The two leading terms cannot cancel. Moreover, at any circle where the lowest even product order is strictly smaller than the lowest odd product order, the leading even trace vector must be a null vector of \(A\). The analogous conclusion holds for \(B\) when the odd order is smaller. Thus three such circles in one sector with distinct projective leading directions suffice for full rank, since a nonzero quadratic form in two variables cannot vanish on three distinct lines.

At an exact double physical match with connected physical exteriors, the real and imaginary parts of each physical standing total field are a basis of its parity eigenspace. In (1) one may substitute their actual inner and outer Neumann traces, with a constant invertible change of coordinates in each matrix block. The order tests and the indefinite-block condition are invariant under this change. The trace condition in these bases uses the corresponding physical mode mass Gram matrices in place of the identity. [Independence of the standing components](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

The physical mass Gram can also be recovered from frequency derivatives if those data are available. For one real standing incidence \(I=c_+e^{ikz}+c_-e^{-ikz}\), write \(U\) for its shell field, \(A_o\) for its outer far field and \(h\) for the derivative of the inner-minus-outer far field in \(\lambda=k^2\) at the match. The Hermitian Green identity supplies \(M=\int_\Omega |U|^2\). The bilinear version instead gives
\[
 N=\int_\Omega U^2=4\pi\bigl(c_+h(-e_z)+c_-h(e_z)\bigr),\qquad
 M=N-2ik\int_{S^2}h\,\overline{A_o}.
\]
Indeed the derivative of the exterior difference is outgoing and homogeneous at the match. In its Green pairing against the outer total field without conjugation, the two outgoing spherical terms cancel. The shell pairing against \(U\) contributes \(U^2\) from the differentiated volume source. With conjugation the incoming conjugated scatter gives the extra spherical term and the shell source contributes \(|U|^2\). Because the incident wave is real, both pairings use the same incident coefficients. The diagonal entries of the real Gram matrix are \((M+\operatorname{Re}N)/2,(M-\operatorname{Re}N)/2\), and its mixed entry is \(\operatorname{Im}N/2\). [Frequency crossing and Green normalization](frequency-jet-mismatch.md)

## A complete two-wall rank test for circular planar seeds

Consider a concentric planar annulus \(t<r<1\) with an isolated equality of radial eigenvalue branches for two positive angular orders \(m<n\). Assume these are the only branches at that value \(\lambda\). Each parity then has dimension two, with cosine and sine modes. The two-wall shape derivative is onto **exactly when the two radial branches have different \(t\) derivatives at their equality**.

Normalize the radial functions \(U_m,U_n\) in \(L^2(r\,dr)\). Put \(\mu_w=U_m'(r_w)\), \(\nu_w=U_n'(r_w)\) on the two walls \(r_i=t,\ r_o=1\), dropping the shared angular normalization \(1/\sqrt\pi\). These numbers are nonzero. The inner Hadamard formula and simultaneous dilation give
\[
 \lambda_m'(t)=t\mu_i^2,\qquad
 \mu_o^2-t^2\mu_i^2=2\lambda ,
\]
and the analogous identities for \(\nu\). If the derivatives are equal, the two squared slope pairs agree. Then \(A=B=\operatorname{diag}(1,-1)\) supplies (1).

If the derivatives differ, the two rows \((\mu_w^2,\nu_w^2)\) are independent, since their determinant is \(2\lambda(\mu_i^2-\nu_i^2)\). The constant Fourier coefficients of (1) on the two walls imply \(A_{jj}+B_{jj}=0\) for \(j=1,2\). The \(2n\) order implies \(A_{22}-B_{22}=0\), and the \(n+m\) order implies \(A_{12}-B_{12}=0\). Usually the remaining orders \(2m\) and \(n-m\) are distinct and yield \(A_{11}-B_{11}=A_{12}+B_{12}=0\). In the sole collision \(n=3m\), the two walls give instead
\[
 \tfrac12(A_{11}-B_{11})
       +\frac{\nu_w}{\mu_w}(A_{12}+B_{12})=0
       \qquad(w=i,o).
\]
The slope ratios differ, as their squares differ by independence of the two rows. These equations therefore still imply \(A=B=0\). The two independent wall motions resolve that collision.

The case \(m=5,n=15\), with radial indices two and one, gives an explicit collision example. Put \(A_j=j^2-\tfrac14\) in the one-dimensional radial potential \(A_j/r^2\). At \(t=1/2\) the min–max lower bound for \(\lambda_{15,1}-\lambda_{5,2}\) is \(503/4-12\pi^2>0\). At \(t=3/4\) the lower bound for the reverse difference is \(48\pi^2+99/4-3596/9>0\). For simple radial branches one has
\[
 \frac{d}{dt}\big[(1-t)^2\lambda_{j,h}(t)\big]
  =-2(1-t)A_j\langle r^{-3}\rangle_{j,h}.
\]
On \([1/2,3/4]\), the expectations lie in \([1,8]\) and \(A_{15}>8A_5\). Thus the scaled difference of the second branch at order five minus the first at order fifteen is strictly increasing. The crossing is unique and transverse. The third radial branch at order zero exceeds \(\lambda_{5,2}\), by the lower difference bound \(5\pi^2/(1-t)^2-25/t^2>0\). Strict ordering of each radial index by angular order then isolates the two matching eigenvalue branches. [Radial interval min–max and derivative formula](annulus-crossing-certificate.md)

In particular this example gives further smooth large ring pairs at exact fixed-frequency \((2,2)\). Use the axisymmetric gauge potential \(-1/[4(R+x)^2]\) and the fixed-domain analytic parity blocks from the [ring tuning argument](exact-double-ring-tuning.md). The two-wall rank result selects six symmetric smooth normal speeds whose Hadamard matrices span the six constraints. They can be chosen trigonometric since the seed trace products are trigonometric polynomials. The implicit function theorem then fixes both blocks at the original planar scalar eigenvalue for all sufficiently large \(R\). The ambient shell remains strictly nested and the parity clusters remain isolated. The limiting concentric planar disks have distinct one-wave far fields at this frequency, so the [large-ring trace gap](large-ring-trace-gap.md) excludes a physical match for the tuned rings. The equatorial order estimates above still allow rank deficiency for general walls when product orders collide.

## Preserving an exact double eigenvalue in one prescribed parity

For a single specified parity of dimension exactly two, the three fixed-frequency matrix constraints are always regular. In fact the three products of its two traces are independent on *any* nonempty outer meridian patch, by the single-block Cauchy argument above. Select three points in the patch where the product rows span \(\mathbb R^3\), then take narrow normalized bumps at those points, averaged over rotations and mirror reflection. The resulting three Hadamard columns are independent. The inner wall can be held fixed, and the controls can avoid a fourth marked outer patch. This argument does not need an equatorial circle, a nonvanishing equatorial trace, or any assumption on the opposite parity.

Thus, even with a prescribed fixed inner wall, the single-parity exact-double stratum is locally a codimension-three manifold at every point. Within it, the physical two-plane in that parity has trivial intersection with the shell trace space on an open dense set of smooth outer walls. The proof uses a one-sided flat outer bump at the reserved patch and corrects the three eigenvalue constraints on the other patches. Any nonzero matching real quadrature would glue to a nonzero analytic Helmholtz field across the outer wall, forcing the marked smooth outer germ to be analytic. Openness uses the continuous two-by-two Gram matrix of traces projected off the resonant space. Approximation by analytic graphs and analytic supplementary controls gives the same density within the analytic outer walls in the inherited smooth topology. Keeping the other parity at a simultaneous resonance adds equations; density on that smaller intersection requires further information. [Flat bump and Gram-matrix details](fixed-frequency-resonant-shapes.md)
