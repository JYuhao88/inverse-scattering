# The Guo-initialized fitted pair has different far fields at every frequency

Fix the two radial graphs of revolution described by the ten decimals in the [refined fit](../experiments/baseline/refined_pair.json). The first five coefficients give the inner radius \(R_i\) and the last five the gap \(G\), in the basis \(P_0,P_2,P_4,P_6,P_8\) of even Legendre polynomials in \(\mu=z/r\). Set \(R_o=R_i+G\). Vary each coefficient independently by at most **\(0.03\)**. For **every** pair in this box, every \(k>0\) and each real plane-wave direction, the full complex far fields differ. Thus the physical outer normal derivative lies outside the shell Dirichlet eigenspace's normal traces, including at wavenumbers of simultaneous high multiplicity. The earlier [interval amplitude margins](refined-frequency-band.md) and [quantitative fifth-eigenvalue bound](refined-shell-bracketing.md) give information of their own on their respective bands.

The fit was obtained by initializing a numerical search from Guo's shape. This theorem concerns the radially fitted inner and outer obstacles in this inverse-scattering repository. Its numerical input is just the decimal description of their geometry. It uses neither computed eigenvalues nor computed scattering solutions.

## A finite common complex intersection

Put \(p\ge1,\ h=(p-p^{-1})/2\). The complex continuation from the equator has \(\mu=-ih\); hence for either radial graph \(R\),
\[
 r(p)=R(-ih),\qquad x=r(p)/p,\qquad y=p\,r(p),\qquad
 z=i(x-y)/2,\quad \rho=(x+y)/2 .
\]
The two characteristic coordinates are \(s=z+i\rho=ix\) and \(t=z-i\rho=-iy\). Evenness makes \(r,x,y\) real on this parameter interval. At \(p=1\) this is the physical equator of radius \(E=R(0)\). Although each real \(p>1\) describes a generally complex spatial point, a small complex neighborhood of \(p=1\) includes the actual physical meridian arc: restrict \(p\) to the unit circle there.

The [exact certificate](../experiments/certify_refined_schwarz_crossing.py) covers two independent ten-dimensional coefficient boxes. In the larger one, the real inner radius is at least \(14.225685132\) and the pointwise radial gap at least \(1.90303489\). The geometric cutoffs are:

| Half-width per coefficient | Lower bound for \(E_i\) | Root interval \((p_-,p_+)\) | Upper bound \(M\) for both heights |
|---|---|---|---|
| \(0.03\) | \(15.9\) | \((1.471,1.521)\) | \(22.25\) |
| \(10^{-5}\) | \(16\) | \((1.494,1.496)\) | \(22\) |

For each box the checker proves all of the following:

