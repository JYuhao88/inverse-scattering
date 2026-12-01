# A certified fifth even eigenvalue for the fitted shell

For every choice of the ten inner-radius and gap coefficients within \(10^{-5}\) of the [fitted geometry](../experiments/baseline/refined_pair.json), the fifth axisymmetric even Dirichlet shell eigenvalue satisfies
\[
 \sqrt{\lambda^+_5}\ >\ 1.050271 .
\]
Therefore the two walls have different far fields under one axial traveling plane wave for every \(0<k\le1.050271\). This improved on the initial \(k\le1.01\) exclusion and uses just the Dirichlet spectrum. The multiplicities observed in a truncated numerical search are not inputs. At a match there must be two physical modes of each parity. The odd ground state on the connected upper half-shell is simple, and successive even eigenvalues are strictly lower than the corresponding odd ones by the Dirichlet versus free equatorial boundary comparison. Together these give at least five even modes at or below \(k^2\). [Proof of the fifth-mode requirement](parity-spectral-count.md) · [Earlier far-field certificate](refined-frequency-band.md)

The [validated physical far-field and parity trace estimates](refined-frequency-band.md) now extend through \(k=1.08\) on the same ten-coefficient box.

## A comparison on latitude strips

Write \(\mu=\cos\theta\in[0,1]\) in the upper half-shell. Apart from a common angular integration constant, the mass and energy of \(w=r u\) for an axial Dirichlet mode are
\[
 \int |w|^2\,dr\,d\mu,\qquad
 \int\left(|\partial_r w|^2+\frac{1-\mu^2}{r^2}|\partial_\mu w|^2\right)\,dr\,d\mu .
\]
The radial formula follows by integration by parts on each ray, using its two Dirichlet endpoints. Split the interval into strips \(l<\mu<u\), put \(L=u-l\), and impose free boundary conditions on the artificial cuts. The form domain enlarges, giving a lower comparison for the ordered eigenvalues. In each strip choose \(a>0,b,h\) with \(a\le R_i,\ R_o\le b,\ R_o-R_i\le h\). Extend the field by zero in the radial variable into the rectangle \((a,b)\times(l,u)\). Dirichlet approximation on the true radial boundaries justifies zero extension without a boundary contribution in \(\partial_\mu\); at the cuts use restrictions of the original functions. The natural even condition at the equator is free. At the pole the angular energy weight vanishes.

For \(0\le\eta\le1\), the fraction \(\eta\) of the radial energy is at least \(\eta(\pi/h)^2\) times the mass by the Dirichlet inequality on the actual rays. Keep the other fraction on the rectangle, and bound \(1/r^2\ge1/b^2\). The resulting separable lower comparison has levels bounded below by
\[
 (1-\eta)\left(\frac{n\pi}{b-a}\right)^2+\eta\left(\frac{\pi}{h}\right)^2
 +\frac1{b^2}\max\left\{(1-u^2)\frac{j^2\pi^2}{L^2},\
                  \frac{1+l}{L}j(j+1)\right\},\qquad n\ge1,\ j\ge0 .
\]
Indeed \(1-\mu^2\ge1-u^2\), and \(1-\mu^2\ge(1+l)(\mu-l)(u-\mu)/L\). The first comparison uses the ordinary interval Neumann spectrum when \(u<1\); at \(u=1\) its zero lower bound holds trivially. For the second use shifted Legendre polynomials: the natural form with weight \((\mu-l)(u-\mu)\) has eigenvalues \(j(j+1)\) in unweighted \(L^2\). One can see the lower bound directly by integration by parts against each polynomial and Bessel's inequality for their normalized weighted derivatives. For finite weighted energy a function grows at most as a constant times \(1+\sqrt{|\log \operatorname{dist}(\mu,\{l,u\})|}\) near the endpoints, so the boundary term from weight times polynomial derivative vanishes. Polynomial completeness gives the min–max comparison on the natural domain. The maximum in the formula is taken between two lower bounds for the same ordered angular level. When \(\eta=1\) use only the ground energy floor to exclude the entire strip.

## Rational certificate

The entries \(a,b,h\) below are rounded outwards. Each cutoff is a lower bound on the wavenumber at the first level **after** the allowed number on that strip.

| \(\mu\) interval | \(a\) | \(b\) | \(h\) | \(\eta\) | Allowed below cutoff | Cutoff |
|---|---:|---:|---:|---:|---:|---:|
| \([0,73/200]\) | 16.032718 | 19.640344 | 2.991009 | 1 | 0 | 1.050345 |
| \([73/200,63/100]\) | 16.278138 | 19.880544 | 3.307748 | 181/200 | 1 | 1.050271 |
| \([63/100,41/50]\) | 15.686703 | 19.579432 | 3.301194 | 22/25 | 1 | 1.052976 |
| \([41/50,189/200]\) | 15.280539 | 18.893611 | 3.250434 | 183/200 | 1 | 1.052760 |
| \([189/200,1]\) | 14.792093 | 18.531074 | 3.259121 | 361/400 | 1 | 1.055167 |

The [checker](../experiments/certify_refined_shell_count.py) needs only the Python standard library. It uses exact rational Bernstein control values of the radial polynomials on each cell and \(|P_\ell|\le1\) for the independent coefficient perturbations. The positive rational lower bound on \(\pi\) is verified by alternating arctangent bounds in Machin's identity. Each strip with one permitted level needs only the smaller of the first nonconstant angular and the second radial levels. Each unrounded rational squared cutoff is strictly above the square of 1.050271, including the second strip whose displayed cutoff is rounded down to that same decimal. Summing the five counts gives at most four at or below the closed cutoff.

~~~sh
python3 -B experiments/certify_refined_shell_count.py
~~~

This decides the whole stated fitted box over the specified interval. An independent [continued-field argument](refined-goursat-certificate.md) excludes equality at all higher frequencies as well, and covers a wider shape box.