* \(E_o>E_i>0\); the real inner radius and gap are everywhere positive.
* On \(1\le p\le p_+\), both \(x_j>0,\ x'_j<0\) and \(E_j\le y_j<M\), with \(y_j>E_j\) for \(p>1\).
* There is a unique \(p_*\in(p_-,p_+)\) at which \(r_o-r_i=0\). The difference has negative derivative there, and both \(y'_j<0\) throughout the bracket.

At \(p_*\) the complete coordinate pairs coincide. The two slopes \(dy_j/dx_j\) are positive and unequal because the determinant of the two tangent vectors is \(-2r(p_*)(r_o-r_i)'(p_*)/p_*\ne0\). Thus the two characteristic slopes \(dt/ds=-dy_j/dx_j\) are both negative and different. Their ratio is positive and different from one. It cannot be a root of unity. In comparison, any two transverse holomorphic zero curves of a nonzero rotational Helmholtz field at such a point must have characteristic slopes whose ratio is a root of unity. This follows from the first nonzero homogeneous Taylor term after multiplication by \(\sqrt\rho\): it has the form \(A s_c^m+B t_c^m\) in centered characteristic coordinates. [Derivation](complex-wall-intersections.md#the-local-obstruction) · [Lean polynomial test](../InverseScattering/WallIntersectionAngle.lean)

## Why the zero curves belong to the same physical solution

Suppose the two far fields agree. Average the physical total fields about the rotation axis. The averaged inner solution is zero on the inner wall and, by Rellich and continuity, on the outer wall. It is nonzero. On the far real axis its incident part has modulus one and the scattered part tends to zero. Averaging also covers a nonaxial plane wave, since rotations fix the axis. In fact it suffices that the azimuthally averaged far fields agree, or that the scattered fields agree on one open far axial interval: averaged Helmholtz solutions with the same axis germ coincide by the transverse Taylor recurrence. [Determination from the axis](axial-transform.md#the-axis-germ-and-its-domain-of-continuation)

First obtain actual data on a characteristic line. For a real inner wall source with axial height \(z_b\), transverse radius \(b\) and relative azimuth \(\phi\), the squared distance from the indicated complex meridian point is
\[
 q=(z-z_b)^2+\rho^2+b^2-2\rho b\cos\phi,qquad
 \operatorname{Im}q=(y-x)z_b,qquad
 \operatorname{Re}q\ge(x-b)(y-b)+z_b^2 .
\]
For \(x,y>E_i\) these squared distances avoid the closed negative real axis. Indeed if \(x=y\), the point is a real exterior point in the equatorial plane. If \(x\ne y\), a real squared distance requires \(z_b=0\), hence \(b=E_i\) for this radial wall, and the lower bound is positive. Compactness of the source wall gives uniform cut clearance near each compact subset of this real quadrant. The physical single layer with the principal root gives one consistent holomorphic extension there. The checker additionally proves \(b\le E_i+z_b^2/8\). As \(M-E_i<8\), this ensures \(\operatorname{Re}q>0\) on the whole finite square \(E_i<x,y<M\), including for sources beyond the equatorial radius. [Lean cut and cap estimates](../InverseScattering/RefinedSchwarzGeometry.lean)

Choose \(x_e\in(E_i,E_o)\) as close to \(E_i\) as needed. Since \(x'_i\ne0\) throughout the compact interval, the inner branch \(y=S_i(x)\) is single valued and holomorphic on a thin neighborhood of the interval from \(x_*\) to \(x_e\), extending it just past its endpoints. Local inverses of the strictly monotone parametrization agree on overlaps; compactness allows shrinking to such a neighborhood. At \(x_e\) its height is slightly below \(E_i\), by the equatorial tangent. The actual analytic Dirichlet extension at the inner equator supplies this small part of the seed line. For heights above \(E_i\) use the physical layer just obtained. These agree on an open overlap near \(x=y=x_e\), providing one holomorphic germ \(\phi(y)\) of the gauged total field \(v=\sqrt\rho\,u\) along the full finite seed line from \(S_i(x_e)\) up through the heights of **both** paths. Away from the short equatorial extension the inner heights are at least \(E_i\). Either wall height may turn as a function of \(x\).

Choose thin bounded complex rectangles about the two real intervals with \(S_i(D_x)\subset D_y\), with \(D_y\) in the seed neighborhood and covering the indicated heights. They have \(x+y\ne0\). The actual common extension is the unique holomorphic solution of
\[
 v(x,y)=\phi(y)-\phi(S_i(x))+
 \int_{x_e}^x\int_{S_i(x)}^y
 \left(-\frac{k^2}{4}-\frac1{4(\xi+\eta)^2}\right)v(\xi,\eta)\,d\eta\,d\xi .
\]
The Picard series converges by the ordered single-variable factorial estimate on this finite product. Its data are the inner zero trace and the known characteristic line. Local uniqueness identifies it with the physical germ near the inner equator. It agrees with the principal-layer solution down the connected overlap around the seed line up to the outer heights. Starting at the outer real equator, follow its branch in \(x,y>E_i\) until \(x=x_e\); the zero trace continues there. Follow the remaining branch through the Volterra rectangle to \(x_*\). The physical layer formula is needed only in the seed quadrant; the Volterra solution carries the field into \(x<E_i\), where individual kernels can encounter their cuts. Both zero traces have reached the same holomorphic field germ. This germ is nonzero by the identity theorem along the connected continuation from the physical field, which is nonzero on the far real axis. Its two wall slopes contradict the test above. This construction works at each fixed positive \(k\); its geometric sign and intersection certificates do not depend on \(k\). [Goursat construction and uniqueness](thick-lemniscate-goursat.md) · [Gauge, real slice and oriented integral identity in Lean](../InverseScattering/SchwarzGoursatIdentity.lean)

## Reproducing the rational part

Run the following from the repository root using the Python standard library.

~~~sh
python3 -B experiments/certify_refined_schwarz_crossing.py
~~~

The checker clears positive powers of \(p\) from the real rational coordinate formulas. It factors \(p-1\) at the endpoints where the true height rise or gap derivative vanishes. On each rational interval, Bernstein coefficients bound the central polynomial and the basis polynomials multiplying the independent coefficient uncertainties. The outer radius is bounded with twice the individual coefficient radius, and the gap itself uses its own five input coefficients. Opposite strict endpoint signs and the negative gap derivative give a transverse intersection for each individual shape pair, with no requirement that different pairs have the same root. The program and the continuation proof establish exact inequality of the data. They do not give a numerical amplitude margin uniform over the unbounded frequency range.
